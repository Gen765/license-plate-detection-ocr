function textMatricula = reconocerCaracteres(charImgs, modelOCR, C)
textMatricula = "";

% 1. Extraer los nombres de los predictores de forma segura
% Intentamos buscar en la estructura interna del modelo
campos = fieldnames(modelOCR);
nombresVariables = {};

for i = 1:numel(campos)
    if isprop(modelOCR.(campos{i}), 'PredictorNames')
        nombresVariables = modelOCR.(campos{i}).PredictorNames;
        break;
    end
end

% Si falla la extracción automática, los generamos por defecto
if isempty(nombresVariables)
    % Esto asume los nombres por defecto que crea array2table: 'datasetFeatures1', etc.
    numFeatures = length(extractHOGFeatures(zeros(C.ocrResize), 'CellSize', C.ocrHOGCell));
    nombresVariables = compose("datasetFeatures%d", 1:numFeatures);
end

for c = 1:numel(charImgs)
    % 2. Obtener imagen y redimensionar
    img = charImgs{c};
    imgRes = imresize(img, C.ocrResize);

    % 3. Asegurar formato HOG (Letra blanca, fondo negro)
    % Como tus imágenes son logical, no usamos imbinarize
    imgBin = imgRes;

    % 4. Extraer HOG
    imgHOG = extractHOGFeatures(imgBin, 'CellSize', C.ocrHOGCell);

    % 5. Convertir a TABLA con los nombres que el modelo espera
    imgHOG_table = array2table(imgHOG, 'VariableNames', nombresVariables);

    % 6. Predicción usando la función del modelo
    resultado = modelOCR.predictFcn(imgHOG_table);

    % 7. Convertir el resultado (categorical) a texto
    textMatricula = textMatricula + string(char(resultado));
end
end
