# CSAS Ambitious

CSAS Ambitious is a curling analysis codebase. It combines real shot data, inverse physics, value models, Monte Carlo scoring, player-ranking reports, and a small mobile-friendly curling game.

The short version:

- The `2026/` folder contains the small CSV tables used by the scripts.
- The `inverse/` code estimates what throw parameters likely produced an observed shot.
- The `valueModel/` code trains neural value models that estimate how good a board state is.
- The `score_shots_mc_seq.py` script evaluates a shot by simulating noisy local/global alternatives and comparing their values.
- The `make_coach_report*.py` scripts turn scored shots into player/team report figures.
- The `mixed_doubles_game/` app lets a user adjust an intended throw, simulates one noisy execution, and compares the result to the observed athlete shot.

## What Is Included

This GitHub repo is meant to be pushable and cloneable. It includes source code, CSV metadata, plotting examples, noise configs, poster source, and the web app.

It intentionally does not include large generated artifacts:

- Trained model checkpoints
- Holdout scoring folders
- Full report output folders
- Logs, caches, and temporary inverse-physics chunks
- Old experiments and backup folders

Those files are reproducible or stored externally. The final checkpoints are linked in [CHECKPOINTS_HF.md](CHECKPOINTS_HF.md).

## Repository Layout

```text
2026/                         Real competition/team/stone CSVs
inverse/                      JAX curling simulator and inverse-physics solver
valueModel/                   Value model training code
valueModel/ablation/          Architecture/feature ablation scripts
mixed_doubles_game/           FastAPI + browser app
noise_versions/               Local/global throw-noise configs and visualizations
poster/submission/            Poster source and rendered PDF
xscore_examples/              Example shot visualizations
project_paths.py              Shared repository-relative path defaults
CHECKPOINTS_HF.md             Hugging Face checkpoint links
```

## Beginner Setup

Clone the repo:

```bash
git clone https://github.com/andrewkang12345/csas_ambitious.git
cd csas_ambitious
```

Create an environment with the packages you need. The exact environment depends on whether you only want plotting/web serving or full GPU/JAX scoring. A practical starting point is:

```bash
python -m venv .venv
source .venv/bin/activate
pip install numpy pandas matplotlib seaborn fastapi uvicorn pydantic torch tqdm
```

For full inverse-physics and GPU scoring you also need compatible `jax`, CUDA libraries, and the PyTorch/JAX stack used by your machine. On the original EC2 setup, those paths were provided through environment variables instead of hardcoded into the repo.

## Path Configuration

Most scripts now default to paths relative to this checkout. That means a normal clone works without editing `/mnt/data/...` paths.

If your data or artifacts live elsewhere, override paths with environment variables:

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

If you are unsure, start with the defaults. Only set these variables when a script says it cannot find data, checkpoints, or CUDA libraries.

## Checkpoints

Model checkpoints are excluded from GitHub and linked from Hugging Face in [CHECKPOINTS_HF.md](CHECKPOINTS_HF.md).

The final documented model family is the Graph Transformer holdout model. It uses one checkpoint per held-out competition:

```text
holdouts/0/model_graphtf/model.pt
holdouts/22230015/model_graphtf/model.pt
holdouts/23240026/model_graphtf/model.pt
holdouts/24250026/model_graphtf/model.pt
```

The reason there are four checkpoints is leakage control. Each model is trained without one held-out competition, then evaluated on that competition. When the app or scorer sees a shot from competition `24250026`, it should use the model trained with `24250026` held out.

## Running The Web App

The app is in `mixed_doubles_game/`. It serves a browser UI and an API from FastAPI.

```bash
uvicorn mixed_doubles_game.app:app --host 0.0.0.0 --port 8000
```

Then open:

```text
http://localhost:8000
```

On a server, replace `localhost` with the server IP or domain.

Important: the final app expects the generated holdout artifacts that were intentionally not committed, including GraphTF checkpoints and scored-shot CSVs under `holdouts/`. If those folders are missing, use the training/scoring scripts to regenerate them or restore them from your artifact storage.

More deployment notes are in [mixed_doubles_game/README.md](mixed_doubles_game/README.md).

## Common Workflows

Train the regular SetTransformer holdout models:

```bash
./run_holdouts_4gpu.sh
```

Train the Graph Transformer holdout models:

```bash
./run_holdouts_graphtf_4gpu.sh
```

Run the full GraphTF pipeline for one competition:

```bash
./run_holdout_comp_graphtf.sh 24250026 0
```

Regenerate fixed-split holdout reports:

```bash
./regenerate_holdouts_fixed_splits.sh
```

These scripts write outputs under `holdouts/`, `logs/`, and related artifact folders. Those outputs are ignored by Git because they can become large quickly.

## How The Analysis Works

At a high level, each shot is evaluated in three steps.

First, inverse physics estimates the intended throw parameters from the observed before/after stone positions. This produces throw parameters such as speed, angle, spin, and lateral release offset.

Second, the simulator samples plausible noisy versions of a throw. Local samples ask: "what tends to happen if this player tries roughly this shot?" Global samples ask: "what other decisions were available from this board?"

Third, a value model scores the resulting board states. The difference between the observed shot value and nearby/noisy alternatives becomes the basis for execution, decision, and ranking metrics.

## Git Hygiene

The repo ignores generated artifacts by default. Keep source code, small configs, and reproducible examples in Git. Keep checkpoints and large report/scoring outputs outside Git, with links or regeneration instructions in the README.
