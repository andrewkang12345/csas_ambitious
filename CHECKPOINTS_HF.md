# Final Checkpoints

The GitHub repository stores source code and small data/config files. The final value-model checkpoints are stored on Hugging Face so GitHub stays lightweight.

Only the final Graph Transformer holdout checkpoints are listed here. Older SetTransformer/submission checkpoints were uploaded during cleanup but are not part of the final workflow documented in this repository.

## Download Targets

Place each file at the path shown on the left if you want to run the final GraphTF scoring/app workflow locally.

- `holdouts/0/model_graphtf/model.pt` -> [`holdouts__0__model_graphtf__model.pt`](https://huggingface.co/andrewkang12345/csas-ambitious-checkpoints/resolve/main/holdouts__0__model_graphtf__model.pt) (13,108,240 bytes, sha256 `59fa56f835c61b8b04b45d996871b3cb5bba8505fb886be72480ded8d24dca74`)
- `holdouts/22230015/model_graphtf/model.pt` -> [`holdouts__22230015__model_graphtf__model.pt`](https://huggingface.co/andrewkang12345/csas-ambitious-checkpoints/resolve/main/holdouts__22230015__model_graphtf__model.pt) (13,108,240 bytes, sha256 `a98a7f1a16bc7058ddc8a0ae1feba92e5fbc73bc1073020db35383d975ff5691`)
- `holdouts/23240026/model_graphtf/model.pt` -> [`holdouts__23240026__model_graphtf__model.pt`](https://huggingface.co/andrewkang12345/csas-ambitious-checkpoints/resolve/main/holdouts__23240026__model_graphtf__model.pt) (13,108,240 bytes, sha256 `6c345aa112ad382d446b437de4317e7272c73a00ea2891bf2d24644e8ef8506a`)
- `holdouts/24250026/model_graphtf/model.pt` -> [`holdouts__24250026__model_graphtf__model.pt`](https://huggingface.co/andrewkang12345/csas-ambitious-checkpoints/resolve/main/holdouts__24250026__model_graphtf__model.pt) (13,108,240 bytes, sha256 `48526a23aef4f20b4a4ec3cbba69008b4b03e37ea6220afe3383ea420df99437`)

## Example Download

```bash
mkdir -p holdouts/0/model_graphtf
curl -L \
  https://huggingface.co/andrewkang12345/csas-ambitious-checkpoints/resolve/main/holdouts__0__model_graphtf__model.pt \
  -o holdouts/0/model_graphtf/model.pt
```
