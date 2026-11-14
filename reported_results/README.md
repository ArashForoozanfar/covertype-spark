# Selected results

These CSVs are optional reporting copies for convenient inspection. Neither
notebook reads them. The notebooks contain the figures, discussion and code to
reproduce the studies independently. All CSV values are preserved unchanged from
the reviewed original exports; the selection reduces duplication in the public
submission.

Each component has six files:

| Filename | Contents |
|---|---|
| `test_summary.csv` | Aggregate test metrics for three classifiers and the majority reference |
| `test_per_class_metrics.csv` | Test support, predicted count, precision, recall and F1 for all seven classes |
| `test_confusion_counts.csv` | All test confusion counts and within-class fractions |
| `feature_group_summary.csv` | Validation metrics for the fixed feature-group comparisons |
| `learning_curve_runs.csv` | Individual measured repetitions for each training size |
| `learning_curve_summary.csv` | Median, minimum and maximum measurements across repetitions |

## Source executions

| Component | Full-mode study run | Original frozen test assessment run |
|---|---|---|
| Course | `20261101T101438258826Z` | `20261030T194055339735Z` |
| Project Work | `20261102T145840848691Z` | `20261030T194407572550Z` |

The test files come from the original assessment directories. The feature and
learning files come from the full-mode study runs. `feature_group_summary.csv`
is a byte-identical copy of the original `feature_analysis/model_summary.csv`;
only its reporting filename is simplified. The learning CSVs retain their
original filenames. The later full-mode executions reused the frozen assessment.

Protocol SHA-256:

```text
cbd95c63d638d02d20e37835c904c43dab6fd72cbd3bf56348e9806fb3774067
```

All test models use the same 87,157 reserved observations. Macro-F1 is the
unweighted mean of the seven class F1 scores. A majority-reference row occurs in
each component because the two notebooks assess it independently; it does not
count as an additional learned algorithm.

Feature-group and learning experiments use validation data and their own fixed
study configurations. Their scores must not be substituted for final test scores.
Learning-study ranges summarize three repetitions, not confidence intervals.
The Gaussian Naive Bayes learning probe uses 54 predictors, whereas the frozen
final model uses ten numeric predictors; the notebooks explain this distinction.

## Training summaries used in the presentation

The course folder also includes `training_class_counts.csv`,
`training_numeric_summary.csv` and `training_numeric_means_by_class.csv`.
These are unchanged exports from the reviewed course execution and provide
training-only descriptive statistics for the presentation. They are supporting
evidence and are not runtime inputs to either notebook.
