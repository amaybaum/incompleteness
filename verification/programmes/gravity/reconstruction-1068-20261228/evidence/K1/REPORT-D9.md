# Critic K1 on direction 9 (heating of the rounded rule)

Own code: `k13.c`, `k14.c`, `k15.py` (15 s). "Paper": derived here. "Argued": not proved.

| Claim | Verdict |
|---|---|
| Energy identities, worst-case bound | CORRECT |
| 2/27 per active cell and tick | CORRECT (computed) |
| "Small waves can't move" | WRONG as a general statement |
| Ignition | CORRECT |
| Theorem: repeat or unlimited heating | CORRECT |
| Wave lifetime ≈ 0.25q² | CORRECT in two runs |
| Whole-number rule with exact energy | Properties CORRECT; "interacting waves" misleading |
| "Route through total energy fails" | CORRECT WITH A CHANGED STATEMENT |

Not examined: bond rounding.

## 1. Identity and bounds
I re-derived P1 to P5 and the exponents. All hold; the identity held exactly in every tick I tested.

**Which energy?** The right one. With weight 1/3 per neighbour, each wave gives (2−s)|u|² + ¼(2+s)|v|² ≥ 0. Only the constant and the chessboard have zero directions. The indefinite form belongs to weight 1, another rule (SM §4.2 says so). So heating has a clear meaning.

The bound is for √E. For E itself, double the relative error.

## 2. The heating rate

| Start | Rate (2/27 = 0.0741) |
|---|---|
| d = 1, A = 10, 16 phases | 0.0733 ± 0.0006 |
| d = 1, A = 100, 16 phases | 0.0729 ± 0.0003 |
| d = 1, A = 1,000, 40 phases | **0.0675 ± 0.0013** |
| the same, random rounding | 0.0713 ± 0.0008 |
| d = 3, side 64, A = 60, 600 ticks | 0.0737 |
| d = 3, random values 0 to 1, 0 to 2, 0 to 3 | 0.073 to 0.075 |

- The three residues are equally frequent (0.3333 each).
- In d = 3 the wave keeps amplitude and phase to 0.1%, as claimed.
- Their 0.0591 is partly chance: single runs scatter by 0.005 to 0.008. But very smooth large waves show a small **systematic** deficit. So residues aren't fully independent there.

**Small waves do move.** I started a wave with Aω = 0.11, far below their threshold 1/2, but rounded at random (d = 3). It heated at once. The wave travelled at the right speed for 600 ticks (17 periods), amplitude within 9%. The same wave rounded to nearest stood still for ever.
*Changed statement:* below Aω ≈ 1/2 a smooth wave **in cold space, rounded to nearest**, sticks. In a world that is already warm there is no threshold.

**Ignition.** A single cell of height 3 or 8 ignites empty space. Heights 1, 2 and 4 didn't within 60 ticks.

## 3. The theorem
**Correct.** I checked three points: the shifts pass through the rule (c' changes sign each tick); E doesn't change under them; the states with E ≤ C are finite in number up to shifts. The rest is "one-to-one plus finite".

It doesn't say which case is usual. Small boxes, random starts:

| Box | Repeats | Passes 60 units per cell |
|---|---|---|
| ring of 4 | 1,791 | 209 |
| ring of 8 | 22 | 1,978 |
| ring of 16 | 0 | 1,000 |
| 4×4×4 | 0 | 400 |

So repetition soon becomes rare. "No thermal state" holds for finite boxes only; the infinite net isn't covered.

## 4. The rule with exact energy
**Confirmed:** one-to-one, local, whole numbers, energy exactly kept.

**But look at what else is kept (paper; confirmed by program).**
- A move changes x_i only if w(x_i,z_i) stays the same. So **the interaction energy at every place is frozen for ever.**
- Each kind keeps its own energy. **They never exchange any.**
- A reflection only swaps two neighbouring slopes. So the list of all slopes is merely permuted. Every sum Σf(slope) is kept, not only the energy.

It is a gas of slopes that pass or bounce. The answer "yes" should read "yes, by blocking only".

**A better example (mine; checked for 300 steps and back).** Same chain, no w. Let P and Q be the second differences of x and z at a cell. If P and Q have equal parity, replace (P,Q) by (Q,−P); otherwise by (−P,−Q). It is one-to-one, local, and keeps the total energy exactly. The kinds do exchange energy: 240 and 0 became 132 and 108. Whether it carries good long waves is open.

**Stream B's theorem.** I may not open it. As quoted elsewhere, it says that the *rounded* rule has no additive energy. This rule rounds nothing, so there is no conflict.

## 5. Consequences
**Special starts or nearly all?**
- *Whole numbers:* nearly all (argued). Every random start in larger boxes heated. By reversal the same holds backwards.
- *With wrap:* nearly all states are already evenly spread, so they have no waves to lose. "Heat instead of waves" concerns the rare smooth starts.
- So a state with waves is a low point of heat in **both** time directions. Waves need a special beginning.

**"The route fails": too strong.** The mean heating in warm space is the same everywhere. It can be subtracted. What remains is chance: about 0.14/A of a wave's energy in d = 3, per wavelength cube and period, *independent of λ* (argued; my 40 runs fit the scatter formula). *Changed statement:* energy plus a constant, uniform source is a good long-wave balance in a uniformly warm world. It fails at borders between warm and cold, and as a universal source.

**For SM §4.2:**
- "Way out (i)" hopes that rounding makes the rule sample an energy shell. On whole numbers no shell lasts. With wrap, the end is an even count, not a shell.
- *In favour:* each wave gets about equal heat. So ⟨|x_k|²⟩ grows like t/sin²ω, the proposed inverse-wave-operator shape for long waves. It is a **growing transient**, not a stationary law.
- The paper's own energy drift (0.36% in 400 ticks) fits 2/27 if Aω ≈ 90.

**For fields in general.** SM §4.1 doesn't derive its wave operator from the rule. If the rule is to carry it, waves must outlive 0.25q² ticks. With q = 2¹⁶ and ticks near the Planck time that is about 10⁻³⁴ s. The age of the universe needs **q above about 5·10³⁰** (extrapolated).

## Importance
A strong negative result. **Biggest gap:** independence of residues is computed, not proved.
