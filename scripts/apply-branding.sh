#!/usr/bin/env bash
# Put the Axion launcher names and icon over the upstream checkout's packaging
# files, so every package built from upstream/ afterwards carries them. The
# file names stay the same as upstream's: the programs look for that icon name
# and the two builds install the same files.
#
# Usage: scripts/apply-branding.sh   (from anywhere; run before packaging)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
packaging="$root/upstream/packaging"

test -f "$packaging/io.narl.proton-drive-linux.desktop" || {
  echo "upstream/ is not checked out; run: git submodule update --init" >&2
  exit 1
}

install -m644 "$root/branding/io.narl.proton-drive-linux.desktop" \
  "$root/branding/io.narl.proton-drive-linux-tray.desktop" \
  "$root/branding/io.narl.proton-drive-linux.svg" \
  "$packaging/"
echo "branding applied to upstream/packaging"
