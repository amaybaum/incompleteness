# Second check 8

9 of 15 s used; sheet sealed; every prediction computed held (T2's dimension count wasn't computed). My additions P1–P7 are in `PROOFS.md`, unreviewed.

## 1. K2: Theorem′ and fading: CORRECT WITH A CHANGED STATEMENT
**Theorem′:** correct (Lean, torus). The other steps hold.

> **One tick.** Finite torus, M = Σ e^{iκ·n}(h_n − ⟨h⟩) ≠ 0, window w_i along axis i, w ≤ 19 along one axis, q = 2^16, sides ≥ 2w_i+3. Then |⟨M\*·M∘F⟩| < ⟨|M|²⟩, for every κ.

**Several ticks.** K2 uses a paper-only theorem. A sum over t-th roots reduces the claim to Lean's (P1). *Missing condition:* the window grows by ⌊t/2⌋ on each side along **every** axis, so sides ≥ 2(w_i+2⌊t/2⌋)+3. At 2^16 it ends at t = 19 for w = 1.

**The heading "every such wave loses strength" is too strong.** Overlap below 1 isn't loss. Under x′ = x_before the overlap of Σy with itself is 0 after one tick, yet nothing is ever lost. In the rounded rule, too, some readouts pass *wholly* into others (p into y).

*Correct replacement (P2):* let V be all such sums with one common window. Part of every non-zero M in V leaves V within dim V ticks. No readout, and no finite set of them, obeys an exact linear law.

*Computed (one dimension, q = 5):* largest overlap 0.82 for w = 1, 0.96 for w = 2. Control q = 4, w = 2: 1.000000.

**It doesn't say:** how fast; that loss survives large tori or long waves; that it is steady (full overlap returns after F's period); anything about weak disturbances of quiet states.

## 2. C7
**A(i): CORRECT**, without smoothness.

**A(ii): CORRECT, and it can be strengthened.** Every step rederived; algebra checked numerically. "B likewise" hides a harmless opposite sign.
- *Continuous* functions suffice, by averaging over common boosts (P3).
- P4 extends it from two bodies to any number.
- The proof gives *locally* constant. "Constant" needs a connected set of allowed configurations; two bodies below the angle limit have one.

> On a connected set of configurations, masses fixed or variable, no non-constant function of the rim map is a sum of continuous terms, one per body.

**B: CORRECT WITH A CHANGED STATEMENT.** Neighbouring diagonals may turn bad too, so Π needn't return to y. Better: any repair rule that changes some state and then settles is not one-to-one (P5). For the tick, both pushed-back states must be allowed; short pushes ensure this.

**C: CORRECT** for one standard flat end. "Empty inside" rests on the quoted positive-energy theorem and its conditions.

## 3. C4: CORRECT WITH A CHANGED STATEMENT
**Two components.** The proof is complete for α ≠ 0. *Gap:* α = 0 with β ≠ 0 would be a massive carrier near k = (π/2, π/2, π/2); C4 has only a numerical search. Shifting k by π/2 excludes it (P6).

> Eight corner steps, two components, unitary, determinant 1, half trace α ccc + β sss: either α = ±1 and β = ±1, or α = β = 0. In the second case U² = −1 and nothing moves.

**"The two Weyl walks up to an on-site rotation" is wrong.** There are two *frequency laws*, but twelve walks for each sign of α: six orders of the factors, two handednesses (P7, computed). k-dependent changes of basis leave four.

**Four components: CORRECT.** cos ω = cos µ (ccc − sss), c² = µ cot µ, and the error k/(3√3) along a diagonal.
- The speed is common only up to µ²/3 in c².
- U + U† = 2cos µ·a(k) is almost the conclusion; general on-site steps violate it.
- Linear only. The common speed is **supplied**.
