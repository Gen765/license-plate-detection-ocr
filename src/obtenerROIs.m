function [candidateBoxes, grayIm, imArea, W, H] = obtenerROIs(im, C)
% 1) Escala de grisos
grayIm = rgb2gray(im);
[H, W] = size(grayIm);
imArea = H * W;

% 2) Suavitzat gaussià
h = fspecial('gaussian', C.gaussFilt, C.gaussSigma);
filteredImage = imfilter(im2double(grayIm), h, 'replicate');

% 3a) Sobel vertical
sobelV = fspecial('sobel')';
gradV = imfilter(filteredImage, sobelV, 'replicate');
gradV = abs(gradV);

% 3b) Close -> Obtenim rectangles blancs (la placa de la matrícula)
closeIm = imclose(filteredImage, strel("rectangle", C.closeBase));
closeIm = imopen(closeIm, strel("rectangle", C.openBase)); % "tallem" la matrícula verticalment a dreta i esquerra per separarla d'altres objectes

% 4a) Binaritzem per Otsu
T = graythresh(gradV);
bw = gradV > T;

% 4b) Birnaritzem adaptativament
Tb = imbinarize(closeIm,"adaptive", "Sensitivity", C.adaptSensitivity);

% 5) Netegem la imatge binaritzada amb Otsu (filtre close open per eliminar soroll pepper y bwareaopen per eliminar soroll salt)
closeW = max(20, round(W * 0.05));
openW  = max(5,  round(W * 0.012));
bw = imclose(bw, strel('rectangle', [3, closeW]));
bw = imopen(bw, strel('rectangle', [3, openW]));
bw = bwareaopen(bw, round(0.00025 * imArea));

% 6) Etiquetem les ROIs obtingudes (candidates a ser matrícules)
statsBW = regionprops(bw, 'BoundingBox', 'Area', 'Extent', 'Eccentricity', 'Centroid');
statsTb = regionprops(Tb, 'BoundingBox', 'Area', 'Extent', 'Eccentricity', 'Centroid');
stats = [statsBW; statsTb]; % Obtenim les stats ROIs obtingudes amb Otsu i les juntem amb les obtingudes de la binaritzación adaptativa

candidateBoxes = [];

for i = 1:length(stats)
    bb = stats(i).BoundingBox; % [x, y, w, h]
    ra = bb(3) / bb(4);
    areaRel = stats(i).Area / imArea;
    extent = stats(i).Extent;
    ecc = stats(i).Eccentricity;

    % Filtrem per característiques
    raOk = ra > C.raMin && ra < C.raMax;
    areaRelOk = areaRel > C.areaRelMin && areaRel < C.areaRelMax;
    extentOk = extent > C.extentMin && extent < C.extentMax;
    eccOk = ecc > C.eccMin;
    bbOk = bb(3) > C.wMinFactor * W && bb(3) < C.wMaxFactor * W && bb(4) > C.hMinFactor * H && bb(4) < C.hMaxFactor * H;

    ok = raOk && areaRelOk && extentOk && eccOk && bbOk;

    if ok
        candidateBoxes = [candidateBoxes; bb];
    end
end
end
