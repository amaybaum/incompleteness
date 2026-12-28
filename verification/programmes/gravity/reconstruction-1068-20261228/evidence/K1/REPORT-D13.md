# Critic K1 on direction 13 (which rules have an additive energy?)

I worked through sections 0 to 5 of PROOFS.md step by step and searched for counterexamples (`k23.py`, `k24.py`, 9 s). Section 6 (d = 1): not checked. "Argued" = my reasoning, not a written proof.

**No theorem falls. One remark does: "(ii) is trivial … never notice their neighbours" is wrong.**

| Claim | Verdict |
|---|---|
| Section 1, Proposition A | CORRECT |
| Proposition B, Theorem 3 (OI's finite rule) | CORRECT |
| Section 4, Theorem 1 | CORRECT |
| Theorem 2 (real contents) | CORRECT for continuous G, as in REPORT |
| Finite groups; values mod m | CORRECT as stated |
| Remark that (ii) is trivial | **WRONG as a general statement**, see 4 |
| "Or use slope ±1" for OI | Misleading, see 5 |

## 1. The main step
- **Transport (T).** Of all pairs in the image only the three named ones survive. The order in which the changes are made matters, because p′_a, y′_n and y′_k can interact as a triple. It works out, since A(c) doesn't depend on y_a. *Add this sentence to the proof.*
- **J ≥ 1.** q isn't a neighbour of n, and y_q sets the sum at q − e₂ freely. Correct.
- **J = 0.** Every state c′ is reached. Correct.
- **Finite alphabet.** An affine function on 2q − 1 places with at most q values is constant. (H′) holds for q ≥ 4; q ≥ 5 is needed only for Lean.

## 2. The neighbour case
- **4b.** 4a gives −βyp = βpy, so β = 0 at once. The detour through affine G is needed only for sign-changing quantities.
- **4c.** The bracketed reason is too short. Comparing terms at p = 1 in 4a gives b_nm(y) = c·y − a_n(y) directly. The result is right, with z = c_nm + c_mn.
- **4d to 4f.** Correct, including S = dα.

## 3. Use of Lean; tori
After Proposition B only (p_n,y_n) and (p_n,y_{n±e}) interact. One common window {0, e₁, …, e_d} suffices: two cells along an axis. `window_three_mod` allows three, densities that differ from cell to cell, any d, and q ≥ 5. **It fits**, as does the version E∘F = κE.

Theorem 3 is about the infinite net. The transfer step in Lean carries it to tori with sides ≥ 2w + 3 *(argued)*. Windows going round the torus stay outside. The gap theorem of direction 14 then holds for d ≥ 2 without the limit of 19 cells.

## 4. Counterexample search
Whole numbers, d = 2, pair couplings from a list up to distance 2. Number of non-constant quantities: equal densities kept / changing sign; alternating densities kept / changing sign.

| Rule | Count |
|---|---|
| G = 1 at S = 0, else 0; G = 0 at S = 2, else 1 | 0 / **1**; **1** / 0 |
| special place moved; two places; step; parity; every fourth | all 0 |
| G = 2 for S > 0, else 0 (case ii) | 8 / 7; 8 / 7, matching parity quantities |
| OI's G with representatives, q = 2 (5+5 cells), 3 (3+3), 4 and 5 (4 cells) | all 0 |

Some G first seemed to keep more. This vanished with more starting values.

**Case (ii) can hold more than residues.** Take G(s) = s for even s and 0 for odd s. Parities return after two ticks. A cell whose neighbour sum is odd now and before obeys x″ = −x for ever. So
> E = Σ (p_n² + y_n²) over the cells where (Sy)_n and (Sp)_n are both odd

is kept exactly: 0 violations in 400 starts. Asking for "odd now" only fails in all 400. This E is never negative and does look at the neighbours. Its cells are cut off, so this energy doesn't travel. *Theorem 1 says when something exists, not what all of it is.*

**Sign-changing quantities.** Case (iii) has a twin, Σ[y·Sp − dα(y + p)], which changes sign each tick up to a constant (checked). Propositions A and B hold unchanged; the same list of G follows *(argued)*.
**Time-dependent densities:** A and B seem to extend if Δ and J are maxima over all ticks *(argued)*. The short-window step mod q isn't in Lean.
**Values with torsion:** these do exist, for instance for G affine mod m. The nearest-neighbour case is open.

## 5. What the report should change
- *Slope ±1:* in d ≥ 2 its quadratic energy takes both signs and contents grow exponentially.
- *(ii):* replace "trivial" by "residues are always kept; more can exist".

## 6. The statement I would sign
> *Rule x″ = G(sum of the 2d neighbours) − x, d ≥ 2, infinite net. Densities may differ from cell to cell.*
> *(a) Whole numbers, any G: a non-constant, exactly kept sum of real densities of one finite range exists if and only if (i) G is affine, or (ii) all values of G agree modulo some m ≥ 2, or (iii) G is constant, = α, except possibly at S = dα.*
> *(b) ⌊(S+1)/3⌋ − x mod q, sums of representatives, q ≥ 5: none exists, for any finite range.*
> *Proved on paper, read by one critic. In (b) only the short-window step is in Lean.*

**Not covered:** d = 1, approximate or non-additive quantities, special starts, values with torsion.

## Importance
The strongest exact result on OI's rule: the window limit is gone for d = 3. **Biggest gap:** only one outside reader so far. Put Proposition B into Lean.
