# B1b: does conservation improve with physical scale?  (247 of 250 processor seconds)
## Result
| background | exponent s in N ~ L^s | long-wave drift per period | reading |
|---|---|---|---|
| warm w=1, B=1, L=16..128 (40,40,20,4 runs) | -0.26, 95 % [-0.53, -0.02] | no change with L | **no gain** |
| warm w=1, B=2, L=16..64 (24,24,5 runs, q=10000) | +0.17, 95 % [-0.47, +0.74] | no change with L | undecided on its own |
| cold, B=1,2,4,8, L=16..1024 (16 phases each) | -0.94, -0.94, -1.19, -1.38; upper ends all below -0.81 | rises steeply with L | **no gain** |

After the fact I also weighted the two warm rows together: s about -0.2 +- 0.12 (one s.e.). That was not fixed in advance.
**Resolution, not scale, lengthens life**: warm L=32, B=1,1.5,2,3: N ~ B^2.03, 95 % [1.68, 2.40]. Cold L=64, B=8..256: N ~ B^1.99 [1.88, 2.09].
Mechanism (measured): in the warm background the rounding error is white noise down to the longest waves. In three dimensions white
noise gives a wave exactly the same number of periods at every wavelength; the fuller tests agree with that.

## Life of a wave (delta first above 1/2; crossing time L sqrt3 equals the period within 0.7 %, so N in crossing times is the same number)
| warm | L=16 | 32 | 64 | 128 |
|---|---|---|---|---|
| B=1 median / geometric mean N | 33 / 30 (se 11 %) | 23 / 22 (14 %) | 24 / 22 (21 %) | 21 / 15 (39 %, only 4 runs: 18.0, 23.9, 4.8, 25.2) |
| B=2 | 73 / 74 (14 %) | 96 / 94 (13 %) | 138 / 79 (67 %, 5 runs, 7..258) | - |

L=32: B=1.5: 20 / 23 (10 runs); B=3: 242 / 210 (9 runs). Scatter between runs is large (factor 10 to 50).
No crossing was extrapolated; all warm runs in the table crossed. Rounding the starting wave itself changes a(0) by up to 25 %; N/a(0)^2 gives s = -0.19 [-0.41, 0.02] (B=1), +0.17 [-0.21, 0.55] (B=2).
Cold: N is below one period for B<=8 (L=16: 0.13, 0.22, 0.46, 0.63 for B=1,2,4,8). At L=1024 delta passes 1/2 after about 3 ticks.
Cold life exceeds a period only for large B (L=64: B=16: 1.2, 64: 14, 256: about 200 periods; B=1024: over 400).

## 1. Heating
- Proved: with r = R(S)-S/3, E(t+1)-E(t) = sum r (u(t+1)-u(t-1)). (Insert u(t+1)+u(t-1) = S/3 + r; the neighbour sum is symmetric.)
- Warm: 0.0741 per cell and tick at every L, B (0.0740-0.0743); 2/27 = 0.07407 is the variance of r with classes S mod 3 equally likely.
- Relative to the wave (density B^2 sin^2 w): per period 0.0098 L^3/B^2, i.e. it grows as L^3. L=128, B=2: 16.4 per cell per period against 0.0032.
- Blocks (L=128, second period, one run): mean heat per cell is 16.37 in every block size. Scatter/mean: 3.5 (1 cell), 0.96 (2), 0.32 (4), 0.108 (8), 0.037 (16),
  0.013 (32), 0.0018 (64, only 8 blocks). Coarser blocks heat more regularly, not less.
- Cold: heating starts lower (0.0003-0.05 in the first two periods) and approaches about 0.06-0.07.

## 2. Spectrum of the rounding error (in units of 2/27; modes on the three axes)
| |k|^2 (warm, L=256, 300 ticks) | 6e-4 | 2-5e-3 | 1-3e-2 | 0.04-0.14 | 0.15-0.6 | 0.6-2.4 | 2.5-9.9 |
|---|---|---|---|---|---|---|---|
| all times | 0.93 | 1.05 | 0.97 | 1.01 | 1.00 | 1.01 | 1.00 |
| resonant w(k) | 0.45+-0.18 | 1.56+-0.45 | 0.96+-0.20 | 0.88+-0.13 | 1.03+-0.11 | 1.06+-0.08 | 0.99+-0.05 |

Warm: flat over 4.2 decades of |k|^2; no excess at the wave (all times 0.99, resonant 0.50 from one series). The two lowest resonant bins are weak (0.7 period, few modes).
Proved for one step only: noise w=1 makes u mod 3 uniform and independent, so S mod 3 is uniform and pairwise independent, so the first r is exactly white with variance 2/27.
Afterwards whiteness is a measurement.
Cold: r follows the wave. The field stays constant on planes, r is the same on a whole plane and only odd harmonics of the wave occur. Power per plane is 1.3-2
units at L=64 and 0.03-0.6 at L=256-1024 in the first period; summed over a plane it is L^2 times as harmful as independent noise.
Estimate from white noise: mean delta^2 = 0.00975 n/a0^2 after n periods for any L (box L x W x W: times (L/W)^2; d dimensions: ~L^(3-d)).
Measured a0^2 delta^2/n at n=8: 0.0098(13), 0.0112(16), 0.0133(26), 0.0103(47) for L=16,32,64,128 at B=1; B=2: 0.0078(16), 0.0083(16), 0.027(8).
The last is high by 2 s.e., 5 runs. The size-by-size values are consistent with no dependence on L but do not prove it.

## 4. Finite alphabet (warm, B=4, wave would live hundreds of periods)
| q | 32 | 64 | 128 | 256 | 512 | 1024 |
|---|---|---|---|---|---|---|
| first cell at 95 % of q/2, L=32 | 65-83 | 260-526 | 731-1221 | 1075-2093 | 2227-7444 | 3887-9021 ticks |
| L=64 (2 runs) | - | 360, 405 | 921, 1218 | 2001, 2361 | 3804, 6630 | - |

- Growth: about q^2 at small q (heat), flattening towards q^(2/3) (one mode pushes everything). The uniform mode and the (-1)^(x+y+z) mode have no
  restoring force; noise moves them as t^1.5/sqrt(V). In small boxes this, not heat, reaches the ends first.
- The wave goes with it: N = 3-4 (q=32), 11-17 (64), 14-33 (128), 21-43 (256) periods, about 1 to 50 periods after the first hit.
  Later delta stays near 1. For q=32, 64 the slice fills the alphabet evenly (<u^2>=q^2/12) after about 290 and 970 ticks (128: 2800-3500); heating then stops.
- At fixed B and q the ends are reached after a number of TICKS that does not grow like the period for large L (heat: ~q^2, estimate). So for very long waves the end of the
  alphabet comes first and N must fall as 1/L (estimate, not run).

## 5. Coarse quantities
- Long-wave energy (18 modes, k=0 excluded): best energy. Drift per period times a0^2, first 8 periods: 0.152(13), 0.151(10), 0.168(15), 0.114(12) for L=16..128, B=1;
  0.21(2), 0.22(2), 0.15(5) for B=2; white-noise estimate 0.176. Change per ln L: 0.000 [-0.023, 0.025] and -0.023 [-0.088, 0.039].
  At B=1 it drifts 12-17 % per period (L=16-64), at B=2 4-6 %: approximately kept while the heat of one period is up to thousands of times the wave's energy, but not better kept for longer waves.
- Best single quantity: the complex amplitude a of the wave. No systematic damping seen (mean Re a/a_ideal at 8 periods 0.97(3), 0.98(3), 1.08(6) at B=1; 1.02(1), 1.02(2) at B=2);
  random walk of 0.10/a0 per root period, the same at every L.
- What does help: averaging over more wavelengths sideways, i.e. more cells at the SAME wavelength. Box 32 x W x W, B=2: a0^2 delta^2/n = 0.049(17), 0.008(3), 0.0041(9), 0.0004(2) for W=16,32,64,128;
  estimate 0.039, 0.0098, 0.0024, 0.0006. This is neither the physical-scale nor the resolution test.
- Rounding on links (a different rule): total of r exactly zero, noise ~k^2, a0^2 delta^2/n = 0.0017, 0.0003, 0.0001 for L=16,32,64. There longer waves do live longer, although cells heat 6 times faster (0.445).

## 6. Packet (192x96x96, wavelength 16, Gaussian width 16, own length 26.6 cells, 800 ticks = 17 own lengths; one run each)
- Warm, B=8: overlap with the linear packet 0.993 -> 0.980. Warm, B=2: 0.879 at the start (small tails are rounded away) -> 0.828. Both cross 17 own lengths.
  But the noise is 7-9 per cell at the end: B=2 cannot be seen without knowing the packet's shape (centre from 4^3 block averages fails from tick 100); B=8 is found within about 13 cells.
- Cold, B=2: overlap 0.44 after 2 own lengths, 0.02 after 4: lost. Cold, B=8: falls to 0.59 after 4 own lengths and stays there. Cold is worse than warm also without planar symmetry.

## Controls
- Linear rule: heating 0, delta below 1e-5 printed, cold and warm. Passed.
- Independent noise -1/3,0,1/3: spectrum 0.98-1.02 in every bin; heating 0.0741; same delta and drift as the rounded rule. Passed.
- Links: spectrum 0.0098 at |k|^2=0.0096 up to 3.3; total exactly 0. Passed.
- Exact return: all runs of the rounded and link rule in the life tables at L=16-64, cold, boxes, alphabet, packets: exact. **Exception**: the four L=128 life runs were not returned (budget);
  one L=128 run was returned after 2 periods, exact. Spectrum and block runs were not returned. So the L=128 point fails the letter of the "every main run" control. With only
  the 100 returned runs (L=16-64) s = -0.24 [-0.54, 0.06]: the same reading, no gain.
- Cold: planar fields stay planar (all cells of a plane see the same sum; proved), so cold runs used a line; two full cubes (L=16, 32, B=2) gave the same N.

## Wrong predictions, surprises, failures
- Cold: predicted N ~ (B/L)^2; s is about -1 to -1.4 (life is only a few ticks, so the fit is a description, not a law). Fixed L: B^2 was right.
- Alphabet: first hit by heat predicted at 0.22 q^2; it came 2-4 times earlier. I had not foreseen the two free modes in SHEET-1.
- 7 of 60 runs of the first B=2 series (q=4096) reached the ends; repeated with q=10000. The first series gives s = 0.29 [-0.24, 0.83], also undecided.
- One B=4 run (L=32, seed 300) lost its wave after 37.7 periods, far from the ends. Its a(0) was 3.04, not 4; white noise then makes this about a 1 % event (guess). Not explained further.
- B=1, L=16-128: the range just excludes s=0 on the negative side; white noise says 0. With 4 runs at L=128 I don't read anything into it.
- SHEET-1 was written after a small code test that had already shown the heating 0.074. Planned runs were cut (L=128: 4 of 7, L=64 B=2: 5 of 12, B=1.5/3: 10/9 of 20) for budget;
  the last B=3 run was cut by the meter.
## Put in by hand
Wave, noise w=1, threshold 1/2, energy of the linear rule, energy range 1.5 k, rounded starting slices, q large enough to stay away from the ends.
## Not checked
B=2 at L=128; other w; waves along other directions; several wavelengths along the box; resonant noise below |k|^2 = 0.04 better than 30 %; the 1/L fall at the ends; cold waves with a few disturbed cells.
## Files
w.c (w_v1.c: first version, used for W1a, W1c, C1, K), pk.c, runs1.sh, runs2.sh, cold.sh, q2.sh, an.py, fit.py, spec.py, blk.py, SHEET-1/2.md + .sha, outputs *.txt. In an.py output "12 32 32" groups may mix series; fit.py separates them.
