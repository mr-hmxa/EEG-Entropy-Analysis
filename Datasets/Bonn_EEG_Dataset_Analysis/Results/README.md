# Results — Original Bonn EEG Dataset

This directory contains the extracted Sample Entropy and Fuzzy Entropy features, descriptive statistical results, and comparative visualizations obtained from the Original Bonn EEG Dataset (Sets A–E).

The results are organized into three main components: entropy feature files, statistical analysis, and publication-quality visualizations.

## 1. Entropy Feature Files

The feature extraction process generates two separate Excel workbooks for each EEG recording set.

**Sample Entropy Files:**
- `Sample (Z) with filter.xlsx`
- `Sample (O) with filter.xlsx`
- `Sample (N) with filter.xlsx`
- `Sample (F) with filter.xlsx`
- `Sample (S) with filter.xlsx`

**Fuzzy Entropy Files:**
- `Fuzzy (Z) with filter.xlsx`
- `Fuzzy (O) with filter.xlsx`
- `Fuzzy (N) with filter.xlsx`
- `Fuzzy (F) with filter.xlsx`
- `Fuzzy (S) with filter.xlsx`

Each workbook contains 100 entropy values corresponding to the 100 EEG recordings in its respective set.

## 2. Descriptive Statistical Analysis

The comparative analysis script calculates descriptive statistics independently for Sample Entropy and Fuzzy Entropy across all five EEG conditions.

The statistical measures include:

- Number of total, valid, and invalid values
- Mean and standard deviation
- Median
- First quartile (Q1) and third quartile (Q3)
- Interquartile range (IQR)
- Minimum and maximum values

**Main statistical output:**

`Bonn_EEG_Entropy_Statistical_Summary.xlsx`

The workbook contains four worksheets:

| Worksheet | Description |
|---|---|
| Sample Entropy | Descriptive statistics for all five EEG sets |
| Fuzzy Entropy | Descriptive statistics for all five EEG sets |
| Recording-Level Data | Individual entropy values with corresponding set identification |
| Methodology | Dataset and signal-processing parameters |

## 3. Comparative Visualizations

Eight comparative figures are generated to examine entropy characteristics across the five EEG conditions.

### Sample Entropy

1. `SampleEntropy_Sorted_Comparison.png`
2. `SampleEntropy_Boxplot.png`
3. `SampleEntropy_Distribution.png`
4. `SampleEntropy_Mean_SD.png`

### Fuzzy Entropy

1. `FuzzyEntropy_Sorted_Comparison.png`
2. `FuzzyEntropy_Boxplot.png`
3. `FuzzyEntropy_Distribution.png`
4. `FuzzyEntropy_Mean_SD.png`

All figures are exported in PNG format at 600 DPI for high-resolution visualization and research documentation.

## 4. EEG Recording Conditions

| Set | EEG Condition |
|---|---|
| Z (Set A) | Healthy volunteers — Eyes Open |
| O (Set B) | Healthy volunteers — Eyes Closed |
| N (Set C) | Epilepsy patients — Seizure-Free, Opposite to Epileptogenic Zone |
| F (Set D) | Epilepsy patients — Seizure-Free, Within Epileptogenic Zone |
| S (Set E) | Epileptic Seizure Activity |

Each set contains 100 EEG recordings, with 4,096 samples per recording.

## 5. Interpretation and Research Considerations

The statistical tables and visualizations provide descriptive comparisons of Sample Entropy and Fuzzy Entropy across the five EEG recording conditions.

These outputs characterize the distributions, central tendencies, and variability of the extracted entropy features.

Descriptive differences should not be interpreted as statistically significant findings without appropriate inferential testing. Diagnostic performance or generalization claims also require separate validation.

## 6. Reproducibility

The entropy feature workbooks and final analysis outputs correspond to the MATLAB scripts provided in the [`Code`](../Code/) directory.

- `Bonn_EEG_Entropy_Extraction.m` performs EEG preprocessing and entropy feature extraction.
- `Bonn_EEG_Entropy_Results_Analysis.m` performs comparative statistical analysis and generates the visualizations.

The original entropy calculation functions are maintained in the repository's [`Common_Code`](../../../Common_Code/) directory.

---

**Research Focus:** EEG Signal Processing · Sample Entropy · Fuzzy Entropy · Statistical Analysis · Comparative EEG Feature Characterization
