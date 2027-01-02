# DX: own account, written before opening C1

Notation: s12 is the fixed product XX·YY·ZZ of bodies 1,2. Renaming Y to −Y on body 1 flips s12 and s13; only s12·s13·s23 is name-free.

**(1) Sign. True, but not from the listed words alone.**
Quarter turn of body 3 about Z (X→Y, Y→−X) turns the triple {XX,YY,ZZ} of 1,3 into {X1Y3, −Y1X3, Z1Z3}: so (X1Y3)(Y1X3)(Z1Z3) = −s13.
Runs: Y1Y2·X3 = s12·(X1X2X3)(Z1Z2); X1·Y2Y3 = s23·(X1X2X3)(Z2Z3); their product is (Y1X3)(X1Y3) = −s13·Z1Z3.
If all signs are +: E(YYX) ≥ E(XXX)+E(Z1Z2)−1, E(XYY) ≥ E(XXX)+E(Z2Z3)−1, −E(Z1Z3) ≥ E(YYX)+E(XYY)−1. Sum: 2E(XXX)+ΣE(ZZ) ≤ 3.
Start with X=+1 on three bodies, read ZZ on 12 and on 23 gently, keep ++: all four are 1, sum 5. So product = −1.
Used: a comparison read beside a third body's answer; *sum rule against a third body's answer on already sorted (linked) runs*; gentleness for the triple product XXX although X1X2 itself doesn't fit ZZ on 23; the turn done on one body of a linked group.
Missing in the claim: the sum rule is stated on independent preparations only. Sorted runs aren't independent preparations.

**(2) Ball.** s=−1: the three values sum to ≤ 1, equal preparations give x²+y²+z² ≤ 1. s=+1: needs the opposite preparation as well. No gentleness, no turning (s=−1). An upper bound in each frame; says nothing about a fourth direction.

**(3) S.** Two copies of the linked pair, the far one reading the same question twice: Σ_i E(e_i,b)² ≤ 1 in each frame. For two *perpendicular* settings on one side S ≤ 2√2 by Cauchy. For other settings this isn't enough. Countermodel for the missing step: f(θ)=±1 within 45° of the (anti)axis, 0 otherwise. Σ f(e_i)² ≤ 1 in every frame, every turn allowed, yet settings 0°,88° against ±44° give S = 3. What is missing: the average is linear in the direction (follows if three answers fix a body's state, plus mixing and turning). Whether gentleness alone kills this world I don't know.

**(4) Pair tables.** With linearity each body is a qubit for its single questions; then Barnum and others 2010 gives quantum tables for two parties. Not for three.

**(5) n bodies.** Published theorem needs qubits locally, local tomography, and a (continuous) reversible interaction. None is in the claim. Countermodel if gentleness isn't demanded for a *second* contact on a linked group: W = (½ − GHZ projector)/3 is non-negative on every pair-with-single effect, so every one-contact statistic is fine, but its table of single answers gives the GHZ projector −1/6. A second gentle contact kills it. Conversely, if gentleness holds on all groups beside any far answers, I expect contacts, sorting and turns to make every quantum gate (as in computing by measurement); then the single-answer tables of any n bodies are quantum without the published theorem. Invisible extra labels (no local tomography) remain possible.

**Worlds.** Ordinary bits: no free turning / no exclusion. Reciprocal (Spekkens) bits: sign +, gentle, all comparisons; allowed turns permute axes with reflections, quarter turn X→Y,Y→−X,Z→Z absent, so no clash. Stabiliser bits: sign −, quarter turns, not all turns. Real quantum theory: YY isn't a comparison of single questions; fails "every direction". One mirrored body: renaming only. Balls of dimension ≥4: a turn through the extra direction reverses one axis of the triple, so a constant product contradicts free turning: three directions are put in. A hidden label carried by linked groups: untouched by everything above.

**Turning half a pair** must be an extra assumption: an act allowed on a lone body is allowed on a body linked to anything, moves only its questions, and keeps the comparison table. It is quantum theory's "complete" admissibility.

**(6) Kicks.** With definite contents and comparisons = products of contents: x1x2y1y2z1z2 = s and, after a quarter turn, the same product = −s. Six runs {X1,X2,XX},{Y1,Y2,YY},{X1,Y2,XY},{Y1,X2,YX},{XX,YY,ZZ},{XY,YX,ZZ}: this is the Peres–Mermin square itself. At least one of six fails per content, so failure chances sum to ≥ 1 (equal to Cabello's 4 against 6). Right, and not new. The escape is "contents change" (known: memory in sequential measurements), or the contents aren't definite, or a comparison doesn't show the product.

**Expected verdict.** A real derivation, but gentleness on all linked groups is close to the projection rule for a complete list of pair questions, and free turning gives the qubit. Less "common origin" than a compact statement of quantum kinematics.
