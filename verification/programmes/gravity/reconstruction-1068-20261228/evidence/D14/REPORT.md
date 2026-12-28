# Direction 14: a better approximate energy for the rounded rule
From 16:39 UTC; 13 s of processor time; two sealed sheets. Proofs: `PROOFS.md`. One author, unreviewed. E = energy of the unrounded rule. d = 3.

## Answer
**The mean heating belongs to the chosen energy. The scatter belongs to the rule.**
There is a better local energy E°. It counts long waves correctly and gains nothing on average while the world heats up. Its price: it isn't positive, and it misses heat and short waves. Every quantity that counts *all* waves heats like E.

## 1. Theorems *(proved on paper)*
**Independence of residues is now proved**, for these starts: values evenly spread mod 3^T, independent from cell to cell, on top of any wave. For T ticks all rounding residues are then exactly independent, in space and time. Limit: noise 3^T buys only T ticks; infinite net.

**All candidates.** Up to bounded corrections and momentum-like parts, a finite-window quantity that stays relatively good for strong waves is Q_w = Σ_k w(k)E_k. Here w(k) is the weight of wave k, and w(0) = 1. Bounded corrections never change the long-run rate.

**Mean gain per cell and tick = (2/27) × (average of w over all waves)**, from the above starts. So, for window W (cells per axis):

| Demand | Mean gain |
|---|---|
| counts every wave within a fraction δ | at least (1−δ)·2/27 |
| never negative | at least (2/27)/(W−1)³; sharp |
| neither | can be exactly 0 |

*Mechanism:* a kick is independent of its neighbours. It adds energy only where a cell is multiplied by itself. An energy read only *between different cells* doesn't notice it.

**Scatter.** No Q_w is kept in the mean square: the variance per cell in the first tick is at least (8/27)·(noise variance)/(2W−3)³. A wave adds its own share, equal for every Q_w that counts it fully. This floor can't be removed.

**Your example** is right for positive quantities: a non-negative quantity, zero at rest, always has a higher mean in noise. A signed one can have the same mean at every noise level.

**Gap theorem (mod q).** For translation-invariant quantities with window W ≤ 19, q = 2¹⁶, even count: mean-square change per tick ≥ c × variance, with c > 0 **independent of the size of the world**. It uses the Lean torus theorem. c isn't computed and may be tiny.

## 2. Test *(simulated)*
E°: take the energy of waves smoothed over 8 cells per axis (Fejér weights); remove the self-terms.

| Start → end, energy per cell | E | positive, 8 cells | E° |
|---|---|---|---|
| wave A = 20 in weak noise, 2,000 ticks | 6.3 → 154 | 3.98 → 4.22 | **3.98 → 3.93** |
| cold space, two lumps, 200 ticks | 0.69 → 12.4 | 0.318 → 0.282 | 0.317 → 0.258 |

- Row 1: heat is 30 times the wave's energy; E° changes by 1.4% (expected scatter 2.5%).
- Row 2: E° **loses 19%**. In cold, smooth space residues are arranged, not random. No theorem covers this.
- Six weights in two further warm runs: rates within two scatters of prediction.

## 3. What OI can offer a long wave *(argued from 1, checked in 2)*
- *Quantity:* E°, smoothed over about a quarter wavelength: a fixed fraction of the wave's energy, with finite-range flow.
- *Conditions:* d = 3, warm surroundings (noise of at least one unit), wave free, no wrap (t ≪ 0.25q²).
- *Mean drift:* zero.
- *Relative scatter* per block λ³ after n periods: about (0.14/A)√n, as long as heat per cell stays below 0.7λA². For E the limit was 13A²/λ².
- So it is good for n ≪ 50A² periods. For A = q/8 and λ ≫ 1 the wrap comes first.
- *Not offered:* exactness, cold plane waves, short waves, positive energy.

## 4. Meaning for gravity
**Survives:** energy bookkeeping for long waves in warm space. A first law for exchanges of long-wave energy can hold on average, with stated scatter.
**Doesn't survive:** a universal source. A source that counts everything, heat and small bodies included, must gain 2/27 per active cell and tick; only an even gain could be subtracted. A source without gain gives heat and short waves the wrong weight, sometimes a negative one. Positive energy flow through a horizon is then not guaranteed. **"Unheated" excludes both "universal" and "positive".**

## Strongest objections
- Exact independence needs a special, noisy start; long times rest on simulation.
- The class is "quadratic plus bounded". Unbounded, non-quadratic corrections are covered only by the gap theorem, mod q and without a number.
- E° was built to ignore heat. It reads waves well; it isn't a deeper energy. All waves here are free.

## Next question
How large is c(W,q)? If it falls like a power of 1/W, almost-kept quantities exist at every scale. *Wrong* if c stays above a fixed number for all W.
