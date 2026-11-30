# OI-QM-APPROX-2 under #1216: physically justified robustness of finite-precision quantum equivalence (plan, rev1.1)

This plan is fixed before any argument. Every question below is **open** at this commit; plan-time readings marked [EA] are re-derived at CK-2a. `EVIDENCE.md` beside it defines the labels [K], [P-main], [P-rec], [P-off], [O], [L], [EA] and [PD].

**Revision.** rev1 applies the independent plan review of rev0 (`c6549ce7`, REVISE): R1–R11 and N1–N11. (B) is restated on a defined T_R without circularity; quantifiers, parameter classes and stability notions are fixed; settled cells are recorded as [EA]; HR-RES is dropped; the ladder adopts BRIDGE-2 rev2.1's categories. rev1.1 applies the four nits of the targeted check of rev1 (`ec10f03b`, ACCEPT-WITH-NITS) and changes nothing else.

## 0. Standing

- **What this is.** A bounded, paper-only plan written by a model. It contains no argument and no result, and adopts, establishes and authorizes nothing.
- **Accountable Issue.** #1216 (Foundational; owner ranking 2026-11-09). Parent programme #1169.
- **Planning authorization.** Owner `amaybaum`, recorded at #1216 c.7285202890 (2026-11-30T16:46:22Z), quoted: "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS." "OI-QM-APPROX-2 (#1216): Investigate physically justified robustness of quantum equivalence." "Apply the amended §A.29 physical-first methodology to all three. Independent plan acceptance and separate execution approval remain required." No other statement of scope is relied on.
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; `Main:n` is a line of `papers/Main.md` at `D`.
- **Location.** `verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/`, branch `research/approx2-1216-20261130`, PR #1686.
- **Rules.** AGENTS.md at `D`: §A.29 (physical-first clause, three support levels, Layer-0 test), §A.19, §A.22, §A.31, §A.34, §A.41, §A.42 item 8, §A.46, §A.47 and the Code Review Rules.
- **Scoping (this plan's own; no owner record divides the work this way).** BRIDGE-2 (#1211, PR #1681, rev2.1 `65cda9e5`) integrates conditional results. AOP-INTERFACE-2 (#914, PR #1682, rev2.1 `9ed62212`, accepted) treats operations, effects, records, read resolution and FP-4. RECFORM-2 (`6796a9c3`) treats the low-entropy supply of records. #945 and #1307 treat the gluing simulator's register arithmetic. This unit asks only: given the operation set and access extension those units name, under which physical principles does finite-precision equivalence at I-2 hold, and is it stable?

## Goal link (§A.47)

- **Item served.** #1216 Level B. For each named candidate, with a named access extension, the work decides: whether it supplies the δ-forms for the observer's theory T_R with an explicit δ(η); whether I-2 equivalence then holds at fixed physical constants and is stable; and what fails without it.
- (A) is a representation built on supplied data. Only (B), and the uniformity of the candidates across the class of experiments, bear on Level B.
- No outcome is expected. A route closed by controlled argument serves the goal as fully as one opened.

***

## 1. Target (fixed now; BRIDGE-2 rev2.1 re-pins its I-2 here)

**Data.** 𝔇 = (d, ρ₀, m, K). 𝓕 is the δ-net, in diamond norm, of all instruments on ℂ^d with at most m outcomes, preparations included (Main:608), so it contains noncommuting instruments. Composite data, d = d_A·d_B with local families I_a ⊗ I_b (Main:584 clause (4)), are included.

**Realization.** A finite reversible deterministic embedded realization R (Main:576) with the interface of Main:42. 𝒜(H) is the set of such R satisfying H's candidates, H's named access extension, and the on-`main` posits each route names.

**Observer theory T_R.**
- At each level n of a stated set Λ, its available families are those induced on C_V × Fin n by admissible protocols, as in the δ-record's R-dyn reading (its §2.3): ticks of φ, configuration readouts, feed-forward, the stated interventions, and the controls of one access extension G_avail.
- G_avail is consumed from AOP-INTERFACE-2 rev2.1 IM-ORB: (a) the stated-access group; (b) one named control premise of #914 rows 6, 8 or 9 (K∞-Trans, `DenseBoundaryOrbit`, (iv) full reversible control); (c) the MM-4 group, for Σ_MM only.
- No structure rule is assumed for T_R (the δ-record's F3: rules (c) and (d) are not established for it).

**Metric.** Record laws are compared in total variation (TV) over every adaptive protocol π over 𝓕 through K. M_C at (d, m, K) and the δ-forms V_δ, I_δ, U_δ, C_δ and L_δ are as in unit 2 (`APX/unit2/PLAN.md` §2–§3), in the family induced trace norm. At fixed d and level that norm equals its value over a finite net of inputs up to 1 + O(δ) (unit 2 §1.1), so it is a finite-test quantity at fixed dimension.

**Directions (separate statuses, §A.34).**
- **(A) Coverage at ε.** sup_π TV(P^Q_π, P^R_π̂) ≤ ε.
- **(B) Soundness at ε.** (B1) H ⇒ the δ-forms for T_R on Λ with an explicit δ(η), where η are H's physical constants. (B2) M_C(T_R, Q) ≤ ε, by unit 2 Theorem 4 or unit 3 Theorem 4η, conditional on structure rules for T_R. Theorem S gives the soundness half from V_δ and I_δ alone, carrying C7.
- **I-2 equivalence.** For every ε > 0 there is R_ε ∈ 𝒜(H) satisfying (A) and (B) at ε, one R_ε for both directions, with H's physical constants held fixed.

**Plan-time negative under (a) [EA, from P-rec].** T_R lies in 𝒞_diag (δ-record N-ceil-dyn), so U_δ fails for δ < 1/2. Each family of T_R is an exact quantum instrument (Σ K†K = 1, then a partial trace; δ-record N3, [PD]/[P-rec], resting on P-prod from ledger (iv), on (iii) and on (xvi)), so each family's soundness term is 0; the history-level M_C needs rule (c). If T_R meets unit 2's structure rules, Theorem 8 (m, K ≥ 2, full level set, for M_C < ε ≤ 1/48) would give U_{184ε}, impossible for ε < 1/368. So (B) is non-trivial only under (b) or (c).

**Parameter classes (fixed now).**
- *Physical constants*, fixed across the ε-family: the noise law and rate η₀, the disturbance bound η_D, the record error rate η_R, and the hidden prior.
- *Scaling resources*, which may grow with ε, K and the data: hidden capacity |C_H|, G, b, the reservoir, and |O ∪ G_reg|. The last is subject to CAP-PHYS's answer on a uniform observer bound, consumed when available; ledger (xv) bounds the observer only (#914 c.7280802292).
- A result that needs a constant to scale (η(ε) → 0) names that as a premise, and its label is at most ROBUST-PROVISIONAL.

**Perturbations.**
- **P-dyn:** φ′ differs from φ on D, of size η = sup_π max_{t≤K} P_π(x_t ∈ D) under the unperturbed law (0 or 1 on a point mass).
- **P-ins:** substratum side, φ_a changed on a set, sized as in P-dyn; quantum side, each instrument within η in diamond norm.
- **P-prior:** the prior within η in TV.
- **P-noise:** HR-NOISE at per-site rate η on O ∪ G_reg.

**Stability notions.**
- *Stable under P:* the conclusions hold with ε + ω_P(η), with ω_P(η) → 0 as η → 0 at fixed (d, m, K).
- *Capacity-uniform:* ω_P ≤ C·K·η, with C independent of K and of the number of sites.
- *Robust at η₀:* I-2 equivalence holds at the fixed η₀ > 0.
- *Horizon-bounded at η₀:* ε is reached only for K ≤ K_max(η₀, ε, |C_H|), hidden capacity being free.

**Plan-time readings [EA].** P-dyn: coupled runs differ only after a first visit to D, so TV ≤ K·η for every law and adaptive π (C = 1). Substratum-side P-ins: the same argument. Quantum-side P-ins: K·η (Main:606). P-prior: TV ≤ η (data processing). So (A) is stable and capacity-uniform under these classes. P-noise: the union bound gives only K·|O ∪ G_reg|·η, so this cell is open.

***

## 2. Physically unjustified conditions (plan-time map; Q0 re-derives it)

"Unjustified" means that no physical derivation is on `main`; it does not mean false. EVIDENCE §2 locates each item.

**δ-conditions record (D1 RELOCATED).**
- **C1.** V_δ (δ = 0) rests on ledger (iv), a posit, of which only the product content P-prod is used; it also consumes (iii), part-empirical, and (xvi), not derived.
- **C2.** I_δ rests on H-obs (G→) and (G←), new provenance and open. On the dynamical reading it is OPEN beyond the parking capacity, and within it needs H-perm.
- **C3.** U_δ fails for δ < 1/2 for every sourced theory (N-ceil). C_δ and L_δ are not addressed.
- **C4.** The δ-forms quantify over an unrestricted test set: every input and every effect, interference tests included. At fixed d this is not unbounded resolution (§1). Its content is effect availability (IM-ORB, FP-4), which is consumed and not targeted.
- **C5.** Theorem 4's C_δ is uniform over all families and the unitary continuum (unit 2 §3.5). Theorem 4η admits η-forms of the rules, with no physical source for η on `main`.
- **C6.** Theorem 8 needs m, K ≥ 2 and a full level set; its δ(ε) is not uniform in the level.
- **C7.** Theorem S is a model-reviewed paper proof [P-rec]; every conclusion through it is conditional on it.

**ε-gluing and uniform continuum (Main:576–612).**
- **G1.** Supplied quantum data: a representation (CIRC-3); not targeted.
- **G2.** Exact arithmetic and comparisons: #945 and #1307; not targeted.
- **G3.** The fixed-point law bound at finite b is open (Main:578); consumed from #945 at its standing.
- **G4.** K independent uniform seeds: consumes (iv). Tolerance to bias is covered by P-prior.
- **G5.** Noiseless steps, with registers and records intact over K.
- **G6.** Hidden capacity O(K d² b + K log G), conditional on G3 (Main:586). It grows with K and the precision, consistent with Main:570.
- **G7.** A fixed ρ₀.

**Targets.** C1, C2 and C5 through (B1); G4 and G5 through (A) and (B) at η₀. Consumed: C3, C4 and G3.

***

## 3. Candidate principles: named provisional hypotheses (§A.29, introduce then challenge)

**Common to all.**
- Each candidate is under test and not adopted; its physical property is stated before its form.
- Support is scored at CK-2b, before any supply node, on BRIDGE-2 rev2.1 §2's scale (SUPPORTED, PARTIAL, ABSENT-AT-BOUND, UNDETERMINED). The readings below are plan-time readings only.
- **Layer-0.** Every candidate constrains φ, the prior or the substratum state, so the Layer-0 test applies to each: preserved results named in advance; an independent prediction or postdiction; rejection if adjustable to any outcome. A candidate without an independent prediction caps its labels at ROBUST-PROVISIONAL.
- **Preserved results** (violation rejects): `finite_horizon_equivalence` (Main:562); Main:570; N-ceil; unit 2 Theorem 5 and Proposition 11; accessible conditional memory from readback (Main:175–176), which noise puts at risk by restoring divisibility; ledger (iii) and (xvi); the stated-access ceilings.
- **Rejection criteria:** the candidate fails the import test (§7); a constant is fixed after the outcome; an operator outside φ is needed while the stated access is claimed.
- **Deduplication.** IM-FIN's and IM-REC's clauses (AOP-INTERFACE-2), and RECFORM-2's supply and record budget, are consumed at their standing and not re-scored.
- **HR-RES (rev0) is dropped.** Its read resolution and capacity rate are IM-FIN's, its basis (xv) is CAP-PHYS's, and its finite-test clause has content only through Q-CEIL.

**HR-DIST (bounded disturbance).**
- *Property.* A measurement implemented as g ∈ G_avail followed by a native readout disturbs everything else by at most η_D beyond the record it writes.
- *At stated access* η_D = 0: configuration readouts are exactly local Lüders (`readout_is_localLuders`). Content arises only under (b) or (c).
- *Form.* Each such family is within η_D, in the family norm (a finite-test quantity at fixed d, §1), of its exact form: unit 3's η_e, with η_c for g.
- *Reading.* Mathematical consistent; physical UNDETERMINED; empirical OPEN. *Prediction:* none stated (cap). *Target:* (B1) through Theorem 4η. *Reject if* stated through a Kraus or Lüders form on the hypothesis side.

**HR-NOISE (stated noise; internal reading only).**
- *Property.* The accessible sites are not perfectly isolated: at each site and tick they receive a weak, local, fresh influence that comes through φ from the hidden sector.
- *Form.* NC-A or NC-A′ (EVIDENCE §4) at rate η₀ on O ∪ G_reg.
- *Admitted mechanisms only:* (a) a pre-loaded high-entropy hidden reservoir routed by φ, which consumes (iv) and hidden capacity of about K·|O ∪ G_reg|·H(ν_η), entering the resource scaling; or (b) a mechanism with a finite-K independence proof that uses no mixing.
- *Excluded:* freshness from hidden-sector mixing (#914 c.7284538982); the external reading, which contradicts (xvi); BSM-2's Stat(ε) = {Haar}, which is not consumed.
- *Reading.* Mathematical consistent; physical PARTIAL (BSM-2 G-1, "not perfectly isolated"); empirical OPEN. *Prediction:* candidate K_max(η₀, ε, |C_H|) (Q-ENT), derived and not confronted (cap). *Reject if* the conclusions depend on the noise law within NC-A so as to fit any outcome.

**HR-ACCUM (capacity-uniform accumulation; P-noise only).**
- *Property.* Per-site deviations at rate η₀ change observable laws by an amount that does not grow with the number of sites used.
- *Form.* Under P-noise, ω ≤ C·K·η₀ with C independent of K, |C_H| and |O ∪ G_reg|. A contraction form is rejected (CIRC-2). For P-dyn, P-ins and P-prior the property is derived (§1).
- *Reading.* Mathematical to score; physical UNDETERMINED; empirical OPEN. *Prediction:* none stated (cap). *Target:* (A) and (B) at η₀.

**HR-REC (record stability).**
- *Property.* A written record is altered by later dynamics or noise with probability at most η_R over the horizon.
- *Supply.* Redundant storage needs a low-entropy supply, which is RECFORM-2's H-PH with its record budget P1, consumed at its standing (INCONCLUSIVE). Only the persistence rate under P-noise is scored here.
- *Reading.* Mathematical to score; physical PARTIAL; empirical: macroscopic records persist, and for the accessible registers OPEN. *Prediction:* candidate, the required supply scales with K and log(1/ε) (Q-ENT). *Reject if* an unbounded low-entropy supply is assumed.

***

## 4. Questions (fixed now)

| Id | Question | Status |
|---|---|---|
| Q0 | Re-derive §2 at `D`, with the corpus-wide search for physical derivations (§A.19); record differences | open |
| QS-B1(H) | For H ∈ {HR-DIST, HR-NOISE, HR-ACCUM, HR-REC} with (b) or (c): does H supply V_δ, I_δ, U_δ and C_δ, or unit 3's η-forms, for T_R with an explicit δ(η)? | open |
| QS-η₀(H) | For (A) and for (B): robust at η₀ (every ε reached), or horizon-bounded? | open |
| QT | Open cells only: P-noise for (A) and (B); P-prior for (B1) (V_δ's product content under a TV-near prior) | open |
| QF(H) | A countermodel meeting the other premises in which the target fails without H (NECESSARY-RELATIVE); otherwise OPEN | open |
| Q-CEIL | With 𝒯_K sourced only from I-OPS: does N-ceil's witness lie in 𝒯_K? Under (a) the ceilings put 𝒯_K in the configuration basis: INTERFACE-DRIFT [EA] | open |
| Q-ENT | At η₀ > 0 with mechanism (a): must the low-entropy supply grow with K and 1/ε, and how does the native rule's conservation of entropy density (cenv-screen D1 R3, on `main`) bear on it? The supply itself is RECFORM-2's | open |
| Q-JOINT | An irredundant candidate set for I-2, by removing one member at a time; not a minimum, not a reduction stage | open |

**Order.** Q0; controls; dossiers; QS → QT → QF in the order HR-DIST, HR-NOISE, HR-ACCUM, HR-REC; then Q-CEIL, Q-ENT, Q-JOINT.

***

## 5. Controls (known answers; committed first)

| Id | Object | Known answer | A failure voids |
|---|---|---|---|
| K-CL | Markov chain, fixed basis, commuting menu, record-flip noise η | TV ≤ K·η [O]. 𝓕 is not §1's net, so the expected label is INTERFACE-DRIFT, capacity-uniform with C = 1 | outcome |
| K-BIJ | Bijection; φ′ differs on D; any initial law | TV ≤ K·η, η sized as in §1 [EA] | P-dyn cells |
| K-BIJ′ | Same, point mass in D | size 1; TV = 1 at K = 1 [EA] | P-dyn cells |
| K-QM | Exact QM; instruments within η in diamond norm | TV ≤ K·η (Main:606) [P-main]; U_0 holds | outcome |
| K-GPT | Gluing machinery with PR-box data (Main:594; #914 row 16) at ε | CHSH ≥ 4 − 8ε while quantum CHSH ≤ 2√2, so some setting pair has TV ≥ (4 − 2√2)/8 − ε [EA]. If this R lies in 𝒜(H), H cannot give (B) at ε < (4 − 2√2)/8. Its (A) is equivalence to the supplied theory, never selection | direction (B) |
| K-dec | T_dec (unit 2 Theorem 5, Proposition 11) | Laws close (M_H; M_C at m = 1 or K = 1) while I_δ fails for δ < 1/2; no (B) from law closeness | direction (B) |
| K-ceil | T_dyn under (a) | U_δ fails for δ < 1/2 [P-rec] | Q-CEIL; §1 negative |
| K-NET | Qubit, single-shot prepare and measure | Bloch-sphere ε-net with O(ε⁻²) points; mixed states as convex mixtures of net states; responses tr(ρ_i E); error ≤ ½‖ρ − ρ′‖₁ ≤ ε in trace distance, uniformly over effects [EA]. No fixed N is exact (Main:570) | outcome |

A failed answer is first checked against its source. A wrong expected value is a disclosed plan defect and still voids what it names (§A.41). No expected value is amended after Stage 1 starts.

***

## 6. Outcome labels (first match, generated from the cells)

**Terms.** Categories E, E-PUB, H, IQ, U, U*, REPRESENTED-ONLY and OPEN, the physical support scale and the import test are those of BRIDGE-2 rev2.1 §2. (A) is a representation result, printed as such, and derives no quantum structure. A premise is **load-bearing** if a step of the deciding proof recorded at the node cites it.

1. **VOID.** An outcome control fails or is vacuous; or CK-1 is not committed before Stage 1; or a dossier is scored after its node.
2. **CIRCULAR.** A load-bearing premise fails the import test or a CIRC flag and is not labelled IQ; or a representation is used as a derivation.
3. **ROBUST-SUPPORTED.** I-2 equivalence at H's fixed constants, with (A) and (B) stable; every load-bearing H SUPPORTED and passing Layer-0 with an independent prediction; no IQ, no U, no rate scaling; no extension (b) or (c) unless that extension is itself SUPPORTED.
4. **ROBUST-PROVISIONAL.** As rule 3, except that a load-bearing premise is an H below SUPPORTED or a Layer-0 candidate without a prediction, a rate-scaling premise, H-obs or H-perm, or extension (b) or (c).
5. **ROBUST-MODULO-IQ.** As rule 4, with at least one load-bearing IQ; print the IQ members.
6. **ONE-DIRECTION.** Exactly one of (A) and (B) holds at I-2 and is stable. Print its qualifiers as in rules 3–5, and the other direction's first open step.
7. **FRAGILE.** At least one direction holds at I-2 when η₀ = 0, and at the fixed η₀ > 0 of every candidate set examined the error at fixed K is bounded below, or the result is horizon-bounded. Print the witnesses.
8. **INTERFACE-DRIFT.** Every supply result holds only at I-1 or under (a).
9. **PARTIAL / OPEN.** The supply map, with physical gaps kept apart from mathematical gaps.

**Printed beside the label:** capacity-uniformity and the resource scaling in (ε, K, d, m); any FRAGILE witness that a higher label left unused; and **PROVISIONAL-ON-INPUTS** when a deciding link rests on an off-`main` input, with the verdict text stating the narrowing this implies (§A.42 item 8). No expected label is stated here.

***

## 7. Import and circularity flags

- **Import test.** BRIDGE-2 rev2.1 §2's vocabulary guard and clauses I-1 to I-6, applied to each candidate's statement and frozen motivation. Quantum norms and instruments appear only on the target side (M_C and the δ-forms' comparisons).
- **CIRC-1.** Theorems 8 and 8η certify closeness to QM; they never source a δ-condition.
- **CIRC-2.** Accumulation stated as contraction of an effective CPTP map presupposes (B).
- **CIRC-3.** Supplied gluing data never enter (B1); (A) is REPRESENTED for every T-* structure (BRIDGE-2 C-4).
- **CIRC-4.** Conclusions through V_δ or I_δ carry H-obs or H-perm; through Theorem S, C7.
- **CIRC-5.** No noise law is selected by matching Haar or a quantum law.
- **PT-favourable (§A.31).** A favourable branch is pressure-tested and re-read at its source's standing; a link resting on [P-off] is U*.
- **Assumption-watch.** Markers are recorded for cross-propagation, not as local fixes.

***

## 8. Stages and invariant → checkpoint (§A.41)

| Invariant | Checkpoint (committed by the coordinator before the next stage) |
|---|---|
| Target, quantifiers, parameter and perturbation classes, candidates, labels and control expectations fixed before argument | CK-1: the accepted plan commit; Stage 1 starts from it |
| Controls and §1's [EA] readings evaluated before classification | CK-2a |
| §2 re-derived; dossiers scored before supply nodes | CK-2b |
| QS, QT and QF from the fixed definitions, with input standings | CK-2c |
| Q-CEIL, Q-ENT and Q-JOINT after CK-2c | CK-3 |
| Verdict generated from the cells, with the rule that fired | CK-4 |
| No input upgraded; off-`main` uses traced | each checkpoint's input table (§A.42 item 8 classes) |

A missing CK-1 or CK-2a fires rule 1.

***

## 9. Proportionality, writer, review and limits

- **Paper-only.** Reading, exact algebra and paper derivation; no computation, enumeration, Lean, manuscript, census, registry or Issue edit; no premise adopted.
- **Literature.** At most three sources for Q-ENT and one per candidate, each confirmed first-hand; recalled items are [L] and support nothing.
- **Writer, review and budget.** The writer is designated by the owner at execution approval. One independent non-author result review, with a delta check if needed. One pass and one revision; a node that needs computation stops OPEN and names it.
- **Stop conditions.** A provenance anomaly (§A.26); a sibling result that reverses a deciding input; any use of a bound on the number or entropy of substratum configurations (E3 is closed under Decision N, #1245 c.7276768866, owner-quoted at #914 c.7279708462; restated at #914 c.7278145390); any diffusivity, mixing or asymptotic question; any FP-4 or operation-availability question; the finite-b repair; selection of QM.

## 10. §A.42 item 8 trace (plan time)

| Reference | Used for | Class |
|---|---|---|
| #1216 c.7285202890 | authorization | provenance |
| #914 c.7284538982; c.7280802292 | no diffusivity; (xv) bounds the observer only | provenance |
| #1245 c.7276768866 (owner-quoted at #914 c.7279708462; restated at #914 c.7278145390) | Decision N on E3 | provenance |
| BRIDGE-2 rev2.1 `65cda9e5` | categories, scale and import test, adopted by reference; I-2 re-pin | provenance; no support used |
| AOP-INTERFACE-2 rev2.1 `9ed62212` (accepted) | G_avail (IM-ORB); IM-FIN and IM-REC deduplication; 𝒯_K | support off `main` when consumed: U*, narrowed in the verdict |
| RECFORM-2 `6796a9c3` (accepted, #914 c.7279706105) | H-PH supply and P1 (HR-REC, Q-ENT) | support off `main` when consumed: U*, narrowed in the verdict |
| BSM-2 rev2 `0ff05200` (accepted, #1059 c.7283687083) | NC-A and NC-A′ definitions; G-1 | provenance; definitions restated; Stat(ε) not consumed |
| MIX-PHYS r1.2 `13929ede` | NC classes; external reading versus (xvi) | provenance; re-derived from Main:738 |
| COMP-2 r1 `1306366a`; AOP-KIN r1 `442fca84` | AW-COMP2-1 and the restricted-effects marker, now IM-FIN's and AOP-INTERFACE-2's | provenance |
| #945 (F945-R note r1); #1307 | owners of G2 and G3 | provenance; G3 stays U |

Execution re-traces every reference before landing.

## 11. Owner questions

- **OQ1.** Are G2 and G3 #945's and #1307's? Default: consume their standing.
- **OQ2.** Off-`main` inputs: execute at U* under PROVISIONAL-ON-INPUTS (default), or wait for their review.
- **OQ3.** Confirm the internal-only reading of HR-NOISE, with mechanisms (a) and (b) only.
- **OQ4.** Q-ENT's bounded literature on noisy reversible computation: default yes, confirmed first-hand.
- **OQ5.** #1216's planning-status block still describes unit B; updating it is the owner's.

## 12. What this plan does not do

It decides no operation's availability, FP-4 question or selection; investigates no diffusivity, mixing or E3 question; repairs no finite-b bound; and adopts, promotes and edits nothing. A result here is a representation for (A), and conditional on its named premises and access extension for (B). Neither derives QM from bare OI.
