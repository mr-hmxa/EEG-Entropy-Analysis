%% ================================================================
%  ORIGINAL BONN EEG DATASET
%  COMPARATIVE SAMPLE ENTROPY AND FUZZY ENTROPY ANALYSIS
%
%  DATASET CLASSIFICATION:
%
%  SET A (Z): Healthy - Eyes Open
%  SET B (O): Healthy - Eyes Closed
%  SET C (N): Epilepsy - Seizure-Free (Opposite Zone)
%  SET D (F): Epilepsy - Seizure-Free (Epileptogenic Zone)
%  SET E (S): Seizure Activity
%
%  PURPOSE:
%  Comparative statistical analysis and visualization of
%  Sample Entropy and Fuzzy Entropy across five EEG conditions.
%
%  INPUT:
%  Five Sample Entropy and five Fuzzy Entropy Excel workbooks.
%
%  ANALYSIS:
%  1. Descriptive Statistical Analysis
%  2. Sorted Entropy Comparison
%  3. Boxplot Comparison
%  4. Entropy Distribution Analysis
%  5. Mean and Standard Deviation Comparison
%
%  STATISTICAL MEASURES:
%  Mean, Standard Deviation, Median, Q1, Q3, IQR,
%  Minimum, Maximum, Valid and Invalid Values.
%
%  OUTPUT:
%  - Statistical Summary Excel Workbook
%  - Recording-Level Results
%  - Publication-Quality PNG Figures (600 DPI)
%
%  NOTE:
%  This script analyzes previously calculated entropy values.
%  Entropy calculations are not repeated.
%% ================================================================

clc;
clear;
close all;

disp('Starting Bonn EEG Entropy Results Analysis...');

%% 1. DATASET CLASSIFICATION

setCodes = {'Z', 'O', 'N', 'F', 'S'};

classNames = {
    'Healthy - Eyes Open'
    'Healthy - Eyes Closed'
    'Epilepsy - Seizure-Free (Opposite Zone)'
    'Epilepsy - Seizure-Free (Epileptogenic Zone)'
    'Seizure Activity'
};

% Clean labels for publication figures and legends
% Set codes are intentionally excluded from displayed labels.

plotLabels = {
    'Healthy - Eyes Open'
    'Healthy - Eyes Closed'
    'Seizure-Free - Opposite Zone'
    'Seizure-Free - Epileptogenic Zone'
    'Seizure Activity'
};

numSets = numel(setCodes);
expectedRecordings = 100;

%% 2. INPUT EXCEL FILES

sampleFiles = {
    'Sample (Z) with filter.xlsx'
    'Sample (O) with filter.xlsx'
    'Sample (N) with filter.xlsx'
    'Sample (F) with filter.xlsx'
    'Sample (S) with filter.xlsx'
};

fuzzyFiles = {
    'Fuzzy (Z) with filter.xlsx'
    'Fuzzy (O) with filter.xlsx'
    'Fuzzy (N) with filter.xlsx'
    'Fuzzy (F) with filter.xlsx'
    'Fuzzy (S) with filter.xlsx'
};

%% 3. OUTPUT DIRECTORY

outputFolder = fullfile(pwd, ...
    'Bonn_EEG_Publication_Results');

if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

%% 4. VISUALIZATION SETTINGS

colors = [
    0.00 0.50 0.70;   % Healthy - Eyes Open
    0.90 0.50 0.00;   % Healthy - Eyes Closed
    0.20 0.20 0.80;   % Seizure-Free - Opposite Zone
    0.00 0.60 0.00;   % Seizure-Free - Epileptogenic Zone
    0.80 0.00 0.00    % Seizure Activity
];

lineStyles = {'-', '--', ':', '-.', '-'};

%% 5. LOAD ENTROPY RESULTS

sampleRaw = cell(numSets, 1);
fuzzyRaw = cell(numSets, 1);

sampleData = cell(numSets, 1);
fuzzyData = cell(numSets, 1);

for k = 1:numSets

    fprintf('\nLoading Set %s...\n', setCodes{k});

    % Check input files
    if ~isfile(sampleFiles{k})
        error('Missing Sample Entropy file: %s', sampleFiles{k});
    end

    if ~isfile(fuzzyFiles{k})
        error('Missing Fuzzy Entropy file: %s', fuzzyFiles{k});
    end

    % Load previously calculated entropy values
    sampleRaw{k} = readEntropyVector(sampleFiles{k});
    fuzzyRaw{k} = readEntropyVector(fuzzyFiles{k});

    % Check corresponding recording counts
    if numel(sampleRaw{k}) ~= numel(fuzzyRaw{k})
        error('Sample/Fuzzy recording counts do not match for Set %s.', ...
            setCodes{k});
    end

    % Check expected number of recordings
    if numel(sampleRaw{k}) ~= expectedRecordings
        warning(['Set %s contains %d values instead of the expected ' ...
            '%d recordings.'], ...
            setCodes{k}, numel(sampleRaw{k}), expectedRecordings);
    end

    % Retain finite values for statistical analysis
    sampleData{k} = sampleRaw{k}(isfinite(sampleRaw{k}));
    fuzzyData{k} = fuzzyRaw{k}(isfinite(fuzzyRaw{k}));

    if isempty(sampleData{k}) || isempty(fuzzyData{k})
        error('No valid entropy values found for Set %s.', setCodes{k});
    end

    fprintf('Condition: %s\n', classNames{k});

    fprintf('Sample Entropy: %d valid recordings\n', ...
        numel(sampleData{k}));

    fprintf('Fuzzy Entropy: %d valid recordings\n', ...
        numel(fuzzyData{k}));

end

%% 6. DESCRIPTIVE STATISTICAL ANALYSIS

sampleStats = createSummaryTable( ...
    sampleRaw, sampleData, classNames, setCodes, expectedRecordings);

fuzzyStats = createSummaryTable( ...
    fuzzyRaw, fuzzyData, classNames, setCodes, expectedRecordings);

disp(' ');
disp('SAMPLE ENTROPY STATISTICAL SUMMARY');
disp(sampleStats);

disp(' ');
disp('FUZZY ENTROPY STATISTICAL SUMMARY');
disp(fuzzyStats);

%% 7. EXPORT STATISTICAL RESULTS

summaryFile = fullfile(outputFolder, ...
    'Bonn_EEG_Entropy_Statistical_Summary.xlsx');

if isfile(summaryFile)
    delete(summaryFile);
end

writetable(sampleStats, summaryFile, ...
    'Sheet', 'Sample Entropy');

writetable(fuzzyStats, summaryFile, ...
    'Sheet', 'Fuzzy Entropy');

%% 8. RECORDING-LEVEL RESULTS

datasetColumn = strings(0, 1);
setCodeColumn = strings(0, 1);
recordingIndex = zeros(0, 1);
sampleValues = zeros(0, 1);
fuzzyValues = zeros(0, 1);

for k = 1:numSets

    n = numel(sampleRaw{k});

    datasetColumn = [datasetColumn; ...
        repmat(string(classNames{k}), n, 1)];

    setCodeColumn = [setCodeColumn; ...
        repmat(string(setCodes{k}), n, 1)];

    recordingIndex = [recordingIndex; (1:n)'];

    sampleValues = [sampleValues; sampleRaw{k}(:)];

    fuzzyValues = [fuzzyValues; fuzzyRaw{k}(:)];

end

recordingResults = table( ...
    datasetColumn, setCodeColumn, recordingIndex, ...
    sampleValues, fuzzyValues, ...
    'VariableNames', ...
    {'EEG_Condition', 'SetCode', 'RecordingIndex', ...
     'SampleEntropy', 'FuzzyEntropy'});

writetable(recordingResults, summaryFile, ...
    'Sheet', 'Recording-Level Data');

%% 9. METHODOLOGY INFORMATION

parameterNames = {
    'Dataset'
    'Sampling Frequency'
    'Samples per Recording'
    'Band-pass Frequency Range'
    'Filter Design'
    'Filtering Method'
    'Embedding Dimension'
    'Tolerance Factor'
    'Fuzzy Entropy Exponent'
    'Expected Recordings per Set'
};

parameterValues = {
    'Original Bonn EEG Dataset'
    '173.61 Hz'
    '4096'
    '0.5-40 Hz'
    '4th-order Butterworth prototype (8th-order band-pass)'
    'Zero-phase filtering using filtfilt()'
    'm = 2'
    'r = 0.2 x standard deviation'
    'n = 2'
    '100'
};

methodologyTable = table(parameterNames, parameterValues, ...
    'VariableNames', {'Parameter', 'Value'});

writetable(methodologyTable, summaryFile, ...
    'Sheet', 'Methodology');

%% 10. SAMPLE ENTROPY - SORTED COMPARISON

createSortedPlot( ...
    sampleData, plotLabels, colors, lineStyles, ...
    'Sample Entropy', ...
    'SampleEntropy_Sorted_Comparison', outputFolder);

%% 11. FUZZY ENTROPY - SORTED COMPARISON

createSortedPlot( ...
    fuzzyData, plotLabels, colors, lineStyles, ...
    'Fuzzy Entropy', ...
    'FuzzyEntropy_Sorted_Comparison', outputFolder);

%% 12. SAMPLE ENTROPY - BOXPLOT

createPublicationBoxplot( ...
    sampleData, plotLabels, colors, ...
    'Sample Entropy', ...
    'SampleEntropy_Boxplot', outputFolder);

%% 13. FUZZY ENTROPY - BOXPLOT

createPublicationBoxplot( ...
    fuzzyData, plotLabels, colors, ...
    'Fuzzy Entropy', ...
    'FuzzyEntropy_Boxplot', outputFolder);

%% 14. SAMPLE ENTROPY - DISTRIBUTION

createDistributionPlot( ...
    sampleData, plotLabels, colors, ...
    'Sample Entropy', ...
    'SampleEntropy_Distribution', outputFolder);

%% 15. FUZZY ENTROPY - DISTRIBUTION

createDistributionPlot( ...
    fuzzyData, plotLabels, colors, ...
    'Fuzzy Entropy', ...
    'FuzzyEntropy_Distribution', outputFolder);

%% 16. SAMPLE ENTROPY - MEAN AND STANDARD DEVIATION

createMeanSDPlot( ...
    sampleData, plotLabels, colors, ...
    'Sample Entropy', ...
    'SampleEntropy_Mean_SD', outputFolder);

%% 17. FUZZY ENTROPY - MEAN AND STANDARD DEVIATION

createMeanSDPlot( ...
    fuzzyData, plotLabels, colors, ...
    'Fuzzy Entropy', ...
    'FuzzyEntropy_Mean_SD', outputFolder);

%% 18. FINAL COMPLETION MESSAGE

fprintf('\n====================================================\n');
fprintf('BONN EEG ENTROPY ANALYSIS COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');

fprintf('Total EEG conditions: %d\n', numSets);
fprintf('Expected recordings per condition: %d\n', expectedRecordings);

fprintf('\nStatistical workbook:\n%s\n', summaryFile);

fprintf('\nPublication figures:\n%s\n', outputFolder);

fprintf('\nAll analysis tasks completed.\n');

%% ================================================================
%                      LOCAL FUNCTIONS
%% ================================================================

function values = readEntropyVector(fileName)

    raw = readmatrix(fileName);

    if isempty(raw)
        error('The input workbook is empty: %s', fileName);
    end

    validColumns = find(any(~isnan(raw), 1));

    if numel(validColumns) ~= 1
        error(['Expected one entropy-value column in %s. ' ...
            'Please inspect the workbook.'], fileName);
    end

    values = raw(:, validColumns);
    values = values(:);

end

%% ---------------------------------------------------------------

function summary = createSummaryTable( ...
    rawData, validData, classNames, setCodes, expectedN)

    nSets = numel(rawData);

    N_Total = zeros(nSets, 1);
    N_Valid = zeros(nSets, 1);
    N_Invalid = zeros(nSets, 1);

    MeanValue = nan(nSets, 1);
    StandardDeviation = nan(nSets, 1);
    MedianValue = nan(nSets, 1);
    Q1 = nan(nSets, 1);
    Q3 = nan(nSets, 1);
    IQR = nan(nSets, 1);
    Minimum = nan(nSets, 1);
    Maximum = nan(nSets, 1);

    for k = 1:nSets

        raw = rawData{k};
        x = validData{k};

        N_Total(k) = numel(raw);
        N_Valid(k) = numel(x);
        N_Invalid(k) = sum(~isfinite(raw));

        if isempty(x)
            continue;
        end

        MeanValue(k) = mean(x);
        StandardDeviation(k) = std(x);
        MedianValue(k) = median(x);

        Q1(k) = percentileLinear(x, 25);
        Q3(k) = percentileLinear(x, 75);

        IQR(k) = Q3(k) - Q1(k);

        Minimum(k) = min(x);
        Maximum(k) = max(x);

    end

    summary = table( ...
        string(setCodes(:)), ...
        string(classNames(:)), ...
        repmat(expectedN, nSets, 1), ...
        N_Total, N_Valid, N_Invalid, ...
        MeanValue, StandardDeviation, MedianValue, ...
        Q1, Q3, IQR, Minimum, Maximum, ...
        'VariableNames', { ...
        'SetCode', 'EEG_Condition', 'ExpectedRecordings', ...
        'TotalValues', 'ValidValues', 'InvalidValues', ...
        'Mean', 'StandardDeviation', 'Median', ...
        'Q1', 'Q3', 'IQR', 'Minimum', 'Maximum'});

end

%% ---------------------------------------------------------------

function q = percentileLinear(x, p)

    x = sort(x(:));
    n = numel(x);

    if n == 0
        q = NaN;
        return;
    end

    if n == 1
        q = x(1);
        return;
    end

    position = 1 + (n - 1) * p / 100;

    lowerIndex = floor(position);
    upperIndex = ceil(position);

    weight = position - lowerIndex;

    q = x(lowerIndex) + ...
        weight * (x(upperIndex) - x(lowerIndex));

end

%% ---------------------------------------------------------------

function createSortedPlot( ...
    dataCell, labels, colors, lineStyles, ...
    entropyName, fileBase, outputFolder)

    fig = figure('Color', 'w', ...
        'Units', 'centimeters', ...
        'Position', [2 2 27 15]);

    ax = axes(fig);
    hold(ax, 'on');
    grid(ax, 'on');

    for k = 1:numel(dataCell)

        x = sort(dataCell{k}(:));

        if isempty(x)
            continue;
        end

        plot(ax, 1:numel(x), x, ...
            'Color', colors(k,:), ...
            'LineStyle', lineStyles{k}, ...
            'LineWidth', 1.8, ...
            'DisplayName', labels{k});

    end

    xlabel(ax, 'Sorted Recording Rank', ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ' Across Original Bonn EEG Conditions'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    legend(ax, 'Location', 'northoutside', ...
        'NumColumns', 2, ...
        'FontSize', 9, 'Box', 'off');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 11, 'LineWidth', 1.1, ...
        'Box', 'on');

    exportPNG(fig, outputFolder, fileBase);

end

%% ---------------------------------------------------------------

function createPublicationBoxplot( ...
    dataCell, labels, colors, ...
    entropyName, fileBase, outputFolder)

    fig = figure('Color', 'w', ...
        'Units', 'centimeters', ...
        'Position', [2 2 27 15]);

    ax = axes(fig);
    hold(ax, 'on');
    grid(ax, 'on');

    boxWidth = 0.30;

    for k = 1:numel(dataCell)

        x = sort(dataCell{k}(:));

        if isempty(x)
            continue;
        end

        q1 = percentileLinear(x, 25);
        med = median(x);
        q3 = percentileLinear(x, 75);

        iqrValue = q3 - q1;

        lowerFence = q1 - 1.5 * iqrValue;
        upperFence = q3 + 1.5 * iqrValue;

        lowerValues = x(x >= lowerFence);
        upperValues = x(x <= upperFence);

        lowerWhisker = min(lowerValues);
        upperWhisker = max(upperValues);

        % Interquartile range box
        patch(ax, ...
            [k-boxWidth k+boxWidth k+boxWidth k-boxWidth], ...
            [q1 q1 q3 q3], ...
            colors(k,:), ...
            'FaceAlpha', 0.20, ...
            'EdgeColor', colors(k,:), ...
            'LineWidth', 1.5);

        % Median line
        plot(ax, ...
            [k-boxWidth k+boxWidth], [med med], ...
            'Color', colors(k,:), ...
            'LineWidth', 2);

        % Whiskers
        plot(ax, [k k], [lowerWhisker q1], ...
            'Color', colors(k,:), 'LineWidth', 1.3);

        plot(ax, [k k], [q3 upperWhisker], ...
            'Color', colors(k,:), 'LineWidth', 1.3);

        % Whisker caps
        plot(ax, [k-0.12 k+0.12], ...
            [lowerWhisker lowerWhisker], ...
            'Color', colors(k,:), 'LineWidth', 1.3);

        plot(ax, [k-0.12 k+0.12], ...
            [upperWhisker upperWhisker], ...
            'Color', colors(k,:), 'LineWidth', 1.3);

        % Outlier observations
        outliers = x(x < lowerFence | x > upperFence);

        if ~isempty(outliers)

            scatter(ax, ...
                repmat(k, numel(outliers), 1), ...
                outliers, 18, colors(k,:), 'filled');

        end

    end

    set(ax, ...
        'XTick', 1:numel(labels), ...
        'XTickLabel', labels, ...
        'XTickLabelRotation', 20);

    xlabel(ax, 'EEG Recording Conditions', ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ' Distribution Across EEG Conditions'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 9, 'LineWidth', 1.1, ...
        'Box', 'on');

    exportPNG(fig, outputFolder, fileBase);

end

%% ---------------------------------------------------------------

function createDistributionPlot( ...
    dataCell, labels, colors, ...
    entropyName, fileBase, outputFolder)

    allValues = [];

    for k = 1:numel(dataCell)
        allValues = [allValues; dataCell{k}(:)];
    end

    if isempty(allValues)
        error('No valid entropy values available for distribution analysis.');
    end

    minValue = min(allValues);
    maxValue = max(allValues);

    numberOfBins = 25;

    if minValue == maxValue

        binEdges = linspace( ...
            minValue - 0.5, maxValue + 0.5, numberOfBins + 1);

    else

        binEdges = linspace( ...
            minValue, maxValue, numberOfBins + 1);

    end

    fig = figure('Color', 'w', ...
        'Units', 'centimeters', ...
        'Position', [2 2 27 15]);

    ax = axes(fig);
    hold(ax, 'on');
    grid(ax, 'on');

    for k = 1:numel(dataCell)

        x = dataCell{k}(:);

        if isempty(x)
            continue;
        end

        histogram(ax, x, binEdges, ...
            'Normalization', 'probability', ...
            'DisplayStyle', 'stairs', ...
            'EdgeColor', colors(k,:), ...
            'LineWidth', 1.8, ...
            'DisplayName', labels{k});

    end

    xlabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, 'Probability', ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ' Distribution Across EEG Conditions'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    legend(ax, 'Location', 'northoutside', ...
        'NumColumns', 2, ...
        'FontSize', 9, 'Box', 'off');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 11, 'LineWidth', 1.1, ...
        'Box', 'on');

    exportPNG(fig, outputFolder, fileBase);

end

%% ---------------------------------------------------------------

function createMeanSDPlot( ...
    dataCell, labels, colors, ...
    entropyName, fileBase, outputFolder)

    fig = figure('Color', 'w', ...
        'Units', 'centimeters', ...
        'Position', [2 2 27 15]);

    ax = axes(fig);
    hold(ax, 'on');
    grid(ax, 'on');

    for k = 1:numel(dataCell)

        x = dataCell{k}(:);

        if isempty(x)
            continue;
        end

        mu = mean(x);
        sigma = std(x);

        errorbar(ax, k, mu, sigma, ...
            'o', ...
            'Color', colors(k,:), ...
            'MarkerFaceColor', colors(k,:), ...
            'MarkerSize', 7, ...
            'LineWidth', 1.6, ...
            'CapSize', 10);

    end

    set(ax, ...
        'XTick', 1:numel(labels), ...
        'XTickLabel', labels, ...
        'XTickLabelRotation', 20);

    xlabel(ax, 'EEG Recording Conditions', ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ': Mean \pm Standard Deviation'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 9, 'LineWidth', 1.1, ...
        'Box', 'on');

    exportPNG(fig, outputFolder, fileBase);

end

%% ---------------------------------------------------------------

function exportPNG(fig, outputFolder, fileBase)

    % Export high-resolution PNG figures only (600 DPI).

    pngFile = fullfile(outputFolder, [fileBase '.png']);

    set(fig, 'PaperPositionMode', 'auto');

    print(fig, pngFile, '-dpng', '-r600');

    close(fig);

end
