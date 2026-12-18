# Results — Original Bonn EEG Dataset

This directory contains the statistical analysis results and comparative visualizations obtained from Sample Entropy and Fuzzy Entropy features extracted from the Original Bonn EEG Dataset (Sets A–E).

The results characterize the distribution, central tendency, and variability of entropy features across five EEG recording conditions.

## 1. Descriptive Statistical Analysis

The comparative analysis evaluates Sample Entropy and Fuzzy Entropy independently across all five EEG conditions.

The following descriptive statistical measures are reported:

- Total, valid, and invalid observations
- Mean and standard deviation
- Median
- First quartile (Q1) and third quartile (Q3)
- Interquartile range (IQR)
- Minimum and maximum values

**Statistical Results Workbook:**

[**Bonn_EEG_Entropy_Statistical_Summary.xlsx**](./Bonn_EEG_Entropy_Statistical_Summary.xlsx)

The workbook contains four worksheets:

| Worksheet | Description |
|---|---|
| Sample Entropy | Descriptive statistics across Sets A–E |
| Fuzzy Entropy | Descriptive statistics across Sets A–E |
| Recording-Level Data | Individual entropy values and corresponding set identification |
| Methodology | Dataset and signal-processing parameters |

## 2. Sample Entropy Visualizations

Four figures illustrate the comparative characteristics of Sample Entropy across the five EEG conditions.

### Sorted Comparison

![Sample Entropy Sorted Comparison](./SampleEntropy_Sorted_Comparison.png)

### Boxplot Comparison

![Sample Entropy Boxplot](./SampleEntropy_Boxplot.png)

### Distribution Analysis

![Sample Entropy Distribution](./SampleEntropy_Distribution.png)

### Mean and Standard Deviation

![Sample Entropy Mean and Standard Deviation](./SampleEntropy_Mean_SD.png)

## 3. Fuzzy Entropy Visualizations

Four figures illustrate the comparative characteristics of Fuzzy Entropy across the five EEG conditions.

### Sorted Comparison

![Fuzzy Entropy Sorted Comparison](./FuzzyEntropy_Sorted_Comparison.png)

### Boxplot Comparison

![Fuzzy Entropy Boxplot](./FuzzyEntropy_Boxplot.png)

### Distribution Analysis

![Fuzzy Entropy Distribution](./FuzzyEntropy_Distribution.png)

### Mean and Standard Deviation

![Fuzzy Entropy Mean and Standard Deviation](./FuzzyEntropy_Mean_SD.png)

## 4. EEG Recording Conditions

| Set | EEG Condition |
|---|---|
| Z (Set A) | Healthy volunteers — Eyes Open |
| O (Set B) | Healthy volunteers — Eyes Closed |
| N (Set C) | Epilepsy patients — Seizure-Free, Opposite to Epileptogenic Zone |
| F (Set D) | Epilepsy patients — Seizure-Free, Within Epileptogenic Zone |
| S (Set E) | Epileptic Seizure Activity |

Each set contains 100 EEG recordings, with 4,096 samples per recording.

## 5. Figure Specifications

All comparative figures are provided in PNG format at 600 DPI for high-resolution visualization and research documentation.

The visualizations include:

- Sorted entropy-value comparisons
- Distribution and spread comparisons
- Boxplot-based descriptive analysis
- Mean and standard deviation comparisons

## 6. Research Considerations

These results provide descriptive comparisons of Sample Entropy and Fuzzy Entropy across the five EEG recording conditions.

Observed differences in entropy values should not be interpreted as statistically significant findings without appropriate inferential testing.

Diagnostic performance and generalization require separate validation.

## 7. Reproducibility

The MATLAB scripts used to generate the extracted entropy features and comparative results are available in the [`Code`](../Code/) directory.

- `Bonn_EEG_Entropy_Extraction.m` performs EEG preprocessing and entropy feature extraction.
- `Bonn_EEG_Entropy_Results_Analysis.m` performs descriptive statistical analysis and generates comparative visualizations.

The shared entropy calculation functions are maintained in the repository's [`Common_Code`](../../../Common_Code/) directory.

The intermediate per-set entropy workbooks used as analysis inputs are not included in this Results directory.

---

**Research Focus:** EEG Signal Processing · Sample Entropy · Fuzzy Entropy · Statistical Analysis · Comparative EEG Feature Characterization
