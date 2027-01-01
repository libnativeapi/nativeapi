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
    header_uses_bytes, is_binding_accessor, is_callback, struct_has_owned_fields,
    swift_method_name, TypeOrigins,
};
use codegen_shared::{emit, GeneratedFile};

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
    emit!(out, "/// Identifies one registered event listener.");
    emit!(out, "typedef ListenerId = int;");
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
import 'dart:typed_data';

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Shared lifecycle base for every native handle-backed wrapper.
abstract class NativeHandle implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  NativeHandle.fromHandle(this.nativeHandle, void Function(int) free)
    : _free = free {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  NativeHandle.borrowed(this.nativeHandle) : _free = null;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final void Function(int)? _free;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>>(
      c.native_handle_finalize,
    ),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>>(
      c.native_handle_finalize_box,
    ),
  );

  /// Releases the underlying native resource immediately rather than waiting
  /// for garbage collection. Safe to call more than once; a no-op on borrowed
  /// wrappers.
  void dispose() {
    final free = _free;
    if (free == null || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    free(nativeHandle);
  }
}

/// Shared C ABI conversion helpers used by generated native modules.
abstract final class NativeFfi {
  static String? fromCString(ffi.Pointer<ffi.Char> ptr) =>
      ptr == ffi.nullptr ? null : ptr.cast<pkg_ffi.Utf8>().toDartString();

  static String? consumeCString(ffi.Pointer<ffi.Char> ptr) {
    if (ptr == ffi.nullptr) return null;
    final result = ptr.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(ptr);
    return result;
  }

  static Uint8List readBytes(c.native_bytes_t raw) {
    if (raw.data == ffi.nullptr || raw.length == 0) return Uint8List(0);
    return Uint8List.fromList(raw.data.asTypedList(raw.length));
  }

  static Uint8List readBytesView(c.native_bytes_view_t raw) {
    if (raw.data == ffi.nullptr || raw.length == 0) return Uint8List(0);
    return Uint8List.fromList(raw.data.asTypedList(raw.length));
  }

  static Uint8List consumeBytes(c.native_bytes_t raw) {
    try {
      return readBytes(raw);
    } finally {
      c.free_native_bytes(raw);
    }
  }

  static ffi.Pointer<ffi.Uint8> allocBytesBuffer(Uint8List bytes) {
    if (bytes.isEmpty) return ffi.nullptr;
    final ptr = pkg_ffi.calloc<ffi.Uint8>(bytes.length);
    ptr.asTypedList(bytes.length).setAll(0, bytes);
    return ptr;
  }

  static List<String> readStringList(c.native_string_list_t list) {
    if (list.items == ffi.nullptr) return <String>[];
    return [
      for (var i = 0; i < list.count; i++)
        list.items[i] == ffi.nullptr
            ? ''
            : list.items[i].cast<pkg_ffi.Utf8>().toDartString(),
    ];
  }

  static List<String> consumeStringList(c.native_string_list_t list) {
    final items = readStringList(list);
    final ptr = pkg_ffi.calloc<c.native_string_list_t>();
    ptr.ref = list;
    c.native_string_list_free(ptr);
    pkg_ffi.calloc.free(ptr);
    return items;
  }

  static Map<String, String> readStringMap(c.native_string_map_t raw) {
    final entries = <String, String>{};
    if (raw.keys != ffi.nullptr && raw.values != ffi.nullptr) {
      for (var i = 0; i < raw.count; i++) {
        final key = raw.keys[i];
        if (key == ffi.nullptr) continue;
        final value = raw.values[i];
        entries[key.cast<pkg_ffi.Utf8>().toDartString()] =
            value == ffi.nullptr ? '' : value.cast<pkg_ffi.Utf8>().toDartString();
      }
    }
    return entries;
  }

  static Map<String, String> consumeStringMap(c.native_string_map_t raw) {
    final entries = readStringMap(raw);
    final ptr = pkg_ffi.calloc<c.native_string_map_t>();
    ptr.ref = raw;
    c.native_string_map_free(ptr);
    pkg_ffi.calloc.free(ptr);
    return entries;
  }

  static T? retainOwned<T>(int handle, T Function(int) wrap) {
    final retained = handle == 0 ? 0 : c.native_handle_retain(handle);
    return retained == 0 ? null : wrap(retained);
  }

  static bool validUtf8String(String? value) {
    if (value == null) return true;
    final units = value.codeUnits;
    for (var i = 0; i < units.length; ++i) {
      final unit = units[i];
      if (unit == 0) return false;
      if (unit >= 0xd800 && unit <= 0xdbff) {
        if (++i == units.length || units[i] < 0xdc00 || units[i] > 0xdfff) {
          return false;
        }
      } else if (unit >= 0xdc00 && unit <= 0xdfff) {
        return false;
      }
    }
    return true;
  }

  static bool validClipboardText(String? value) => validUtf8String(value);
}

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
    paths.push("shared_types.dart".to_string());
    paths.push("support.dart".to_string());
    paths.sort();
    for path in paths {
        emit!(out, "export '{path}';");
    }
    GeneratedFile {
        path: dart_out.join("generated.dart"),
        contents: out,
    }
}

/// Pure-Dart aliases and enums shared between the native FFI and web exports
/// with zero `dart:ffi` dependency.
pub fn generate_shared_types(api: &Api, origins: &TypeOrigins, dart_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    for header in &api.headers {
        for alias in &header.aliases {
            if !alias_emitted(origins, header, alias) {
                continue;
            }
            if let Some(doc) = api.docs.get(&alias.name) {
                render_dart_doc(&mut out, doc, "", false, None);
            }
            emit!(out, "{};\n", dart_alias_decl(alias));
        }
        for item in &header.enums {
            render_dart_enum(&mut out, api, item, "native_", true);
        }
    }
    GeneratedFile {
        path: dart_out.join("shared_types.dart"),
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
// modules only `if (dart.library.ffi)`, and this pure-Dart single-file mirror
// otherwise: shared aliases/enums via `shared_types.dart`, plus structs,
// events and compact `=> _unsupported()` class stubs.

/// Where the web mirror lives, under the generated `lib/src`.
const WEB_DIR: &str = "web";

/// Helper `web/unsupported.dart` shared by `web/generated.dart` and hand-written
/// `run_native_app_web.dart`.
pub fn generate_web_unsupported(dart_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    out.push_str(
        "/// What every platform call does on the web, where nativeapi has no backend.\nNever unsupported() => throw UnsupportedError(\n  'nativeapi is not available on the web. Guard the call with kIsWeb.',\n);\n",
    );
    GeneratedFile {
        path: dart_out.join(WEB_DIR).join("unsupported.dart"),
        contents: out,
    }
}

/// Single-file web mirror (`web/generated.dart`), re-exporting shared pure
/// types and emitting compact structs, events, and unsupported class stubs.
pub fn generate_web_bundle(api: &Api, dart_out: &Path, prefix: &str) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    out.push_str(
        r#"// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:typed_data';

import '../shared_types.dart';
import '../support.dart';
import 'unsupported.dart';

export '../shared_types.dart';
export '../support.dart';

"#,
    );
    for header in &api.headers {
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
    }
    GeneratedFile {
        path: dart_out.join(WEB_DIR).join("generated.dart"),
        contents: out,
    }
}

/// Whether a signature names a raw platform pointer, which has no web form.
fn mentions_raw_pointer<'a>(mut types: impl Iterator<Item = &'a TypeRef>) -> bool {
    types.any(|ty| matches!(ty.unwrap_optional(), TypeRef::RawPointer))
}

fn render_dart_class_web(out: &mut String, api: &Api, class: &Class) {
    let name = &class.name;
    if let Some(base) = &class.base {
        emit!(out, "class {name} extends {base} {{");
        emit!(out, "  {name}.fromHandle(super.nativeHandle) : super.fromHandle();");
        emit!(out, "  {name}.borrowed(super.nativeHandle) : super.borrowed();");
    } else if class.is_instance() {
        emit!(out, "class {name} {{");
        emit!(out, "  {name}.fromHandle(this.nativeHandle);");
        emit!(out, "  {name}.borrowed(this.nativeHandle);");
        emit!(out, "  final int nativeHandle;");
        emit!(out, "  void dispose() => unsupported();");
    } else if class.is_static() {
        emit!(out, "class {name} {{\n  {name}._();");
    } else {
        emit!(out, "class {name} {{");
        emit!(out, "  const {name}._();");
        emit!(out, "  static const {name} instance = {name}._();");
    }

    for ctor in &class.constructors {
        if mentions_raw_pointer(ctor.params.iter().map(|param| &param.ty)) {
            continue;
        }
        emit!(out, "{} => unsupported();", dart_constructor_signature(class, ctor));
    }
    for method in &class.methods {
        let types = method.params.iter().map(|param| &param.ty);
        if mentions_raw_pointer(types.chain(std::iter::once(&method.return_type))) {
            continue;
        }
        if dart_method_overrides(api, class, method) {
            emit!(out, "  @override");
        }
        emit!(out, "{} => unsupported();", dart_method_signature(class, method));
    }
    render_dart_async(out, api, class, true);
    if let Some(group) = emitted_group(api, class) {
        emit!(out, "  {} => unsupported();", dart_add_listener_signature(group));
        emit!(out, "  {DART_REMOVE_LISTENER_SIGNATURE} => unsupported();");
    }
    emit!(out, "}}\n");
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
    emit!(out, "// AUTO-GENERATED. DO NOT EDIT.");
    emit!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    );
    emit!(out);
}

fn generate_dart(api: &Api, header: &Header, origins: &TypeOrigins, prefix: &str) -> String {
    let mut out = String::new();
    write_banner(&mut out);
    emit!(out, "// ignore_for_file: unused_import, unnecessary_import");
    emit!(out);
    if header.classes.iter().any(|class| class.event.is_some()) {
        emit!(out, "import 'dart:async' hide Timer;");
    }
    emit!(out, "import 'dart:ffi' as ffi;");
    if header_uses_bytes(header) {
        emit!(out, "import 'dart:typed_data';");
    }
    emit!(out);
    emit!(out, "import 'package:cnativeapi/cnativeapi.dart' as {C};");
    emit!(out, "import 'package:ffi/ffi.dart' as pkg_ffi;");
    emit!(out);

    let here = dart_relative_path(header);
    let imports = module_imports(api, header, origins);
    if !imports.is_empty() {
        for import in &imports {
            emit!(out, "import '{import}';");
        }
        emit!(out);
    }

    emit!(out, "import '{}';", dart_import_path(&here, Path::new("shared_types.dart")));
    emit!(out, "import '{}';", dart_import_path(&here, Path::new("callbacks.dart")));
    if header.classes.iter().any(|class| class.event.is_some()) {
        emit!(out, "import '{}';", dart_import_path(&here, Path::new("support.dart")));
    }
    emit!(out);

    let prelude = std::mem::take(&mut out);

    for item in &header.enums {
        let c_ty = format!("{C}.{}", c_type_name(prefix, &item.name));
        emit!(
            out,
            "/// Raw C enum conversion for [{}].\nextension {}NativeRaw on {} {{\n  /// The corresponding raw C enum value.\n  {c_ty} get raw => {c_ty}.fromValue(value);\n}}\n",
            item.name, item.name, item.name
        );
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
    emit!(out, "{} {{", dart_enum_head(item));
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
        emit!(out, "  {}{sep}", dart_enum_variant_decl(variant));
    }
    emit!(out);
    emit!(out, "  /// Creates a [{}] with its native integer [value].", item.name);
    emit!(out, "  const {}(this.value);", item.name);
    emit!(out, "  /// The underlying native integer value.");
    emit!(out, "  final int value;");
    emit!(out);
    let fallback = item
        .variants
        .first()
        .map(|variant| dart_enum_case(&variant.name))
        .unwrap_or_else(|| "unknown".to_string());
    emit!(
        out,
        "  /// Returns the [{}] matching [value], falling back to [{}.{}].",
        item.name, item.name, fallback
    );
    emit!(out, "  static {} fromValue(int value) => switch (value) {{", item.name);
    for variant in &item.variants {
        emit!(out, "    {} => {}.{},", variant.value, item.name, dart_enum_case(&variant.name));
    }
    emit!(out, "    _ => {}.{fallback},", item.name);
    emit!(out, "  }};");
    if !web {
        emit!(out);
        emit!(out, "  /// The corresponding raw C enum value.");
        emit!(out, "  {c_ty} get raw => {c_ty}.fromValue(value);");
    }
    emit!(out, "}}");
    emit!(out);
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
        .any(|(_, ty)| matches!(ty, TypeRef::Vector { .. } | TypeRef::Bytes));
    let uses_map = fields
        .iter()
        .any(|(_, ty)| matches!(ty, TypeRef::Map { .. }));

    emit!(out, "  @override");
    emit!(out, "  bool operator ==(Object other) =>");
    write!(
        out,
        "      identical(this, other) ||\n      (other is {}",
        item.name
    )
    .unwrap();
    for (name, ty) in &fields {
        match ty {
            TypeRef::Vector { .. } | TypeRef::Bytes => {
                write!(out, " &&\n          _listEquals(other.{name}, {name})")
            }
            TypeRef::Map { .. } => write!(out, " &&\n          _mapEquals(other.{name}, {name})"),
            _ => write!(out, " &&\n          other.{name} == {name}"),
        }
        .unwrap();
    }
    emit!(out, ");");
    emit!(out);

    let hashes: Vec<String> = fields
        .iter()
        .map(|(name, ty)| match ty {
            TypeRef::Vector { .. } | TypeRef::Bytes => format!("Object.hashAll({name})"),
            TypeRef::Map { .. } => format!(
                "Object.hashAllUnordered({name}.entries.map((e) => Object.hash(e.key, e.value)))"
            ),
            _ => name.clone(),
        })
        .collect();
    emit!(out, "  @override");
    emit!(out, "  int get hashCode => {};", dart_hash_code_expr(&hashes));
    emit!(out);

    // `Point(x: 1.0, y: 2.0)`, like a named-argument constructor call.
    let parts: Vec<String> = fields
        .iter()
        .map(|(name, _)| format!("{name}: ${name}"))
        .collect();
    emit!(out, "  @override");
    emit!(out, "  String toString() => '{}({})';", item.name, parts.join(", "));
    emit!(out);

    if uses_list {
        emit!(out, "  static bool _listEquals<T>(List<T> a, List<T> b) {{");
        emit!(out, "    if (a.length != b.length) return false;");
        emit!(out, "    for (var i = 0; i < a.length; i++) {{");
        emit!(out, "      if (a[i] != b[i]) return false;");
        emit!(out, "    }}");
        emit!(out, "    return true;");
        emit!(out, "  }}");
        emit!(out);
    }
    if uses_map {
        emit!(out, "  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {{");
        emit!(out, "    if (a.length != b.length) return false;");
        emit!(out, "    for (final entry in a.entries) {{");
        emit!(out, "      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {{");
        emit!(out, "        return false;");
        emit!(out, "      }}");
        emit!(out, "    }}");
        emit!(out, "    return true;");
        emit!(out, "  }}");
        emit!(out);
    }
}

fn render_dart_struct(out: &mut String, api: &Api, item: &Struct, prefix: &str, web: bool) {
    let c_ty = format!("{C}.{}", c_type_name(prefix, &item.name));
    if !web {
        if let Some(doc) = api.docs.get(&item.name) {
            render_dart_doc(out, doc, "", false, None);
        }
    }
    emit!(out, "{} {{", dart_struct_head(item));
    if !web {
        emit!(out, "  /// Creates a [{}] value.", item.name);
    }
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
    emit!(out, "}});");
    emit!(out);
    for (key, field) in symbols::struct_fields(item).into_iter().zip(&item.fields) {
        if !web {
            if let Some(doc) = api.docs.get(&key) {
                render_dart_doc(out, doc, "  ", false, None);
            }
        }
        emit!(out, "  {};", dart_struct_field_decl(field));
    }
    emit!(out);
    render_dart_value_members(out, item);
    if web {
        emit!(out, "}}");
        emit!(out);
        return;
    }

    emit!(out, "  /// Reads a [{}] from its native C form.", item.name);
    emit!(out, "  factory {}.fromNative({c_ty} raw) => {}(", item.name, item.name);
    for field in &item.fields {
        let name = field.name.to_lower_camel_case();
        if is_callback(&field.ty) {
            continue;
        }
        emit!(out, "    {name}: {},", dart_owned_from_native(&field.ty, &format!("raw.{}", c_field(field))));
    }
    emit!(out, "  );");
    emit!(out);

    // An ffi.Struct cannot exist off-heap in Dart, so anything passing one by
    // value has to allocate it first and free it after the call.
    emit!(
        out,
        "  /// Allocates the C form; free it with [freeNative]."
    );
    emit!(out, "  ffi.Pointer<{c_ty}> allocNative() {{");
    emit!(out, "    final pointer = pkg_ffi.calloc<{c_ty}>();");
    for field in &item.fields {
        let name = field.name.to_lower_camel_case();
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                emit!(out, "    pointer.ref.{raw} = {name} == null\n        ? ffi.nullptr\n        : {name}!.toNativeUtf8().cast<ffi.Char>();");
            }
            TypeRef::Bytes => {
                emit!(out, "    pointer.ref.{raw}.data = NativeFfi.allocBytesBuffer({name});");
                emit!(out, "    pointer.ref.{raw}.length = {name}.length;");
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                emit!(out, "    pointer.ref.{raw} = {name}?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;");
            }
            TypeRef::Object { .. } => {
                emit!(out, "    pointer.ref.{raw} = {name}?.nativeHandle ?? 0;");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "    final {name}Items = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);\n    for (var i = 0; i < {name}.length; ++i) {{ {name}Items[i] = {name}[i].toNativeUtf8().cast<ffi.Char>(); }}\n    pointer.ref.{raw}.items = {name}Items;\n    pointer.ref.{raw}.count = {name}.length;");
            }
            TypeRef::Map { .. } => {
                emit!(out, "    if ({name}.isNotEmpty) {{");
                emit!(out, "      final {name}Keys = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);");
                emit!(out, "      final {name}Values = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);");
                emit!(out, "      var {name}Index = 0;");
                emit!(out, "      {name}.forEach((key, value) {{");
                emit!(out, "        {name}Keys[{name}Index] = key.toNativeUtf8(allocator: pkg_ffi.calloc).cast<ffi.Char>();");
                emit!(out, "        {name}Values[{name}Index] = value.toNativeUtf8(allocator: pkg_ffi.calloc).cast<ffi.Char>();");
                emit!(out, "        {name}Index++;");
                emit!(out, "      }});");
                emit!(out, "      pointer.ref.{raw}.keys = {name}Keys;");
                emit!(out, "      pointer.ref.{raw}.values = {name}Values;");
                emit!(out, "      pointer.ref.{raw}.count = {name}.length;");
                emit!(out, "    }}");
            }
            TypeRef::Enum { .. } => {
                emit!(out, "    pointer.ref.{raw}AsInt = {name}.value;");
            }
            TypeRef::Struct { .. } => {
                emit!(out, "    final {name}Pointer = {name}.allocNative();");
                emit!(out, "    pointer.ref.{raw} = {name}Pointer.ref;");
                emit!(out, "    pkg_ffi.calloc.free({name}Pointer);");
            }
            TypeRef::Callback { params } => {
                // Released by the core with the struct's callback, once the
                // call that received the struct lets it go.
                emit!(out, "    final {name} = this.{name};");
                render_callback_binding(out, &name, params, "    ", true);
                emit!(out, "    pointer.ref.{raw} = {name}Callable?.nativeFunction ?? ffi.nullptr;");
                emit!(out, "    pointer.ref.{} = NativeCallbacks.userData({name}Callable);", c_user_data_param(&field.name));
                emit!(out, "    pointer.ref.{} = NativeCallbacks.release;", c_release_user_data_param(&field.name));
            }
            _ => {
                emit!(out, "    pointer.ref.{raw} = {name};");
            }
        }
    }
    emit!(out, "    return pointer;");
    emit!(out, "  }}");
    emit!(out);
    emit!(
        out,
        "  /// Frees a native C struct previously allocated by [allocNative]."
    );
    emit!(out, "  static void freeNative(ffi.Pointer<{c_ty}> pointer) {{");
    for field in &item.fields {
        if matches!(
            field.ty.unwrap_optional(),
            TypeRef::String | TypeRef::CString
        ) {
            let raw = field.name.to_snake_case();
            emit!(out, "    if (pointer.ref.{raw} != ffi.nullptr) {{");
            emit!(out, "      pkg_ffi.calloc.free(pointer.ref.{raw});");
            emit!(out, "    }}");
        }
        if matches!(field.ty.unwrap_optional(), TypeRef::Bytes) {
            let raw = field.name.to_snake_case();
            emit!(out, "    if (pointer.ref.{raw}.data != ffi.nullptr) {{");
            emit!(out, "      pkg_ffi.calloc.free(pointer.ref.{raw}.data);");
            emit!(out, "    }}");
        }
        if let TypeRef::Vector { element } = &field.ty {
            if matches!(element.as_ref(), TypeRef::String) {
                let raw = field.name.to_snake_case();
                emit!(out, "    for (var i = 0; i < pointer.ref.{raw}.count; ++i) {{ pkg_ffi.calloc.free(pointer.ref.{raw}.items[i]); }}\n    pkg_ffi.calloc.free(pointer.ref.{raw}.items);");
            }
        }
        if matches!(field.ty.unwrap_optional(), TypeRef::Map { .. }) {
            let raw = field.name.to_snake_case();
            emit!(out, "    if (pointer.ref.{raw}.keys != ffi.nullptr) {{");
            emit!(out, "      for (var i = 0; i < pointer.ref.{raw}.count; ++i) {{");
            emit!(out, "        if (pointer.ref.{raw}.keys[i] != ffi.nullptr) {{");
            emit!(out, "          pkg_ffi.calloc.free(pointer.ref.{raw}.keys[i]);");
            emit!(out, "        }}");
            emit!(out, "      }}");
            emit!(out, "      pkg_ffi.calloc.free(pointer.ref.{raw}.keys);");
            emit!(out, "    }}");
            emit!(out, "    if (pointer.ref.{raw}.values != ffi.nullptr) {{");
            emit!(out, "      for (var i = 0; i < pointer.ref.{raw}.count; ++i) {{");
            emit!(out, "        if (pointer.ref.{raw}.values[i] != ffi.nullptr) {{");
            emit!(out, "          pkg_ffi.calloc.free(pointer.ref.{raw}.values[i]);");
            emit!(out, "        }}");
            emit!(out, "      }}");
            emit!(out, "      pkg_ffi.calloc.free(pointer.ref.{raw}.values);");
            emit!(out, "    }}");
        }
    }
    emit!(out, "    pkg_ffi.calloc.free(pointer);");
    emit!(out, "  }}");
    emit!(out, "}}");
    emit!(out);
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_dart_event(out: &mut String, api: &Api, group: &EventGroup, prefix: &str, web: bool) {
    if !web {
        if let Some(doc) = api.docs.get(&group.name) {
            render_dart_doc(out, doc, "", false, None);
        } else {
            emit!(out, "/// One `{}`, in its concrete form.", group.name);
        }
    }
    emit!(out, "{} {{", dart_event_group_head(group));
    if !web {
        emit!(out, "  /// Creates a [{}].", group.name);
    }
    emit!(out, "  const {}();", group.name);
    emit!(out);
    // What every variant carries can be read without matching the variant.
    for (key, field) in symbols::event_common_fields(group)
        .into_iter()
        .zip(&group.common)
    {
        if !web {
            if let Some(doc) = api.docs.get(&key) {
                render_dart_doc(out, doc, "  ", false, None);
            }
        }
        emit!(out, "  {};", dart_event_common_decl(field));
    }
    if !group.common.is_empty() && !web {
        emit!(out);
    }
    if !web {
        render_dart_event_from_native(out, group, prefix);
    }
    emit!(out, "}}");
    emit!(out);

    for variant in &group.variants {
        let class_name = event_variant_class(variant);
        let fields: Vec<&codegen_shared::ir::Field> =
            group.common.iter().chain(variant.fields.iter()).collect();
        let variant_field_keys = symbols::event_variant_fields(variant);
        if !web {
            if let Some(doc) = api.docs.get(&variant.name) {
                render_dart_doc(out, doc, "", false, None);
            } else {
                emit!(out, "/// A [{}] variant.", group.name);
            }
        }
        emit!(out, "{} {{", dart_event_variant_head(group, variant));
        if !web {
            emit!(out, "  /// Creates a [{class_name}].");
        }
        write!(out, "  const {class_name}(").unwrap();
        if !fields.is_empty() {
            write!(out, "{{").unwrap();
            for field in &fields {
                write!(out, "required this.{}, ", field.name.to_lower_camel_case()).unwrap();
            }
            write!(out, "}}").unwrap();
        }
        emit!(out, ");");
        if !fields.is_empty() {
            emit!(out);
        }
        for (index, field) in fields.iter().enumerate() {
            if index < group.common.len() {
                emit!(out, "  @override");
            } else if !web {
                if let Some(doc) = api.docs.get(&variant_field_keys[index - group.common.len()]) {
                    render_dart_doc(out, doc, "  ", false, None);
                }
            }
            emit!(out, "  {};", dart_event_field_decl(field));
        }
        emit!(out, "}}");
        emit!(out);
    }
}

/// `fromNative`: reads an event out of its C form.
fn render_dart_event_from_native(out: &mut String, group: &EventGroup, prefix: &str) {
    let c_ty = format!("{C}.{}", c_type_name(prefix, &group.name));
    let type_enum = format!(
        "{C}.{}",
        codegen_shared::naming::c_event_type_enum(prefix, &group.name)
    );
    emit!(
        out,
        "  /// Reads the event out of its C form. Returns null for a variant this"
    );
    emit!(out, "  /// binding does not know about.");
    emit!(out, "  static {}? fromNative({c_ty} raw) {{", group.name);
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
        emit!(out, "    if (raw.typeAsInt == {type_enum}.{}.value) {{", c_event_variant(prefix, &group.name, &variant.discriminant));
        emit!(out, "      return {}({});", event_variant_class(variant), args.join(", "));
        emit!(out, "    }}");
    }
    emit!(out, "    return null;");
    emit!(out, "  }}");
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
    if let Some(base) = &class.base {
        emit!(out, "class {} extends {base} {{", class.name);
    } else if instance {
        emit!(out, "class {} extends NativeHandle {{", class.name);
    } else {
        emit!(out, "class {} {{", class.name);
    }
    if class.base.is_some() {
        emit!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this\n  /// object becomes unreachable.\n  {0}.fromHandle(super.nativeHandle) : super.fromHandle();\n\n  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.\n  {0}.borrowed(super.nativeHandle) : super.borrowed();\n",
            class.name
        );
    } else if instance {
        emit!(
            out,
            "  /// Adopts a handle returned by the C API and releases it when this\n  /// object becomes unreachable.\n  {0}.fromHandle(int nativeHandle)\n    : super.fromHandle(nativeHandle, {C}.{1});\n\n  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.\n  {0}.borrowed(super.nativeHandle) : super.borrowed();\n",
            class.name,
            c_free_symbol(prefix, &class.name)
        );
    } else if class.is_static() {
        emit!(out, "  {}._();", class.name);
    } else {
        // Singletons surface as `.instance` rather than static namespaces so
        // they can implement interfaces and be swapped in tests.
        emit!(out, "  const {}._();", class.name);
        emit!(out);
        emit!(
            out,
            "  /// The shared instance backed by the native singleton."
        );
        emit!(out, "  static const {} instance = {}._();", class.name, class.name);
        emit!(out);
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
        emit!(
            out,
            "  /// Platform-specific native object behind this handle."
        );
        emit!(out, "  ffi.Pointer<ffi.Void> get nativeObject =>");
        emit!(out, "      {C}.{}(nativeHandle);", c_native_object_symbol(prefix, &class.name));
        emit!(out);
    }

    render_dart_async(out, api, class, false);
    render_dart_listener(out, api, class, prefix);

    emit!(out, "}}");
    emit!(out);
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
    emit!(out, "{} {{", dart_constructor_signature(class, ctor));
    render_param_bindings(out, &ctor.params, prefix, "    ");
    emit!(out, "    final handle = {C}.{}({});", c_constructor_symbol(prefix, class, ctor), call_args(&ctor.params, None));
    render_param_cleanup(out, &ctor.params, "    ");
    emit!(out, "    if (handle == 0) return null;");
    emit!(out, "    return {}.fromHandle(handle);", class.name);
    emit!(out, "  }}");
    emit!(out);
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
        emit!(out, "  @override");
    }
    emit!(out, "{} {{", dart_method_signature(class, method));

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
    if let Some(g) = codegen_shared::naming::clipboard_guard(class, method) {
        let data_invalid = "!NativeFfi.validClipboardText(data.text) || !NativeFfi.validClipboardText(data.html) || !NativeFfi.validClipboardText(data.rtf) || data.filePaths.any((path) => !NativeFfi.validClipboardText(path))";
        let (cond, is_async) = match g {
            codegen_shared::naming::ClipboardGuard::Data { is_async } => (data_invalid.to_string(), is_async),
            codegen_shared::naming::ClipboardGuard::Single { param, is_async } => (format!("!NativeFfi.validClipboardText({param})"), is_async),
            codegen_shared::naming::ClipboardGuard::FilePaths => ("filePaths.any((path) => !NativeFfi.validClipboardText(path))".into(), false),
            codegen_shared::naming::ClipboardGuard::FormatBase64 => ("!NativeFfi.validClipboardText(format) || !NativeFfi.validClipboardText(base64Data)".into(), false),
        };
        let ret = if is_async { "callback(false); return;" } else { "return false;" };
        emit!(out, "    if ({cond}) {{ {ret} }}");
    } else if let Some(guard) = codegen_shared::naming::string_nul_guard(class, method) {
        let param = params[0].name.to_lower_camel_case();
        match guard {
            codegen_shared::naming::StringNulGuard::ReturnFalse => {
                emit!(out, "    if ({param}.codeUnits.contains(0)) {{ return false; }}");
            }
            codegen_shared::naming::StringNulGuard::ReturnUnknownFilePathKind => {
                emit!(
                    out,
                    "    if (!NativeFfi.validUtf8String({param})) {{ return FilePathKind.unknown; }}"
                );
            }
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
    emit!(out, "  }}");
    emit!(out);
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

    emit!(
        out,
        "  /// Registers [callback] for every `{}` this `{}` emits.",
        group.name, class.name
    );
    emit!(out, "  ///");
    emit!(
        out,
        "  /// Delivered on the registering isolate, including events from native UI threads."
    );
    emit!(
        out,
        "  /// The callback may return a Future; borrowed handles stay valid until it completes."
    );
    emit!(
        out,
        "  /// Events queued before removal are skipped if their callback has not started."
    );
    emit!(out, "{keyword}{} {{", dart_add_listener_signature(group));
    // The event arrives as `Pointer<Void>` and is cast back in the body: a
    // struct named in a NativeCallable signature crashes gen_snapshot when
    // the registration is dead code after `Platform.isX` folding
    // (dart-lang/sdk#50540, libnativeapi/nativeapi#26).
    emit!(out, "    final callable = ffi.NativeCallable<\n        ffi.Void Function(ffi.Pointer<ffi.Void>, ffi.Uint64, ffi.Pointer<ffi.Void>)>.listener(");
    emit!(out, "      (ffi.Pointer<ffi.Void> event, int delivery, ffi.Pointer<ffi.Void> _) {{");
    emit!(out, "        unawaited(NativeCallbacks.deliverEvent(");
    emit!(out, "          delivery,");
    emit!(out, "          () => event == ffi.nullptr ? null : {}.fromNative(event.cast<{c_event}>().ref),", group.name);
    emit!(out, "          callback,");
    emit!(out, "        ));");
    emit!(out, "      }},");
    emit!(out, "    );");
    emit!(out, "    return {C}.{}_async({self_arg}callable.nativeFunction.cast(), NativeCallbacks.userData(callable), NativeCallbacks.release);", c_add_listener_symbol(prefix, &class.name));
    emit!(out, "  }}");
    emit!(out);

    emit!(
        out,
        "  /// Unregisters a listener. Returns false if unknown."
    );
    emit!(out, "{keyword}{} =>", DART_REMOVE_LISTENER_SIGNATURE);
    emit!(out, "      {C}.{}({self_arg}listenerId);", c_remove_listener_symbol(prefix, &class.name));
    emit!(out);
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
                emit!(out, "{indent}final {name}Native = {name}.toNativeUtf8().cast<ffi.Char>();");
            }
            TypeRef::Bytes => {
                emit!(out, "{indent}final {name}Buffer = NativeFfi.allocBytesBuffer({name});");
                emit!(out, "{indent}final {name}View = pkg_ffi.calloc<{C}.native_bytes_view_t>();");
                emit!(out, "{indent}{name}View.ref.data = {name}Buffer;");
                emit!(out, "{indent}{name}View.ref.length = {name}.length;");
            }
            TypeRef::Struct {
                name: type_name, ..
            } => match host_type(type_name) {
                Some(host) => {
                    emit!(out, "{indent}final {name}Pointer = pkg_ffi.calloc<{C}.{}>();", c_type_name(prefix, type_name));
                    for (field, getter) in host.fields {
                        emit!(out, "{indent}{name}Pointer.ref.{field} = {};", fill(getter, &name));
                    }
                }
                None => {
                    emit!(out, "{indent}final {name}Pointer = {name}.allocNative();");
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
                        emit!(out, "{indent}final {name}Buffer = {name}.isEmpty\n{indent}    ? ffi.nullptr.cast<{C}.{c_ty}>()\n{indent}    : pkg_ffi.calloc<{C}.{c_ty}>({name}.length);");
                        emit!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{");
                        emit!(out, "{indent}  final item = {name}[i];");
                        for (field, getter) in host.fields {
                            emit!(out, "{indent}  {name}Buffer[i].{field} = {};", fill(getter, "item"));
                        }
                        emit!(out, "{indent}}}");
                    }
                    None => {
                        emit!(out, "{indent}final {name}ItemPointers = [for (final item in {name}) item.allocNative()];");
                        emit!(out, "{indent}final {name}Buffer = {name}.isEmpty\n{indent}    ? ffi.nullptr.cast<{C}.{c_ty}>()\n{indent}    : pkg_ffi.calloc<{C}.{c_ty}>({name}.length);");
                        emit!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{");
                        emit!(out, "{indent}  {name}Buffer[i] = {name}ItemPointers[i].ref;");
                        emit!(out, "{indent}}}");
                    }
                }
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "{indent}final {name}Items = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);");
                emit!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{");
                emit!(out, "{indent}  {name}Items[i] = {name}[i].toNativeUtf8().cast<ffi.Char>();");
                emit!(out, "{indent}}}");
                emit!(out, "{indent}final {name}List = pkg_ffi.calloc<{C}.native_string_list_t>();");
                emit!(out, "{indent}{name}List.ref.items = {name}Items;");
                emit!(out, "{indent}{name}List.ref.count = {name}.length;");
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}final {name}Keys = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);");
                emit!(out, "{indent}final {name}Values = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>({name}.length);");
                emit!(out, "{indent}var {name}Index = 0;");
                emit!(out, "{indent}{name}.forEach((key, value) {{");
                emit!(out, "{indent}  {name}Keys[{name}Index] = key.toNativeUtf8(allocator: pkg_ffi.calloc).cast<ffi.Char>();");
                emit!(out, "{indent}  {name}Values[{name}Index] = value.toNativeUtf8(allocator: pkg_ffi.calloc).cast<ffi.Char>();");
                emit!(out, "{indent}  {name}Index++;");
                emit!(out, "{indent}}});");
                emit!(out, "{indent}final {name}Map = pkg_ffi.calloc<{C}.native_string_map_t>();");
                emit!(out, "{indent}{name}Map.ref.keys = {name}Keys;");
                emit!(out, "{indent}{name}Map.ref.values = {name}Values;");
                emit!(out, "{indent}{name}Map.ref.count = {name}.length;");
            }
            TypeRef::Callback { params: args } => {
                render_callback_binding(out, &name, args, indent, false);
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    emit!(out, "{indent}final {name}Native = {name} == null\n{indent}    ? ffi.nullptr\n{indent}    : {name}.toNativeUtf8().cast<ffi.Char>();");
                }
                TypeRef::Struct {
                    name: type_name, ..
                } => match host_type(type_name) {
                    Some(host) => {
                        emit!(out, "{indent}final {name}Pointer = {name} == null\n{indent}    ? ffi.nullptr\n{indent}    : pkg_ffi.calloc<{C}.{}>();", c_type_name(prefix, type_name));
                        emit!(out, "{indent}if ({name} != null) {{");
                        for (field, getter) in host.fields {
                            emit!(out, "{indent}  {name}Pointer.ref.{field} = {};", fill(getter, &name));
                        }
                        emit!(out, "{indent}}}");
                    }
                    None => {
                        emit!(out, "{indent}final {name}Pointer = {name}?.allocNative() ?? ffi.nullptr;");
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
    emit!(out, "{indent}final {name}Callable = {guard}ffi.NativeCallable<\n{indent}    ffi.Void Function({})>.listener(", c_args.join(", "));
    emit!(out, "{indent}  ({}) {{", dart_args.join(", "));
    emit!(out, "{indent}    {name}({});", forwarded.join(", "));
    emit!(out, "{indent}  }},");
    emit!(out, "{indent});");
}

/// Frees whatever `render_param_bindings` allocated, after the call.
fn render_param_cleanup(out: &mut String, params: &[Param], indent: &str) {
    for param in params {
        let name = param.name.to_lower_camel_case();
        match &param.ty {
            TypeRef::String | TypeRef::CString => {
                emit!(out, "{indent}pkg_ffi.calloc.free({name}Native);");
            }
            TypeRef::Bytes => {
                emit!(out, "{indent}if ({name}Buffer != ffi.nullptr) pkg_ffi.calloc.free({name}Buffer);");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}View);");
            }
            TypeRef::Struct {
                name: type_name, ..
            } => {
                if host_type(type_name).is_some() {
                    emit!(out, "{indent}pkg_ffi.calloc.free({name}Pointer);");
                } else {
                    emit!(out, "{indent}{type_name}.freeNative({name}Pointer);");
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
                    emit!(out, "{indent}for (final itemPointer in {name}ItemPointers) {{");
                    emit!(out, "{indent}  {type_name}.freeNative(itemPointer);");
                    emit!(out, "{indent}}}");
                }
                emit!(out, "{indent}if ({name}Buffer != ffi.nullptr) {{");
                emit!(out, "{indent}  pkg_ffi.calloc.free({name}Buffer);");
                emit!(out, "{indent}}}");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{");
                emit!(out, "{indent}  pkg_ffi.calloc.free({name}Items[i]);");
                emit!(out, "{indent}}}");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}Items);");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}List);");
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}for (var i = 0; i < {name}.length; i++) {{");
                emit!(out, "{indent}  pkg_ffi.calloc.free({name}Keys[i]);");
                emit!(out, "{indent}  pkg_ffi.calloc.free({name}Values[i]);");
                emit!(out, "{indent}}}");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}Keys);");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}Values);");
                emit!(out, "{indent}pkg_ffi.calloc.free({name}Map);");
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    emit!(out, "{indent}if ({name}Native != ffi.nullptr) pkg_ffi.calloc.free({name}Native);");
                }
                TypeRef::Struct {
                    name: type_name, ..
                } => {
                    let free = if host_type(type_name).is_some() {
                        format!("pkg_ffi.calloc.free({name}Pointer)")
                    } else {
                        format!("{type_name}.freeNative({name}Pointer.cast())")
                    };
                    emit!(out, "{indent}if ({name}Pointer != ffi.nullptr) {{\n{indent}  {free};\n{indent}}}");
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
            TypeRef::Bytes => args.push(format!("{name}View.ref")),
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
                | TypeRef::Bytes
                | TypeRef::Struct { .. }
                | TypeRef::Vector { .. }
                | TypeRef::Map { .. }
        )
    });

    match ty {
        TypeRef::Void => {
            emit!(out, "    {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
        }
        TypeRef::String | TypeRef::CString => {
            emit!(out, "    final resultPointer = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    return NativeFfi.consumeCString(resultPointer);");
        }
        TypeRef::Bytes => {
            emit!(out, "    final raw = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    return NativeFfi.consumeBytes(raw);");
        }
        TypeRef::Struct { name, .. } => {
            emit!(out, "    final raw = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            if let Some(host) = host_type(name) {
                emit!(out, "    return {};", fill(host.from_raw, "raw"));
                return;
            }
            let owns = header
                .structs
                .iter()
                .any(|item| item.name == *name && struct_has_owned_fields(item));
            if owns {
                emit!(out, "    final result = {name}.fromNative(raw);");
                emit!(out, "    final rawPointer = pkg_ffi.calloc<{C}.{}>();", c_type_name(prefix, name));
                emit!(out, "    rawPointer.ref = raw;");
                emit!(out, "    {C}.{}(rawPointer);", c_free_symbol(prefix, name));
                emit!(out, "    pkg_ffi.calloc.free(rawPointer);");
                emit!(out, "    return result;");
            } else {
                emit!(out, "    return {name}.fromNative(raw);");
            }
        }
        TypeRef::Enum { name, .. } => {
            emit!(out, "    final raw = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    return {name}.fromValue(raw.value);");
        }
        TypeRef::Object { name, .. } => {
            emit!(out, "    final handle = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    if (handle == 0) return null;");
            emit!(out, "    return {name}.fromHandle(handle);");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            emit!(out, "    final list = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    return NativeFfi.consumeStringList(list);");
        }
        TypeRef::Vector { element } => {
            if let TypeRef::Enum { name, .. } = element.as_ref() {
                emit!(out, "    final list = {call};");
                if needs_cleanup {
                    render_param_cleanup(out, params, "    ");
                }
                emit!(out, "    final items = <{name}>[];");
                emit!(out, "    if (list.values != ffi.nullptr) {{");
                emit!(out, "      for (var i = 0; i < list.count; i++) {{");
                emit!(out, "        items.add({name}.fromValue(list.values[i]));");
                emit!(out, "      }}");
                emit!(out, "    }}");
                emit!(out, "    final listPointer = pkg_ffi.calloc<{C}.{}>();", codegen_shared::naming::c_list_type_name(prefix, name));
                emit!(out, "    listPointer.ref = list;");
                emit!(out, "    {C}.{}(listPointer);", c_list_free_symbol(prefix, name));
                emit!(out, "    pkg_ffi.calloc.free(listPointer);");
                emit!(out, "    return items;");
                return;
            }
            let TypeRef::Object { name, .. } = element.as_ref() else {
                emit!(out, "    return {call};");
                return;
            };
            let field = c_list_field(name);
            emit!(out, "    final list = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    final items = <{name}>[];");
            emit!(out, "    if (list.{field} != ffi.nullptr) {{");
            emit!(out, "      for (var i = 0; i < list.count; i++) {{");
            emit!(out, "        final handle = list.{field}[i];");
            emit!(out, "        if (handle != 0) items.add({name}.fromHandle(handle));");
            emit!(out, "      }}");
            emit!(out, "    }}");
            emit!(out, "    final listPointer = pkg_ffi.calloc<{C}.{}>();", codegen_shared::naming::c_list_type_name(prefix, name));
            emit!(out, "    listPointer.ref = list;");
            emit!(
                out,
                "    // The handles now belong to `items`; free just the array."
            );
            emit!(out, "    {C}.{}(listPointer);", c_list_release_symbol(prefix, name));
            emit!(out, "    pkg_ffi.calloc.free(listPointer);");
            emit!(out, "    return items;");
        }
        TypeRef::Map { .. } => {
            emit!(out, "    final raw = {call};");
            if needs_cleanup {
                render_param_cleanup(out, params, "    ");
            }
            emit!(out, "    return NativeFfi.consumeStringMap(raw);");
        }
        TypeRef::Optional { inner } => render_return(out, inner, call, params, header, prefix),
        _ => {
            if needs_cleanup {
                emit!(out, "    final result = {call};");
                render_param_cleanup(out, params, "    ");
                emit!(out, "    return result;");
            } else {
                emit!(out, "    return {call};");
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
        TypeRef::Bytes => "Uint8List".to_string(),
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
        TypeRef::String | TypeRef::CString => format!("NativeFfi.fromCString({access})"),
        TypeRef::Bytes => format!("NativeFfi.readBytes({access})"),
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("NativeFfi.readStringList({access})")
        }
        // Copied out: the C side frees the map when the callback or struct free runs.
        TypeRef::Map { .. } => format!("NativeFfi.readStringMap({access})"),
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

    #[test]
    fn callbacks_and_web_bundle_expose_borrowed_map_reader_and_hide_timer() {
        let callbacks = generate_callbacks(Path::new("."));
        assert!(callbacks.contents.contains("static Map<String, String> readStringMap(c.native_string_map_t raw)"));
        assert!(callbacks.contents.contains("final entries = readStringMap(raw);"));
        let read_fn = callbacks
            .contents
            .split("static Map<String, String> readStringMap")
            .nth(1)
            .and_then(|rest| rest.split("static Map<String, String> consumeStringMap").next())
            .expect("readStringMap should precede consumeStringMap");
        assert!(!read_fn.contains("native_string_map_free"));

        let api = Api {
            headers: vec![],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let web = generate_web_bundle(&api, Path::new("."), "native_");
        assert!(web.contents.contains("import 'dart:async' hide Timer;"));
    }
}

fn dart_owned_from_native(ty: &TypeRef, access: &str) -> String {
    if let TypeRef::Object { name, .. } = ty {
        format!("NativeFfi.retainOwned({access}, {name}.fromHandle)")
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
            TypeRef::Bytes => format!("{C}.native_bytes_view_t"),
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
            TypeRef::Bytes => format!("{C}.native_bytes_view_t"),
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
        let converted = if matches!(ty, TypeRef::Bytes) {
            format!("NativeFfi.readBytesView({access})")
        } else {
            dart_owned_from_native(ty, &access)
        };
        values.push(converted);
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
    emit!(
        out,
        "{indent}final {name}Callable = {guard}ffi.NativeCallable<ffi.Void Function({})>.listener(({}) {{\n{indent}  var accept = false;\n{indent}  try {{\n{indent}    if (!{C}.native_event_delivery_is_active(delivery)) return;\n{null_guards}{indent}    {name}({});\n{indent}    accept = true;\n{indent}  }} finally {{ {C}.native_event_delivery_complete(delivery, accept); }}\n{indent}}});",
        native_args.join(", "),
        args.join(", "),
        values.join(", ")
    );
}

fn render_dart_async(out: &mut String, api: &Api, class: &Class, web: bool) {
    for (key, method) in symbols::class_methods(class).into_iter().zip(&class.methods) {
        if let Some((name, ty)) = dart_async_method(method) {
            if web {
                emit!(out, "  {} => unsupported();", dart_async_signature(&name, &ty));
                continue;
            }
            emit!(out, "  /// Asynchronous [Future]-based version of [{name}].");
            if let Some(doc) = api.docs.get(&key) {
                if !doc.summary.is_empty() {
                    emit!(out, "  ///");
                    write_dart_doc_lines(out, &sanitize_dart_markdown(&doc.summary), "  ");
                }
            }
            emit!(out, "  {} {{\n    final completer = Completer<{ty}>();\n    {name}((success, value) {{\n      if (success) {{ completer.complete(value); }}\n      else {{ completer.completeError(StateError('Clipboard operation failed')); }}\n    }});\n    return completer.future;\n  }}", dart_async_signature(&name, &ty));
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
        emit!(
            out,
            "  /// Creates a new `{}`; returns null if the native side failed.",
            class.name
        );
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
            emit!(out, "{indent}///");
        } else {
            emit!(out, "{indent}/// {line}");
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

    #[test]
    fn structs_with_more_than_20_fields_use_object_hash_all() {
        assert_eq!(dart_hash_code_expr(&[]), "0");
        assert_eq!(dart_hash_code_expr(&["a".to_string()]), "a.hashCode");
        let twenty: Vec<String> = (0..20).map(|i| format!("f{i}")).collect();
        let expr20 = dart_hash_code_expr(&twenty);
        assert!(expr20.starts_with("Object.hash("));
        assert!(!expr20.starts_with("Object.hashAll("));

        let twenty_one: Vec<String> = (0..21).map(|i| format!("f{i}")).collect();
        let expr21 = dart_hash_code_expr(&twenty_one);
        assert!(expr21.starts_with("Object.hashAll(["));
    }
}

/// Formats a Dart `hashCode` expression for a struct's field hash terms.
/// Dart's `Object.hash` accepts at most 20 positional arguments, so larger
/// structs must use `Object.hashAll([...])`.
fn dart_hash_code_expr(hashes: &[String]) -> String {
    match hashes {
        [] => "0".to_string(),
        [single] => format!("{single}.hashCode"),
        many if many.len() > 20 => format!("Object.hashAll([{}])", many.join(", ")),
        many => format!("Object.hash({})", many.join(", ")),
    }
}
