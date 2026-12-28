# Second critic: surroundings, errors, Lean statements
28 December 2026. On paper; own program `k2.py`. For D, claims and proofs share one file, so my derivations are independent, not blind.

| Claim | Verdict |
|---|---|
| D2 one-to-one whole | right with a change |
| D3 erasing observer | formula, limits right; "both halves refuted" needs a change |
| D4 two bits exactly | right |
| D5 generality | right with a change; the 3D guess can be proved |
| D6 forming, gain α > 1/2, test α ≤ 1/4 | right; one addition |
| D6 "selection never rewards keeping the past" | right with a change |
| D6 log2(1/p) | right with a change |
| E3, constant 14 | right as far as checked |
| E4, ε < 1/121 | right |
| E table: gradual records in E3 | right with a change |
| FORMATION | claims too much in five places |
| AUTONOMY | claims too much in two places |
| `CellsCompany`, `CellsNotLocal`, `CellsUndoNeeded`, `additive_gap` | statements right, not vacuous; docstrings need small changes |

## 1. Surroundings

*(a) The number 1/2 does govern what the erasing observer leaves behind.* By D's formula the kept information is bounded for α > 1/2 and grows without bound for α ≤ 1/2. For c = 0.8, G_t after 10, 100, 1,000, 10,000 ticks is 2.2, 6.1, 10.3, 14.6 at α = 1/2, but stops at 0.60 at α = 1. So "false in both halves" holds only if "keeps" means "fixes the past". Say: *the first half is false; the second is false as "fixes the past", but true, for this observer, as "the kept amount grows without bound".*

*(b) Selection and retention share a threshold.* In given surroundings, survival doesn't depend on what the outside keeps. Across surroundings the two go together. If any input 1 is fatal, the gain is ∏(1+ε_jε_{j+1})², unbounded exactly for α ≤ 1/2, where late marks are readable. For c = 0.8, 10,000 ticks: 28,526 at α = 1/2, 1.52 at α = 1. Such survivors sit mostly where the past is kept. Say: *selection never rewards keeping the past for its own sake; it may favour the same surroundings for another reason.*

**D2.** Needs finite memory (FORMATION omits it), with coins and memory counted in the whole.

**D3.** I derived the formula; enumeration (t ≤ 3) agrees. *The sketched step can be closed.* A function of the window has input coefficients k_s, periodic in s. Given the field, neighbouring terms cancel unless k_s ≠ k_{s+2}. If they differ, ever more pairs contribute, each with bias at most 2c/(1+c²) < 1, so the function becomes fair. If they never differ, it is a sum of the current and previous values at the two ends. The current ones are known outside (one bit per side); the previous ones depend on one far bit and become fair. So I(A;Y) → 2.

**D4.** Right. Numerically the error stalls at 0.076, within D's margin. Width 2s suffices for *some* decoder; the best needs about 4s.

**D5.** "Diverges" must mean: the sum over D_s grows without bound with age s. *The 3D value is provable at ages s = 2^k.* The larger part of D_s consists of the sums ∑_{j<k} ±2^j e_j, all different (parity fixes the axis at each step). Within distance 2^m lie at least 6^m and at most 27·6^m of them, and the smaller part adds a geometric series. So the sum behaves like ∑ 6^m 4^{−αm}: threshold log2(6)/2 ≈ 1.29. Other ages: open.

**D6.** *Forming:* every window function traces back to a bit at distance about τ−R, so its bias vanishes. *Test, α ≤ 1/4:* needs an unlimited record of inputs. *log2(1/p):* this is the relative entropy, exact only if the starting world alone fixes success. With private coins it is an upper bound.

## 2. Errors

**E4.** Every step holds. Always name its conditions: exact disc, small steps from nothing, quiet start, undoing of every step. 1/121 uses the quantum δ; a two-number world need not have it.

**E3.** I rederived the half-turn errors 20δ and 3δ (except the harmless 24ε), the undoing error, 28(D+1)δ, 125(D+1)δ, the equal weights, step 6 and the final sum. All match the program. *Change:* say that D counts the total probability too, so D ≥ 16. For growing D the program only samples; the argument is a sketch.

**Gradual records in E3.** Quiet starts come out up to δ(ε)+ε. The *opposite* perfect start follows only up to δ(ε)+2ε. Use that, or assume both starts.

**FORMATION, changes**
1. Points (a) and (b).
2. "If the observer erases": shown for *one* erasing observer.
3. Finite memory (D2).
4. log2(1/p) as above.
5. The criterion needs biases bounded away from 1.

**AUTONOMY, changes**
1. "No register can hold": only *additive* registers, with inputs written additively, as the Lean text says.
2. "Steps on two bits": *one-to-one* steps.

*Right:* additive protection. My proof: such a law keeps balanced planes, so second differences vanish for compatible directions. For the others they equal one constant e, and one-to-one forces e = 0. The supply bounds are also right.

## 3. Lean

- **`CellsCompany`.** "Undoing is a conclusion" is thin: `driven_iff` shows that `Driven` means T(Ω) = Ω, which in finite dimension is undoing. Say "equivalent". The heading for `strong_iff` omits two premises: sharp cells are unlinked, and the contact can be undone.
- **`CellsNotLocal`.** Hidden states are *finitely many* in `LocalPair`. Add "finite" to the docstrings.
- **`CellsUndoNeeded`.** Correct. But the cell comes back from the known start r, so adding a fresh r restores that pair. What fails is undoing for *all* pair states. Say so in the heading.
- **`additive_gap`.** "Balanced" here means *uniform on a finite group*, not `Balanced` as defined in the same file. The assumption concerns the *product* of the answers. Biased starts or coins aren't covered.

## Not checked
The machines and their tables; error-correcting observers; the δ² excess; "m ≤ 3: a threshold exists"; proofs inside Lean (only statements and definitions read; nothing compiled).
