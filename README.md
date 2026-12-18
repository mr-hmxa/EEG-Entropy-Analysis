# Multi-Dataset EEG Entropy Analysis

### A Comparative Investigation of Sample Entropy and Fuzzy Entropy for EEG Signal Complexity Characterization

This repository presents a multi-dataset investigation of EEG signal complexity using two nonlinear time-series measures: **Sample Entropy (SampEn)** and **Fuzzy Entropy (FuzzyEn)**.

The study examines entropy-based features across four EEG datasets representing different recording conditions, neurological categories, seizure types, and temporal seizure stages. Its primary objective is to investigate how these entropy measures characterize EEG signal variations and whether the observed patterns remain consistent across different datasets and experimental settings.

---

## 1. Research Motivation

Electroencephalography (EEG) signals exhibit complex and time-varying patterns associated with brain activity. Quantifying their irregularity and complexity can provide useful information for investigating differences between physiological and pathological recording conditions.

Sample Entropy and Fuzzy Entropy are nonlinear measures that quantify aspects of signal pattern irregularity. Although both methods are designed to characterize time-series complexity, they use different approaches to evaluate pattern similarity.

However, entropy values obtained from one dataset do not necessarily represent universal patterns across other datasets. Differences in recording conditions, patient populations, signal characteristics, segmentation, and preprocessing may influence the extracted features.

This research therefore investigates Sample Entropy and Fuzzy Entropy across four EEG datasets to explore:

- How entropy values vary across different EEG conditions.
- Whether both entropy measures reveal similar or different patterns.
- How entropy features behave across different seizure categories and temporal stages.
- Why dataset-specific characteristics should be considered when interpreting EEG complexity measurements.

## 2. Research Objectives

The main objectives are:

1. Implement Sample Entropy and Fuzzy Entropy for EEG time-series feature extraction.
2. Investigate entropy-based variations across multiple EEG datasets.
3. Compare healthy, epilepsy-related, and different seizure-stage recordings where supported by the dataset labels.
4. Examine the consistency and differences between Sample Entropy and Fuzzy Entropy.
5. Generate descriptive statistical summaries and publication-quality visualizations.
6. Identify methodological considerations and future research directions for robust EEG complexity analysis.

## 3. Datasets Investigated

Four EEG datasets are included in this repository.

### Dataset 1 — BEED

**Focus:** Multichannel EEG and seizure-category analysis.

This dataset provides EEG recordings from healthy and seizure-related categories. The analysis explores four categories:

- Healthy
- Generalized Seizures
- Focal Seizures
- Seizure Events

The dataset contains 16 EEG channels and was investigated using segmented recordings.

**Research perspective:** Exploring how entropy-based features vary across EEG channels and different seizure categories.

[Explore BEED Analysis](Datasets/BEED/)

### Dataset 2 — Epileptic Seizure Recognition

**Focus:** Entropy variation across five neurological and recording conditions.

The dataset contains five labeled categories:

1. Seizure Activity
2. Tumor-Affected Region
3. Tumor Patient – Healthy Brain Region
4. Healthy Volunteers – Eyes Closed
5. Healthy Volunteers – Eyes Open

Both entropy measures were extracted for the five categories, producing 2,300 valid values per category for each method.

**Observed descriptive pattern:** Both entropy methods showed the same ordering of category means, from lower to higher:

Seizure Activity → Tumor-Affected Region → Tumor Patient's Healthy Brain Region → Healthy Eyes Closed → Healthy Eyes Open.

**Research perspective:** Investigating entropy variations across different neurological and recording conditions.

**Dataset note:** This is a repackaged and restructured version of the Bonn EEG recordings, not an independent original EEG acquisition.

[Explore Epileptic Seizure Recognition Analysis](Datasets/Epileptic_Seizure_Recognition/)

### Dataset 3 — Original Bonn EEG Dataset

**Focus:** Healthy, seizure-free, and seizure-activity conditions.

The original Bonn EEG dataset consists of five recording sets:

| Set | Recording condition |
|---|---|
| Z | Healthy volunteers – Eyes Open |
| O | Healthy volunteers – Eyes Closed |
| N | Seizure-free – Opposite Epileptogenic Zone |
| F | Seizure-free – Within Epileptogenic Zone |
| S | Seizure Activity |

Each set contains 100 recordings, with 4,096 samples per recording and a sampling frequency of 173.61 Hz.

**Observed descriptive findings:**

Sample Entropy showed a decreasing mean from healthy eyes-open recordings towards seizure activity.

Fuzzy Entropy also showed lower mean values in epilepsy-related recordings compared with healthy recordings, although its ordering was not identical to Sample Entropy.

**Research perspective:** Investigating how entropy-based complexity measurements vary across healthy, seizure-free, and ictal EEG conditions.

[Explore Original Bonn EEG Analysis](Datasets/Bonn_EEG_Dataset_Analysis/)

### Dataset 4 — Delhi EEG Seizure Stages

**Focus:** Temporal seizure-stage analysis.

This dataset contains EEG recordings from 10 epilepsy patients, organized into three seizure stages:

- Pre-Ictal
- Interictal
- Ictal

Each stage contains 50 recordings, with 1,024 samples per recording and a sampling frequency of 200 Hz.

**Observed descriptive findings:**

Both Sample Entropy and Fuzzy Entropy showed the same ordering of mean values:

**Interictal > Pre-Ictal > Ictal**

This provides an initial descriptive observation of entropy variation across the three temporal seizure stages.

**Research perspective:** Investigating whether entropy-based features capture differences between pre-ictal, interictal, and ictal EEG recordings.

[Explore Delhi EEG Seizure Stages Analysis](Datasets/Delhi_EEG_Seizure_Stages/)

---

## 4. Methodology

The study follows a common entropy-based feature extraction and descriptive analysis workflow.

### 4.1 Entropy Feature Extraction

Two nonlinear entropy measures are investigated:

**Sample Entropy (SampEn)**

Estimates the negative logarithm of the conditional probability that similar patterns remain similar when their length increases.

**Fuzzy Entropy (FuzzyEn)**

Uses fuzzy membership functions to evaluate pattern similarity and quantify time-series irregularity.

### 4.2 Common Parameter Configuration

The intended common parameter convention is:

| Parameter | Value |
|---|---:|
| Embedding dimension (m) | 2 |
| Tolerance (r) | 0.2 × signal standard deviation |
| Fuzzy exponent (n) | 2 |

Sampling frequencies, recording lengths, segmentation, and dataset-specific preprocessing follow the characteristics of each dataset.

### 4.3 Statistical Analysis

The extracted entropy values are investigated through descriptive statistics, including:

- Mean
- Standard deviation
- Median
- Minimum and maximum
- Interquartile range
- Valid and invalid observation counts

### 4.4 Visualization

The analysis generates the following visualizations for both entropy measures:

- Sorted comparison plots
- Boxplots
- Distribution plots
- Mean ± standard deviation plots

The figures are exported in PNG format at 600 DPI.

---

## 5. Overall Research Observations

The four datasets provide complementary perspectives on EEG signal complexity.

| Dataset | Main investigation |
|---|---|
| BEED | Multichannel EEG and seizure categories |
| Epileptic Seizure Recognition | Five neurological and recording conditions |
| Original Bonn EEG | Healthy, seizure-free, and ictal conditions |
| Delhi EEG | Pre-ictal, interictal, and ictal stages |

Several observations emerge from the descriptive analyses:

1. Entropy measures capture variations across different EEG recording conditions and categories.
2. Sample Entropy and Fuzzy Entropy can show similar overall patterns, but their numerical values and category ordering are not always identical.
3. The Original Bonn and Delhi datasets both show lower mean entropy during ictal recordings than in their respective non-ictal comparison conditions.
4. The Delhi dataset shows an intermediate mean entropy in the pre-ictal stage, between interictal and ictal recordings.
5. Entropy patterns should be interpreted in the context of the dataset, recording protocol, preprocessing, and parameter configuration.

### Central Research Insight

**EEG entropy patterns are dataset- and condition-dependent.**

The observations suggest that entropy-based features may provide useful representations of EEG signal complexity, but their behavior should be investigated across different datasets rather than assumed to be universally consistent.

These findings motivate further research into cross-dataset validation, robustness, and generalization of entropy-based EEG features.

---

## 6. Repository Structure

```text
EEG-Entropy-Analysis/
│
├── Common_Code/
│   ├── SampleEntropy.m
│   └── fuzzyEntropy.m
│
└── Datasets/
    ├── BEED/
    │
    ├── Epileptic_Seizure_Recognition/
    │
    ├── Bonn_EEG_Dataset_Analysis/
    │
    └── Delhi_EEG_Seizure_Stages/
```

Each dataset directory contains its corresponding analysis documentation, MATLAB scripts, statistical results, and visualizations.

## 7. Tools and Technologies

- MATLAB
- MATLAB Signal Processing and numerical computing functions
- Sample Entropy
- Fuzzy Entropy
- Statistical analysis
- Scientific visualization
- Excel workbooks
- PNG figures (600 DPI)

## 8. Research Limitations

The current work is an exploratory, descriptive investigation.

The following limitations should be considered:

- Statistical significance testing has not yet been performed across all datasets.
- The datasets differ in recording protocols, sample lengths, sampling frequencies, and category definitions.
- The analyses do not establish cross-dataset generalization.
- The extracted entropy features have not been validated as standalone seizure predictors.
- Clinical diagnostic performance and pre-ictal seizure prediction have not been established.
- Entropy implementation and parameter consistency must be verified before drawing final cross-dataset conclusions.

Consequently, observed differences should not be interpreted as proof of clinical significance or universal EEG biomarkers.

## 9. Future Research Directions

This work provides a foundation for several further investigations:

1. **Cross-Dataset Validation:** Evaluate whether entropy-based features maintain consistent behavior across independently acquired EEG datasets.
2. **Statistical Validation:** Apply suitable inferential statistical tests and effect-size analysis.
3. **Robust Feature Engineering:** Investigate the sensitivity of entropy measures to noise, preprocessing, segmentation, and parameter selection.
4. **Multichannel Analysis:** Explore channel-wise and spatial variations in EEG complexity.
5. **Machine Learning Integration:** Investigate whether entropy features can contribute to reliable EEG classification systems.
6. **Generalization:** Examine the influence of patient, device, and recording-protocol differences on feature distributions.

---

## 10. Reproducibility and Data Availability

MATLAB implementations and dataset-specific analysis scripts are organized within their respective directories.

The common entropy functions are provided in `Common_Code/` to support consistent implementation across the repository.

Please consult each dataset's README for its source, availability conditions, methodology, and citation requirements.

Original datasets are not necessarily redistributed through this repository. Users should obtain them from their respective sources and comply with the original data-use conditions.

## 11. Citation and Acknowledgements

Please cite the original dataset publications and source materials associated with each dataset when using or extending this work.

Dataset-specific references and acknowledgements are documented in the corresponding dataset directories.

## 12. Author

**Muhammad Hamza Khan**

B.S. Electronics | Gold Medalist

University of Peshawar

Research Interests: Deep Learning, Signal Processing, EEG Analysis, Nonlinear Time-Series Analysis, and Intelligent Systems.

- GitHub: https://github.com/mr-hmxa
- Research Portfolio: https://mr-hmxa.github.io/

---

**Note:** This repository documents an ongoing research investigation into entropy-based EEG signal complexity analysis. Its findings are exploratory and intended to support further methodological and experimental research.
