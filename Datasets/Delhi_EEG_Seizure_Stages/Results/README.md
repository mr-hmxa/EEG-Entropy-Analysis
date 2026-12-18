# Results and Statistical Analysis

This directory contains the statistical results and visualizations obtained from Sample Entropy and Fuzzy Entropy analysis of the Delhi EEG Seizure Stages dataset.

## 1. Statistical Summary

**File:** `Delhi_EEG_Entropy_Statistical_Summary.xlsx`

The workbook contains four worksheets:

- **Sample Entropy:** Descriptive statistics for Pre-Ictal, Interictal, and Ictal stages.
- **Fuzzy Entropy:** Descriptive statistics for the three seizure stages.
- **Recording-Level Data:** Individual entropy values for all recordings.
- **Methodology:** Analysis parameters and methodological information.

## 2. Sample Entropy Visualizations

| Figure | Description |
|---|---|
| `SampleEntropy_Sorted_Comparison.png` | Sorted entropy values across the three stages |
| `SampleEntropy_Boxplot.png` | Distribution and variability across stages |
| `SampleEntropy_Distribution.png` | Entropy value distributions |
| `SampleEntropy_Mean_SD.png` | Mean entropy with standard deviation |

## 3. Fuzzy Entropy Visualizations

| Figure | Description |
|---|---|
| `FuzzyEntropy_Sorted_Comparison.png` | Sorted entropy values across the three stages |
| `FuzzyEntropy_Boxplot.png` | Distribution and variability across stages |
| `FuzzyEntropy_Distribution.png` | Entropy value distributions |
| `FuzzyEntropy_Mean_SD.png` | Mean entropy with standard deviation |

## 4. Descriptive Results

Both entropy methods produced 50 valid values per seizure stage, giving 150 valid values for each method.

The observed mean entropy values were:

### Sample Entropy

| Stage | Mean ± SD |
|---|---:|
| Pre-Ictal | 0.55917 ± 0.12950 |
| Interictal | 0.74456 ± 0.13497 |
| Ictal | 0.45345 ± 0.07699 |

### Fuzzy Entropy

| Stage | Mean ± SD |
|---|---:|
| Pre-Ictal | 0.27851 ± 0.07828 |
| Interictal | 0.35981 ± 0.04504 |
| Ictal | 0.22867 ± 0.02968 |

For both methods, the Interictal stage exhibited the highest mean entropy, followed by Pre-Ictal and Ictal.

**Important:** These findings represent descriptive comparisons. They do not establish statistical significance or diagnostic performance.

## 5. Figure Specifications

- Format: PNG
- Resolution: 600 DPI
- Analysis: Descriptive statistical comparison
- MATLAB-generated visualizations

## 6. Reproducibility

The statistical workbook and figures were generated using the MATLAB results-analysis script available in the [`Code`](../Code/) directory.
