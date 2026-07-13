# Included trained models

Both trained MATLAB artefacts are included with the authors' permission. They
contain exported classifier structures and the MATLAB function workspaces
needed by their `predictFcn` handles; they do not expose image datasets as
top-level variables.

The current source expects these exact files:

- `models/trainedModelMatriculas.mat` (Genís Verge Martín): scores HOG descriptors for candidate
  plate regions; it must expose `trainedModelMatriculas` with
  `RequiredVariables` and `predictFcn`.
- `models/trainedModel_OCR.mat` (Àlex): classifies HOG descriptors for segmented
  characters; `run_batch.m` loads `trainedModel_OCR` explicitly and
  `reconocerCaracteres.m` expects a compatible `predictFcn`.

`src/obtenerConstantes.m` resolves both paths relative to the repository root.
The files were inspected as MATLAB v5 files before release. The top-level
variables are the named classifier plus MATLAB's `__function_workspace__` data
required to reconstruct exported function handles. Use `run_demo.m` from any
working directory.
