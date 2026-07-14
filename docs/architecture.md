# Architecture

<p align="center">
  <img
    src="images/diagrams/ocr-pipeline.svg"
    alt="OCR pipeline from preprocessing and plate candidate scoring through character segmentation and recognition"
    width="760"
  >
</p>

`run_demo.m` locates the project root and calls `run_batch.m`. The batch
function validates models and inputs, loads each classifier by its explicit
variable name, enumerates JPG/JPEG/PNG files and delegates one image to
`processImage.m`.

`obtenerConstantes.m` centralises portable paths, resize dimensions,
morphology, thresholds and geometry. `processImage.m` coordinates ROI
proposal, model scoring, segmentation and OCR, returning a status-bearing
structure. `run_batch.m` owns filesystem output and visualisation.

The project depends on MATLAB plus Image Processing, Computer Vision, and
Statistics and Machine Learning toolboxes. The exported classifiers retain
their MATLAB function workspaces so their `predictFcn` handles can be restored.
