# Addendum to the independent assessment (2026-12-16)

`REPORT.md` is kept as delivered. This addendum records corrections accepted after an
independent reading of it, and one correction I found myself while preparing the proposal.
Items marked † rest on literature cited from memory.

## Accepted corrections

1. **"Exactly the stabilizer fragment" was too strong** (report §1 item 1 and §6).
   - The identification of the half-knowledge theory with the stabilizer subtheory holds for odd
     local dimension†. In even dimension the stabilizer subtheory is contextual and the
     half-knowledge theory is not, so the two differ†.
   - The native alphabet has 2^16 values, and ℤ/2^16 is a ring, not a field.
   - Even at odd prime q the identification needs every stabilizer preparation, transformation,
     measurement and composition to be natively realizable. The corpus establishes restricted
     copying and distinguishability properties (#1210), not that.
   - What stands: under the stated conditions the complementarity restrictions hold. They hold
     over any finite field, including even characteristic. Equivalence to a quantum subtheory is
     a separate claim and is unproved.

2. **A kernel result I had not read.** The Lean consolidation of 2026-12-11
   (`verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/`, L4,
   "Theorem G") proves, for adaptive affine observation protocols over a finite field, that the
   gains for two functionals with non-zero bracket satisfy g_Z + g_X ≤ 1, with the posterior
   uniform on a line or the plane. Its hypotheses are an isotropic prior that does not involve
   the pair, bracket-preserving branch maps, commuting records at each leaf and a branch clause;
   its controls show each is needed. This is stronger than the additive control of report F5
   (adaptive, kernel-checked) and is the right starting point. Report F5's quantity differs from
   it: Shannon information in two disjoint regions, records allowed to hold full pairs.

3. **The trilemma rests on a note with narrower assumptions than I stated** (report F1). W-1 in
   the #1049 audit assumes a smooth real drive, the standard form, centre independence, a
   global range restriction and a triangle-free graph, and is marked preliminary there.
   Preserving a symplectic form and preserving observable complementarity are different
   properties; the report ran them together.

## Correction found while preparing the proposal

4. **The trilemma as stated in report F1 is false.** Relabel the alphabet by any permutation σ
   and write the additive rule in the new labels:
   y′(t+1, i) = σ( Σ_j A_ij σ⁻¹(y′(t, j)) − σ⁻¹(y′(t−1, i)) ).
   This rule is nearest-neighbour, nonlinear, not symplectic for the standard form, and has
   exactly the additive rule's information-theoretic complementarity, because mutual
   information does not depend on labels. It does not reach beyond the additive rule's
   operational theory, so the underlying idea survives, but the statement has to be made up to
   relabeling. `PROPOSAL.md` §4 gives the corrected form.

## Unchanged

Report items 2 to 4 of §1, findings F2, F3, F4 and F6, the strongest objection and the
methodology assessment are not affected by these corrections. F5 stands as computed, with the
scope limits stated there; `PROPOSAL.md` §3 D4 gives a mechanism for the four-site excess.
