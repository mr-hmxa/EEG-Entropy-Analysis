
% =========================================================================
% EPILEPTIC SEIZURE RECOGNITION DATASET
% Sample Entropy and Fuzzy Entropy: Results Analysis
%
% Input Files:
%   1. Sample_Entropy_All_Classes.xlsx
%   2. Fuzzy_Entropy_All_Classes.xlsx
%
% Dataset Classes:
%   Class 1 - Seizure Activity
%   Class 2 - Tumor-Affected Brain Region
%   Class 3 - Healthy Brain Region
%   Class 4 - Eyes Closed
%   Class 5 - Eyes Open
%
% Analysis:
%   1. Sample Entropy Boxplot
%   2. Sample Entropy Distribution
%   3. Sample Entropy Mean Comparison
%   4. Fuzzy Entropy Boxplot
%   5. Fuzzy Entropy Distribution
%   6. Fuzzy Entropy Mean Comparison
%   7. Descriptive Statistical Analysis
%
% Output:
%   Six 300-DPI PNG visualizations
%   One consolidated Excel workbook
%
% Note:
%   This script analyzes previously extracted entropy values.
%   Entropy functions are not called again.
%
% =========================================================================

clc;
clear;
close all;

disp('Starting EEG Entropy Results Analysis...');

%% 1. Input Files

sampleWorkbook = 'Sample_Entropy_All_Classes.xlsx';
fuzzyWorkbook  = 'Fuzzy_Entropy_All_Classes.xlsx';

% Five class worksheet names

sheetNames = { ...
    'Class_1_Seizure', ...
    'Class_2_Tumor', ...
    'Class_3_HealthyRegion', ...
    'Class_4_EyesClosed', ...
    'Class_5_EyesOpen'};

classNames = { ...
    'Seizure Activity', ...
    'Tumor-Affected Region', ...
    'Tumor Patient - Healthy Brain Region', ...
    'Healthy volunteers, Eyes Closed', ...
    'Healthy volunteers, Eyes Open'};

numberOfClasses = 5;

%% 2. Validate Input Files

if ~isfile(sampleWorkbook)
    error('Sample Entropy workbook not found: %s',sampleWorkbook);
end

if ~isfile(fuzzyWorkbook)
    error('Fuzzy Entropy workbook not found: %s',fuzzyWorkbook);
end

%% 3. Load Existing Entropy Results

sampleData = cell(1,numberOfClasses);
fuzzyData  = cell(1,numberOfClasses);

for k = 1:numberOfClasses

    % Read Sample Entropy worksheet
    T1 = readtable(sampleWorkbook,'Sheet',sheetNames{k});

    % Read Fuzzy Entropy worksheet
    T2 = readtable(fuzzyWorkbook,'Sheet',sheetNames{k});

    if width(T1) < 2 || width(T2) < 2
        error('Expected SegmentIndex and entropy columns in Class %d.',k);
    end

    sampleValues = T1{:,2};
    fuzzyValues  = T2{:,2};

    if ~isnumeric(sampleValues) || ~isnumeric(fuzzyValues)
        error('Entropy values must be numeric in Class %d.',k);
    end

    sampleData{k} = sampleValues(:);
    fuzzyData{k}  = fuzzyValues(:);

    fprintf('%s: %d Sample and %d Fuzzy values loaded.\n', ...
        classNames{k},numel(sampleData{k}),numel(fuzzyData{k}));

end

%% 4. Create Output Folder

outputFolder = 'Epileptic_Seizure_Recognition_Results';

if ~exist(outputFolder,'dir')
    mkdir(outputFolder);
end

%% 5. Generate Sample Entropy Results

makeBoxplot(sampleData,classNames, ...
    'Sample Entropy', ...
    'Sample_Entropy_Boxplot',outputFolder);

makeDistribution(sampleData,classNames, ...
    'Sample Entropy', ...
    'Sample_Entropy_Distribution',outputFolder);

sampleStats = makeMeanComparison(sampleData,classNames, ...
    'Sample Entropy', ...
    'Sample_Entropy_Mean_Comparison',outputFolder);

%% 6. Generate Fuzzy Entropy Results

makeBoxplot(fuzzyData,classNames, ...
    'Fuzzy Entropy', ...
    'Fuzzy_Entropy_Boxplot',outputFolder);

makeDistribution(fuzzyData,classNames, ...
    'Fuzzy Entropy', ...
    'Fuzzy_Entropy_Distribution',outputFolder);

fuzzyStats = makeMeanComparison(fuzzyData,classNames, ...
    'Fuzzy Entropy', ...
    'Fuzzy_Entropy_Mean_Comparison',outputFolder);

%% 7. Export Combined Numerical Results

statisticsWorkbook = fullfile(outputFolder, ...
    'Epileptic_Seizure_Recognition_Statistics.xlsx');

if isfile(statisticsWorkbook)
    delete(statisticsWorkbook);
end

writetable(sampleStats,statisticsWorkbook, ...
    'Sheet','Sample Entropy');

writetable(fuzzyStats,statisticsWorkbook, ...
    'Sheet','Fuzzy Entropy');

%% 8. Display Statistical Results

disp(' ');
disp('========== SAMPLE ENTROPY STATISTICS ==========');
disp(sampleStats);

disp(' ');
disp('========== FUZZY ENTROPY STATISTICS ===========');
disp(fuzzyStats);

%% 9a. Fuzzy Entropy: All Five Classes

fig = figure('Color','w','Position',[100 100 1200 650]);

hold on;
grid on;
box on;

for k = 1:5

    values = sort(fuzzyData{k});

    scatter(1:length(values),values, ...
        12,'filled', ...
        'DisplayName',classNames{k});

end

xlabel('Segment Index','FontWeight','bold');
ylabel('Fuzzy Entropy','FontWeight','bold');

title('Fuzzy Entropy Values Across Five EEG Classes', ...
    'FontWeight','bold');

legend('Location','best');

set(gca,'FontSize',11,'LineWidth',1.1);

saveFigure(fig,outputFolder, ...
    'Fuzzy_Entropy_All_Classes');

%% 9b. Sample Entropy: All Five Classes

fig = figure('Color','w','Position',[100 100 1200 650]);

hold on;
grid on;
box on;

for k = 1:5

    values = sort(sampleData{k});

    scatter(1:length(values),values, ...
        12,'filled', ...
        'DisplayName',classNames{k});

end

xlabel('Segment Index','FontWeight','bold');
ylabel('Sample Entropy','FontWeight','bold');

title('Sample Entropy Values Across Five EEG Classes', ...
    'FontWeight','bold');

legend('Location','best');

set(gca,'FontSize',11,'LineWidth',1.1);

saveFigure(fig,outputFolder, ...
    'Sample_Entropy_All_Classes');

%% 10. Completion Message

fprintf('\n============================================\n');
fprintf('EEG ENTROPY RESULTS ANALYSIS COMPLETED\n');
fprintf('============================================\n');

fprintf('Output Folder: %s\n',outputFolder);

disp('Generated six visualization files.');
disp('Generated one combined numerical results workbook.');

%% ======================== LOCAL FUNCTIONS ========================

function values = getValidValues(data)

    values = data(:);
    values = values(isfinite(values));

end


function makeBoxplot(data,names,yLabel,fileName,outFolder)

    values = [];
    groups = {};

    for k = 1:numel(data)

        v = getValidValues(data{k});

        values = [values;v]; %#ok<AGROW>

        groups = [groups; ...
            repmat(names(k),numel(v),1)]; %#ok<AGROW>

    end

    if isempty(values)
        error('No valid values available for %s boxplot.',yLabel);
    end

    fig = figure('Color','w','Position',[100 100 1100 650]);

    boxplot(values,groups,'Labels',names);

    grid on;
    box on;

    xlabel('EEG Class','FontWeight','bold');
    ylabel(yLabel,'FontWeight','bold');

    title([yLabel ' Distribution Across Five EEG Classes'], ...
        'FontWeight','bold');

    set(gca,'FontSize',11,'LineWidth',1.1);

    xtickangle(20);

    saveFigure(fig,outFolder,fileName);

end


function makeDistribution(data,names,yLabel,fileName,outFolder)

    allValues = [];

    for k = 1:numel(data)
        allValues = [allValues;getValidValues(data{k})]; %#ok<AGROW>
    end

    if isempty(allValues)
        error('No valid values available for %s distribution.',yLabel);
    end

    lowerLimit = min(allValues);
    upperLimit = max(allValues);

    if lowerLimit == upperLimit
        lowerLimit = lowerLimit - 0.5;
        upperLimit = upperLimit + 0.5;
    end

    % Use common bin edges for all five classes.
    binEdges = linspace(lowerLimit,upperLimit,31);

    fig = figure('Color','w','Position',[100 100 1150 650]);

    hold on;
    grid on;
    box on;

    for k = 1:numel(data)

        v = getValidValues(data{k});

        if ~isempty(v)

            histogram(v,binEdges, ...
                'Normalization','probability', ...
                'DisplayStyle','stairs', ...
                'LineWidth',1.8, ...
                'DisplayName',names{k});

        end
    end

    xlabel(yLabel,'FontWeight','bold');
    ylabel('Probability per Bin','FontWeight','bold');

    title([yLabel ' Distribution Across Five EEG Classes'], ...
        'FontWeight','bold');

    legend('Location','best');
    set(gca,'FontSize',11,'LineWidth',1.1);

    saveFigure(fig,outFolder,fileName);

end


function statsTable = makeMeanComparison(data,names,yLabel, ...
    fileName,outFolder)

    numberOfClasses = numel(data);

    ValidCount = zeros(numberOfClasses,1);
    MeanValue = nan(numberOfClasses,1);
    StandardDeviation = nan(numberOfClasses,1);
    MedianValue = nan(numberOfClasses,1);
    Q1 = nan(numberOfClasses,1);
    Q3 = nan(numberOfClasses,1);
    MinimumValue = nan(numberOfClasses,1);
    MaximumValue = nan(numberOfClasses,1);

    for k = 1:numberOfClasses

        v = getValidValues(data{k});

        ValidCount(k) = numel(v);

        if isempty(v)
            continue;
        end

        MeanValue(k) = mean(v);
        StandardDeviation(k) = std(v);
        MedianValue(k) = median(v);

        Q1(k) = calculatePercentile(v,25);
        Q3(k) = calculatePercentile(v,75);

        MinimumValue(k) = min(v);
        MaximumValue(k) = max(v);

    end

    Class = names(:);

    statsTable = table(Class,ValidCount,MeanValue, ...
        StandardDeviation,MedianValue,Q1,Q3, ...
        MinimumValue,MaximumValue);

    % Plot class-wise means with standard deviation bars.

    fig = figure('Color','w','Position',[100 100 1100 650]);

    bar(1:numberOfClasses,MeanValue);
    hold on;

    errorbar(1:numberOfClasses,MeanValue,StandardDeviation, ...
        'k.','LineWidth',1.5,'CapSize',10);

    grid on;
    box on;

    xticks(1:numberOfClasses);
    xticklabels(names);
    xtickangle(20);

    xlabel('EEG Class','FontWeight','bold');
    ylabel(['Mean ' yLabel],'FontWeight','bold');

    title(['Mean ' yLabel ' Across Five EEG Classes'], ...
        'FontWeight','bold');

    subtitle('Error bars represent standard deviation');

    set(gca,'FontSize',11,'LineWidth',1.1);

    saveFigure(fig,outFolder,fileName);

end


function q = calculatePercentile(values,p)

    % Toolbox-independent percentile calculation using
    % linear interpolation between ordered observations.

    x = sort(values(:));
    n = numel(x);

    if n == 0
        q = NaN;
        return;
    end

    if n == 1
        q = x(1);
        return;
    end

    position = 1 + (n-1)*p/100;

    lowerIndex = floor(position);
    upperIndex = ceil(position);

    fraction = position-lowerIndex;

    q = x(lowerIndex) + ...
        fraction*(x(upperIndex)-x(lowerIndex));

end


function saveFigure(fig,outFolder,fileName)

    outputPath = fullfile(outFolder,[fileName '.png']);

    set(fig,'InvertHardcopy','off');
    drawnow;

    try
        exportgraphics(fig,outputPath,'Resolution',300);
    catch
        set(fig,'PaperPositionMode','auto');
        print(fig,outputPath,'-dpng','-r300');
    end

    close(fig);

end
