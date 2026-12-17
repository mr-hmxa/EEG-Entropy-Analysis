% =========================================================================
% BEED: EEG Signal Processing and Entropy Feature Extraction
%
% Dataset Information
% -------------------------------------------------------------------------
% Dataset Name    : BEED - Bangalore EEG Epilepsy Dataset
% Original File   : BEED_Data.csv
% Dataset Source  : UCI Machine Learning Repository
% DOI             : https://doi.org/10.24432/C5K33B
% Dataset License : CC BY 4.0
%
% Original Dataset Structure:
%   Total Instances       : 8,000
%   EEG Channels/Features : 16 (X1-X16)
%   Total Columns        : 17
%   Number of Classes    : 4
%   Class Distribution   : 2,000 instances per class
%
% Class Labels:
%   0 - Healthy Subjects
%   1 - Generalized Seizures
%   2 - Focal Seizures
%   3 - Seizure Events
%
% Dataset Preparation:
% -------------------------------------------------------------------------
% The original BEED_Data.csv file contains 8,000 instances.
% The records are organized according to their class labels:
%
%   Label 0 : First 2,000 instances
%   Label 1 : Next  2,000 instances
%   Label 2 : Next  2,000 instances
%   Label 3 : Last  2,000 instances
%
% NOTE: The original dataset is separated into four class-wise Excel files.
%       The target label column is excluded from the EEG feature matrices.
%
%       Each class-wise Excel file contains:
%       Rows    : 2,000
%       Columns : 16 EEG channels
%
% Signal Processing Configuration:
% -------------------------------------------------------------------------
% Sampling Frequency : 200 Hz (implementation configuration)
% Segment Length     : 200 Samples
% Segment Duration   : 1 Second
% Segments/Channel   : 10
%
% Entropy Feature Extraction:
% -------------------------------------------------------------------------
% 1. Sample Entropy (SampEn)
% 2. Fuzzy Entropy (FuzzyEn)
%
% Both entropy methods are independently applied to the 16 EEG channels
% using consecutive 200-sample segments.
%
% Expected Feature Matrix per Class:
%   10 Segments x 16 EEG Channels
%
% Expected Output:
%   - Class-wise Sample Entropy feature matrices
%   - Class-wise Fuzzy Entropy feature matrices
%   - Numerical results for subsequent statistical analysis
%   - Visualizations of the extracted entropy features
%
% =========================================================================
clc; clear; close all;
disp("Starting...");
eeg = readmatrix("Entre Seperate Class from BEED Dataset");

for i = 1:width (eeg)
    set = eeg (:,i);
    disp(i);
    x = 1;
    y = 200;
    for j = 1:10
        distribute = set (x:y,1);
        r = 0.2 * std(distribute);
        fuzzy(j,i) = fuzzyEntropy (distribute, 2, r, 2);
        Sample_Ent(j,i) = SampleEntropy (distribute, 2,r);
        x = x + 200;
        y = y + 20;
    end
end
 writematrix(Sample_Ent, 'Sample of Generalized Seizure event.xlsx');
 writematrix(fuzzy, 'Fuzzy of Generalized Seizure event.xlsx');
disp("All subjects processed successfully.");