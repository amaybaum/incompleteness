SHEET-3, after the first runs. Results so far: Test A at g=0.3 missed the sealed margin (front 0.53 for 0.30, behind by 2: 0.033 for 0.092); non-zero response behind the front confirmed. BLIND2 error 8e-8 and BLIND1 1.5e-2 miss the sealed 1e-9; BLIND1 ran away (norm x 1e35).
Suspected causes: order g^4; rounding amplified by the chaotic motion.
Test A2: same world, g = 0.15 and more samples, free motion of the same noise subtracted. Prediction behind by 2: 0.0245, 0.0204, 0.0245 (axes x,y,z) times 0.76 +- 0.15 (from the trend at 0.3).
Test D2: same laws in 80-bit numbers; BLIND1 with noise size 0.15. If rounding is the cause, BLIND2 error falls by about 2000 (below 1e-9). If the error stays, the blindness claim is wrong.
Test E (formula only): order-g^2 shift when the noise has the OPPOSITE handedness (carrier A^-1), the nearest d=3 version of "opposite movers only". No prediction of size; if it is zero, that rule protects at this order.
