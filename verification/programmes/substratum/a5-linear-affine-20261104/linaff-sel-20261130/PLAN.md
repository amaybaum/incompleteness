# LINAFF-SEL-1 (#1049): does stationarity of the observer-level lift select b = 0? Plan

**Standing: WIP / UNVERIFIED. Paper-only plan; no argument has been run.** Independent plan
acceptance is required before any argument. Authorization: #1049 comment 7272955482 (amaybaum,
2026-11-30T08:28:40Z), paper-only, no new physical postulates, no computation, no manuscript
change, no automatic merge. Branch `research/linaff-1049-20261130`; directory
`verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/`. Pin `main` =
`bfb66ac35435cb89bcb898167a103d3132d641a9`. Sources and their layers: EVIDENCE.md (E1–E20).

**Goal link (§A.47).** #1049 (tier Foundational). The unit decides whether stationarity of the
observer-level real lift, fixed below as P-STAT, is (i) supplied by a stated premise as a selection
of b = 0 at the resonant locus, (ii) supplied only under a named further hypothesis, or (iii) a
reading-dependent or unsupplied candidate. Each answer feeds #1049 acceptance outcome 1 or 3. No
expected outcome is part of the link.

**Labels.** Support: [K] kernel; [P-main] paper derivation in a record on `main`; [P-here] paper
derivation in this unit; [O] standard external result. Provenance: *prior corpus*; *standard
external* [O]; *new to the corpus*. P-STAT is a candidate under evaluation, not a premise; nothing
here adopts it (§A.29; owner: "No new physical postulates").

## 1. Question and reason

On the observer-level real lift, does the existence of an invariant probability law select b = 0
at the resonant locus; is that requirement supplied by a premise stated on `main` without
presupposing b = 0, additivity or an origin; and is the selection hard to vary? EVIDENCE.md §4 gives
the reason this is the earliest open physical-selection question. In short, the finite-carrier
search is closed at its scope (E10), and the content of b is located on the resonant uniform sector
of the lift (E11, E14, E15). There, `main` holds exactly one condition that forces b = 0,
stationarity (E12), and it is not stated as a premise (E16).

## 2. Setting and candidate principle (fixed in advance)

- n ≥ 1; A a real symmetric n × n matrix; b ∈ ℝ^n; Φ(u, v) = (v, Av − u + b). P_0 is the orthogonal
  projector of ℝ^n onto Ker(A − 2I).
- **Carrier readings.** *cov*: ℝ^{2n} (the real lift of SM:292, SM:312). *tor*: (ℝ/qℤ)^{2n}, for A
  with integer entries. *fin*: (ℤ/q)^{2n}, the substratum alphabet.
- **P-STAT(X).** Φ admits an invariant Borel probability measure on the carrier X.
- **Independent motivation candidates** (to be checked, not assumed): M1, Main:738 (iv), the
  maximal-entropy *invariant* measure; M2, SM:292 and SM:811, the proposed shell or Gaussian law on
  the real lift; M3, the physical reading of SM Theorem 5 (SM:340–342) through L-SDS; M4, Main:738's
  reversibility (REV) on a measurable carrier, together with (iv).
- **Variants fixed now for the (g) test.** V-all: every orbit bounded. V-tor and V-fin: P-STAT on
  tor or fin. V-zm: P-STAT after quotienting Ker(A − 2I) (H-ZM-type treatment).

## 3. Statements (each direction separately)

All are [P-here], to be written in full. The hand sketches made while planning are disclosed in §7.

- **S1→.** For all n, all symmetric A and all b: P-STAT(cov) ⇒ P_0 b = 0. Provenance: prior corpus
  for the uniform A₁ component on T at α = 1/d (E12, [P-main]); new to the corpus in this general
  form. Uses [O]: no translation-invariant probability measure on ℝ^k for a nonzero translation.
- **S1←.** For all n, all symmetric A and all b: P_0 b = 0 ⇒ Φ has a fixed point on ℝ^{2n}, hence
  P-STAT(cov). Uses [O]: Im(A − 2I) = Ker(A − 2I)^⊥ for symmetric A. Provenance: prior corpus for
  the uniform case (complex-carrier §2.6); new in general form.
- **S2.** For fixed (A, b), each of the implications fixed point ⇒ periodic orbit ⇒ bounded orbit ⇒
  P-STAT(cov) is proved separately (the last by [O] Krylov–Bogolyubov averaging on the compact orbit
  closure). The converse P-STAT(cov) ⇒ fixed point is proved only through S1→ and S1←, not assumed.
  New to the corpus.
- **S3 (uniform offsets).** Let K = 1, A commute with the translations of T = (ℤ/L)^d with row sum κ,
  and b = b𝟙. S3a: κ ≠ 2 ⇒ P_0 b𝟙 = 0 for every b. S3b→: κ = 2 and P_0 b𝟙 = 0 ⇒ b = 0. S3b←: b = 0
  ⇒ P_0 b𝟙 = 0. The K-component form is stated per block: P_0 b = 0 iff b_j = 0 on every block j
  whose uniform eigenvalue is 2. Provenance: lift analogue of A5-LA B0.3(c) (prior corpus).
- **S4.** S4a: if A has integer entries, then for every b ∈ ℝ^n, Φ induces a bijection of tor that
  preserves Haar measure, so P-STAT(tor) holds for every b ([O] Haar invariance under continuous
  automorphisms and translations). S4b: P-STAT(fin) holds for every b (counting measure; SM:292
  states the shell case). Provenance: new to the corpus as stated.
- **S5 (V-all).** If Ker(A − 2I) ≠ 0, then V-all fails for every b, b = 0 included. Provenance:
  prior corpus on T at α = 1/d (unit C, U1); new in general form.

**Reading question Q-R.** For the object to which P-STAT is applied (the observer-level uniform mode
carrying SM:292's and SM:811's proposed law), list every carrier reading (cov, tor, fin) stated at
the pin, with its source. Classify each as stated *for that object* or *for another object*
(substratum alphabet, link differences, energy values).

**Motivation question Q-M.** For each Mi, give one verdict.
- **R:** at its stated scope, Mi asserts or entails P-STAT(cov) for the observer-level lift without
  presupposing b = 0, additivity or a distinguished origin.
- **RH(H):** as R, but only under a named further hypothesis H. An Mi whose own status is open or
  proposed yields at most RH, with H that status.
- **N:** Mi does not entail it.
- **U:** the text admits both, and both readings are recorded.

**Consequence question Q-E** (#1049 criterion 1 and §A.29: a consequence beyond excluding S1).
The candidates are fixed now:
- E-1: constraint on non-uniform offsets in massless sectors;
- E-2: joint exclusion of b ≠ 0 with the massless normalization α = 1/d (SM:232; SM:811);
- E-3: per-block constraint on the six-link carrier, compared with Q4c;
- E-4: whether any map on `main` carries the scalar offset to a gauge-sector source, giving a
  neutrality analogue.

An E-i passes only if:
- (i) it follows from P-STAT without using b = 0;
- (ii) it bears on a statement on `main`, or on a measurement, not used to motivate P-STAT;
- (iii) it is not S1–S3 restated for the same sector.

## 4. Decision rule (first match; not relaxable)

Applied once, in order, after §6's controls. No clause is reinterpreted after results. A change
needs a recorded owner decision before the argument resumes.

- **D0 VOID.** A control of §6 fails. No verdict is printed; the failing control is reported.
- **D1 REFUTED FORM.** A direction of S1–S5 fails by a counterexample. The counterexample is
  recorded as a criterion-3 entry. Stop.
- **D2 READING-DEPENDENT.** Q-R finds cov and (tor or fin) both stated for the same object, neither
  derived from the other. Then P-STAT's verdict changes with the reading (S1 against S4), and
  P-STAT fails (g). Outcome: criterion-3 entry, "lift stationarity selects b = 0 at resonance only
  under the cov reading", with the sources. Q-M and Q-E are recorded and do not change the outcome.
- **D3 SUPPLIED.** Some Mi = R under the reading that Q-R finds stated for that object, and Q-E has
  a passing E-i. Outcome: physical selection on the resonant locus only (b = 0 where κ ≡ 2 per
  block), conditional on SM:232 (that the offset reaches the lift) and on Mi's own status. A5 off
  resonance is not selected (S3a).
- **D4 SUPPLIED, NO CONSEQUENCE.** As D3, but no E-i passes. Outcome: located dependence of b = 0 on
  Mi; criterion-3 entry: not an independent selection.
- **D5 CONDITIONAL.** No Mi = R, and some Mi = RH(H). Outcome: P-STAT is not supplied. Report the
  conditional route with H and its status, and the (b), (e), (g) clause results; criterion-3 entry.
- **D6 NOT SUPPLIED.** Every Mi is N or U. P-STAT is a new-premise candidate. Record criteria (b),
  (e) and (g) per clause. Outcome: a criterion-3 entry naming the failing clauses, or, if every
  clause passes, "candidate meets the stated criteria; not adopted; adoption is an owner decision
  under §A.29".

## 5. Preserved results (they serve as controls; contradiction voids the step)

A5-LA C1–C8, R2, R3, R6; qbeta classes (E11); complex-carrier Propositions 4 and 5 (E12, E13); unit
A Proposition D (E15); unit C U1–U3 (E14); owner rulings Q1 and Q2 (E20); S1's status (E2). None
may be contradicted, and a step that would contradict one stops at that node.

## 6. Controls with known answers

- **K1.** S1 over 𝔽₅ has no fixed point: summing over the ring gives 0 ≡ 4 (mod 5) (SM:240).
- **K2.** S1 is not linearizable by a time-independent relabelling: relabellings carry fixed points
  to fixed points (SM:240; A5-LA B0.2).
- **K3.** S1's integer lift: the uniform zero orbit is g(t) = t(t − 1)/2, which reduces mod 5 to 0,
  0, 1, 3, 1, 0, 0, 1 (A5-LA §3.0). P-STAT(cov) fails for S1; P-STAT(fin) holds (period 5).
- **K4.** Gapped positive control (A5-LA B0.3(f), κ = 4, b = 1): on cov the uniform fixed value
  b/(2 − κ) = −1/2 exists, so P-STAT(cov) holds with b ≠ 0.
- **K5.** Reading discrimination: N = 3, q = 3, A = T + T⁻¹ (κ = 2), b = 1. On fin, v = (2, 0, 0)
  on both slices is fixed, since (Σv)𝟙 − 2v + 𝟙 ≡ v (mod 3). On cov no fixed point exists: summing
  Δv = −𝟙 over the ring gives 0 = −3.
- **K6.** Linear massless lift (b = 0, κ = 2): P-STAT(cov) holds (0 is fixed), and V-all fails
  (unit C U1).
- **K7.** Reproduce complex-carrier Proposition 4(b): w_A ↦ w_A + N b_A1.
- **K8.** Vacuity countercontrol: if any step derives b = 0 from P-STAT(fin), the step is void (S4b).

## 7. Outcomes known before the argument (disclosure)

- S1→, S1←, S3, S4 and S5 were sketched by hand while planning. The projection w = P_0(v − u)
  obeys w ↦ w + P_0 b, which gives S1→ and S5. S1→ for the uniform A₁ case and S5 at α = 1/d on T
  are already on `main` (E12, E14). These statements fix scope; they are not the decisive content.
- K1–K7 were checked by hand while planning, or are recorded on `main`.
- M1 is stated "on a finite representative" (E19), where P-STAT is automatic (S4b). L-SDS, a
  stronger condition than P-STAT(cov), is recorded as not stated (E16). Both bound the Q-M
  expectations for M1 and M3; neither settles M2 or M4.
- Not known in advance: Q-R, the Q-M verdicts for M2 and M4, and Q-E.

## 8. Productivity test (§A.31) and stop condition

**Gem** iff the unit yields at least one of the following, each strictly stronger than restating
E12 and E16:
- a stated premise found to entail P-STAT(cov) (D3 or D4);
- the reading on which every "no stationary law at b ≠ 0" statement on `main` rests (E12;
  F-SLICE-HZM C−3; unit A §4.3; unit C U2; qbeta §2.4), identified with sources and recorded as an
  assumption-watch marker;
- a passing E-i.

Otherwise the unit is a non-gem and record-only. Branch nodes are walked depth-first. Branches
favourable to the framework (D3, a passing E-i) receive an explicit pressure test.

**Stop** at the first match of §4; or at any node that needs computation, a new premise, a
manuscript change, an owner reading (Q1, Q2, Q4b, D2 of POSIT-MIN) or sources beyond EVIDENCE.md
and those they cite directly (the node is recorded as stopped); or after three consecutive passes
with no NEW finding.

## 9. Does not establish

- A5, or b = 0 off resonance (S3a), on the finite carrier, or at q = 2 (D7, D12/K3 untouched).
- The SM:232 bridge, or that a substratum offset reaches the lift.
- The physical gauge status of amplitude shifts (Q2), or the interface reading (Q1).
- Which invariant measure is selected, the Born exponent or typicality (#1059); value or readout
  channels (#1653); operational realization by an embedded observer (REPORT-r5 V-7).
- Q-α (affine versus non-affine); anything about non-affine rules or composite q beyond the
  statements of §3.
- No premise is adopted, no claim is promoted, and no manuscript text is proposed. The verdict
  carries the layer of its weakest input.
