function results = run_batch(inputDir, outputDir, showFigures)
%RUN_BATCH Process an image directory, save CSV and annotated PNG outputs.

C = obtenerConstantes();
if nargin < 1 || isempty(inputDir), inputDir = C.folderPath; end
if nargin < 2 || isempty(outputDir), outputDir = C.resultsPath; end
if nargin < 3, showFigures = false; end

validateInputs(inputDir, C);
if ~isfolder(outputDir), mkdir(outputDir); end

ocrData = load(C.ocrModelFile, 'trainedModel_OCR');
plateData = load(C.mlModelFile, 'trainedModelMatriculas');
ocrModel = ocrData.trainedModel_OCR;
plateModel = plateData.trainedModelMatriculas;

files = [dir(fullfile(inputDir, '*.jpg')); ...
         dir(fullfile(inputDir, '*.jpeg')); ...
         dir(fullfile(inputDir, '*.png'))];
if isempty(files)
    error('ocr:MissingImages', 'No JPG, JPEG or PNG images found in: %s', inputDir);
end

names = strings(numel(files), 1);
statuses = strings(numel(files), 1);
texts = strings(numel(files), 1);
scores = nan(numel(files), 1);

for k = 1:numel(files)
    names(k) = string(files(k).name);
    fprintf('[%d/%d] %s\n', k, numel(files), files(k).name);
    result = processImage(fullfile(files(k).folder, files(k).name), ...
        plateModel, ocrModel, C);
    statuses(k) = result.status;
    texts(k) = result.plateText;
    scores(k) = result.score;
    saveDiagnostic(result, outputDir, showFigures);
    fprintf('  status=%s text=%s score=%g\n', ...
        result.status, result.plateText, result.score);
end

results = table(names, statuses, texts, scores, ...
    'VariableNames', {'image', 'status', 'text', 'score'});
writetable(results, fullfile(outputDir, 'results.csv'));
fprintf('Results written to %s\n', fullfile(outputDir, 'results.csv'));
end

function validateInputs(inputDir, C)
required = {C.ocrModelFile, C.mlModelFile};
for k = 1:numel(required)
    if ~isfile(required{k})
        error('ocr:MissingModel', 'Required model not found: %s', required{k});
    end
end
if ~isfolder(inputDir)
    error('ocr:MissingImages', 'Image directory not found: %s', inputDir);
end
end

function saveDiagnostic(result, outputDir, showFigure)
visibility = 'off';
if showFigure, visibility = 'on'; end
fig = figure('Visible', visibility, 'Position', [50 50 1200 420]);
cleanup = onCleanup(@() close(fig));

subplot(1, 3, 1); imshow(result.sourceImage); title('Input');
subplot(1, 3, 2); imshow(result.sourceImage); hold on;
for i = 1:size(result.candidateBoxes, 1)
    rectangle('Position', result.candidateBoxes(i, 1:4), ...
        'EdgeColor', 'y', 'LineWidth', 1);
end
if ~isempty(result.bestBox)
    rectangle('Position', result.bestBox, 'EdgeColor', 'r', 'LineWidth', 2);
end
hold off; title(sprintf('Candidates: %s', result.status), 'Interpreter', 'none');

subplot(1, 3, 3);
if isempty(result.charMask)
    imshow(zeros(80, 200, 'uint8'));
else
    imshow(result.charMask);
end
title(sprintf('OCR: %s', result.plateText), 'Interpreter', 'none');

[~, stem] = fileparts(result.imageFile);
exportgraphics(fig, fullfile(outputDir, stem + "-diagnostic.png"));
if showFigure, drawnow; end
clear cleanup;
end
