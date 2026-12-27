# Independent reviews of OI-QM-APPROX-2

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** None. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `c6549ce7`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:03 UTC.

Independent non-author review: OI-QM-APPROX-2 plan rev0 at c6549ce7 (PLAN.md, EVIDENCE.md), D = dac20314. Read-only; nothing was written.

VERDICT: REVISE

The plan is well scoped and most citations check out. As written, though, it is not yet an executable decision procedure, for three reasons:
- direction (B) is either circular or already decided;
- several stability questions can already be answered with one line of algebra at plan time;
- the outcome ladder has fall-through and vacuous-truth defects.

**Facts checked against the records**
- The owner scope at #1216 c.7285202890 (amaybaum, 2026-11-30T16:46:22Z) is quoted correctly.
- #914 c.7284538982 says "No further diffusivity investigation is authorized" and accepts MIX-PHYS at 13929ede.
- AOP-KIN r1 at 442fca84 is accepted with "Do not adopt FP-4" (#914 c.7284442008). EVIDENCE §4 has this right.
- **BSM-2 rev2 at 0ff05200 was accepted** at #1059 c.7283687083 (amaybaum, 2026-11-30T15:50:39Z): "Accepted: report revision 2 at 0ff05200 … Verdict INCONCLUSIVE; physical support for the selector ABSENT." EVIDENCE §4 and §6 are wrong to say no acceptance was found. It is still off `main` (remote `main` = dac20314).
- BRIDGE-2 is now at rev1, e6c0f651 (PR #1681).
- AOP-INTERFACE-2 is at rev1, e48deb16.
- The δ-record verdict D1, N-ceil (δ_ceil = 1/2, induced trace norm), the parking-capacity marker, F3 and F6 are restated correctly in PLAN §2 C1–C3.
- Also correct:
  - unit 2 r3: Theorems 4, 5, 8, Propositions 9, 11 and §3.5's "not a finitely testable property";
  - unit 3 r3: Theorems 4η and 8η;
  - SD-1 Theorem S: (12m+3)δ, conditional on N1 and Sion;
  - UN-1 / uniform-norm control: the idle step is a candidate premise.
- Main:42, 48, 54, 60, 74, 82, 370, 558–612 and 738 say what the plan uses them for, with the exceptions in N1 and N2.

**Required items**

R1. Direction (B) is mis-specified (PLAN §1 (B), §4 QS-H-B, §5 K-GPT/K-dec).
- **Circular as written.** "Any R ∈ 𝒜(H) whose T_R satisfies the conditions that H is claimed to supply" puts the supplied conditions into the hypothesis. If those conditions are C_δ, (B) is just unit 2 Theorem 4 and says nothing about H.
- **T_R is undefined.** M_C(T_R, Q) is defined only for a FiniteOperationalTheory with levels. The δ-record's F3 says this is not established for T_dyn (rule (c) fails because of hidden memory; rule (d) is open).
- **Already decided negatively under stated access.** Suppose T_R is such a theory under the stated access. It then lies in a ceiling, so N-ceil makes U_δ fail for δ < 1/2. For m, K ≥ 2 and a full level set, unit 2 Theorem 8 then rules out M_C(T_R, Q) < ε for every ε below roughly 1/(368(N_Λ+1)). So (B) is already settled at plan time.
- **Read at record-law level instead, (B) becomes selection of QM.** "Every R ∈ 𝒜(H) has laws within ε of quantum laws" is a selection statement, which §0 puts out of scope. K-GPT shows that gluing with PR-box data satisfies the same structural hypotheses.
- **(A) and (B) are not tied to one R.** As written, (A) is about some R and (B) about every R in a subclass. Their conjunction is not Main:608's mutual ε-density, which holds for a single R.
- **Fix:**
  - define T_R explicitly, including the access extension it uses, consumed from I-OPS with G_avail named (AOP-INTERFACE-2 rev1 IM-ORB (a)/(b)/(c));
  - state the plan-time negative above for the stated-access case;
  - restate (B) without circularity, e.g. "H ⇒ the δ-forms for T_R with an explicit δ(η)"; then Theorem 4, conditional, gives M_C;
  - wire K-GPT to (B): any H that the GPT-gluing R satisfies cannot give (B);
  - define I-2 equivalence as one R ∈ 𝒜(H) satisfying both directions.

R2. The quantifiers and the "every ε" claim are ambiguous (PLAN §1 "Arbitrary finite precision", Stability; §2 G6; Q-ENT; §6 rules 3 and 6).
- Fix the order ∀ε ∃R_ε, in line with BRIDGE-2 rev1's I-2, which now says "the realization may depend on ε".
- Classify each H-parameter in advance as either:
  - a physical constant held fixed across the ε-family (noise rate η, resolution r, η_D, η_R), or
  - a resource that may scale (hidden capacity, b, G).
- If a physical rate is allowed to scale as η(ε) → 0, record that as an explicit premise. Otherwise it is a free parameter fitted after the outcome.
- The stability definitions conflict with each other:
  - "Stable" is defined at fixed K with η → 0, where K_max(η, ε) → ∞.
  - So FRAGILE's "control holds only up to K_max" can never be an instability witness unless η is fixed.
  - Define stability at the fixed physical η, or drop the K_max disjunct from FRAGILE.
- G6 and Q-ENT treat (xv) as bounding hidden capacity. Ledger (xv) bounds the observer's states (C_V; Main:42, :738), not the substratum's. The owner's CAP-PHYS record (#914 c.7280802292) makes exactly this point: "A finite observer capacity does not necessarily imply a finite underlying state space."
  - Restate K_max as a function of the realization's hidden capacity, which is a free resource.
  - Add a stop condition: no bound on the number or entropy of substratum configurations is used. E3 is closed under decision N.

R3. Much of QT can be settled at plan time, so the grid should shrink (PLAN §1 perturbation classes, §3 HR-ACCUM, §4 QT, §5 K-BIJ).
- With the plan's own size measure for P-dyn (the maximum per-tick probability of D under the realization's law), a coupling and union bound gives TV ≤ K·η for any law and any adaptive π, with C = 1. Invariance is not needed. The same holds for substratum-side P-ins.
- P-prior gives TV ≤ η by data processing.
- Quantum-side P-ins gives ≤ K·η by Main:606.
- So (A)-stability under P-dyn, P-ins and P-prior is immediate. HR-ACCUM is therefore derived, not a hypothesis, for these classes. The fixed-point high-order-bit case does not matter here: TV is bounded by the probability that the trajectories ever differ, however large the later error.
- The non-trivial cases are:
  - (i) P-noise at a per-site rate, where the union bound is K·|O ∪ G_reg|·η and |G_reg| grows with capacity (G6);
  - (ii) stability of the δ-conditions in (B), e.g. V_δ's product content under P-prior.
- **Fix:**
  - record these bounds as plan-time [EA] readings;
  - redefine "linear-accumulation stable" with C independent of both K and the number of affected sites;
  - restrict HR-ACCUM to the per-site and capacity-uniform case, or drop it;
  - cut the corresponding QT cells.
- P-dyn's size should also say "under the unperturbed law, supremum over π". It is well defined for point masses, where it takes values in {0, 1}, which is consistent with K-BIJ′.

R4. Outcome-ladder defects (PLAN §6).
- (a) **Rule 6 is vacuously true** when no direction is obtained ("for each direction obtained …"), so it fires before rules 7 and 8. Require at least one direction obtained at I-2.
- (b) **No branch for a load-bearing premise labelled IQ.** Rules 3 and 4 exclude it, so a route with an IQ premise falls to rule 5, which has no premise qualifiers and also fires when both directions hold. Add a ROBUST-MODULO-IQ label, or add IQ to rule 4. Make rule 5 read "exactly one direction" and carry rule 4's qualifiers.
- (c) **Terms used but not defined:**
  - "Load-bearing": define it syntactically, as used by the deciding proof, not by QF necessity, which may stay OPEN;
  - "E": it is BRIDGE-2's category, and EVIDENCE §3 says the categories are not used;
  - the physical-support scale: the plan uses PROVISIONAL/ABSENT, while BRIDGE-2 rev1 uses SUPPORTED/PARTIAL/ABSENT-AT-BOUND/UNDETERMINED and is to consume this unit (OQ6). Adopt or map that scale.
- (d) Rule 6 should be limited to I-2 directions, so that I-1-only results reach rule 7.
- (e) Rule 4's U* clause duplicates the PROVISIONAL-ON-INPUTS suffix. Keep one.

R5. The amended §A.29 tests are not enforced by the labels (PLAN §3, §6 rule 3).
- HR-NOISE (internal), HR-DIST, HR-REC and HR-ACCUM constrain φ, so the Layer-0 test applies to them. MIX-PHYS already records NC-A's internal reading as "PENDING the Layer-0 test".
- HR-DIST and HR-ACCUM state no prediction. HR-NOISE's prediction is self-described as "a consequence to derive, not a confronted prediction".
- HR-RES's candidate prediction is not independent: N(ε) polynomial in 1/ε is already Main:586 (capacity O(K d² log(1/ε))) together with K-NET.
- "ROBUST-PHYSICAL" can be reached with every candidate at PROVISIONAL, which reads as physical establishment.
- **Fix:**
  - mark each candidate Layer-0 or not;
  - a Layer-0 candidate with no independent prediction caps the label at ROBUST-CONDITIONAL;
  - rename rule 3, e.g. ROBUST-PROVISIONAL-PHYSICAL, unless a stated support level is met;
  - delete HR-RES's prediction or replace it with one beyond Main:586.

R6. K-CL's known answer does not follow from the definitions (PLAN §1 𝔇, §5 K-CL).
- Nothing in 𝔇 requires 𝓕 to contain noncommuting instruments. A fixed-basis classical chain with a commuting family therefore meets the I-2 definition as written, so "credits nothing at I-2" can fail through the target definition rather than through the classifier.
- The expected output also names no ladder label.
- **Fix:** require 𝓕 to be the δ-net of all ≤m-outcome instruments (Main:608), or at least to contain a noncommuting pair, and give K-CL's expected label as rule 7 INTERFACE-DRIFT with its stability annotation.

R7. K-NET's expected value is wrong as stated (PLAN §5, EVIDENCE §5).
- An ε-net of the Bloch ball, which is 3-dimensional, needs O(ε⁻³) points, not O(ε⁻²).
- O(ε⁻²) is right for a net of the Bloch sphere (pure states), with mixed preparations taken as convex mixtures of net states and responses ξ_E(i) = tr(ρ_i E).
- The error is O(ε) uniformly over all effects: |Δp| ≤ ½‖ρ − ρ_i‖₁ = ½|r − r_i|, i.e. trace distance, in single-shot prepare-and-measure only.
- Under §5's no-amendment rule, a wrong expected value voids the outcome. Fix it before CK-1 and state the norm and scope.

R8. Deduplication is incomplete (PLAN §3, EVIDENCE §3).
- HR-RES overlaps IM-FIN almost exactly, and its stated motivation matches IM-FIN's. The overlap persists in AOP-INTERFACE-2 rev1 (e48deb16):
  - IM-FIN's motivation is "Finite capacity (Main:48, Lemma 1); finite causal reach per tick; read resolution";
  - IM-FIN's prediction is the rate at which the gap closes;
  - rev1's EVIDENCE line 55 makes read resolution a named assumption of that unit.
  - HR-RES needs an explicit Overlap line like HR-REC's. Clause (b) and the capacity-rate prediction belong to AOP-INTERFACE-2.
- HR-RES's physical support "through (xv)" is CAP-PHYS's question (#914 c.7280802292). Consume CAP-PHYS's standing; do not score it here.
- HR-REC's mechanism ("redundant storage … needs a low-entropy supply") and its prediction (persistence bounded by low-entropy capacity) duplicate RECFORM-2/H-PH. That unit is accepted INCONCLUSIVE at 6796a9c3 (#914 c.7279706105), and the EVIDENCE does not cite it (a §A.19 miss). The same applies to Q-ENT's low-entropy-supply question.
- G2, exact arithmetic replaced by finite registers, is the problem of #945 (F945-R proof note r1, real entries, constant 14) and #1307. Either drop G2 as a direct target or state what part of G2 is not #945's. HR-RES, which concerns the observer's read resolution, does not touch the hidden simulator's arithmetic precision, so "HR-RES targets G2" should be removed.

R9. HR-NOISE's internal reading could become a mixing claim in disguise (PLAN §3 HR-NOISE, EVIDENCE §4).
- NC-A is i.i.d. additive noise over sites and ticks (BSM-2 PLAN:155).
- A deterministic φ can supply fresh i.i.d. influence over K ticks only through:
  - (a) a pre-loaded high-entropy reservoir routed by φ, which consumes (iv) and hidden capacity ≈ K·|O ∪ G_reg|·H(ν_η) and is in scope; or
  - (b) mixing of the hidden sector, which is barred.
- State that only (a), or a mechanism with a finite-K independence proof that uses no mixing, is admitted.
- Mark BSM-2's Stat(ε) = {Haar} (a stationary, asymptotic result) as not consumed.
- Include the reservoir's size in the resource scaling.

R10. Citation and standing corrections.
- (a) BSM-2: record the acceptance at #1059 c.7283687083 (EVIDENCE §4, §6; PLAN §10). It stays off `main`, so U* is unchanged.
- (b) PLAN §0 "Coordination" attributes to #914 c.7285179493 an ownership split ("This unit owns one question…", FP-4 ownership) that the comment does not contain. That comment covers BRIDGE-2, AOP-INTERFACE-2 and COMPLEX-PHYS only. Mark these bullets as the plan's own scoping.
- (c) The "Owner framing (coordinating session, not a separate record)" is used to shape the Goal link and §2, but it is not quoted with a time or recorded (§A.42 item 7). Either cite a record or state that nothing depends on it, and list it in §10.
- (d) Update BRIDGE-2 to rev1 e6c0f651, which changes the I-2 wording, the IQ test and the support scale, and AOP-INTERFACE-2 to rev1 e48deb16, in PLAN §1, §7 and §10 and EVIDENCE §3. Against rev1, the IM-REC and IM-FIN deduplication still holds in substance, but see R8.
- (e) Add RECFORM-2 (6796a9c3), CAP-PHYS, #1059 c.7283687083 and #945/F945-R to the §10 trace, each classified.

R11. C4 is overstated, and its norm is used inconsistently (PLAN §2 C4, §3 HR-RES(a), HR-DIST, Q-CEIL).
- At fixed d, the induced trace norm is a supremum over a compact set. A finite δ-net of inputs and effects therefore reproduces it up to (1 + O(δ)), and unit 2 §1.1 records norm equivalence at fixed dimension. So the all-input norm is not "unbounded test resolution". HR-RES(a) has content only through which tests 𝒯_K excludes, which is exactly Q-CEIL and depends on I-OPS.
- HR-DIST is stated "in family norm", the very norm C4 calls unjustified.
- 𝒯_K has two sources: "fixed by capacity" (HR-RES rejection criterion) and "consumed from I-OPS" (Q-CEIL).
- **Fix:**
  - restate C4 as "unrestricted test set";
  - give 𝒯_K a single source;
  - state HR-DIST in d_𝒯 or justify the family norm;
  - note that under stated access the ceilings already put 𝒯_K in the configuration basis, so Q-CEIL then yields rule 7.

**Nits**

- N1. K-QM cites "Main:608" for the telescoping lemma. The lemma is at Main:606; Main:608 uses it.
- N2. "C4's positive conditional memory at an accessible order (`c4r_implies_pIndivisible`)" does not describe that theorem, which is the revival no-go: C4r rules out P-divisibility within the horizon. Correct the description or cite the conditional-memory result instead. Noise tends to restore divisibility, so this preserved result is directly at risk under HR-NOISE.
- N3. HR-DIST is trivial at stated access: configuration-basis reads are exactly local Lüders (`readout_is_localLuders`), so η_D = 0. Its content exists only under an access extension. Say so.
- N4. Q-JOINT says "smallest", but removing one member at a time establishes an irredundant (minimal) set, not a minimum-cardinality one.
- N5. #1216 Level B includes composition (Main:584 clause (4)); 𝔇 does not. Include composite experiments or state that they are out of scope.
- N6. #1216 says "a preloaded table of quantum predictions could satisfy Level A without explaining anything". With G1 supplied, (A) is a representation result, so the Goal link should say that only (B) and the uniformity of H across the class bear on Level B.
- N7. G6's O(K d² b + K log G) is the fixed-point bound and depends on the open G3 law bound (Main:586). Mark it as conditional.
- N8. K-REP is a classification rule, not a control with a measured answer. Merge it into rule 2 / CIRC-3.
- N9. EVIDENCE §1's "Main:82 Stated interventions" is fine: the text is inside Main:82's Theorem statement. Citing ":82 (4)" would be more precise.
- N10. Proportionality (§A.41). After R3, roughly 20 of the 35 QS/QT/QF cells are settled or collapse, so §3 and §4 can be cut accordingly. The §2 map and EVIDENCE are proportionate.
- N11. The §A.42 item 8 table classifies its rows correctly. "AOP-INTERFACE-2 scores … inputs at U*" is support off `main`; the plan's "narrow the claim" route under PROVISIONAL-ON-INPUTS closes that gap, provided the narrowing is stated in the verdict text.

***

## 2. Targeted check: plan rev1 at `ec10f03b`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:15 UTC.

Targeted check of the OI-QM-APPROX-2 plan rev1 at ec10f03b against my rev0 review of c6549ce7. Read-only; nothing was written.

**VERDICT: ACCEPT-WITH-NITS.** Nothing blocks. Rev1 resolves R1–R11 and N1–N11 in substance.

**Writer's point 1: does δ-record N3 support "every T_R family is an exact quantum instrument" under (a)?**
Yes, with premises the plan should carry.
- N3 (REPORT.md §N3 at dac20314) writes every branch as F_a(X) = Tr[K_a (X ⊗ |r_0⟩⟨r_0| ⊗ μ) K_a†].
  - Each branch is completely positive: a product input, a conjugation, then a partial trace.
  - Σ_a tr F_a(X) = tr X, by Σ K†K = 1 (N2).
  - So V_0 holds exactly, for every admissible protocol of R-dyn, the stated interventions included.
- What N3 consumes:
  - P-prod, the product content of ledger (iv);
  - (iii), bijectivity;
  - (xvi), iteration of one map.
  - It is a paper derivation [PD], recorded on `main` as [P-rec].
- This supports a soundness term of 0 family by family.
  - At the level of histories, M_C soundness additionally needs composition, rule (c), which F3 says fails because of hidden memory.
  - The plan's "if T_R meets unit 2's structure rules" condition covers this.
- See N2 below for the wording.

**Writer's point 2: is the threshold 1/368 or roughly 1/(368(N_Λ+1))?**
The writer is right; it is 1/368 for U.
- Unit 2 Theorem 8 gives V_κ, U_κ, I_{(N_Λ+1)κ}, C_{2κ} and L_{2κ}, with κ = 184ε. The (N_Λ+1) factor multiplies only the I_δ term.
- So U_{184ε} contradicts N-ceil (U fails for δ < 1/2) whenever 184ε < 1/2, that is ε < 1/368.
- This lies inside Theorem 8's own range ε ≤ 1/48, which the plan should state alongside it.
- My earlier figure came from the combined C_{δ(ε)} with δ(ε) = 184(N_Λ+1)ε. That is valid but needlessly weak for U.

**Spot-checks of the other items**
- **R1.**
  - T_R is defined, with G_avail consumed from IM-ORB.
  - (B1) and (B2) are non-circular.
  - One R_ε serves both directions.
  - K-GPT is wired to (B), and its bound is correct: CHSH ≥ 4 − 8ε, so some setting pair has TV ≥ (4 − 2√2)/8 − ε.
- **R2, R3.**
  - Parameter classes, fixed η₀ and the E3 stop condition are in place.
  - The (A) stability readings are recorded as [EA], and QT is reduced to the open cells.
- **R4.**
  - The FRAGILE label is no longer vacuously true.
  - There is an IQ branch, and ONE-DIRECTION now requires exactly one direction.
  - "Load-bearing" is defined, and BRIDGE-2 rev2.1's scale is adopted. That scale (SUPPORTED, PARTIAL, ABSENT-AT-BOUND, UNDETERMINED) is present at 65cda9e5.
- **R5–R9.**
  - Layer-0 tests and the prediction cap are in place.
  - K-CL now expects INTERFACE-DRIFT.
  - K-NET uses a Bloch-sphere net with O(ε⁻²) points.
  - HR-RES is dropped, and overlaps with IM-FIN, IM-REC, RECFORM-2 and #945 are deduplicated.
  - HR-NOISE is restricted to mechanisms (a) and (b), and Stat(ε) is not consumed.
- **R10, R11.**
  - The BSM-2 acceptance (#1059 c.7283687083) is recorded.
  - The scoping is labelled as the plan's own, and the owner framing is removed.
  - C4 is restated, and 𝒯_K has a single source.
  - Main:175–176 (accessible conditional memory) and the cenv-screen record resolve at D.

**Nits**
- **N1. Rule 3 can fire under an extension.** Rule 4 lists "extension (b) or (c)" as a downgrade, but rule 3 does not exclude it. With first-match ordering, a route under (b) whose premises are all SUPPORTED would get ROBUST-SUPPORTED.
  - Fix: add "no extension (b) or (c) unless it is itself SUPPORTED" to rule 3's exclusions.
- **N2. The plan-time negative in §1 (line 43) needs its premises and range.**
  - Carry N3's premises: P-prod/(iv), (iii) and (xvi), at [PD]/[P-rec] standing.
  - Change "so the soundness half holds with δ = 0" to "each family's soundness term is 0; the history-level M_C needs rule (c)".
  - State "M_C < ε ≤ 1/48" beside the 1/368 threshold.
- **N3. Repin AOP-INTERFACE-2 to the accepted rev2.1, 9ed62212**, in §0, §1 and §10. The rev2 → rev2.1 diff does not touch IM-ORB, IM-FIN, IM-REC or G_avail.
- **N4. Cite Decision N's primary record.** It is #1245 c.7276768866, owner-quoted in #914 c.7279708462. #914 c.7278145390, which the plan cites, only restates it. Cite the primary record in §9 and §10.
- **N5. BRIDGE-2 rev2.1's I-2 pin is stale.** It pins I-2 to APPROX-2 at c6549ce7 ("matches APPROX-2 §1"). Rev1 changed I-2 (the δ-net 𝓕, composites, one R_ε at fixed constants), so BRIDGE-2 should repin to ec10f03b. This is BRIDGE-2's change to make, not this plan's.

***

## 3. Result review: CK-4 and REPORT at `ebd341e9`. Verdict: REVISE, with a narrow scope

Delivered to the coordinating session at 2026-11-30 18:25 UTC.

Independent non-author result review of OI-QM-APPROX-2 at ebd341e9, covering CK-2a d544b5cc, CK-2b 90e5b50f, CK-2c 5894f488, CK-3 f85312c3, and CK-4 with REPORT.md. Read-only; nothing was written. The owner guidance at #914 c.7287788745 is folded in as R2 and R3.

**VERDICT: REVISE, with a narrow scope.** The label ONE-DIRECTION (A) is correct and does not change. Three text corrections are needed before landing:
- the printed horizon bound K*(ε) is wrong;
- the information-decay bound is stated more broadly than its proof covers;
- some statements of F-NOISE-B and the gem classification claim more than the work shows.

All three are confined to stated lines. A delta check of those lines is enough; no new execution pass is needed.

**What checks out**
- **The label follows from the frozen PLAN §6 ladder.**
  - Rule 1: all eight controls re-derive correctly. I checked K-BIJ′, K-GPT's (4 − 2√2)/8 − ε, K-ceil and the K-NET sphere net by hand.
  - Rule 2: does not fire. IQ-KIN is labelled, and (A) is printed as a representation.
  - Rules 3–5: each needs (B), which is not obtained:
    - under (a), by the plan-time negative, conditional on structure rule (c), plus INTERFACE-DRIFT;
    - under (b) and (c), because rule (c) for T_R is open (δ-record F3, on `main`) and the extension inputs are not supplied.
  - Rule 6 fires: (A) holds at I-2 for every ε (Main:576/:608, under G2) and is stable.
- **(A)'s stability is C = 1 under P-dyn, P-ins and P-prior.** The coupling bound (first visit to D, union over ticks, any law, any adaptive π) and data processing for P-prior are correct as derived in CK-2a.
- **The Q-CEIL witness (√2 − 1)/2 is correct.** Equalizing |a − 1/2| against a(1 − a) gives a = 1/√2 (or 1 − 1/√2).
- **F-NOISE-B's mathematics is correct (CK-2c §2).**
  - P(output = σx) = Σ_y P(Y = y)·ν(σx − y) ≤ ν_max.
  - ‖ρ − |ψ⟩⟨ψ|‖₁ ≥ 2(1 − ⟨ψ|ρ|ψ⟩).
  - So U_δ fails for δ < 2(1 − ν_max).
  - Transfer through unit 2 Theorem 8: if M_C < (1 − ν_max)/92 ≤ 1/48, choose ε′ strictly between them; then U_{184ε′} with 184ε′ < 2(1 − ν_max) is a contradiction. Hence M_C ≥ (1 − ν_max)/92, under the structure rules.
  - The floor is the same for exact QM given the same noise. The argument uses only a fresh additive noise tick at the end of every operation. QM with N applied after every operation is closed under composition (N∘Φ∘N∘Ψ = N∘(CPTP)) and meets the identical bound. So the floor measures distance from ideal QM, as CK-2c says.
- **R-CK4-1 agrees with AOP-INTERFACE-2 r1 DV-14 (2b19aad1).**
  - W-CONE needs C-a(cone) plus the control premise.
  - FP-4-cl needs C-a(sharp), or seeds approaching sharpness. The t·sharp family has |β| ≤ t/2, so its closure is not the effect set.
  - Ceiling visibility needs only an off-basis effect r∘g. That is a paper derivation [PD], conditional on the control premise (ABSENT-AT-BOUND). It is correctly kept apart from FP-4-cl.
- **The readings.** R-BOUND, R-TICK (I)/(II)/(II′) and R-FRESH are each fixed in CK-2c §0 before the node that uses them, and are defensible.
  - R-FRESH is necessary: without it the realization could subtract the noise.
  - Using (I) is a favourable choice, and it is correctly not credited.
- **AW-APX2-2 is genuine.** The δ-record's admissible protocols (its PLAN, R-dyn steps (a)–(d)) treat interventions, readouts and feed-forward as steps separate from the ticks (F4 states "t = 1 with no tick"). Nothing on `main` states this as an idealization of an embedded observer.
- **The four information-theory results are correct as used** (REPORT verification table; CK-3 §4). I confirm them from standard knowledge, not from a first-hand reading in this session:
  - SDPI in mutual-information form, I(U;Y) ≤ η_KL(K)·I(U;X) for U → X → Y, with η_KL = sup I(U;Y)/I(U;X) (Ahlswede–Gács 1976; Anantharam et al. 2013; Polyanskiy–Wu 2017);
  - tensorization, η_KL(K₁ ⊗ K₂) = max(η_KL(K₁), η_KL(K₂)), valid for arbitrary correlated inputs (same sources);
  - η_KL ≤ η_TV on finite alphabets (Cohen–Kemperman–Zbăganu; Polyanskiy–Wu);
  - Pinsker, TV ≤ √(D/2) in nats.
  - C-N ⇔ η_TV(N) < 1 for x ↦ x + ξ is correct: the supports overlap iff x′ − x ∈ supp ν − supp ν.
  - The partition into cases (i), (ii) and (iii) is consistent.
  - The semantics "outcome as read when produced" is the reading adaptivity requires at Main:578 clause (1). The alternative, re-reading records at the end, would only strengthen the bound, so the result does not depend on that choice.
- **Scope and provenance.**
  - Nothing is adopted, and negatives are scoped to the four candidates, three extensions and the stated readings.
  - The CK-2b consequences are applied: ROBUST-SUPPORTED is unreachable, and IQ-KIN is carried.
  - PROVISIONAL-ON-INPUTS is correctly withheld from the label, because the deciding links are on `main`. It is correctly narrowed onto the (b)/(c) and NC-A annotations.
  - The landing condition (a merge commit keeps the checkpoint order reachable from `main`) matches §A.42 item 8 and the δ-record precedent.

**Required items**

R1. **The printed K*(ε) is wrong** (CK-3 §2.2; CK-4 §3 "Printed beside the label"; REPORT).
- The step "under the product of the marginals, P(o₂ = o₁) = 1/2" assumes the realized o₁ is exactly fair. Under (A) at accuracy e, it is only within e of fair, so Σ_a p₁(a)p₂(a) ≤ max p₁ ≤ 1/2 + e.
- With s = √(η_KL^{K′}·ln 2 / 2), the correct chain is 1 − e ≤ P_R(o₁ = o₂) ≤ 1/2 + e + s, so e ≥ (1/2 − s)/2.
- Hence (A) fails at accuracy ε for ε < 1/4 and K′ > K*(ε) = log(2·ln 2 / (1 − 4ε)²) / log(1/η_KL(N)).
- The qualitative result stands: the horizon bound does not depend on capacity.
- Fix: correct the formula, the range (ε < 1/4) and the lower bound (1/2 − s)/2 at all three sites.

R2. **Scope of the information-decay bound** (owner guidance, point 1; CK-3 §2.2, §2.6; CK-4; REPORT's productivity table and findings).

What the proof covers:
- Active error correction carried out by the realization's own bijections is covered, including adaptive correction and the use of fresh reservoir or ancilla values. Each tick is Y = B(W_t, V) followed by N^{⊗W}, with V independent of (Z, W_t). Then I(Z; B(W_t, V)) ≤ I(Z; W_t, V) = I(Z; W_t), and SDPI with tensorization gives the factor η_KL(N) per tick.
- Clean ancillas carry no information about Z, and any site they occupy is noised from the next tick on. So in a closed system satisfying the hypotheses, no internal correction mechanism escapes the bound. This is the Evans–Schulman type of limit.

What it does not cover, and what must be stated with every use:
- **(a) Every information-carrying site is noised every tick after B.** Any site that holds information about Z without being noised is immune storage, i.e. case (ii), where the bound fails and (A) is robust.
- **(b) The noise is fresh and independent per site and tick, and C-N holds.** Case (iii) is OPEN.
- **(c) K′ counts noised ticks between the production of o₁ and of o₂, not protocol steps.** Under R-TICK (I) a realization may run no ticks between steps, and then the bound gives nothing. CK-3 §2.2 and CK-4 say "protocol gap K′"; tie it to ticks, i.e. to (II)/(II′) or an explicit tick count.
- **(d) Classical configuration noise of NC-A type in a closed realization.** Correction that draws on an external supply of fresh low-entropy ancillas noiselessly at use, as in standard fault-tolerance models, is outside the hypotheses.

Narrow these statements accordingly:
- "for every realization, every capacity, and every low-entropy supply placed in W";
- the REPORT's "robustness at fixed noise is decided by noise-immune storage, not by a low-entropy supply". This is a trichotomy with case (iii) OPEN, not a dichotomy;
- "A low-entropy start … does not by itself give records robust to per-site noise". Add "when every information-carrying site is noised every tick (C-N)".

R3. **F-NOISE-B must carry its noise-model assumptions** (owner guidance, point 2).
- Every statement must name:
  - NC-A additive noise, fresh and i.i.d., on the current slice of every accessible site at every tick, the carrier's own sites included;
  - R-TICK (II), so that every operation ends with a noised tick;
  - R-FRESH.
- CK-2c states them. These statements drop some or all of them:
  - REPORT, Verdict: "The (B) floor under the embedded tick reading is U_δ ≥ 2(1 − ν_max) for all R" (names only the tick reading);
  - REPORT, productivity table: "any fixed per-tick noise on the carrier gives …" and "Coverage of ideal QM at arbitrary precision is incompatible with fixed per-step noise once every operation takes substratum time". These read as universal, and (II′), where the last action is noiseless and a majority construction might lower the floor, is OPEN;
  - CK-4 §3, FRAGILE witnesses: carries (II) only; it lacks the NC-A coverage of the carrier's sites and R-FRESH.
- Also write the floor as "U_δ fails for every δ < 2(1 − ν_max)", not "U_δ ≥ …".
- Add once: the floor is a property of this noise placement and applies equally to noisy QM; it is not a claim about noisy physical systems in general.

R4. **The productivity classification claims too much** (REPORT, productivity table).
- **AW-APX2-5 is not a hidden assumption.** Main:60 states: "a realization in the sense of §3.4 carries its own fixed hidden prior μ_H as part of the realization datum … the counting measure is the default, not a constraint on representations." The gluing theorem (Main:576) is in §3.4. So the prepared start of the gluing realization is covered on `main`. Reclassify it as CONFIRMING, or as ELABORATING if it records the tension with ledger (iv)'s wording "for constructed realizations". Drop "not stated anywhere on `main`".
- **F-NOISE-B is better classed ELABORATING.** By its own pressure test, it is the immediate consequence of placing a fresh non-trivial noise channel at the end of every operation, and it holds equally for noisy QM. Against ideal QM that is the obvious restatement, so it does not pass the §A.31 bar for NEW.
- **The "gem" verdict survives** on the Q-ENT case (i) bound, which is NEW to the corpus, conditional on [O] and as narrowed in R1 and R2, and on AW-APX2-2. Restate the line "The verdict rests on F-NOISE-B and on the Q-ENT dichotomy" accordingly.

**Nits**
- **N1.** REPORT, Verdict, "(B) under stated access is excluded … the coverage negative": add "under unit 2's structure rules", as CK-4 §3 has it.
- **N2.** Cite the [O] items with locations (for example Polyanskiy–Wu 2017 on SDPI, the equality of the KL and mutual-information coefficients, tensorization and η_f ≤ η_TV), and keep "pending first-hand confirmation". My confirmation is a reviewer's check, not a first-hand reading.
- **N3.** Credit the case (i) mechanism as an application of known noisy-circuit information decay (Evans–Schulman type) when it is presented as NEW. That keeps the novelty claim relative to the corpus.
- **N4.** CK-3 §2.2 says "I(Z; B(W_t)) = I(Z; W_t)". With fresh inputs V the correct form is "≤ I(Z; W_t, V) = I(Z; W_t)", which is the form R2 relies on.

***

## 4. Delta check: CK-4 and REPORT r1 at `69bc6d60`. Verdict: CONFIRMED-WITH-NITS

Delivered to the coordinating session at 2026-11-30 18:34 UTC.

Delta check of OI-QM-APPROX-2 r1: `git diff ebd341e9 69bc6d60` in the unit directory, covering CK-4-VERDICT.md §3–§4 and REPORT.md. Read-only; nothing was written.

**VERDICT: CONFIRMED-WITH-NITS.** The writer's dispute of my R1 is correct. My earlier confirmation that tensorization holds "for arbitrary correlated inputs" was wrong. The χ² replacement is sound. The label ONE-DIRECTION (A) is unchanged and still follows from the cells.

**1. R-CK4-3: the dispute, the counterexample and the χ² bound**
- **The counterexample is correct.**
  - Take P equal to ½δ_{0ⁿ} + ½δ_{1ⁿ}, Q equal to δ_{0ⁿ}, and the channel BSC(δ)^{⊗n}.
  - Then D(Q‖P) = ln 2, while D(QK‖PK) → ln 2, because majority decoding separates the two outputs.
  - So the input-independent coefficient η_KL(BSC^{⊗n}) → 1, consistent with η_TV(BSC^{⊗n}) → 1.
- **What does tensorize.** Only the input-dependent coefficient does, at product input laws: η_KL(P_X^{⊗n}, K^{⊗n}) = η_KL(P_X, K). A realization's registers carry correlated laws, so my statement was in error. It also invalidated my proposed K*(ε) and my claim that "capacity-independent stands".
- **The χ² route is correct, step by step.**
  - Parseval gives χ²(P‖U) = Σ_{k≠0}|P̂(k)|² ≤ qⁿ − 1.
  - Additive product noise multiplies P̂(k) by Π_i ν̂(k_i). For k ≠ 0, at least one factor has modulus at most ρ, and the rest at most 1, so χ² contracts by ρ² per tick.
  - Bijections preserve U, and so preserve χ²(·‖U).
  - Adjoining independent uniform V leaves χ² unchanged, and marginalization does not increase it.
  - I(o₁; W) = Σ_a p_a D(P_a‖P̄) ≤ Σ_a p_a D(P_a‖U), because Σ_a p_a D(P_a‖U) = I + D(P̄‖U).
  - D ≤ ln(1 + χ²) by Jensen. Each conditional law P_a evolves under the same kernel, since the fresh inputs are independent of o₁.
  - Hence I(o₁; o₂) ≤ I(o₁; W_{t₂}) ≤ ln(1 + ρ^{2K′}(qⁿ − 1)) ≤ ρ^{2K′}qⁿ.
  - Combining with R-CK4-2 (s < (1 − 4ε)/2) gives the stated threshold, n·ln q < 2K′·ln(1/ρ) − ln(2/(1 − 4ε)²). I re-derived it.
- **The narrowing follows.** Withdrawing "capacity-independent", giving a capacity lower bound linear in K′, and marking achievability OPEN are all correct.

**2. R-CK4-4 is correct.**
- With 0 ∈ supp ν, |ν̂(k)| = 1 forces ω^{ka} = 1 on all of supp ν, i.e. supp ν ⊂ ker χ_k.
- Every proper subgroup of ℤ_q is such a kernel.
- So ρ < 1 if and only if ⟨supp ν⟩ = ℤ_q. Case (iii) is closed for NC-A, and C-N is no longer needed.

**3. R-CK4-5 is correct and adequately scoped.** It meets the owner's guidance at #914 c.7287788745.
- Hypotheses (a)–(d) are those I asked for.
- The previous-slice addition is correct. NC-A noises only the current slice, so in the abstract Main:576 class, previous-slice coordinates are immune storage.
- The reservoir addition is correct. Unused ν-distributed values are non-uniform fresh inputs, which raise χ² to uniform, so excluding them under (d) is right.
- The bound covers active and adaptive correction only through the realization's own bijections with uniform fresh inputs, and says so.

**4. The other items were applied as specified**
- **R-CK4-2:** e ≥ (1/2 − s)/2, for ε < 1/4.
- **R3 / R-CK4-7:** F-NOISE-B carries NC-A (fresh, i.i.d., current slice of every accessible site including the carrier's own), R-TICK (II) and R-FRESH. This holds in CK-4 §3 and in REPORT "Printed beside the label", together with the scope sentence. (II′) is OPEN, and under (I) the floor does not arise.
- **R4 / R-CK4-8:**
  - AW-APX2-5 and F-NOISE-B are both reclassified ELABORATING; AW-APX2-5 now cites Main:60.
  - The gem now rests on the corrected case (i) bound and on AW-APX2-2, which is proportionate.
- **N1:** "under unit 2's structure rules" is added at all three sites.
- **N2 / N3 / R-CK4-9:** sources are named and still pending first-hand reading; Evans–Schulman and ABIN are credited.
- **N4 / R-CK4-6:** "≤ I(Z; W_t, V) = I(Z; W_t)".
- **Owner direction #914 c.7287869351:** applied.
  - Both timing models are kept, and their consequences are kept apart (CK-4 §3; REPORT).
  - (I) is treated as an idealization unless independently justified.
  - No reading is declared physical.
- CK-2a to CK-3 are unchanged, and every correction names the line it supersedes.

**Nits (optional; no further check needed)**
- **N-a. The exponent for the native second-order update.** R-CK4-5 (a)'s parenthetical, "a dynamics that sends every coordinate through a noised slice each tick (as the native second-order update does)", overstates the per-tick contraction.
  - Under NC-A, a Fourier mode with zero current-slice component is not contracted on that tick.
  - Under (p, c) ↦ (c, F(c) − p), every mode is contracted on at least one of every two consecutive ticks.
  - So the factor is about ρ^{2⌊K′/2⌋}, not ρ^{2K′}, and the linear-in-K′ conclusion keeps its form. State that exponent, or require NC-A′.
- **N-b. Imprecise wording in R-CK4-3.** "Tensorization of the input-independent KL contraction coefficient holds for product input distributions" should read: "the input-dependent coefficient η_KL(P_X, K) tensorizes at product P_X; the input-independent η_KL(K^{⊗n}) can exceed η_KL(K)".
- **N-c. Fixed control registers.** Add to (d) that fixed, o₁-independent control registers that are only read (the program register, the counter) are absorbed into a time-dependent bijection B_t. Any other unnoised coordinate read by B is a fresh input under (d).
- **N-d. Remaining "U_δ ≥ 2(1 − ν_max)" wording.** REPORT's CK-2c row still writes it this way. Change it to "U_δ fails for every δ < 2(1 − ν_max)".
