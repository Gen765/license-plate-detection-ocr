# 🚗 License Plate Detection & OCR

![MATLAB R2024a+](https://img.shields.io/badge/MATLAB-R2024a%2B-e16737)
[![MATLAB tests](https://github.com/Gen765/license-plate-detection-ocr/actions/workflows/matlab-tests.yml/badge.svg)](https://github.com/Gen765/license-plate-detection-ocr/actions/workflows/matlab-tests.yml)
![Computer vision](https://img.shields.io/badge/computer%20vision-HOG%20%2B%20classical%20CV-5c6ac4)

A MATLAB pipeline that finds a European-style license plate in a still image,
segments its characters and turns them into text. It uses classical image
processing and HOG features with two trained classifiers rather than a deep
learning detector.

## 🖼️ Sample inputs

The repository includes five images for running the demo. Generated plate crops,
character diagnostics and CSV results are written locally under `results/`.

| Full vehicle view | Close plate view |
| :---: | :---: |
| <img src="examples/images/eu1.jpg" alt="Sample vehicle image" width="420"> | <img src="examples/images/eu4.jpg" alt="Sample close license plate image" width="420"> |

## 🧠 Processing pipeline

```mermaid
flowchart LR
    A[Input image] --> B[ROI generation]
    B --> C[Geometric filters]
    C --> D[Plate HOG classifier]
    D --> E[Character segmentation]
    E --> F[Character HOG classifier]
    F --> G[Text, CSV and diagnostic PNG]
```

1. Convert the image to grayscale and smooth it with a Gaussian filter.
2. Build candidate regions from Sobel gradients, adaptive thresholding and
   morphological operations.
3. Filter candidates by geometry and score their HOG descriptors.
4. Segment likely character blobs inside the best candidate.
5. Classify each character and join the labels.
6. Save the status, score and recognized text, plus a diagnostic image.

The detailed flow is in [`docs/architecture.md`](docs/architecture.md).

## 📊 Original experiments

Selected experiment screenshots are kept under
[`docs/images/experiments/`](docs/images/experiments/). They cover model
selection, validation confusion matrices and character-segmentation runs. The
97.2% figure belongs only to validation of the HOG plate-candidate classifier;
it is not the end-to-end accuracy of the complete OCR pipeline.

| HOG validation | Fourier validation |
| :---: | :---: |
| <img src="docs/images/experiments/hog-validation-confusion-matrix.png" alt="HOG validation confusion matrix" width="420"> | <img src="docs/images/experiments/fourier-validation-confusion-matrix.png" alt="Fourier validation confusion matrix" width="420"> |

### End-to-end evaluation

The original project report evaluates the complete pipeline separately:

| Metric | Reported result |
| --- | ---: |
| Images evaluated | 108 |
| Plate region detected | 107/108 (99.07%) |
| IoU ≥ 0.50 | approximately 88% |
| Exact full plate | 36/108 (33.33%) |
| Exact full plate, treating `0` and `O` as equivalent | 47.22% |
| Mean Levenshtein distance | 1.65 |
| Matching output length | 75% |

See [`docs/experiments.md`](docs/experiments.md) for the interpretation and
segmentation examples. The
[`original project report`](docs/original-project-report-ca.pdf) is available
in Catalan.

### Repository structure

- `src/`: plate detection, scoring, segmentation, OCR and batch processing.
- `models/`: the two exported MATLAB classifiers.
- `examples/images/`: five sample images for the demo.
- `docs/images/experiments/`: selected model-validation and segmentation screenshots.
- `tests/`: model-independent MATLAB unit tests.
- `results/`: generated CSV reports and diagnostic images.
- `docs/original-project-report-ca.pdf`: the original project report in Catalan.

Only `results/README.md` is tracked inside `results/`; newly generated outputs
stay local. The selected experiment screenshots are versioned separately.

## 👨‍💻 Team contribution

This was a two-person team project. I trained the plate-candidate classifier,
while my teammate trained the character classifier. Both models
and the sample images are included with the contributors' permission. The
original report and selected experiment screenshots are also published with my
teammate's permission and under conditions that allow these images to be
redistributed.

## 🚀 Run the demo

The project requires MATLAB R2024a or newer with the Image Processing,
Computer Vision, and Statistics and Machine Learning toolboxes.

```matlab
run_demo
```

The demo processes the five samples and writes `results/results.csv` and one
diagnostic PNG per image. Paths are resolved from the repository root.

For a different image folder:

```matlab
addpath('src')
results = run_batch('path/to/images', 'path/to/output', false)
```

JPG, JPEG and PNG inputs are supported. A missing plate is recorded as
`no_plate_detected`, and batch processing continues.

## 🧪 Tests

```matlab
results = runtests('tests');
assertSuccess(results);
```

The tests cover portable paths, required files and the empty-candidate case.
End-to-end inference still needs MATLAB and the trained models.

### Dataset and limitations

The original training dataset is not included because it cannot be
redistributed. Model filenames and expected variables are documented in
[`models/README.md`](models/README.md).

The detector is tuned for horizontally elongated plates, processes one image
at a time and has not been evaluated on a large labelled test set. The five
sample images are examples, not an accuracy benchmark.

## 💡 What I learned

- How morphology and geometry can reduce a large set of candidate regions.
- How HOG features can support both plate and character classification.
- How segmentation errors propagate into the final OCR result.

MATLAB and its toolboxes are third-party proprietary dependencies; see
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
