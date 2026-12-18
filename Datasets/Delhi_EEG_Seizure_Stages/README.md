# Delhi EEG Seizure Stages — Sample Entropy and Fuzzy Entropy Analysis

This project investigates EEG signal complexity across three seizure-related recording stages: Pre-Ictal, Interictal, and Ictal.

Sample Entropy (SampEn) and Fuzzy Entropy (FuzzyEn) are used to extract and comparatively analyze nonlinear EEG signal complexity features.

The dataset consists of segmented EEG time-series recordings collected from epilepsy patients at the Neurology & Sleep Centre, Hauz Khas, New Delhi, in collaboration with the Neurocomputing Laboratory, IIT Delhi.

## 1. Dataset Overview

| Parameter | Description |
|---|---|
| Data Collection Centre | Neurology & Sleep Centre, Hauz Khas, New Delhi |
| Research Collaboration | Neurocomputing Laboratory, IIT Delhi |
| Number of Patients | 10 |
| Recording Stages | Pre-Ictal, Interictal, Ictal |
| MAT-files per Stage | 50 |
| Total MAT-files | 150 |
| Sampling Frequency | 200 Hz |
| Samples per Recording | 1,024 |
| Recording Duration | 5.12 seconds |
| File Format | MATLAB MAT-files |
| Acquisition System | Grass Telefactor Comet AS40 |
| Electrode Placement | International 10–20 System |
| Original Signal Filtering | 0.5–70 Hz |

The available recordings are organized into three separate folders corresponding to their seizure-related stages.

## 2. EEG Recording Stages

### Pre-Ictal
EEG recordings representing the period preceding seizure activity.

### Interictal
EEG recordings representing the period between seizure episodes.

### Ictal
EEG recordings representing seizure activity.

Each stage contains 50 MAT-files, with 1,024 samples per recording.

## 3. Research Methodology

The project follows two main stages:

1. EEG entropy feature extraction.
2. Comparative statistical analysis and visualization.

### 3.1 Entropy Feature Extraction

Two nonlinear signal complexity measures are extracted from the EEG recordings.

**Sample Entropy (SampEn)**

Measures the regularity and complexity of EEG time-series signals by evaluating the likelihood that similar patterns remain similar as the embedding dimension increases.

**Fuzzy Entropy (FuzzyEn)**

Measures EEG signal complexity using fuzzy similarity functions to quantify the similarity between embedded signal patterns.

### 3.2 Entropy Configuration

| Parameter | Configuration |
|---|---|
| Sampling Frequency | 200 Hz |
| Samples per Recording | 1,024 |
| Embedding Dimension (m) | 2 |
| Tolerance (r) | 0.2 × Standard Deviation |
| Fuzzy Exponent (n) | 2 |

The same extraction methodology and entropy parameter configuration are intended for all three EEG stages.

### 3.3 Signal Preprocessing

According to the dataset description, the original EEG recordings were filtered within the 0.5–70 Hz frequency range.

The current feature extraction implementation uses these recordings without additional filtering.

## 4. Comparative Statistical Analysis

Descriptive statistical analysis is performed independently for Sample Entropy and Fuzzy Entropy across the three EEG recording stages.

The statistical measures include:

- Number of total, valid, and invalid observations
- Mean and standard deviation
- Median
- First quartile (Q1) and third quartile (Q3)
- Interquartile range (IQR)
- Minimum and maximum values

### Comparative Visualizations

Four visualization methods are generated independently for each entropy measure.

**Sample Entropy**
- Sorted Entropy Comparison
- Boxplot Comparison
- Distribution Analysis
- Mean ± Standard Deviation

**Fuzzy Entropy**
- Sorted Entropy Comparison
- Boxplot Comparison
- Distribution Analysis
- Mean ± Standard Deviation

All comparative figures are exported in PNG format at 600 DPI.

## 5. Research Implementation

The MATLAB implementation includes two main scripts:

| Script | Description |
|---|---|
| `Delhi_EEG_Entropy_Feature_Extraction.m` | EEG entropy feature extraction across the three recording stages |
| `Delhi_EEG_Entropy_Results_Analysis.m` | Descriptive statistical analysis and comparative visualization |

The entropy calculation functions are maintained separately in the repository's `Common_Code` directory.

## 6. Repository Organization

```text
Delhi_EEG_Seizure_Stages/
│
├── README.md
│
├── Code/
│   ├── README.md
│   ├── Delhi_EEG_Entropy_Feature_Extraction.m
│   └── Delhi_EEG_Entropy_Results_Analysis.m
│
└── Results/
    ├── README.md
    ├── Delhi_EEG_Entropy_Statistical_Summary.xlsx
    │
    ├── Sample Entropy Figures
    └── Fuzzy Entropy Figures
```

## 7. Research Considerations

The analysis provides descriptive comparisons of EEG signal complexity across Pre-Ictal, Interictal, and Ictal recording stages.

The observed differences in entropy distributions should not independently be interpreted as statistically significant findings or evidence of seizure prediction performance.

The dataset includes recordings from 10 patients. Multiple recordings should not automatically be treated as independent patient observations. Patient-level identifiers and recording relationships should be considered when designing inferential statistical analyses.

## 8. Dataset References

The dataset provider requests citation of the original dataset webpage and the associated research publications when publishing results based on these EEG recordings.

The associated research references are listed below.

1. Swami, P., Gandhi, T., Panigrahi, B. K., Tripathi, M., & Anand, S. (2016). A novel robust diagnostic model to detect seizures in electroencephalography. *Expert Systems with Applications, 56*, 116–130. https://doi.org/10.1016/j.eswa.2016.02.040

2. Swami, P., Gandhi, T., Panigrahi, B. K., Bhatia, M., Santhosh, J., & Anand, S. (2016). A comparative account of modelling seizure detection system using wavelet techniques. *Systems Science: Operations & Logistics*. https://doi.org/10.1080/23302674.2015.1116637

3. Swami, P., Gandhi, T., Panigrahi, B. K., Bhatia, M., & Anand, S. (2016). Detection and cortical localization of ictal signatures using electroencephalogram signals. *INCF Proceedings of World Congress on Neuroinformatics*. https://doi.org/10.3389/conf.fninf.2016.20.00013

4. Swami, P., Gandhi, T., Panigrahi, B. K., Bhatia, M., & Anand, S. (2016). Locating ictal activities over human scalp with automated detection using EEG signals. *IEEE International Conference on Signal Processing and Integrated Networks*. https://doi.org/10.1109/SPIN.2016.7566767

5. Swami, P., Gandhi, T., Panigrahi, B. K., Bhatia, M., & Anand, S. (2015). Detection of ictal patterns in electroencephalogram signals using 3D phase trajectories. *IEEE Annual India International Conference*. https://doi.org/10.1109/INDICON.2015.7443540

6. Gandhi, T., Chakraborty, P., Roy, G. G., & Panigrahi, B. K. (2012). Discrete harmony search based expert model for epileptic seizure detection in electroencephalography. *Expert Systems with Applications, 39*, 4055–4062. https://doi.org/10.1016/j.eswa.2011.09.093

7. Gandhi, T., Panigrahi, B. K., & Anand, S. (2011). A comparative study of wavelet families for EEG signal classification. *Neurocomputing, 74*, 3051–3057. https://doi.org/10.1016/j.neucom.2011.04.029

8. Gandhi, T., Panigrahi, B. K., Bhatia, M., & Anand, S. (2010). Expert model for detection of epileptic activity in EEG signature. *Expert Systems with Applications, 37*, 3513–3520. https://doi.org/10.1016/j.eswa.2009.10.036

---

**Research Focus:** EEG Signal Processing · Biomedical Signal Analysis · Sample Entropy · Fuzzy Entropy · Seizure-Stage Characterization
