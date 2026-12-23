use codegen_shared::naming::{c_field_type, callback_has_payload};
use std::fmt::Write;
use std::path::{Path, PathBuf};

use heck::{ToLowerCamelCase, ToSnakeCase, ToUpperCamelCase};

use codegen_shared::ir::{
    Alias, Api, Class, Constructor, Doc, Enum, EnumVariant, EventGroup, EventVariant, Field,
    Header, Method, Param, Struct, TypeRef,
};
use codegen_shared::symbols;

use crate::reference::Reference;
use codegen_shared::naming::{
    ancestor_methods, c_add_listener_symbol, c_constructor_symbol, c_event_variant,
    c_event_variant_field, c_free_symbol, c_list_field, c_list_free_symbol, c_list_release_symbol,
    c_method_symbol, c_native_object_symbol, c_release_user_data_param, c_remove_listener_symbol,
    c_type_name, c_user_data_param, constructor_suffix, emitted_group, foreign_types,
    is_binding_accessor, is_callback, struct_has_owned_fields, swift_method_name, TypeOrigins,
    STRING_FREE_FN, STRING_LIST_FREE_FN, STRING_MAP_FREE_FN,
};
use codegen_shared::GeneratedFile;

/// Alias for the raw ffigen bindings inside every generated file.
const C: &str = "c";

/// Structs a binding could map onto types its host already provides, and how
/// to convert them. Empty: package:nativeapi is plain Dart, so `Point`, `Size`,
/// `Rectangle` and `Color` are generated like every other value type, and
/// package:nativeapi_flutter converts them to and from `dart:ui`.
///
/// Tuple: C++ struct name, Dart type, how to build it from the raw struct
/// (`{}` is the raw expression), and how each C field is read back out of the
/// Dart value (`{}` is the Dart expression).
const HOST_TYPES: &[(&str, &str, &str, &[(&str, &str)])] = &[];

struct HostType {
    dart: &'static str,
    from_raw: &'static str,
    fields: &'static [(&'static str, &'static str)],
}

fn host_type(name: &str) -> Option<HostType> {
    HOST_TYPES
        .iter()
        .find(|(cpp, ..)| *cpp == name)
        .map(|(_, dart, from_raw, fields)| HostType {
            dart,
            from_raw,
            fields,
        })
}

/// Substitutes every `{}` in a template with the same expression.
fn fill(template: &str, value: &str) -> String {
    template.replace("{}", value)
}

/// ffigen's header list, which has to name every generated `*_c.h`. Keeping it
/// hand-written meant it silently drifted: `placement_c.h` was missing from it
/// even though the module existed.
/// `core_rel` is the core checkout relative to `cnativeapi_root`, `/`-separated.
pub fn generate_ffigen_config(api: &Api, cnativeapi_root: &Path, core_rel: &str) -> GeneratedFile {
    let mut out = String::new();
    writeln!(out, "# AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "# Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out, "#").unwrap();
    writeln!(out, "# Run with `dart run ffigen --config ffigen.yaml`.").unwrap();
    writeln!(out, "name: CNativeApiBindings").unwrap();
    writeln!(out, "description: |").unwrap();
    writeln!(out, "  Bindings for `nativeapi capi`.").unwrap();
    writeln!(out, "output: \"lib/src/bindings_generated.dart\"").unwrap();
    // `@Native` functions, resolved against the code asset that the package's
    // build hook (hook/build.dart) compiles from core.
    writeln!(out, "ffi-native:").unwrap();
    writeln!(out, "  asset-id: \"package:cnativeapi/cnativeapi.dart\"").unwrap();

    let mut headers: Vec<String> = api
        .headers
        .iter()
        .map(|header| format!("{core_rel}/src/capi/{}_c.h", header.stem))
        .collect();
    headers.push(format!("{core_rel}/src/capi/common_c.h"));
    headers.push(format!("{core_rel}/src/capi/string_utils_c.h"));
    headers.sort();

    writeln!(out, "headers:").unwrap();
    writeln!(out, "  entry-points:").unwrap();
    for header in &headers {
        writeln!(out, "    - \"{header}\"").unwrap();
    }
    writeln!(out).unwrap();
    writeln!(out, "  include-directives:").unwrap();
    for header in &headers {
        writeln!(out, "    - \"{header}\"").unwrap();
    }
    writeln!(out).unwrap();
    writeln!(out, "preamble: |").unwrap();
    writeln!(out, "  // ignore_for_file: always_specify_types").unwrap();
    writeln!(out, "  // ignore_for_file: camel_case_types").unwrap();
    writeln!(out, "  // ignore_for_file: non_constant_identifier_names").unwrap();
    writeln!(out, "comments:").unwrap();
    writeln!(out, "  style: any").unwrap();
    writeln!(out, "  length: full").unwrap();
    writeln!(out, "silence-enum-warning: true").unwrap();
    writeln!(out, "ignore-source-errors: true").unwrap();

    GeneratedFile {
        path: cnativeapi_root.join("ffigen.yaml"),
        contents: out,
    }
}

pub fn generate(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    dart_out: &Path,
    prefix: &str,
) -> GeneratedFile {
    GeneratedFile {
        path: dart_out.join(dart_relative_path(header)),
        contents: generate_dart(api, header, origins, prefix),
    }
}

/// Definitions shared by every generated module. Dart re-exports collide on a
/// duplicated name, so `ListenerId` can only be declared once.
pub fn generate_support(dart_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "/// Identifies one registered event listener.").unwrap();
    writeln!(out, "typedef ListenerId = int;").unwrap();
    GeneratedFile {
        path: dart_out.join("support.dart"),
        contents: out,
    }
}

/// `callbacks.dart`: the user_data every generated wrapper passes with a
/// NativeCallable. Internal, so not in the barrel.
///
/// The C ABI calls a callback's release function once it can no longer call
/// the callback (listener removed, callback replaced, registration ended,
/// owner destroyed, or the call failed), so the binding never has to guess:
/// user_data is a token for the callable, and the release closes it.
pub fn generate_callbacks(dart_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    out.push_str(
        r#"import 'dart:async';
import 'dart:ffi' as ffi;
import 'dart:math' as math;

import 'package:cnativeapi/cnativeapi.dart' as c;

/// A callable the core holds. When the isolate group shuts down with it still
/// registered (a Flutter hot restart, for one), its native finalizer revokes
/// the token, so the core stops calling a function pointer that died with it.
final class _Registration implements ffi.Finalizable {
  _Registration(this.callable);

  final ffi.NativeCallable<Function> callable;
}

/// Owns every NativeCallable handed to the C API until the core releases it.
abstract final class NativeCallbacks {
  static final _callables = <int, _Registration>{};

  /// The core ignores a revoked token for good, so tokens are never reused,
  /// not even by the isolate that replaces this one: each starts from its own
  /// random prefix. Tokens stay within pointer width on 32-bit targets so
  /// `Pointer.fromAddress(token)` never truncates the prefix.
  static final bool _is64Bit = ffi.sizeOf<ffi.IntPtr>() >= 8;
  static final int _tokenPrefix = _is64Bit
      ? math.Random.secure().nextInt(0x7fffffff) + 1
      : math.Random.secure().nextInt(0x7fff) + 1;
  static var _nextToken = 0;

  static final _revoker = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_user_data_revoke),
  );

  /// Keeps borrowed event handles valid across the callback's asynchronous work.
  /// Removal suppresses callbacks that have not begun, without closing their
  /// NativeCallable until every delivery has released its payload.
  static Future<void> deliverEvent<T>(
    int delivery,
    T? Function() convert,
    FutureOr<void> Function(T) callback,
  ) async {
    var accept = false;
    try {
      if (!c.native_event_delivery_is_active(delivery)) return;
      final value = convert();
      if (value == null) return;
      await callback(value);
      accept = true;
    } finally {
      c.native_event_delivery_complete(delivery, accept);
    }
  }


  /// The user_data to pass with [callable]: a token the release maps back to
  /// it. Null for a null callable, which has nothing to release.
  static ffi.Pointer<ffi.Void> userData(ffi.NativeCallable<Function>? callable) {
    if (callable == null) return ffi.nullptr;
    final token = _is64Bit
        ? ((_tokenPrefix << 32) | (++_nextToken & 0xffffffff))
        : ((_tokenPrefix << 16) | ((++_nextToken & 0xffff) == 0 ? 1 : (_nextToken & 0xffff)));
    final registration = _Registration(callable);
    _revoker.attach(
      registration,
      ffi.Pointer<ffi.Void>.fromAddress(token),
      detach: registration,
    );
    _callables[token] = registration;
    return ffi.Pointer<ffi.Void>.fromAddress(token);
  }

  /// The release function to pass with every callback. The core may call it
  /// from any thread, so it is a listener: the callable is closed on this
  /// isolate, after the native side has already let go of it.
  static ffi.Pointer<ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>>
  get release => _release.nativeFunction;

  static final _release =
      ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener(
        (ffi.Pointer<ffi.Void> userData) {
          final registration = _callables.remove(userData.address);
          if (registration == null) return;
          _revoker.detach(registration);
          registration.callable.close();
        },
      )..keepIsolateAlive = false;
}
"#,
    );
    GeneratedFile {
        path: dart_out.join("callbacks.dart"),
        contents: out,
    }
}

/// The barrel of generated modules. `lib/nativeapi.dart` stays hand-written —
/// it also exports the hand-written widgets — and re-exports this.
pub fn generate_barrel(api: &Api, dart_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    let mut paths: Vec<String> = api
        .headers
        .iter()
        .map(|header| {
            dart_relative_path(header)
                .to_string_lossy()
                .replace('\\', "/")
        })
        .collect();
    paths.push("support.dart".to_string());
    paths.sort();
    for path in paths {
        writeln!(out, "export '{path}';").unwrap();
    }
    GeneratedFile {
        path: dart_out.join("generated.dart"),
        contents: out,
    }
}

// ---------------------------------------------------------------------------
// Web stub
// ---------------------------------------------------------------------------
//
// `dart:ffi` does not exist on the web, and importing it is a compile error
// for the whole program, so an app that also targets the web could not even
// depend on package:nativeapi. `lib/nativeapi.dart` therefore exports the FFI
// modules only `if (dart.library.ffi)`, and this pure-Dart mirror otherwise:
// the same enums, value types, events and classes, minus the members that
// expose the C form (`raw`, `fromNative`, `allocNative`, `nativeObject`, raw
// pointers). Every call into the platform throws `UnsupportedError`.

/// Where the web mirror lives, under the generated `lib/src`.
const WEB_DIR: &str = "web";

/// One module of the web mirror.
pub fn generate_web(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    dart_out: &Path,
    prefix: &str,
) -> GeneratedFile {
    GeneratedFile {
        path: dart_out.join(WEB_DIR).join(dart_relative_path(header)),
        contents: generate_dart_web(api, header, origins, prefix),
    }
}

/// The web mirror's barrel, `support.dart`, and the helper every stub throws
/// through.
pub fn generate_web_shared(api: &Api, dart_out: &Path) -> Vec<GeneratedFile> {
    let web_out = dart_out.join(WEB_DIR);
    let mut unsupported = String::new();
    write_banner(&mut unsupported);
    unsupported.push_str(
        r#"/// What every platform call does on the web, where nativeapi has no backend.
Never unsupported() => throw UnsupportedError(
  'nativeapi is not available on the web. Guard the call with kIsWeb.',
);
"#,
    );
    vec![
        generate_barrel(api, &web_out),
        generate_support(&web_out),
        GeneratedFile {
            path: web_out.join("unsupported.dart"),
            contents: unsupported,
        },
    ]
}

fn generate_dart_web(api: &Api, header: &Header, origins: &TypeOrigins, prefix: &str) -> String {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "// ignore_for_file: unused_import, unnecessary_import").unwrap();
    writeln!(out).unwrap();
    let here = dart_relative_path(header);
    if header.classes.iter().any(|class| class.event.is_some()) {
        writeln!(out, "import 'dart:async';").unwrap();
        writeln!(out).unwrap();
    }
    let mut imports = module_imports(api, header, origins);
    if header.classes.iter().any(|class| class.event.is_some()) {
        imports.push(dart_import_path(&here, Path::new("support.dart")));
    }
    if !header.classes.is_empty() {
        imports.push(dart_import_path(&here, Path::new("unsupported.dart")));
    }
    for import in &imports {
        writeln!(out, "import '{import}';").unwrap();
    }
    if !imports.is_empty() {
        writeln!(out).unwrap();
    }

    for alias in &header.aliases {
        if !alias_emitted(origins, header, alias) {
            continue;
        }
        if let Some(doc) = api.docs.get(&alias.name) {
            render_dart_doc(&mut out, doc, "", false, None);
        }
        writeln!(out, "{};", dart_alias_decl(alias)).unwrap();
        writeln!(out).unwrap();
    }
    for item in &header.enums {
        render_dart_enum(&mut out, api, item, prefix, true);
    }
    for item in &header.structs {
        if host_type(&item.name).is_some() {
            continue;
        }
        render_dart_struct(&mut out, api, item, prefix, true);
    }
    for group in &header.events {
        render_dart_event(&mut out, api, group, prefix, true);
    }
    for class in &header.classes {
        render_dart_class_web(&mut out, api, class);
    }
    out
}

/// Whether a signature names a raw platform pointer, which has no web form.
fn mentions_raw_pointer<'a>(mut types: impl Iterator<Item = &'a TypeRef>) -> bool {
    types.any(|ty| matches!(ty.unwrap_optional(), TypeRef::RawPointer))
}

fn render_dart_class_web(out: &mut String, api: &Api, class: &Class) {
    let name = &class.name;
    if let Some(doc) = api.docs.get(&class.name) {
        render_dart_doc(out, doc, "", false, None);
    }
    if let Some(base) = &class.base {
        writeln!(out, "class {name} extends {base} {{").unwrap();
        writeln!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this"
        )
        .unwrap();
        writeln!(out, "  /// object becomes unreachable.").unwrap();
        writeln!(
            out,
            "  {name}.fromHandle(super.nativeHandle) : super.fromHandle();"
        )
        .unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// Wraps a handle owned elsewhere; releasing it stays the owner's job."
        )
        .unwrap();
        writeln!(
            out,
            "  {name}.borrowed(super.nativeHandle) : super.borrowed();"
        )
        .unwrap();
        writeln!(out).unwrap();
    } else if class.is_instance() {
        writeln!(out, "class {name} {{").unwrap();
        writeln!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this"
        )
        .unwrap();
        writeln!(out, "  /// object becomes unreachable.").unwrap();
        writeln!(out, "  {name}.fromHandle(this.nativeHandle);").unwrap();
        writeln!(
            out,
            "  /// Wraps a handle owned elsewhere; releasing it stays the owner's job."
        )
        .unwrap();
        writeln!(out, "  {name}.borrowed(this.nativeHandle);").unwrap();
        writeln!(out).unwrap();
        writeln!(out, "  /// The underlying handle-table entry.").unwrap();
        writeln!(out, "  final int nativeHandle;").unwrap();
        writeln!(out).unwrap();
        render_dart_dispose_doc(out, class);
        writeln!(out, "  void dispose() => unsupported();").unwrap();
        writeln!(out).unwrap();
    } else {
        writeln!(out, "class {name} {{").unwrap();
        writeln!(out, "  const {name}._();").unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// The shared instance backed by the native singleton."
        )
        .unwrap();
        writeln!(out, "  static const {name} instance = {name}._();").unwrap();
        writeln!(out).unwrap();
    }

    for (key, ctor) in symbols::constructors(class)
        .into_iter()
        .zip(&class.constructors)
    {
        if mentions_raw_pointer(ctor.params.iter().map(|param| &param.ty)) {
            continue;
        }
        render_dart_constructor_doc(out, api, class, &key);
        writeln!(
            out,
            "{} => unsupported();",
            dart_constructor_signature(class, ctor)
        )
        .unwrap();
        writeln!(out).unwrap();
    }
    for (key, method) in symbols::class_methods(class).into_iter().zip(&class.methods) {
        let types = method.params.iter().map(|param| &param.ty);
        if mentions_raw_pointer(types.chain(std::iter::once(&method.return_type))) {
            continue;
        }
        if let Some(doc) = api.docs.get(&key) {
            render_dart_doc(
                out,
                doc,
                "  ",
                dart_setter_name(class, method).is_some(),
                None,
            );
        }
        if dart_method_overrides(api, class, method) {
            writeln!(out, "  @override").unwrap();
        }
        writeln!(
            out,
            "{} => unsupported();",
            dart_method_signature(class, method)
        )
        .unwrap();
        writeln!(out).unwrap();
    }
    render_dart_async(out, api, class);
    if let Some(group) = emitted_group(api, class) {
        writeln!(
            out,
            "  /// Registers [callback] for every `{}` this `{}` emits.",
            group.name, class.name
        )
        .unwrap();
        writeln!(
            out,
            "  {} => unsupported();",
            dart_add_listener_signature(group)
        )
        .unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// Unregisters a listener. Returns false if unknown."
        )
        .unwrap();
        writeln!(out, "  {DART_REMOVE_LISTENER_SIGNATURE} => unsupported();").unwrap();
        writeln!(out).unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// `foundation/geometry.h` -> `foundation/geometry.dart`, mirroring the source
/// tree the way the Rust and Swift outputs do.
fn dart_relative_path(header: &Header) -> PathBuf {
    let mut path = PathBuf::new();
    if let Some(parent) = header.path.parent().and_then(|p| p.file_name()) {
        let parent = parent.to_string_lossy().to_string();
        if parent == "foundation" {
            path.push(parent);
        }
    }
    path.join(format!("{}.dart", header.stem))
}

fn write_banner(out: &mut String) {
    writeln!(out, "// AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out).unwrap();
}

fn generate_dart(api: &Api, header: &Header, origins: &TypeOrigins, prefix: &str) -> String {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "// ignore_for_file: unused_import, unnecessary_import").unwrap();
    writeln!(out).unwrap();
    if header.classes.iter().any(|class| class.event.is_some()) {
        writeln!(out, "import 'dart:async';").unwrap();
    }
    writeln!(out, "import 'dart:ffi' as ffi;").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "import 'package:cnativeapi/cnativeapi.dart' as {C};").unwrap();
    writeln!(out, "import 'package:ffi/ffi.dart' as pkg_ffi;").unwrap();
    writeln!(out).unwrap();

    let here = dart_relative_path(header);
    let imports = module_imports(api, header, origins);
    if !imports.is_empty() {
        for import in &imports {
            writeln!(out, "import '{import}';").unwrap();
        }
        writeln!(out).unwrap();
    }

    if header.classes.iter().any(|class| class.event.is_some()) {
        writeln!(
            out,
            "import '{}';",
            dart_import_path(&here, Path::new("support.dart"))
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    if header_passes_callbacks(header) {
        writeln!(
            out,
            "import '{}';",
            dart_import_path(&here, Path::new("callbacks.dart"))
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    let prelude = std::mem::take(&mut out);

    for alias in &header.aliases {
        if !alias_emitted(origins, header, alias) {
            continue;
        }
        if let Some(doc) = api.docs.get(&alias.name) {
            render_dart_doc(&mut out, doc, "", false, None);
        }
        writeln!(out, "{};", dart_alias_decl(alias)).unwrap();
        writeln!(out).unwrap();
    }

    for item in &header.enums {
        render_dart_enum(&mut out, api, item, prefix, false);
    }

    for item in &header.structs {
        if host_type(&item.name).is_some() {
            continue;
        }
        render_dart_struct(&mut out, api, item, prefix, false);
    }

    for group in &header.events {
        render_dart_event(&mut out, api, group, prefix, false);
    }

    let mut body = String::new();
    for class in &header.classes {
        render_dart_class(&mut body, api, header, class, prefix);
    }

    format!("{prelude}{out}{body}")
}

/// Relative imports of the other generated modules whose types a module uses.
fn module_imports(api: &Api, header: &Header, origins: &TypeOrigins) -> Vec<String> {
    let here = dart_relative_path(header);
    let mut imports: Vec<String> = foreign_types(header, origins)
        .into_iter()
        .filter_map(|name| origins.get(&name).cloned())
        .filter(|stem| stem != &header.stem)
        .filter_map(|stem| {
            let other = api.headers.iter().find(|h| h.stem == stem)?;
            Some(dart_import_path(&here, &dart_relative_path(other)))
        })
        .collect();
    imports.sort();
    imports.dedup();
    imports
}

/// How the ffigen struct exposes a C field. An enum-typed field is an `int`
/// named `<field>AsInt`, next to an accessor of the Dart enum type.
fn c_field(field: &codegen_shared::ir::Field) -> String {
    let name = field.name.to_snake_case();
    match field.ty {
        TypeRef::Enum { .. } => format!("{name}AsInt"),
        _ => name,
    }
}

/// A relative import from one generated file to another.
fn dart_import_path(from: &Path, to: &Path) -> String {
    let from_dir = from.parent().unwrap_or(Path::new(""));
    let to_dir = to.parent().unwrap_or(Path::new(""));
    let name = to.file_name().unwrap_or_default().to_string_lossy();
    if from_dir == to_dir {
        return name.to_string();
    }
    if from_dir.as_os_str().is_empty() {
        return format!("{}/{name}", to_dir.to_string_lossy().replace('\\', "/"));
    }
    if to_dir.as_os_str().is_empty() {
        return format!("../{name}");
    }
    format!("../{}/{name}", to_dir.to_string_lossy().replace('\\', "/"))
}

// ---------------------------------------------------------------------------
// Enums and structs
// ---------------------------------------------------------------------------

fn render_dart_enum(out: &mut String, api: &Api, item: &Enum, prefix: &str, web: bool) {
    let c_ty = format!("{C}.{}", c_type_name(prefix, &item.name));
    if let Some(doc) = api.docs.get(&item.name) {
        render_dart_doc(out, doc, "", false, None);
    }
    writeln!(out, "{} {{", dart_enum_head(item)).unwrap();
    let variant_keys = symbols::enum_variants(item);
    for (index, (key, variant)) in variant_keys.iter().zip(&item.variants).enumerate() {
        let sep = if index + 1 == item.variants.len() {
            ";"
        } else {
            ","
        };
        if let Some(doc) = api.docs.get(key) {
            render_dart_doc(out, doc, "  ", false, None);
        }
        writeln!(out, "  {}{sep}", dart_enum_variant_decl(variant)).unwrap();
    }
    writeln!(out).unwrap();
    writeln!(out, "  /// Creates a [{}] with its native integer [value].", item.name).unwrap();
    writeln!(out, "  const {}(this.value);", item.name).unwrap();
    writeln!(out, "  /// The underlying native integer value.").unwrap();
    writeln!(out, "  final int value;").unwrap();
    writeln!(out).unwrap();
    let fallback = item
        .variants
        .first()
        .map(|variant| dart_enum_case(&variant.name))
        .unwrap_or_else(|| "unknown".to_string());
    writeln!(
        out,
        "  /// Returns the [{}] matching [value], falling back to [{}.{}].",
        item.name, item.name, fallback
    )
    .unwrap();
    writeln!(
        out,
        "  static {} fromValue(int value) => switch (value) {{",
        item.name
    )
    .unwrap();
    for variant in &item.variants {
        writeln!(
            out,
            "    {} => {}.{},",
            variant.value,
            item.name,
            dart_enum_case(&variant.name)
        )
        .unwrap();
    }
    writeln!(out, "    _ => {}.{fallback},", item.name).unwrap();
    writeln!(out, "  }};").unwrap();
    if !web {
        writeln!(out).unwrap();
        writeln!(out, "  /// The corresponding raw C enum value.").unwrap();
        writeln!(out, "  {c_ty} get raw => {c_ty}.fromValue(value);").unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// `==`, `hashCode` and `toString` over a value struct's data fields.
/// Callbacks are left out: two closures doing the same thing are rarely `==`,
/// so including them would make structurally equal values unequal.
fn render_dart_value_members(out: &mut String, item: &Struct) {
    let fields: Vec<(String, &TypeRef)> = item
        .fields
        .iter()
        .filter(|field| !is_callback(&field.ty))
        .map(|field| (field.name.to_lower_camel_case(), &field.ty))
        .collect();
    let uses_list = fields
        .iter()
        .any(|(_, ty)| matches!(ty, TypeRef::Vector { .. }));
    let uses_map = fields
        .iter()
        .any(|(_, ty)| matches!(ty, TypeRef::Map { .. }));

    writeln!(out, "  @override").unwrap();
    writeln!(out, "  bool operator ==(Object other) =>").unwrap();
    write!(
        out,
        "      identical(this, other) ||\n      (other is {}",
        item.name
    )
    .unwrap();
    for (name, ty) in &fields {
        match ty {
            TypeRef::Vector { .. } => {
                write!(out, " &&\n          _listEquals(other.{name}, {name})")
            }
            TypeRef::Map { .. } => write!(out, " &&\n          _mapEquals(other.{name}, {name})"),
            _ => write!(out, " &&\n          other.{name} == {name}"),
        }
        .unwrap();
    }
    writeln!(out, ");").unwrap();
    writeln!(out).unwrap();

    let hashes: Vec<String> = fields
        .iter()
        .map(|(name, ty)| match ty {
            TypeRef::Vector { .. } => format!("Object.hashAll({name})"),
            TypeRef::Map { .. } => format!(
                "Object.hashAllUnordered({name}.entries.map((e) => Object.hash(e.key, e.value)))"
            ),
            _ => name.clone(),
        })
        .collect();
    writeln!(out, "  @override").unwrap();
    match hashes.as_slice() {
        [] => writeln!(out, "  int get hashCode => 0;"),
        [single] => writeln!(out, "  int get hashCode => {single}.hashCode;"),
        _ => writeln!(
            out,
            "  int get hashCode => Object.hash({});",
            hashes.join(", ")
        ),
    }
    .unwrap();
    writeln!(out).unwrap();

    // `Point(x: 1.0, y: 2.0)`, like a named-argument constructor call.
    let parts: Vec<String> = fields
        .iter()
        .map(|(name, _)| format!("{name}: ${name}"))
        .collect();
    writeln!(out, "  @override").unwrap();
    writeln!(
        out,
        "  String toString() => '{}({})';",
        item.name,
        parts.join(", ")
    )
    .unwrap();
    writeln!(out).unwrap();

    if uses_list {
        writeln!(out, "  static bool _listEquals<T>(List<T> a, List<T> b) {{").unwrap();
        writeln!(out, "    if (a.length != b.length) return false;").unwrap();
        writeln!(out, "    for (var i = 0; i < a.length; i++) {{").unwrap();
        writeln!(out, "      if (a[i] != b[i]) return false;").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out, "    return true;").unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out).unwrap();
    }
    if uses_map {
        writeln!(
            out,
            "  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {{"
        )
        .unwrap();
        writeln!(out, "    if (a.length != b.length) return false;").unwrap();
        writeln!(out, "    for (final entry in a.entries) {{").unwrap();
        writeln!(
            out,
            "      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {{"
        )
        .unwrap();
        writeln!(out, "        return false;").unwrap();
        writeln!(out, "      }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out, "    return true;").unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out).unwrap();
    }
}

fn render_dart_struct(out: &mut String, api: &Api, item: &Struct, prefix: &str, web: bool) {
    let c_ty = format!("{C}.{}", c_type_name(prefix, &item.name));
    if let Some(doc) = api.docs.get(&item.name) {
        render_dart_doc(out, doc, "", false, None);
    }
    writeln!(out, "{} {{", dart_struct_head(item)).unwrap();
    writeln!(out, "  /// Creates a [{}] value.", item.name).unwrap();
    write!(out, "  const {}({{", item.name).unwrap();
    for field in &item.fields {
        if is_callback(&field.ty)
            || matches!(field.ty, TypeRef::Optional { .. } | TypeRef::Object { .. })
        {
            write!(out, "this.{}, ", field.name.to_lower_camel_case()).unwrap();
        } else if matches!(field.ty, TypeRef::Vector { .. }) {
            write!(
                out,
                "this.{} = const [], ",
                field.name.to_lower_camel_case()
            )
            .unwrap();
        } else {
            write!(out, "required this.{}, ", field.name.to_lower_camel_case()).unwrap();
        }
    }
    writeln!(out, "}});").unwrap();
    writeln!(out).unwrap();
    for (key, field) in symbols::struct_fields(item).into_iter().zip(&item.fields) {
        if let Some(doc) = api.docs.get(&key) {
            render_dart_doc(out, doc, "  ", false, None);
        }
        writeln!(out, "  {};", dart_struct_field_decl(field)).unwrap();
    }
    writeln!(out).unwrap();
    render_dart_value_members(out, item);
    if web {
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
        return;
    }

    writeln!(out, "  /// Reads a [{}] from its native C form.", item.name).unwrap();
    writeln!(
        out,
        "  factory {}.fromNative({c_ty} raw) => {}(",
        item.name, item.name
    )
    .unwrap();
    for field in &item.fields {
        let name = field.name.to_lower_camel_case();
        if is_callback(&field.ty) {
            continue;
        }
        writeln!(
            out,
            "    {name}: {},",
            dart_owned_from_native(&field.ty, &format!("raw.{}", c_field(field)))
        )
        .unwrap();
    }
    writeln!(out, "  );").unwrap();
    writeln!(out).unwrap();

    // An ffi.Struct cannot exist off-heap in Dart, so anything passing one by
    // value has to allocate it first and free it after the call.
    writeln!(
        out,
        "  /// Allocates the C form; free it with [freeNative]."
    )
    .unwrap();
    writeln!(out, "  ffi.Pointer<{c_ty}> allocNative() {{").unwrap();
    writeln!(out, "    final pointer = pkg_ffi.calloc<{c_ty}>();").unwrap();
    for field in &item.fields {
        let name = field.name.to_lower_camel_case();
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(
                    out,
                    "    pointer.ref.{raw} = {name} == null\n        ? ffi.nullptr\n        : {name}!.toNativeUtf8().cast<ffi.Char>();"
                )
                .unwrap();
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                writeln!(out, "    pointer.ref.{raw} = {name}?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;").unwrap();
            }
            TypeRef::Object { .. } => {
                writeln!(out, "    pointer.ref.{raw} = {name}?.nativeHandle ?? 0;").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(out, "    final {name}Items = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);\n    for (var i = 0; i < {name}.length; ++i) {{ {name}Items[i] = {name}[i].toNativeUtf8().cast<ffi.Char>(); }}\n    pointer.ref.{raw}.items = {name}Items;\n    pointer.ref.{raw}.count = {name}.length;").unwrap();
            }
            TypeRef::Enum { .. } => {
                writeln!(out, "    pointer.ref.{raw}AsInt = {name}.value;").unwrap();
            }
            TypeRef::Struct { .. } => {
                writeln!(out, "    final {name}Pointer = {name}.allocNative();").unwrap();
                writeln!(out, "    pointer.ref.{raw} = {name}Pointer.ref;").unwrap();
                writeln!(out, "    pkg_ffi.calloc.free({name}Pointer);").unwrap();
            }
            TypeRef::Callback { params } => {
                // Released by the core with the struct's callback, once the
                // call that received the struct lets it go.
                writeln!(out, "    final {name} = this.{name};").unwrap();
                render_callback_binding(out, &name, params, "    ", true);
                writeln!(
                    out,
                    "    pointer.ref.{raw} = {name}Callable?.nativeFunction ?? ffi.nullptr;"
                )
                .unwrap();
                writeln!(
                    out,
                    "    pointer.ref.{} = NativeCallbacks.userData({name}Callable);",
                    c_user_data_param(&field.name)
                )
                .unwrap();
                writeln!(
                    out,
                    "    pointer.ref.{} = NativeCallbacks.release;",
                    c_release_user_data_param(&field.name)
                )
                .unwrap();
            }
            _ => {
                writeln!(out, "    pointer.ref.{raw} = {name};").unwrap();
            }
        }
    }
    writeln!(out, "    return pointer;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "  /// Frees a native C struct previously allocated by [allocNative]."
    )
    .unwrap();
    writeln!(
        out,
        "  static void freeNative(ffi.Pointer<{c_ty}> pointer) {{"
    )
    .unwrap();
    if struct_has_owned_fields(item) {
        for field in &item.fields {
            if matches!(
                field.ty.unwrap_optional(),
                TypeRef::String | TypeRef::CString
            ) {
                let raw = field.name.to_snake_case();
                writeln!(out, "    if (pointer.ref.{raw} != ffi.nullptr) {{").unwrap();
                writeln!(out, "      pkg_ffi.calloc.free(pointer.ref.{raw});").unwrap();
                writeln!(out, "    }}").unwrap();
            }
            if let TypeRef::Vector { element } = &field.ty {
                if matches!(element.as_ref(), TypeRef::String) {
                    let raw = field.name.to_snake_case();
                    writeln!(out, "    for (var i = 0; i < pointer.ref.{raw}.count; ++i) {{ pkg_ffi.calloc.free(pointer.ref.{raw}.items[i]); }}\n    pkg_ffi.calloc.free(pointer.ref.{raw}.items);").unwrap();
                }
            }
        }
    }
    writeln!(out, "    pkg_ffi.calloc.free(pointer);").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_dart_event(out: &mut String, api: &Api, group: &EventGroup, prefix: &str, web: bool) {
    if let Some(doc) = api.docs.get(&group.name) {
        render_dart_doc(out, doc, "", false, None);
    } else {
        writeln!(out, "/// One `{}`, in its concrete form.", group.name).unwrap();
    }
    writeln!(out, "{} {{", dart_event_group_head(group)).unwrap();
    writeln!(out, "  /// Creates a [{}].", group.name).unwrap();
    writeln!(out, "  const {}();", group.name).unwrap();
    writeln!(out).unwrap();
    // What every variant carries can be read without matching the variant.
    for (key, field) in symbols::event_common_fields(group)
        .into_iter()
        .zip(&group.common)
    {
        if let Some(doc) = api.docs.get(&key) {
            render_dart_doc(out, doc, "  ", false, None);
        }
        writeln!(out, "  {};", dart_event_common_decl(field)).unwrap();
    }
    if !group.common.is_empty() && !web {
        writeln!(out).unwrap();
    }
    if !web {
        render_dart_event_from_native(out, group, prefix);
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    for variant in &group.variants {
        let class_name = event_variant_class(variant);
        let fields: Vec<&codegen_shared::ir::Field> =
            group.common.iter().chain(variant.fields.iter()).collect();
        let variant_field_keys = symbols::event_variant_fields(variant);
        if let Some(doc) = api.docs.get(&variant.name) {
            render_dart_doc(out, doc, "", false, None);
        } else {
            writeln!(out, "/// A [{}] variant.", group.name).unwrap();
        }
        writeln!(out, "{} {{", dart_event_variant_head(group, variant)).unwrap();
        writeln!(out, "  /// Creates a [{class_name}].").unwrap();
        write!(out, "  const {class_name}(").unwrap();
        if !fields.is_empty() {
            write!(out, "{{").unwrap();
            for field in &fields {
                write!(out, "required this.{}, ", field.name.to_lower_camel_case()).unwrap();
            }
            write!(out, "}}").unwrap();
        }
        writeln!(out, ");").unwrap();
        if !fields.is_empty() {
            writeln!(out).unwrap();
        }
        for (index, field) in fields.iter().enumerate() {
            if index < group.common.len() {
                writeln!(out, "  @override").unwrap();
            } else if let Some(doc) = api.docs.get(&variant_field_keys[index - group.common.len()]) {
                render_dart_doc(out, doc, "  ", false, None);
            }
            writeln!(out, "  {};", dart_event_field_decl(field)).unwrap();
        }
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }
}

/// `fromNative`: reads an event out of its C form.
fn render_dart_event_from_native(out: &mut String, group: &EventGroup, prefix: &str) {
    let c_ty = format!("{C}.{}", c_type_name(prefix, &group.name));
    let type_enum = format!(
        "{C}.{}",
        codegen_shared::naming::c_event_type_enum(prefix, &group.name)
    );
    writeln!(
        out,
        "  /// Reads the event out of its C form. Returns null for a variant this"
    )
    .unwrap();
    writeln!(out, "  /// binding does not know about.").unwrap();
    writeln!(out, "  static {}? fromNative({c_ty} raw) {{", group.name).unwrap();
    for variant in &group.variants {
        let payload = c_event_variant_field(&variant.discriminant);
        let mut args: Vec<String> = Vec::new();
        for field in &group.common {
            args.push(format!(
                "{}: {}",
                field.name.to_lower_camel_case(),
                dart_from_native(&field.ty, &format!("raw.{}", c_field(field)))
            ));
        }
        for field in &variant.fields {
            args.push(format!(
                "{}: {}",
                field.name.to_lower_camel_case(),
                dart_from_native(&field.ty, &format!("raw.data.{payload}.{}", c_field(field)))
            ));
        }
        writeln!(
            out,
            "    if (raw.typeAsInt == {type_enum}.{}.value) {{",
            c_event_variant(prefix, &group.name, &variant.discriminant)
        )
        .unwrap();
        writeln!(
            out,
            "      return {}({});",
            event_variant_class(variant),
            args.join(", ")
        )
        .unwrap();
        writeln!(out, "    }}").unwrap();
    }
    writeln!(out, "    return null;").unwrap();
    writeln!(out, "  }}").unwrap();
}

/// `WindowEvent` + `Focused` -> `WindowFocusedEvent`, matching the C++ name.
/// The C++ class name, unchanged: `ButtonClickedEvent` stays `ButtonClickedEvent`
/// even though its group is `ViewEvent`.
fn event_variant_class(variant: &codegen_shared::ir::EventVariant) -> String {
    variant.name.clone()
}

fn dart_event_field_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Object { name, .. } => name.clone(),
        other => dart_field_type(other),
    }
}

// ---------------------------------------------------------------------------
// Classes
// ---------------------------------------------------------------------------

fn render_dart_class(out: &mut String, api: &Api, header: &Header, class: &Class, prefix: &str) {
    let instance = class.is_instance();
    if let Some(doc) = api.docs.get(&class.name) {
        render_dart_doc(out, doc, "", false, None);
    }
    writeln!(out, "{} {{", dart_class_head(class)).unwrap();
    if class.base.is_some() {
        writeln!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this"
        )
        .unwrap();
        writeln!(out, "  /// object becomes unreachable.").unwrap();
        writeln!(
            out,
            "  {}.fromHandle(super.nativeHandle) : super.fromHandle();",
            class.name
        )
        .unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// Wraps a handle owned elsewhere; releasing it stays the owner's job."
        )
        .unwrap();
        writeln!(
            out,
            "  {}.borrowed(super.nativeHandle) : super.borrowed();",
            class.name
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    if class.base.is_some() {
        // Handle field, finalizer and dispose() are inherited.
    } else if instance {
        writeln!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this"
        )
        .unwrap();
        writeln!(out, "  /// object becomes unreachable.").unwrap();
        writeln!(
            out,
            "  {}.fromHandle(this.nativeHandle) : _owned = true {{",
            class.name
        )
        .unwrap();
        writeln!(out, "    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {{").unwrap();
        writeln!(
            out,
            "      _finalizer.attach(\n        this,\n        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),\n        detach: this,\n      );"
        )
        .unwrap();
        writeln!(out, "    }} else {{").unwrap();
        writeln!(
            out,
            "      final box = {C}.{prefix}handle_box(nativeHandle);"
        )
        .unwrap();
        writeln!(out, "      if (box != ffi.nullptr) {{").unwrap();
        writeln!(out, "        _finalizerBox = box;").unwrap();
        writeln!(
            out,
            "        _boxedFinalizer.attach(this, box, detach: this);"
        )
        .unwrap();
        writeln!(out, "      }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// Wraps a handle owned elsewhere; releasing it stays the owner's job."
        )
        .unwrap();
        writeln!(
            out,
            "  {}.borrowed(this.nativeHandle) : _owned = false;",
            class.name
        )
        .unwrap();
        writeln!(out).unwrap();
        writeln!(out, "  /// The underlying handle-table entry.").unwrap();
        writeln!(out, "  final int nativeHandle;").unwrap();
        writeln!(out, "  final bool _owned;").unwrap();
        writeln!(out, "  bool _disposed = false;").unwrap();
        writeln!(out, "  ffi.Pointer<ffi.Void>? _finalizerBox;").unwrap();
        writeln!(out).unwrap();
        // A NativeFinalizer, not a Finalizer: it also runs when the isolate group
        // shuts down, as on a Flutter hot restart, so the native object does not
        // outlive the program that created it. The core hands the release to the
        // main thread, wherever the finalizer runs.
        writeln!(out, "  static final _finalizer = ffi.NativeFinalizer(").unwrap();
        writeln!(
            out,
            "    ffi.Native.addressOf<ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>>(\n      {C}.{prefix}handle_finalize,\n    ),"
        )
        .unwrap();
        writeln!(out, "  );").unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  static final _boxedFinalizer = ffi.NativeFinalizer("
        )
        .unwrap();
        writeln!(
            out,
            "    ffi.Native.addressOf<ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>>(\n      {C}.{prefix}handle_finalize_box,\n    ),"
        )
        .unwrap();
        writeln!(out, "  );").unwrap();
        writeln!(out).unwrap();
        render_dart_dispose_doc(out, class);
        writeln!(out, "  void dispose() {{").unwrap();
        writeln!(out, "    if (!_owned || _disposed) return;").unwrap();
        writeln!(out, "    _disposed = true;").unwrap();
        writeln!(out, "    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {{").unwrap();
        writeln!(out, "      _finalizer.detach(this);").unwrap();
        writeln!(out, "    }} else {{").unwrap();
        writeln!(out, "      _boxedFinalizer.detach(this);").unwrap();
        writeln!(out, "      final box = _finalizerBox;").unwrap();
        writeln!(out, "      _finalizerBox = null;").unwrap();
        writeln!(out, "      if (box != null && box != ffi.nullptr) {{").unwrap();
        writeln!(out, "        {C}.{prefix}handle_box_free(box);").unwrap();
        writeln!(out, "      }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(
            out,
            "    {C}.{}(nativeHandle);",
            c_free_symbol(prefix, &class.name)
        )
        .unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out).unwrap();
    } else if class.is_static() {
        writeln!(out, "  {}._();", class.name).unwrap();
    } else {
        // Singletons surface as `.instance` rather than static namespaces so
        // they can implement interfaces and be swapped in tests.
        writeln!(out, "  const {}._();", class.name).unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "  /// The shared instance backed by the native singleton."
        )
        .unwrap();
        writeln!(
            out,
            "  static const {} instance = {}._();",
            class.name, class.name
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for (key, ctor) in symbols::constructors(class)
        .into_iter()
        .zip(&class.constructors)
    {
        render_dart_constructor(out, api, class, &key, ctor, prefix);
    }

    for (key, method) in symbols::class_methods(class).into_iter().zip(&class.methods) {
        render_dart_method(out, api, class, &key, method, header, prefix);
    }

    if instance && class.native_object {
        writeln!(
            out,
            "  /// Platform-specific native object behind this handle."
        )
        .unwrap();
        writeln!(out, "  ffi.Pointer<ffi.Void> get nativeObject =>").unwrap();
        writeln!(
            out,
            "      {C}.{}(nativeHandle);",
            c_native_object_symbol(prefix, &class.name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    if class.name == "Clipboard" || class.name == "ClipboardScope" {
        writeln!(out, "  static bool _validText(String? value) {{\n    if (value == null) return true;\n    final units = value.codeUnits;\n    for (var i = 0; i < units.length; ++i) {{\n      final unit = units[i];\n      if (unit == 0) return false;\n      if (unit >= 0xd800 && unit <= 0xdbff) {{\n        if (++i == units.length || units[i] < 0xdc00 || units[i] > 0xdfff) {{ return false; }}\n      }} else if (unit >= 0xdc00 && unit <= 0xdfff) {{ return false; }}\n    }}\n    return true;\n  }}").unwrap();
    }
    render_dart_async(out, api, class);
    render_dart_listener(out, api, class, prefix);

    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// The static factory a constructor becomes: `create`, `createWithTitle`.
fn dart_constructor_name(class: &Class, ctor: &Constructor) -> String {
    match constructor_suffix(class, ctor) {
        Some(suffix) => format!("create{}", suffix.to_upper_camel_case()),
        None => "create".to_string(),
    }
}

/// `static Window? create(...)`, without the body.
fn dart_constructor_signature(class: &Class, ctor: &Constructor) -> String {
    format!(
        "  static {}? {}({})",
        class.name,
        dart_constructor_name(class, ctor),
        dart_params(&ctor.params)
    )
}

fn render_dart_constructor(
    out: &mut String,
    api: &Api,
    class: &Class,
    key: &str,
    ctor: &Constructor,
    prefix: &str,
) {
    render_dart_constructor_doc(out, api, class, key);
    writeln!(out, "{} {{", dart_constructor_signature(class, ctor)).unwrap();
    render_param_bindings(out, &ctor.params, prefix, "    ");
    writeln!(
        out,
        "    final handle = {C}.{}({});",
        c_constructor_symbol(prefix, class, ctor),
        call_args(&ctor.params, None)
    )
    .unwrap();
    render_param_cleanup(out, &ctor.params, "    ");
    writeln!(out, "    if (handle == 0) return null;").unwrap();
    writeln!(out, "    return {}.fromHandle(handle);", class.name).unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out).unwrap();
}

/// A method's declaration as a property setter, getter or plain method,
/// without the body.
fn dart_method_signature(class: &Class, method: &Method) -> String {
    dart_method_decl(class, method).1
}

/// A method's Dart name (the property name for a getter or setter) and its
/// declaration, without the body.
fn dart_method_decl(class: &Class, method: &Method) -> (String, String) {
    let name = swift_method_name(class, method).to_lower_camel_case();
    let accessor = is_binding_accessor(class, method) && method.params.is_empty();
    // Dart spells accessors as properties, and `GetX` already becomes one; a
    // matching one-argument `SetX` has to follow or the property would be
    // readable but not writable.
    let return_type = dart_return_type(&method.return_type);
    if let Some(name) = dart_setter_name(class, method) {
        let signature = format!(
            "  set {name}({} value)",
            dart_param_type(&method.params[0].ty)
        );
        (name, signature)
    } else if accessor {
        let signature = format!("  {return_type} get {name}");
        (name, signature)
    } else {
        // Singleton methods are instance methods on `.instance`; only a static
        // method of a handle class stays static.
        let prefix_kw = if !class.is_singleton() && method.is_static {
            "  static "
        } else {
            "  "
        };
        let signature = format!(
            "{prefix_kw}{return_type} {name}({})",
            dart_params(&method.params)
        );
        (name, signature)
    }
}

fn dart_method_overrides(api: &Api, class: &Class, method: &Method) -> bool {
    if !class.is_instance() || method.is_static {
        return false;
    }
    let is_setter = dart_setter_name(class, method).is_some();
    let is_getter = !is_setter && is_binding_accessor(class, method) && method.params.is_empty();
    let (name, _) = dart_method_decl(class, method);
    ancestor_methods(api, class)
        .into_iter()
        .any(|(ancestor, base_method)| {
            if base_method.is_static {
                return false;
            }
            let base_is_setter = dart_setter_name(ancestor, base_method).is_some();
            let base_is_getter = !base_is_setter
                && is_binding_accessor(ancestor, base_method)
                && base_method.params.is_empty();
            let (base_name, _) = dart_method_decl(ancestor, base_method);
            base_name == name && base_is_setter == is_setter && base_is_getter == is_getter
        })
}

fn render_dart_method(
    out: &mut String,
    api: &Api,
    class: &Class,
    key: &str,
    method: &Method,
    header: &Header,
    prefix: &str,
) {
    let instance = class.is_instance() && !method.is_static;
    let setter = dart_setter_name(class, method);
    if let Some(doc) = api.docs.get(key) {
        render_dart_doc(out, doc, "  ", setter.is_some(), None);
    }
    if dart_method_overrides(api, class, method) {
        writeln!(out, "  @override").unwrap();
    }
    writeln!(out, "{} {{", dart_method_signature(class, method)).unwrap();

    // The property form renames the single parameter to `value`.
    let params: Vec<Param> = if setter.is_some() {
        vec![Param {
            name: "value".to_string(),
            ty: method.params[0].ty.clone(),
            has_default: false,
        }]
    } else {
        method.params.clone()
    };
    if class.name == "Clipboard" || class.name == "ClipboardScope" {
        let data_invalid = "!_validText(data.text) || !_validText(data.html) || !_validText(data.rtf) || data.filePaths.any((path) => !_validText(path))";
        match method.name.as_str() {
            "Write" => {
                writeln!(out, "    if ({data_invalid}) {{ return false; }}").unwrap();
            }
            "WriteText" => {
                writeln!(out, "    if (!_validText(text)) {{ return false; }}").unwrap();
            }
            "WriteHtml" => {
                writeln!(out, "    if (!_validText(html)) {{ return false; }}").unwrap();
            }
            "WriteRtf" => {
                writeln!(out, "    if (!_validText(rtf)) {{ return false; }}").unwrap();
            }
            "WriteFilePaths" => {
                writeln!(
                    out,
                    "    if (filePaths.any((path) => !_validText(path))) {{ return false; }}"
                )
                .unwrap();
            }
            "WriteFormatBase64" => {
                writeln!(
                    out,
                    "    if (!_validText(format) || !_validText(base64Data)) {{ return false; }}"
                )
                .unwrap();
            }
            "WriteAsync" => {
                writeln!(
                    out,
                    "    if ({data_invalid}) {{ callback(false); return; }}"
                )
                .unwrap();
            }
            "WriteTextAsync" => {
                writeln!(
                    out,
                    "    if (!_validText(text)) {{ callback(false); return; }}"
                )
                .unwrap();
            }
            _ => {}
        }
    }
    render_param_bindings(out, &params, prefix, "    ");
    let receiver = instance.then(|| "nativeHandle".to_string());
    let call = format!(
        "{C}.{}({})",
        c_method_symbol(prefix, class, method),
        call_args(&params, receiver)
    );
    render_return(out, &method.return_type, &call, &params, header, prefix);
    writeln!(out, "  }}").unwrap();
    writeln!(out).unwrap();
}

/// The property name a `SetX(value)` method should use, when the class also
/// exposes the matching `GetX()` as a property. Everything else stays a method:
/// a two-argument setter (`SetSize(size, animate)`) is not a property, and a
/// setter with no getter would read oddly as one.
fn dart_setter_name(class: &Class, method: &Method) -> Option<String> {
    if method.is_static || method.params.len() != 1 {
        return None;
    }
    if !matches!(method.return_type, TypeRef::Void) {
        return None;
    }
    let stem = method.name.strip_prefix("Set")?;
    // The getter may be `GetResizable` or `IsResizable`; the property takes the
    // getter's name so the pair reads as one thing.
    let getter = class.methods.iter().find(|other| {
        other.params.is_empty()
            && is_binding_accessor(class, other)
            && matches!(
                other.binding_name(),
                name if name == stem
                    || name == format!("Is{stem}")
                    || name == format!("Has{stem}")
            )
    })?;
    Some(getter.binding_name().to_lower_camel_case())
}

fn render_dart_listener(out: &mut String, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let c_event = format!("{C}.{}", c_type_name(prefix, &group.name));
    let instance = class.is_instance();
    // Listener registration is an instance method everywhere: handle classes
    // pass their handle, singletons go through `.instance`.
    let keyword = "  ";
    let self_arg = if instance { "nativeHandle, " } else { "" };

    writeln!(
        out,
        "  /// Registers [callback] for every `{}` this `{}` emits.",
        group.name, class.name
    )
    .unwrap();
    writeln!(out, "  ///").unwrap();
    writeln!(
        out,
        "  /// Delivered on the registering isolate, including events from native UI threads."
    )
    .unwrap();
    writeln!(
        out,
        "  /// The callback may return a Future; borrowed handles stay valid until it completes."
    )
    .unwrap();
    writeln!(
        out,
        "  /// Events queued before removal are skipped if their callback has not started."
    )
    .unwrap();
    writeln!(out, "{keyword}{} {{", dart_add_listener_signature(group)).unwrap();
    // The event arrives as `Pointer<Void>` and is cast back in the body: a
    // struct named in a NativeCallable signature crashes gen_snapshot when
    // the registration is dead code after `Platform.isX` folding
    // (dart-lang/sdk#50540, libnativeapi/nativeapi#26).
    writeln!(out, "    final callable = ffi.NativeCallable<\n        ffi.Void Function(ffi.Pointer<ffi.Void>, ffi.Uint64, ffi.Pointer<ffi.Void>)>.listener(").unwrap();
    writeln!(
        out,
        "      (ffi.Pointer<ffi.Void> event, int delivery, ffi.Pointer<ffi.Void> _) {{"
    )
    .unwrap();
    writeln!(out, "        unawaited(NativeCallbacks.deliverEvent(").unwrap();
    writeln!(out, "          delivery,").unwrap();
    writeln!(
        out,
        "          () => event == ffi.nullptr ? null : {}.fromNative(event.cast<{c_event}>().ref),",
        group.name
    )
    .unwrap();
    writeln!(out, "          callback,").unwrap();
    writeln!(out, "        ));").unwrap();
    writeln!(out, "      }},").unwrap();
    writeln!(out, "    );").unwrap();
    writeln!(out, "    return {C}.{}_async({self_arg}callable.nativeFunction.cast(), NativeCallbacks.userData(callable), NativeCallbacks.release);", c_add_listener_symbol(prefix, &class.name)).unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "  /// Unregisters a listener. Returns false if unknown."
    )
    .unwrap();
    writeln!(out, "{keyword}{} =>", DART_REMOVE_LISTENER_SIGNATURE).unwrap();
    writeln!(
        out,
        "      {C}.{}({self_arg}listenerId);",
        c_remove_listener_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out).unwrap();
}

/// Whether a module hands any callback to the C API, and so needs
/// `NativeCallbacks`.
fn header_passes_callbacks(header: &Header) -> bool {
    header
        .structs
        .iter()
        .any(|item| item.fields.iter().any(|field| is_callback(&field.ty)))
        || header.classes.iter().any(|class| {
            class.event.is_some()
                || class
                    .methods
                    .iter()
                    .flat_map(|method| method.params.iter())
                    .chain(
                        class
                            .constructors
                            .iter()
                            .flat_map(|ctor| ctor.params.iter()),
                    )
                    .any(|param| is_callback(&param.ty))
        })
}

// ---------------------------------------------------------------------------
// Parameters and returns
// ---------------------------------------------------------------------------

fn dart_params(params: &[Param]) -> String {
    if params.is_empty() {
        return String::new();
    }
    let rendered: Vec<String> = params
        .iter()
        .map(|param| {
            format!(
                "{} {}",
                dart_param_type(&param.ty),
                param.name.to_lower_camel_case()
            )
        })
        .collect();
    rendered.join(", ")
}

fn dart_param_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::String | TypeRef::CString => "String".to_string(),
        // A shared_ptr parameter accepts null: that is how the C++ API clears
        // an icon or detaches a submenu.
        TypeRef::Object {
            name, shared: true, ..
        } => format!("{name}?"),
        TypeRef::Object { name, .. } => name.clone(),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            "List<String>".to_string()
        }
        TypeRef::Map { .. } => "Map<String, String>".to_string(),
        TypeRef::Callback { params } => {
            format!("void Function({})", dart_callback_args(params))
        }
        TypeRef::Optional { inner } => match inner.as_ref() {
            TypeRef::Callback { params } => {
                format!("void Function({})?", dart_callback_args(params))
            }
            other => format!("{}?", dart_param_type(other)),
        },
        other => dart_field_type(other),
    }
}

fn dart_callback_args(params: &[TypeRef]) -> String {
    params
        .iter()
        .map(dart_field_type)
        .collect::<Vec<_>>()
        .join(", ")
}

/// Locals the call needs: allocated C strings, structs and trampolines.
fn render_param_bindings(out: &mut String, params: &[Param], prefix: &str, indent: &str) {
    for param in params {
        let name = param.name.to_lower_camel_case();
        match &param.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(
                    out,
                    "{indent}final {name}Native = {name}.toNativeUtf8().cast<ffi.Char>();"
                )
                .unwrap();
            }
            TypeRef::Struct {
                name: type_name, ..
            } => match host_type(type_name) {
                Some(host) => {
                    writeln!(
                        out,
                        "{indent}final {name}Pointer = pkg_ffi.calloc<{C}.{}>();",
                        c_type_name(prefix, type_name)
                    )
                    .unwrap();
                    for (field, getter) in host.fields {
                        writeln!(
                            out,
                            "{indent}{name}Pointer.ref.{field} = {};",
                            fill(getter, &name)
                        )
                        .unwrap();
                    }
                }
                None => {
                    writeln!(out, "{indent}final {name}Pointer = {name}.allocNative();").unwrap();
                }
            },
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct {
                    name: type_name, ..
                } = element.as_ref()
                else {
                    unreachable!()
                };
                let c_ty = c_type_name(prefix, type_name);
                match host_type(type_name) {
                    Some(host) => {
                        writeln!(
                            out,
                            "{indent}final {name}Buffer = {name}.isEmpty\n{indent}    ? ffi.nullptr.cast<{C}.{c_ty}>()\n{indent}    : pkg_ffi.calloc<{C}.{c_ty}>({name}.length);"
                        )
                        .unwrap();
                        writeln!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{").unwrap();
                        writeln!(out, "{indent}  final item = {name}[i];").unwrap();
                        for (field, getter) in host.fields {
                            writeln!(
                                out,
                                "{indent}  {name}Buffer[i].{field} = {};",
                                fill(getter, "item")
                            )
                            .unwrap();
                        }
                        writeln!(out, "{indent}}}").unwrap();
                    }
                    None => {
                        writeln!(
                            out,
                            "{indent}final {name}ItemPointers = [for (final item in {name}) item.allocNative()];"
                        )
                        .unwrap();
                        writeln!(
                            out,
                            "{indent}final {name}Buffer = {name}.isEmpty\n{indent}    ? ffi.nullptr.cast<{C}.{c_ty}>()\n{indent}    : pkg_ffi.calloc<{C}.{c_ty}>({name}.length);"
                        )
                        .unwrap();
                        writeln!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{").unwrap();
                        writeln!(out, "{indent}  {name}Buffer[i] = {name}ItemPointers[i].ref;")
                            .unwrap();
                        writeln!(out, "{indent}}}").unwrap();
                    }
                }
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(
                    out,
                    "{indent}final {name}Items = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);"
                )
                .unwrap();
                writeln!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{").unwrap();
                writeln!(
                    out,
                    "{indent}  {name}Items[i] = {name}[i].toNativeUtf8().cast<ffi.Char>();"
                )
                .unwrap();
                writeln!(out, "{indent}}}").unwrap();
                writeln!(
                    out,
                    "{indent}final {name}List = pkg_ffi.calloc<{C}.native_string_list_t>();"
                )
                .unwrap();
                writeln!(out, "{indent}{name}List.ref.items = {name}Items;").unwrap();
                writeln!(out, "{indent}{name}List.ref.count = {name}.length;").unwrap();
            }
            TypeRef::Map { .. } => {
                writeln!(
                    out,
                    "{indent}final {name}Keys = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}final {name}Values = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);"
                )
                .unwrap();
                writeln!(out, "{indent}var {name}Index = 0;").unwrap();
                writeln!(out, "{indent}{name}.forEach((key, value) {{").unwrap();
                writeln!(
                    out,
                    "{indent}  {name}Keys[{name}Index] = key.toNativeUtf8().cast<ffi.Char>();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}  {name}Values[{name}Index] = value.toNativeUtf8().cast<ffi.Char>();"
                )
                .unwrap();
                writeln!(out, "{indent}  {name}Index++;").unwrap();
                writeln!(out, "{indent}}});").unwrap();
                writeln!(
                    out,
                    "{indent}final {name}Map = pkg_ffi.calloc<{C}.native_string_map_t>();"
                )
                .unwrap();
                writeln!(out, "{indent}{name}Map.ref.keys = {name}Keys;").unwrap();
                writeln!(out, "{indent}{name}Map.ref.values = {name}Values;").unwrap();
                writeln!(out, "{indent}{name}Map.ref.count = {name}.length;").unwrap();
            }
            TypeRef::Callback { params: args } => {
                render_callback_binding(out, &name, args, indent, false);
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    writeln!(
                        out,
                        "{indent}final {name}Native = {name} == null\n{indent}    ? ffi.nullptr\n{indent}    : {name}.toNativeUtf8().cast<ffi.Char>();"
                    )
                    .unwrap();
                }
                TypeRef::Struct {
                    name: type_name, ..
                } => match host_type(type_name) {
                    Some(host) => {
                        writeln!(
                            out,
                            "{indent}final {name}Pointer = {name} == null\n{indent}    ? ffi.nullptr\n{indent}    : pkg_ffi.calloc<{C}.{}>();",
                            c_type_name(prefix, type_name)
                        )
                        .unwrap();
                        writeln!(out, "{indent}if ({name} != null) {{").unwrap();
                        for (field, getter) in host.fields {
                            writeln!(
                                out,
                                "{indent}  {name}Pointer.ref.{field} = {};",
                                fill(getter, &name)
                            )
                            .unwrap();
                        }
                        writeln!(out, "{indent}}}").unwrap();
                    }
                    None => {
                        writeln!(
                            out,
                            "{indent}final {name}Pointer = {name}?.allocNative() ?? ffi.nullptr;"
                        )
                        .unwrap();
                    }
                },
                TypeRef::Callback { params: args } => {
                    render_callback_binding(out, &name, args, indent, true);
                }
                _ => {}
            },
            _ => {}
        }
    }
}

fn render_callback_binding(
    out: &mut String,
    name: &str,
    params: &[TypeRef],
    indent: &str,
    optional: bool,
) {
    if callback_has_payload(params) {
        render_dart_payload_callback(out, name, params, indent, optional);
        return;
    }
    let c_args: Vec<String> = params
        .iter()
        .map(dart_native_type)
        .chain(std::iter::once("ffi.Pointer<ffi.Void>".to_string()))
        .collect();
    let dart_args: Vec<String> = params
        .iter()
        .enumerate()
        .map(|(index, ty)| format!("{} arg{index}", dart_field_type(ty)))
        .chain(std::iter::once("ffi.Pointer<ffi.Void> _".to_string()))
        .collect();
    let forwarded: Vec<String> = (0..params.len()).map(|i| format!("arg{i}")).collect();

    let guard = if optional {
        format!("{name} == null ? null : ")
    } else {
        String::new()
    };
    writeln!(
        out,
        "{indent}final {name}Callable = {guard}ffi.NativeCallable<\n{indent}    ffi.Void Function({})>.listener(",
        c_args.join(", ")
    )
    .unwrap();
    writeln!(out, "{indent}  ({}) {{", dart_args.join(", ")).unwrap();
    writeln!(out, "{indent}    {name}({});", forwarded.join(", ")).unwrap();
    writeln!(out, "{indent}  }},").unwrap();
    writeln!(out, "{indent});").unwrap();
}

/// Frees whatever `render_param_bindings` allocated, after the call.
fn render_param_cleanup(out: &mut String, params: &[Param], indent: &str) {
    for param in params {
        let name = param.name.to_lower_camel_case();
        match &param.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}Native);").unwrap();
            }
            TypeRef::Struct {
                name: type_name, ..
            } => {
                if host_type(type_name).is_some() {
                    writeln!(out, "{indent}pkg_ffi.calloc.free({name}Pointer);").unwrap();
                } else {
                    writeln!(out, "{indent}{type_name}.freeNative({name}Pointer);").unwrap();
                }
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct {
                    name: type_name, ..
                } = element.as_ref()
                else {
                    unreachable!()
                };
                if host_type(type_name).is_none() {
                    writeln!(
                        out,
                        "{indent}for (final itemPointer in {name}ItemPointers) {{"
                    )
                    .unwrap();
                    writeln!(out, "{indent}  {type_name}.freeNative(itemPointer);").unwrap();
                    writeln!(out, "{indent}}}").unwrap();
                }
                writeln!(out, "{indent}if ({name}Buffer != ffi.nullptr) {{").unwrap();
                writeln!(out, "{indent}  pkg_ffi.calloc.free({name}Buffer);").unwrap();
                writeln!(out, "{indent}}}").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{").unwrap();
                writeln!(out, "{indent}  pkg_ffi.calloc.free({name}Items[i]);").unwrap();
                writeln!(out, "{indent}}}").unwrap();
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}Items);").unwrap();
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}List);").unwrap();
            }
            TypeRef::Map { .. } => {
                writeln!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{").unwrap();
                writeln!(out, "{indent}  pkg_ffi.calloc.free({name}Keys[i]);").unwrap();
                writeln!(out, "{indent}  pkg_ffi.calloc.free({name}Values[i]);").unwrap();
                writeln!(out, "{indent}}}").unwrap();
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}Keys);").unwrap();
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}Values);").unwrap();
                writeln!(out, "{indent}pkg_ffi.calloc.free({name}Map);").unwrap();
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    writeln!(
                        out,
                        "{indent}if ({name}Native != ffi.nullptr) pkg_ffi.calloc.free({name}Native);"
                    )
                    .unwrap();
                }
                TypeRef::Struct {
                    name: type_name, ..
                } => {
                    let free = if host_type(type_name).is_some() {
                        format!("pkg_ffi.calloc.free({name}Pointer)")
                    } else {
                        format!("{type_name}.freeNative({name}Pointer.cast())")
                    };
                    writeln!(
                        out,
                        "{indent}if ({name}Pointer != ffi.nullptr) {{\n{indent}  {free};\n{indent}}}"
                    )
                    .unwrap();
                }
                _ => {}
            },
            _ => {}
        }
    }
}

fn call_args(params: &[Param], receiver: Option<String>) -> String {
    let mut args: Vec<String> = receiver.into_iter().collect();
    for param in params {
        let name = param.name.to_lower_camel_case();
        match &param.ty {
            TypeRef::String | TypeRef::CString => args.push(format!("{name}Native")),
            TypeRef::Object { shared: true, .. } => args.push(format!("{name}?.nativeHandle ?? 0")),
            TypeRef::Object { .. } => args.push(format!("{name}.nativeHandle")),
            TypeRef::Struct { .. } => args.push(format!("{name}Pointer.ref")),
            TypeRef::Enum { .. } => args.push(format!("{name}.raw")),
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                args.push(format!("{name}Buffer"));
                args.push(format!("{name}.length"));
            }
            TypeRef::Vector { .. } => args.push(format!("{name}List.ref")),
            TypeRef::Map { .. } => args.push(format!("{name}Map.ref")),
            TypeRef::Callback { .. } => {
                args.push(format!("{name}Callable.nativeFunction.cast()"));
                args.push(format!("NativeCallbacks.userData({name}Callable)"));
                args.push("NativeCallbacks.release".to_string());
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => args.push(format!("{name}Native")),
                TypeRef::Object { .. } => args.push(format!("{name}?.nativeHandle ?? 0")),
                TypeRef::Struct { .. } => args.push(format!("{name}Pointer.cast()")),
                TypeRef::Callback { .. } => {
                    args.push(format!("{name}Callable?.nativeFunction.cast() ?? ffi.nullptr"));
                    args.push(format!("NativeCallbacks.userData({name}Callable)"));
                    args.push("NativeCallbacks.release".to_string());
                }
                _ => args.push(name),
            },
            _ => args.push(name),
        }
    }
    args.join(", ")
}

fn render_return(
    out: &mut String,
    ty: &TypeRef,
    call: &str,
    params: &[Param],
    header: &Header,
    prefix: &str,
) {
    let needs_cleanup = params.iter().any(|param| {
        matches!(
            param.ty.unwrap_optional(),
            TypeRef::String
                | TypeRef::CString
                | TypeRef::Struct { .. }
                | TypeRef::Vector { .. }
                | TypeRef::Map { .. }
        )
    });

    match ty {
        TypeRef::Void => {
            writeln!(out, "    {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
        }
        TypeRef::String | TypeRef::CString => {
            writeln!(out, "    final resultPointer = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    if (resultPointer == ffi.nullptr) return null;").unwrap();
            writeln!(
                out,
                "    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();"
            )
            .unwrap();
            writeln!(out, "    {C}.{STRING_FREE_FN}(resultPointer);").unwrap();
            writeln!(out, "    return result;").unwrap();
        }
        TypeRef::Struct { name, .. } => {
            writeln!(out, "    final raw = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            if let Some(host) = host_type(name) {
                writeln!(out, "    return {};", fill(host.from_raw, "raw")).unwrap();
                return;
            }
            let owns = header
                .structs
                .iter()
                .any(|item| item.name == *name && struct_has_owned_fields(item));
            if owns {
                writeln!(out, "    final result = {name}.fromNative(raw);").unwrap();
                writeln!(
                    out,
                    "    final rawPointer = pkg_ffi.calloc<{C}.{}>();",
                    c_type_name(prefix, name)
                )
                .unwrap();
                writeln!(out, "    rawPointer.ref = raw;").unwrap();
                writeln!(out, "    {C}.{}(rawPointer);", c_free_symbol(prefix, name)).unwrap();
                writeln!(out, "    pkg_ffi.calloc.free(rawPointer);").unwrap();
                writeln!(out, "    return result;").unwrap();
            } else {
                writeln!(out, "    return {name}.fromNative(raw);").unwrap();
            }
        }
        TypeRef::Enum { name, .. } => {
            writeln!(out, "    final raw = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    return {name}.fromValue(raw.value);").unwrap();
        }
        TypeRef::Object { name, .. } => {
            writeln!(out, "    final handle = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    if (handle == 0) return null;").unwrap();
            writeln!(out, "    return {name}.fromHandle(handle);").unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(out, "    final list = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    final items = <String>[];").unwrap();
            writeln!(out, "    if (list.items != ffi.nullptr) {{").unwrap();
            writeln!(out, "      for (var i = 0; i < list.count; i++) {{").unwrap();
            writeln!(out, "        final item = list.items[i];").unwrap();
            writeln!(
                out,
                "        items.add(item == ffi.nullptr ? '' : item.cast<pkg_ffi.Utf8>().toDartString());"
            )
            .unwrap();
            writeln!(out, "      }}").unwrap();
            writeln!(out, "    }}").unwrap();
            writeln!(
                out,
                "    final listPointer = pkg_ffi.calloc<{C}.native_string_list_t>();"
            )
            .unwrap();
            writeln!(out, "    listPointer.ref = list;").unwrap();
            writeln!(out, "    {C}.{STRING_LIST_FREE_FN}(listPointer);").unwrap();
            writeln!(out, "    pkg_ffi.calloc.free(listPointer);").unwrap();
            writeln!(out, "    return items;").unwrap();
        }
        TypeRef::Vector { element } => {
            if let TypeRef::Enum { name, .. } = element.as_ref() {
                writeln!(out, "    final list = {call};").unwrap();
                if needs_cleanup {
                    render_param_cleanup(out, params, "    ");
                }
                writeln!(out, "    final items = <{name}>[];").unwrap();
                writeln!(out, "    if (list.values != ffi.nullptr) {{").unwrap();
                writeln!(out, "      for (var i = 0; i < list.count; i++) {{").unwrap();
                writeln!(out, "        items.add({name}.fromValue(list.values[i]));").unwrap();
                writeln!(out, "      }}").unwrap();
                writeln!(out, "    }}").unwrap();
                writeln!(
                    out,
                    "    final listPointer = pkg_ffi.calloc<{C}.{}>();",
                    codegen_shared::naming::c_list_type_name(prefix, name)
                )
                .unwrap();
                writeln!(out, "    listPointer.ref = list;").unwrap();
                writeln!(
                    out,
                    "    {C}.{}(listPointer);",
                    c_list_free_symbol(prefix, name)
                )
                .unwrap();
                writeln!(out, "    pkg_ffi.calloc.free(listPointer);").unwrap();
                writeln!(out, "    return items;").unwrap();
                return;
            }
            let TypeRef::Object { name, .. } = element.as_ref() else {
                writeln!(out, "    return {call};").unwrap();
                return;
            };
            let field = c_list_field(name);
            writeln!(out, "    final list = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    final items = <{name}>[];").unwrap();
            writeln!(out, "    if (list.{field} != ffi.nullptr) {{").unwrap();
            writeln!(out, "      for (var i = 0; i < list.count; i++) {{").unwrap();
            writeln!(out, "        final handle = list.{field}[i];").unwrap();
            writeln!(
                out,
                "        if (handle != 0) items.add({name}.fromHandle(handle));"
            )
            .unwrap();
            writeln!(out, "      }}").unwrap();
            writeln!(out, "    }}").unwrap();
            writeln!(
                out,
                "    final listPointer = pkg_ffi.calloc<{C}.{}>();",
                codegen_shared::naming::c_list_type_name(prefix, name)
            )
            .unwrap();
            writeln!(out, "    listPointer.ref = list;").unwrap();
            writeln!(
                out,
                "    // The handles now belong to `items`; free just the array."
            )
            .unwrap();
            writeln!(
                out,
                "    {C}.{}(listPointer);",
                c_list_release_symbol(prefix, name)
            )
            .unwrap();
            writeln!(out, "    pkg_ffi.calloc.free(listPointer);").unwrap();
            writeln!(out, "    return items;").unwrap();
        }
        TypeRef::Map { .. } => {
            writeln!(out, "    final raw = {call};").unwrap();
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            writeln!(out, "    final entries = <String, String>{{}};").unwrap();
            writeln!(out, "    for (var i = 0; i < raw.count; i++) {{").unwrap();
            writeln!(out, "      final key = raw.keys[i];").unwrap();
            writeln!(out, "      if (key == ffi.nullptr) continue;").unwrap();
            writeln!(out, "      final value = raw.values[i];").unwrap();
            writeln!(
                out,
                "      entries[key.cast<pkg_ffi.Utf8>().toDartString()] = value == ffi.nullptr\n          ? ''\n          : value.cast<pkg_ffi.Utf8>().toDartString();"
            )
            .unwrap();
            writeln!(out, "    }}").unwrap();
            writeln!(
                out,
                "    final rawPointer = pkg_ffi.calloc<{C}.native_string_map_t>();"
            )
            .unwrap();
            writeln!(out, "    rawPointer.ref = raw;").unwrap();
            writeln!(out, "    {C}.{STRING_MAP_FREE_FN}(rawPointer);").unwrap();
            writeln!(out, "    pkg_ffi.calloc.free(rawPointer);").unwrap();
            writeln!(out, "    return entries;").unwrap();
        }
        TypeRef::Optional { inner } => render_return(out, inner, call, params, header, prefix),
        _ => {
            if needs_cleanup {
                writeln!(out, "    final result = {call};").unwrap();
                render_param_cleanup(out, params, "    ");
                writeln!(out, "    return result;").unwrap();
            } else {
                writeln!(out, "    return {call};").unwrap();
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Types
// ---------------------------------------------------------------------------

fn dart_return_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Void => "void".to_string(),
        other => dart_field_type(other),
    }
}

fn dart_field_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Void => "void".to_string(),
        TypeRef::Bool => "bool".to_string(),
        TypeRef::Int { .. } => "int".to_string(),
        TypeRef::Float { .. } => "double".to_string(),
        TypeRef::String | TypeRef::CString => "String?".to_string(),
        TypeRef::Alias { name, .. } => name.clone(),
        TypeRef::Enum { name, .. } => name.clone(),
        TypeRef::Struct { name, .. } => match host_type(name) {
            Some(host) => host.dart.to_string(),
            None => name.clone(),
        },
        TypeRef::Object { name, .. } => format!("{name}?"),
        TypeRef::Vector { element } => format!("List<{}>", dart_element_type(element)),
        TypeRef::Map { .. } => "Map<String, String>".to_string(),
        TypeRef::Optional { inner } => {
            let base = dart_field_type(inner);
            if base.ends_with('?') {
                base
            } else {
                format!("{base}?")
            }
        }
        TypeRef::RawPointer => "ffi.Pointer<ffi.Void>".to_string(),
        TypeRef::Callback { params } => format!("void Function({})?", dart_callback_args(params)),
        TypeRef::Unsupported { .. } => "Object?".to_string(),
    }
}

fn dart_element_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Object { name, .. } => name.clone(),
        TypeRef::String | TypeRef::CString => "String".to_string(),
        other => dart_field_type(other),
    }
}

/// How a callback argument arrives across `dart:ffi`.
fn dart_native_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Bool => "ffi.Bool".to_string(),
        TypeRef::Float { name } if name == "float" => "ffi.Float".to_string(),
        TypeRef::Float { .. } => "ffi.Double".to_string(),
        TypeRef::Alias { underlying, .. } => dart_native_type(underlying),
        TypeRef::Int { name } => match name.as_str() {
            "char" | "signed char" => "ffi.Char",
            "short" => "ffi.Short",
            "long" => "ffi.Long",
            "long long" => "ffi.LongLong",
            "unsigned char" => "ffi.UnsignedChar",
            "unsigned short" => "ffi.UnsignedShort",
            "unsigned int" => "ffi.UnsignedInt",
            "unsigned long" => "ffi.UnsignedLong",
            "unsigned long long" => "ffi.UnsignedLongLong",
            _ => "ffi.Int",
        }
        .to_string(),
        _ => "ffi.Pointer<ffi.Void>".to_string(),
    }
}

/// Reads one value out of its C form.
fn dart_from_native(ty: &TypeRef, access: &str) -> String {
    match ty {
        TypeRef::Optional { inner } => dart_from_native(inner, access),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Enum { .. }) => format!("{access}.values == ffi.nullptr ? <{}>[] : [for (var i = 0; i < {access}.count; ++i) {}.fromValue({access}.values[i]) ]", element.named_type().unwrap(), element.named_type().unwrap()),
        TypeRef::String | TypeRef::CString => format!(
            "{access} == ffi.nullptr ? null : {access}.cast<pkg_ffi.Utf8>().toDartString()"
        ),
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => format!(
            "{access}.items == ffi.nullptr ? <String>[] : [for (var i = 0; i < {access}.count; i++) {access}.items[i] == ffi.nullptr ? '' : {access}.items[i].cast<pkg_ffi.Utf8>().toDartString()]"
        ),
        // In a struct, ffigen types a C enum as a plain int; only parameters and
        // returns get the generated Dart enum.
        TypeRef::Enum { name, .. } => format!("{name}.fromValue({access})"),
        TypeRef::Struct { name, .. } => match host_type(name) {
            Some(host) => fill(host.from_raw, access),
            None => format!("{name}.fromNative({access})"),
        },
        // Borrowed for the callback's duration only, so it must not be attached
        // to the finalizer that would release it.
        TypeRef::Object { name, .. } => format!("{name}.borrowed({access})"),
        _ => access.to_string(),
    }
}

fn dart_enum_case(name: &str) -> String {
    let case = name.strip_prefix('k').unwrap_or(name).to_lower_camel_case();
    // PascalCase C++ names such as Default become reserved Dart identifiers.
    // Escape enum constants consistently at both declarations and references.
    // Contextual keywords (e.g. async) remain usable; await/yield are escaped
    // so references work inside async/generator functions too.
    match case.as_str() {
        "assert" | "await" | "break" | "case" | "catch" | "class" | "const" | "continue"
        | "default" | "do" | "else" | "enum" | "extends" | "false" | "final" | "finally"
        | "for" | "if" | "in" | "is" | "new" | "null" | "rethrow" | "return" | "super"
        | "switch" | "this" | "throw" | "true" | "try" | "var" | "void" | "while" | "with"
        | "yield" => format!("{case}_"),
        _ => case,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use codegen_shared::ir::EnumVariant;

    #[test]
    fn reserved_enum_cases_are_escaped_in_declarations_and_conversions() {
        let item = Enum {
            name: "WindowCornerPreference".into(),
            qualified_name: "nativeapi::WindowCornerPreference".into(),
            variants: vec![
                EnumVariant {
                    name: "Default".into(),
                    value: 0,
                },
                EnumVariant {
                    name: "RoundSmall".into(),
                    value: 3,
                },
            ],
        };
        let api = Api {
            headers: vec![],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let mut out = String::new();
        render_dart_enum(&mut out, &api, &item, "native", false);
        assert!(out.contains("default_(0),"));
        assert!(out.contains("0 => WindowCornerPreference.default_,"));
        assert!(out.contains("_ => WindowCornerPreference.default_,"));
        assert!(out.contains("roundSmall(3);"));
        assert_eq!(dart_enum_case("Class"), "class_");
        assert_eq!(dart_enum_case("kDefault"), "default_");
        assert_eq!(dart_enum_case("Await"), "await_");
    }
}

fn dart_owned_from_native(ty: &TypeRef, access: &str) -> String {
    if let TypeRef::Object { name, .. } = ty {
        format!(
            "(() {{ final retained = {access} == 0 ? 0 : {C}.native_handle_retain({access}); return retained == 0 ? null : {name}.fromHandle(retained); }})()"
        )
    } else {
        dart_from_native(ty, access)
    }
}
fn render_dart_payload_callback(
    out: &mut String,
    name: &str,
    params: &[TypeRef],
    indent: &str,
    optional: bool,
) {
    let mut native_args = Vec::new();
    let mut args = Vec::new();
    let mut values = Vec::new();
    let mut ptr_checks = Vec::new();
    for (i, ty) in params.iter().enumerate() {
        let native = match ty {
            TypeRef::Optional { .. } | TypeRef::String | TypeRef::CString => {
                "ffi.Pointer<ffi.Char>".into()
            }
            TypeRef::Object { .. } => "ffi.Uint64".into(),
            // Struct payloads cross as `Pointer<Void>`, as in
            // `render_dart_listener` (dart-lang/sdk#50540).
            TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. } => {
                "ffi.Pointer<ffi.Void>".into()
            }
            _ => dart_native_type(ty),
        };
        let dart = match ty {
            TypeRef::Bool => "bool".into(),
            TypeRef::Object { .. } | TypeRef::Int { .. } | TypeRef::Enum { .. } => "int".into(),
            _ => native.clone(),
        };
        native_args.push(native);
        args.push(format!("{dart} arg{i}"));
        let access = if matches!(
            ty,
            TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
        ) {
            ptr_checks.push(format!("if (arg{i} == ffi.nullptr) return;"));
            format!("arg{i}.cast<{C}.{}>().ref", c_field_type(ty, "native_"))
        } else {
            format!("arg{i}")
        };
        values.push(dart_owned_from_native(ty, &access));
    }
    native_args.extend(["ffi.Uint64".into(), "ffi.Pointer<ffi.Void>".into()]);
    args.extend(["int delivery".into(), "ffi.Pointer<ffi.Void> _".into()]);
    let guard = if optional {
        format!("{name} == null ? null : ")
    } else {
        String::new()
    };
    let null_guards = if ptr_checks.is_empty() {
        String::new()
    } else {
        format!("{indent}    {}\n", ptr_checks.join(" "))
    };
    writeln!(
        out,
        "{indent}final {name}Callable = {guard}ffi.NativeCallable<ffi.Void Function({})>.listener(({}) {{\n{indent}  var accept = false;\n{indent}  try {{\n{indent}    if (!{C}.native_event_delivery_is_active(delivery)) return;\n{null_guards}{indent}    {name}({});\n{indent}    accept = true;\n{indent}  }} finally {{ {C}.native_event_delivery_complete(delivery, accept); }}\n{indent}}});",
        native_args.join(", "),
        args.join(", "),
        values.join(", ")
    )
    .unwrap();
}

fn render_dart_async(out: &mut String, api: &Api, class: &Class) {
    for (key, method) in symbols::class_methods(class).into_iter().zip(&class.methods) {
        if let Some((name, ty)) = dart_async_method(method) {
            writeln!(out, "  /// Asynchronous [Future]-based version of [{name}].").unwrap();
            if let Some(doc) = api.docs.get(&key) {
                if !doc.summary.is_empty() {
                    writeln!(out, "  ///").unwrap();
                    write_dart_doc_lines(out, &sanitize_dart_markdown(&doc.summary), "  ");
                }
            }
            writeln!(out, "  {} {{\n    final completer = Completer<{ty}>();\n    {name}((success, value) {{\n      if (success) {{ completer.complete(value); }}\n      else {{ completer.completeError(StateError('Clipboard operation failed')); }}\n    }});\n    return completer.future;\n  }}", dart_async_signature(&name, &ty)).unwrap();
        }
    }
}

/// A method whose only parameter is a `(bool success, T value)` callback also
/// gets a `Future<T>` form. Returns the method's Dart name and `T`.
fn dart_async_method(method: &Method) -> Option<(String, String)> {
    let [Param {
        ty: TypeRef::Callback { params },
        ..
    }] = method.params.as_slice()
    else {
        return None;
    };
    if params.len() == 2 && matches!(params[0], TypeRef::Bool) && callback_has_payload(params) {
        Some((
            method.binding_name().to_lower_camel_case(),
            dart_field_type(&params[1]),
        ))
    } else {
        None
    }
}

/// `Future<String?> readTextAsync()`, without the body.
fn dart_async_signature(name: &str, ty: &str) -> String {
    format!("Future<{ty}> {name}Async()")
}

// ---------------------------------------------------------------------------
// Declaration heads, shared by the renderers and `reference`
// ---------------------------------------------------------------------------

/// Whether this header is the one that declares `alias` (an alias several
/// headers use is declared once).
fn alias_emitted(origins: &TypeOrigins, header: &Header, alias: &Alias) -> bool {
    origins.get(&alias.name).map(String::as_str) == Some(header.stem.as_str())
}

fn dart_alias_decl(alias: &Alias) -> String {
    format!("typedef {} = int", alias.name)
}

fn dart_enum_head(item: &Enum) -> String {
    format!("enum {}", item.name)
}

/// `hidden(1)`, without the separator.
fn dart_enum_variant_decl(variant: &EnumVariant) -> String {
    format!("{}({})", dart_enum_case(&variant.name), variant.value)
}

fn dart_struct_head(item: &Struct) -> String {
    format!("class {}", item.name)
}

fn dart_struct_field_decl(field: &Field) -> String {
    format!(
        "final {} {}",
        dart_field_type(&field.ty),
        field.name.to_lower_camel_case()
    )
}

fn dart_event_group_head(group: &EventGroup) -> String {
    format!("sealed class {}", group.name)
}

/// A field every variant carries, readable on the group without matching.
fn dart_event_common_decl(field: &Field) -> String {
    format!(
        "{} get {}",
        dart_event_field_type(&field.ty),
        field.name.to_lower_camel_case()
    )
}

fn dart_event_variant_head(group: &EventGroup, variant: &EventVariant) -> String {
    format!(
        "final class {} extends {}",
        event_variant_class(variant),
        group.name
    )
}

fn dart_event_field_decl(field: &Field) -> String {
    format!(
        "final {} {}",
        dart_event_field_type(&field.ty),
        field.name.to_lower_camel_case()
    )
}

fn dart_class_head(class: &Class) -> String {
    if let Some(base) = &class.base {
        // A derived class shares its base's handle plumbing: the C ABI resolves
        // this handle as the base too, so inherited methods just work.
        format!("class {} extends {base}", class.name)
    } else if class.is_instance() {
        // Finalizable keeps the object alive while a call still uses its handle.
        format!("class {} implements ffi.Finalizable", class.name)
    } else {
        format!("class {}", class.name)
    }
}

fn dart_add_listener_signature(group: &EventGroup) -> String {
    format!(
        "ListenerId addListener(FutureOr<void> Function({}) callback)",
        group.name
    )
}

const DART_REMOVE_LISTENER_SIGNATURE: &str = "bool removeListener(ListenerId listenerId)";

// ---------------------------------------------------------------------------
// API reference
// ---------------------------------------------------------------------------

/// Signatures this generator emits, keyed by `codegen_shared::symbols`. Only
/// the native modules count; the web mirror declares a subset of the same.
pub fn reference(api: &Api, origins: &TypeOrigins, _prefix: &str) -> Reference {
    struct Emitter<'a> {
        origins: &'a TypeOrigins,
    }
    impl crate::reference::ReferenceEmitter for Emitter<'_> {
        fn alias(
            &mut self,
            header: &Header,
            alias: &Alias,
            _already_present: bool,
        ) -> Option<(String, String)> {
            alias_emitted(self.origins, header, alias)
                .then(|| (alias.name.clone(), dart_alias_decl(alias)))
        }
        fn enum_head(&mut self, item: &Enum) -> Option<(String, String)> {
            Some((item.name.clone(), dart_enum_head(item)))
        }
        fn enum_variant(&mut self, item: &Enum, variant: &EnumVariant) -> Option<(String, String)> {
            Some((
                format!("{}.{}", item.name, dart_enum_case(&variant.name)),
                dart_enum_variant_decl(variant),
            ))
        }
        fn struct_head(&mut self, item: &Struct) -> Option<(String, String)> {
            host_type(&item.name)
                .is_none()
                .then(|| (item.name.clone(), dart_struct_head(item)))
        }
        fn struct_field(&mut self, _item: &Struct, field: &Field) -> Option<(String, String)> {
            Some((
                field.name.to_lower_camel_case(),
                dart_struct_field_decl(field),
            ))
        }
        fn event_group_head(&mut self, group: &EventGroup) -> Option<(String, String)> {
            Some((group.name.clone(), dart_event_group_head(group)))
        }
        fn event_common_field(
            &mut self,
            _group: &EventGroup,
            field: &Field,
        ) -> Option<(String, String)> {
            Some((
                field.name.to_lower_camel_case(),
                dart_event_common_decl(field),
            ))
        }
        fn event_variant_head(
            &mut self,
            group: &EventGroup,
            variant: &EventVariant,
            _index: usize,
        ) -> Option<(String, String)> {
            Some((
                event_variant_class(variant),
                dart_event_variant_head(group, variant),
            ))
        }
        fn event_variant_field(
            &mut self,
            _group: &EventGroup,
            _variant: &EventVariant,
            field: &Field,
        ) -> Option<(String, String)> {
            Some((
                field.name.to_lower_camel_case(),
                dart_event_field_decl(field),
            ))
        }
        fn class_head(&mut self, class: &Class) -> Option<(String, String)> {
            Some((class.name.clone(), dart_class_head(class)))
        }
        fn constructor(&mut self, class: &Class, ctor: &Constructor) -> Option<(String, String)> {
            Some((
                dart_constructor_name(class, ctor),
                dart_constructor_signature(class, ctor)
                    .trim_start()
                    .to_string(),
            ))
        }
        fn class_method(&mut self, class: &Class, method: &Method) -> Option<(String, String)> {
            let (name, signature) = dart_method_decl(class, method);
            let mut signature = signature.trim_start().to_string();
            if let Some((async_name, ty)) = dart_async_method(method) {
                signature.push('\n');
                signature.push_str(&dart_async_signature(&async_name, &ty));
            }
            Some((name, signature))
        }
        fn listener(
            &mut self,
            _class: &Class,
            group: Option<&EventGroup>,
        ) -> Option<(String, String)> {
            let group = group?;
            Some((
                "addListener".to_string(),
                format!(
                    "{}\n{DART_REMOVE_LISTENER_SIGNATURE}",
                    dart_add_listener_signature(group)
                ),
            ))
        }
    }
    crate::reference::collect(api, &mut Emitter { origins })
}

// ---------------------------------------------------------------------------
// Dartdoc rendering from IR `Doc`
// ---------------------------------------------------------------------------

fn render_dart_constructor_doc(out: &mut String, api: &Api, class: &Class, key: &str) {
    let fallback_return = "Returns `null` if the native side failed.";
    if let Some(doc) = api.docs.get(key) {
        render_dart_doc(out, doc, "  ", false, Some(fallback_return));
    } else {
        writeln!(
            out,
            "  /// Creates a new `{}`; returns null if the native side failed.",
            class.name
        )
        .unwrap();
    }
}

fn render_dart_dispose_doc(out: &mut String, class: &Class) {
    if class.native_object {
        writeln!(
            out,
            "  /// Releases the Dart wrapper handle now instead of waiting for garbage"
        )
        .unwrap();
        writeln!(out, "  /// collection.").unwrap();
        writeln!(out, "  ///").unwrap();
        writeln!(
            out,
            "  /// When wrapping an existing native object owned by the host (such as a"
        )
        .unwrap();
        writeln!(
            out,
            "  /// Flutter window), this releases only the wrapper and its listeners and"
        )
        .unwrap();
        writeln!(
            out,
            "  /// does not close or destroy the underlying native object."
        )
        .unwrap();
    } else {
        writeln!(
            out,
            "  /// Releases the handle now instead of at collection."
        )
        .unwrap();
    }
}

fn render_dart_doc(
    out: &mut String,
    doc: &Doc,
    indent: &str,
    setter_param: bool,
    extra_return: Option<&str>,
) {
    let mut blocks: Vec<String> = Vec::new();
    if !doc.summary.is_empty() {
        blocks.push(sanitize_dart_markdown(&doc.summary));
    }
    if !doc.details.is_empty() {
        blocks.push(sanitize_dart_markdown(&doc.details));
    }
    if !doc.params.is_empty() {
        let mut lines = Vec::with_capacity(doc.params.len());
        for param in &doc.params {
            let name = if setter_param && doc.params.len() == 1 {
                "value".to_string()
            } else {
                param.name.to_lower_camel_case()
            };
            let text = sanitize_dart_markdown(&param.text);
            if text.is_empty() {
                lines.push(format!("- `{name}`"));
            } else {
                lines.push(format!("- `{name}`: {text}"));
            }
        }
        blocks.push(lines.join("\n"));
    }
    if let Some(returns) = &doc.returns {
        let text = sanitize_dart_markdown(returns);
        if !text.is_empty() {
            blocks.push(format!("Returns: {text}"));
        }
    } else if let Some(extra) = extra_return {
        blocks.push(extra.to_string());
    }
    for note in &doc.notes {
        let text = sanitize_dart_markdown(&note.text);
        if text.is_empty() {
            continue;
        }
        let label = match note.kind.as_str() {
            "note" => "Note",
            "warning" => "Warning",
            "see" => "See also",
            "thread_safety" => "Thread safety",
            "deprecated" => "Deprecated",
            other => other,
        };
        blocks.push(format!("**{label}:** {text}"));
    }

    if blocks.is_empty() {
        return;
    }
    write_dart_doc_lines(out, &blocks.join("\n\n"), indent);
}

fn write_dart_doc_lines(out: &mut String, text: &str, indent: &str) {
    for line in text.lines() {
        if line.trim().is_empty() {
            writeln!(out, "{indent}///").unwrap();
        } else {
            writeln!(out, "{indent}/// {line}").unwrap();
        }
    }
}

/// Sanitizes prose parsed from C++ Doxygen comments so `dart doc` does not
/// interpret Objective-C/C++ brackets (`[foo]`) as unresolved Dartdoc links
/// or C++ template arguments (`std::shared_ptr<Window>`) as HTML tags.
/// Fenced code blocks and inline code spans are left untouched.
fn sanitize_dart_markdown(input: &str) -> String {
    let mut out = String::with_capacity(input.len());
    let mut in_fence = false;
    for (idx, line) in input.lines().enumerate() {
        if idx > 0 {
            out.push('\n');
        }
        let trimmed = line.trim_start();
        if trimmed.starts_with("```") {
            in_fence = !in_fence;
            out.push_str(line);
            continue;
        }
        if in_fence {
            out.push_str(line);
            continue;
        }
        out.push_str(&sanitize_dart_markdown_line(line));
    }
    out
}

fn sanitize_dart_markdown_line(line: &str) -> String {
    let bytes = line.as_bytes();
    let mut out = String::with_capacity(line.len());
    let mut i = 0;
    let mut in_code = false;
    while i < bytes.len() {
        let ch = line[i..].chars().next().unwrap();
        let ch_len = ch.len_utf8();
        if ch == '`' {
            in_code = !in_code;
            out.push(ch);
            i += ch_len;
            continue;
        }
        if in_code {
            out.push(ch);
            i += ch_len;
            continue;
        }
        if ch == '\\' && i + ch_len < bytes.len() {
            let next = line[i + ch_len..].chars().next().unwrap();
            out.push(ch);
            out.push(next);
            i += ch_len + next.len_utf8();
            continue;
        }
        if ch == '[' {
            // Preserve markdown links `[label](url)` as-is.
            if let Some(close_rel) = line[i + 1..].find(']') {
                let after_close = i + 1 + close_rel + 1;
                if bytes.get(after_close) == Some(&b'(') {
                    if let Some(paren_rel) = line[after_close + 1..].find(')') {
                        let end = after_close + 1 + paren_rel + 1;
                        out.push_str(&line[i..end]);
                        i = end;
                        continue;
                    }
                }
            }
            out.push_str("\\[");
            i += ch_len;
            continue;
        }
        if ch == ']' {
            out.push_str("\\]");
            i += ch_len;
            continue;
        }
        if ch == '<' {
            // Preserve markdown autolinks `<https://...>` and `<http://...>`.
            if line[i..].starts_with("<http://") || line[i..].starts_with("<https://") {
                if let Some(close_rel) = line[i + 1..].find('>') {
                    let end = i + 1 + close_rel + 1;
                    out.push_str(&line[i..end]);
                    i = end;
                    continue;
                }
            }
            out.push_str("&lt;");
            i += ch_len;
            continue;
        }
        if ch == '>' {
            // Preserve blockquote markers at the start of a line.
            if i == 0 || line[..i].trim().is_empty() {
                out.push(ch);
            } else {
                out.push_str("&gt;");
            }
            i += ch_len;
            continue;
        }
        out.push(ch);
        i += ch_len;
    }
    out
}

#[cfg(test)]
mod doc_tests {
    use super::*;
    use codegen_shared::ir::{NoteDoc, ParamDoc};

    #[test]
    fn sanitizes_brackets_and_angles_outside_code_and_links() {
        let input = "Uses [NSApplication sharedApplication] and std::shared_ptr<Window>.\nSee `[raw]` and [docs](https://example.com).\n```cpp\nstd::vector<int> a[2];\n```";
        let got = sanitize_dart_markdown(input);
        assert_eq!(
            got,
            "Uses \\[NSApplication sharedApplication\\] and std::shared_ptr&lt;Window&gt;.\nSee `[raw]` and [docs](https://example.com).\n```cpp\nstd::vector<int> a[2];\n```"
        );
    }

    #[test]
    fn renders_full_doc_comment() {
        let doc = Doc {
            summary: "Wraps a native window.".to_string(),
            details: "Reuses the existing ID.".to_string(),
            params: vec![ParamDoc {
                name: "native_window".to_string(),
                text: "The handle.".to_string(),
            }],
            returns: Some("The wrapper.".to_string()),
            notes: vec![NoteDoc {
                kind: "note".to_string(),
                text: "Host owns the window.".to_string(),
            }],
        };
        let mut out = String::new();
        render_dart_doc(&mut out, &doc, "  ", false, None);
        assert_eq!(
            out,
            concat!(
                "  /// Wraps a native window.\n",
                "  ///\n",
                "  /// Reuses the existing ID.\n",
                "  ///\n",
                "  /// - `nativeWindow`: The handle.\n",
                "  ///\n",
                "  /// Returns: The wrapper.\n",
                "  ///\n",
                "  /// **Note:** Host owns the window.\n",
            )
        );
    }
}
