# E, third stage: d=3 and first order in Lean. All compile, no sorry; axioms propext, Classical.choice, Quot.sound
Rerun: `lean -o E2.olean E2.lean`, `lean -o E4.olean E4.lean`, then with LEAN_PATH=<this folder> `lean E3.lean`, `lean E4glue.lean`. Lean time of this stage: about 25 s.

## E3.lean, d=3 (same premises `Laws` as E2, any finite number of further numbers with C*)
For axes i,j,p of cell 1 all different and k,l,m of cell 2 all different, every generator X obeys (`three`)
- P_ijkl = 0 (no turn x turn); Q_ijm^2 = R_pkl^2 (action and reaction of equal size); h_pm = 0 (correlations don't feed further numbers).
- `fg3`: one-cell readings don't feed further numbers either. So with C* further numbers are decoupled for d=3 as for d>=4.
- `one_sign` (new): for two generators X, X' Q_ijm Q'_ijm = R_pkl R'_pkl. So in one component the sign action = ± reaction is the same for all laws.
- `rate_ik`, `rate_pm`: the second-order rates, evaluated once; `projectc`: projection onto any sign pattern.
The other entries need no statement: with two equal indices they vanish by antisymmetry.

## E4.lean, first order (`normal_form`), any index type with at least two axes
Premises: Z is linear on (1 + d)^2 numbers; for all pure a in the plane of two axes on the rational unit circle ((3/5,4/5) and axes suffice), b and c = ± axes: the outcome "not a, and c" has rate 0 on a x b, and the same with the cells exchanged; normalisation (nothing feeds the number 1).
Conclusion: exactly the entries A, C, P, Q, R of E2, with their antisymmetry, and the equalities "correlation -> cell" = "cell -> correlation" for Q and for R.
- boost x 1, 1 x boost, boost x boost and the multiple of 1 are all removed by normalisation alone.
- "The centre stays fixed" is **derived**, not needed as a premise.

## E4glue.lean (`glue`)
A pair map in this normal form, applied to any pair state, IS the map `act` of E2 for the entries read off from it (without further numbers).

## Now covered by Lean for T18
Excluded outcomes at first order -> normal form (E4) -> d>=4: only turns (E2); d=3: only the two contacts with equal size and one sign per component, further numbers decoupled (E3).

## Not covered
1. The glue with further numbers present (the entries f, g, h, D are then put in by definition of `act`).
2. From a connected compact group to the premises: closure under sums and flips, "impossible outcome => first rate 0, second rate >= 0", couplings from further numbers back = minus transposed up to positive scales, further numbers 0 on products.
3. One sign for all nine components together (quarter turns; paper, REPORT2). `one_sign` is per component.
4. That a contact exists for d=3 (H3 is a premise), su(4), and "body = density matrices".
5. d=2 (real pair).
