# Critic K1 on direction 14 (a better approximate energy)

Own code: `k21.py`, `k22.py` (12 s). "Paper": derived here. "Argued": not proved.

| Claim | Verdict |
|---|---|
| Theorem 1, exact independence | CORRECT |
| Mean gain (2/27)·w̄, both lower bounds | CORRECT for the class |
| "All candidates" | Too strong |
| Theorem 5, scatter | CORRECT |
| E° has no mean gain in warm space | CONFIRMED |
| Theorem 7, gap | CORRECT; it says little about long waves |
| "Unheated excludes universal and positive" | Exact in the class; "positive" costs very little |

## 1. Theorem 1
I checked it line by line. The top digit enters through S^{t+1}. Carries and borrows use lower digits only. S has no zero divisors mod 3 on the infinite net. Given one cell, or two for d ≥ 2, enough other cells remain.
*Own exact test* (all 9⁶ noise values, d = 1, on top of an arbitrary fixed wave): the mean gain at a cell is exactly 2/27 in tick 1 and in tick 2.

**A small gain:** the wave needn't be a multiple of 3^T. Any fixed wave plus even noise 0 … 3^T − 1 will do *(paper)*.

**What is now proved, and what isn't**
- The *rate* 2/27 is proved, for the first T ticks, from noise of width 3^T.
- **Long heating isn't.** The noise put in has energy (9^T − 1)/6 per cell; the proved gain is 2T/27. That is at most 6% of the noise (T = 1), and about 1% for T = 2.
- *Weakly warm space:* noise −1, 0, 1 gives one tick. The rest is simulation.
- *OI's finite alphabet:* the digits work only without wrap. With q = 2¹⁶ that allows roughly 8 ticks. The even count mod q isn't even mod 3^T, and wraps occur at once.
- So D9's lifetimes remain computed.

## 2. The lower bounds
**Correct:** the source formula, w̄ ≥ 1 − δ, and w̄ ≥ (W−1)⁻³ with Fejér weights as the sharp case.

**Hidden limits**
- "All candidates" means *quadratic plus linear plus bounded*. The natural corrections are left out: a content times a function of residues. Their size grows with the amplitude, yet they are negligible for strong waves. REPORT admits this only under objections.
- *Argued:* the mean bound extends to them. If the periodic factor has period 3^D, its mean in a white state doesn't drift. The scatter bound doesn't extend this way: such corrections might lower the scatter.
- The bounded term 2C is beaten only after about 27C/w̄ ticks: 14,000·C ticks for W = 9 and (W−1)⁻³. That needs astronomically large noise.

## 3. The unheated energy
Own runs, d = 3, side 32, wave A = 20; change of energy per cell:

| Start | E | positive, 8 cells | E° (start) |
|---|---|---|---|
| noise ±1, 600 ticks, 12 runs | +44.5 | +0.110 | +0.023 ± 0.018 (6.59) |
| noise ±1 in one half, ±12 in the other, 300 ticks, 12 runs | +22.2 | +0.037 | −0.007 ± 0.011 (6.66) |
| **cold plane wave**, 600 ticks, 8 runs | +41 | +3.7 | **+3.7, single runs scatter by 5.8** (6.65) |
| cold lump, 60 ticks, 8 runs | +3.4 | −0.020 | **−0.026 ± 0.005** (0.434) |

- The scatter formula holds: 80 further runs give 0.93 and 0.99 of it for steps of 30 ticks.
- **Is it a real alternative?** As bookkeeping for long waves in warm space, yes. It isn't conserved: it does a random walk without drift.
- It is a *filter*, not a hidden energy.
- In cold space it fails, sometimes completely.

## 4. The gap
**It follows.** Both forms see only windows that a side of 2W + 3 can hold. This matches the Lean theorem's conditions; W ≤ 19 fits q = 2¹⁶.

**What it means physically: less than it seems.**
- It concerns the *total* of a quantity, in the even count, where contents are spread over the whole alphabet and wraps are common. There the ordinary E has mean-square change 1.5 times its variance in **one** tick. Two unrelated values would give 2.
- So it isn't a loss rate for a long wave's energy. Long waves live in unwrapped states, which are vanishingly rare in this count.
- It bounds one tick. A steady loss doesn't follow, because after a tick the quantity has a wider window.

## 5. "Unheated excludes universal and positive"
- *Universal:* exact within the class. Counting all waves within δ < 1 forces a gain.
- *Positive:* exact, but misleading alone. A positive energy with 8-cell smoothing heats only 512 times more slowly than E. In my run it gained 1.7%; E grew fivefold.

> *Fairer:* a universal energy must heat at nearly the full rate. A positive long-wave energy must heat too, but only at (2/27)/(W−1)³, which is negligible for wide smoothing.

So positivity isn't the real obstacle. **Universality is.**

## 6. The programme's statement
**One word can go: "evenly".** For E uneven heating couldn't be subtracted. For E° there is nothing to subtract: my half-and-half world shows no drift.

> *Proposed:* "Energy bookkeeping works for free long waves in surroundings that are warm **everywhere**, evenly or not, for a smoothed energy that ignores heat and short waves; it has scatter but no mean drift (rate proved only for special noisy starts). It fails at cold regions. It can't serve as a universal source: within the class examined, anything that counts all waves heats at 2/27 per active cell and tick."

## Importance
A clear, tested positive result on OI's own rule. **Biggest gap:** proof for weak noise and long times.
