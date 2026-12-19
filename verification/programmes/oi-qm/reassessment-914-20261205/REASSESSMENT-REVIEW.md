# Independent review of REASSESSMENT.md (OI scientific reassessment)

Reviewer: independent model context, not the writer. Read-only. Sources: `main` at `5cf0e757` (`papers/Main.md` §3.3, §3.4 Remark, §4.5 ledger; GRAV-PHYS record), BORN-SEL blocker `e16b7398`, R-SEL `56d042e9` (`01-R-SEL-RESULT.md`), #914 comments 7432401153, 7437767364 and 7438096989, and PR/Issue bodies of #1546 and #1547. All checks are by hand. This is a model review, not independent mathematical verification.

## Verdict: REVISE

The inventory of established results (§1) is largely accurate and properly layered. The reassessment is not yet fit to guide the next decision, for four reasons:

- The central reduction (U1 → P1) treats a tautology of determinism as convergent evidence.
- It does not engage the BORN-SEL blocker it cites. That blocker already screened and rejected the proposed P1 route.
- Step 2's "decisive question" is settled by a short hand argument on the finite representative where posit (iv) is stated. The step therefore does not decide what it claims to decide.
- Three independent problems are merged away or dropped: approximate soundness, selection of the identification, and the sub-cone Bell case. Step 0 also conflicts with a recorded deferral.

## Findings

**F1 (major): P1 rests on a tautology and relocates the Born problem.**
- "Every record law is a pushforward (D_c)_#μ" (BORN-SEL N1) and "a point-mass ready state with a reversible contact gives a deterministic channel" (PUR Q2) are both immediate from determinism plus a functional readout. U1's "four results combine" is therefore one fact restated, not a convergence of evidence.
- The first half of P1, that probabilities live in the preparation, is trivially true on any deterministic carrier.
- The substantive half is which preparation class, and why. BORN-SEL has already analysed that half (N2–N5, "What would have to be true"):
  - a symmetric eligible class returns the counting pushforward, which is posit (iv) (N3);
  - a flat-closed class forces deterministic records (N2);
  - a non-degenerate non-counting law needs a class that is non-permutation-symmetric, derived from the ledger and fixed without reference to the target weights (N4, item 2).
- BORN-SEL N5 explicitly screened "restricted non-polytopal preparation domains" and the observer's finite capacity, and rejected both.
- The reassessment's §3.4 route and Step 2 ("laws reachable from (iv) by finite embedded processes") reduce to X3/X6 (entropy plus conditioning) unless they add something. The reassessment does not say what that would be.
- As written, P1 is the Born problem relocated to the initial-condition measure, which is exactly what the owner warned against.

**F2 (major): U1 misplaces the locus of selection.**
- "Dynamics alone fixes no probability" holds only when μ is left free. Under the ledger's own posit (iv), μ is the counting law on a finite representative. Then every record probability is a preimage count μ(D_c⁻¹(r)), so it is fixed entirely by the dynamics and the readout.
- BORN-SEL N3 says the same: symmetric selection gives the counting pushforward. The live alternatives are therefore two:
  - (a) the counting/typicality law with dynamics that produce the right preimage measures;
  - (b) a non-symmetric, physically derived restriction.
- U1 and §3.4 discard (a) by framing. "They are one question" is also overstated:
  - the common-law requirement for Born (N2–N4) and the conjugate-spread restriction for complementarity (H-ARCH F4) are different mathematical demands;
  - they share a locus but can fail separately.

**F3 (major): Step 2's decisive question is settled by a hand argument.**
- Main's (iv) is stated "on a finite representative", and (ii) total finiteness is no longer on the `main` ledger.
- On a finite representative S with uniform μ, a law reachable by conditioning on record events E ⊆ S and evolving t steps has fragment marginal p(x) = |{s∈E : π(φᵗs)=x}|/|E|.
- There are finitely many E, and finitely many t up to the period, so there are finitely many such laws. Mixtures whose weights also come from μ stay in their convex hull. The reachable set is therefore a polytope, whatever the physics.
- The "yes" branch of Step 2 is thus predetermined. What drives it is the finite representative on which (iv) is stated, not (xiii) as U3 asserts.
- The informative question is the measure beyond the finite representative: obstacle 12 and PUR Q6. The reassessment files that question under P1 but does not put it in Step 2.

**F4 (major): U3 and the "not counted" list contradict U2's own escape.**
- Lemma A (R-SEL l.62) covers fragments whose preparations are "a finite list of laws … or all of Δ(X)". It says nothing about restricted infinite preparation sets.
- A non-polytopal domain on a finite X needs infinitely many distinct preparation laws. By F3, the measure on a finite representative cannot supply them. An infinite carrier with a non-atomic law can.
- So "retiring total finiteness therefore cannot open the purification route" is too strong. Total finiteness is already retired, and the measure beyond it is exactly the route to the non-polytopal domain that U2 relies on.
- Also, "Exact linear emergence is impossible (8)" in §5 drops the scope that obstacle 8 states correctly: scalar, centre-free, O_h-symmetric, nearest-neighbour (xiii) rules under lattice-valued site readout, d ≥ 2. This is a class-to-fundamental overclaim.

**F5 (major): An open problem is dropped. Approximate soundness is missing from the reduced set.**
- The target restatement relies on APPROX-2 (A), coverage at every accuracy. Coverage is universal, so it explains nothing (compare BRIDGE-2: R-CH "zero explanatory power").
- APPROX-2 (B), soundness, is "not obtained". The reassessment never lists it as open.
- Under a "finite-accuracy regime" target, the whole content of the target is soundness: native descriptions approximate only quantum statistics, including approximate continuous reversibility and purification, not everything.
- Moving obstacles 5 and 8 to "settled limitations that change the target" without carrying their approximate forms weakens the target, contrary to the owner's instruction.
- §3.3's "exact universal QM … is also excluded by a theorem" holds only at a fixed finite carrier. R-SEL's D2 row records a limiting form, continuous transitivity at the endpoint (Main §3.2), which stays open. Step 1 must state the target as finite-accuracy selection with soundness, with the limit question kept open.

**F6 (major): An independent problem is merged away. Obstacle 16, selection of the identification, is not a preparation question.**
- Main §3.3's Remark proves that no criterion depending only on shape, βφβ⁻¹ and β_*μ singles out, up to G_rel, an identification in which φ couples sites.
- Site factorization (viii) fixes the coupling graph, the cone and therefore the whole Bell analysis.
- Merging row 16 into P1 "via μ" removes a problem that bears on P2, and is arguably prior to it.

**F7 (major): P2 is mis-posed against Main, and one option is dropped.**
- Main §3.3 already decides "which premise fails": "The framework gives up the first", that is, ontic parameter independence through preparation-indexed adjacency (H-Bell). It retains (xiv) as a posit.
  - The open obligation is to realize this, and Main says the branch "is not linear".
  - U9's "the question is which premise fails. It is not whether some native construction can be found" inverts this. Step 3's "name the screening premise to be relinquished" repeats work Main has done.
- Dropped: Main notes that wings inside the graph cone but spacelike with respect to the wave speed c (Δt/√3 < d ≤ Δt/‖n̂‖₁) fall outside the Corollary. If c is the wave speed, physical Bell tests may not satisfy premise (iii) at all. This is a third case that P2 must carry.
- On the owner's point:
  - Main also records that removing the screening restrictions admits the PR box. Relaxing a premise therefore gives no Tsirelson bound.
  - "Test it against … BELL-PHYS's principle table" risks using published principles (information causality and similar) as selection filters.
  - Step 3 must preregister that no-signalling, Tsirelson and local tomography are to be derived from the H-Bell mechanism as specified before the test. A variant adjusted to meet them fails §A.29.

**F8 (minor): U7 overstates the reduction.**
- COMPLEX-PHYS is SELECTED-MODULO. Complex QT follows from local tomography or from energy observability, and in either case on top of the remaining reconstruction axioms.
- "Follows from whatever settles composites" drops the energy-observability route and the "modulo".
- #1217 (complex structure as an explicit SM premise) should not be folded away as "a consequence of P2".

**F9 (moderate): U6 drops a scope.**
- GRAV-PHYS VERDICT-S5 says "Outside the E3-coupled set U*, every clause citing H-BD is UNCONSUMED, CONE-CARRIED or EXCLUDED". GR.md still states results "under H-BD".
- "H-BD is not load-bearing for anything on `main`" and "close #1245's H-BD derivation line" omit U* = {U1, U3a, U5a, U10a, U12g}, which needs H-BD through the E3 reading. The reassessment itself puts E3 in P1.
- If an E3 admissibility law is found, U* may consume H-BD again. Obstacle 14 should be "U outside U*; open inside U* pending E3".

**F10 (moderate): A retirement list includes a PR on the surviving P2 route.**
- #1546 (BQP-P5) asks whether OI's Bell route, the preparation-indexed long edges of Main:418, admits a natively derived edge-generation rule.
- That route is non-linear by Main's own statement. It is not a "native-operation search on the linear rule", and it bears directly on P2/H-Bell.
- Do not retire it as model-specific. Keep it under P2.
- The other listed PRs are linear-rule or present-interface searches (#1547 keeps LIN explicit), so retiring them as model-specific is consistent with U5, subject to F11.

**F11 (major, governance): Conflicts with recorded owner decisions on #914.**
- Step 0, "Correct the R-SEL D2 MM 4 conflation by a mutable record", conflicts with "Deferred; do not start … R-SEL D2 correction" (c.7438096989).
- §6–§7 propose merging #1734 and #1735 into P1/P2 and retiring #1736. The same checkpoint says "Leave #1577, #1734, #1735, #1736, #1551 and the Project board untouched". These may be put to the owner only as decisions that would lift that restriction, and must say so.
- §5's "set aside as unnecessary" for obstacle 14, and the closure of #1245's line, sit under "Maintain all existing scientific gates, holds, deferrals and posit-ledger entries" (c.7432401153, c.7437767364). Any of them that touches a posited hypothesis needs a §A.50 item 6 decision, not a Step-1 target note.
- Step 1 places the relational observer reformulation, which "must be checked on paper", in a step described as "no investigation". That is inconsistent.

**F12 (minor): Evidence-layer hygiene.**
- U1 cites BORN-SEL N2 (hand-argued, unreviewed) and the PUR SYNTHESIS (unreviewed) as part of a merger presented in a confident voice. §8 discloses this, but §5's "Why it is fundamental" does not carry it.
- U2's "that ingredient sits on the preparation side" is a conjecture stated as a conclusion. BORN-SEL N5 and Main's Bloch-ball remark show that a restricted preparation domain leaves the laws classical mixtures and cannot supply sharp effects.

## Common origin of P1 and P2

**What the evidence supports.** A shared locus, the initial condition and preparation.
- Both Bell escapes in Main §3.3 route through it:
  - option (b) is a correlation in the initial law, the same object as (iv) and (xiv);
  - option (a), the one adopted, is preparation-indexed adjacency.
- Both P1 routes (BORN-SEL N3/N4) are statements about the hidden-resource law.
- Both require a non-linear or beyond-finite-representative setting: H-Bell is non-linear by Main, and P1 needs a measure beyond the finite representative (F3).

**What it does not support.**
- Any evidence that one preparation principle yields both Born weights and the Tsirelson bound.
- Any evidence that they are independent.
- The relevant BORN-SEL deferrals (X8 non-linear rules, C1/C2) remain in force, so nothing tests the common-origin question at present.

**A non-premature test.** Specify the preparation class once, for P1, without reference to target weights or the quantum state space. Then ask, with that class unchanged, whether it fixes the H-Bell edges and their statistics. Agreement would be a hard-to-vary result. Retuning the class for P2 would refute a common origin.

## What P1 must require of the preparation class to be non-circular

1. It is defined from ledger posits, the dynamics and the observer's embedding, before comparison with any quantum datum.
2. It does not reference outcome frequencies of the experiments it explains. Note that (iv)'s "compatible with the observer's records" must exclude those frequencies.
3. It does not reference Born weights, amplitudes, the Bloch ball or D² + V² ≤ 1.
4. It is not permutation-symmetric on the fibre (N3) and excludes the small flat laws (N2), as consequences rather than stipulations.
5. It yields a record law that varies with the controlled preparation as the quadratic form does, derived and not read off Main §3.4's Born-form exhibition.
6. It delivers one consequence beyond the target (§A.29), for example a bound tied to P2.

## Reduced problem set and path the evidence supports

**Problems.**
- **P1′, initial-law sector.** The measure beyond the finite representative, plus a derived, target-independent, non-symmetric hidden-resource class. Its sub-obligations stay distinct:
  - Born common law;
  - conjugate-spread restriction;
  - finite-accuracy soundness, APPROX-2 (B).
- **P2′, Bell and composites.** Realize Main's adopted option (a), H-Bell, which is non-linear, with no-signalling, Tsirelson and local tomography derived, not imposed. Also settle the graph-cone versus light-cone case. Complex structure is carried modulo, with #1217 kept.
- **P3, selection of the identification (viii).** Independent of the preparation sector, and prior to P2's locality.
- **Gravity.** G-REF, LAT-EXP and E3, with H-BD's U* clauses kept open.

**Path.**
- **Step 0.** Housekeeping, without the deferred R-SEL D2 correction.
- **Step 1.** Restate the target as finite-accuracy selection with soundness, keeping the limit open.
- **Step 2.** Record F3's hand argument, which is a one-page paper check. It moves P1's decisive question to the measure beyond the finite representative, a posit-(iv) question that goes to the owner under §A.50 item 6. Preregister the six non-circularity conditions above.
- **Step 3.** P2, scoped jointly with P1 under the common-origin test above.
- **P3.** Remains a parallel paper question.
