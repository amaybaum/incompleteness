# SHEET-2 (K2)
Question: do smooth averages over a wavelength-size region, and nonlinear functions of them (square, sign), keep a correlation between two ticks? (Class not literally in S2's definition: non-polynomial functions of averages.)
Paper prediction (own argument, prime q): correlations of A, |A|^2, sign(A) at lag T vanish within noise for every T>=2 (also T=2^m).
Method: q=2, d=2, torus L=64 and 128, A_t=sum cos(k n1)(-1)^x_t(n), 4 modes per sample, k=2pi*m/L.
Control that must fail: T=L (q=2: exact period of the torus rule) correlation 1. Second control: shift rule x_{t+1}(n)=x_t(n-e1): |A|^2 (complex mode) correlation 1.
Success: all |corr|<4.5 sigma. Stop 25 s.
