#!/bin/sh
# Builds the Glove80 firmware (both halves) into build/glove80.uf2 using Nix inside Docker,
# so Nix does not need to be installed locally. See README-NIX.md for the plain Nix command.
# The glove80-nix-store Docker volume caches the toolchain between builds.
set -eu
cd "$(dirname "$0")"
mkdir -p build
docker run --rm \
  -v "$PWD:/src:ro" \
  -v "$PWD/build:/out" \
  -v glove80-nix-store:/nix \
  -w /src nixos/nix:2.24.9 \
  sh -c 'nix-build -A glove80_combined -o /tmp/result && cp /tmp/result/glove80.uf2 /out/'
echo "Firmware: $PWD/build/glove80.uf2"
