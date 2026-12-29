#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -s tb -o "$tmp/core" sim/core.sv aes*.v
vvp "$tmp/core"
sed 's/N=1048576/N=256/' board.v > "$tmp/short.v"
iverilog -g2012 -s tb -o "$tmp/diag" sim/diagnostic.sv "$tmp/short.v" aes*.v
vvp "$tmp/diag"
