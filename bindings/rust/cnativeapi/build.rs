use cmake::Config;
use std::env;
use std::fs;
use std::path::PathBuf;

/// Extracts a flat string array under `platform_links.<platform>.<key>` from
/// `core/src/modules.json` without pulling a JSON parser into build-deps.
fn manifest_platform_links(manifest: &str, platform: &str, key: &str) -> Vec<String> {
    let Some((_, after_links)) = manifest.split_once("\"platform_links\"") else {
        return Vec::new();
    };
    let links_section = after_links
        .split_once("\"base_modules\"")
        .map_or(after_links, |(section, _)| section);
    let plat_needle = format!("\"{platform}\"");
    let Some((_, after_plat)) = links_section.split_once(&plat_needle) else {
        return Vec::new();
    };
    let Some((_, after_open)) = after_plat.split_once('{') else {
        return Vec::new();
    };
    let Some((plat_block, _)) = after_open.split_once('}') else {
        return Vec::new();
    };
    let key_needle = format!("\"{key}\"");
    let Some((_, after_key)) = plat_block.split_once(&key_needle) else {
        return Vec::new();
    };
    let Some((_, after_bracket)) = after_key.split_once('[') else {
        return Vec::new();
    };
    let Some((array_body, _)) = after_bracket.split_once(']') else {
        return Vec::new();
    };
    array_body
        .split(',')
        .filter_map(|item| {
            let trimmed = item.trim();
            trimmed
                .strip_prefix('"')
                .and_then(|s| s.strip_suffix('"'))
                .map(str::to_owned)
        })
        .collect()
}

fn main() {
    let target_os = env::var("CARGO_CFG_TARGET_OS").unwrap();
    let _target_arch = env::var("CARGO_CFG_TARGET_ARCH").unwrap();

    // Inside the nativeapi repository the crate builds the checkout's
    // core/. A packaged crate carries its own copy in cxx_impl/, which the release
    // workflow puts there before `cargo publish`.
    let manifest_dir = PathBuf::from(env::var("CARGO_MANIFEST_DIR").unwrap());
    let vendored = manifest_dir.join("cxx_impl");
    let core = if vendored.join("CMakeLists.txt").exists() {
        vendored
    } else {
        manifest_dir.join("../../../core")
    };
    assert!(
        core.join("CMakeLists.txt").exists(),
        "nativeapi core sources not found at {}; run `git submodule update --init core`",
        core.display()
    );
    for path in ["src", "include", "CMakeLists.txt"] {
        println!("cargo:rerun-if-changed={}", core.join(path).display());
    }
    let manifest_path = core.join("src/modules.json");
    println!("cargo:rerun-if-changed={}", manifest_path.display());
    let manifest = fs::read_to_string(&manifest_path)
        .unwrap_or_else(|e| panic!("failed to read {}: {e}", manifest_path.display()));

    // Configure CMake build
    let mut cmake_config = Config::new(&core);

    let profile = cmake_config.get_profile().to_owned();

    // Platform-specific configurations
    match target_os.as_str() {
        "macos" => {
            cmake_config.define("CMAKE_SYSTEM_NAME", "Darwin");
            // Match Rust's deployment target so availability-annotated native
            // APIs remain weak imports on older macOS versions.
            println!("cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET");
            let deployment_target = env::var("MACOSX_DEPLOYMENT_TARGET")
                .ok()
                .or_else(|| {
                    let output = std::process::Command::new(env::var("RUSTC").ok()?)
                        .args([
                            "--print",
                            "deployment-target",
                            "--target",
                            &env::var("TARGET").ok()?,
                        ])
                        .output()
                        .ok()?;
                    if !output.status.success() {
                        return None;
                    }
                    String::from_utf8(output.stdout)
                        .ok()?
                        .trim()
                        .split_once('=')
                        .map(|(_, value)| value.to_owned())
                })
                .unwrap_or_else(|| {
                    if _target_arch == "aarch64" {
                        "11.0"
                    } else {
                        "10.12"
                    }
                    .into()
                });
            cmake_config.define("CMAKE_OSX_DEPLOYMENT_TARGET", deployment_target);
            // The Objective-C++ implementations rely on ARC to retain native
            // objects across the host's autorelease pools (notably tray items).
            cmake_config.define("CMAKE_OBJCXX_FLAGS", "-fobjc-arc");
            for framework in manifest_platform_links(&manifest, "macos", "frameworks") {
                println!("cargo:rustc-link-lib=framework={framework}");
            }
            // ScreenCaptureKit is autolinked by the capture object so apps not
            // using capture do not acquire an unconditional SCK dependency.
            for framework in manifest_platform_links(&manifest, "macos", "weak_frameworks") {
                if framework != "ScreenCaptureKit" {
                    println!("cargo:rustc-link-lib=framework={framework}");
                }
            }
        }
        "ios" => {
            cmake_config.define("CMAKE_SYSTEM_NAME", "iOS");
            for framework in manifest_platform_links(&manifest, "ios", "frameworks") {
                println!("cargo:rustc-link-lib=framework={framework}");
            }
            // Cargo does not propagate `rustc-link-arg=-Wl,-weak_framework,...`
            // from library crates to downstream binaries, so emit standard
            // framework links (matching macOS above; requires iOS 13+ for CoreHaptics).
            for framework in manifest_platform_links(&manifest, "ios", "weak_frameworks") {
                println!("cargo:rustc-link-lib=framework={framework}");
            }
        }
        "linux" => {
            cmake_config.define("CMAKE_SYSTEM_NAME", "Linux");
            println!("cargo:rerun-if-env-changed=NATIVEAPI_LINUX_BACKEND");
            let use_gtk3 = env::var("CARGO_FEATURE_GTK3").is_ok()
                || env::var("NATIVEAPI_LINUX_BACKEND")
                    .map(|v| v.eq_ignore_ascii_case("GTK3"))
                    .unwrap_or(false);
            let (backend, gtk_pkg) = if use_gtk3 {
                ("GTK3", "gtk+-3.0")
            } else {
                ("GTK4", "gtk4")
            };
            cmake_config.define("NATIVEAPI_LINUX_BACKEND", backend);
            // Note: Linux dependencies (GTK, X11, etc.) should be installed on the system
            for library in [gtk_pkg, "x11", "xi"] {
                pkg_config::Config::new().probe(library).unwrap();
            }
            println!("cargo:rustc-link-lib=pthread");
        }
        "windows" => {
            for library in manifest_platform_links(&manifest, "windows", "libs") {
                println!("cargo:rustc-link-lib={library}");
            }
        }
        "android" => {
            cmake_config.define("ANDROID", "ON");
            for library in manifest_platform_links(&manifest, "android", "libs") {
                println!("cargo:rustc-link-lib={library}");
            }
        }
        _ => {
            println!("cargo:warning=Unsupported target OS: {}", target_os);
        }
    }

    // Forward optional module include/exclude filters to core's CMake build.
    println!("cargo:rerun-if-env-changed=NATIVEAPI_INCLUDE_MODULES");
    println!("cargo:rerun-if-env-changed=NATIVEAPI_EXCLUDE_MODULES");
    if let Ok(include_modules) = env::var("NATIVEAPI_INCLUDE_MODULES") {
        if !include_modules.trim().is_empty() {
            cmake_config.define("NATIVEAPI_INCLUDE_MODULES", include_modules);
        }
    }
    if let Ok(exclude_modules) = env::var("NATIVEAPI_EXCLUDE_MODULES") {
        if !exclude_modules.trim().is_empty() {
            cmake_config.define("NATIVEAPI_EXCLUDE_MODULES", exclude_modules);
        }
    }

    // Build the library with CMake, using build target instead of install
    let dst = cmake_config.build_target("nativeapi").build();

    // Tell cargo where to find the compiled library
    // The actual library file is libnativeapi.a in build/src/
    let build_dir = dst.join("build");
    let src_dir = build_dir.join("src");

    println!("cargo:rustc-link-search=native={}", src_dir.display());
    // Visual Studio generators put artifacts in Debug/Release below src/.
    println!(
        "cargo:rustc-link-search=native={}",
        src_dir.join(profile).display()
    );

    // Link the static library - note the library is named libnativeapi.a, not libnativeapi.a
    // So we need to link it as "nativeapi" (without the "lib" prefix and ".a" suffix)
    println!("cargo:rustc-link-lib=static=nativeapi");

    // On macOS and iOS, we also need to link against libc++
    if target_os == "macos" || target_os == "ios" {
        println!("cargo:rustc-link-lib=c++");
    }

    // On Linux, we need to link against libstdc++
    if target_os == "linux" {
        println!("cargo:rustc-link-lib=stdc++");
    }
}
