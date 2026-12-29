# SHEET 6 (I1) - law W in d=2: search for exact gliders
Surprise in 5a: d=2, block 2, A=1..2: compact debris travels (centre shift up to 28, <=12 non-zero cells). Prediction "no mobile object" was wrong.
## 6a: exhaustive: all states of ONE parity class (now-layer on even sites, next-layer on odd sites; the two classes never interact) in a 3x3 block,
 values -2..2 (5^9=1953125) for both class assignments. A state is an exact glider if state(t)=translate of state(0), t<=24, shift != 0;
 exact breather if the same with shift 0. Report the distinct gliders modulo translation, time, rotation/reflection, global sign: energy, period, shift, cells.
 And d=3: 2x2x2 block, one class, values -3..3 (7^8). PREDICTION: d=2 gliders exist with E small (<12), diagonal or axis speed <= 1/2;
 d=3: none in this window.
 CONTROL: single +1 is a breather; the same search with the hold rule replaced by floor rounding must give no exactly energy-conserving... (not needed);
 every reported glider is re-run independently in Python with big integers for 10 periods.
