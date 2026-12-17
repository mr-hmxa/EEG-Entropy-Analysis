# BEED — EEG Entropy Analysis and Experimental Results

## 1. Overview

This directory presents the experimental results obtained by applying two entropy-based feature extraction techniques to the **Bangalore EEG Epilepsy Dataset (BEED)**:

- Sample Entropy (SampEn)
- Fuzzy Entropy (FuzzyEn)

The analysis investigates EEG signal complexity across four classes: Healthy Subjects, Generalized Seizures, Focal Seizures, and Seizure Events.

Both entropy methods are applied independently to the 16 EEG channels. The extracted features are subsequently examined through comparative visualizations, distribution analysis, channel-wise heatmaps, and descriptive statistical measures.

This results repository documents the BEED experiments as part of a broader research project in which the same analytical framework is being applied independently to four EEG datasets.

## 2. Dataset Information

**Dataset:** BEED — Bangalore EEG Epilepsy Dataset  
**Repository:** UCI Machine Learning Repository  
**DOI:** [10.24432/C5K33B](https://doi.org/10.24432/C5K33B)  
**License:** CC BY 4.0

The original dataset file, `BEED_Data.csv`, contains 8,000 instances, with 16 EEG feature columns and one target-label column.

### Class Distribution

| Class Label | EEG Class | Number of Instances |
|---:|---|---:|
| 0 | Healthy Subjects | 2,000 |
| 1 | Generalized Seizures | 2,000 |
| 2 | Focal Seizures | 2,000 |
| 3 | Seizure Events | 2,000 |
| | **Total** | **8,000** |

The original dataset was separated according to its target labels. Four class-specific Excel files were prepared, each containing 2,000 rows and 16 EEG channel columns.

## 3. Experimental Configuration

The class-wise EEG data were processed independently using the following configuration:

| Parameter | Configuration |
|---|---|
| Dataset | BEED |
| EEG Channels | 16 |
| EEG Classes | 4 |
| Sampling Frequency | 200 Hz (processing configuration) |
| Samples per Class and Channel | 2,000 |
| Segment Length | 200 samples |
| Segment Duration | 1 second |
| Segments per Channel | 10 |
| Entropy Methods | Sample Entropy and Fuzzy Entropy |

### Signal Segmentation

Each of the 16 channels was divided into consecutive, non-overlapping segments containing 200 samples.

At the configured sampling frequency of 200 Hz, each segment represents one second of EEG data.

For each class:

\[
N_{\text{segments}}=\frac{2000}{200}=10
\]

Consequently, each entropy method produces a feature matrix with the following dimensions:

\[
10\text{ segments}\times16\text{ channels}
\]

Therefore, each class produces:

- One 10 × 16 Sample Entropy matrix.
- One 10 × 16 Fuzzy Entropy matrix.

## 4. Entropy-Based Feature Extraction

### 4.1 Sample Entropy

Sample Entropy evaluates the regularity of a time series by measuring how frequently similar signal patterns remain similar when their dimensions are extended.

Its general formulation is:

\[
SampEn(m,r)=-\ln\left(\frac{A}{B}\right)
\]

Where:

- \(m\) is the embedding dimension.
- \(r\) is the similarity tolerance.
- \(B\) represents matching template pairs of length \(m\).
- \(A\) represents matching template pairs of length \(m+1\).

The MATLAB implementation uses an embedding dimension of \(m=2\).

### 4.2 Fuzzy Entropy

Fuzzy Entropy measures signal complexity through continuous similarity values determined by a fuzzy membership function.

The implementation uses an exponential membership function:

\[
D=\exp\left(-\frac{d^n}{r}\right)
\]

Where:

- \(d\) represents the distance between signal templates.
- \(r\) represents the tolerance parameter.
- \(n\) controls the fuzzy membership function.

The entropy is obtained from the ratio of aggregate fuzzy similarities at embedding dimensions \(m\) and \(m+1\):

\[
FuzzyEn=\ln\left(\frac{\phi_m}{\phi_{m+1}}\right)
\]

The MATLAB implementation uses \(m=2\) and \(n=2\).

**Implementation note:** The effective tolerance must be interpreted according to the interaction between the extraction script and the `fuzzyEntropy.m` function, which internally scales the supplied tolerance by the signal standard deviation.

## 5. Experimental Results and Visualizations

Six principal visualizations were generated to examine the extracted entropy features.

### 5.1 Sample Entropy Analysis

#### A. Comparative Sample Entropy

This graph presents the Sample Entropy values across the four EEG classes and 16 channels over the ten processed segments.

The x-axis represents the segment index, while the y-axis represents the Sample Entropy values.

![Sample Entropy Comparison](./Sample_Entropy_Comparison.png)

**Purpose:** To examine variations in Sample Entropy across EEG classes, channels, and processed segments.

#### B. Sample Entropy Distribution

The boxplot summarizes the distribution of Sample Entropy observations for each EEG class.

It displays the median, interquartile range, and potential outliers.

![Sample Entropy Boxplot](./Sample_Entropy_Boxplot.png)

**Purpose:** To compare the distributions and variability of Sample Entropy across the four EEG classes.

#### C. Channel-wise Mean Sample Entropy

This heatmap displays the mean Sample Entropy value for each of the 16 channels across the four EEG classes.

Each cell contains its corresponding numerical mean value.

![Sample Entropy Heatmap](./Sample_Entropy_Heatmap.png)

**Purpose:** To investigate channel-dependent entropy patterns and differences in mean Sample Entropy across EEG classes.

### 5.2 Fuzzy Entropy Analysis

#### A. Comparative Fuzzy Entropy

This graph presents the Fuzzy Entropy values across the four EEG classes and 16 channels over the ten processed segments.

![Fuzzy Entropy Comparison](./Fuzzy_Entropy_Comparison.png)

**Purpose:** To examine how Fuzzy Entropy characterizes EEG signal patterns across different classes and channels.

#### B. Fuzzy Entropy Distribution

The boxplot summarizes the distribution of Fuzzy Entropy observations for each EEG class.

![Fuzzy Entropy Boxplot](./Fuzzy_Entropy_Boxplot.png)

**Purpose:** To evaluate class-wise differences in Fuzzy Entropy distributions and their variability.

#### C. Channel-wise Mean Fuzzy Entropy

This heatmap presents the mean Fuzzy Entropy values across the four EEG classes and 16 channels.

Numerical mean values are displayed within individual cells.

![Fuzzy Entropy Heatmap](./Fuzzy_Entropy_Heatmap.png)

**Purpose:** To examine channel-wise Fuzzy Entropy patterns and compare their distributions across the EEG classes.

## 6. Descriptive Statistical Results

Descriptive statistics were calculated from the extracted entropy matrices.

For each class and entropy method, the statistical analysis includes:

- Valid observation count
- Mean
- Standard deviation
- Median
- Minimum
- Maximum

### 6.1 Sample Entropy Results

| EEG Class | Valid Count | Mean | Standard Deviation | Median | Minimum | Maximum |
|---|---:|---:|---:|---:|---:|---:|
| Focal Seizures | 160 | 1.0593 | 0.3270 | 1.0050 | 0.3649 | 2.1178 |
| Generalized Seizures | 160 | 0.5263 | 0.1287 | 0.5281 | 0.2154 | 0.7889 |
| Healthy Subjects | 160 | 1.6032 | 0.5758 | 1.5085 | 0.9628 | 2.6640 |
| Seizure Events | 160 | 0.5839 | 0.2239 | 0.5238 | 0.2587 | 1.4333 |

### 6.2 Fuzzy Entropy Results

| EEG Class | Valid Count | Mean | Standard Deviation | Median | Minimum | Maximum |
|---|---:|---:|---:|---:|---:|---:|
| Focal Seizures | 160 | 0.5300 | 0.1187 | 0.5391 | 0.1779 | 0.7753 |
| Generalized Seizures | 160 | 0.2899 | 0.0739 | 0.2906 | 0.1311 | 0.4576 |
| Healthy Subjects | 160 | 1.0592 | 0.0906 | 1.0905 | 0.8631 | 1.2422 |
| Seizure Events | 160 | 0.2802 | 0.0646 | 0.2757 | 0.1459 | 0.4612 |

## 7. Comparative Interpretation

The descriptive results reveal several patterns in the BEED entropy features.

### 7.1 Healthy EEG Signals

Healthy Subjects exhibit the highest mean values in both entropy methods:

- Sample Entropy: 1.6032
- Fuzzy Entropy: 1.0592

This indicates that the healthy class has higher entropy values under the selected implementations and processing configuration.

### 7.2 Focal Seizure Signals

Focal Seizures exhibit intermediate mean entropy values:

- Sample Entropy: 1.0593
- Fuzzy Entropy: 0.5300

Both methods show lower mean values for this class than for Healthy Subjects.

### 7.3 Generalized Seizures and Seizure Events

Both classes exhibit comparatively lower mean entropy values.

For Sample Entropy, Seizure Events have a higher mean than Generalized Seizures. For Fuzzy Entropy, Generalized Seizures have a slightly higher mean than Seizure Events.

### 7.4 Overall Observation

Both methods show a similar broad pattern: Healthy Subjects have the highest mean entropy values, followed by Focal Seizures, while Generalized Seizures and Seizure Events have lower values.

However, the exact class ordering is not identical between the two methods.

These observations describe the feature distributions. They do not establish statistical significance, diagnostic capability, or classification performance.

## 8. Numerical Results Workbook

The complete numerical analysis is provided in:

[**Download BEED Entropy Numerical Results (.xlsx)**](./BEED_Entropy_Numerical_Results.xlsx)

The workbook contains three worksheets:

| Worksheet | Contents |
|---|---|
| Class Statistics | Class-wise descriptive statistics for both entropy methods |
| Sample Channel Means | Mean Sample Entropy values for all 16 channels |
| Fuzzy Channel Means | Mean Fuzzy Entropy values for all 16 channels |

The workbook provides the numerical values underlying the statistical summaries and channel-wise heatmaps.

## 9. Interpretation Considerations and Limitations

The results should be interpreted in the context of the experimental design.

1. **Observation structure:** Each class has 160 entropy observations, representing ten processed segments across 16 channels. These are not 160 independent subjects.
2. **Descriptive analysis:** The reported statistics summarize the extracted feature values and do not establish statistical significance.
3. **Parameter dependency:** Entropy values depend on embedding dimensions, tolerance settings, membership-function parameters, and signal segmentation.
4. **Methodological differences:** Sample Entropy and Fuzzy Entropy use different similarity mechanisms. Their numerical values should not be interpreted as directly equivalent measurements.
5. **Classification scope:** No classification accuracy or diagnostic performance is claimed because this analysis does not include a separately trained and evaluated classifier.
6. **Sampling configuration:** The 200 Hz sampling frequency is the configuration used in this processing implementation and should be distinguished from any original dataset acquisition specification.

## 10. Reproducibility and Implementation

The results were generated using MATLAB from previously extracted entropy feature matrices.

The analysis workflow includes:

1. Loading the class-wise Sample Entropy and Fuzzy Entropy Excel files.
2. Validating the dimensions of the feature matrices.
3. Calculating channel-wise mean entropy values.
4. Generating comparative line graphs.
5. Generating class-wise boxplots.
6. Generating annotated channel-wise heatmaps.
7. Calculating descriptive statistical measures.
8. Exporting the numerical results into a consolidated Excel workbook.

The analysis script does not recalculate the entropy features; it operates on the previously generated feature matrices.

### Related Project Resources

- [BEED MATLAB Code](../Code/README.md)
- [Main Project Repository](https://github.com/mr-hmxa/EEG-Entropy-Analysis)
- [Original BEED Dataset](https://doi.org/10.24432/C5K33B)

## 11. Dataset Attribution

The BEED dataset is available through the UCI Machine Learning Repository.

**Dataset:** BEED — Bangalore EEG Epilepsy Dataset  
**DOI:** [https://doi.org/10.24432/C5K33B](https://doi.org/10.24432/C5K33B)  
**License:** CC BY 4.0

Appropriate attribution must be maintained when using or redistributing the original dataset, in accordance with its license.

## 12. Research Context

This BEED analysis represents one part of a broader investigation applying Sample Entropy and Fuzzy Entropy to four different EEG datasets.

Each dataset is processed and analyzed independently to preserve its respective data organization, signal characteristics, and class structure.

The objective is to investigate the descriptive behavior of entropy-based EEG features across different datasets and provide a consistent framework for their analysis.

