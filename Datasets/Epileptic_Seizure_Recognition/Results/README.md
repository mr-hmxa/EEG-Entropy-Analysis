# Epileptic Seizure Recognition — Experimental Results

## 1. Overview

This directory presents the experimental results obtained by applying Sample Entropy (SampEn) and Fuzzy Entropy (FuzzyEn) to the Epileptic Seizure Recognition dataset.

The analysis covers five EEG classes, with 2,300 signal segments processed independently for each class.

The extracted entropy features are evaluated through comparative visualizations and descriptive statistical analysis.

## 2. Class-wise Experimental Results

The five classes are interpreted according to the published description of the restructured dataset.

| Label | EEG Class |
|---:|---|
| 1 | Seizure Activity |
| 2 | Tumor-Affected Region |
| 3 | Tumor Patient — Healthy Brain Region |
| 4 | Healthy Volunteers — Eyes Closed |
| 5 | Healthy Volunteers — Eyes Open |

Each class contributes 2,300 Sample Entropy values and 2,300 Fuzzy Entropy values.

## 3. Sample Entropy Results

### 3.1 Comparative Distribution

The boxplot summarizes the distribution, median, interquartile range, and outliers across the five EEG classes.

![Sample Entropy Boxplot](./Sample_Entropy_Boxplot.png)

### 3.2 Probability Distribution

The distribution plot illustrates how Sample Entropy observations are concentrated across different entropy ranges.

![Sample Entropy Distribution](./Sample_Entropy_Distribution.png)

### 3.3 Mean Entropy Comparison

The graph compares class-wise mean Sample Entropy values. Error bars represent standard deviation.

![Sample Entropy Mean Comparison](./Sample_Entropy_Mean_Comparison.png)

## 4. Fuzzy Entropy Results

### 4.1 Comparative Distribution

The boxplot presents the distribution of Fuzzy Entropy observations across the five EEG classes.

![Fuzzy Entropy Boxplot](./Fuzzy_Entropy_Boxplot.png)

### 4.2 Probability Distribution

The distribution plot illustrates the probability distribution of Fuzzy Entropy observations across the five classes.

![Fuzzy Entropy Distribution](./Fuzzy_Entropy_Distribution.png)

### 4.3 Mean Entropy Comparison

The graph compares class-wise mean Fuzzy Entropy values, with error bars representing standard deviation.

![Fuzzy Entropy Mean Comparison](./Fuzzy_Entropy_Mean_Comparison.png)

## 5. Numerical Results

### 5.1 Sample Entropy Statistics

| EEG Class | Valid Count | Mean | Standard Deviation | Median |
|---|---:|---:|---:|---:|
| Seizure Activity | 2,300 | 0.44989 | 0.17041 | 0.45123 |
| Tumor-Affected Region | 2,300 | 0.62603 | 0.23276 | 0.61343 |
| Tumor Patient — Healthy Brain Region | 2,300 | 0.69489 | 0.21818 | 0.66323 |
| Healthy Volunteers — Eyes Closed | 2,300 | 0.92780 | 0.21379 | 0.88977 |
| Healthy Volunteers — Eyes Open | 2,300 | 1.03794 | 0.21143 | 1.01097 |

### 5.2 Fuzzy Entropy Statistics

| EEG Class | Valid Count | Mean | Standard Deviation | Median |
|---|---:|---:|---:|---:|
| Seizure Activity | 2,300 | 0.28309 | 0.08978 | 0.28137 |
| Tumor-Affected Region | 2,300 | 0.29842 | 0.10020 | 0.30273 |
| Tumor Patient — Healthy Brain Region | 2,300 | 0.31607 | 0.09168 | 0.30830 |
| Healthy Volunteers — Eyes Closed | 2,300 | 0.49648 | 0.06430 | 0.48836 |
| Healthy Volunteers — Eyes Open | 2,300 | 0.50192 | 0.08735 | 0.49759 |

## 6. Results Interpretation

Both entropy methods exhibit the same ordering of class-wise mean values.

The lowest mean entropy values are observed in the Seizure Activity class, while the highest are observed in the Healthy Volunteers — Eyes Open class.

The Eyes Closed and Eyes Open classes exhibit relatively similar Fuzzy Entropy means. The Tumor-Affected Region and Tumor Patient — Healthy Brain Region also show comparatively close values.

These observations suggest differences in the extracted entropy distributions across the five EEG conditions.

However, descriptive differences alone do not establish statistical significance, diagnostic performance, or classification accuracy.

## 7. Numerical Results Workbook

The consolidated Excel workbook contains separate worksheets for Sample Entropy and Fuzzy Entropy statistics, including:

- Valid observation count
- Mean
- Standard deviation
- Median
- First quartile (Q1)
- Third quartile (Q3)
- Minimum
- Maximum

**Workbook:** `Epileptic_Seizure_Recognition_Statistics.xlsx`

[Download Numerical Results](./Epileptic_Seizure_Recognition_Statistics.xlsx)

## 8. Experimental Configuration

| Parameter | Configuration |
|---|---|
| EEG Classes | 5 |
| Segments per Class | 2,300 |
| Samples per Segment | 178 |
| Entropy Methods | Sample Entropy and Fuzzy Entropy |
| Embedding Dimension | 2 |
| Fuzzy Power | 2 |
| Results Analysis | MATLAB |

## 9. Interpretation Considerations

- Each class contains 2,300 processed EEG segments, not 2,300 independently verified subjects.
- The restructured dataset description states that the segments were shuffled; therefore, segment indices are not interpreted as chronological time.
- The published class descriptions are retained for class labeling, without independently inferring patient-level provenance.
- Entropy results depend on the implementation and tolerance settings.
- The current Fuzzy Entropy implementation applies an additional standard-deviation scaling to its supplied tolerance.
- No classification accuracy or clinical diagnostic performance is claimed.

## 10. Related Resources

- [Dataset Documentation](../README.md)
- [MATLAB Implementation](../Code/README.md)
- [Main Research Repository](https://github.com/mr-hmxa/EEG-Entropy-Analysis)
- [Original Dataset Reference](https://archive.ics.uci.edu/ml/datasets/Epileptic+Seizure+Recognition)

---

**Research Area:** EEG Signal Analysis | Biomedical Signal Processing | Sample Entropy | Fuzzy Entropy | MATLAB
