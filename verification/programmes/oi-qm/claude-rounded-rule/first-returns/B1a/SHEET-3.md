# SHEET-3: controls and noise spectrum
C1 linear reals (double), L=16,32 B=1 w=1, 100 and 50 periods; L=64 10: heating 0, delta < 1e-9. C2 random r white (float), L=16 (32 seeds), 32 (16), 64 (4) B=1: <d2>/n*B2 = 0.0098, N ~ 25-35.
C3 link rounding: L=8 (extra),16,32 B=1 to 1/2 or cap 400 periods: <d2>/n falls as 1/L^2; s near 2. More seeds of warm main: L=32 48, L=64 11.
S1 noise spectrum warm: long thin box 24x24x1024 (NAMED thin box), B=4,w=1, wave mode mz=8 (length 128), 4000 ticks; cube 128^3 1000 ticks; link rule the same long box.
Prediction: rounded rule total/s2 = 1 and res/s2 = 1 at all k (flat over factor 512 in k, 5.4 decades of k^2); link rule: total ~ k^2*2/... falling as k^2.
If res/s2 fell at small k in the rounded rule: gain. If it rises near wave's mode: follows the wave.
