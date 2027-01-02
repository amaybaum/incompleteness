# Sheet 1: waves that interact only through n-th differences
- Cell: 4 complex numbers (kinds 1,2; each u,v). Ring of 240 cells.
- Linear part per tick, per kind a: turn(th1), u moves +1, turn(th2), v moves -1; th1=0.6+m/2, th2=-0.6+m/2; m=0.1 (kind 1), 0.3 (kind 2). cos w = cos th1 cos th2 cos k - sin th1 sin th2; w(0)=m. Limiting speeds supplied, equal up to order m^2.
- Nonlinear part per tick: for n+1 offsets, blocks of n+1 cells; w = normalised n-th difference (binomials with signs); d = <w,psi> for each of the 4 components; d1->exp(-i(g1|d1|^2+h|d2|^2))d1, same for 2 with g2; then kinds turned into each other by angle xi(|d1|^2+|d2|^2). All else in block unchanged. g1=0.3,g2=0.6,h=0.2,xi=0.2.
- One-to-one, volume kept, N kept, sums x^j psi kept by nonlinear part for j<n. Phase symmetric. Finite reach.
- Start: noise exp(-N) (mean 1 per number), exactly stationary. No energy used. Time: ticks; length: cells; only ratios/exponents reported.
- Cases n=1,2,3. CONTROL 1: n=0 (on-site), must fade at k=0. CONTROL 2: n=1 but d taken between kind 1 at x and kind 2 at x+1 (sums of kinds mixed, masses differ): must fade at k=0.
- Measured per kind, positive band, T=60 ticks: loss E(k)=1/2 <|phi(T)-e^{-iwT}phi(0)|^2>; shift dw = -Im(e^{iwT}R)/T.
- Predictions: E(0)=0 to rounding for n>=1; exact cap E<=T^2|w(k)|^2 (1-Re T1)-like, in any case <=2T^2(n+1)... (paper bound sealed: E <= 2 T^2 p_k (n+1) with p_k=(2-2cos k)^n/binom(2n,n)/(n+1) summed over layers); log slope of E between k=0.10 and 0.45 is 2n within 0.4; dw/k^2 goes to a nonzero constant for n=1, to 0 for n=2,3 as k->0.
- Fails if a control keeps k=0, or slope wrong, or E(0) not 0.
# Second use (same laws, start not stationary): kind 1 action 1.5, kind 2 0.5; norm of kinds in low k (<0.2) and high k (>1) after 400 ticks. Prediction: high k equalise, low k don't.
