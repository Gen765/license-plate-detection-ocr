# Project summary

This academic team project explores a non-deep-learning MATLAB pipeline for
locating a licence plate in a still image and converting segmented characters
into a text prediction.

- `obtenerROIs.m` combines a vertical Sobel response, adaptive binarisation,
  morphology and connected-component geometry.
- `seleccionarMejorROI.m` resizes candidates to 32x160, extracts HOG features
  and scores them with the plate classifier.
- `segmentarCaracteres.m` offers adaptive, Otsu and Canny masks, filters blobs
  and sorts retained characters left-to-right.
- `reconocerCaracteres.m` classifies 32x32 character HOG descriptors.
- `run_batch.m` provides reproducible non-interactive processing and output.

The public repository includes the authorised classifiers and five authorised
examples, while excluding the complete training dataset and academic report.
The plate model is Genís Verge Martín's contribution; the OCR model is Àlex's.
