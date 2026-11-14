# Presentation speaker notes

Arash Foroozanfar

The main talk uses slides 1-14 and has a suggested duration of 13 minutes 35 seconds. Slides 15-18 support questions. Actual delivery time depends on speaking pace.

## 1. Forest-cover classification with Apache Spark

**Course + Project Work**. Suggested duration: 30 seconds.

We compare six Spark classifiers on the same forest-cover dataset. The course study covers logistic regression, a decision tree and Gaussian Naive Bayes. The Project Work adds random forest, a multilayer perceptron and a One-vs-Rest linear SVM. The central question is how these bounded configurations differ in overall performance and recognition of rare cover types. We also examine feature groups and training size.
Source: notebooks/course.ipynb and notebooks/project_work.ipynb.

## 2. Covertype and the prediction task

**Course + Project Work**. Suggested duration: 50 seconds.

Each record describes a 30 metre by 30 metre land cell through cartographic attributes. We predict one of seven cover types. We use tabular measurements and indicators, rather than image pixels as model inputs. There are 581,012 rows and 54 predictors, giving 31,374,648 predictor values. The label is separate. The feature groups are ten numeric variables, four wilderness indicators and forty soil indicators. The associated Blackard and Dean paper provides context, but our split and models differ, so we do not make a direct numerical comparison with its reported results.
Sources: https://archive.ics.uci.edu/dataset/31/covertype and https://doi.org/10.1016/S0168-1699(99)00046-0

## 3. Class imbalance shapes the evaluation

**Course**. Suggested duration: 65 seconds.

Exploration uses only the 406,705 training observations. Spruce/Fir and Lodgepole Pine together account for 85.2% of training rows. Cottonwood/Willow is below half a percent. Accuracy can therefore hide poor minority recognition. Macro-F1 gives each of the seven class F1 scores equal weight. Elevation also differs by class, although class means do not imply separability. The training elevation mean is 2,959.6 metres, with a range from 1,859 to 3,858 metres. Full distributions, correlations and class summaries remain in the course notebook.
Sources: course notebook training EDA, training_class_counts.csv, training_numeric_summary.csv and training_numeric_means_by_class.csv from the reviewed run.

## 4. Distributed Spark on one Mac

**Course + Project Work**. Suggested duration: 55 seconds.

We use Docker on an Apple M1 Mac with 8 GB of physical RAM. A Spark standalone master schedules work across two worker containers. Each worker supplies one core and a 512 MiB executor heap. The notebook hosts a driver with a 768 MiB heap. These are JVM heap allocations, not total container memory. All containers run on the same physical machine and share the project directory. We do not use HDFS or YARN, and this setup does not establish multi-machine speedup. We run the two notebooks sequentially. The saved Project Work run recovered from executor losses during validation. The logs do not establish the cause, and those timings are not clean performance benchmarks.
Sources: compose.yaml, Dockerfile, notebook Spark configuration and saved execution logs.

## 5. Training, selection and reserved testing

**Course + Project Work**. Suggested duration: 65 seconds.

We construct stable content IDs and order observations within each class using a seeded hash. The resulting stratified split is deterministic. Training has 406,705 rows, validation 87,150 and test 87,157. We fit preprocessing on training observations only. We use validation macro-F1 to choose eligible configurations and declare the final choices before test access. Final models use the original training rows, without combining training and validation. The full notebook executions reuse the original frozen test assessment after checking its artifacts. Reconstructing metrics from confusion counts is a consistency check, not a new model fit. Spatial dependence can remain across a random split.
Sources: both notebooks, split checks and frozen assessment definitions.

## 6. Course models and bounded tuning

**Course**. Suggested duration: 60 seconds.

The course study compares three different model assumptions. Multinomial logistic regression uses linear class scores, the decision tree learns axis-aligned thresholds, and Gaussian Naive Bayes assumes conditional independence with Gaussian feature distributions. The logistic-regression grid crosses three L2 settings with unweighted or balanced fitting. The tree grid crosses depths five, ten and fifteen with the same two weighting choices. We evaluate the original 54-feature Gaussian baseline, then examine representation separately. Balanced weights use only training class frequencies. Selection uses validation macro-F1 among eligible candidates. The majority reference is additional to the required algorithms.
Source: course.ipynb, validation study and frozen assessment contract.

## 7. Decision tree leads the course comparison

**Course**. Suggested duration: 55 seconds.

On the reserved test set, the depth-15 decision tree reaches macro-F1 0.7779 and accuracy 84.99%. Logistic regression reaches macro-F1 0.4967 and Gaussian Naive Bayes with ten numeric predictors reaches 0.4505. The training-majority reference already reaches 48.76% accuracy, but only 0.09365 macro-F1. This illustrates why accuracy alone is insufficient. These are descriptive scores for the frozen configurations, not evidence that one model family always dominates.
Source: reported_results/course/test_summary.csv. Values are from the reviewed execution, with full precision in the CSV.

## 8. Gaussian NB depends strongly on representation

**Course**. Suggested duration: 60 seconds.

We hold the Gaussian Naive Bayes probe fixed while varying feature groups. Validation macro-F1 is 0.4458 with ten numeric features, compared with 0.1309 for all 54. The binary indicators are modeled as Gaussian in the original baseline, which is a restrictive distributional assumption. Dependence among features is another limitation. These observations support using numeric-only Gaussian Naive Bayes in the frozen assessment. That adoption occurred before test exposure. The study is conditional on this model and preprocessing, and does not show that soil or wilderness information is generally harmful.
Source: reported_results/course/feature_group_summary.csv. Values are from the reviewed execution, with full precision in the CSV.

## 9. Project Work models and optimization

**Project Work**. Suggested duration: 70 seconds.

The Project Work adds three families. Random forests vary tree count and depth. The neural network compares hidden widths sixteen and thirty-two using L-BFGS. Each has an initial ceiling of eight hundred iterations and a predeclared training-only continuation of up to four hundred more if the initial cap is hit. Width thirty-two remains excluded because its final optimization cap was unresolved, even though it could score well on validation. We do not choose the largest validation score regardless of eligibility. One-vs-Rest linear SVM trains seven binary classifiers sequentially with three regularization values. We freeze one eligible configuration per family. Stopping below a cap does not establish a global optimum.
Source: project_work.ipynb validation design, optimization diagnostics and final contract.

## 10. Random forest leads the Project Work models

**Project Work**. Suggested duration: 55 seconds.

Random forest reaches test macro-F1 0.7105 and accuracy 81.67%. The width-sixteen MLP reaches macro-F1 0.6482, while the One-vs-Rest linear SVM reaches 0.4380. The forest is the strongest Project Work configuration, but the course decision tree has the highest observed macro-F1 overall. This is a bounded experimental comparison. The forest uses feature subsampling and a particular capacity budget, so this result does not contradict an assumption that forests can be strong classifiers under other settings.
Source: reported_results/project_work/test_summary.csv. Values are from the reviewed execution, with full precision in the CSV.

## 11. Aspen remains difficult across models

**Course + Project Work**. Suggested duration: 65 seconds.

This table reports test recall, so each percentage is the fraction of one true class that the model recovers. Aspen is among the hardest classes for these selected models. The decision tree recovers 37.5%, random forest 15.7%, MLP 21.6% and SVM 4.4%. The random forest has strong majority-class performance, but this does not imply uniform recognition. The MLP exceeds the forest on Aspen and Krummholz recall despite a lower aggregate macro-F1. Recall alone omits false positives, so the notebooks also report precision and class F1.
Sources: both test_per_class_metrics.csv files. DT denotes decision tree, RF random forest, PW Project Work.

## 12. Training size affects the fixed probes differently

**Course + Project Work**. Suggested duration: 70 seconds.

We use nested training cohorts of 25%, 50% and 100%, with exactly 101,674, 203,351 and 406,705 rows. Each configuration has three measured fits after warm-up. All probes use 54 predictors. The decision tree improves in validation macro-F1 as its training set grows. The bounded forest probe declines slightly, showing that more rows do not guarantee a better score at fixed settings. Gaussian Naive Bayes remains weak in this 54-feature representation. It differs from the numeric-only final Gaussian model. Similarly, the forest probe has 32 trees and depth 12 rather than the final 64 trees and depth 18. Repeated fits share data and seeds, so their ranges are not confidence intervals.
Sources: both learning_curve_summary.csv files.

## 13. Fit times describe the fixed two-executor setup

**Course + Project Work**. Suggested duration: 50 seconds.

The plotted values are median pipeline fit times for the same learning probes. The forest probe rises from about 17.3 to 38.5 seconds as training size increases from 25% to 100%. The decision tree rises from about 9.3 to 12.0 seconds. Fit time includes preprocessing estimation and classifier training. Warm-up fits are excluded. We keep the executor count fixed, so this is a training-size experiment rather than a parallel speedup experiment. The validation-stage recovery logs are preserved separately, and we do not use that disrupted run as a clean benchmark.
Sources: both learning_curve_summary.csv files and the learning-curve timing definitions in both notebooks.

## 14. Conclusions and limits

**Course + Project Work**. Suggested duration: 65 seconds.

The decision tree has the highest observed test macro-F1 among the six frozen configurations. Random forest leads the Project Work models. Macro-F1 and per-class diagnostics reveal errors that aggregate accuracy hides, especially for Aspen. The feature studies show that representation interacts with model assumptions. Our conclusions are limited to the declared grids and one stratified split. Nearby land cells can be statistically dependent, so this split does not establish transfer to an unseen region. We do not claim statistical significance or multi-host speedup. A future extension could use spatially separated evaluation and a new untouched test set, with expanded optimization budgets. The repository contains two independent executed notebooks, the Docker environment and exact selected result tables.
Sources: both notebooks and reported_results test summaries.

## 15. Forest feature groups are model-dependent

**Appendix: Project Work**

The fixed forest probe uses 32 trees, depth 12 and sqrt feature subsets. Numeric-only and numeric-plus-wilderness representations outperform all 54 predictors under this specific configuration. The number of candidate features per split changes when the total predictor count changes under sqrt selection. Therefore the comparison changes more than information content and cannot establish a causal harmful effect of soil indicators. The frozen final forest still uses 54 predictors, 64 trees and depth 18.
Source: reported_results/project_work/feature_group_summary.csv. Values are from the reviewed execution, with full precision in the CSV.

## 16. Elevation summaries use training observations

**Appendix: Course**

These class means provide an example of the descriptive EDA. The overall training mean elevation is 2,959.6 metres and its standard deviation is 280.0 metres. The table shows class means, not uncertainty intervals or class boundaries. Full distributions and other variables appear in the course notebook.
Sources: training_numeric_summary.csv and training_numeric_means_by_class.csv from the reviewed course run.

## 17. Frozen configurations

**Appendix: Course + Project Work**

All models fit the original training rows. Numeric scaling uses training-only estimates where applicable. Logistic regression and SVM retain their internal standardization. The Gaussian model uses ten scaled numeric features. The MLP continuation rule retains the current weights and preprocessing, and is triggered by training optimization diagnostics. Final unresolved caps block assessment. The table summarizes the settings rather than claiming exhaustive hyperparameter optimization.
Source: frozen assessment contract embedded in both notebooks.

## 18. References and reproducible materials

**Appendix: Course + Project Work**

The UCI page identifies the dataset and its licence. The associated paper provides the original scientific context. Our notebook outputs and exported CSVs are the source for the experimental claims in this presentation. We do not equate our experimental protocol with the one in the paper.
Dataset: https://archive.ics.uci.edu/dataset/31/covertype
Paper: https://doi.org/10.1016/S0168-1699(99)00046-0
Internal evidence: notebooks/course.ipynb, notebooks/project_work.ipynb, reported_results/course and reported_results/project_work.

