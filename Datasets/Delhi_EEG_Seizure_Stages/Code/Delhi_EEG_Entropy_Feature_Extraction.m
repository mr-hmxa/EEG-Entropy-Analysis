%% ================================================================
%  EEG SIGNAL COMPLEXITY ANALYSIS
%  SAMPLE ENTROPY AND FUZZY ENTROPY FEATURE EXTRACTION
%
%  DATASET:
%  Neurology & Sleep Centre, Hauz Khas, New Delhi
%
%  RESEARCH COLLABORATION:
%  Neurocomputing Laboratory, IIT Delhi
%
%  EEG RECORDING STAGES:
%  1. Pre-Ictal
%  2. Interictal
%  3. Ictal
%
%  DATASET SPECIFICATIONS:
%  - Number of Patients: 10
%  - Recordings per Stage: 50
%  - Total MAT-Files: 150
%  - Sampling Frequency: 200 Hz
%  - Samples per Recording: 1024
%  - Recording Duration: 5.12 seconds
%  - File Format: MATLAB MAT-Files
%  - Acquisition System: Grass Telefactor Comet AS40
%  - Electrode Placement: International 10-20 System
%
%  SIGNAL CHARACTERISTICS:
%  - Original Band-Pass Filtering: 0.5-70 Hz
%
%  ENTROPY METHODS:
%  - Sample Entropy (SampEn)
%  - Fuzzy Entropy (FuzzyEn)
%
%  ENTROPY PARAMETERS:
%  - Embedding Dimension (m): 2
%  - Tolerance (r): 0.2 x Standard Deviation
%  - Fuzzy Exponent (n): 2
%
%  PROCESSING APPROACH:
%  - Independent processing of each EEG stage
%  - Consistent entropy parameters across all stages
%  - Separate Sample and Fuzzy Entropy extraction
%
%  OUTPUT:
%  - Sample Entropy Excel Workbook
%  - Fuzzy Entropy Excel Workbook
%
%  NOTE:
%  Original EEG recordings are already band-pass filtered.
%  No additional filtering is applied in this implementation.
%% ================================================================
clear; clc; close all;

files = dir("*.mat");
subjects = {files.name};
fs = 200;       

for s = 1:length (subjects)
     disp(['Processing ', subjects{s}]);
     eeg1 = load (subjects {s});
     eeg = eeg1.ictal;
     r = 0.2 * std(eeg);
     fuzzy(s,1) = fuzzyEntropy (eeg, 2, r, 2);
     sample(s,1) = SampleEntropy (eeg,2,r);
end
 writematrix(fuzzy, 'Fuzzy during sezuire.xlsx');
   writematrix(sample, 'Sample during sezuire.xlsx');
  disp("All subjects processed successfully.");