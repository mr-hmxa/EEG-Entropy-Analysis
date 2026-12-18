%% ================================================================
%  EEG SIGNAL COMPLEXITY ANALYSIS
%  SAMPLE ENTROPY AND FUZZY ENTROPY
%  PRE-ICTAL, INTERICTAL AND ICTAL STAGES
%
%  DATASET:
%  Neurology & Sleep Centre, Hauz Khas, New Delhi
%  Research collaboration: Neurocomputing Laboratory, IIT Delhi
%
%  DATASET SPECIFICATIONS:
%  - Patients: 10
%  - EEG Stages: Pre-Ictal, Interictal, Ictal
%  - Recordings per Stage: 50
%  - Total MAT-Files: 150
%  - Sampling Frequency: 200 Hz
%  - Samples per Recording: 1024
%  - Recording Duration: 5.12 seconds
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
%  ANALYSIS:
%  1. Descriptive Statistical Analysis
%  2. Sorted Entropy Comparison
%  3. Boxplot Comparison
%  4. Distribution Analysis
%  5. Mean and Standard Deviation Comparison
%
%  OUTPUT:
%  - Statistical Summary Excel Workbook
%  - Recording-Level Results
%  - Eight Publication-Quality PNG Figures (600 DPI)
%
%  NOTE:
%  This script analyzes previously extracted entropy values.
%  Entropy calculations are not repeated.
%% ================================================================

clc;
clear;
close all;

disp('Starting Delhi EEG Entropy Results Analysis...');

%% 1. EEG STAGE CLASSIFICATION

stageNames = {
    'Pre-Ictal'
    'Interictal'
    'Ictal'
};

plotLabels = {
    'Pre-Ictal'
    'Interictal'
    'Ictal'
};

numStages = numel(stageNames);
expectedRecordings = 50;

%% 2. INPUT EXCEL FILES

sampleFiles = {
    'Sample Preictal.xlsx'
    'Sample Interictal.xlsx'
    'Sample Ictal.xlsx'
};

fuzzyFiles = {
    'Fuzzy Preictal.xlsx'
    'Fuzzy Interictal.xlsx'
    'Fuzzy Ictal.xlsx'
};

%% 3. OUTPUT DIRECTORY

outputFolder = fullfile(pwd, ...
    'Delhi_EEG_Entropy_Publication_Results');

if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

%% 4. VISUALIZATION SETTINGS

colors = [
    0.00 0.50 0.70;   % Pre-Ictal
    0.90 0.50 0.00;   % Interictal
    0.80 0.00 0.00    % Ictal
];

lineStyles = {'-', '--', ':'};

%% 5. LOAD ENTROPY RESULTS

sampleRaw = cell(numStages, 1);
fuzzyRaw = cell(numStages, 1);

sampleData = cell(numStages, 1);
fuzzyData = cell(numStages, 1);

for k = 1:numStages

    fprintf('\nLoading %s Stage...\n', stageNames{k});

    if ~isfile(sampleFiles{k})
        error('Missing Sample Entropy file: %s', sampleFiles{k});
    end

    if ~isfile(fuzzyFiles{k})
        error('Missing Fuzzy Entropy file: %s', fuzzyFiles{k});
    end

    % Read existing entropy values
    sampleRaw{k} = readEntropyVector(sampleFiles{k});
    fuzzyRaw{k} = readEntropyVector(fuzzyFiles{k});

    % Verify corresponding recording counts
    if numel(sampleRaw{k}) ~= numel(fuzzyRaw{k})
        error('Sample/Fuzzy recording counts do not match for %s.', ...
            stageNames{k});
    end

    % Check expected number of recordings
    if numel(sampleRaw{k}) ~= expectedRecordings
        warning(['%s contains %d values instead of the expected ' ...
            '%d recordings.'], ...
            stageNames{k}, numel(sampleRaw{k}), expectedRecordings);
    end

    % Retain finite values
    sampleData{k} = sampleRaw{k}(isfinite(sampleRaw{k}));
    fuzzyData{k} = fuzzyRaw{k}(isfinite(fuzzyRaw{k}));

    if isempty(sampleData{k}) || isempty(fuzzyData{k})
        error('No valid entropy values found for %s.', stageNames{k});
    end

    fprintf('Sample Entropy: %d valid recordings\n', ...
        numel(sampleData{k}));

    fprintf('Fuzzy Entropy: %d valid recordings\n', ...
        numel(fuzzyData{k}));

end

%% 6. DESCRIPTIVE STATISTICAL ANALYSIS

sampleStats = createSummaryTable( ...
    sampleRaw, sampleData, stageNames, expectedRecordings);

fuzzyStats = createSummaryTable( ...
    fuzzyRaw, fuzzyData, stageNames, expectedRecordings);

disp(' ');
disp('SAMPLE ENTROPY STATISTICAL SUMMARY');
disp(sampleStats);

disp(' ');
disp('FUZZY ENTROPY STATISTICAL SUMMARY');
disp(fuzzyStats);

%% 7. EXPORT STATISTICAL RESULTS

summaryFile = fullfile(outputFolder, ...
    'Delhi_EEG_Entropy_Statistical_Summary.xlsx');

if isfile(summaryFile)
    delete(summaryFile);
end

writetable(sampleStats, summaryFile, ...
    'Sheet', 'Sample Entropy');

writetable(fuzzyStats, summaryFile, ...
    'Sheet', 'Fuzzy Entropy');

%% 8. RECORDING-LEVEL RESULTS

stageColumn = strings(0, 1);
recordingIndex = zeros(0, 1);
sampleValues = zeros(0, 1);
fuzzyValues = zeros(0, 1);

for k = 1:numStages

    n = numel(sampleRaw{k});

    stageColumn = [stageColumn; ...
        repmat(string(stageNames{k}), n, 1)];

    recordingIndex = [recordingIndex; (1:n)'];

    sampleValues = [sampleValues; sampleRaw{k}(:)];

    fuzzyValues = [fuzzyValues; fuzzyRaw{k}(:)];

end

recordingResults = table( ...
    stageColumn, recordingIndex, sampleValues, fuzzyValues, ...
    'VariableNames', ...
    {'EEG_Stage', 'RecordingIndex', ...
     'SampleEntropy', 'FuzzyEntropy'});

writetable(recordingResults, summaryFile, ...
    'Sheet', 'Recording-Level Data');

%% 9. METHODOLOGY INFORMATION

parameterNames = {
    'Data Source'
    'Research Collaboration'
    'Number of Patients'
    'Number of EEG Stages'
    'Recordings per Stage'
    'Total MAT-Files'
    'Sampling Frequency'
    'Samples per Recording'
    'Recording Duration'
    'Original Band-Pass Range'
    'Additional Filtering'
    'Embedding Dimension'
    'Tolerance Factor'
    'Fuzzy Entropy Exponent'
};

parameterValues = {
    'Neurology & Sleep Centre, Hauz Khas, New Delhi'
    'Neurocomputing Laboratory, IIT Delhi'
    '10'
    '3'
    '50'
    '150'
    '200 Hz'
    '1024'
    '5.12 seconds'
    '0.5-70 Hz'
    'None in the current extraction script'
    'm = 2'
    'r = 0.2 x standard deviation'
    'n = 2'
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
fprintf('DELHI EEG ENTROPY ANALYSIS COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');

fprintf('Total EEG stages: %d\n', numStages);

fprintf('Expected recordings per stage: %d\n', ...
    expectedRecordings);

fprintf('\nStatistical workbook:\n%s\n', summaryFile);

fprintf('\nPublication figures:\n%s\n', outputFolder);

fprintf('\nAll analysis tasks completed.\n');

%% ================================================================
%                     LOCAL FUNCTIONS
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
    rawData, validData, stageNames, expectedN)

    nStages = numel(rawData);

    N_Total = zeros(nStages, 1);
    N_Valid = zeros(nStages, 1);
    N_Invalid = zeros(nStages, 1);

    MeanValue = nan(nStages, 1);
    StandardDeviation = nan(nStages, 1);
    MedianValue = nan(nStages, 1);
    Q1 = nan(nStages, 1);
    Q3 = nan(nStages, 1);
    IQR = nan(nStages, 1);
    Minimum = nan(nStages, 1);
    Maximum = nan(nStages, 1);

    for k = 1:nStages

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
        string(stageNames(:)), ...
        repmat(expectedN, nStages, 1), ...
        N_Total, N_Valid, N_Invalid, ...
        MeanValue, StandardDeviation, MedianValue, ...
        Q1, Q3, IQR, Minimum, Maximum, ...
        'VariableNames', { ...
        'EEG_Stage', 'ExpectedRecordings', ...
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
        'Position', [2 2 23 14]);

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

    title(ax, [entropyName ' Across EEG Stages'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    legend(ax, 'Location', 'northoutside', ...
        'NumColumns', 3, ...
        'FontSize', 10, 'Box', 'off');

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
        'Position', [2 2 23 14]);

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

        % Median
        plot(ax, ...
            [k-boxWidth k+boxWidth], [med med], ...
            'Color', colors(k,:), 'LineWidth', 2);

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

        % Outliers
        outliers = x(x < lowerFence | x > upperFence);

        if ~isempty(outliers)

            scatter(ax, ...
                repmat(k, numel(outliers), 1), ...
                outliers, 18, colors(k,:), 'filled');

        end

    end

    set(ax, ...
        'XTick', 1:numel(labels), ...
        'XTickLabel', labels);

    xlabel(ax, 'EEG Recording Stage', ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ' Distribution Across EEG Stages'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 11, 'LineWidth', 1.1, ...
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
        'Position', [2 2 23 14]);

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

    title(ax, [entropyName ' Distribution Across EEG Stages'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    legend(ax, 'Location', 'northoutside', ...
        'NumColumns', 3, ...
        'FontSize', 10, 'Box', 'off');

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
        'Position', [2 2 23 14]);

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
        'XTickLabel', labels);

    xlabel(ax, 'EEG Recording Stage', ...
        'FontSize', 12, 'FontWeight', 'bold');

    ylabel(ax, entropyName, ...
        'FontSize', 12, 'FontWeight', 'bold');

    title(ax, [entropyName ': Mean \pm Standard Deviation'], ...
        'FontSize', 13, 'FontWeight', 'bold');

    set(ax, 'FontName', 'Times New Roman', ...
        'FontSize', 11, 'LineWidth', 1.1, ...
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