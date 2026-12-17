# Third addendum (2026-12-16), after the second advisory review

All earlier files are kept unchanged. `PROPOSAL-r2.md` supersedes `PROPOSAL-r1.md`. No
computation was run for this revision; the checks below are by hand.

1. **`PROPOSAL-r1.md` T1-sep is refuted in its fixed-graph reading.** It concluded "affine with
   symmetric coupling". The reviewer's rule z_i(t+1) = z_{i−1}(t) − z_{i+1}(t) − z_i(t−1) on the
   8-ring over three symbols is affine with antisymmetric coupling and satisfies the
   conditional-entropy bound for every product half-known law. I confirmed this two ways: by
   the reviewer's tick-dependent sign relabeling of the anti-symplectic rule, and directly,
   because the rule preserves the staggered bracket Σ_i (−1)^i (c_i p′_i − p_i c′_i). The
   conclusion is replaced by "affine with diagonally symmetrizable coupling", which this rule
   satisfies on every even ring.

2. **`PROPOSAL-r1.md` D1 was incomplete.** It characterised preservation of the standard
   bracket and was presented as the structural criterion. The relevant brackets are all
   site-diagonal forms with unit weights. The extended criterion is in `PROPOSAL-r2.md` §4 D1.

3. **`PROPOSAL-r1.md` did not say whether its conjectures concern one graph or a family.** The
   distinction is substantive: the eight-site rule's structure exists on even rings and not on
   odd ones. Its staged filter began on a 5-ring and would have discarded that rule. The filter
   design is withdrawn and every conjecture now carries its quantifier.

4. **The reviewer's prediction for the modular-sum four-site controls is confirmed.** For all
   three archived assignments the normalized conditional-entropy sum is exactly 1, because the
   uniform, independent difference between the opposite sites hides the remaining variable.
   Limited to odd alphabets, the archived preparation and those assignments. The assignment in
   which this masking does not apply reduces to one inequality on a two-variable system, which
   is open (`PROPOSAL-r2.md` §4 D8).

5. **`PROPOSAL-r1.md` used "contextual" for the third property of the trilemma; the report
   used "beyond the stabilizer fragment".** These differ. The trilemma is retained in the
   report's sense, restated against the restricted-knowledge theory of the same alphabet;
   contextuality is a separate, stronger property.

6. **Computation.** Revision 1 proposed up to 21 CPU-hours including the staged search. Revision
   2 proposes 1 CPU-hour, with the search and the wider geometry survey suspended.
