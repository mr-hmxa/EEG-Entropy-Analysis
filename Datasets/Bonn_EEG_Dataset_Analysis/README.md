# Original Bonn EEG Dataset — Sample Entropy and Fuzzy Entropy Analysis

This project investigates EEG signal complexity across five recording conditions of the Original Bonn EEG Dataset using two nonlinear complexity measures: **Sample Entropy (SampEn)** and **Fuzzy Entropy (FuzzyEn)**.

The analysis involves EEG signal preprocessing, entropy-based feature extraction, descriptive statistical evaluation, and comparative visualization to characterize differences in signal complexity across healthy and epilepsy-related EEG conditions.

## 1. Dataset Overview

The Original Bonn EEG Dataset consists of five EEG recording sets (A–E), each containing 100 individual recordings of 4,096 samples.

The recordings represent healthy volunteer EEG activity, seizure-free EEG recordings from epilepsy patients, and epileptic seizure activity.

### Dataset Classification

| Set | File Prefix | Recording Condition | Recording Type |
|---|---|---|---|
| A | Z | Healthy volunteers — Eyes Open | Scalp EEG |
| B | O | Healthy volunteers — Eyes Closed | Scalp EEG |
| C | N | Epilepsy patients — Seizure-Free, Opposite to Epileptogenic Zone | Intracranial EEG |
| D | F | Epilepsy patients — Seizure-Free, Within Epileptogenic Zone | Intracranial EEG |
| E | S | Epileptic Seizure Activity | Intracranial EEG |

**Dataset Specifications**

| Parameter | Description |
|---|---|
| Dataset | Original Bonn EEG Dataset |
| Number of Recording Sets | 5 (A–E) |
| Recordings per Set | 100 |
| Total Recordings | 500 |
| Samples per Recording | 4,096 |
| Sampling Frequency | 173.61 Hz |
| Signal Type | EEG |

## 2. Research Methodology

The project follows a two-stage experimental workflow.

**Stage 1:** EEG preprocessing and entropy feature extraction.

**Stage 2:** Comparative statistical analysis and visualization of extracted entropy features.

### 2.1 EEG Signal Preprocessing

Each EEG recording is independently processed using the following configuration:

| Processing Parameter | Configuration |
|---|---|
| Sampling Frequency | 173.61 Hz |
| Lower Cutoff Frequency | 0.5 Hz |
| Upper Cutoff Frequency | 40 Hz |
| Filter Design | Butterworth Band-Pass |
| Prototype Filter Order | 4 |
| Resulting Band-Pass Filter Order | 8 |
| Filtering Method | Zero-phase filtering using `filtfilt()` |

The filtering procedure is applied before calculating the entropy features.

### 2.2 Entropy Feature Extraction

Two entropy-based methods are applied independently to each filtered EEG recording.

**Sample Entropy (SampEn)**

Sample Entropy evaluates the regularity and complexity of a time series by measuring the negative logarithm of the conditional probability that similar patterns remain similar when their dimensions increase.

**Fuzzy Entropy (FuzzyEn)**

Fuzzy Entropy evaluates signal complexity using fuzzy membership functions to quantify the similarity between embedded signal patterns.

#### Entropy Configuration

| Parameter | Sample Entropy | Fuzzy Entropy |
|---|---|---|
| Embedding Dimension (m) | 2 | 2 |
| Tolerance (r) | 0.2 × Standard Deviation | 0.2 × Standard Deviation |
| Fuzzy Exponent (n) | — | 2 |

The same tolerance convention and embedding dimension are maintained across both methods.

### 2.3 Feature Extraction Outputs

The extraction process produces two entropy feature files for each recording set:

- Sample Entropy values
- Fuzzy Entropy values

This produces a total of 1,000 entropy values per method across the five sets.

The individual intermediate feature workbooks are used in the experimental workflow but are not included in the repository.

## 3. Comparative Statistical Analysis

The extracted entropy values are evaluated independently for Sample Entropy and Fuzzy Entropy across all five EEG recording conditions.

The following descriptive statistical measures are calculated:

| Measure | Description |
|---|---|
| Mean | Average entropy value |
| Standard Deviation | Variability of entropy values |
| Median | Central observation |
| Q1 | First quartile |
| Q3 | Third quartile |
| IQR | Interquartile range |
| Minimum | Lowest observed entropy value |
| Maximum | Highest observed entropy value |
| Valid Values | Number of finite observations |
| Invalid Values | Number of non-finite observations |

### Statistical Analysis Results

The completed analysis successfully processed all 500 recordings for each entropy method.

All 100 recordings in each of the five sets produced finite Sample Entropy and Fuzzy Entropy values.

#### Sample Entropy

| EEG Condition | Mean | Standard Deviation |
|---|---:|---:|
| Healthy — Eyes Open | 0.85518 | 0.10692 |
| Healthy — Eyes Closed | 0.77565 | 0.08263 |
| Seizure-Free — Opposite Zone | 0.58622 | 0.08743 |
| Seizure-Free — Epileptogenic Zone | 0.53953 | 0.13663 |
| Seizure Activity | 0.48225 | 0.12803 |

#### Fuzzy Entropy

| EEG Condition | Mean | Standard Deviation |
|---|---:|---:|
| Healthy — Eyes Open | 0.45141 | 0.04559 |
| Healthy — Eyes Closed | 0.45196 | 0.02821 |
| Seizure-Free — Opposite Zone | 0.27910 | 0.05543 |
| Seizure-Free — Epileptogenic Zone | 0.26389 | 0.07957 |
| Seizure Activity | 0.28039 | 0.07229 |

These values represent descriptive statistical comparisons. They do not independently establish statistical significance or diagnostic performance.

## 4. Comparative Visualizations

Eight publication-quality figures are generated to examine entropy distributions and differences across the five EEG conditions.

### 4.1 Sample Entropy

**Sorted Entropy Comparison**

Compares the ascending-ranked Sample Entropy values across all five EEG conditions.

**Boxplot Comparison**

Illustrates the median, interquartile range, variability, and potential outliers.

**Distribution Analysis**

Examines the probability distributions of Sample Entropy across the recording conditions.

**Mean and Standard Deviation**

Provides a comparative representation of mean Sample Entropy and its variability.

### 4.2 Fuzzy Entropy

The same four visualization approaches are applied to Fuzzy Entropy to facilitate comparison with Sample Entropy.

All figures are available in the [`Results`](./Results/) directory.

## 5. Repository Organization

```text
Bonn_EEG_Dataset_Analysis/
│
├── README.md
│
├── Code/
│   ├── README.md
│   ├── Bonn_EEG_Entropy_Extraction.m
│   └── Bonn_EEG_Entropy_Results_Analysis.m
│
└── Results/
    ├── README.md
    ├── Bonn_EEG_Entropy_Statistical_Summary.xlsx
    │
    ├── SampleEntropy_Sorted_Comparison.png
    ├── SampleEntropy_Boxplot.png
    ├── SampleEntropy_Distribution.png
    ├── SampleEntropy_Mean_SD.png
    │
    ├── FuzzyEntropy_Sorted_Comparison.png
    ├── FuzzyEntropy_Boxplot.png
    ├── FuzzyEntropy_Distribution.png
    └── FuzzyEntropy_Mean_SD.png
```

## 6. MATLAB Implementation

The MATLAB implementation is organized into two scripts.

| Script | Purpose |
|---|---|
| `Bonn_EEG_Entropy_Extraction.m` | EEG preprocessing and Sample/Fuzzy Entropy feature extraction |
| `Bonn_EEG_Entropy_Results_Analysis.m` | Descriptive statistical analysis and comparative visualization |

The original entropy calculation functions are maintained separately in the repository's [`Common_Code`](../../Common_Code/) directory.

### Execution Workflow

**Step 1 — Feature Extraction**

Run `Bonn_EEG_Entropy_Extraction.m` separately for each recording set (A–E).

**Step 2 — Results Analysis**

Collect the ten generated entropy workbooks in one working directory and run `Bonn_EEG_Entropy_Results_Analysis.m`.

**Step 3 — Results Generation**

The analysis script generates the statistical summary workbook and eight comparative PNG figures.

### Software Requirements

- MATLAB
- MATLAB Signal Processing Toolbox
- `SampleEntropy.m`
- `fuzzyEntropy.m`

## 7. Research Considerations

This study provides a comparative characterization of EEG signal complexity using Sample Entropy and Fuzzy Entropy across five recording conditions.

The observed differences provide descriptive information about the distributions and variability of entropy features.

However, descriptive differences alone do not establish statistically significant group differences, clinical diagnostic capability, or generalization to independent populations. Such conclusions require appropriate inferential testing and independent validation.

The recording sets also represent different recording states, subjects, and acquisition types; these differences should be considered when interpreting the findings.

## 8. Dataset Reference

Andrzejak, R. G., Lehnertz, K., Rieke, C., Mormann, F., David, P., & Elger, C. E. (2001).

*Indications of nonlinear deterministic and finite-dimensional structures in time series of brain electrical activity: Dependence on recording region and brain state.*

Physical Review E, 64, 061907.

https://doi.org/10.1103/PhysRevE.64.061907

---

**Research Focus:** EEG Signal Processing · Nonlinear Signal Analysis · Sample Entropy · Fuzzy Entropy · Statistical Analysis · EEG Signal Complexity
