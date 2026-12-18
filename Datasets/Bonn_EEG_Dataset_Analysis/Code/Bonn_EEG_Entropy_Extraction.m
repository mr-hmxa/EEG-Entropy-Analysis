%% ============================================================
%  EEG SIGNAL PREPROCESSING AND ENTROPY FEATURE EXTRACTION
%  Original Bonn EEG Dataset (Sets A–E)
%
%  Purpose:
%  Preprocessing of EEG recordings and extraction of
%  Sample Entropy and Fuzzy Entropy features.
%
%  Dataset:
%  Original Bonn EEG Dataset – Sets A, B, C, D and E
%
%  Processing Approach:
%  - Individual processing of each dataset set
%  - Fourth-order Butterworth band-pass filtering
%  - Frequency range: 0.5–40 Hz
%  - Zero-phase filtering using filtfilt()
%
%  Entropy Parameters:
%  - Embedding dimension (m): 2
%  - Tolerance (r): 0.2 × standard deviation
%  - Fuzzy exponent (n): 2
%
%  Sampling Frequency: 173.61 Hz
%  Samples per Recording: 4096
%
%  Required MATLAB Functions:
%  - SampleEntropy.m
%  - fuzzyEntropy.m
%
%  Required Toolbox:
%  - MATLAB Signal Processing Toolbox
%
%  Execution:
%  Run the same script separately inside each set's
%  recording directory.
%
%  Output:
%  Sample Entropy and Fuzzy Entropy values for each
%  individual EEG recording
%  - Fuzzy.xlsx
%  - Sample.xlsx
%% ============================================================
clear; clc; close all;

files = dir("*.txt"); % Individual processing of each dataset class
subjects = {files.name};
fs = 173.61;  % Sampling frequency (Hz)

% Design a band-pass filter: 0.5 - 40 Hz
low_cutoff = 0.5; 
high_cutoff = 40;
order = 4;   % 4th order filter is usually enough

[b,a] = butter(order, [low_cutoff high_cutoff]/(fs/2), 'bandpass');

for s = 1:length (subjects)
     disp(['Processing ', subjects{s}]);
     eeg = readmatrix (subjects{s});
     filtered_data = filtfilt(b, a, eeg);   % Apply the filter
     r = 0.2 * std(filtered_data);
     fuzzy(s,1) = fuzzyEntropy (filtered_data, 2, r, 2);
     sample(s,1) = SampleEntropy (filtered_data,2,r);
end

 writematrix(fuzzy, 'Fuzzy.xlsx');
   writematrix(sample, 'Sample.xlsx');

  disp(" All subjects processed successfully.");
