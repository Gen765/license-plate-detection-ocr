function [charImgs, charBoxes, charMask] = segmentarCaracteres(grayIm, bestBox, C, metodo)
% Segmenta els caràcters d'una matrícula.
% Per defecte usa el mètode final: adaptive + geometria + mediana.

charImgs = {};
charBoxes = [];
charMask = [];

if isempty(bestBox)
    return;
end

% 1) Retallem i normalitzem la ROI de la matrícula
roiGray = imcrop(grayIm, bestBox);
[rH, rW] = size(roiGray);

roiNorm = imresize(roiGray, [C.targetH, round(rW * C.targetH / rH)]);
roiTexto = imadjust(im2double(roiNorm));

% 2) Binaritzem segons el mètode escollit
switch metodo
    case "adaptive"
        charMask = imbinarize(roiTexto, 'adaptive', ...
            'ForegroundPolarity', 'dark', ...
            'Sensitivity', C.charAdaptSensitivity);

    case "otsu"
        charMask = ~imbinarize(roiTexto, graythresh(roiTexto));

    case "canny"
        charMask = edge(roiTexto, 'Canny');
        charMask = imclose(charMask, strel('rectangle', [2 2]));
        charMask = imdilate(charMask, strel('rectangle', [2 1]));
end

% 3) Si la màscara surt invertida, la corregim
if nnz(charMask) / numel(charMask) > 0.5
    charMask = ~charMask;
end

% 4) Obtenim els blobs candidats a caràcter
statsC = regionprops(charMask, 'BoundingBox', 'Area');

if isempty(statsC)
    return;
end

boxes = reshape([statsC.BoundingBox], 4, []).';
areas = [statsC.Area].';

[mH, mW] = size(charMask);

w = boxes(:, 3);
h = boxes(:, 4);

relW = w / mW;
relH = h / mH;

% 5) Filtrem per posició i mides relatives
ok = boxes(:, 1) > C.margenBorde & ...
     boxes(:, 1) + w - 1 < (mW - C.margenBorde) & ...
     relH > C.relHMin & relH < C.relHMax & ...
     relW > C.relWMin & relW < C.relWMax;

boxes = boxes(ok, :);
areas = areas(ok);

if isempty(boxes)
    return;
end

% 6) Eliminem outliers amb la mediana d'alçada i àrea
medH = median(boxes(:, 4));
medArea = median(areas);

alturaOk = abs(boxes(:, 4) - medH) < C.tolHFactor * medH;
areaOk = areas >= C.minAreaFactor * medArea;

charBoxes = boxes(alturaOk & areaOk, :);

if isempty(charBoxes)
    return;
end

% 7) Ordenem els caràcters d'esquerra a dreta
[~, idx] = sort(charBoxes(:, 1));
charBoxes = charBoxes(idx, :);

% 8) Retallem cada caràcter per passar-lo a l'OCR
charImgs = cell(1, size(charBoxes, 1));

for c = 1:numel(charImgs)
    recortado = imcrop(charMask, charBoxes(c, :));
    charImgs{c} = imresize(recortado, C.ocrCharSize);
end

end
