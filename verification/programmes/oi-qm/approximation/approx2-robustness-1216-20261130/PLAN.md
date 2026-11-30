# OI-QM-APPROX-2 under #1216: physically justified robustness of finite-precision quantum equivalence (plan, rev0)

This plan is fixed before any argument. Every question below is **open** at this commit.
`EVIDENCE.md` beside it is its evidence review. It defines the labels [K], [P-main], [P-rec], [P-off], [O], [L], [EA] and [PD].

## 0. Standing

- **What this is.** A bounded, paper-only research plan written by a model. It contains no argument and no result. It adopts, establishes and authorizes nothing.
- **Accountable Issue.** #1216 (Foundational; owner ranking 2026-11-09). Parent programme #1169.
- **Planning authorization.** Owner `amaybaum`, recorded at #1216 comment 7285202890 (2026-11-30T16:46:22Z), quoted:
  - "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS."
  - "OI-QM-APPROX-2 (#1216): Investigate physically justified robustness of quantum equivalence."
  - "Apply the amended §A.29 physical-first methodology to all three. Independent plan acceptance and separate execution approval remain required."
- **Owner framing (coordinating session, not a separate record).** Investigate which physically justified assumptions would guarantee equivalence within arbitrary finite observational precision, instead of exact equivalence. This includes principles on measurement resolution, disturbance, noise and error accumulation, and builds on the δ-conditions result.
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Proposed location.** `verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/`, on branch `research/approx2-1216-20261130` (OQ2).
- **Governing rules.** AGENTS.md at `D`:
  - §A.29, including the physical-first clause and its three support levels;
  - §A.19, §A.22, §A.31, §A.34, §A.41, §A.42 item 8, §A.46 and §A.47;
  - the Code Review Rules.
- **Coordination (owner, #914 comment 7285179493).**
  - OI-QM-BRIDGE-2 (#1211, PR #1681) integrates conditional results.
  - AOP-INTERFACE-2 (#914, PR #1682) owns physical operations, preparation, control, measurement, records and FP-4.
  - This unit owns one question: the physical conditions under which finite-precision equivalence holds at interface level I-2, and whether it is stable.
  - It decides no operation's availability, and no selection of QM.

## Goal link (§A.47)

- **Item served.** #1216, Level B ("one reusable mechanism ... approximates a whole specified class of experiments"), at interface level I-2.
- **What the work decides.**
  - For each named candidate principle: whether it supplies, with stated premises, a hypothesis of an existing approximation theorem that is physically unjustified at `D` (§2).
  - Whether the resulting ε-equivalence is stable under perturbation of the dynamics, the instruments and the prior.
  - What fails without the principle.
- It states no expected outcome and is not revised once results are in. A route closed by controlled argument serves the goal as fully as one opened.

***

## 1. Target (fixed now)

**Data.** 𝔇 = (d, ρ₀, 𝓕, m, K):
- d is the system dimension and ρ₀ the initial state;
- 𝓕 is a finite family of instruments with at most m outcomes each, or the compact set of such instruments through its δ-net (Main:608);
- K is the horizon.

**Realization.** A finite reversible deterministic embedded realization R in the sense of Main:576, with the observer interface of Main:42. The admissible class 𝒜(H) is the set of such R that satisfy a set H of candidate principles (§3) together with the on-`main` posits each route names.

**Metric.** For every adaptive protocol π over 𝓕 through K, the metric is the total variation (TV) between the record laws P^Q_π and P^R_π̂, where π̂ is π's realization in R. M_C at (d, m, K) is as in unit 2 (`APX/unit2/PLAN.md` §2).

**Two directions, each with its own status (§A.34).**
- **(A) Coverage at ε.** Some R ∈ 𝒜(H) has sup_π TV(P^Q_π, P^R_π̂) ≤ ε.
- **(B) Soundness at ε.** Take any R ∈ 𝒜(H) whose observer-accessible theory T_R satisfies the conditions that H is claimed to supply. Then M_C(T_R, Q) ≤ ε at (d, m, K) on the level set Λ the theorems used require.

**I-2 equivalence at ε.** (A) and (B) both hold. "Arbitrary finite precision" means that for every ε > 0 the admissible parameters exist. The resource scaling is always stated: hidden capacity, register precision b, grid G and noise rate, each as a function of (ε, d, m, K).

**Interface levels** (as in BRIDGE-2 plan rev0 at `4146c6b6`, restated here):
- **I-1:** a fixed menu, fixed basis and finite horizon (Main:562–566);
- **I-2:** bounded families and horizons at accuracy ε with one realization (Main:576–594, :608);
- **I-3:** the exact operational theory, which is beyond any fixed finite carrier (Main:570).

The unit claims at I-2 only. A result reached only at I-1 is reported as I-1 (PT-6).

**Perturbation classes (fixed now; size η).**
- **P-dyn:** φ is replaced by a bijection φ′ that differs from it on a set D. The size is the largest probability, under the realization's own law at any tick ≤ K, that the configuration lies in D.
- **P-noise:** HR-NOISE at rate η (§3).
- **P-ins:** on the quantum side, each instrument is replaced by one within η in diamond norm. On the substratum side, each step map φ_a is replaced by a step map differing from it on a set of size η, as in P-dyn.
- **P-prior:** the hidden prior is replaced by one within η in TV. Priors far from product (Main:54) stay outside the unit, as in the δ-record.

**Stability.**
- The equivalence is **stable** under a class P if its conclusions hold with ε + ω_P(η), where ω_P(η) → 0 as η → 0 at fixed (d, m, K).
- It is **linear-accumulation stable** if ω_P(η) ≤ C·K·η with C independent of K.
- It is **horizon-bounded** if control holds only for K ≤ K_max(η, ε).

***

## 2. Physically unjustified conditions (plan-time map; Q0 re-derives it)

EVIDENCE §2 locates each item. "Unjustified" means that no physical derivation of the condition is on `main`. It does not mean that the condition is false.

**From the δ-conditions record (`APX/delta-sourcing-o5-20261130/REPORT.md`, verdict D1 RELOCATED):**
- **C1.** V_δ (exact, δ = 0) rests on the uniform product prior, ledger (iv), a posit. Only its product content P-prod is used, and P-prod has new provenance. It also consumes (iii), part-empirical, and (xvi), not derived.
- **C2.** I_δ rests on H-obs (G→) and (G←): new provenance, open. On the dynamical reading it is OPEN beyond the parking capacity, and within that capacity it needs H-perm (new, open).
- **C3.** U_δ fails for δ < 1/2 for every theory for which V or I is sourced (N-ceil). C_δ and L_δ are not addressed.
- **C4.** All five δ-forms are stated in the induced trace norm, a supremum over all inputs. This is unbounded test resolution, with no physical source.
- **C5.** The hypotheses of Theorem 4 (unit 2) are a C_δ that is uniform over every family and over the unitary continuum. That is not finitely testable (unit 2 §3.5).
  - Unit 3's Theorem 4η relaxes the exact structure rules to η-forms (readout, feed-forward, preparation).
  - No physical source of the η values is on `main`.
- **C6.** Theorem 8 needs m, K ≥ 2 and a level set that contains every referenced level. Its δ(ε) is not uniform in the level.
- **C7.** Theorem S is a paper proof with model review only [P-rec]. Every conclusion through it stays conditional on it.

**From the ε-gluing and uniform-continuum theorems (Main:576–612):**
- **G1.** The quantum data (ρ₀, the Kraus data) are supplied. This is a representation (BRIDGE-2 C-4; PT-2), not a condition this unit can make physical. It is flagged and not targeted.
- **G2.** Exact arithmetic and exact comparisons in a ring that contains the data: infinite register precision.
- **G3.** For fixed-point registers with b bits, the bound on the realized law of the clipped and normalized simulator is open (Main:578). Its repair belongs to #945, which this unit does not duplicate.
- **G4.** K pre-loaded seeds, independent and uniform on {0, …, G−1}. This consumes (iv), with no tolerance for correlation or bias.
- **G5.** Noiseless step maps, with branch, stack, seed and record registers that stay intact over the horizon.
- **G6.** Hidden capacity O(K d² b + K log G) that grows with K and with the precision. This is consistent with Main:570; the finite capacity (xv) of a fixed substratum then bounds the reachable (K, ε).
- **G7.** A fixed initial state, and the realization law that it fixes.

The targets of this unit are C1, C4, C5, G2, G4 and G5 directly, and C2, C3 and G3 as consumed inputs. G1 belongs to BRIDGE-2. Which operations exist belongs to AOP-INTERFACE-2.

***

## 3. Candidate principles: named provisional hypotheses (§A.29, introduce then challenge)

- **Status.** Each candidate is under test and not adopted. Its physical property is stated before its mathematical form.
- **Plan-time support levels.** Recorded here as a reading. Execution scores each level at CK-2b, before any supply node.
- **Deduplication rule.** Where a clause coincides with an AOP-INTERFACE-2 mechanism (IM-FIN, IM-REC), this unit consumes that unit's score at its standing (input I-OPS) and scores only its own additional clause, a tolerance or a rate.
- **Common preserved results.** Every candidate must leave these true, and violating one rejects it:
  - `finite_horizon_equivalence` (Main:562);
  - the classical-dimension obstruction (Main:570);
  - N-ceil (δ_ceil = 1/2);
  - unit 2 Theorem 5 and Proposition 11;
  - C4's positive conditional memory at an accessible order (`c4r_implies_pIndivisible`);
  - ledger (iii) and (xvi);
  - the stated-access ceilings (`frozen_sourcing_verdict`).
- **Common rejection criteria:**
  - the candidate meets the IQ test (§7);
  - it has a free parameter fixed after the outcome;
  - it needs an operator outside φ while claiming the stated access.

**HR-RES (finite measurement resolution).**
- *Property.* An embedded observer with finite record capacity performs, by horizon K, only finitely many distinguishable tests. Its reads resolve a cell's value only to a finite resolution r.
- *Mathematical form.*
  - (a) Distances between theories are taken over the finite test set 𝒯_K. This gives the law metric d_𝒯, which replaces the all-input norm of C4.
  - (b) A read returns a function of the cell value that is constant on blocks of r values. AW-COMP2-1's unit read resolution is r = 1.
- *Motivation.* Finite capacity (xv); Lemma 1 (Main:48); finite causal reach (Main:370).
- *Support at plan time.*
  - Mathematical: consistent (to score).
  - Physical: PROVISIONAL, through (xv), a posit.
  - Empirical: every actual test has finite precision; that this precision is a fundamental bound is OPEN.
- *Preserved.* The common list. In particular, at fixed resolution it must not imply exactness on a fixed carrier, which would contradict Main:570.
- *Independent prediction.* Candidate: the hidden capacity N(ε) needed at resolution ε scales polynomially in 1/ε. If none is derived, "none located".
- *Targets.* C4, C5, G2.
- *Rejection criterion.* r or 𝒯_K is chosen per target instead of fixed by capacity before evaluation.

**HR-DIST (bounded disturbance).**
- *Property.* Reading a visible configuration changes the joint state of everything else by at most η_D per read, beyond writing the read's own record. A write acts only on its target sites.
- *Mathematical form.* The induced family of each read step is within η_D, in family norm, of the exact configuration-basis readout. Its identification with `localLuders` is kernel-exact (`readout_is_localLuders`) and is used only on the target side.
- *Motivation.* (C1) coupling (Main:74); the cone (Main:370).
- *Support at plan time.*
  - Mathematical: consistent (unit 3's η_e class).
  - Physical: PROVISIONAL.
  - Empirical: OPEN.
- *Preserved.* The common list, and unit 3 Theorem 4η.
- *Independent prediction.* None stated at plan time.
- *Targets.* C5, through unit 3's η_e(n); C2, where the disturbance bounds the spectator error.
- *Rejection criterion.* The bound is stated through a Lüders or Kraus form on the hypothesis side (IQ).

**HR-NOISE (noise with stated statistics), internal reading only.**
- *Property.* The accessible sites are not perfectly isolated. Each site, at each tick, receives a weak, local, fresh influence that arises from the hidden sector through φ.
- *Mathematical form.* NC-A or NC-A′ of BSM-2 (EVIDENCE §4), at rate η, on O ∪ G_reg. Only bounds at finite K are used. No asymptotic, Cesàro, mixing or diffusivity property is used or investigated: none is authorized (#914 comment 7284538982).
- *External reading.* Excluded: noise from outside φ contradicts ledger (xvi) (Main:738). This is re-derived from the ledger on `main`.
- *Support at plan time.*
  - Mathematical: consistent (BSM-1 on `main`).
  - Physical: PROVISIONAL ("not perfectly isolated"; BSM-2 [P-off]).
  - Empirical: OPEN.
- *Preserved.* The common list. In particular, C4's memory must survive at small η, and the readback lemma and (C2), whose tension with fresh influence BSM-2 records, are examined.
- *Independent prediction.* Candidate: a trade-off between horizon and precision, K_max(η, ε) (Q-ENT). It is a consequence to derive, not a confronted prediction.
- *Targets.* G5, P-noise stability.
- *Rejection criterion.* The conclusions depend on the noise law within NC-A in a way that lets it fit any outcome.

**HR-ACCUM (bounded error accumulation).**
- *Property.* A local deviation at one tick affects later observable laws by at most its own size, so deviations add over the horizon and are not amplified.
- *Mathematical form.* It is stated only in record-law terms: per-step deviations of size η give TV ≤ C·K·η, with C independent of K.
  - Stating it as "the effective dynamics is a trace-norm contraction" is CIRC-2 and is rejected.
  - For P-dyn under a law that φ leaves invariant, the union bound already gives the form. Q0 records whether this makes it DERIVED from (iii) and (iv) for that class.
- *Support at plan time.*
  - Mathematical: to score.
  - Physical: ABSENT or PROVISIONAL (to score); a fixed-point register, where one high-order bit error is an O(1) error, is the test case.
  - Empirical: OPEN.
- *Preserved.* The common list.
- *Independent prediction.* None stated.
- *Targets.* G3 and G5 (as consumers), C5.
- *Rejection criterion.* Graded encoding is assumed of the representation instead of being supplied by the dynamics.

**HR-REC (record stability).**
- *Property.* A record, once written, persists: later dynamics or noise alter it with probability at most η_R over the horizon.
- *Mathematical form.* The record registers at K equal their written values except with probability ≤ η_R. The plausible mechanism is redundant storage with majority reading, which needs a low-entropy supply.
- *Overlap.* IM-REC (AOP-INTERFACE-2) decides whether retention supplies effects. This unit scores only persistence rates under P-noise.
- *Support at plan time.*
  - Mathematical: to score.
  - Physical: PROVISIONAL.
  - Empirical: macroscopic records persist (observed); that the substratum's accessible registers have this property is OPEN.
- *Preserved.* The common list; O-ACC2's NO-SOURCED-RECORD (a non-invariant law is named as a condition).
- *Independent prediction.* Candidate: a bound on persistence set by the low-entropy register capacity (Q-ENT).
- *Targets.* G5, under HR-NOISE.
- *Rejection criterion.* An unbounded low-entropy supply is assumed rather than supplied. Such a supply would be a new posit, judged by the Layer-0 test.

***

## 4. Questions (fixed now)

| Id | Question | Status |
|---|---|---|
| Q0 | Re-derive §2's map at `D`: location, standing, and whether each condition is physically derived anywhere in the corpus (§A.19). Record differences from §2. | open |
| QS-H-A, QS-H-B | Supply. For each H, and separately for directions (A) and (B): does H, with named posits and E links, supply its target conditions? If so, with what explicit δ(ε), η(ε) or parameter scaling? | open |
| QT-H | Stability. Is the equivalence obtained stable under P-dyn, P-noise, P-ins and P-prior? Give ω_P, and say whether it is linear-accumulation stable or horizon-bounded. | open |
| QF-H | Without H. Is there a countermodel that satisfies the other premises and the E links used, in which the target fails or becomes unstable? (NECESSARY-RELATIVE; otherwise OPEN.) | open |
| Q-CEIL | In d_𝒯, does N-ceil's witness lie in 𝒯_K? Exact algebra, conditional on the test set, which is consumed from I-OPS. If it does, the ceiling persists at δ < 1/2. If 𝒯_K contains only configuration-basis tests, the result is at I-1 (INTERFACE-DRIFT). | open |
| Q-ENT | Under HR-NOISE at a fixed rate η, with a hidden prior of maximum entropy, does coverage at every ε > 0 need a low-entropy supply? Does finite capacity (xv) then give a horizon bound K_max(η, ε)? Cross-check: the δ-record's parking-capacity marker. | open |
| Q-JOINT | The smallest candidate set that gives I-2 equivalence in both directions, checked by removing one member at a time. This is not a reduction stage (BRIDGE-2 owns assumption reduction). | open |

Order of work: Q0, then controls, then dossiers scored, then QS → QT → QF per candidate in the order HR-RES, HR-DIST, HR-ACCUM, HR-NOISE, HR-REC, then Q-CEIL, Q-ENT, Q-JOINT.

***

## 5. Controls (known answers; run and committed first)

| Id | Object | Known answer | A failure voids |
|---|---|---|---|
| K-CL | Finite Markov chain in a fixed basis; symmetric record-flip noise η per step | TV of the K-step law ≤ K·η [O]. The classifier gives robust and stable at **I-1**, and credits nothing at I-2. | outcome (VOID) |
| K-BIJ | Bijection ψ on a finite C with the uniform law; ψ′ differs from it on D | TV of the K-step coarse law ≤ K\|D\|/\|C\| [EA] | the P-dyn metric |
| K-BIJ′ | Same, started from a point mass in D (countercontrol) | TV = 1 at K = 1 [EA] | the P-dyn metric |
| K-QM | Exact QM, each instrument perturbed by η in diamond norm | TV ≤ K·η (the telescoping lemma, Main:608) [P-main]. QM satisfies U_0 and lies outside the ceilings. | outcome (VOID) |
| K-GPT | The gluing machinery realizing a non-quantum family: PR-box correlations (Main:594; BRIDGE-2 C-3) | Realized law within ε of the supplied GPT law, by the same grid bound. The classifier records it as equivalence to the supplied theory, never as selection of QM. A coverage result that holds for QM data and not for this data is traced to an import. | outcome (VOID) |
| K-dec | T_dec (unit 2 Theorem 5, Proposition 11) | Closeness of laws (M_H; M_C at m = 1 or K = 1) holds, and I_δ fails for δ < 1/2. No soundness is credited from closeness of laws. | direction (B) |
| K-ceil | T_dyn in the all-input norm | U_δ fails for δ < 1/2 (δ-record N-ceil) [P-rec] | Q-CEIL |
| K-NET | Qubit prepare-and-measure | An ε-net of the Bloch ball gives a classical model with N(ε) = O(ε⁻²) states, within O(ε) [EA]. No fixed N is exact (Main:570). | outcome (VOID) |
| K-REP | Coverage of QM data by the gluing construction | REPRESENTED: closes no derivation of a quantum structure (PT-2) | outcome (VOID) |

A failed known answer is first checked against its source. If the expected value in this plan is wrong, that is a disclosed plan defect, and it still voids what it names (§A.41). No expected value is amended after Stage 1 starts.

***

## 6. Outcome labels (first match; generated from the recorded cells)

1. **VOID.** A control marked "outcome" fails or is vacuous; or CK-1 is not committed before Stage 1; or a dossier is scored after the node it serves.
2. **CIRCULAR.** A load-bearing candidate meets the IQ test or a flag of §7 and is not labelled IQ, or a representation is counted as a derivation.
3. **ROBUST-PHYSICAL.** Both (A) and (B) hold at I-2 for every ε > 0 and are stable at fixed (d, m, K). No load-bearing candidate has physical support ABSENT; nothing is IQ; and every other premise is E or an on-`main` posit. Print the set, the support levels, ω_P and the resource scaling.
4. **ROBUST-CONDITIONAL.** As rule 3, except that some load-bearing premise is a candidate with physical support ABSENT, H-obs or H-perm (new provenance), or a U* input.
5. **ROBUST-ONE-DIRECTION.** One direction holds at I-2 and is stable. Print which, and the first open step of the other.
6. **FRAGILE.** For each direction obtained, every candidate set examined has an instability witness: ω_P(η) does not tend to 0, or control holds only up to K_max(η, ε) with no candidate lifting the bound. Print the witnesses.
7. **INTERFACE-DRIFT.** Every supply result obtained holds only at I-1, or only by excluding noncommuting instruments.
8. **PARTIAL / OPEN.** The supply map, with every missing step named. Physical gaps, which a future hypothesis could fill, are kept apart from mathematical gaps.

Further rules:
- Beside the label, print linear-accumulation stability or horizon-boundedness, and every FRAGILE witness that a higher label left unused.
- **PROVISIONAL-ON-INPUTS** is appended when the deciding link rests on a U* input or on a record off `main`.
- No expected label is stated here.

***

## 7. Import and circularity flags

- **IQ test** (BRIDGE-2 §2, restated). An assumption is IQ if its statement names target quantum structure (Hilbert space, Kraus or Lüders forms, the Born dictionary, unitaries as given), or if its only motivation is agreement with QM.
  - Quantum norms (trace, diamond) are allowed on the target side, as the metric of comparison only.
  - Hypotheses are stated in record-law or configuration terms.
- **CIRC-1.** Theorem 8, unit 3's Theorem 8η and their δ(ε) certify closeness to QM. They never source a δ-condition (δ-record N5).
- **CIRC-2.** HR-ACCUM stated as contraction of an effective CPTP dynamics presupposes soundness (B).
- **CIRC-3.** The supplied gluing data (G1) cannot appear in a supply proof for (B).
- **CIRC-4.** Every conclusion through V_δ or I_δ carries H-obs (both directions) or H-perm with the parking capacity, as the δ-record classifies them. Every conclusion through Theorem S carries C7.
- **CIRC-5.** Noise statistics are not selected by matching Haar or any quantum law (BSM-1 P4 is not used).
- **PT-favourable (§A.31).** Every favourable branch is re-read at its source's stated standing and pressure-tested before it is entered. A link resting on [P-off] is U*.
- **Assumption-watch.** Markers are recorded for cross-propagation and are not local fixes.

***

## 8. Stages and invariant → checkpoint (§A.41)

| Invariant | Checkpoint (the coordinator commits each before the next stage) |
|---|---|
| Target, perturbation classes, candidates, questions, labels and control expectations fixed before any argument | CK-1: the accepted plan commit; Stage 1 starts from it |
| Controls evaluated before any classification | CK-2a: control table |
| §2 map re-derived; dossiers scored before supply nodes | CK-2b: Q0 table and scored dossiers, together |
| QS, QT and QF per candidate generated from the fixed definitions | CK-2c: node tables, with each input's standing at commit time |
| Q-CEIL, Q-ENT and Q-JOINT after CK-2c | CK-3 |
| Verdict generated from the cells | CK-4: label, the rule that fired, and its inputs |
| No input upgraded; no off-`main` content used as support | every checkpoint's input table, with §A.42 item 8 classes |

A missing checkpoint is disclosed. A missing CK-1 or CK-2a fires rule 1.

***

## 9. Proportionality, writer, review and limits

- **Paper-only.** Reading, exact algebra and paper derivation. There is no computation, enumeration, simulation or Lean build, and no manuscript, census, registry or Issue edit. No premise is adopted.
- **Literature.** Bounded: at most three sources for Q-ENT and one per candidate. Each is confirmed first-hand before use; recalled items are [L] and support nothing.
- **Writer.** Designated by the owner at execution approval.
- **Reviews.** One independent non-author plan review; one result review, with a delta check if needed.
- **Budget.** One execution pass and one revision. A node that needs computation stops, is recorded OPEN, and names the computation.
- **Stop conditions.**
  - A provenance anomaly (§A.26).
  - A sibling result that reverses an input used by a deciding link.
  - A step outside scope: a diffusivity question, an FP-4 or operation-availability question, the finite-b repair (#945), or selection.

## 10. §A.42 item 8 trace (plan time)

| Reference | Used for | Class |
|---|---|---|
| #1216 comment 7285202890 | authorization | provenance |
| #914 comments 7285179493 and 7284538982 | coordination; no diffusivity | provenance |
| BRIDGE-2 plan rev0 `4146c6b6` (#1211, PR #1681) | interface-level definitions, restated in §1 | provenance |
| AOP-INTERFACE-2 plan rev0 `0e2cdf38` (PR #1682) | deduplication with IM-FIN and IM-REC | provenance; its scores, when consumed, are inputs at U* |
| COMP-2 r1 `1306366a` | AW-COMP2-1, motivating HR-RES(b) | provenance (assumption-watch); no claim rests on it |
| AOP-KIN r1 `442fca84` | marker on restricted effect sets; FP-4 ownership | provenance |
| MIX-PHYS r1.2 `13929ede` | NC classes restated; external reading versus (xvi) | provenance; the (xvi) conflict is re-derived from Main:738 |
| BSM-2 rev2 `0ff05200` | NC-A and NC-A′ definitions, K-QN1 | provenance; any use as support is U* |
| #945 | owner of the finite-b repair (G3) | provenance; G3 stays U |

Execution re-traces every reference before landing. A gap is closed by landing the needed content or by narrowing the claim.

## 11. Owner questions

- **OQ1.** Is the finite-b law bound (G3) #945's alone? Default: consume #945's standing and attempt no repair here.
- **OQ2.** Confirm the proposed location and branch.
- **OQ3.** Off-`main` inputs (BSM-2, AOP-INTERFACE-2 scores): default is to execute with them at U* under PROVISIONAL-ON-INPUTS. The alternative is to wait for their reviews.
- **OQ4.** Confirm the internal-only reading of HR-NOISE.
- **OQ5.** Q-ENT's bounded literature on noisy reversible computation: default yes, confirmed first-hand.
- **OQ6.** The primary claim level is I-2, as against BRIDGE-2's default of I-3. Confirm that BRIDGE-2 consumes this unit's outcome as an I-2 input.
- **OQ7.** #1216's planning-status block still describes the earlier unit B authorization. Updating it is the owner's.

## 12. What this plan does not do

- It decides no operation's availability, no FP-4 question, no complex structure and no selection of QM.
- It investigates no diffusivity or asymptotic mixing.
- It does not repair the finite-b bound.
- It adopts, promotes and edits nothing.
- A robustness result here is a representation result for (A), and is conditional on its named premises for (B). Neither is a derivation of QM from bare OI.
