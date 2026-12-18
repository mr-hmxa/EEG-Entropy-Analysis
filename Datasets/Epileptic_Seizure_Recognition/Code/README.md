# MATLAB Implementation

This directory contains the MATLAB scripts used for Sample Entropy and Fuzzy Entropy feature extraction and experimental results analysis of the Epileptic Seizure Recognition dataset.

## MATLAB Scripts

### 1. Epileptic_Seizure_Recognition_Entropy_Extraction.m

Processes all five EEG classes independently and extracts:

- Sample Entropy (SampEn)
- Fuzzy Entropy (FuzzyEn)

The extracted features are organized into two Excel workbooks, each containing five class-specific worksheets.

### 2. Epileptic_Seizure_Recognition_Results_Analysis.m

Analyzes the extracted entropy features and generates:

- Sample Entropy visualizations
- Fuzzy Entropy visualizations
- Class-wise descriptive statistics
- Consolidated numerical results

## Common Dependencies

The scripts use the following shared MATLAB functions:

- `SampleEntropy.m`
- `fuzzyEntropy.m`

These functions are maintained in the repository's `Common_Code` directory.

## Requirements

- MATLAB
- Original Epileptic Seizure Recognition CSV file
- Statistics and Machine Learning Toolbox for boxplot visualization

The original dataset and generated Excel workbooks must be placed in the appropriate MATLAB Current Folder before running the respective scripts.
