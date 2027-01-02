# SHEET 1 (KF1)
Q: Is F1's reading "every value counted equally => eta >= 0.107; unequal label numbers needed" true beyond consecutive values, and are ~90 digits of labels per number really needed?
Exact minimum of eta over all one-to-one tables, d=2 (opposite sorting in each sector (E,P1,P2)), weights g(n) on integers:
 (a) consecutive equal values (control, must stay near 2/5); (b) UNEQUALLY SPACED values, each counted ONCE, no labels: value n included when the running sum of exp(-n^2/2s^2) passes a new whole number (sigma-delta), and a random-inclusion variant; (c) labels g=round(K exp(-n^2/2s^2)) with K=2,5,20,1000.
Prediction: (a) 0.40-0.45. (b) eta falls towards 0 as s grows, at least like 1/s (random), below 0.107 at s=16. (c) eta*s^2 close to 1/4 once K is of order sqrt(s), i.e. K~5-20 at s=16; no additional 1/K term.
 parity bound: every value >= 2 P(E odd)/<q^2>.
Second: d=3, K=1 random inclusion, optimal assignment (Hungarian) in sampled sectors, s=3,6. Prediction eta*s^2 of order 1 (lower limit 2/9), so falling with s.
Failure: (b) stays above 0.107 at s=16 => F1's stronger wording stands. Stop: 18 s total. Several s and cut-offs replace box sizes.
