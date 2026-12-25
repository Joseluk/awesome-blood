#!/bin/bash
# Prints the Blood version that this list uses: the `toolchain` of package.blood.
set -euo pipefail

version=$(sed -nE 's/^ *toolchain: "([0-9]+\.[0-9]+\.[0-9]+)".*$/\1/p' package.blood)
[ -n "$version" ] || { echo "error: no toolchain in package.blood" >&2; exit 1; }
echo "$version"
