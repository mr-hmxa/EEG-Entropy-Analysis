# Epileptic Seizure Recognition — Experimental Results and Analysis

## 1. Overview

This directory presents the experimental results obtained by applying two entropy-based feature extraction techniques to the Epileptic Seizure Recognition EEG dataset:

- **Sample Entropy (SampEn)**
- **Fuzzy Entropy (FuzzyEn)**

The analysis evaluates EEG signal complexity across five classes using 2,300 EEG segments per class.

Each 178-sample EEG segment is processed independently to extract one Sample Entropy value and one Fuzzy Entropy value. The resulting features are examined through comparative scatter plots, distribution histograms, boxplots, mean comparison graphs, and descriptive statistical analysis.

The objective is to investigate class-wise differences and distribution patterns in the extracted entropy features.

---

## 2. Experimental Dataset

The analysis uses the restructured Epileptic Seizure Recognition dataset.

| Dataset Attribute | Configuration |
|---|---:|
| Total EEG Segments | 11,500 |
| EEG Samples per Segment | 178 |
| Number of Classes | 5 |
| Segments per Class | 2,300 |
| Entropy Methods | Sample Entropy and Fuzzy Entropy |

### Class Distribution

| Label | EEG Class | Segments |
|---:|---|---:|
| 1 | Seizure Activity | 2,300 |
| 2 | Tumor-Affected Region | 2,300 |
| 3 | Tumor Patient — Healthy Brain Region | 2,300 |
| 4 | Healthy Volunteers — Eyes Closed | 2,300 |
| 5 | Healthy Volunteers — Eyes Open | 2,300 |
| | **Total** | **11,500** |

The class descriptions follow the published metadata of the restructured dataset. The individual patient histories and recording-region descriptions are not independently verified in this analysis.

---

## 3. Entropy Feature Extraction

Both entropy methods are independently applied to every 178-sample EEG segment.

### Sample Entropy

Sample Entropy evaluates the regularity of a time series by examining the probability that similar patterns remain similar when their dimensions are extended.

\[
SampEn(m,r)=-\ln\left(\frac{A}{B}\right)
\]

The implementation uses an embedding dimension of \(m=2\).

### Fuzzy Entropy

Fuzzy Entropy evaluates signal complexity through continuous similarity values calculated using a fuzzy membership function.

\[
D=\exp\left(-\frac{d^n}{r}\right)
\]

The implementation uses:

- Embedding dimension: \(m=2\)
- Fuzzy power: \(n=2\)

### Feature Extraction Output

For every EEG segment:

- One Sample Entropy value is calculated.
- One Fuzzy Entropy value is calculated.

Therefore, each class produces 2,300 observations for each entropy method.

| Class | Sample Entropy | Fuzzy Entropy |
|---|---:|---:|
| Seizure Activity | 2,300 | 2,300 |
| Tumor-Affected Region | 2,300 | 2,300 |
| Tumor Patient — Healthy Brain Region | 2,300 | 2,300 |
| Healthy Volunteers — Eyes Closed | 2,300 | 2,300 |
| Healthy Volunteers — Eyes Open | 2,300 | 2,300 |
| **Total per method** | **11,500** | **11,500** |

---

## 4. Sample Entropy Results

Four visualizations are generated to examine the Sample Entropy features.

### 4.1 Sample Entropy Boxplot

The boxplot summarizes the distribution of Sample Entropy values across the five EEG classes.

It illustrates the median, interquartile range, whiskers, and potential outliers.

![Sample Entropy Boxplot](./Sample_Entropy_Boxplot.png)

### 4.2 Sample Entropy Distribution

This histogram-based visualization compares the probability distributions of Sample Entropy values across the five EEG classes.

It helps examine the concentration, spread, shape, and overlap of entropy observations.

![Sample Entropy Distribution](./Sample_Entropy_Distribution.png)

### 4.3 Mean Sample Entropy Comparison

This graph compares the mean Sample Entropy values across the five EEG classes.

Error bars represent the standard deviation of the corresponding class-wise observations.

![Sample Entropy Mean Comparison](./Sample_Entropy_Mean_Comparison.png)

### 4.4 Sample Entropy — All-Class Observations

This scatter plot displays the extracted Sample Entropy values for all five EEG classes.

Each class contributes 2,300 observations, allowing the individual entropy values and their class-wise distributions to be examined.

![Sample Entropy All Classes](./Sample_Entropy_All_Classes.png)

**Interpretation note:** The horizontal axis represents segment index, not chronological recording time, because the restructured dataset description states that the EEG segments were shuffled.

---

## 5. Fuzzy Entropy Results

Four corresponding visualizations are generated to investigate the Fuzzy Entropy features.

### 5.1 Fuzzy Entropy Boxplot

The boxplot presents the distribution of Fuzzy Entropy values across all five EEG classes.

It provides a comparative view of the median, interquartile range, whiskers, and potential outliers.

![Fuzzy Entropy Boxplot](./Fuzzy_Entropy_Boxplot.png)

### 5.2 Fuzzy Entropy Distribution

This histogram-based graph illustrates the probability distribution of Fuzzy Entropy observations across the five classes.

It helps examine the concentration and overlap of entropy values.

![Fuzzy Entropy Distribution](./Fuzzy_Entropy_Distribution.png)

### 5.3 Mean Fuzzy Entropy Comparison

This graph compares the class-wise mean Fuzzy Entropy values.

Error bars represent standard deviation.

![Fuzzy Entropy Mean Comparison](./Fuzzy_Entropy_Mean_Comparison.png)

### 5.4 Fuzzy Entropy — All-Class Observations

This scatter plot presents all extracted Fuzzy Entropy observations for the five EEG classes.

Each class contributes 2,300 observations.

![Fuzzy Entropy All Classes](./Fuzzy_Entropy_All_Classes.png)

The horizontal axis represents segment index and does not imply chronological signal order.

---

## 6. Descriptive Statistical Analysis

The extracted entropy values were statistically summarized independently for each class.

The following measures were calculated:

- Valid observation count
- Mean
- Standard deviation
- Median
- First quartile (Q1)
- Third quartile (Q3)
- Minimum
- Maximum

### 6.1 Sample Entropy Statistics

| EEG Class | Valid Count | Mean | Standard Deviation | Median | Q1 | Q3 | Minimum | Maximum |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Seizure Activity | 2,300 | 0.44989 | 0.17041 | 0.45123 | 0.32926 | 0.55272 | 0.07351 | 1.48734 |
| Tumor-Affected Region | 2,300 | 0.62603 | 0.23276 | 0.61343 | 0.47721 | 0.78113 | 0.03230 | 1.37055 |
| Tumor Patient — Healthy Brain Region | 2,300 | 0.69489 | 0.21818 | 0.66323 | 0.53715 | 0.81791 | 0.13448 | 1.60610 |
| Healthy Volunteers — Eyes Closed | 2,300 | 0.92780 | 0.21379 | 0.88977 | 0.76214 | 1.06632 | 0.45836 | 1.72085 |
| Healthy Volunteers — Eyes Open | 2,300 | 1.03794 | 0.21143 | 1.01097 | 0.89400 | 1.15725 | 0.44883 | 2.04769 |

### 6.2 Fuzzy Entropy Statistics

| EEG Class | Valid Count | Mean | Standard Deviation | Median | Q1 | Q3 | Minimum | Maximum |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Seizure Activity | 2,300 | 0.28309 | 0.08978 | 0.28137 | 0.22034 | 0.34040 | 0.03730 | 0.67198 |
| Tumor-Affected Region | 2,300 | 0.29842 | 0.10020 | 0.30273 | 0.23515 | 0.36777 | 0.02503 | 0.59251 |
| Tumor Patient — Healthy Brain Region | 2,300 | 0.31607 | 0.09168 | 0.30830 | 0.24910 | 0.36790 | 0.08570 | 0.65600 |
| Healthy Volunteers — Eyes Closed | 2,300 | 0.49648 | 0.06430 | 0.48836 | 0.45568 | 0.53441 | 0.27112 | 0.75549 |
| Healthy Volunteers — Eyes Open | 2,300 | 0.50192 | 0.08735 | 0.49759 | 0.44744 | 0.55068 | 0.19180 | 0.88849 |

---

## 7. Comparative Results and Observations

### 7.1 Sample Entropy

The mean Sample Entropy values show the following ordering:

1. Seizure Activity: 0.44989
2. Tumor-Affected Region: 0.62603
3. Tumor Patient — Healthy Brain Region: 0.69489
4. Healthy Volunteers — Eyes Closed: 0.92780
5. Healthy Volunteers — Eyes Open: 1.03794

The highest mean Sample Entropy is observed in the Eyes Open class, whereas Seizure Activity exhibits the lowest mean.

### 7.2 Fuzzy Entropy

The mean Fuzzy Entropy values show the following ordering:

1. Seizure Activity: 0.28309
2. Tumor-Affected Region: 0.29842
3. Tumor Patient — Healthy Brain Region: 0.31607
4. Healthy Volunteers — Eyes Closed: 0.49648
5. Healthy Volunteers — Eyes Open: 0.50192

The same broad class ordering is observed in both entropy methods.

### 7.3 Comparative Observation

Both methods show relatively lower mean entropy values in Seizure Activity and higher mean values in the two healthy-volunteer conditions.

The Eyes Closed and Eyes Open classes exhibit very similar mean Fuzzy Entropy values.

The Tumor-Affected Region and Tumor Patient — Healthy Brain Region also show comparatively close mean values.

These findings describe the numerical patterns in the extracted features. They do not independently demonstrate statistical significance, diagnostic capability, or classification performance.

---

## 8. Numerical Results Workbook

The complete statistical results are available in the following Excel workbook:

**[Download Epileptic Seizure Recognition Statistics](./Epileptic_Seizure_Recognition_Statistics.xlsx)**

The workbook contains two worksheets:

| Worksheet | Contents |
|---|---|
| Sample Entropy | Statistical results for all five EEG classes |
| Fuzzy Entropy | Statistical results for all five EEG classes |

Each worksheet contains the class-wise valid count, mean, standard deviation, median, Q1, Q3, minimum, and maximum.

---

## 9. Experimental Configuration

| Parameter | Configuration |
|---|---|
| Dataset | Epileptic Seizure Recognition |
| EEG Classes | 5 |
| Segments per Class | 2,300 |
| Samples per Segment | 178 |
| Embedding Dimension | 2 |
| Fuzzy Power | 2 |
| Feature Extraction | Sample Entropy and Fuzzy Entropy |
| Statistical Analysis | Class-wise descriptive statistics |
| Implementation | MATLAB |

### Tolerance Parameter Convention

The current MATLAB extraction script supplies:

\[
r=0.2\times std(signal)
\]

to both entropy functions.

The Sample Entropy implementation uses the supplied tolerance directly. The Fuzzy Entropy implementation internally multiplies its supplied tolerance by the signal standard deviation.

Therefore, the current Fuzzy Entropy results correspond to:

\[
r_{\text{effective}}=0.2\times std(signal)^2
\]

This implementation detail is important for reproducibility and interpretation of the reported Fuzzy Entropy values.

---

## 10. Research Considerations and Limitations

1. The 2,300 observations per class represent EEG segments, not 2,300 independently verified subjects.
2. The restructured dataset description states that the signal segments were shuffled. Therefore, segment indices are not interpreted as chronological recording time.
3. The class descriptions follow the published metadata of the restructured dataset. Individual subject identities and patient-level provenance are not independently verified.
4. Sample Entropy and Fuzzy Entropy use different similarity mechanisms, so their numerical values should not be treated as directly interchangeable.
5. Entropy values depend on embedding dimensions, tolerance configuration, and the implementation of their respective similarity functions.
6. The reported statistics are descriptive and do not establish inferential statistical significance.
7. No classification accuracy, sensitivity, specificity, or clinical diagnostic performance is claimed because this analysis focuses on entropy feature extraction and descriptive comparisons.

---

## 11. Repository Resources

- [Dataset Documentation](../README.md)
- [MATLAB Implementation](../Code/README.md)
- [Main Research Repository](https://github.com/mr-hmxa/EEG-Entropy-Analysis)
- [Original Dataset Reference](https://archive.ics.uci.edu/ml/datasets/Epileptic+Seizure+Recognition)

---

## 12. Research Context

This analysis represents the second dataset-specific investigation within a broader EEG signal complexity research project.

The same Sample Entropy and Fuzzy Entropy feature extraction framework is applied independently to four different EEG datasets.

Each dataset maintains its own processing scripts, extracted feature matrices, statistical results, and visualizations to preserve dataset-specific characteristics and support independent analysis.

---

**Research Area:** EEG Signal Analysis | Biomedical Signal Processing | Sample Entropy | Fuzzy Entropy | MATLAB
