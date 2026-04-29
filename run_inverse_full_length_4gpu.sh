#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
ENV_PY="${CSAS_ENV_PY:-/opt/pytorch/bin/python}"
LIB="${CSAS_NVIDIA_LIB:-/opt/pytorch/lib/python3.12/site-packages/nvidia}"

export JAX_WHEEL_CUDNN_DIR="$LIB/cudnn/lib"
export LD_LIBRARY_PATH="$LIB/nvjitlink/lib:$LIB/cuda_runtime/lib:$LIB/cuda_nvrtc/lib:$LIB/cublas/lib:$LIB/cusparse/lib:$LIB/cusolver/lib:$LIB/cufft/lib:$LIB/cudnn/lib:${LD_LIBRARY_PATH:-}"
export CSAS_PRELOAD_NVIDIA_LIBS=1

FAST_DIR="${FAST_DIR:-$ROOT/rescue/full_length_fast}"
FAST_PREFIX="${FAST_PREFIX:-$FAST_DIR/stones_with_estimates}"
FAST_CSV="${FAST_CSV:-$FAST_DIR/stones_with_estimates.chunk0000.csv}"
OUT_DIR="${OUT_DIR:-$ROOT/inverse_full_length_current}"
FINAL_CSV="${FINAL_CSV:-$OUT_DIR/stones_with_estimates.chunk0000.csv}"
WARM_GLOB="${WARM_GLOB:-$ROOT/inverse_current/stones_with_estimates.chunk*.csv}"
LIMIT_ARGS=()
if [[ -n "${LIMIT:-}" ]]; then
  LIMIT_ARGS+=(--limit "$LIMIT")
fi
KEYS_ARGS=()
if [[ -n "${KEYS_CSV:-}" && -f "${KEYS_CSV}" ]]; then
  KEYS_ARGS+=(--keys-csv "$KEYS_CSV")
fi

mkdir -p "$FAST_DIR" "$OUT_DIR"
rm -rf "$FAST_DIR/stones_with_estimates.parts" "$OUT_DIR/stones_with_estimates.parts"
rm -f "$FAST_DIR"/stones_with_estimates.chunk*.csv "$FINAL_CSV"

CUDA_VISIBLE_DEVICES=0,1,2,3 "$ENV_PY" "$ROOT/inverse/make_BC_data.py" \
  --csv "$ROOT/2026/Stones.csv" \
  --out-prefix "$FAST_PREFIX" \
  --chunk-size "${CHUNK_SIZE:-25000}" \
  --flush-every "${FLUSH_EVERY:-500}" \
  --solver-method "${SOLVER_METHOD:-portfolio}" \
  --warm-start-glob "$WARM_GLOB" \
  --loss-variant "${LOSS_VARIANT:-slot_identity}" \
  --sim-c-damp "${SIM_C_DAMP:-165}" \
  --sim-c-damp-sep-frac "${SIM_C_DAMP_SEP_FRAC:-1.0}" \
  --sim-c-tangent "${SIM_C_TANGENT:-20}" \
  --sim-mu-tangent "${SIM_MU_TANGENT:-0.05}" \
  --sim-spin-contact "${SIM_SPIN_CONTACT:-0.08}" \
  --sim-k-curl "${SIM_K_CURL:-0.12}" \
  --sim-a-linear "${SIM_A_LINEAR:-0.10}" \
  --sim-gamma-spin "${SIM_GAMMA_SPIN:-0.12}" \
  "${LIMIT_ARGS[@]}" \
  "${KEYS_ARGS[@]}"

CUDA_VISIBLE_DEVICES=0,1,2,3 "$ENV_PY" "$ROOT/rescue/grid_rescue.py" \
  --input-csv "$FAST_CSV" \
  --out-csv "$FINAL_CSV" \
  --threshold "${RESCUE_THRESHOLD:-0.1}" \
  --loss-variant "${LOSS_VARIANT:-slot_identity}"
