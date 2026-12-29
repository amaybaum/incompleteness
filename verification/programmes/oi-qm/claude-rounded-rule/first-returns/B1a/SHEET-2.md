# SHEET-2: warm main runs, 3D box L^3, q=10000 (background 5000), noise w=1 (uniform -1,0,1 on both slices)
B=1: L=16 (48 seeds), 32 (32), 64 (16), 128 (5). B=2: L=16 (24), 32 (12), 64 (4); L=128: 1 run stopped at 8 periods if budget allows.
Each run until delta>1/2 (cap 150 B^2 periods), then exact return. N also as lower bound if not reached.
Also from the same runs: heating, long-wave energy, spread of all six |k|=2pi/L travelling amplitudes at n=1,2,4,8 (noise estimate).
Resolution: L=16, B=1,2,3,4 (B=4: 8 seeds).
Prediction: mean N = 25.6 B^2 (sin w exact: slightly different at L=16), s=0 within error; heating 0.074; k-independent.
Reading as fixed in B1.md. Fit ln(mean N) vs ln L, errors from seeds.
Controls: real-number linear rule, white random r (same variance), link rounding (rule 1), all through the same measuring code or its copy.
Link prediction: <delta^2> per period ~ 1/L^2, s=2 where reached (B=1: L=16 ~170, L=32 ~670 periods).
