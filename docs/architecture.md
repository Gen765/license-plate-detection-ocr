# Architecture

```mermaid
flowchart LR
    I[Authorised image] --> P[Greyscale and smoothing]
    P --> R[Gradient and morphology proposals]
    R --> F[Geometric filters]
    F --> H1[Plate HOG]
    M1[(Plate model)] --> S[Candidate score]
    H1 --> S
    S --> B{Candidate found?}
    B -- No --> N[no_plate_detected]
    B -- Yes --> C[Character segmentation]
    C --> G[Blob geometry filters]
    G --> H2[Character HOG]
    M2[(OCR model)] --> X[Character classes]
    H2 --> X
    X --> T[CSV and diagnostic PNG]
```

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
