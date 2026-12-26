#!/usr/bin/env bash
set -euo pipefail

version="$(<.glint-version)"
[[ "$version" =~ ^v[0-9]+[.][0-9]+[.][0-9]+$ ]]
releases="https://github.com/artsbymat/glint/releases"
archive="glint-${version}-x86_64-unknown-linux-musl.tar.gz"
release="$releases/download/$version"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

(
  cd "$work"
  curl -fsSLO "$release/$archive"
  curl -fsSLO "$release/SHA256SUMS"
  sha256sum --check --ignore-missing SHA256SUMS
  tar -xzf "$archive" glint
)

"$work/glint" build "$@"
