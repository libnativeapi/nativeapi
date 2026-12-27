#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 2 ]]; then
  echo "Usage: $0 <ARM64 Swift Static Linux SDK sysroot> <output directory>" >&2
  exit 2
fi

binding="$(cd "$(dirname "$0")/.." && pwd)"
sdk="$(cd "$1" && pwd)"
mkdir -p "$2"
output="$(cd "$2" && pwd)"
resources="$sdk/usr/lib/swift_static"
libraries="$resources/linux-static"
if [[ ! -d "$libraries" ]]; then
  echo "Expected the ARM64 sysroot from the Swift Static Linux SDK." >&2
  exit 1
fi
# Serialized SDK modules reference this empty Clang VFS overlay.
if [[ ! -e "$resources/<clang-system-vfs-overlay>" ]]; then
  printf '%s\n' '{"version":0,"roots":[]}' > "$resources/<clang-system-vfs-overlay>"
fi
if [[ ! -f "$binding/Sources/CNativeAPI/core/include/nativeapi.h" ]]; then
  echo "Initialize the NativeAPI core submodule before building the Swift binding." >&2
  exit 1
fi

if [[ -n "${SWIFT_TOOLCHAIN_BIN:-}" ]]; then
  swiftc=("$SWIFT_TOOLCHAIN_BIN/swiftc")
  ar=("$SWIFT_TOOLCHAIN_BIN/llvm-ar")
  toolchain=()
else
  swiftc=(swiftly run swiftc)
  ar=(swiftly run llvm-ar)
  toolchain=(+6.4.2)
fi

exclude_list="${NATIVEAPI_EXCLUDE_MODULES:-}"
case "$(printf '%s' "${NATIVEAPI_MOBILE_PRESET:-}" | tr '[:lower:]' '[:upper:]')" in
  1|ON|TRUE|YES)
    mobile_excludes="tray_icon,tray_manager,window_taskbar,launch_at_login,screen_capturer,screen_recorder,audio_capturer"
    exclude_list="${exclude_list:+$exclude_list,}$mobile_excludes"
    ;;
esac

exclude_flags=()
excluded_stems=()
if [[ -n "$exclude_list" ]]; then
  IFS=',;' read -r -a raw_excludes <<< "$exclude_list"
  for raw_mod in "${raw_excludes[@]}"; do
    mod="$(printf '%s' "$raw_mod" | tr -d '[:space:]')"
    [[ -z "$mod" ]] && continue
    excluded_stems+=("$mod")
    upper="$(printf '%s' "$mod" | tr '[:lower:]' '[:upper:]' | sed 's/[^A-Z0-9_]/_/g')"
    exclude_flags+=("-D" "NATIVEAPI_EXCLUDE_${upper}")
  done
fi

pascal_to_snake() {
  printf '%s' "$1" \
    | sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' \
    | tr '[:upper:]' '[:lower:]'
}

sources=()
while IFS= read -r -d '' source; do
  base="$(basename "$source" .swift)"
  stem="$(pascal_to_snake "$base")"
  skip=0
  for ex in "${excluded_stems[@]+"${excluded_stems[@]}"}"; do
    if [[ "$stem" == "$ex" ]]; then
      skip=1
      break
    fi
  done
  if [[ "$skip" -eq 0 ]]; then
    sources+=("$source")
  fi
done < <(find "$binding/Sources/NativeAPI" -name '*.swift' -print0)

# Swift objects use the musl runtime ABI. The OHOS NDK compiles the C/C++
# core separately and links it with this object into the UIAbility library.
"${swiftc[@]}" -target aarch64-swift-linux-musl -sdk "$sdk" -resource-dir "$resources" \
  -static-stdlib -swift-version 5 -parse-as-library -whole-module-optimization -O \
  "${exclude_flags[@]+"${exclude_flags[@]}"}" \
  -I "$binding/Sources/CNativeAPI/include" -emit-object -emit-module -module-name NativeAPI \
  -emit-module-path "$output/NativeAPI.swiftmodule" -o "$output/NativeAPI.o" \
  "${sources[@]}" ${toolchain[@]+"${toolchain[@]}"}

# Stage the Swift/Foundation static archives and strip the local-exec TLS
# exception object so the resulting archives link cleanly into an OHOS .so.
for name in swiftCore swift_Concurrency swift_StringProcessing swift_RegexParser \
  swiftMusl swiftSynchronization swiftDispatch dispatch BlocksRuntime \
  Foundation FoundationEssentials FoundationInternationalization CoreFoundation \
  _FoundationCShims _FoundationCollections _FoundationICU; do
  cp "$libraries/lib$name.a" "$output/"
done
cp "$libraries/aarch64/swiftrt.o" "$sdk/usr/lib/libc++.a" "$sdk/usr/lib/libc++abi.a" \
  "$sdk/usr/lib/libfts.a" "$output/"
"${ar[@]}" d "$output/libc++abi.a" cxa_exception_storage.cpp.o ${toolchain[@]+"${toolchain[@]}"}
