#!/usr/bin/env bash
set -euo pipefail
tag=${1:?Expected RustCord release tag}
case "$tag" in
  v[0-9]*) ;;
  *) printf 'Invalid RustCord release tag: %s\n' "$tag" >&2; exit 1 ;;
esac
for asset in \
  "rustcord-$tag-macOS-X64.zip" \
  "rustcord-$tag-macOS-ARM64.zip" \
  "rustcord-$tag-Windows-X64.zip" \
  "rustcord-$tag-Windows-ARM64.zip" \
  "rustcord-$tag-Linux-X64.AppImage" \
  "rustcord-$tag-Linux-X64.AppImage.zsync" \
  "rustcord-$tag-Linux-x86_64.flatpak"
do
  if [[ ! -s "$asset" ]]; then
    printf 'Missing RustCord release asset: %s\n' "$asset" >&2
    exit 1
  fi
done
shopt -s nullglob
for extension in deb rpm pkg.tar.zst; do
  packages=(rustcord-"$tag"-Linux-*."$extension")
  if (( ${#packages[@]} == 0 )); then
    printf 'Missing RustCord Linux %s package\n' "$extension" >&2
    exit 1
  fi
done
sha256sum rustcord-* > SHA256SUMS.txt
