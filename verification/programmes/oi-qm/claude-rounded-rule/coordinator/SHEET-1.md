# Coordinator's test: is the warm medium linear on average?
Made after seeing both B1 returns and B2 (so not blind).
Argument (one step, exact): if the noise makes S mod 3 uniform at every cell, the mean of r = R(S) - S/3 is (0 + (-1/3) + 1/3)/3 = 0, whatever smooth signal lies on top. Then the mean field obeys the linear rule exactly: no self-force, no binding of anything larger than the noise.
Test: lump of ones and small numbers, u = nearest whole number to A exp(-(x^2+y^2+z^2)/(2 s^2)), both slices equal, s = 3, A = 3 and 30, box 48^3, 30 ticks (front cannot meet itself before tick 24 at speed 1; small wave tails later are the same in both). Warm: independent uniform -1..1 on both slices, 96 seeds. Compare the mean field with the linear rule started from the same rounded lump: D = sum (mean - linear)^2 over the box minus the expected noise part (variance over seeds / 96), relative to sum linear^2.
Control that must show a difference: the same lump cold (no noise). Control that must show none: linear rule plus independent -1/3,0,1/3.
Prediction: warm |D| < 0.02 for both A within errors, cold D > 0.1 for A = 3.
Reading: if warm D is clearly above zero, the warm medium keeps a self-force and large bound bodies are not excluded by this argument.
