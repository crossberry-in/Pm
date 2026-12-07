#!/bin/sh
set -eu

VERSION="3.12.0"
TMP="$(mktemp -d)"
cleanup() {
    rm -rf "$TMP"
}
trap cleanup EXIT INT TERM

info() { printf '[INFO] %s\n' "$1"; }
success() { printf '[OK] %s\n' "$1"; }
error() { printf '[ERROR] %s\n' "$1" >&2; }

# Select the matching Mozhi runtime archive for this machine.
ARCH="$(uname -m)"
case "$ARCH" in
    x86_64|amd64)
        URL="https://cbjs.vercel.app/runtime-linux-x86_64%20(1).zip"
        ;;
    aarch64|arm64)
        URL="https://cbjs.vercel.app/mz-arm64.zip"
        ;;
    *)
        error "Unsupported CPU architecture: $ARCH"
        exit 1
        ;;
esac

# Use Termux PREFIX when available; otherwise use a user-writable location.
if [ -n "${PREFIX:-}" ] && [ -d "$PREFIX/bin" ] && [ -w "$PREFIX/bin" ]; then
    DEST="$PREFIX/bin"
elif [ -w "/usr/local/bin" ]; then
    DEST="/usr/local/bin"
else
    DEST="${HOME:-$TMP}/.local/bin"
fi

info "Installing Mozhi v$VERSION for $ARCH"
info "Downloading $URL"
curl -fsSL --retry 3 --retry-delay 2 "$URL" -o "$TMP/mozhi.zip"

if ! command -v unzip >/dev/null 2>&1; then
    error "unzip is required to extract Mozhi."
    exit 1
fi

mkdir -p "$TMP/extracted" "$DEST"
unzip -q "$TMP/mozhi.zip" -d "$TMP/extracted"

BINARY="$(find "$TMP/extracted" -type f -name mz -print -quit)"
if [ -z "$BINARY" ]; then
    error "The archive does not contain an executable named mz."
    unzip -l "$TMP/mozhi.zip" >&2
    exit 1
fi

chmod 755 "$BINARY"
install -m 755 "$BINARY" "$DEST/mz"

# Add the install directory to PATH for GitHub Actions and future shells.
if [ -n "${GITHUB_PATH:-}" ]; then
    printf '%s\n' "$DEST" >> "$GITHUB_PATH"
fi

export PATH="$DEST:$PATH"
hash -r 2>/dev/null || true

if ! "$DEST/mz" --version; then
    error "Mozhi was installed, but its version check failed."
    exit 1
fi

success "Mozhi v$VERSION installed at $DEST/mz"
