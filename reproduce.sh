#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
cp examples.tex "$tmp"
"${PYTHON:-python3}" -B verification/examples.py
cmp examples.tex "$tmp"
