# EEG Signal Complexity Analysis Using Sample Entropy and Fuzzy Entropy

## Research Project Overview

This project investigates EEG signal complexity through two entropy-based feature extraction techniques: **Sample Entropy (SampEn)** and **Fuzzy Entropy (FuzzyEn)**.

A common analytical framework is applied independently to four EEG datasets to investigate class-wise signal complexity patterns, channel-dependent variations, and the descriptive behavior of entropy-based features.

The project is implemented in MATLAB and includes dataset-specific processing scripts, entropy feature extraction, statistical analysis, and graphical visualization.

## Research Objectives

- Extract Sample Entropy and Fuzzy Entropy features from EEG signals.
- Apply a consistent analytical framework to four different EEG datasets.
- Investigate entropy variations across EEG classes and channels.
- Analyze feature distributions using descriptive statistics.
- Visualize class-wise and channel-wise entropy patterns.
- Document and organize experimental results independently for each dataset.

## Dataset Organization

The research framework covers four EEG datasets. Each dataset has its own processing scripts and results directory.

| Dataset | Description | Repository Status |
|---|---|---|
| BEED | Bangalore EEG Epilepsy Dataset | Analysis and results documented |
| Dataset 2 | Official dataset name to be added | Dataset-specific documentation pending |
| Dataset 3 | Official dataset name to be added | Dataset-specific documentation pending |
| Dataset 4 | Official dataset name to be added | Dataset-specific documentation pending |

### Dataset 1: BEED

**Bangalore EEG Epilepsy Dataset**

The original BEED dataset contains 8,000 instances, 16 EEG feature columns, and one target-label column. The data are organized into four classes, with 2,000 instances per class.

The BEED analysis includes:

- Class-wise EEG data preparation
- Sample Entropy feature extraction
- Fuzzy Entropy feature extraction
- Comparative entropy visualizations
- Channel-wise mean entropy heatmaps
- Descriptive statistical analysis

**Dataset source:** [UCI Machine Learning Repository](https://doi.org/10.24432/C5K33B)

**Experimental results:** [Explore BEED Results](Datasets/BEED/Results/README.md)

**MATLAB implementation:** [Explore BEED Code](Datasets/BEED/Code/README.md)

## Methodology

The analytical framework consists of the following stages:

1. Dataset acquisition and organization.
2. EEG class separation.
3. Channel-wise signal processing.
4. Signal segmentation.
5. Sample Entropy extraction.
6. Fuzzy Entropy extraction.
7. Descriptive statistical analysis.
8. Comparative graphical visualization.

Each dataset is processed independently according to its signal structure, sampling frequency, channel configuration, and class organization.

### Entropy-Based Feature Extraction

**Sample Entropy (SampEn)**

Evaluates the regularity of a time series by measuring the probability that similar patterns remain similar when their dimensions are extended.

**Fuzzy Entropy (FuzzyEn)**

Evaluates signal complexity through a continuous fuzzy similarity function, providing an alternative approach to template matching.

Both techniques are used to characterize EEG signal patterns and examine differences among the respective dataset classes.

## Results and Visualization

Each dataset has a separate results directory.

The planned results presentation includes:

| Analysis | Visualization |
|---|---|
| Sample Entropy | Comparative graph |
| Fuzzy Entropy | Comparative graph |
| Sample Entropy | Distribution boxplot |
| Fuzzy Entropy | Distribution boxplot |
| Sample Entropy | Channel-wise mean heatmap |
| Fuzzy Entropy | Channel-wise mean heatmap |

Numerical results include class-wise descriptive statistics and channel-wise mean entropy values.

The BEED results directory currently provides the completed visualizations and numerical summaries.

## Repository Structure

```text
EEG-Entropy-Analysis/
│
├── README.md
│
├── Common_Code/
│   ├── README.md
│   ├── SampleEntropy.m
│   └── fuzzyEntropy.m
│
├── Datasets/
│   │
│   ├── BEED/
│   │   ├── Code/
│   │   │   └── README.md
│   │   │
│   │   └── Results/
│   │       ├── README.md
│   │       ├── Sample_Entropy_Comparison.png
│   │       ├── Fuzzy_Entropy_Comparison.png
│   │       ├── Sample_Entropy_Boxplot.png
│   │       ├── Fuzzy_Entropy_Boxplot.png
│   │       ├── Sample_Entropy_Heatmap.png
│   │       ├── Fuzzy_Entropy_Heatmap.png
│   │       └── BEED_Entropy_Numerical_Results.xlsx
│   │
│   ├── Dataset_2/
│   │   ├── Code/
│   │   └── Results/
│   │
│   ├── Dataset_3/
│   │   ├── Code/
│   │   └── Results/
│   │
│   └── Dataset_4/
│       ├── Code/
│       └── Results/
│
└── References/
    └── Dataset_Sources.md
```

## Technologies and Tools

- MATLAB
- EEG Signal Processing
- Sample Entropy
- Fuzzy Entropy
- Statistical Analysis
- Data Visualization
- Excel-based Feature Storage

## Reproducibility and Research Considerations

The project maintains separate processing scripts and experimental results for each dataset.

The following information should be documented for reproducibility:

- Dataset source and licensing
- Sampling frequency
- EEG channel configuration
- Signal segmentation parameters
- Entropy embedding dimensions
- Similarity tolerance parameters
- Fuzzy membership function parameters
- Feature extraction procedures

Descriptive statistical results are not interpreted as classification accuracy or statistical significance. Segment-channel observations are not automatically considered independent subjects.

## Dataset Attribution

The BEED dataset is available from the UCI Machine Learning Repository.

**Dataset:** BEED — Bangalore EEG Epilepsy Dataset  
**DOI:** [10.24432/C5K33B](https://doi.org/10.24432/C5K33B)  
**License:** CC BY 4.0

Other datasets retain their respective original licensing and attribution requirements.

## Research Scope

This project focuses on EEG signal complexity analysis and entropy-based feature extraction across multiple datasets.

Potential extensions include statistical validation, feature selection, integration with machine learning models, and evaluation of cross-dataset generalization.

## Author

**Muhammad Hamza Khan**

B.S. Electronics | Gold Medalist

Research Interests: Artificial Intelligence, Deep Learning, Biomedical Signal Processing, EEG Analysis, and Intelligent Systems.

## Disclaimer

This repository is intended for academic research and educational purposes. Entropy-based features and their visualizations are not a standalone medical diagnostic system.
