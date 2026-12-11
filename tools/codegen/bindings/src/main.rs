use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

use anyhow::{Context, Result};
use clap::Parser;

use codegen_shared::ir::serializer;
use codegen_shared::{naming, resolve_repo_root, write_files};

mod api_reference;

mod csharp;
mod dart;
mod go;
mod js;
mod python;
mod reference;
mod rust;
mod swift;

#[derive(Debug, Parser)]
#[command(name = "codegen-bindings")]
#[command(
    about = "Generate Rust/Dart/C#/JS/Python/Go/Swift FFI bindings from the IR emitted by codegen-capi."
)]
struct CliArgs {
    /// Path to the IR JSON emitted by `codegen-capi --emit-ir`.
    #[arg(long)]
    ir: PathBuf,

    /// Path to the core (nativeapi) repository root. Used to mirror header
    /// sub-paths (e.g. foundation/) into the Swift output tree; must be the
    /// same repo the IR was parsed from.
    #[arg(long, default_value = ".")]
    repo: PathBuf,

    /// Path to the nativeapi-rust repository. Rust bindings are skipped when
    /// this is absent.
    #[arg(long)]
    rust: Option<PathBuf>,

    /// Path to the Dart binding (bindings/dart). Dart bindings are skipped
    /// when this is absent.
    #[arg(long)]
    dart: Option<PathBuf>,

    /// Path to the nativeapi-csharp repository. C# bindings are skipped when
    /// this is absent.
    #[arg(long)]
    csharp: Option<PathBuf>,

    /// Path to the JS/TS binding (bindings/js). JS bindings are skipped when
    /// this is absent.
    #[arg(long)]
    js: Option<PathBuf>,

    /// Path to the Python binding (bindings/python). Python bindings are
    /// skipped when this is absent.
    #[arg(long)]
    python: Option<PathBuf>,

    /// Path to the Go binding (bindings/go).
    #[arg(long)]
    go: Option<PathBuf>,

    /// Path to the Swift binding (bindings/swift).
    #[arg(long)]
    swift: Option<PathBuf>,

    /// Directory to write the API reference JSON into (one file per header
    /// plus `index.json`), for the website. Covers every binding, whichever
    /// binding paths are given.
    #[arg(long)]
    api_reference: Option<PathBuf>,

    /// Write every binding's reference (signature per symbol key) as JSON to
    /// this path, for inspecting what the API reference will show.
    #[arg(long)]
    dump_reference: Option<PathBuf>,

    /// Verify that generated files are up to date without writing anything.
    /// Exits non-zero when any file would change.
    #[arg(long)]
    check: bool,
}

/// `to` relative to `from`, `/`-separated, for paths written into generated files.
fn relative_path(from: &Path, to: &Path) -> String {
    let from = from.canonicalize().unwrap_or_else(|_| from.to_path_buf());
    let to = to.canonicalize().unwrap_or_else(|_| to.to_path_buf());
    let from: Vec<_> = from.components().collect();
    let to: Vec<_> = to.components().collect();
    let common = from.iter().zip(&to).take_while(|(a, b)| a == b).count();
    let mut parts: Vec<String> = vec!["..".to_string(); from.len() - common];
    parts.extend(
        to[common..]
            .iter()
            .map(|c| c.as_os_str().to_string_lossy().into_owned()),
    );
    parts.join("/")
}

fn main() -> Result<()> {
    let args = CliArgs::parse();

    let repo_root = resolve_repo_root(&args.repo)?;
    let src_dir = repo_root.join("src");
    let prefix = "native_";

    let rust_out = binding_out(args.rust.as_deref(), "nativeapi/src");
    let dart_out = binding_out(args.dart.as_deref(), "nativeapi/lib/src");
    let csharp_out = binding_out(args.csharp.as_deref(), "src");
    let js_out = args.js.clone();
    let python_out = binding_out(args.python.as_deref(), "nativeapi");
    let swift_out = binding_out(args.swift.as_deref(), "Sources/NativeAPI");

    report_binding("rust", &rust_out);
    report_binding("dart", &dart_out);
    report_binding("csharp", &csharp_out);
    report_binding("js", &js_out);
    report_binding("python", &python_out);
    report_binding("go", &args.go);
    report_binding("swift", &swift_out);

    let json = std::fs::read_to_string(&args.ir)
        .with_context(|| format!("failed to read IR from {}", args.ir.display()))?;
    let api = serializer::from_json_string(&json)?;

    eprintln!("  generating bindings...");
    let origins = naming::type_origins(&api);
    if let Some(path) = &args.dump_reference {
        let references = references(&api, &origins, prefix);
        std::fs::write(path, serde_json::to_string_pretty(&references)?)
            .with_context(|| format!("failed to write {}", path.display()))?;
        eprintln!("  wrote references to {}", path.display());
    }
    let mut files = Vec::new();
    if let Some(out) = &rust_out {
        files.push(rust::generate_modules(&api, &origins, out));
    }
    if let Some(out) = &dart_out {
        files.push(dart::generate_barrel(&api, out));
        files.push(dart::generate_support(out));
        files.push(dart::generate_callbacks(out));
        files.extend(dart::generate_web_shared(&api, out));
    }
    if let Some(out) = &csharp_out {
        files.push(csharp::generate_support(out));
    }
    if let Some(out) = &js_out {
        files.extend(js::generate_shared(&api, out, prefix));
    }
    if let Some(out) = &python_out {
        files.extend(python::generate_shared(&api, out, prefix));
    }
    if let Some(dart_repo) = &args.dart {
        let cnativeapi_root = dart_repo.join("cnativeapi");
        let core_rel = relative_path(&cnativeapi_root, &repo_root);
        files.push(dart::generate_ffigen_config(
            &api,
            &cnativeapi_root,
            &core_rel,
        ));
    }
    if let Some(out) = &args.go {
        files.extend(go::generate(&api, out));
    }
    if let Some(out) = &swift_out {
        files.push(swift::generate_support(&api, out));
    }
    if let Some(out) = &args.api_reference {
        let references = references(&api, &origins, prefix);
        files.extend(api_reference::generate(&api, &references, &src_dir, out));
    }
    for header in &api.headers {
        // C# mirrors the source tree, so `foundation/geometry.h` lands in
        // `src/NativeAPI/Foundation/`. Derived from the header's own path
        // rather than from its position in API_HEADERS, which stops matching
        // once event headers are folded away.
        let subdir = header
            .path
            .strip_prefix(&src_dir)
            .ok()
            .and_then(|relative| relative.parent())
            .filter(|parent| !parent.as_os_str().is_empty());

        if let Some(out) = &rust_out {
            files.push(rust::generate(&api, header, &origins, out, prefix));
        }
        if let Some(out) = &dart_out {
            files.push(dart::generate(&api, header, &origins, out, prefix));
            files.push(dart::generate_web(&api, header, &origins, out, prefix));
        }
        if let Some(out) = &csharp_out {
            files.extend(csharp::generate(
                &api, header, &origins, out, prefix, subdir,
            ));
        }
        if let Some(out) = &js_out {
            files.extend(js::generate(&api, header, &origins, out, prefix));
        }
        if let Some(out) = &python_out {
            files.push(python::generate(&api, header, &origins, out, prefix));
        }
        if let Some(out) = &swift_out {
            files.push(swift::generate(&api, header, &origins, out, prefix, subdir));
        }
    }

    // Format before both writing and checking, so generation and Dart CI
    // agree and --check remains read-only. Keep hand-written files untouched.
    for file in &mut files {
        if file.path.extension().is_some_and(|ext| ext == "dart") {
            file.contents = format_dart(&file.path, &file.contents)?;
        }
    }
    for file in &mut files {
        if file.path.extension().is_some_and(|ext| ext == "go") {
            file.contents = format_go(&file.contents)?;
        }
    }
    write_files(&files, args.check)
}

/// Every binding's reference, by language id.
fn references(
    api: &codegen_shared::ir::Api,
    origins: &naming::TypeOrigins,
    prefix: &str,
) -> std::collections::BTreeMap<&'static str, reference::Reference> {
    [
        ("rust", rust::reference(api, origins, prefix)),
        ("dart", dart::reference(api, origins, prefix)),
        ("csharp", csharp::reference(api, origins, prefix)),
        ("js", js::reference(api, origins, prefix)),
        ("python", python::reference(api, origins, prefix)),
        ("go", go::reference(api, origins, prefix)),
        ("swift", swift::reference(api, origins, prefix)),
    ]
    .into_iter()
    .collect()
}

fn format_dart(path: &Path, source: &str) -> Result<String> {
    let mut child = Command::new("dart")
        .args([
            "format",
            "--output=show",
            "--summary=none",
            "--language-version=3.9",
            "--stdin-name",
        ])
        .arg(path)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .context("Dart SDK is required to format generated Dart bindings")?;
    let mut stdin = child.stdin.take().expect("piped stdin");
    let source = source.to_owned();
    // Drain stdout concurrently with feeding stdin, including large modules.
    let writer = std::thread::spawn(move || stdin.write_all(source.as_bytes()));
    let output = child.wait_with_output()?;
    writer
        .join()
        .map_err(|_| anyhow::anyhow!("formatter input thread failed"))??;
    anyhow::ensure!(
        output.status.success(),
        "dart format failed for {}: {}",
        path.display(),
        String::from_utf8_lossy(&output.stderr)
    );
    String::from_utf8(output.stdout).context("Dart formatter returned invalid UTF-8")
}

/// Output directory inside a binding repo, or `None` when the repo was not
/// given.
fn binding_out(repo: Option<&Path>, subdir: &str) -> Option<PathBuf> {
    repo.map(|repo| repo.join(subdir))
}

fn report_binding(lang: &str, out: &Option<PathBuf>) {
    match out {
        Some(path) => eprintln!("  {lang:<11} {}", path.display()),
        None => eprintln!("  {lang:<11} (skipped)"),
    }
}

fn format_go(source: &str) -> Result<String> {
    let mut child = Command::new("gofmt")
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .context("Go SDK is required to format Go bindings")?;
    let mut stdin = child.stdin.take().expect("piped stdin");
    let source = source.to_owned();
    let writer = std::thread::spawn(move || stdin.write_all(source.as_bytes()));
    let output = child.wait_with_output()?;
    writer
        .join()
        .map_err(|_| anyhow::anyhow!("formatter input thread failed"))??;
    anyhow::ensure!(
        output.status.success(),
        "gofmt failed: {}",
        String::from_utf8_lossy(&output.stderr)
    );
    Ok(String::from_utf8(output.stdout)?)
}

#[cfg(test)]
mod tests {
    use super::*;
    use codegen_shared::ir::{
        Api, Class, ClassKind, Constructor, Field, Header, Method, Param, Struct, TypeRef,
    };

    fn sample_struct_vector_api() -> Api {
        let geometry = Header {
            path: PathBuf::from("src/foundation/geometry.h"),
            stem: "geometry".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![Struct {
                name: "Rectangle".into(),
                qualified_name: "nativeapi::Rectangle".into(),
                fields: vec![
                    Field {
                        name: "x".into(),
                        ty: TypeRef::Float {
                            name: "double".into(),
                        },
                    },
                    Field {
                        name: "y".into(),
                        ty: TypeRef::Float {
                            name: "double".into(),
                        },
                    },
                    Field {
                        name: "width".into(),
                        ty: TypeRef::Float {
                            name: "double".into(),
                        },
                    },
                    Field {
                        name: "height".into(),
                        ty: TypeRef::Float {
                            name: "double".into(),
                        },
                    },
                ],
                methods: vec![],
                constants: vec![],
            }],
            classes: vec![],
            events: vec![],
        };

        let batch = Header {
            path: PathBuf::from("src/batch_surface.h"),
            stem: "batch_surface".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![
                Struct {
                    name: "ViewFrameUpdate".into(),
                    qualified_name: "nativeapi::ViewFrameUpdate".into(),
                    fields: vec![
                        Field {
                            name: "view_id".into(),
                            ty: TypeRef::Int {
                                name: "unsigned long long".into(),
                            },
                        },
                        Field {
                            name: "frame".into(),
                            ty: TypeRef::Struct {
                                name: "Rectangle".into(),
                                qualified_name: "nativeapi::Rectangle".into(),
                            },
                        },
                    ],
                    methods: vec![],
                    constants: vec![],
                },
                Struct {
                    name: "TextRun".into(),
                    qualified_name: "nativeapi::TextRun".into(),
                    fields: vec![
                        Field {
                            name: "text".into(),
                            ty: TypeRef::String,
                        },
                        Field {
                            name: "font_size".into(),
                            ty: TypeRef::Float {
                                name: "double".into(),
                            },
                        },
                    ],
                    methods: vec![],
                    constants: vec![],
                },
            ],
            classes: vec![Class {
                name: "BatchSurface".into(),
                qualified_name: "nativeapi::BatchSurface".into(),
                kind: ClassKind::Instance,
                native_object: false,
                base: None,
                constructors: vec![Constructor { params: vec![] }],
                methods: vec![
                    Method {
                        name: "SetFrames".into(),
                        return_type: TypeRef::Void,
                        params: vec![Param {
                            name: "updates".into(),
                            ty: TypeRef::Vector {
                                element: Box::new(TypeRef::Struct {
                                    name: "ViewFrameUpdate".into(),
                                    qualified_name: "nativeapi::ViewFrameUpdate".into(),
                                }),
                            },
                            has_default: false,
                        }],
                        is_const: false,
                        is_static: true,
                    },
                    Method {
                        name: "SetTextRuns".into(),
                        return_type: TypeRef::Bool,
                        params: vec![Param {
                            name: "runs".into(),
                            ty: TypeRef::Vector {
                                element: Box::new(TypeRef::Struct {
                                    name: "TextRun".into(),
                                    qualified_name: "nativeapi::TextRun".into(),
                                }),
                            },
                            has_default: false,
                        }],
                        is_const: false,
                        is_static: false,
                    },
                ],
                event: None,
            }],
            events: vec![],
        };

        Api {
            headers: vec![geometry, batch],
            diagnostics: vec![],
            docs: Default::default(),
        }
    }

    #[test]
    fn struct_vector_params_generate_across_all_seven_bindings_and_reference() {
        let api = sample_struct_vector_api();
        let origins = naming::type_origins(&api);
        let batch = &api.headers[1];
        let prefix = "native_";

        // 1. Rust
        let rust_file = rust::generate(&api, batch, &origins, Path::new("rust"), prefix);
        assert!(rust_file.contents.contains("pub fn set_frames(updates: &[ViewFrameUpdate])"));
        assert!(rust_file.contents.contains("pub fn set_text_runs(&self, runs: &[TextRun]) -> bool"));
        assert!(rust_file.contents.contains("let updates_owned: Vec<_> = updates.iter().map(|value| value.to_raw()).collect();"));
        assert!(rust_file.contents.contains("let runs_owned: Vec<_> = runs.iter().map(|value| value.to_raw()).collect();"));
        assert!(rust_file.contents.contains("updates_raw.as_ptr()"));
        assert!(rust_file.contents.contains("updates_raw.len()"));

        // 2. Dart (+ web mirror)
        let dart_file = dart::generate(&api, batch, &origins, Path::new("dart"), prefix);
        assert!(dart_file.contents.contains("static void setFrames(List<ViewFrameUpdate> updates)"));
        assert!(dart_file.contents.contains("bool setTextRuns(List<TextRun> runs)"));
        assert!(dart_file.contents.contains("final updatesItemPointers = [for (final item in updates) item.allocNative()];"));
        assert!(dart_file.contents.contains("ViewFrameUpdate.freeNative(itemPointer);"));
        assert!(dart_file.contents.contains("TextRun.freeNative(itemPointer);"));
        assert!(dart_file.contents.contains("updatesBuffer, updates.length"));
        assert!(dart_file.contents.contains("runsBuffer, runs.length"));
        let dart_web = dart::generate_web(&api, batch, &origins, Path::new("dart"), prefix);
        assert!(dart_web.contents.contains("static void setFrames(List<ViewFrameUpdate> updates)"));
        assert!(dart_web.contents.contains("bool setTextRuns(List<TextRun> runs)"));

        // 3. C#
        let cs_files = csharp::generate(&api, batch, &origins, Path::new("csharp"), prefix, None);
        let cs_pub = &cs_files[0].contents;
        let cs_raw = &cs_files[1].contents;
        assert!(cs_raw.contains("native_batch_surface_set_frames(IntPtr updates, nuint updates_count)"));
        assert!(cs_raw.contains("native_batch_surface_set_text_runs(ulong self, IntPtr runs, nuint runs_count)"));
        assert!(cs_pub.contains("public static void SetFrames(IReadOnlyList<ViewFrameUpdate> updates)"));
        assert!(cs_pub.contains("public bool SetTextRuns(IReadOnlyList<TextRun> runs)"));
        assert!(cs_pub.contains("Marshal.AllocHGlobal(itemSizeUpdates * updates.Count)"));
        assert!(cs_pub.contains("TextRun.ReleaseRaw(ref rawRunsItems[i]);"));
        assert!(cs_pub.contains("internal static void ReleaseRaw(ref native_view_frame_update_t raw)"));
        assert!(cs_pub.contains("ViewFrameUpdate.ReleaseRaw(ref rawUpdatesItems[i]);"));
        assert!(cs_pub.contains("Marshal.FreeHGlobal(ptrRuns);"));

        // 4. JS (C++ N-API glue + TypeScript)
        let js_files = js::generate(&api, batch, &origins, Path::new("js"), prefix);
        let js_cc = &js_files[0].contents;
        let js_ts = &js_files[1].contents;
        assert!(js_cc.contains("std::vector<native_view_frame_update_t> p0(p0_len);"));
        assert!(js_cc.contains("std::vector<native_text_run_t> p0(p0_len);"));
        assert!(js_cc.contains("FromJs(env, elem, &p0[i], arena)"));
        assert!(js_cc.contains("p0.empty() ? nullptr : p0.data(), p0.size()"));
        assert!(js_ts.contains("static setFrames(updates: ViewFrameUpdate[]): void"));
        assert!(js_ts.contains("setTextRuns(runs: TextRun[]): boolean"));

        // 5. Python (_capi.py + module)
        let py_shared = python::generate_shared(&api, Path::new("python"), prefix);
        let py_capi = &py_shared[0].contents;
        assert!(py_capi.contains("c_size_t,"));
        assert!(py_capi.contains("POINTER(native_view_frame_update_t)"));
        assert!(py_capi.contains("POINTER(native_text_run_t)"));
        let py_mod = python::generate(&api, batch, &origins, Path::new("python"), prefix);
        assert!(py_mod.contents.contains("def set_frames(updates: list[ViewFrameUpdate]) -> None:"));
        assert!(py_mod.contents.contains("def set_text_runs(self, runs: list[TextRun]) -> bool:"));
        assert!(py_mod.contents.contains("(_C.native_text_run_t * len(runs))("));
        assert!(py_mod.contents.contains("*(item._to_c() for item in runs)"));
        assert!(py_mod.contents.contains("len(runs)"));

        // 6. Go
        let go_files = go::generate(&api, Path::new("go"));
        let go_src = &go_files[0].contents;
        assert!(go_src.contains("updates []ViewFrameUpdate"));
        assert!(go_src.contains("runs []TextRun"));
        assert!(go_src.contains("C.malloc(C.size_t(len(updates)) * C.size_t(unsafe.Sizeof(C.native_view_frame_update_t{})))"));
        assert!(go_src.contains("defer C.free(unsafe.Pointer(cArg0))"));
        assert!(go_src.contains("itemC, itemCleanup := toCTextRun(item)"));
        assert!(go_src.contains("defer itemCleanup()"));
        assert!(go_src.contains("C.size_t(len(runs))"));

        // 7. Swift
        let swift_file = swift::generate(&api, batch, &origins, Path::new("swift"), prefix, None);
        assert!(swift_file.contents.contains("public static func setFrames(_ updates: [ViewFrameUpdate])"));
        assert!(swift_file.contents.contains("public func setTextRuns(_ runs: [TextRun]) -> Bool"));
        assert!(swift_file.contents.contains("UnsafeMutablePointer<native_view_frame_update_t>.allocate(capacity: updates.count)"));
        assert!(swift_file.contents.contains("UnsafeMutablePointer<native_text_run_t>.allocate(capacity: runs.count)"));
        assert!(swift_file.contents.contains("TextRun.releaseRaw(&pointer[index])"));
        assert!(!swift_file.contents.contains("ViewFrameUpdate.releaseRaw"));
        assert!(swift_file.contents.contains("numericCast(runs.count)"));

        // 8. API references across all 7 languages
        let refs = references(&api, &origins, prefix);
        for lang in ["rust", "dart", "csharp", "js", "python", "go", "swift"] {
            let lang_ref = refs.get(lang).expect(lang);
            assert!(
                lang_ref.entries.contains_key("BatchSurface::SetFrames"),
                "missing SetFrames reference in {lang}"
            );
            assert!(
                lang_ref.entries.contains_key("BatchSurface::SetTextRuns"),
                "missing SetTextRuns reference in {lang}"
            );
        }
    }
}
