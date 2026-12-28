# Sheet 3 (F4): sealed before the runs
Sheet 2 results: mode 5 as predicted (nu about 1.6e-4 at T=250, a factor 3 below my formula; k^2-like). Mode 4, meant as a control that should do badly, is the BEST: nu about 2e-5; that prediction FAILED. Mode 3 loss 8.4e-4, k-independent, as predicted.
Bug: with reversed order and an odd difference of the two counts the leftover states collide by one place (labels only). Repair: round the same way for a>b and a<b.
Predictions, mode 4, kappa=1, f=8, d=2:
 a) backwards exact after the repair, d=2 and 3, also at small T with many rejections.
 b) nu*T = 0.006 within a factor 3 for T=60 and 120; Gamma ~ k^2 (exponent 1.5 to 2.5 from k=0.196 to 0.393). L=96 agrees with 64 within errors.
 c) speed factor sqrt(2d kappa... ) = sqrt(varp/(varp+varD)) = 0.894 at all T in d=2, 0.926 in d=3, the same on axis and diagonal within 0.5 %.
 d) staggered waves (k near the corner; in the basic wave rule an exact twin of the long waves): no prediction, exploratory.
Stop: total 58 s.
