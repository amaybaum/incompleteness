# SHEET-3 (S2)
Question: slab detectors. Set U = W columns thick along axis 1, len cells long along axis 2, both slices at tick 0; U' the same at tick T, shifted by n1. Does the last dependent T grow with len? (d=2, q=2 and 3)
Prediction (Theorem A, axes tau and x1): independent for max(T,|n1|) >= 6W whatever len is; expected last dependent T about 2W. len = 6, 12, 24.
Control that must fail: remove the coupling along axis 2 (a stack of one-dimensional rules): dependent at every T for n1=T.
Method: exact rank, tools of c1.py. W=2,3; T up to 6W for W=2, up to 9 for W=3. Stop 40 s.
