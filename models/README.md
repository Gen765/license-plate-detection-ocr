# Trained models

The inference pipeline expects two MATLAB classifier exports:

- `trainedModelMatriculas.mat`, trained by Genís Verge Martín, scores the HOG
  descriptor of each plate candidate. It exposes `trainedModelMatriculas` with
  `RequiredVariables` and `predictFcn`.
- `trainedModel_OCR.mat`, trained by Àlex, classifies HOG descriptors for
  segmented characters. It exposes `trainedModel_OCR` with a compatible
  `predictFcn`.

Both files are included with the contributors' permission. They contain the
exported classifiers and the MATLAB function workspaces required by their
prediction functions; the training images are not embedded in them.

`src/obtenerConstantes.m` resolves the filenames relative to the repository
root, and `run_demo.m` provides the quickest way to load and use them.
