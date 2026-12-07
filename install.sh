#!/usr/bin/env bash
set -euo pipefail

REPO="crossberry-in/Pm"
API="https://api.github.com/repos/${REPO}/releases/latest"
BASE="https://github.com/${REPO}/releases/latest/download"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

info() { printf '\033[1;36m[pm installer]\033[0m %s\n' "$*"; }
fail() { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

OS="$(uname -s)"
MACHINE="$(uname -m)"

if [ -n "${PREFIX:-}" ] && [ -d "$PREFIX" ]; then
  command -v clang++ >/dev/null 2>&1 || {
    info "Installing compiler in Termux..."
    pkg install -y clang
  }
  info "Building PM from source for Termux ($MACHINE)..."
  curl -fsSL "https://raw.githubusercontent.com/${REPO}/main/src/pm.cpp" -o "$TMP/pm.cpp"
  clang++ -std=c++17 -O2 -Wall -Wextra "$TMP/pm.cpp" -o "$TMP/pm"
  install -Dm755 "$TMP/pm" "$PREFIX/bin/pm"
  info "Installed PM to $PREFIX/bin/pm"
  exit 0
fi

[ "$OS" = "Linux" ] || fail "Supported targets: Debian/Ubuntu Linux and Termux. Detected: $OS"
command -v dpkg >/dev/null 2>&1 || fail "This Linux installer currently requires dpkg/APT."

ARCH="$(dpkg --print-architecture)"
case "$ARCH" in
  amd64|arm64) ;;
  *) fail "No Debian package is published for architecture: $ARCH" ;;
esac

command -v curl >/dev/null 2>&1 || fail "curl is required."
TAG="$(curl -fsSL "$API" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n1)"
[ -n "$TAG" ] || fail "Could not determine the latest PM release."

VERSION="${TAG#v}"
DEB="pm_${VERSION}_${ARCH}.deb"
info "Detected Debian architecture: $ARCH"
info "Downloading PM $TAG ($DEB)..."
curl -fL "$BASE/$DEB" -o "$TMP/$DEB"
curl -fL "$BASE/$DEB.sha256" -o "$TMP/$DEB.sha256"
(
  cd "$TMP"
  sha256sum -c "$DEB.sha256"
)
info "Installing $DEB..."
if [ "$(id -u)" -eq 0 ]; then
  apt install -y "$TMP/$DEB"
else
  sudo apt install -y "$TMP/$DEB"
fi
info "PM installation completed."
