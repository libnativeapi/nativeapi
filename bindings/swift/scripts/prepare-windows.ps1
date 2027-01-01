param()
$ErrorActionPreference = 'Stop'

# NativeAPI SwiftPM targets now compile core/src through generated per-file
# forwarding shims under Sources/CNativeAPI*/CoreSources, so POSIX symlinks
# and NTFS junctions are no longer needed on Windows. Keep this script as a
# compatibility check that verifies core is initialized and cleans up any
# legacy junctions left behind by older checkouts.
$packageRoot = Split-Path -Parent $PSScriptRoot
$workspaceRoot = [IO.Path]::GetFullPath((Join-Path $packageRoot '../..'))
$coreRoot = Join-Path $workspaceRoot 'core'
if (!(Test-Path -LiteralPath (Join-Path $coreRoot 'include/nativeapi.h'))) {
  throw "Initialize core first: git -C `"$workspaceRoot`" submodule update --init core"
}

$legacyLinks = @(
  'Sources/CNativeAPI/core',
  'Sources/CNativeAPIPlatformMacOS/core',
  'Sources/CNativeAPIPlatformIOS/core',
  'Sources/CNativeAPIPlatformLinux/core',
  'Sources/CNativeAPIPlatformWindows/core',
  'Sources/CNativeAPIPlatformWASI/core',
  'Sources/CNativeAPIPlatformAndroid/core'
)

foreach ($rel in $legacyLinks) {
  $linkPath = Join-Path $packageRoot $rel
  $item = Get-Item -LiteralPath $linkPath -Force -ErrorAction SilentlyContinue
  if ($item -and $item.LinkType) {
    Remove-Item -LiteralPath $linkPath -Force
  }
}

Write-Output 'NativeAPI Swift sources are ready (core symlinks are no longer required).'
