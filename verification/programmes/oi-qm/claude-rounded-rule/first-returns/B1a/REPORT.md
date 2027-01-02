# REPORT B1a: does conservation improve with physical scale?
## Result
**Warm: no gain. Cold: no gain (life falls with L).** At fixed B, q and background a longer wave does not live more periods.
Life grows only with B (about B^2), that is with resolution. At a small fixed alphabet, longer waves live fewer periods.
Life N in periods; in crossing times L sqrt3 the numbers are the same within 0.4 %. `final.txt` holds the table behind this.

## 1. Warm (w=1, q=10000, box L^3), simulation, every run returned exactly
| B | L=16 | L=32 | L=64 | L=128 | s, 95 % |
|---|---|---|---|---|---|
| 1 | 34.8 (48 runs) | 39.9 (64) | 33.4 (17) | 24.9 (6) | -0.06 [-0.34, 0.18] |
| 2 | 116 (24) | 125 (24) | 138 (5)* | at least 4-6 (9) | 0.12 [-0.29, 0.49] |
| 3 | 197 (12) | 173 (6) | - | - | -0.19 [-1.2, 0.8] |
N = summed periods / number of runs that reached delta>1/2; single runs scatter by 70 %.
*One of these runs (N=272) touched the end of q=10000; without it the mean is 104.
- Reading on N alone: B=1 no gain; B=2 and B=3 undecided. Pooled over B (chosen after seeing the data): s = -0.01 [-0.2, 0.2].
- Sharper measure, from the scatter of the six travelling amplitudes with |k|=2pi/L (212 runs, B=1,2,3):
  <delta^2> B^2 per period = 0.0095, 0.0107, 0.0088, 0.0106 at L=16,32,64,128 (n=4). As an exponent: s = -0.03 [-0.12, 0.08];
  n=2: 0.00 [-0.09, 0.09]; n=8: 0.05 [-0.04, 0.17]. This assumes the empty modes get the same noise as the wave's; their ratio is 0.9-1.4, no trend.
- Long-wave energy (19 modes, k=0 included), relative gain per period, n=8:
  B=1: 0.124(10), 0.132(11), 0.117(17), 0.197(39) for L=16..128; change per doubling of L +0.006(8).
  B=2: 0.041(5), 0.026(4), 0.032(13); at n=4, L=128: 0.036(9). It neither grows nor falls with L.
- Resolution at fixed L: N/B^2 = 35, 29, 22 (L=16) and 40, 31, 19 (L=32) for B=1,2,3; compatible with B^2, the last points are weak.
**Estimate that explains it (not a proof).** If r is white with variance 2/27, a kick changes the amplitude by r_k/(2 sin w), so
<delta^2> = (2/27) T/(L^3 B^2 sin^2 w) = 0.0098 N/B^2. The L^3 cells averaged cancel exactly the period (L) and the softness 1/sin^2 w (L^2).
Three dimensions is the marginal case. Mean N = 25.6 B^2 expected; found 20-40 B^2; the random-r control gives the same excess.

## 2. Cold (planar start, exact one-dimensional reduction, 48 phases, 16 for L=256,512)
Short proof of the reduction: equal values in each y-z plane give S = 4u + u_left + u_right, equal in the plane; so planar stays planar.
| B | L=16 | 32 | 64 | 128 | 256 | 512 | s over 16..128, 95 % |
|---|---|---|---|---|---|---|---|
| 1 | .139 | .083 | .056 | .033 | .008 | .004 | -0.69 [-0.94,-0.44] |
| 4 | .56 | .22 | .042 | .016 | .014 | .011 | -1.75 [-2.4,-1.1] |
| 16 | 13.5 | 1.26 | .55 | .085 | .011 | .008 | -2.3 [-3.4,-1.3] |
| 32 | 46 | 8.1 | 2.7 | .49 | .047 | .006 | -2.1 [-2.7,-1.6] |
| 64 | 126 (some bounds) | 41 | 9.9 | 2.7 | .58 | .084 | -2.0 [-3.3,-0.7] (32..128) |
(geometric means; B=2,8,128,256 in out1b.txt.) **Reading: no gain at every B tested, 1 to 64.**
- N depends almost only on slope sigma = 2pi B/L: about 0.25 sigma^2 for sigma>3, below one period for sigma<1.5. At fixed slope, N does not change with L.
- Reasons: a planar error is the same over L^2 cells, so it does not average out. And on a flat stair S=6u or 6u+-1 gives R=2u: no force at all.
- This is partly a product of perfect symmetry. One cell changed by 1 lengthened life in 19 of 20 pairs with a common start (the other pair hit the 100-period cap both times): B=16, L=16: 4-22 -> 13 to over 100;
  L=32: 0.7-3 -> 7-27; B=64, L=32: 17-69 -> over 100.
- Sparse +-1 on 1/200 or 1/20 of the cells (B=2): L=32: 0.1-60+ and 53-60+; L=64: 0.2-60+ and 0.1-60+. Not ordered; not understood; 4 runs each.

## 3. Heating
- Warm: 0.07406(1) per cell and tick at L=128, 0.07423(13) at L=16; 2/27 = 0.07407. No dependence on L or time. Never saturates before the ends.
- Relative to the wave's energy B^2 sin^2 w: per period at B=1 a factor 41 (L=16) and 2.1e4 (L=128), growing as L^3. The wave's energy density is buried within ticks.
- Blocks (B=4): relative spread of block energy falls from 3.6 (1 cell) to 0.001 (64^3), about b^-1.5, but the mean drift is the same in
  every block: L=64 1.56 -> 9.80 per cell after one period, L=128 1.44 -> 17.9. Coarse blocks do not cure heating.

## 4. Noise spectrum (box 24x24x1024, a NAMED thin box; k from 0.0061 to 3.05: factor 500, 5.4 decades of k^2; 4000 ticks)
- Warm: power summed over time / (2/27) = 0.96-1.02 at every k: flat. At the resonant frequency 0.56-1.7, scatter as expected from 2-12 samples, no trend.
- Cold: only on the wave's k and its odd multiples (exactly zero elsewhere); about 1000 times white on each odd multiple
  (8x8 cross-section): all power sits in 1/16 of the modes, times the planar factor 64. Among those multiples it is roughly even.
- Link rounding: falls as k^2 (0.0010 at k=0.031, 4.0 at k=3.05).

## 5. Finite alphabet (warm, B=2, background q/2)
| q | ends reached, ticks (L=16,32,64,128) | N | s, 95 % |
|---|---|---|---|
| 32 | 90, 101, 99, 86 | 6.5, 4.2, 2.2, 1.04 | -0.87 [-0.94,-0.78] |
| 64 | 243, 359, 460, 460 | 12.7, 10.9, 7.3, 3.9 | -0.53 [-0.64,-0.42] |
| 128 | 616, 869, 1539, 1808 | 25.8, 21.8, 23.9, 13.8 (one run) | -0.18 [-0.34,-0.01] |
| 256 | 1172, 2331, 2678, - | 40, 52, 30, - | -0.07 [-0.26, 0.13] |
- Ends reached after about 0.1 q^2 ticks in large boxes; earlier in small boxes at large q (suspected cause: the uniform and checkerboard modes run off as t^1.5).
- The wave survives the first contact for a while (q=32, L=64: contact at 0.9, N=2.2 periods) and is then lost.
- The tick limit is fixed by q, the period grows as L: the largest L always loses. Even at q=10000 it comes: heat alone needs about 1e7 ticks (estimate),
  the uniform run-off of a finite box came earlier (one L=64 run, within 3e4 ticks).
- Cold B=4: ends after 252, 88, 44-124 ticks (q=32) and 1088, 288, 112-252 (q=64) for L=16,32,64; q=128, L=32 not within 30 periods.

## 6. Is something coarse kept?
- Total energy: no. Long-wave amplitude and long-wave energy: kept for about 25 B^2 periods, relative drift per period independent of L.
- Best with scale: uniform velocity, the mean of u(t)-u(t-1). Its rms change over one crossing time: 0.0207, 0.0134, 0.0034, 0.0029 at L=16,32,64,128
  (24,12,6,3 runs), expected 0.358/L. At fixed velocity its relative drift falls as 1/L. But it is no wave, and a steady velocity V runs through
  the alphabet in q/V ticks, so at fixed q it cannot be used for unlimited time. Under link rounding it is exact (0 found; proof: opposite links cancel).
- Raising B with L (fixed slope) gives N growing about as L^2 (B=1,L=16: 35; B=2,L=32: 125). That mixes scale and resolution and needs larger q.

## 7. Packets (w=1, B=2, q=10000, one run each, exact return)
- Slab (localized along z only; box 64x64x512, lambda 32, sigma 40): 24.4 own lengths; overlap with the linearly carried packet stays 0.98-1.05; centre right within 14 cells.
  Heat is then 297 per cell against at most 0.05 for the packet: visible only by summing over 4096 cells of cross-section and a band of k.
- Localized in all directions (128^3, lambda 16, sigma 24): 15.1 own lengths, overlap 1.04-1.08; it spreads as under the linear rule.
  Late peaks partly come from the periodic box. No binding is seen or claimed.

## Controls
- Linear reals: L=16,32,64: heating 0, delta < 3e-12. Pass.
- Random r (-1/3,0,1/3): N = 29.6(4.9), 51(8), 25(9) at L=16,32,64; <delta^2> per period 0.0104, 0.0123, 0.0122: like the warm rule. Pass.
- Link rounding: per period 0.0069, 0.0014, 0.00032 at L=8,16,32: s = 2.2 [1.8, 2.6]; N=46, 163 at L=8,16. So the method would have seen a gain. Pass up to 64 periods;
  later data at L=32 are VOID (the checkerboard mode, fed by large short-wave noise, overran the 16-bit range).
- Return: exact in all integer runs. 3D program equals a separate numpy version (4 cases, one with wrapping) and cold.c (3 of 4 equal, the fourth differs by one tick: check interval 3 ticks).

## Wrong or changed
- SHEET-1 had a fault: 32 phases were one phase for L>=32. Redone as SHEET-1b; only that is used.
- Predicted s=-1 for all small q: true near q=32 only; ends time ~q^2 independent of L failed for small boxes. Guess for sparse noise failed.
- N came out above 25.6 B^2 at L=16-64, partly from checking 16 times per period.
## By hand, not checked
- By hand: w=1, axis waves, travelling start, phases/seeds, delta>1/2, resonance taken at the linear w. a(0) is measured including the initial noise.
- Not checked: L>128 warm, tilted waves, other w, B=2 to full life at L=128, whiteness of r beyond the measured modes, correlation of r with the wave.
- A few text-parsing scripts (under a second) ran outside the meter. Metered use: 270 of 300 s.
Files: b1.c, cold.c, real.c, packet.c, fit.py, final.py, check.py (used b1v.c), r*.sh, SHEET-0..7, out*.txt, spec*.txt, c2.txt.
