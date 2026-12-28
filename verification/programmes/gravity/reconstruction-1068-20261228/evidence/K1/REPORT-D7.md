# Critic K1 on direction 7 (energy and ticks)

Programs: `k11.py`, `k12.py` (2.3 s). "Paper": derived here by hand. "Recalled": from memory, unchecked.

| Claim | Verdict |
|---|---|
| Theorem 1, definition | WRONG as stated; correct for maps on a small box |
| Theorem 3, selected unrounded rule | CORRECT; two ticks change it |
| Theorems 2, 4, 5 | CORRECT |
| Theorem 6, central energy | CORRECT, but it doesn't fix T |
| Freezing | CORRECT, immediate |
| Theorem 7 | CORRECT for permutations; the headline is too wide |
| Corollary 7a | "each h_x is kept" WRONG |
| Theorem 8 | CORRECT; one hypothesis too strong, repaired below |
| Theorem 9 | Needs a changed hypothesis |
| 8.8% example | I get 1.3%; doesn't illustrate Theorem 9 |

## 1. The definition
*Counterexample (paper; one step checked by program).* Two oscillators, E = I₁ + √2·I₂. T turns only the first, by one radian.
- A canonical map that keeps E commutes with E's flow. That flow fills each torus densely. So the map turns every torus by angles that depend on I₁, I₂ only.
- All such maps commute with T. So E "generates" T by D-sym.
- T isn't E's flow for any time, since π is transcendental. Yet dE ≠ 0 away from rest, level sets are connected, and one chart suffices.

The proof uses flows in a small box, which needn't extend further. The global version fails requirement (b): I₁ + √3·I₂ "generates" the same T. The local version is right, but only restates the flow. It is neither circular nor weaker. **Use D-flow.**

## 2. The selected rule
**Checked** (side 4, integers modulo a large prime): one 2×2 Jordan block at 1 and one at −1; T² = 1 on a plane. A real logarithm needs blocks at negative numbers in pairs (textbook). The reflection argument is also right, and covers nonlinear flows.

**What would change it (paper; rows 2 and 3 checked by program):**

| Change | Finite even box | Tails |
|---|---|---|
| Tiny self-term in M | generator exists | exponential |
| Complex field, or a second copy | generator exists | only slow |
| Two ticks as one step | generator exists; short waves get **negative energy** | only slow |

*Why slow?* Both branches must meet at 0 for the constant wave and at π for the corner wave. In between none can jump continuously. So no homogeneous generator with summable tails exists, for any number of copies or for two ticks of the real field.

So "no generator" must read: **"no generator for one tick; for two ticks none with summable tails."**

## 3. Central energy and freezing
T and −T⁻¹ have the same central energy. So E is made from T, but doesn't determine T.

Freezing: if E doesn't contain the interior, Hamilton's equation gives no motion there. It holds for *free* cells; gravity has constrained ones.

## 4. The net theorem
**The proof holds.** State-dependent permutations are covered. Two silent hypotheses: pushes are *continuous* in s, and fields are smooth. Nets that change by jumps are outside.

**The real escape is continuous sliding of places.** The report admits this late, not in its headline.
*Example (paper; checked on 12 places).* Places have positions in flat 1+1 space-time. Push each along the unit normal of the line through its neighbours. A unit normal changes only at right angles to itself. So the bracket of two pushes is **exactly** a slide along the slice, at each place, with state-dependent coefficients. (Program: slide 0.281; the off-slice part vanishes with the step.) With momenta added, a momentum constraint at every place follows, on a finite net with real ticks.
This is D4's trap, not gravity, but it refutes the wide reading. Examples with lengths as variables exist in 2+1 dimensions (Waelbroeck and Zapata; Bonzom and Dittrich; recalled).

> *Changed statement:* if relabellings are only permutations of places, no momentum constraint arises. If places may slide, it can.

**7a.** h₁ = q, h₂ = p: the flows commute, but neither is kept under q + p. "Nothing propagates" stands.

## 5. Theorem 8
The allowed set may be fixed only by the h_x and the responding field. But keeping h_x = 0 normally adds the condition {h_x,h_y} = 0, which involves matter's flow. The hypothesis excludes this by decree, as in D4.

*Repair (paper).* Drop that hypothesis, connectedness and reversal. Assume each h^a is homogeneous in its matter variables, of one degree other than 1. By U, {h_x,h_y} = V(Z) + ΣP^a. Theorem 7 makes its gradient vanish on the allowed set. So each P^a has zero gradient in its own matter variables, and by Euler's formula P^a = 0. ∎

This stands **for permutations only**.

## 6. Theorem 9 and the example
*Gap.* Let y replace a cell by a new one with the same content, and let x read that cell. The results agree, but x's new cell gets a different name in each order. Add: *neither push reads a cell that the other replaces.* That gives the diamond lemma.

"Only a labelling convention" doesn't separate nets from gravity. In general relativity the shift is a renaming too; what matters is the *condition on states* it brings.

*The example.*
- My version gives 1.3% difference, and 0.9% **without rounding**. Halving the push halves it. So it is a first-order formula's error, not an effect of ticks.
- Each push averages over 400 labels, about 2,000 cells. With nearest labels only, the slice folds and the test fails. So these aren't local ticks.
- It shows that flat space has this algebra: textbook.

## 7. Lean: finite statements
1. **Best target:** no real matrix S satisfies S² = T for the selected rule on an even box (determinant −1 on the plane). Excludes every linear flow.
2. Theorem 6(i), and that T and −T⁻¹ share the energy; any commutative ring.
3. Theorem 7's core: finite group, Hausdorff space, point without symmetry.
4. Theorem 9 with the added hypothesis.
5. Repaired Theorem 8, for polynomials.

## Importance
Theorem 5 is the best general result; Theorem 3 is useful; Theorem 7 is nearly immediate.

**Biggest gap:** may places slide on OI's net? If so, the main obstruction disappears.
