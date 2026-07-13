classdef testPipeline < matlab.unittest.TestCase
    methods (Test)
        function pathsArePortable(testCase)
            sourceDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'src');
            addpath(sourceDir);
            C = obtenerConstantes();
            testCase.verifyTrue(isfolder(C.projectRoot));
            testCase.verifyTrue(isfolder(C.folderPath));
            testCase.verifyTrue(isfile(C.ocrModelFile));
            testCase.verifyTrue(isfile(C.mlModelFile));
        end

        function emptyCandidatesAreHandled(testCase)
            sourceDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'src');
            addpath(sourceDir);
            C = obtenerConstantes();
            [box, score, scored] = seleccionarMejorROI( ...
                zeros(20, 30, 'uint8'), zeros(0, 4), struct(), C, 30, 20);
            testCase.verifyEmpty(box);
            testCase.verifyTrue(isnan(score));
            testCase.verifySize(scored, [0 5]);
        end
    end
end
