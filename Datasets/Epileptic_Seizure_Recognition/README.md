# Epileptic Seizure Recognition — EEG Entropy Analysis

## 1. Overview

This directory contains the MATLAB implementation and experimental analysis of the Epileptic Seizure Recognition dataset using two entropy-based feature extraction techniques:

- Sample Entropy (SampEn)
- Fuzzy Entropy (FuzzyEn)

The analysis investigates EEG signal complexity across five different classes using the same entropy extraction framework.

Each EEG segment is processed independently to calculate its corresponding Sample Entropy and Fuzzy Entropy values. The resulting features are examined through comparative visualizations, statistical summaries, and distribution analysis.

This dataset represents the second independent dataset investigation within a broader research project applying entropy-based analysis to four different EEG datasets.

## 2. Dataset Information

| Attribute | Details |
|---|---|
| Dataset Name | Epileptic Seizure Recognition |
| Original Source | Bonn EEG Dataset |
| Restructured Dataset | Kaggle / UCI Machine Learning Repository |
| Original CSV | Epileptic Seizure Recognition.csv |
| Total EEG Segments | 11,500 |
| EEG Samples per Segment | 178 |
| Number of Classes | 5 |
| Segments per Class | 2,300 |
| Documented Target Variable | y |
| Signal Feature Variables | X1–X178 |

**Dataset Reference:**

[UCI Machine Learning Repository — Epileptic Seizure Recognition](https://www.kaggle.com/datasets/harunshimanto/epileptic-seizure-recognition)

## 3. Dataset Structure

The dataset is a restructured version of EEG recordings derived from the original Bonn EEG dataset.

According to the restructured dataset description, the original recordings were divided into shorter segments containing 178 EEG samples each. The segments were subsequently shuffled and organized into a CSV file.

The resulting dataset contains:

- 11,500 EEG segments.
- 178 signal samples per segment.
- One target class label per segment.
- Five distinct class labels (1–5).

The expected data structure is:

| Component | Description |
|---|---|
| X1–X178 | Consecutive EEG signal samples |
| y | Target class label |
| Total instances | 11,500 |

The CSV file used in this implementation contains an additional unnamed/index column. Accordingly, the MATLAB preprocessing script selects columns 2–179 as the 178 EEG signal samples and column 180 as the target label.

## 4. EEG Class Information

The restructured dataset description defines five EEG categories.

| Label | Class Name | Description |
|---:|---|---|
| 1 | Seizure Activity | Recording of epileptic seizure activity |
| 2 | Tumor-Affected Region | EEG recording from the brain region where the tumor was located, according to the restructured dataset description |
| 3 | Tumor Patient — Healthy Brain Region | EEG recording from a non-tumor brain region of a tumor patient, according to the restructured dataset description |
| 4 | Healthy Volunteers — Eyes Closed | EEG recordings from healthy volunteers with their eyes closed |
| 5 | Healthy Volunteers — Eyes Open | EEG recordings from healthy volunteers with their eyes open |

### Class Distribution

| Class | Number of Segments |
|---|---:|
| Seizure Activity | 2,300 |
| Tumor-Affected Region | 2,300 |
| Tumor Patient — Healthy Brain Region | 2,300 |
| Healthy Volunteers — Eyes Closed | 2,300 |
| Healthy Volunteers — Eyes Open | 2,300 |
| **Total** | **11,500** |

All five classes are maintained separately throughout the entropy feature extraction and results analysis.

**Dataset provenance note:** Classes 2 and 3 are described here according to the published metadata of the restructured dataset. The original Bonn dataset documentation uses different recording-context descriptions for its corresponding subsets. Since the restructured CSV does not provide individual subject identifiers or independently verifiable patient-level provenance, the class descriptions should not be interpreted as independently verified patient histories.

## 5. Signal Representation and Processing

Each row represents an EEG signal segment consisting of 178 consecutive signal samples.

Unlike the BEED dataset, where the implementation uses 16 separate EEG feature columns, this dataset contains 178 temporal samples representing one signal segment.

Therefore, each row is treated as an individual EEG signal for entropy extraction.

### Processing Configuration

| Parameter | Configuration |
|---|---|
| EEG Segments per Class | 2,300 |
| Signal Samples per Segment | 178 |
| Number of Classes | 5 |
| Target Labels | 1, 2, 3, 4, 5 |
| Signal Segmentation | Already provided in the restructured dataset |
| Entropy Methods | Sample Entropy and Fuzzy Entropy |

The original dataset description reports approximately one-second segments. Because the segments are shuffled, the row index is not treated as chronological recording time.

## 6. Entropy Feature Extraction

Two entropy-based methods are independently applied to every EEG segment.

### 6.1 Sample Entropy

Sample Entropy evaluates the regularity of a time series by measuring how frequently similar patterns remain similar when their dimensions are extended.

Its general expression is:

\[
SampEn(m,r)=-\ln\left(\frac{A}{B}\right)
\]

Where:

- \(m\) represents the embedding dimension.
- \(r\) represents the similarity tolerance.
- \(B\) represents matching patterns of length \(m\).
- \(A\) represents matching patterns of length \(m+1\).

The MATLAB implementation uses an embedding dimension of \(m=2\).

### 6.2 Fuzzy Entropy

Fuzzy Entropy evaluates signal complexity using continuous fuzzy similarity values rather than exclusively binary similarity decisions.

The implementation uses an exponential fuzzy membership function:

\[
D=\exp\left(-\frac{d^n}{r}\right)
\]

Where:

- \(d\) represents the distance between signal templates.
- \(r\) represents the tolerance parameter.
- \(n\) controls the fuzzy membership function.

The entropy is calculated using the ratio of aggregate fuzzy similarities:

\[
FuzzyEn=\ln\left(\frac{\phi_m}{\phi_{m+1}}\right)
\]

The MATLAB implementation uses:

\[
m=2,\qquad n=2
\]

### 6.3 Tolerance Configuration

The current feature extraction implementation calculates:

\[
r=0.2\times std(signal)
\]

The Sample Entropy function receives this tolerance directly.

The Fuzzy Entropy function internally multiplies the supplied tolerance by the signal standard deviation again. Consequently, its effective tolerance is:

\[
r_{\text{effective}}=0.2\times std(signal)^2
\]

This parameter convention is preserved in the current implementation and must be considered when interpreting the extracted Fuzzy Entropy values.

## 7. Feature Extraction Workflow

The MATLAB implementation performs the following operations:

1. Load the original CSV dataset.
2. Extract the 178 EEG signal samples and target labels.
3. Separate the recordings according to their five class labels.
4. Process every EEG segment independently.
5. Calculate Sample Entropy using the existing MATLAB function.
6. Calculate Fuzzy Entropy using the existing MATLAB function.
7. Store the extracted features separately for each class.

For each class, 2,300 Sample Entropy observations and 2,300 Fuzzy Entropy observations are generated.

### Expected Feature Organization

| Class | Sample Entropy | Fuzzy Entropy |
|---|---:|---:|
| Seizure Activity | 2,300 | 2,300 |
| Tumor-Affected Region | 2,300 | 2,300 |
| Tumor Patient — Healthy Brain Region | 2,300 | 2,300 |
| Healthy Volunteers — Eyes Closed | 2,300 | 2,300 |
| Healthy Volunteers — Eyes Open | 2,300 | 2,300 |
| **Total per method** | **11,500** | **11,500** |

## 8. Experimental Results and Visualization

The extracted entropy features are analyzed using a separate MATLAB results analysis script.

The planned visualizations include:

### Sample Entropy

1. Sample Entropy Boxplot — distribution across five EEG classes.
2. Sample Entropy Distribution — probability distribution of entropy values.
3. Sample Entropy Mean Comparison — class-wise mean values with standard deviation.
4. Sample Entropy All Classes — scatter visualization of all extracted observations.

### Fuzzy Entropy

1. Fuzzy Entropy Boxplot — distribution across five EEG classes.
2. Fuzzy Entropy Distribution — probability distribution of entropy values.
3. Fuzzy Entropy Mean Comparison — class-wise mean values with standard deviation.
4. Fuzzy Entropy All Classes — scatter visualization of all extracted observations.

### Descriptive Statistical Analysis

The numerical analysis includes:

- Valid observation count
- Mean
- Standard deviation
- Median
- First quartile (Q1)
- Third quartile (Q3)
- Minimum
- Maximum

The results are summarized independently for all five EEG classes and both entropy methods.

Detailed figures and numerical findings are documented in the Results directory.

## 9. Repository Organization

```text
Epileptic_Seizure_Recognition/
│
├── README.md
│
├── Code/
│   ├── README.md
│   ├── Epileptic_Seizure_Recognition_Entropy_Extraction.m
│   └── Epileptic_Seizure_Recognition_Results_Analysis.m
│
└── Results/
    ├── README.md
    ├── Sample_Entropy_Boxplot.png
    ├── Sample_Entropy_Distribution.png
    ├── Sample_Entropy_Mean_Comparison.png
    ├── Sample_Entropy_All_Classes.png
    ├── Fuzzy_Entropy_Boxplot.png
    ├── Fuzzy_Entropy_Distribution.png
    ├── Fuzzy_Entropy_Mean_Comparison.png
    ├── Fuzzy_Entropy_All_Classes.png
    └── Epileptic_Seizure_Recognition_Statistics.xlsx
```

The common Sample Entropy and Fuzzy Entropy functions are maintained separately in the repository's `Common_Code` directory.

## 10. MATLAB Requirements

The implementation uses MATLAB for feature extraction, statistical calculations, and graphical visualization.

The MATLAB scripts use functions including:

- `readmatrix`
- `readtable`
- `writetable`
- `histogram`
- `boxplot`
- `scatter`
- `bar`
- `errorbar`
- `exportgraphics`

The Statistics and Machine Learning Toolbox is required for `boxplot`.

### Running the Feature Extraction

1. Place `Epileptic Seizure Recognition.csv` in the MATLAB Current Folder.
2. Make sure `SampleEntropy.m` and `fuzzyEntropy.m` are available in the MATLAB path.
3. Run `Epileptic_Seizure_Recognition_Entropy_Extraction.m`.
4. The script processes all five classes and generates two Excel workbooks.

### Running the Results Analysis

1. Place the two generated Excel workbooks in the MATLAB Current Folder.
2. Run `Epileptic_Seizure_Recognition_Results_Analysis.m`.
3. The script generates class-wise visualizations and numerical summaries.

## 11. Research Considerations and Limitations

1. The 2,300 observations per class represent EEG segments, not necessarily 2,300 independent subjects.
2. The restructured dataset description states that signal chunks were shuffled. Therefore, chronological relationships between rows are not assumed.
3. Class descriptions are based on the published metadata of the restructured dataset and are not independently verified patient-level histories.
4. Sample Entropy and Fuzzy Entropy values depend on embedding dimensions, tolerance settings, and their respective similarity mechanisms.
5. The current Fuzzy Entropy implementation applies an additional standard-deviation scaling to its tolerance parameter.
6. Descriptive statistical differences do not establish statistical significance or classification accuracy.
7. No classification performance is claimed because this project focuses on entropy-based feature extraction and descriptive analysis.

## 12. Dataset Attribution

**Dataset:** Epileptic Seizure Recognition

**Original Research Reference:**

Andrzejak, R. G., Lehnertz, K., Rieke, C., Mormann, F., David, P., & Elger, C. E. (2001).

*Indications of nonlinear deterministic and finite-dimensional structures in time series of brain electrical activity: Dependence on recording region and brain state.*

Physical Review E, 64, 061907.

**Dataset Reference:** [UCI Machine Learning Repository — Epileptic Seizure Recognition](https://archive.ics.uci.edu/ml/datasets/Epileptic+Seizure+Recognition)

The Kaggle restructured dataset page reports an unspecified license. Users should verify the original dataset's redistribution and attribution requirements before redistributing the data.

## 13. Research Context

This dataset represents the second independent investigation within a broader EEG signal complexity analysis project.

The same two entropy-based feature extraction techniques are applied to four separate EEG datasets. Each dataset maintains its own data organization, MATLAB processing scripts, feature matrices, statistical analysis, and experimental results.

The broader research objective is to investigate entropy-based EEG signal complexity patterns across different datasets and recording conditions.

---

**Research Area:** EEG Signal Analysis | Biomedical Signal Processing | Sample Entropy | Fuzzy Entropy | MATLAB
