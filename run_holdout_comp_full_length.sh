#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 <competition_id> <gpu_id>" >&2
  exit 2
fi

ROOT="$(cd "$(dirname "$0")" && pwd)"
export INVERSE_GLOB="${INVERSE_GLOB:-$ROOT/inverse_full_length_current/stones_with_estimates.chunk*.csv}"
export SKIP_TRAIN="${SKIP_TRAIN:-1}"

exec bash "$ROOT/run_holdout_comp.sh" "$1" "$2"
