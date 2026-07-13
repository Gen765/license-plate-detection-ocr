# Results and verification

## Verified during release preparation

- Both model files are MATLAB v5 files and load structurally with the expected
  top-level classifier names.
- `trainedModelMatriculas` exposes `predictFcn`, `RequiredVariables`,
  `ClassificationKernel`, `About` and `HowToPredict`.
- `trainedModel_OCR` exposes `predictFcn`, `RequiredVariables`,
  `ClassificationSVM`, `About` and `HowToPredict`.
- The only additional top-level item in each file is MATLAB's
  `__function_workspace__`, required by exported function handles.
- Paths are derived from the repository root; no absolute user path is used.
- Empty candidate sets return `no_plate_detected` without entering character
  segmentation or OCR.

## Evidence boundary

No local MATLAB runtime was available while preparing this release. Therefore
the repository does **not** claim a measured accuracy, precision, recall,
runtime or successful text for the bundled images. Run `run_demo` in MATLAB
Online to generate the missing end-to-end evidence under `results/`.

The five authorised images are demonstration inputs, not a labelled benchmark.
The complete training dataset and academic report are not published.
