#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 <competition_id> <gpu_id>" >&2
  exit 2
fi

ROOT="$(cd "$(dirname "$0")" && pwd)"
export INVERSE_GLOB="${INVERSE_GLOB:-$ROOT/inverse_full_length_current/stones_with_estimates.chunk*.csv}"
export SKIP_TRAIN="${SKIP_TRAIN:-1}"
export LOCAL_NOISE_TEMPLATE="${LOCAL_NOISE_TEMPLATE:-$ROOT/noise_versions/v1_bowling.json}"
export REPORT_VARIANT="${REPORT_VARIANT:-v1bowlingBestFullLength}"
export GRAPHTF_EDGE_MODE="${GRAPHTF_EDGE_MODE:-button_visible_plus_release_reach_with_product}"
export GRAPHTF_NODE_MODE="${GRAPHTF_NODE_MODE:-none}"
export GRAPHTF_EDGE_PRUNE_MODE="${GRAPHTF_EDGE_PRUNE_MODE:-none}"

exec bash "$ROOT/run_holdout_comp_graphtf.sh" "$1" "$2"
