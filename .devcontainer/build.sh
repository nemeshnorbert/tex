#!/usr/bin/env bash
set -eu
shared="$(cd "$(dirname "$0")/.." && pwd)/.latexmkrc"
cd "$(dirname "$1")"
options=()
if [[ ! -f .latexmkrc && ! -f latexmkrc ]]; then
    options=(-r "$shared")
fi
exec latexmk "${options[@]}" -outdir=out -interaction=nonstopmode \
    -file-line-error -synctex=1 -pdf "./$(basename "$1")"
