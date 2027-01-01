use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

use anyhow::{Context, Result};
use clap::Parser;

use codegen_shared::ir::serializer;
use codegen_shared::{naming, parser, resolve_repo_root, write_files, API_HEADERS, GeneratedFile};

mod api_reference;

mod csharp;
mod dart;
mod go;
mod js;
mod python;
mod raw_ffi;
mod reference;
mod rust;
mod swift;

#[derive(Debug, Parser)]
#[command(name = "codegen-bindings")]
#[command(
    about = "Generate Rust/Dart/C#/JS/Python/Go/Swift FFI bindings from the IR emitted by codegen-capi."
)]
struct CliArgs {
    /// Path to the IR JSON emitted by `codegen-capi --emit-ir`. When omitted,
    /// headers are parsed in-memory directly from `--repo`.
    #[arg(long)]
    ir: Option<PathBuf>,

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

    let api = match &args.ir {
        Some(ir_path) => {
            let json = std::fs::read_to_string(ir_path)
                .with_context(|| format!("failed to read IR from {}", ir_path.display()))?;
            serializer::from_json_string(&json)?
        }
        None => {
            eprintln!("  parsing headers...");
            let headers: Vec<_> = API_HEADERS.iter().map(|name| src_dir.join(name)).collect();
            let includes = vec![src_dir.clone(), repo_root.join("include")];
            let parsed = parser::parse(&headers, &includes)?;
            for diagnostic in &parsed.diagnostics {
                eprintln!("warning: {diagnostic}");
            }
            parsed
        }
    };

    eprintln!("  generating bindings...");
    let origins = naming::type_origins(&api);

    let subdirs: Vec<Option<&Path>> = api
        .headers
        .iter()
        .map(|header| {
            // C# and Swift mirror the source tree, so `foundation/geometry.h`
            // lands in `src/NativeAPI/Foundation/`. Derived from the header's
            // own path rather than from its position in API_HEADERS.
            header
                .path
                .strip_prefix(&src_dir)
                .ok()
                .and_then(|relative| relative.parent())
                .filter(|parent| !parent.as_os_str().is_empty())
        })
        .collect();

    let need_references = args.dump_reference.is_some() || args.api_reference.is_some();

    let api_ref = &api;
    let origins_ref = &origins;
    let subdirs_ref = &subdirs;
    let src_dir_ref = &src_dir;
    let rust_repo_ref = args.rust.as_deref();
    let dart_repo_ref = args.dart.as_deref();
    let swift_repo_ref = args.swift.as_deref();
    let dump_path_ref = args.dump_reference.as_deref();
    let api_ref_out_ref = args.api_reference.as_deref();

    let (
        rust_files,
        dart_files,
        csharp_files,
        js_files,
        python_files,
        go_files,
        swift_files,
        ref_result,
    ) = std::thread::scope(|s| {
        let rust_job = rust_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() + 3);
                if let Some(rust_repo) = rust_repo_ref {
                    out_files.push(raw_ffi::generate_rust(
                        api_ref,
                        origins_ref,
                        &rust_repo.join("cnativeapi/src"),
                        prefix,
                    ));
                }
                out_files.push(rust::generate_support(out));
                out_files.push(rust::generate_modules(api_ref, origins_ref, out));
                for header in &api_ref.headers {
                    out_files.push(rust::generate(api_ref, header, origins_ref, out, prefix));
                }
                out_files
            })
        });

        let dart_job = dart_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() + 8);
                out_files.push(dart::generate_barrel(api_ref, out));
                out_files.push(dart::generate_shared_types(api_ref, origins_ref, out));
                out_files.push(dart::generate_support(out));
                out_files.push(dart::generate_callbacks(out));
                out_files.push(dart::generate_web_unsupported(out));
                out_files.push(dart::generate_web_bundle(api_ref, out, prefix));
                if let Some(dart_repo) = dart_repo_ref {
                    out_files.push(raw_ffi::generate_dart(
                        api_ref,
                        origins_ref,
                        &dart_repo.join("cnativeapi/lib/src"),
                        prefix,
                    ));
                }
                for header in &api_ref.headers {
                    out_files.push(dart::generate(api_ref, header, origins_ref, out, prefix));
                }
                out_files
            })
        });

        let csharp_job = csharp_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() * 2 + 1);
                out_files.push(csharp::generate_support(out));
                for (header, subdir) in api_ref.headers.iter().zip(subdirs_ref.iter().copied()) {
                    out_files.extend(csharp::generate(
                        api_ref,
                        header,
                        origins_ref,
                        out,
                        prefix,
                        subdir,
                    ));
                }
                out_files
            })
        });

        let js_job = js_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() * 2 + 8);
                out_files.extend(js::generate_shared(api_ref, out, prefix));
                for header in &api_ref.headers {
                    out_files.extend(js::generate(api_ref, header, origins_ref, out, prefix));
                }
                out_files
            })
        });

        let python_job = python_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() + 4);
                out_files.extend(python::generate_shared(api_ref, out, prefix));
                for header in &api_ref.headers {
                    out_files.push(python::generate(api_ref, header, origins_ref, out, prefix));
                }
                out_files
            })
        });

        let go_job = args
            .go
            .as_deref()
            .map(|out| s.spawn(move || go::generate(api_ref, out)));

        let swift_job = swift_out.as_deref().map(|out| {
            s.spawn(move || {
                let mut out_files = Vec::with_capacity(api_ref.headers.len() + 1);
                out_files.push(swift::generate_support(api_ref, out));
                for (header, subdir) in api_ref.headers.iter().zip(subdirs_ref.iter().copied()) {
                    out_files.push(swift::generate(
                        api_ref,
                        header,
                        origins_ref,
                        out,
                        prefix,
                        subdir,
                    ));
                }
                let c_shims = match swift_repo_ref {
                    Some(swift_repo) => swift::generate_c_shims(src_dir_ref, swift_repo),
                    None => Vec::new(),
                };
                (out_files, c_shims)
            })
        });

        let ref_job = need_references.then(|| {
            s.spawn(move || -> Result<Vec<GeneratedFile>> {
                let refs = references(api_ref, origins_ref, prefix);
                if let Some(path) = dump_path_ref {
                    std::fs::write(path, serde_json::to_string_pretty(&refs)?)
                        .with_context(|| format!("failed to write {}", path.display()))?;
                    eprintln!("  wrote references to {}", path.display());
                }
                let ref_files = match api_ref_out_ref {
                    Some(out) => api_reference::generate(api_ref, &refs, src_dir_ref, out),
                    None => Vec::new(),
                };
                Ok(ref_files)
            })
        });

        (
            rust_job.map(|j| j.join().expect("rust generator thread panicked")),
            dart_job.map(|j| j.join().expect("dart generator thread panicked")),
            csharp_job.map(|j| j.join().expect("csharp generator thread panicked")),
            js_job.map(|j| j.join().expect("js generator thread panicked")),
            python_job.map(|j| j.join().expect("python generator thread panicked")),
            go_job.map(|j| j.join().expect("go generator thread panicked")),
            swift_job.map(|j| j.join().expect("swift generator thread panicked")),
            ref_job.map(|j| j.join().expect("reference generator thread panicked")),
        )
    });

    let mut dart_files = dart_files.unwrap_or_default();
    let mut go_files = go_files.unwrap_or_default();

    // Format Dart (single batched subprocess) and Go concurrently before
    // writing or checking, so generation and CI agree and --check stays
    // read-only.
    let (dart_fmt_res, go_fmt_res) = std::thread::scope(|s| {
        let dart_fmt = s.spawn(|| format_dart_files(&mut dart_files));
        let go_fmt = s.spawn(|| format_go_files(&mut go_files));
        (
            dart_fmt.join().expect("dart formatter thread panicked"),
            go_fmt.join().expect("go formatter thread panicked"),
        )
    });
    dart_fmt_res?;
    go_fmt_res?;

    let mut files = Vec::new();
    if let Some(v) = rust_files {
        files.extend(v);
    }
    files.extend(dart_files);
    if let Some(v) = csharp_files {
        files.extend(v);
    }
    if let Some(v) = js_files {
        files.extend(v);
    }
    if let Some(v) = python_files {
        files.extend(v);
    }
    files.extend(go_files);
    let mut swift_c_shims = Vec::new();
    if let Some((api_files, shims)) = swift_files {
        files.extend(api_files);
        swift_c_shims = shims;
        files.extend(swift_c_shims.iter().cloned());
    }
    if let Some(res) = ref_result {
        files.extend(res?);
    }

    write_files(&files, args.check)?;
    if let Some(swift_repo) = args.swift.as_deref() {
        swift::prune_or_check_stale_c_shims(swift_repo, &swift_c_shims, args.check)?;
    }
    Ok(())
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

struct TempDirGuard(PathBuf);

impl Drop for TempDirGuard {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.0);
    }
}

/// Resolve the `dart` executable respecting `PATH` order on Windows, where
/// Flutter/FVM shims install `dart.bat` ahead of any older `dart.exe` on `PATH`
/// (which `Command::new("dart")` would otherwise pick via `CreateProcessW`).
fn dart_command() -> Command {
    #[cfg(windows)]
    {
        if let Some(path_var) = std::env::var_os("PATH") {
            for dir in std::env::split_paths(&path_var) {
                let exe = dir.join("dart.exe");
                if exe.is_file() {
                    return Command::new(exe);
                }
                let bat = dir.join("dart.bat");
                if bat.is_file() {
                    // Flutter/FVM places the real dart.exe under cache/dart-sdk/bin.
                    let flutter_dart = dir.join("cache").join("dart-sdk").join("bin").join("dart.exe");
                    if flutter_dart.is_file() {
                        return Command::new(flutter_dart);
                    }
                    let mut cmd = Command::new("cmd");
                    cmd.args(["/C", &bat.to_string_lossy()]);
                    return cmd;
                }
                let cmd_shim = dir.join("dart.cmd");
                if cmd_shim.is_file() {
                    let mut cmd = Command::new("cmd");
                    cmd.args(["/C", &cmd_shim.to_string_lossy()]);
                    return cmd;
                }
            }
        }
    }
    Command::new("dart")
}

/// Format every generated `.dart` file in a single `dart format` invocation by
/// staging them into a temporary directory, formatting in place, and reading
/// the results back. Avoids paying ~100 sequential Dart VM cold starts.
fn format_dart_files(files: &mut [GeneratedFile]) -> Result<()> {
    let dart_indices: Vec<usize> = files
        .iter()
        .enumerate()
        .filter(|(_, file)| file.path.extension().is_some_and(|ext| ext == "dart"))
        .map(|(index, _)| index)
        .collect();
    if dart_indices.is_empty() {
        return Ok(());
    }

    let unique = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|d| d.as_nanos())
        .unwrap_or(0);
    let stage_dir = std::env::temp_dir().join(format!(
        "nativeapi-dart-format-{}-{unique}",
        std::process::id()
    ));
    std::fs::create_dir_all(&stage_dir)
        .with_context(|| format!("failed to create staging dir {}", stage_dir.display()))?;
    let _guard = TempDirGuard(stage_dir.clone());

    let mut staged: Vec<(usize, PathBuf)> = Vec::with_capacity(dart_indices.len());
    for (slot, &file_index) in dart_indices.iter().enumerate() {
        let stem = files[file_index]
            .path
            .file_name()
            .and_then(|name| name.to_str())
            .unwrap_or("generated.dart");
        let staged_path = stage_dir.join(format!("{slot:04}_{stem}"));
        std::fs::write(&staged_path, &files[file_index].contents)
            .with_context(|| format!("failed to stage {}", staged_path.display()))?;
        staged.push((file_index, staged_path));
    }

    let run_fmt = |with_lang_version: bool| -> Result<std::process::Output> {
        let mut cmd = dart_command();
        cmd.args(["format", "--output=write", "--summary=none"]);
        if with_lang_version {
            cmd.arg("--language-version=3.9");
        }
        cmd.arg(&stage_dir);
        cmd.output()
            .context("Dart SDK is required to format generated Dart bindings")
    };

    let mut output = run_fmt(true)?;
    if !output.status.success() {
        let stderr = String::from_utf8_lossy(&output.stderr);
        if stderr.contains("language-version") {
            output = run_fmt(false)?;
        }
    }
    anyhow::ensure!(
        output.status.success(),
        "dart format failed: {}",
        String::from_utf8_lossy(&output.stderr)
    );

    for (file_index, staged_path) in staged {
        let formatted = std::fs::read_to_string(&staged_path)
            .with_context(|| format!("failed to read formatted {}", staged_path.display()))?;
        files[file_index].contents = formatted.replace("\r\n", "\n");
    }
    Ok(())
}

fn format_go_files(files: &mut [GeneratedFile]) -> Result<()> {
    for file in files {
        if file.path.extension().is_some_and(|ext| ext == "go") {
            file.contents = format_go(&file.contents)?;
        }
    }
    Ok(())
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
        Api, Class, ClassKind, Constructor, Enum, EnumVariant, Field, Header, Method, Param,
        Struct, TypeRef,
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
        let dart_web = dart::generate_web_bundle(&api, Path::new("dart"), prefix);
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

        // 8. Direct-IR raw FFI (Rust cnativeapi + Dart cnativeapi)
        let raw_rs = raw_ffi::generate_rust(&api, &origins, Path::new("rust"), prefix);
        assert!(raw_rs.contents.contains("pub struct native_view_frame_update_t"));
        assert!(raw_rs.contents.contains("pub fn native_batch_surface_set_frames(updates: *const native_view_frame_update_t, updates_count: usize);"));
        assert!(raw_rs.contents.contains("pub fn native_batch_surface_set_text_runs(batch_surface: native_batch_surface_t, runs: *const native_text_run_t, runs_count: usize) -> bool;"));
        let raw_dart = raw_ffi::generate_dart(&api, &origins, Path::new("dart"), prefix);
        assert!(raw_dart.contents.contains("const int NATIVE_INVALID_LISTENER_ID = 0;"));
        assert!(raw_dart.contents.contains("final class native_view_frame_update_t extends Struct"));
        assert!(raw_dart.contents.contains("external void native_batch_surface_set_frames(Pointer<native_view_frame_update_t> updates, int updates_count);"));
        assert!(raw_dart.contents.contains("external bool native_batch_surface_set_text_runs(int batch_surface, Pointer<native_text_run_t> runs, int runs_count);"));

        // 9. API references across all 7 languages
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

    #[test]
    fn bytes_type_generates_across_all_seven_bindings_raw_ffi_and_reference() {
        use codegen_shared::ir::{EventGroup, EventVariant};

        let header = Header {
            path: PathBuf::from("src/binary_bridge.h"),
            stem: "binary_bridge".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![Struct {
                name: "BinaryPacket".into(),
                qualified_name: "nativeapi::BinaryPacket".into(),
                fields: vec![
                    Field {
                        name: "label".into(),
                        ty: TypeRef::String,
                    },
                    Field {
                        name: "payload".into(),
                        ty: TypeRef::Bytes,
                    },
                ],
                methods: vec![],
                constants: vec![],
            }],
            events: vec![EventGroup {
                name: "BinaryEvent".into(),
                qualified_name: "nativeapi::BinaryEvent".into(),
                common: vec![Field {
                    name: "Header".into(),
                    ty: TypeRef::Bytes,
                }],
                variants: vec![EventVariant {
                    name: "BinaryChunkEvent".into(),
                    qualified_name: "nativeapi::BinaryChunkEvent".into(),
                    discriminant: "Chunk".into(),
                    fields: vec![Field {
                        name: "Chunk".into(),
                        ty: TypeRef::Bytes,
                    }],
                }],
            }],
            classes: vec![Class {
                name: "BinaryBridge".into(),
                qualified_name: "nativeapi::BinaryBridge".into(),
                kind: ClassKind::Instance,
                native_object: false,
                base: None,
                constructors: vec![Constructor {
                    params: vec![Param {
                        name: "seed".into(),
                        ty: TypeRef::Bytes,
                        has_default: false,
                    }],
                }],
                methods: vec![
                    Method {
                        name: "Write".into(),
                        return_type: TypeRef::Bool,
                        params: vec![Param {
                            name: "data".into(),
                            ty: TypeRef::Bytes,
                            has_default: false,
                        }],
                        is_const: false,
                        is_static: false,
                    },
                    Method {
                        name: "Read".into(),
                        return_type: TypeRef::Bytes,
                        params: vec![],
                        is_const: true,
                        is_static: false,
                    },
                    Method {
                        name: "EchoPacket".into(),
                        return_type: TypeRef::Struct {
                            name: "BinaryPacket".into(),
                            qualified_name: "nativeapi::BinaryPacket".into(),
                        },
                        params: vec![Param {
                            name: "packet".into(),
                            ty: TypeRef::Struct {
                                name: "BinaryPacket".into(),
                                qualified_name: "nativeapi::BinaryPacket".into(),
                            },
                            has_default: false,
                        }],
                        is_const: true,
                        is_static: false,
                    },
                    Method {
                        name: "ReadAsync".into(),
                        return_type: TypeRef::Void,
                        params: vec![Param {
                            name: "callback".into(),
                            ty: TypeRef::Callback {
                                params: vec![TypeRef::Bool, TypeRef::Bytes],
                            },
                            has_default: false,
                        }],
                        is_const: false,
                        is_static: false,
                    },
                ],
                event: Some("BinaryEvent".into()),
            }],
        };

        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = naming::type_origins(&api);
        let prefix = "native_";

        // 1. Rust
        let rust_support = rust::generate_support(Path::new("rust"));
        assert!(rust_support.contents.contains("pub(crate) unsafe fn read_bytes("));
        assert!(rust_support.contents.contains("pub(crate) unsafe fn read_bytes_view("));
        assert!(rust_support.contents.contains("pub(crate) fn bytes_view("));
        let rust_file = rust::generate(&api, &header, &origins, Path::new("rust"), prefix);
        assert!(rust_file.contents.contains("pub payload: Vec<u8>"));
        assert!(rust_file.contents.contains("pub fn new(seed: &[u8]) -> Option<Self>"));
        assert!(rust_file.contents.contains("pub fn write(&self, data: &[u8]) -> bool"));
        assert!(rust_file.contents.contains("pub fn read(&self) -> Vec<u8>"));
        assert!(rust_file.contents.contains("cnativeapi::free_native_bytes(raw);"));
        assert!(rust_file.contents.contains("crate::support::bytes_view(data)"));
        assert!(rust_file.contents.contains("crate::support::read_bytes(raw.header)"));
        assert!(rust_file.contents.contains("crate::support::read_bytes_view(arg1)"));

        // 2. Dart (+ callbacks + web)
        let dart_cb = dart::generate_callbacks(Path::new("dart"));
        assert!(dart_cb.contents.contains("import 'dart:typed_data';"));
        assert!(dart_cb.contents.contains("static Uint8List consumeBytes(c.native_bytes_t raw)"));
        assert!(dart_cb.contents.contains("static Uint8List readBytesView(c.native_bytes_view_t raw)"));
        let dart_file = dart::generate(&api, &header, &origins, Path::new("dart"), prefix);
        assert!(dart_file.contents.contains("import 'dart:typed_data';"));
        assert!(dart_file.contents.contains("final Uint8List payload;"));
        assert!(dart_file.contents.contains("bool write(Uint8List data)"));
        assert!(dart_file.contents.contains("Uint8List read()"));
        assert!(dart_file.contents.contains("NativeFfi.consumeBytes(raw)"));
        assert!(dart_file.contents.contains("NativeFfi.readBytesView(arg1)"));
        assert!(dart_file.contents.contains("Future<Uint8List> readAsyncAsync()"));
        let dart_web = dart::generate_web_bundle(&api, Path::new("dart"), prefix);
        assert!(dart_web.contents.contains("import 'dart:typed_data';"));
        assert!(dart_web.contents.contains("Uint8List read() => unsupported();"));

        // 3. C#
        let cs_support = csharp::generate_support(Path::new("csharp"));
        assert!(cs_support.contents.contains("public struct native_bytes_view_t"));
        assert!(cs_support.contents.contains("public struct native_bytes_t"));
        assert!(cs_support.contents.contains("public static extern void free_native_bytes(native_bytes_t bytes);"));
        let cs_files = csharp::generate(&api, &header, &origins, Path::new("csharp"), prefix, None);
        let cs_pub = &cs_files[0].contents;
        let cs_raw = &cs_files[1].contents;
        assert!(cs_raw.contains("public native_bytes_t payload;"));
        assert!(cs_raw.contains("native_binary_bridge_write(ulong self, native_bytes_view_t data)"));
        assert!(cs_raw.contains("native_bytes_t native_binary_bridge_read(ulong self)"));
        assert!(cs_pub.contains("public byte[] Payload;"));
        assert!(cs_pub.contains("public bool Write(byte[] data)"));
        assert!(cs_pub.contains("public byte[] Read()"));
        assert!(cs_pub.contains("Interop.ConsumeBytes("));
        assert!(cs_pub.contains("Interop.ReadBytesView(in arg1)"));

        // 4. JS / TypeScript
        let js_shared = js::generate_shared(&api, Path::new("js"), prefix);
        let js_types = &js_shared[0].contents;
        assert!(js_types.contains("CopyBytes(value.payload)"));
        assert!(js_types.contains("GetBytes(env, field, arena, &out->payload)"));
        assert!(js_types.contains("CopyBytes(event.data.chunk.chunk)"));
        let js_files = js::generate(&api, &header, &origins, Path::new("js"), prefix);
        let js_cc = &js_files[0].contents;
        let js_ts = &js_files[1].contents;
        assert!(js_cc.contains("native_bytes_view_t p0 = {}; NATIVEAPI_CHECK(GetBytes(env, args[1], arena, &p0));"));
        assert!(js_cc.contains("free_native_bytes(result);"));
        assert!(js_ts.contains("payload: Uint8Array;"));
        assert!(js_ts.contains("write(data: Uint8Array): boolean"));
        assert!(js_ts.contains("read(): Uint8Array"));
        assert!(js_ts.contains("readAsyncAsync(): Promise<Uint8Array>"));

        // 5. Python
        let py_shared = python::generate_shared(&api, Path::new("python"), prefix);
        let py_capi = &py_shared[0].contents;
        assert!(py_capi.contains("class native_bytes_view_t(Structure):"));
        assert!(py_capi.contains("class native_bytes_t(Structure):"));
        assert!(py_capi.contains("free_native_bytes = function(\"free_native_bytes\", None, [native_bytes_t])"));
        let py_mod = python::generate(&api, &header, &origins, Path::new("python"), prefix);
        assert!(py_mod.contents.contains("payload: bytes = b\"\""));
        assert!(py_mod.contents.contains("def write(self, data: bytes) -> bool:"));
        assert!(py_mod.contents.contains("def read(self) -> bytes:"));
        assert!(py_mod.contents.contains("_rt.bytes_view(data)"));
        assert!(py_mod.contents.contains("_rt.take_bytes(raw)"));
        assert!(py_mod.contents.contains("_rt.bytes_owned(self.payload)"));
        assert!(py_mod.contents.contains("raw._keep = kept"));

        // 6. Go
        let mut go_files = go::generate(&api, Path::new("go"));
        format_go_files(&mut go_files).expect("generated Go bytes code must pass gofmt");
        let go_src = &go_files[0].contents;
        let go_bridge = &go_files[1].contents;
        assert!(go_src.contains("Payload []byte"));
        assert!(go_src.contains("func (bb *BinaryBridge) Write(data []byte) error"));
        assert!(go_src.contains("func (bb *BinaryBridge) Read() []byte"));
        assert!(go_src.contains("defer C.free_native_bytes(result)"));
        assert!(go_src.contains("bytesViewToC(data)"));
        assert!(go_src.contains("bytesToC(value.Payload)"));
        assert!(go_src.contains("bytesViewFromC(arg1)"));
        assert!(go_bridge.contains("native_bytes_view_t arg1"));

        // 7. Swift
        let swift_support = swift::generate_support(&api, Path::new("swift"));
        assert!(swift_support.contents.contains("func nativeapiBytes(_ raw: native_bytes_t) -> Data"));
        assert!(swift_support.contents.contains("func nativeapiBytesView(_ raw: native_bytes_view_t) -> Data"));
        let swift_file = swift::generate(&api, &header, &origins, Path::new("swift"), prefix, None);
        assert!(swift_file.contents.contains("import Foundation"));
        assert!(swift_file.contents.contains("public var payload: Data"));
        assert!(swift_file.contents.contains("public func write(_ data: Data) -> Bool"));
        assert!(swift_file.contents.contains("public func read() -> Data"));
        assert!(swift_file.contents.contains("defer { free_native_bytes(raw) }"));
        assert!(swift_file.contents.contains("nativeapiBytesView(arg1)"));

        // 8. Direct-IR raw FFI (Rust cnativeapi + Dart cnativeapi)
        let raw_rs = raw_ffi::generate_rust(&api, &origins, Path::new("rust"), prefix);
        assert!(raw_rs.contents.contains("pub struct native_bytes_view_t { pub data: *const u8, pub length: usize }"));
        assert!(raw_rs.contents.contains("pub struct native_bytes_t { pub data: *mut u8, pub length: usize }"));
        assert!(raw_rs.contents.contains("pub fn free_native_bytes(bytes: native_bytes_t);"));
        let raw_dart = raw_ffi::generate_dart(&api, &origins, Path::new("dart"), prefix);
        assert!(raw_dart.contents.contains("final class native_bytes_view_t extends Struct"));
        assert!(raw_dart.contents.contains("final class native_bytes_t extends Struct"));
        assert!(raw_dart.contents.contains("external void free_native_bytes(native_bytes_t bytes);"));

        // 9. API references (C++ + all 7 bindings)
        let refs = references(&api, &origins, prefix);
        let api_ref_files = api_reference::generate(&api, &refs, Path::new("src"), Path::new("api"));
        let mod_json = &api_ref_files[0].contents;
        assert!(mod_json.contains("std::vector<uint8_t>"));
        for (lang, expected_write, expected_read) in [
            ("rust", "&[u8]", "Vec<u8>"),
            ("dart", "Uint8List", "Uint8List"),
            ("csharp", "byte[]", "byte[]"),
            ("js", "Uint8Array", "Uint8Array"),
            ("python", "bytes", "bytes"),
            ("go", "[]byte", "[]byte"),
            ("swift", "Data", "Data"),
        ] {
            let lang_ref = refs.get(lang).expect(lang);
            let write_sig = &lang_ref
                .entries
                .get("BinaryBridge::Write")
                .expect(lang)
                .signature;
            let read_sig = &lang_ref
                .entries
                .get("BinaryBridge::Read")
                .expect(lang)
                .signature;
            assert!(
                write_sig.contains(expected_write),
                "{lang} Write signature `{write_sig}` missing `{expected_write}`"
            );
            assert!(
                read_sig.contains(expected_read),
                "{lang} Read signature `{read_sig}` missing `{expected_read}`"
            );
        }
    }

    #[test]
    fn application_set_identifier_rejects_interior_nul_across_all_seven_bindings() {
        let header = Header {
            path: PathBuf::from("src/application.h"),
            stem: "application".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![],
            events: vec![],
            classes: vec![Class {
                name: "Application".into(),
                qualified_name: "nativeapi::Application".into(),
                kind: ClassKind::Singleton,
                native_object: false,
                constructors: vec![],
                methods: vec![Method {
                    name: "SetIdentifier".into(),
                    return_type: TypeRef::Bool,
                    params: vec![Param {
                        name: "identifier".into(),
                        ty: TypeRef::String,
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: false,
                }],
                event: None,
                base: None,
            }],
        };
        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = naming::type_origins(&api);
        let prefix = "native_";

        let rust_file = rust::generate(&api, &header, &origins, Path::new("rust"), prefix);
        assert!(
            rust_file
                .contents
                .contains("if identifier.contains('\\0') { return false; }")
        );

        let dart_file = dart::generate(&api, &header, &origins, Path::new("dart"), prefix);
        assert!(
            dart_file
                .contents
                .contains("if (identifier.codeUnits.contains(0)) { return false; }")
        );

        let cs_files = csharp::generate(
            &api,
            &header,
            &origins,
            Path::new("csharp"),
            prefix,
            None,
        );
        assert!(cs_files.iter().any(|file| {
            file.contents.contains(
                "if (identifier is null || identifier.IndexOf('\\0') >= 0) return false;",
            )
        }));

        let js_files = js::generate(&api, &header, &origins, Path::new("js"), prefix);
        assert!(js_files.iter().any(|file| {
            file.contents.contains(concat!(
                "for (const ch of identifier) { ",
                "const cp = ch.codePointAt(0)!; ",
                "if (cp === 0 || (cp >= 0xd800 && cp <= 0xdfff)) return false; }"
            ))
        }));

        let py_mod = python::generate(&api, &header, &origins, Path::new("python"), prefix);
        assert!(py_mod.contents.contains(concat!(
            "if \"\\x00\" in identifier or ",
            "any(0xD800 <= ord(ch) <= 0xDFFF for ch in identifier):\n",
            "            return False"
        )));

        let go_files = go::generate(&api, Path::new("go"));
        assert!(go_files.iter().any(|file| {
            file.contents.contains(concat!(
                "for i := 0; i < len(identifier); i++ { ",
                "if identifier[i] == 0 { return ErrOperationFailed } }"
            ))
        }));

        let swift_file = swift::generate(
            &api,
            &header,
            &origins,
            Path::new("swift"),
            prefix,
            None,
        );
        assert!(
            swift_file
                .contents
                .contains("if identifier.utf8.contains(0) { return false }")
        );
    }

    #[test]
    fn file_manager_get_path_kind_rejects_interior_nul_across_all_seven_bindings() {
        let header = Header {
            path: PathBuf::from("src/file_manager.h"),
            stem: "file_manager".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![Enum {
                name: "FilePathKind".into(),
                qualified_name: "nativeapi::FilePathKind".into(),
                variants: vec![
                    EnumVariant {
                        name: "Unknown".into(),
                        value: 0,
                    },
                    EnumVariant {
                        name: "File".into(),
                        value: 1,
                    },
                ],
            }],
            structs: vec![],
            events: vec![],
            classes: vec![Class {
                name: "FileManager".into(),
                qualified_name: "nativeapi::FileManager".into(),
                kind: ClassKind::Singleton,
                native_object: false,
                constructors: vec![],
                methods: vec![Method {
                    name: "GetPathKind".into(),
                    return_type: TypeRef::Enum {
                        name: "FilePathKind".into(),
                        qualified_name: "nativeapi::FilePathKind".into(),
                    },
                    params: vec![Param {
                        name: "path".into(),
                        ty: TypeRef::String,
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: false,
                }],
                event: None,
                base: None,
            }],
        };
        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = naming::type_origins(&api);
        let prefix = "native_";

        let rust_file = rust::generate(&api, &header, &origins, Path::new("rust"), prefix);
        assert!(
            rust_file
                .contents
                .contains("if path.contains('\\0') { return FilePathKind::Unknown; }")
        );

        let dart_file = dart::generate(&api, &header, &origins, Path::new("dart"), prefix);
        assert!(
            dart_file
                .contents
                .contains("if (!NativeFfi.validUtf8String(path)) { return FilePathKind.unknown; }")
        );
        let dart_support = dart::generate_callbacks(Path::new("dart"));
        assert!(dart_support.contents.contains("static bool validUtf8String(String? value)"));
        assert!(dart_support.contents.contains("if (unit == 0) return false;"));
        assert!(dart_support.contents.contains("if (unit >= 0xd800 && unit <= 0xdbff)"));
        assert!(
            dart_support
                .contents
                .contains("static bool validClipboardText(String? value) => validUtf8String(value);")
        );

        let cs_files = csharp::generate(
            &api,
            &header,
            &origins,
            Path::new("csharp"),
            prefix,
            None,
        );
        assert!(cs_files.iter().any(|file| {
            file.contents.contains(
                "if (path is null || !Interop.ValidUtf8String(path)) return FilePathKind.Unknown;",
            )
        }));
        let cs_support = csharp::generate_support(Path::new("csharp"));
        assert!(cs_support.contents.contains("public static bool ValidUtf8String(string? value)"));
        assert!(cs_support.contents.contains("if (value.IndexOf((char)0) >= 0) return false;"));
        assert!(
            cs_support
                .contents
                .contains("new System.Text.UTF8Encoding(false, true).GetByteCount(value)")
        );
        assert!(
            cs_support
                .contents
                .contains("public static bool ValidClipboardText(string? value) => ValidUtf8String(value);")
        );

        let js_files = js::generate(&api, &header, &origins, Path::new("js"), prefix);
        assert!(js_files.iter().any(|file| {
            file.contents.contains(concat!(
                "for (const ch of path) { ",
                "const cp = ch.codePointAt(0)!; ",
                "if (cp === 0 || (cp >= 0xd800 && cp <= 0xdfff)) return FilePathKind.Unknown; }"
            ))
        }));

        let py_mod = python::generate(&api, &header, &origins, Path::new("python"), prefix);
        assert!(py_mod.contents.contains(concat!(
            "if \"\\x00\" in path or ",
            "any(0xD800 <= ord(ch) <= 0xDFFF for ch in path):\n",
            "            return FilePathKind.UNKNOWN"
        )));

        let go_files = go::generate(&api, Path::new("go"));
        assert!(go_files.iter().any(|file| {
            file.contents.contains(concat!(
                "for i := 0; i < len(path); i++ { ",
                "if path[i] == 0 { return FilePathKindUnknown } }"
            ))
        }));

        let swift_file = swift::generate(
            &api,
            &header,
            &origins,
            Path::new("swift"),
            prefix,
            None,
        );
        assert!(
            swift_file
                .contents
                .contains("if path.utf8.contains(0) { return .unknown }")
        );
    }
}
