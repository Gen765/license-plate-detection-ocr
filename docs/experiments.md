# Original experiments

These selected screenshots come from the original MATLAB work and document the
original project results. They are not presented as a newly reproduced
benchmark.

## Plate-candidate classifier

Several classifiers and feature sets were compared before exporting the final
plate-candidate model. The selection capture records the alternatives, while
the model summary identifies the retained HOG classifier and its validation
metrics.

| Model comparison | Retained HOG model |
| :---: | :---: |
| ![HOG model selection](images/experiments/hog-model-selection.png) | ![HOG model summary](images/experiments/hog-model-summary.png) |

The retained HOG model reports 97.2% validation accuracy for deciding whether a
candidate region contains a plate. This number measures only that binary
classification step. It does not measure plate localization, character
segmentation or final OCR transcription.

The HOG confusion matrix records 102 correctly detected plates, six missed
plates, 108 correctly rejected non-plates and no false plate candidates in that
validation run. The Fourier experiment shows substantially more confusion
between the two classes.

| HOG confusion matrix | Fourier confusion matrix |
| :---: | :---: |
| ![HOG confusion matrix](images/experiments/hog-validation-confusion-matrix.png) | ![Fourier confusion matrix](images/experiments/fourier-validation-confusion-matrix.png) |

## Complete pipeline

The original report evaluates 108 images end to end. A plate region was found
in 107 images, but the exact full transcription rate was 33.33%. Treating `0`
and `O` as equivalent raises exact agreement to 47.22%. The complete table is
kept in the [main README](../README.md#end-to-end-evaluation).

This separation matters: strong candidate classification does not remove the
errors introduced by localization, thresholding, character segmentation and
character recognition later in the pipeline.

## Character segmentation

The first capture compares Otsu and adaptive thresholding on the same plate.
Both paths isolate seven blobs in that example, making the effect of the
thresholding choice directly visible.

![Otsu and adaptive segmentation comparison](images/experiments/otsu-vs-adaptive-segmentation.png)

The second capture records a failure case. The Otsu-based path retains one large
blob instead of separating the characters, documenting a concrete limitation
of the preprocessing stage.

![Otsu segmentation failure](images/experiments/otsu-segmentation-failure.png)

The report and screenshots are published with the teammate's permission and
under dataset conditions that allow these selected images to be redistributed.
The training dataset itself is not included. See the
[original project report](original-project-report-ca.pdf) for the full account.
