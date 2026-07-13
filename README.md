# License Plate Detection & OCR

MATLAB pipeline for detecting a European-style licence-plate region in a
still image and recognising its segmented characters. It combines classical
image processing, HOG descriptors and two exported machine-learning models.

> Academic team project by Genís Verge Martín and Àlex.

## What is included

- `src/`: ROI generation, scoring, segmentation, OCR and batch orchestration;
- `models/`: the two authorised exported classifiers;
- `examples/images/`: five authorised demonstration images;
- `tests/`: model-independent MATLAB unit tests;
- `results/`: generated CSV and diagnostic images (ignored by Git).

The complete training dataset and academic report are deliberately excluded.

## Pipeline

1. Convert to greyscale and smooth with a Gaussian filter.
2. Generate candidate regions from Sobel gradients, adaptive thresholding and
   morphology.
3. Filter candidates geometrically and score their HOG descriptors.
4. Segment character blobs with adaptive thresholding and geometry filters.
5. classify character HOG descriptors and concatenate their labels.
6. Write a status, score and recognised text to `results/results.csv` and save
   one diagnostic PNG per input.

See [`docs/architecture.md`](docs/architecture.md) for the detailed flow.

## Requirements

- MATLAB R2024a or newer (the release workflow uses the current hosted MATLAB);
- Image Processing Toolbox;
- Computer Vision Toolbox;
- Statistics and Machine Learning Toolbox.

## Demo

Open the repository in MATLAB or MATLAB Online and run:

```matlab
run_demo
```

The launcher derives all paths with `mfilename('fullpath')` and `fullfile`, so
it works from any current directory. The demo processes all five examples,
does not pause for input, and creates `results/results.csv` plus diagnostic
PNGs.

## Batch mode

```matlab
addpath('src')
results = run_batch('path/to/authorised/images', 'path/to/output', false)
```

Supported input extensions are JPG, JPEG and PNG. A no-detection case is
recorded as `no_plate_detected`; it does not crash downstream segmentation.
Only process images you are authorised to use.

## Tests

```matlab
results = runtests('tests');
assertSuccess(results);
```

The tests verify portable paths, included artefacts and safe handling of an
empty candidate set. GitHub Actions runs them with MathWorks' hosted actions.
End-to-end model quality still requires executing `run_demo` in MATLAB.

## Models and authorship

- `trainedModelMatriculas.mat`: trained by Genís Verge Martín.
- `trainedModel_OCR.mat`: trained by Àlex.

Both files and the example images are published with permission. A structural
inspection found only each exported classifier and the MATLAB function
workspace required by its prediction function; no image dataset is exposed as
a top-level variable. Details are in [`models/README.md`](models/README.md).

## Verification and limitations

The source, paths, empty-detection behavior and test structure have been
reviewed. This environment has no local MATLAB runtime, so end-to-end
inference results are not claimed until `run_demo` completes in MATLAB Online.
The geometry is tuned for horizontally elongated plates, recognition is
image-by-image, and no accuracy metric is claimed from the five demo images.

## Licence and third-party components

Publication permission does not by itself establish permission to relicense
all team work, so no blanket open-source licence is asserted. MATLAB and its
toolboxes are proprietary dependencies. See
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
