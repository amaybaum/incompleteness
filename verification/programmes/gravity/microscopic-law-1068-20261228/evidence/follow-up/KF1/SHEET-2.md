# SHEET 2 (KF1), after sheet 1
Sheet 1 failed two predictions: "each value once" stayed at 0.24-1.1 for s<=32; plain rounding of labels leaves about 1/K (its cut-off tails: systematic, not random).
New question: do both improve as my paper argument says if rounding is RANDOM (no systematic error)? Kurtosis noise 24/(letters) through F1's Lemma 3b gives eta >= about 1/letters for K=1; with K labels noise/K.
Prediction: (b') each value once, random inclusion, s=64, 256: eta falls roughly like 1/s; mean below 0.107 at s=256 (three seeds).
(c') random rounding, K=5, 20 at s=8, 32: excess over the parity bound falls faster than 1/K (K 5->20 by more than 6) and falls with s at fixed K.
Failure of (b'): then F1's claim "labels are needed" is supported in practice though not proved. Stop 12 s. No further tuning afterwards.
