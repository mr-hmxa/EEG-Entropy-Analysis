
% =========================================================================
% EPILEPTIC SEIZURE RECOGNITION DATASET
% Five-Class Sample Entropy and Fuzzy Entropy Extraction
%
% Original Dataset : Epileptic Seizure Recognition.csv
% Total Instances  : 11,500
% EEG Samples/Row  : 178
% Target Labels    : 1, 2, 3, 4, 5
%
% Processing:
%   1. Load the original dataset.
%   2. Separate all five EEG classes.
%   3. Extract Sample Entropy from every EEG segment.
%   4. Extract Fuzzy Entropy from every EEG segment.
%   5. Store all class-wise results in two Excel workbooks.
%
% Output:
%   1. Sample_Entropy_All_Classes.xlsx
%   2. Fuzzy_Entropy_All_Classes.xlsx
%
% Each workbook contains five separate worksheets,
% one for each EEG class.
%
% =========================================================================

clc;
clear;
close all;

disp('Starting Five-Class EEG Entropy Extraction...');

%% 1. Load Original Dataset

data = readmatrix('Epileptic Seizure Recognition.csv');

if size(data,2) ~= 180
    error('Expected 180 columns: index, 178 EEG samples, and class label.');
end

% Exclude the first unnamed/index column.
eegData = data(:,2:179);

% Extract class labels.
labels = data(:,180);

%% 2. Define Five EEG Classes

classLabels = 1:5;

classNames = { ...
    'Seizure Activity', ...
    'Tumor Region', ...
    'Healthy Brain Region', ...
    'Eyes Closed', ...
    'Eyes Open'};

sheetNames = { ...
    'Class_1_Seizure', ...
    'Class_2_Tumor', ...
    'Class_3_HealthyRegion', ...
    'Class_4_EyesClosed', ...
    'Class_5_EyesOpen'};

%% 3. Prepare Output Folder

outputFolder = 'EEG_Entropy_Results';

if ~exist(outputFolder,'dir')
    mkdir(outputFolder);
end

%% 4. Verify Entropy Functions

if exist('SampleEntropy','file') ~= 2
    error('SampleEntropy.m is not available in MATLAB path.');
end

if exist('fuzzyEntropy','file') ~= 2
    error('fuzzyEntropy.m is not available in MATLAB path.');
end

%% 5. Prepare Result Storage

sampleResults = cell(1,5);
fuzzyResults = cell(1,5);

%% 6. Process All Five Classes

for k = 1:5

    currentLabel = classLabels(k);

    fprintf('\n====================================\n');
    fprintf('Processing Class %d: %s\n', ...
        currentLabel,classNames{k});
    fprintf('====================================\n');

    % Select current class.
    classData = eegData(labels == currentLabel,:);

    numberOfSegments = size(classData,1);

    if numberOfSegments == 0
        error('No data found for Class %d.',currentLabel);
    end

    fprintf('EEG Segments: %d\n',numberOfSegments);
    fprintf('Samples per Segment: %d\n',size(classData,2));

    % Preallocate entropy results.
    sampleValues = nan(numberOfSegments,1);
    fuzzyValues = nan(numberOfSegments,1);

    %% 7. Extract Entropy Features

    for i = 1:numberOfSegments

        signal = classData(i,:);

        if any(~isfinite(signal))
            continue;
        end

        % Original tolerance calculation.
        r = 0.2 * std(signal);

        % Sample Entropy.
        sampleValues(i,1) = SampleEntropy(signal,2,r);

        % Fuzzy Entropy.
        fuzzyValues(i,1) = fuzzyEntropy(signal,2,r,2);

    end

    % Store results for later Excel export.
    sampleResults{k} = sampleValues;
    fuzzyResults{k} = fuzzyValues;

    fprintf('Valid Sample Entropy values: %d\n', ...
        sum(isfinite(sampleValues)));

    fprintf('Valid Fuzzy Entropy values: %d\n', ...
        sum(isfinite(fuzzyValues)));

end

%% 8. Create Two Excel Workbooks

sampleWorkbook = fullfile(outputFolder, ...
    'Sample_Entropy_All_Classes.xlsx');

fuzzyWorkbook = fullfile(outputFolder, ...
    'Fuzzy_Entropy_All_Classes.xlsx');

% Remove previous workbooks to avoid outdated worksheets.
if isfile(sampleWorkbook)
    delete(sampleWorkbook);
end

if isfile(fuzzyWorkbook)
    delete(fuzzyWorkbook);
end

%% 9. Export Sample Entropy Results

for k = 1:5

    segmentIndex = (1:length(sampleResults{k}))';

    T = table(segmentIndex,sampleResults{k}, ...
        'VariableNames',{'SegmentIndex','SampleEntropy'});

    writetable(T,sampleWorkbook,'Sheet',sheetNames{k});

end

%% 10. Export Fuzzy Entropy Results

for k = 1:5

    segmentIndex = (1:length(fuzzyResults{k}))';

    T = table(segmentIndex,fuzzyResults{k}, ...
        'VariableNames',{'SegmentIndex','FuzzyEntropy'});

    writetable(T,fuzzyWorkbook,'Sheet',sheetNames{k});

end

%% 11. Completion Message

fprintf('\n====================================\n');
fprintf('ENTROPY EXTRACTION COMPLETED\n');
fprintf('====================================\n');

fprintf('Sample Entropy Workbook:\n%s\n\n',sampleWorkbook);

fprintf('Fuzzy Entropy Workbook:\n%s\n',fuzzyWorkbook);

disp('Five EEG classes processed successfully.');
disp('TWO Excel workbooks generated.');
