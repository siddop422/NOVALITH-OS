#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ "$(id -u)" -ne 0 ]]; then
    echo "This build needs root privileges. Re-running with sudo..." >&2
    exec sudo -E "$0" "$@"
fi

for tool in lb debootstrap xorriso; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Missing build tool: $tool" >&2
        echo "See BUILDING.md for the complete dependency list." >&2
        exit 1
    fi
done

echo "==> Cleaning previous live-build output"
lb clean --purge || true

echo "==> Generating NovalithOS filesystem configuration"
./scripts/prepare-config.sh

echo "==> Configuring Debian Live"
lb config

echo "==> Building NovalithOS (Debian packages will be downloaded)"
lb build

VERSION="$(tr -d '[:space:]' < VERSION)"
if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid VERSION file: $VERSION (expected MAJOR.MINOR.PATCH)" >&2
    exit 1
fi

SOURCE_ISO="live-image-amd64.hybrid.iso"
TARGET_ISO="NovalithOS-${VERSION}-amd64.iso"

if [[ ! -s "$SOURCE_ISO" ]]; then
    echo "Expected ISO not found: $SOURCE_ISO" >&2
    ls -lah >&2
    exit 1
fi

mv -f "$SOURCE_ISO" "$TARGET_ISO"
sha256sum "$TARGET_ISO" > "$TARGET_ISO.sha256"

echo "==> ISO build completed:"
ls -lh "$TARGET_ISO" "$TARGET_ISO.sha256"
cat "$TARGET_ISO.sha256"
