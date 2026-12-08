**Why Lean-first was not followed.** The writer's answer: not the right call under §A.47 item 5. Lean was treated as verification only, and the approval's "Lean only for a non-trivial decisive proof" was read narrowly. The real miss is that forced commutativity was reported as two computed cases, (3,4) and (5,4), when §A.47 item 5 asks for the strongest general statement; writing it as a theorem forces the quantifier over all rings. A formal statement of T3 would also have exposed earlier that its step (e) needs DQ (i) beyond the window, the artefact the counter-model found.

**Candidate generalization: a parity characterization (paper proofs, unreviewed).** In the group ring R = F_q[x]/(x^L − 1) with A = x + x⁻¹, the slice map is C_t = (−S_{t−1}(A) | S_t(A)); s_t = S_t(A)δ_0 is the indicator of {t, t − 2, …, −t} mod L, and ℓ_t is the largest ideal of R contained in span(s_{t−1}, s_t).
- Lemma S: an ideal of reflection-symmetric elements consists of elements of period 2.
- Lemma E (L even, L ≥ 4): ℓ_t = 0 for every t, over any commutative coefficient ring. A nonzero ideal would force s_t and s_{t−1} to be constant on their parity classes, the recursion carries this down to s_0 = δ_0, and δ_0 is not constant on a class of L/2 ≥ 2 sites.
- Lemma O (L = 2h + 1): s_h + s_{h−1} is the all-ones vector, so ℓ_h ≠ 0 for every q.
- Corollary, with T3 and T4 under HM and DQ (i) at all times: on rings with L ≥ 3, every model has commuting readouts on K exactly when L is even; for odd L a non-commuting model exists, its non-commutation confined to ℓ_t. The lane criterion is still not met.

Exact checks: the writer's scan, L = 3–16 and q ∈ {3, 5, 7, 11, 13}, matches the parity pattern. An independent scan by the coordinating session with separate code (largest shift-invariant subspace of span(s_{t−1}, s_t), L = 3–12, q ∈ {3, 5, 7}) gives ℓ_t = 0 for all t at every even L and ℓ_t ≠ 0 at t = h for every odd L. These are finite checks; the general statement rests on the unreviewed paper lemmas.

**Hidden assumptions a formalization would make explicit:** the one HM instance T3 uses, and that every rest value gives a preparation in 𝒫 (plan §10's premise risk); positivity of ρ and orthogonality of E in the support step; that commutation is first obtained on S and extends to K only through DQ (i) at later times and periodicity; finite dimension of K; whether "odd prime q" is needed anywhere outside T1's Weyl phases (Lemma E needs none of it); and whether Lemma E extends to tori with every side even.

**Proposed unit (standalone files importing Mathlib only; the OIBridge modules are not built locally, so `leap_cheb` is restated or the recursion used directly).**

| Order | Target | Estimate |
|-|-|-|
| 1 | T1: readable conflicting pair on any ring; unitaries with ZX = ζXZ, ζ ≠ 1, have no common eigenvector | 150–300 lines |
| 2 | Lemmas S, E, O: ℓ_t = 0 for all t iff L is even (L ≥ 3), over any commutative coefficient ring | 400–700 lines |
| 3 | T3: PSD support lemma, the orthogonal decompositions, forced commutativity on K under named HM (weak instance) and DQ (i) at all t | 600–1200 lines; highest risk |
| 4 | T4 confinement: every preparation's law at t is invariant under ℓ_t translations | about 150 lines |

Decision rule for the generalization (target 2, then 3): `holds-family`, target 2 kernel-checked for every even L ≥ 4 and every odd L, giving with target 3 (or T3 at paper level) the characterization "commutativity forced iff L even" under HM and DQ (i) at all times; `fails`, an exact even ring L ≥ 4 with some q, t where ℓ_t ≠ 0, contradicting Lemma E; `undecided`, with the stalled step named. Tori with every side even are a second question with the same labels.

Stop conditions: a contradiction with BORN-W6-SYMP's exact outputs; a needed hypothesis beyond HW, HM and DQ (i) at all times; target 3 beyond about 1500 lines or one session, in which case T3 stays at paper level, targets 1, 2 and 4 stay in Lean, and the gap is named. No lake build or update, no manifest or `.lake` change.

Goal link (§A.47): #1059, whether H0 or W6 follows from physical counting and dynamics; the unit decides whether forced commutativity holds for every even ring (eliminating that class as an amplitude mechanism under HM and all-times DQ) and which hypotheses it needs, not any expected outcome.
