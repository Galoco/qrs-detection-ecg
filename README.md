# QRS detection in ECG signals

First stages of a QRS-complex detector for electrocardiograms, following the Pan–Tompkins approach: spectral analysis of the QRS complex, an integer-coefficient band-pass filter and a derivative filter, applied to a record of the MIT-BIH Arrhythmia Database.

| | |
|---|---|
| **Date** | June 2022 |
| **Course** | Señales y Sistemas, Universidad de Buenos Aires (FIUBA), 1st semester 2022 |
| **Type** | Course project (pair) |
| **Authors** | Galileo Cofone Polack, Ramiro Sagripanti |
| **Status** | The preprocessing chain is done. The detection stages are planned (see below) |

## Academic objective

Use the tools of linear systems and the DFT on a real biomedical signal: characterise the spectrum of the QRS complex, then design and analyse the digital filters that isolate it as the first step of a detector.

## What was done

1. **Signal analysis** (`analisis_senal.m`):
   - Inspection of the ECG record and manual marking of QRS complexes.
   - Spectrum of individual QRS complexes (mean removed, FFT), to see which band the detector must keep.
2. **Preprocessing** (`preprocesamiento_senal.m`): the Pan–Tompkins band-pass, built from two recursive filters with integer coefficients, which are cheap to run in real time:
   - low-pass *H_L(z) = (1 − z⁻⁶)² / (1 − z⁻¹)²*;
   - high-pass *H_H(z) = (−1/32 + z⁻¹⁶ − z⁻¹⁷ + z⁻³²/32) / (1 − z⁻¹)*.

   For each one: pole–zero diagram, magnitude and phase response, delay, and the filtered ECG.
3. **Derivative** (`derivacion.m`): the five-point derivative *h = (1/8)·[1 2 0 −2 −1]*, which emphasises the steep slopes of the QRS complex. Frequency response and the derivative of the filtered signal.

Run the scripts in this order. They expect the ECG record `103m.mat` (variable `y`) in the same folder.

## Next steps

Complete the detector with the remaining Pan–Tompkins stages:
- squaring;
- moving-window integration;
- adaptive thresholds with search-back.

Then evaluate it against the annotated beats of the MIT-BIH database (sensitivity, positive predictivity).

## Data

Record 103 of the MIT-BIH Arrhythmia Database, available from PhysioNet under the Open Data Commons Attribution License: <https://physionet.org/content/mitdb/>. Please cite:

- G. B. Moody, R. G. Mark, "The impact of the MIT-BIH Arrhythmia Database", *IEEE Eng. Med. Biol.* 20(3):45–50, 2001.
- A. L. Goldberger et al., "PhysioBank, PhysioToolkit, and PhysioNet", *Circulation* 101(23):e215–e220, 2000.

## References

- J. Pan, W. J. Tompkins, "A real-time QRS detection algorithm", *IEEE Trans. Biomed. Eng.* 32(3):230–236, 1985.

## Private materials

Some material stays in a private companion repository (`qrs-detection-ecg-private`):

```
qrs-detection-ecg-private/
├── originales-2022/   the scripts exactly as they were exchanged in 2022 (original names and encoding)
└── revision-2023/     a later revision of the preprocessing script (full-length signal)
```

They can be requested by email: **gcofone@fi.uba.ar**.
