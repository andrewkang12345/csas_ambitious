# CSAS Ambitious

Research code, data-loading utilities, scoring/report scripts, and a mobile-friendly mixed-doubles curling demo app.

## Paths

Scripts default to paths relative to this repository. Override them with environment variables when data or artifacts live elsewhere:

```bash
export CSAS_ROOT=/path/to/csas_ambitious
export CSAS_DATA_DIR=/path/to/2026
export CSAS_HOLDOUTS_DIR=/path/to/holdouts
export CSAS_ARTIFACT_DIR=/path/to/artifacts
```

GPU/JAX shell scripts also accept:

```bash
export CSAS_ENV_PY=/path/to/python
export CSAS_SCORE_PYTHON=/path/to/python
export CSAS_EXTRA_PYTHONPATH=/path/to/site-packages
export CSAS_NVIDIA_LIB=/path/to/site-packages/nvidia
```

## Checkpoints

Model checkpoints are intentionally excluded from GitHub. Public links and hashes are in [CHECKPOINTS_HF.md](CHECKPOINTS_HF.md).

## Web App

Run locally:

```bash
uvicorn mixed_doubles_game.app:app --host 0.0.0.0 --port 8000
```

For EC2/nginx deployment notes, see [mixed_doubles_game/README.md](mixed_doubles_game/README.md).
