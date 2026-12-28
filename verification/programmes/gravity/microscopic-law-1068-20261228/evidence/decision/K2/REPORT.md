# K2 on S2: other observers and collective quantities

**Verdict.** The main results hold; no theorem is wrong. One proof needs a one-layer repair, and three statements in the report are wider than their proofs. Stop approach 2.

| Claim | Verdict |
|---|---|
| **Theorem A**, 6W, all q | **CORRECT AFTER A CHANGE** (proof only) |
| Slabs, 6W ticks | **CORRECT** |
| **Theorem B**, 14W ticks | **CORRECT** |
| Derksen-Masser, q prime; rarity; directions | **CORRECT**, asymptotic only |
| Composite q reduces to primes | **CORRECT** for joint independence |
| At least 2d+2 single cells | **CORRECT** |
| "No admissible quantity shows a lasting wave" | **CORRECT AFTER A CHANGE** |
| Devices R1-R4 | **CORRECT**; summary too wide |

**Theorem A, step 4.** For k=1 at the first layer of I, the claim uses the layer before I, where K(-1) needn't vanish. Repair: start at 2W and use floor((k+1)/2). This needs 3W-3 layers; at least 3W+1 exist. So 6W stands. Zero divisors do no harm, since g has leading coefficient ±1.

**Theorem B.** SM 4.1.2 quotes a Lean result with |t-s| >= l+1 instead of 2l. This gives **7W** instead of 14W.

**Derksen-Masser.** Coefficients (finitely many choices), partial sums and h <= r-2 are handled correctly. I didn't check S2's second route; nothing depends on it.

## Corrected statements

1. For **prime q** and fixed r, W, l, the lags at which two of r readings are linked have density zero. For **composite q** and r >= 3 this is proved only for minimally dependent collections, so not for general collective quantities. Two readings: every q.
2. For r >= 3 there is no useful bound on when the rare regime begins.
3. Devices: **in even surroundings, no box of the original width** holds anything after 1.5N ticks. The information sits in a growing region. With prepared surroundings, SM 4.1.2 has exact records.
4. B2 for slabs needs one more line: linearity, to pass from almost every content to every content.

## Does the definition exclude reasonable quantities?

| Quantity | Status |
|---|---|
| Smooth averages over regions growing with the wavelength, energy-like sums, time averages | **Included** |
| Their squares, intensities, spectra | **Included**, limits 1 and 2 |
| Any function of a region N wavelengths wide, two readings, also summed over places | Not included, but the packet's Theorem 1 limits the range to 1.5 N wavelengths: criterion 3 fails |
| Threshold, sign, phase of averages | **Not included**; closed below for prime q |
| Logic over a growing number of detectors; growing blocks with three or more readings | **Not included, open** |
| Three or more permanent recorders | **Open** |
| Residue sums mod q over growing regions | **Not included**. On a finite torus the total obeys the closed rule X'' = 2dX' - X for ever: lasting, but no wave in space |

**New (paper proof, unchecked by others).** *Let q be prime. Take finitely many averages λ^(-d/2) Σ φ(n/λ) h_n(t), with φ smooth of bounded support, h local with mean zero, lags at least 14W+l and at most a power of λ. As λ grows, averages at different ticks become jointly Gaussian and independent.* So no bounded continuous function of them shows a wave.
*Proof.* Covariances vanish exactly. A cumulant of order r >= 3 needs linked r-tuples: at most Cλ^d (log λ)^M, each weighing λ^(-rd/2). The sum tends to zero. (Vanishing variance needs a separate argument.)

## Calculations (own programs, sealed, 6 of 60 s)

- Theorem A by a dual method: last dependent offset 2W-2 for d=2 (q=2,3,5; W=2,3,4) and d=3 (q=2,3; W=3). None at 6W (tested for W=2,3, d=2). The decoupled control stays dependent.
- Averages, squares, signs (q=2, L=64 and 128): no correlation. One value of 3.3 sigma wasn't reproduced (-1.2, 0.3). Both controls correlated.

## Counterexample attempts

Detectors at spacing P=q^m (q prime), read every P ticks, obey the basic rule again, so they see only another even count. The 2d+1-cell reader is already in SM 4.1.2, so it isn't new.

## Criteria

2 and 3 fail for the proved classes; 5 and 6 fail in even surroundings. 9 and 10 are met. 1 is met, but nothing is found. 7 fails (linear rule). 4 and 8: not studied.

**Second round:** not worth its cost. Keep Theorem A for Lean and the Gaussian statement as an appendix.
