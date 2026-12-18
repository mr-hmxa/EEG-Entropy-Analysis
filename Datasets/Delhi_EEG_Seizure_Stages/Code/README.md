# MATLAB Code

This directory contains the MATLAB scripts used for entropy feature extraction and results analysis of the Delhi EEG Seizure Stages dataset.

## 1. Entropy Feature Extraction

**Script:** `Delhi_EEG_Entropy_Feature_Extraction.m`

This script performs Sample Entropy and Fuzzy Entropy feature extraction from the EEG recordings belonging to the three seizure stages:

- Pre-Ictal
- Interictal
- Ictal

### Processing Configuration

| Parameter | Value |
|---|---:|
| Sampling frequency | 200 Hz |
| Samples per recording | 1024 |
| Recording duration | 5.12 seconds |
| Number of recordings per stage | 50 |
| Total recordings | 150 |
| Embedding dimension (m) | 2 |
| Tolerance (r) | 0.2 × standard deviation |
| Fuzzy exponent (n) | 2 |

The EEG recordings are processed separately for each stage. The script extracts one Sample Entropy and one Fuzzy Entropy value from each recording.

### Generated Feature Files

The extraction process generates six Excel files:

- `Sample Preictal.xlsx`
- `Sample Interictal.xlsx`
- `Sample Ictal.xlsx`
- `Fuzzy Preictal.xlsx`
- `Fuzzy Interictal.xlsx`
- `Fuzzy Ictal.xlsx`

Each file contains 50 entropy values corresponding to the recordings of its respective stage.

## 2. Entropy Results Analysis

**Script:** `Delhi_EEG_Entropy_Results_Analysis.m`

This script reads the extracted entropy feature files and performs descriptive statistical analysis across the three seizure stages.

### Statistical Analysis

The analysis includes:

- Mean
- Standard deviation
- Minimum and maximum values
- Median
- Interquartile range
- Valid and invalid value counts

### Generated Visualizations

For both Sample Entropy and Fuzzy Entropy, the script generates:

1. Sorted Comparison Plot
2. Boxplot
3. Distribution Plot
4. Mean ± Standard Deviation Plot

All figures are exported as high-resolution PNG images at 600 DPI.

### Statistical Summary

The script generates:

`Delhi_EEG_Entropy_Statistical_Summary.xlsx`

The workbook contains the statistical summaries, recording-level entropy data, and methodology information.

## 3. Shared Functions

The MATLAB scripts use the common entropy functions available in the repository's [`Common_Code`](../../Common_Code/) directory:

- `SampleEntropy.m`
- `fuzzyEntropy.m`

Ensure that these functions are available in the MATLAB path before running the scripts.

## 4. Execution Order

1. Arrange the EEG MAT-files according to their respective seizure-stage folders.
2. Run the entropy feature extraction script for the recordings of each stage, using the corresponding signal variable.
3. Confirm that all six feature Excel files have been generated.
4. Run `Delhi_EEG_Entropy_Results_Analysis.m` to generate the statistical workbook and figures.

**Note:** The feature extraction process must use the correct EEG signal variable for each stage because the MAT-file variable names may differ.
