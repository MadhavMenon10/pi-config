#!/usr/bin/env bash
set -euo pipefail

version="0.9.3"
expected_sha256="4b3f01a8df8b4c36e399b21efdbe59d4349dbde83c46272f3da093e13fce0b7d"
url="https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-arm64.dmg"
applications_dir="${APPLICATIONS_DIR:-/Applications}"
app="$applications_dir/LearnHarness.app"

fail() {
    echo "STOPPED: $1" >&2
    exit 1
}

if [ "$(uname -s)" != "Darwin" ]; then
    fail "this script only runs on a Mac."
fi

if [ "$(uname -m)" != "arm64" ]; then
    fail "this script needs an Apple Silicon Mac (M1 or newer). If you have one, turn off 'Open using Rosetta' for Terminal and try again."
fi

macos_version="$(sw_vers -productVersion)"
if [ "${macos_version%%.*}" -lt 13 ]; then
    fail "LearnHarness needs macOS 13 or newer. You have $macos_version. Update macOS first."
fi

if ! xcode-select -p >/dev/null 2>&1; then
    xcode-select --install || true
    fail "a window just opened to install Apple's C++ tools. Click Install, wait for it to finish, then run this script again."
fi
echo "OK  C++ compiler tools are installed."

if [ -d "$app" ]; then
    echo "OK  LearnHarness is already installed. It updates itself from Settings, General."
    open "$app"
    exit 0
fi

work_dir="$(mktemp -d)"
mount_dir="$work_dir/mount"
dmg="$work_dir/LearnHarness.dmg"
mounted="no"

cleanup() {
    if [ "$mounted" = "yes" ]; then
        hdiutil detach "$mount_dir" -quiet || true
    fi
    rm -rf "$work_dir"
}
trap cleanup EXIT

echo "Downloading LearnHarness $version (about 190 MB)..."
curl -fL --progress-bar -o "$dmg" "$url" || fail "the download failed. Check your internet connection and try again."

actual_sha256="$(shasum -a 256 "$dmg" | cut -d ' ' -f 1)"
if [ "$actual_sha256" != "$expected_sha256" ]; then
    fail "the downloaded file does not match the expected checksum, so nothing was installed."
fi
echo "OK  The download matches the expected checksum."

mkdir -p "$mount_dir"
hdiutil attach "$dmg" -nobrowse -readonly -quiet -mountpoint "$mount_dir"
mounted="yes"

if ! ditto "$mount_dir/LearnHarness.app" "$app"; then
    rm -rf "$app"
    fail "could not copy the app into $applications_dir. Drag it there by hand instead (see docs/instructions.md)."
fi

if ! codesign --verify --deep --strict "$app" || ! spctl --assess --type execute "$app"; then
    rm -rf "$app"
    fail "macOS could not confirm who signed the app, so it was removed."
fi
echo "OK  LearnHarness is installed and signed."

open "$app"
echo
echo "Next: follow docs/instructions.md from the step called 'Connect an AI'."
