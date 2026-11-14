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
