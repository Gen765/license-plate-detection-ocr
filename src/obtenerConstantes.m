function C = obtenerConstantes()
% Rutes i models — paths relatives a l'arrel del projecte
sourceDir = fileparts(mfilename('fullpath'));
projectRoot = fileparts(sourceDir);
C.projectRoot = projectRoot;
C.folderPath = fullfile(projectRoot, 'examples', 'images');
C.resultsPath = fullfile(projectRoot, 'results');
C.ocrModelFile = fullfile(projectRoot, 'models', 'trainedModel_OCR.mat');
C.mlModelFile  = fullfile(projectRoot, 'models', 'trainedModelMatriculas.mat');
C.mapping_letras = cellstr(['0':'9', 'A':'Z']');

% Preprocessat i binarització
C.gaussFilt = [5, 5];
C.gaussSigma = 1.2;
C.closeBase = [5, 20];
C.openBase = [20, 1];
C.adaptSensitivity = 0.4;
C.charAdaptSensitivity = 0.58;

% Filtres geomètrics de la matrícula
C.raMin = 2.0;       C.raMax = 7.5;
C.areaRelMin = 0.0006; C.areaRelMax = 0.06;
C.extentMin = 0.18;  C.extentMax = 1;
C.eccMin = 0.80;
C.wMinFactor = 0.08; C.wMaxFactor = 0.90;
C.hMinFactor = 0.02; C.hMaxFactor = 0.30;

% Classificador ML de matrícula
C.mlResize = [32 160];
C.mlHOGCell = [8 8];

% Segmentació de caràcters
C.targetH = 80;

% Filtre de blobs per posició i mides
C.margenBorde = 3;
C.relHMin = 0.30;   C.relHMax = 1.10;
C.relWMin = 0.005;  C.relWMax = 0.25;

% Autocalibració per mediana
C.tolHFactor = 0.3;
C.minAreaFactor = 0.28;

% Normalització per a l'OCR
C.ocrCharSize = [42, 24];
C.ocrResize = [32, 32];
C.ocrHOGCell = [8 8];

% Visualització (només afecten a la visualització del resultat)
C.cutDownThROI = 0.3;
end
