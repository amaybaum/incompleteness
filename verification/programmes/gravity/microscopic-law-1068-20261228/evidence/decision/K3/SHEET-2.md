# K3 sheet 2 (before running)
Q1: does nu*s^2 stay constant to s=8 and s=16 (extrapolation 1/s^2), and how many labels K does that need?
Prediction: with K >= 60 s^2, nu*s^2 = 0.04 +-20 % at s=4, 8, 16. With K=1000 at s=8 clearly more (> 25 % above the fine-label value): labels must grow like s^2, so they cost about 2 log2 s extra bits.
Two sizes of box (16x64, 16x128) at s=8. Fails if nu*s^2 rises steadily by more than 25 % from s=4 to s=16.
Q2 (d=3): can a better table reach 1/s^2? Exact integer maximum flow: for fixed E, P match labelled states A to A' with A+A' = 2c, c one of the 3 whole-number vectors nearest E/3 (sum c = E). If all labels are matched, the rounding error is at most 8/3 per event and nu ~ 0.037/s^2 on the axes; the simple table loses ~1/s of the labels. Prediction: at s=2,4 more than 99.9 % matched.
Stop: 45 s.
