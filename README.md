# Forest-cover classification with Apache Spark

**Arash Foroozanfar | Big Data Analytics and Text Mining, Module 2**

This project compares six classifiers on UCI Covertype using a Spark standalone
cluster in Docker. The course and Project Work have two independent notebooks.
Each contains its own data loading, preprocessing, experiments, results and
interpretation, with executed outputs included.

| Component | Notebook | Classifiers |
|---|---|---|
| Course | [course.ipynb](notebooks/course.ipynb) | Multinomial logistic regression, decision tree, Gaussian Naive Bayes |
| Project Work (3 CFU) | [project_work.ipynb](notebooks/project_work.ipynb) | Random forest, multilayer perceptron, One-vs-Rest linear SVM |

## Presentation

The [presentation](presentation/covertype-presentation.pptx) contains a 14-slide
main talk and four appendix slides, with Course and Project Work sections clearly
labelled. A [PDF copy](presentation/covertype-presentation.pdf) is also available.
The [speaker notes](presentation/speaker-notes.md) provide a suggested
13-minute 35-second delivery and supporting sources. The editable charts use the
reviewed result CSVs. No model was rerun to prepare the presentation.

## Main test results

| Component | Classifier | Macro-F1 | Accuracy |
|---|---|---:|---:|
| Course | Logistic regression | 0.4967 | 72.02% |
| Course | Decision tree | 0.7779 | 84.99% |
| Course | Gaussian Naive Bayes (10 numeric predictors) | 0.4505 | 63.05% |
| Project Work | Random forest | 0.7105 | 81.67% |
| Project Work | Multilayer perceptron | 0.6482 | 79.15% |
| Project Work | One-vs-Rest linear SVM | 0.4380 | 71.16% |
| Shared reference | Training-majority class | 0.0936 | 48.76% |

All rows use the same 87,157 reserved test observations. Full-precision values
are available in the result CSVs.

## Dataset

**The dataset is downloaded by either notebook on its first execution.** It is
not bundled in this repository. The initial `data/` folder contains instructions;
running the data-loading section creates `data/raw/covtype.data.gz` and
`data/raw/covtype.data`. No manual preprocessing or separate download script is
required. The uncompressed file's SHA-256 is verified before use.

Covertype contains 581,012 observations and 54 predictors, giving 31,374,648
predictor values. Each observation describes a 30 m by 30 m land cell using
cartographic measurements and indicators. There are seven forest-cover classes.
The original target column is not one of the predictors.

Source: [UCI Covertype, Blackard (1998), CC BY 4.0](https://archive.ics.uci.edu/dataset/31/covertype).
See [data instructions](data/README.md) for the exact download URL, checksum and
how to use an existing local dataset without downloading it again.

## Run with Docker

The supplied configuration targets Apple Silicon (`linux/arm64`), matching the
original M1 Mac with 8 GB RAM. The Dockerfile pins the Spark base image by digest.
The Python package versions are in `requirements.txt`; both notebooks list the
software versions in their first Markdown cell. IPython 8.39.0 was captured from
the original notebook container; it is a transitive dependency
and is not separately pinned in the supplied requirements file.

Start Docker Desktop. From the directory containing `compose.yaml`, run:

```bash
docker compose up --build -d
docker compose ps
docker compose logs --tail=80 notebook
```

Open the localhost Jupyter URL printed in the logs, including its token.
Spark's master UI is at <http://localhost:8080>. Internet access is required for
the initial image/package installation and dataset download.

Open either notebook and run all cells in a fresh kernel. The first code cell
explicitly selects `full` mode. Run the notebooks sequentially and shut down the
first kernel before starting the other. Neither notebook requires the other
notebook or any files in `reported_results/`.

The cluster uses two worker containers, each providing one core and a 512-MiB
executor heap, with a 768-MiB driver heap. All containers share this directory at
`/workspace`. This is distributed Spark execution on one physical computer;
HDFS is not used and no multi-host speedup is claimed. Full runs can take hours.
The saved Project Work execution recovered from executor losses during validation;
its logs and discussion are preserved in the notebook.

If an earlier copy of this project is running, stop its services from that copy's
directory with `docker compose stop` before starting this one. The supplied
configuration uses the same Compose project name and host ports. Stop services
when finished with `docker compose stop`.

## Results and reproducibility

The deterministic stratified split contains 406,705 training, 87,150 validation
and 87,157 test observations. Preprocessing is fitted on training data.
Macro-F1 averages the seven class F1 values equally; accuracy and per-class
metrics complement it. The training-majority reference is an additional baseline.

The saved full-mode executions are course run `20261101T101438258826Z` and
Project Work run `20261102T145840848691Z`. They reused the frozen test assessment
completed before those full-mode executions. The final Gaussian Naive Bayes model uses ten numeric
predictors, as declared before test scoring. Model selection, optimization
eligibility and class-specific limitations are discussed in the notebooks.

The [selected result CSVs](reported_results/README.md) provide exact values for
convenient inspection. Figures and the complete narrative remain in the notebooks.
The decision tree has the highest observed test macro-F1 among the six fixed
configurations. This comparison is descriptive; spatial dependence may remain
between land cells after the random split, so unseen-region generalization is
not established.

A fresh execution creates `results/`, `assessment_protocol/` and
`final_assessment/`, in addition to the raw-data directory. These generated paths
are excluded from Git. The notebooks contain the definitions needed to create
them; historical fitted models are not required for a fresh execution. Keep
completed assessment directories intact if resuming an existing run. Do not
transfer partial assessment state from an old working directory into this copy.

The submission notebooks and selected CSVs preserve the reviewed execution.
Editorial changes affect narrative prose and console wording only. Model
definitions, computation, numerical outputs and CSV values remain unchanged;
no new Docker run was performed for the edits. A fresh reproduction retains the fixed protocol;
the already observed test set must not be used to guide further tuning.

## Reference

Blackard, J. A., and Dean, D. J. (1999). [Comparative accuracies of artificial
neural networks and discriminant analysis in predicting forest cover types from
cartographic variables](https://doi.org/10.1016/S0168-1699(99)00046-0).
Computers and Electronics in Agriculture, 24(3), 131-151.
