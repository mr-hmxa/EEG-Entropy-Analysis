# MATLAB Code — Original Bonn EEG Dataset

This directory contains MATLAB scripts for EEG signal preprocessing, Sample Entropy and Fuzzy Entropy feature extraction, and comparative statistical analysis of the **Original Bonn EEG Dataset (Sets A–E)**.

The implementation follows a two-stage workflow: entropy feature extraction is performed separately for each EEG set, followed by comparative analysis across all five sets.

## 1. Code Organization

| MATLAB Script | Description |
|---|---|
| `Bonn_EEG_Entropy_Extraction.m` | Preprocesses EEG recordings and extracts Sample Entropy and Fuzzy Entropy features. |
| `Bonn_EEG_Entropy_Results_Analysis.m` | Performs descriptive statistical analysis and generates comparative publication-quality figures. |

The entropy calculation functions are maintained separately in the repository's `Common_Code` directory.

## 2. Dataset Classification

The original Bonn EEG dataset consists of five recording sets:

| Set | File Prefix | EEG Condition |
|---|---|---|
| A | Z | Healthy volunteers — Eyes Open |
| B | O | Healthy volunteers — Eyes Closed |
| C | N | Epilepsy patients — Seizure-Free, Opposite to Epileptogenic Zone |
| D | F | Epilepsy patients — Seizure-Free, Within Epileptogenic Zone |
| E | S | Epileptic Seizure Activity |

Each set contains 100 EEG recordings, with 4,096 samples per recording.

## 3. EEG Preprocessing and Entropy Feature Extraction

**Script:** `Bonn_EEG_Entropy_Extraction.m`

This script processes the individual EEG recordings contained in a selected Bonn dataset set.

### Processing Workflow

1. Reads individual EEG text files from the current working directory.
2. Applies fourth-order Butterworth prototype band-pass filtering.
3. Uses a frequency range of 0.5–40 Hz.
4. Applies zero-phase filtering using MATLAB's `filtfilt()` function.
5. Calculates Sample Entropy and Fuzzy Entropy for each filtered recording.
6. Exports the resulting entropy values into separate Excel workbooks.

### Signal Processing Parameters

| Parameter | Configuration |
|---|---|
| Sampling Frequency | 173.61 Hz |
| Samples per Recording | 4,096 |
| Lower Cutoff Frequency | 0.5 Hz |
| Upper Cutoff Frequency | 40 Hz |
| Butterworth Prototype Order | 4 |
| Resulting Band-Pass Filter Order | 8 |
| Filtering Method | Zero-phase filtering (`filtfilt`) |

### Entropy Parameters

| Parameter | Value |
|---|---|
| Embedding Dimension (m) | 2 |
| Tolerance (r) | 0.2 × Standard Deviation |
| Fuzzy Entropy Exponent (n) | 2 |

The same entropy parameters are maintained across all five sets to support consistent feature extraction.

### Feature Extraction Output

For each set, two Excel workbooks are generated:

- `Sample (Z) with filter.xlsx`
- `Fuzzy (Z) with filter.xlsx`

The same naming convention applies to sets O, N, F, and S.

Consequently, the complete feature extraction stage produces ten Excel workbooks containing Sample Entropy and Fuzzy Entropy values for the five EEG conditions.

## 4. Comparative Statistical Analysis

**Script:** `Bonn_EEG_Entropy_Results_Analysis.m`

This script loads the ten previously generated entropy workbooks and performs comparative analysis across all five Bonn EEG sets.

Entropy calculations are not repeated during this stage.

### 4.1 Descriptive Statistical Analysis

The following statistical measures are calculated separately for Sample Entropy and Fuzzy Entropy:

| Statistical Measure | Description |
|---|---|
| Total Values | Total number of extracted entropy values |
| Valid Values | Number of finite entropy values |
| Invalid Values | Number of non-finite values |
| Mean | Average entropy value |
| Standard Deviation | Variability of entropy values |
| Median | Middle value of the distribution |
| Q1 | First quartile |
| Q3 | Third quartile |
| IQR | Interquartile range (Q3 − Q1) |
| Minimum | Lowest observed value |
| Maximum | Highest observed value |

### 4.2 Comparative Visualization

Four types of visualizations are generated independently for each entropy method.

**Sample Entropy:**
- Sorted Entropy Comparison
- Boxplot Comparison
- Distribution Analysis
- Mean ± Standard Deviation

**Fuzzy Entropy:**
- Sorted Entropy Comparison
- Boxplot Comparison
- Distribution Analysis
- Mean ± Standard Deviation

The sorted comparison plots display entropy values in ascending order to facilitate comparison of their distributions across the five EEG conditions.

All figures are exported in high-resolution PNG format at 600 DPI.

## 5. Statistical and Visualization Outputs

The analysis script creates the following output directory:

```text
Bonn_EEG_Publication_Results/
│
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

### Statistical Workbook

`Bonn_EEG_Entropy_Statistical_Summary.xlsx` contains four worksheets:

| Worksheet | Contents |
|---|---|
| Sample Entropy | Descriptive statistical summary for Sets A–E |
| Fuzzy Entropy | Descriptive statistical summary for Sets A–E |
| Recording-Level Data | Individual Sample Entropy and Fuzzy Entropy values, with set identification |
| Methodology | Dataset and signal-processing configuration |

### Figure Export Configuration

| Property | Setting |
|---|---|
| Image Format | PNG |
| Resolution | 600 DPI |
| Font | Times New Roman |
| Figure Background | White |
| Visualization Methods | Four per entropy method |

## 6. Execution Instructions

### Stage 1 — Entropy Feature Extraction

1. Obtain the original Bonn EEG recordings for sets A–E.
2. Organize each set's 100 text recordings in its respective working directory.
3. Make sure `SampleEntropy.m` and `fuzzyEntropy.m` from `Common_Code` are accessible through the MATLAB path.
4. Place `Bonn_EEG_Entropy_Extraction.m` in the working directory.
5. Run the same extraction script separately for each set.
6. Preserve the resulting Sample Entropy and Fuzzy Entropy workbooks.

### Stage 2 — Comparative Results Analysis

1. Collect all ten entropy-result Excel workbooks in one working directory.
2. Place `Bonn_EEG_Entropy_Results_Analysis.m` in the same directory.
3. Ensure that the Excel filenames match those specified in the script.
4. Execute the analysis script.
5. The statistical workbook and eight PNG figures will be generated automatically in the `Bonn_EEG_Publication_Results` directory.

## 7. Software Requirements

- MATLAB
- MATLAB Signal Processing Toolbox for `butter()` and `filtfilt()`
- `SampleEntropy.m` and `fuzzyEntropy.m` from the repository's `Common_Code` directory
- MATLAB functions for reading and exporting Excel files, tables, and figures

## 8. Important Research Considerations

- The same preprocessing and entropy parameter configuration is intended to be used across all five sets.
- The sorted comparison plots represent ascending entropy-value ranks, not the original temporal sequence of EEG recordings.
- Descriptive statistical comparisons do not establish statistical significance or diagnostic performance.
- Inferential statistical testing requires consideration of the dataset's experimental structure and the independence of observations.
- The generated results should be interpreted in the context of the original Bonn EEG recording conditions.

---

**Research Focus:** EEG Signal Processing · Sample Entropy · Fuzzy Entropy · Statistical Analysis · Comparative EEG Feature Characterization
