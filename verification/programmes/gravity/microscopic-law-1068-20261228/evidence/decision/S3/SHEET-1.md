# Sheet 1 (S3): higher-order carrying on whole numbers, d=3
Law N_m: v = S x/3 - y - sum_{j=1..m} (-1)^j binom(m,j) e_j ; x' = nearest whole number to v; e' = x'-v in {-1/3,0,1/3}; registers shift (e_1'=e', e_{j+1}'=e_j), y'=x.
Question: exact inverse? How is a mode of angle w per tick heated, and the total?
Prediction: exactly one-to-one. Heat of mode w proportional to (2-2cos w)^m, slope m (0,1,2,3) within 0.15. Mean heat per cell and tick 2/27 * (1, 2, 14/3, 12) = 0.0741, 0.1481, 0.3457, 0.8889 within 5 %.
Method: rough start (uniform -5..5), boxes 24 and 48, compared with the exact linear solution of the same start (float), mode energy of the difference.
Control that must fail: m=0 must have slope 0 (no protection of long waves).
Then the finite version: all values mod q, cold start, wave amplitude q/8, wavelength 24, m=2, q=64,128,256: time until the wave is half gone. Prediction: grows like q^2 (factor 4 +-1.5 per doubling). Uniform start (even count) plus the same wave: gone within 5 ticks.
Success: slopes and totals as predicted. Stop: 30 s processor time.
