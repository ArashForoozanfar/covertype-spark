# Dataset loading

This directory initially contains only this README. **Both notebooks download
the dataset automatically when it is absent.** They create `data/raw/`, download
the compressed source, decompress it and verify the uncompressed SHA-256 before
loading it with Spark. The course instructions permit a notebook to download
its dataset, so bundling the raw data is not required.

| File created during loading | Purpose |
|---|---|
| `data/raw/covtype.data.gz` | Compressed UCI source, approximately 11.2 MB |
| `data/raw/covtype.data` | Uncompressed data, 75,169,317 bytes |

Source: [UCI Covertype](https://archive.ics.uci.edu/dataset/31/covertype),
Jock A. Blackard (1998), distributed under CC BY 4.0.

Exact download URL used by the notebooks:
<https://archive.ics.uci.edu/ml/machine-learning-databases/covtype/covtype.data.gz>

Expected SHA-256 of `covtype.data`:

```text
0a9371cef7c964b5475d6053cc3e0894a5aa6f65ad1ed3ecb01c45aa96217945
```

The source is a headerless CSV with 581,012 rows, 54 predictor columns and one
target column. Column names and label mapping are defined in each notebook.

## Use an existing dataset

To avoid another download, create `data/raw/` in this submission directory and
copy either of these files from the original working directory:

- `covertype-spark/data/raw/covtype.data`: the notebook reads and checks it directly.
- `covertype-spark/data/raw/covtype.data.gz`: the notebook decompresses and checks it.

Only one is needed initially. Copy the file, keeping the original archive intact.
No notebook code change is needed. The Docker image and Python dependencies must
also be installed in advance for a fully offline run.

Raw files created or copied here are excluded from Git by `.gitignore`. The
public repository uses the automatic-download route. A hash mismatch must be
investigated rather than bypassed by changing the expected checksum.
