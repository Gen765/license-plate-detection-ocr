function [bestBox, bestScoreML, scoredBoxes] = seleccionarMejorROI(grayIm, candidateBoxes, modelo, C, W, H)
    nCandidates = size(candidateBoxes, 1);
    scoredBoxes = zeros(nCandidates, 5); % [x, y, w, h, scoreML]
    bestBox = [];
    bestScoreML = NaN;

    if nCandidates == 0
        return;
    end

    for i = 1:nCandidates
        bb = candidateBoxes(i, :);

        % 1) Retallem la ROI candidata dins la imatge
        x1 = max(1, floor(bb(1)));
        y1 = max(1, floor(bb(2)));
        x2 = min(W, ceil(bb(1) + bb(3) - 1));
        y2 = min(H, ceil(bb(2) + bb(4) - 1));

        roiGray = grayIm(y1:y2, x1:x2);

        % 2) Extraiem HOG i classifiquem la ROI
        imgResized = imresize(roiGray, C.mlResize);
        datosHOG = extractHOGFeatures(imgResized, 'CellSize', C.mlHOGCell);

        tablaROI = array2table(datosHOG, ...
            'VariableNames', modelo.RequiredVariables(:)');

        [~, predScores] = modelo.predictFcn(tablaROI);
        scoredBoxes(i, :) = [bb, predScores(1)];
    end

    % 3) Seleccionem la ROI amb millor puntuació
    [bestScoreML, idx] = max(scoredBoxes(:, 5));
    bestBox = scoredBoxes(idx, 1:4);
end
