# SHEET-1 (B1b) - written after a code test (seeds 1-6, L=32, B=2, w=1; L=128 2 periods), before the main runs
Estimate made beforehand. r is 0, -1/3, +1/3 for S mod 3 = 0, 1, 2; variance 2/27 if the classes are equally likely.
Exact: E(t+1)-E(t) = sum r (u(t+1)-u(t-1)). White r gives heating 2/27 = 0.07407 per cell and tick, 2/27 per mode and tick,
and |da|^2 = t (2/27)/(V sin^2 w), so in the cube mean delta^2 = 0.00975 n / a0^2 after n periods, for every L (d dimensions: ~L^(3-d)).
So N ~ 25 a0^2 periods, L^0. Long-wave energy: 18 modes, drift per period (excluding k=0) about 0.17/B^2 of start, for every L.
## Runs
W1 warm w=1, cube, q=4096, rounded rule: B=1: L=16 (40 seeds) 32 (40) 64 (20) 128 (7); B=2: L=16 (30) 32 (30) 64 (12). Seeds from 100. Stop after
   delta>1/2 and at least 8 periods; at most 400 periods (B=1: 300). Exact return of each. Any |u| > 2047 at the end is reported.
W2 warm, L=32: B = 1, 1.5, 2, 3 (20 seeds): N against B.
C1 cold, B=1,2,4,8, L=16..2048, 16 phases, as a line L x 1 x 1 with u_y,z neighbours = itself; a planar field stays planar, so this IS the cube L^3
   (checked bit by bit through a(t) in cubes L=16,32 B=2). At most 400 periods.
K  controls: rule 1 linear (cold and warm), rule 2 iid noise in real numbers, rule 3 rounding on links; warm B=1, L=16,32,64 (20,20,8 seeds), at most 60 periods.
S  noise spectrum: r summed over planes on all three axes at every tick. Warm: L=256, 800 ticks from tick 0, B=2 (|k|^2 over 4.2 decades);
   L=64, 4096 ticks (resonant power). Rules 0,2,3. Cold: lines, B=2, L=64..1024.
## Predictions
warm: s = 0 +- 0.1, N/a0^2 ~ 20-40; N ~ B^2; drift independent of L. Rule 2 the same as rule 0. Rule 3: noise ~k^2, delta at fixed n falls ~1/L.
rule 0 warm spectrum flat at 2/27 per cell. cold: noise sits on the wave (harmonics), N in periods falls with L (s about -1), guess.
## Reading
As in B1.md: Gain s>=0.3 with 95% range above 0 AND drift not rising; No gain: 95% range below 0.3; else undecided. Fit log N against log L, all seeds,
bootstrap over seeds. A verdict is void if linear rule shows heating or delta > 1e-6, if rule 2's spectrum is not flat within 10%, if rule 3's isn't falling, or a return fails.
