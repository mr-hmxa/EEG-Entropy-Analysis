# BEED — Bangalore EEG Epilepsy Dataset

## 1. Dataset Overview

This directory documents the preparation, processing, entropy-based feature extraction, and experimental analysis of the **Bangalore EEG Epilepsy Dataset (BEED)**.

BEED is a publicly available EEG dataset hosted by the UCI Machine Learning Repository. It provides EEG-related features organized into four categories representing healthy subjects, generalized seizures, focal seizures, and seizure events.

In this project, the dataset is investigated using two entropy-based feature extraction techniques:

- **Sample Entropy (SampEn)**
- **Fuzzy Entropy (FuzzyEn)**

The objective is to characterize EEG signal complexity across the four classes, examine channel-wise variations, and compare the descriptive behavior of both entropy methods.

The BEED experiments form the first documented dataset analysis within a broader project applying the same analytical framework to four different EEG datasets.

---

## 2. Original Dataset Information

| Attribute | Details |
|---|---|
| Dataset Name | BEED — Bangalore EEG Epilepsy Dataset |
| Original File | `BEED_Data.csv` |
| Repository | UCI Machine Learning Repository |
| Dataset DOI | [10.24432/C5K33B](https://doi.org/10.24432/C5K33B) |
| Dataset License | Creative Commons Attribution 4.0 (CC BY 4.0) |
| Data Format | CSV |
| Total Instances | 8,000 |
| EEG Feature Columns | 16 |
| Target Column | 1 (`y`) |
| Total Columns | 17 |
| Number of Classes | 4 |
| Instances per Class | 2,000 |

### Original Dataset Structure

The original `BEED_Data.csv` file contains 17 columns:

- `X1` to `X16`: EEG feature columns.
- `y`: Target class label.

The dataset used in this implementation contains 8,000 records, with 2,000 records corresponding to each of the four target classes.

The original dataset can be accessed from:

**[UCI Machine Learning Repository — BEED Dataset](https://doi.org/10.24432/C5K33B)**

---

## 3. EEG Class Organization

The target column `y` identifies the four EEG classes.

| Target Label | Class Name | Description | Instances |
|---:|---|---|---:|
| 0 | Healthy Subjects | Control group without epileptic seizures | 2,000 |
| 1 | Generalized Seizures | Generalized seizure recordings | 2,000 |
| 2 | Focal Seizures | Focal seizure recordings | 2,000 |
| 3 | Seizure Events | Recordings categorized as seizure events | 2,000 |
| | **Total** | | **8,000** |

In the local CSV file used for this implementation, the records were observed in class-wise order: label 0, followed by 1, 2, and 3.

The original CSV was separated according to its target labels to prepare four independent class-wise Excel files.

---

## 4. Dataset Preparation

### 4.1 Original CSV

The original dataset was loaded from:

`BEED_Data.csv`

Its 16 EEG feature columns and target-label column were used to organize the records into their respective classes.

### 4.2 Class-wise Separation

The original dataset was separated into four independent Excel files:

| Prepared Data | Target Label | Rows | EEG Channels |
|---|---:|---:|---:|
| Healthy Subjects | 0 | 2,000 | 16 |
| Generalized Seizures | 1 | 2,000 | 16 |
| Focal Seizures | 2 | 2,000 | 16 |
| Seizure Events | 3 | 2,000 | 16 |

The target-label column was excluded from the class-wise EEG feature matrices.

Consequently, each prepared Excel file contains:

- 2,000 rows
- 16 EEG feature columns

### 4.3 Independent Class Processing

Each class-specific Excel file was processed independently.

Sample Entropy and Fuzzy Entropy were calculated separately for all 16 channels within each class.

This organization preserves the distinction between healthy, generalized seizure, focal seizure, and seizure-event recordings throughout the feature extraction and results analysis stages.

---

## 5. Signal Processing Configuration

The following configuration was used in the MATLAB implementation:

| Parameter | Value |
|---|---:|
| Number of EEG Classes | 4 |
| EEG Feature Columns | 16 |
| Rows per Class | 2,000 |
| Segment Length | 200 samples |
| Segmentation Overlap | None |
| Segments per Channel | 10 |
| Configured Sampling Frequency | 200 Hz |
| Nominal Segment Duration | 1 second at 200 Hz |

### 5.1 Signal Segmentation

Each channel was divided into consecutive, non-overlapping blocks of 200 values.

For each class:

\[
N_{\text{segments}}=\frac{2000}{200}=10
\]

Therefore, each class contains:

\[
10\text{ segments}\times16\text{ channels}
\]

The resulting feature matrix for each entropy method has dimensions:

\[
10\times16
\]

This produces two separate feature matrices per class:

1. Sample Entropy feature matrix.
2. Fuzzy Entropy feature matrix.

Across all four classes, the complete feature extraction produces eight class-wise entropy matrices.

**Sampling frequency clarification:** The 200 Hz value represents the configuration used in this MATLAB processing workflow. It should not be interpreted as a verified original acquisition frequency. The UCI dataset description also contains a 256 Hz sampling-frequency statement. The original acquisition metadata and the actual meaning of the CSV rows should be verified before treating each 200-row block as a physically one-second recording.

---

## 6. Entropy-Based Feature Extraction

Two entropy algorithms were implemented in MATLAB and applied independently to the prepared EEG data.

### 6.1 Sample Entropy (SampEn)

Sample Entropy evaluates the regularity and complexity of a time series by examining the probability that similar patterns remain similar when their dimensions are extended.

Its general mathematical expression is:

\[
SampEn(m,r)=-\ln\left(\frac{A}{B}\right)
\]

Where:

- \(m\) is the embedding dimension.
- \(r\) is the similarity tolerance.
- \(B\) represents matching template pairs of length \(m\).
- \(A\) represents matching template pairs of length \(m+1\).

The MATLAB implementation uses an embedding dimension of:

\[
m=2
\]

### 6.2 Fuzzy Entropy (FuzzyEn)

Fuzzy Entropy measures signal complexity through continuous similarity values calculated using a fuzzy membership function.

The implementation uses an exponential membership function:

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

The supplied MATLAB implementation uses:

\[
m=2,\qquad n=2
\]

**Parameter implementation note:** The `fuzzyEntropy.m` function internally scales its tolerance argument by the signal standard deviation. Therefore, the calling script and function must be considered together when documenting the effective tolerance. The final committed implementation should be checked to ensure its parameter convention is consistent and reproducible.

---

## 7. Feature Extraction Output

The processing workflow produces separate Sample Entropy and Fuzzy Entropy results for every EEG class.

### Feature Matrix Dimensions

| EEG Class | Sample Entropy Matrix | Fuzzy Entropy Matrix |
|---|---|---|
| Healthy Subjects | 10 × 16 | 10 × 16 |
| Generalized Seizures | 10 × 16 | 10 × 16 |
| Focal Seizures | 10 × 16 | 10 × 16 |
| Seizure Events | 10 × 16 | 10 × 16 |

Each row represents a processed segment, while each column represents one of the 16 EEG feature channels.

The resulting feature matrices are saved in Excel format and used as inputs for subsequent statistical analysis and visualization.

---

## 8. Experimental Results

The extracted entropy features were analyzed using MATLAB.

The analysis includes:

### Sample Entropy

1. Comparative Sample Entropy graph.
2. Sample Entropy distribution boxplot.
3. Channel-wise mean Sample Entropy heatmap.

### Fuzzy Entropy

1. Comparative Fuzzy Entropy graph.
2. Fuzzy Entropy distribution boxplot.
3. Channel-wise mean Fuzzy Entropy heatmap.

### Descriptive Statistical Analysis

The following statistical measures were calculated for each class:

- Valid observation count
- Mean
- Standard deviation
- Median
- Minimum
- Maximum

### Detailed Results

For all figures, numerical tables, and experimental interpretation, refer to:

**[BEED Experimental Results and Visualizations](Results/README.md)**

The complete numerical workbook is also available:

[BEED Entropy Numerical Results](Results/BEED_Entropy_Numerical_Results.xlsx)

---

## 9. Summary of Experimental Findings

The BEED results show the following descriptive patterns.

### Sample Entropy

- Healthy Subjects exhibit the highest mean Sample Entropy.
- Focal Seizures show intermediate mean values.
- Generalized Seizures and Seizure Events exhibit comparatively lower mean values.

### Fuzzy Entropy

- Healthy Subjects also exhibit the highest mean Fuzzy Entropy.
- Focal Seizures show intermediate mean values.
- Generalized Seizures and Seizure Events have comparatively lower mean values.

Both methods exhibit a similar broad ordering of class-wise mean entropy values.

However, these are descriptive observations and do not independently establish statistical significance or diagnostic performance.

---

## 10. Repository Navigation

The BEED directory is organized into separate implementation and experimental-results sections.

```text
BEED/
│
├── README.md
│
├── Code/
│   ├── README.md
│   └── BEED MATLAB scripts
│
└── Results/
    ├── README.md
    │
    ├── Sample_Entropy_Comparison.png
    ├── Fuzzy_Entropy_Comparison.png
    │
    ├── Sample_Entropy_Boxplot.png
    ├── Fuzzy_Entropy_Boxplot.png
    │
    ├── Sample_Entropy_Heatmap.png
    ├── Fuzzy_Entropy_Heatmap.png
    │
    └── BEED_Entropy_Numerical_Results.xlsx
```

### Related Resources

- [BEED MATLAB Implementation](Code/README.md)
- [BEED Experimental Results](Results/README.md)
- [Common MATLAB Entropy Functions](../../Common_Code/README.md)
- [Main Research Repository](../../README.md)
- [Official UCI Dataset](https://doi.org/10.24432/C5K33B)

---

## 11. Research Considerations and Limitations

The following considerations are important when interpreting the results:

1. The 160 observations per class consist of 10 processed segments across 16 channels. They do not represent 160 independent subjects.
2. The calculated statistics are descriptive and should not be interpreted as inferential statistical evidence.
3. Entropy values depend on embedding dimensions, tolerance settings, and the selected similarity function.
4. Sample Entropy and Fuzzy Entropy use different mathematical similarity mechanisms; their numerical values are not directly interchangeable.
5. The 200 Hz processing configuration must be distinguished from the original acquisition frequency.
6. No classification accuracy, sensitivity, specificity, or diagnostic performance is claimed because this project section focuses on entropy feature extraction and descriptive analysis.

---

## 12. Dataset Citation and License

**Dataset:** BEED — Bangalore EEG Epilepsy Dataset

**Creators:** Najmusseher and Nizar Banu P K

**Repository:** UCI Machine Learning Repository

**DOI:** [https://doi.org/10.24432/C5K33B](https://doi.org/10.24432/C5K33B)

**License:** Creative Commons Attribution 4.0 International (CC BY 4.0)

### Dataset Citation

Najmusseher & Nizar Banu, P. K. (2024). *BEED: Bangalore EEG Epilepsy Dataset* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5K33B

The original dataset is available under CC BY 4.0. Appropriate attribution must be maintained when using, sharing, or adapting the dataset.

---

## 13. Research Context

The BEED analysis is one of four dataset-specific investigations within the broader EEG signal complexity research project.

The same two entropy-based feature extraction methods are being applied independently to four EEG datasets. Each dataset maintains its own preparation workflow, processing scripts, feature matrices, statistical analysis, and visual results.

This structure supports dataset-specific examination while maintaining a common research framework.

---

**Research Area:** Biomedical Signal Processing | EEG Signal Analysis | Entropy-Based Feature Extraction | MATLAB
