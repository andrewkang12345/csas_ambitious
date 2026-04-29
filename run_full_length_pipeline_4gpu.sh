#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "[1/3] inverse full-length"
"$ROOT/run_inverse_full_length_4gpu.sh"

echo "[2/3] SetTransformer rescoring + reports"
"$ROOT/run_holdouts_full_length_4gpu.sh"

echo "[3/3] GraphTF rescoring + reports"
"$ROOT/run_holdouts_graphtf_full_length_4gpu.sh"
