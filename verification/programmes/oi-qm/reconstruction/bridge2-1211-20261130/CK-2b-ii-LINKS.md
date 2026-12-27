# OI-QM-BRIDGE-2: checkpoint CK-2b(ii), link evaluation

## Standing

- **What this is.** PLAN §5 Stage 1, CK-2b(ii).
  - Every link L1–L20 is evaluated from the CK-2b(i) commit: its category under PLAN §2, the closure structures it serves and the interface level at which it holds.
  - The identifier L4 is not used.
  - Model-written and paper-only: kernel source reading at `D`, Main, the published sources confirmed in CK-2a §2 and CK-2b(i) §1, and the member register of CK-2b(i).
- **What this is not.** No route is assembled and no closure is decided (CK-2c). No reduction label is assigned (CK-3). No sibling result is consumed.
- **Plan.** Frozen at `84b763b946c48a17b8552516195d17af6bf51684`, PR #1681.
- **Previous checkpoints.**
  - CK-2a at `4a3591096e3601a1d6bf6231a1d86a04d5b93042`: all controls PASS.
  - CK-2b(i) at `68b60f6bddac8503cd911d4fcd8227fa9a8f1a38`: the member register. This file touches no CK-2b(i) entry (PLAN §10).
- **Authorization.** #914 comment 7286622061 (`amaybaum`, 2026-11-30T17:38:24Z), as quoted in CK-2a.
- **Sibling standing at this checkpoint** (coordinator relay, 2026-11-30):
  - AOP-INTERFACE-2 passed S1. Its control C-PERM is being split under the owner decision at #914 comment 7286848840 (`amaybaum`, 2026-11-30T17:47:26Z). That decision records an open finding: which kernel object represents the observer's stated access for phases, `permTheory` or `substratumClass`. Its table reads: `permTheory`, "No quarter phase and no dense control"; `substratumClass`, "Quarter phase available, but no rotation". S2 has not started.
  - COMPLEX-PHYS has a scope amendment awaiting confirmation and no cells yet.
  - APPROX-2 is at CK-2c. Its CK-2b records complex matrix kinematics as an import (IQ-KIN) of every soundness route, consistent with CK-2a C-2 X1.
- **Treatment.** Every sibling-owned link or member is OPEN (owned by <unit>) and counts as U (PLAN §2).
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, unchanged.

## Goal link (§A.47)

As frozen in PLAN: #1211 (Foundational), through #914 F2. This checkpoint fixes the categories that CK-2c assembles.

## 1. Evaluation rules applied (PLAN §2; nothing new)

- **Weakest link per route.** A link takes the weakest category among the supports it uses: E = E-PUB > H > IQ > U, where U includes U*, REPRESENTED-ONLY and OPEN. Where routes use different supports, the category is given per route.
- **E-PUB.** A published theorem counts only where each hypothesis is matched to a frozen member or an E link. Matches are stated, and an unmatched hypothesis leaves the link U.
- **Continuity members** (PK-CONT(a), KINF-D, hA's flow, ENT's continuity) are read at I-3 only (CK-2b(i) AW-1).
- **Native permutation candidates** name the kernel object explicitly (§3).

## 2. Link table

Key to the columns:
- Routes: R-MM / R-K / R-CH.
- "T-*" lists the closure structures the link serves (PLAN §1).
- "Level" is the interface at which the stated category holds.

| # | Link | Category: R-MM / R-K / R-CH | T-* | Level | Support and location |
|---|---|---|---|---|---|
| L1 | Substratum: bijection; Axioms 1–2; posits (i)–(xvi) | H / H / H | upstream of all | all | Main:738. Axiom 1 as H is a conservative choice. A5 (vii): A5-PHYS at U*. (iv), (v): BSM-1 at U*. |
| L2 | Finite visible alphabet from (xv) | H (E\|(xv)) in every route | T-O (finite observer) | I-1 | Lemma 1, Main:48. (xv): CAP-PHYS at U*. |
| L3 | Trace-out; S ⇔ D ⇔ Q_fb | E (K) as a theorem; serves no closure structure | none | I-1 | `finite_horizon_equivalence`. As a supplier of T-B(op) or T-U it is REPRESENTED-ONLY (CK-2a C-1, C-4). |
| L5 | Operations outside both invariants from the stated access | OPEN (owned by AOP-INTERFACE-2) in every route | T-M, T-O | I-1 to I-3 | `permTheory_phase_ceiling` (every nonempty carrier); `permTheory_dense_ceiling`, `frozen_sourcing_verdict` (`Fin 2`). Under either kernel object non-monomial operations are absent (§3). FI-1, #1380 and #1392 are provenance. |
| L6 | Preparation, control and measurement realized physically | OPEN (owned: FP-4) / OPEN (owned: MAXC) / IQ (C(i), C(iv), CMK) | T-M | I-3 | CK-2b(i) §3 |
| L7 | Convex mixing (FP-1, GPT-AFF) | H / H / IQ (convexity comes with CMK) | T-SS | I-3 | FP-1, GPT-AFF: H, SUPPORTED |
| L8 | Finite dimension of the completion | H (FP-2, PARTIAL) / H (finite d is built into `W d`, `eball d`: KW, BALL) / IQ (finite complex carrier, CMK) | T-SS | I-3 | Native: E\|(xv) at I-1 only (Lemma 1). The completion's dimension is open (Main:574): U without an assumed member. |
| L9 | Composition: FP-3, PK-LOC/KW, (viii), H-OBS | H / H / IQ (C(iii), Hilbert tensor product) | T-C | I-3 | All PARTIAL except (viii) (ledger posit). H-OBS: §4 F-5. |
| L10 | No-signalling between subsystems | U (lead on #914) in R-MM. Not a member of R-K or R-CH; for those, the T-C requirement is carried at L19. | T-C | I-3 | Frozen PLAN §3; Main:420. Member NS: H, PARTIAL. Derivation candidate from FP-3(a): Barrett, Corollary 1 (E-PUB candidate for CK-3). |
| L11 | Reversible transitivity and continuity | H (PK-CONT(a), (b)) / H (BALL, ABSENT-AT-BOUND; §4 F-1) / IQ (C(iv)) | T-SS, T-U | I-3 only | AW-1. `not_boundaryTransitive_flow`; `eq_qBall_of_boundaryTransitive` (TransitiveBody) unused, because no frozen member supplies `BoundaryTransitive`. |
| L12 | Subspace equivalence (CP-SUBS) | H / not a member / IQ (CMK) | T-SS | I-3 | CP-SUBS: H, PARTIAL |
| L13 | Field: complex | OPEN (owned by COMPLEX-PHYS) in every route | T-F | I-3 | R-MM: E-PUB (Masanes–Müller), its hypotheses matched in §3, conditional on FP-4 (owned) and NS (L10 U); by the frozen PLAN §3 it stays U through L10. R-K: d=3 with K2's pair cone, conditional on MAXC (owned). R-CH: IQ (CMK). The I-CX ownership governs all three. |
| L14 | Composite dimension d=3 | U through FP-4 (owned): E-PUB, Masanes–Müller derive the 3-dimensional generalized bit / U through MAXC (owned): E\|h (K), `three_of_nativeGate` / IQ (CMK) | T-CD | I-3 | R-K hypotheses: NOT (H, PARTIAL), GATE (H; POS depends on MAXC), ENT (H, PARTIAL), BALL (H, ABSENT-AT-BOUND), KW (H, PARTIAL), MAXC (owned) |
| L15 | Pair cone; extension to every finite carrier | U through FP-4 (owned) / U through hmax (owned), and Kₙ U (mathematical, #914 row 7) / IQ (C(iii), CMK) | T-C, T-SS | I-3 | `pairCone_eq_Q3_of_drive_maxCone`: hH1 H; hadd/hsmul H; hmax owned; hH2 H (SUPPORTED as consistency, given GATE and ENT); hA H |
| L16 | Dynamics: full unitary group and continuous generator | U through FP-4 (owned) / U (no frozen member gives the unitary group on every finite carrier; Kₙ U) / IQ (C(iv); K3 through QA) | T-U | I-3. At I-1: REPRESENTED-ONLY (Main:228). | Native: permutation conjugations only (§3); dense control excluded on `Fin 2` |
| L17 | Five conditions ⇔ exact Kraus instruments | not used / not used / IQ (E (K) given CMK; C(i), (iii), (iv), (v) IQ; C(ii) H, ABSENT-AT-BOUND) | T-M, T-B(op) | I-3 | `exactAll_iff_physical_general` (both directions) |
| L18 | Born statistics across settings | T-B(op): U through FP-4 (owned; §4 F-3) / U (no complete kinematics) / IQ (CK-2a C-7). T-B(sub): U in every route. | T-B(op); T-B(sub) reported | I-3 | GPT-AFF H (SUPPORTED) supplies affinity only (PT-5). BSM-1 and BSM-2 at U*. |
| L19 | Composites, Bell, Tsirelson | U through FP-4 and L10 / U through hmax and Kₙ / IQ (CMK, C(iii)) | T-C | I-3 | Natively U: #914 row 16; the finite construction realizes PR (Main:368); posit (xiv); option (a) of Main:420 |
| L20 | Completion and observer-level lift | U in every route | T-O, T-SS | I-3 | Three clauses: completion, U (mathematical: finite predictive dimension of a chosen completion, Main:574; #914 row 18); operations, OPEN (owned by AOP-INTERFACE-2, through L5); site factorization, H ((viii)) with H-OBS's selection open (§4 F-5). At I-2: (A) REPRESENTED-ONLY (ε-gluing); (B) OPEN (owned by APPROX-2), whose sibling CK-2b already carries IQ-KIN. LIFT and LAW-LIFT at U*. |

## 3. E-PUB matching and native candidates

**Masanes–Müller (1004.1483v4), E-PUB at L13, L14, L16, L18 and L19 in R-MM.** The theorem: the requirements leave classical probability theory or quantum theory, and continuity of the reversible group gives quantum theory. Each hypothesis is matched to a frozen member:

| Hypothesis | Matched member |
|---|---|
| GPT framework: states and effects | FP-1, GPT-AFF |
| composite systems | FP-3(a), (b) |
| no-signalling (§II) | NS |
| Requirement 1 | FP-2 |
| Requirement 2 | PK-LOC |
| Requirement 3 | CP-SUBS |
| Requirement 4 | PK-CONT(b) |
| continuity | PK-CONT(a) |
| Requirement 5 | FP-4 (owned) |

Every hypothesis is matched. FP-5 matches no hypothesis of the theorem (§4 F-2).

**Native permutation candidates (object named).**
- `permTheory_avail_conj`: in `permTheory A` = `genTheory permClass permClass_arch A` (SubstratumInterfaceAudit), conjugation by a `permClass` isometry is available.
  - `permClass` is the contractively scaled partial permutations. The kernel's docstring calls it "the least architecture containing the exchanges".
  - `substratumClass` (StructuralClosure) is the monomial matrices, which contain every permutation matrix.
  - So the availability of exchanges holds for either kernel object, and no conclusion below depends on the open finding of #914 comment 7286848840. Phase content does depend on it, but phases enter only at L13 and L5, which are owned.
- **PFR(b) (R-CH).** Discharged natively: E (K) through `permTheory_avail_conj` on `permTheory`, at every level, in the complex-matrix setting of the theorem. The theorem sits inside that setting, so it supplies PFR(b) without supplying CMK. The member stays within R-CH's IQ framing.
- **NOT and GATE(a) (R-K).** The native exchange acts on configurations. NOT and GATE are statements about affine maps of `eball d`. Identifying the configuration exchange with the ball's involution requires BALL, so the native candidate does not discharge NOT or GATE. They remain H.
- **FP-5 (R-MM).** Native for temporal causality at I-1 (intervention dilation reproducing comb statistics, Main:364). Not native at I-3.
- **FP-2 (R-MM).** Native at I-1 as E\|(xv) (Lemma 1). Not native at I-3.

## 4. Findings at this checkpoint (§A.31; not a route verdict)

- **F-1. R-K's KINF members do not match the kernel (NEW).** The DV-1 check of CK-2b(i) finds the following.
  - The frozen KINF-D (each pair of distinguishable pure states joined by an available flow) is not the kernel's `ElementaryDrivability` (KInfFoundations), which is a one-parameter flow preserving the body, carrying the NOT, with an off-axis automorphism J.
  - The frozen KINF-T is the kernel's `SingletonFaces`. It yields `RelStrictConvex` only with `SupportingEffectComplete`, which is not a frozen conjunct.
  - No frozen member supplies `BoundaryTransitive`, which `eq_qBall_of_boundaryTransitive` would need to derive the ball.
  - In R-K, therefore, T-SS's ball clause and L11 are served only by BALL (H, ABSENT-AT-BOUND). The KINF members are unproductive in R-K as frozen.
  - This is recorded as a finding about the register. No member is added after CK-2b(i).
- **F-2. FP-5 is unused by the Masanes–Müller theorem (ELABORATING).** It matches no hypothesis, so it is a minimality candidate for R-MM at CK-2c. Its role as a source of NS (AOP-KIN DV-6, U*) is superseded within R-MM by NS being a member, and NS is also derivable from FP-3(a) (Barrett, Corollary 1).
- **F-3. FP-4 is also load-bearing for T-B(op) in R-MM (ELABORATING).** In the Masanes–Müller route the trace rule for every effect comes from the derived state space together with the full effect cone (FP-4). GPT-AFF supplies affinity only (PT-5). So the owned member decides T-M and T-B(op) together.
- **F-4. Interface separation (CONFIRMING).** I-1 links (L3; L16 at I-1) are REPRESENTED-ONLY for every closure structure. Every closure structure is served, if at all, at I-3.
- **F-5. H-OBS is admissible but does not select (CONFIRMING).** It is consistent and outside Lemma A's class, but whether it selects the identification uniquely is open. T-O's site-factorization clause is H through (viii), with H-OBS not productive as yet. T-O also has an owned operations clause and an open mathematical completion clause.
- **F-6. AW-1 applied.** Every continuity member enters at I-3 only. Every route's T-U at I-3 therefore depends on L20's completion clause, which is U (mathematical).

## 5. Deviations (disclosed)

- **DV-1. Per-route categories.** Where the frozen plan-time table gave one category, links are reported with a category per route. This follows PLAN §2's weakest-link rule applied to each route's supports. No category is raised above its plan-time reading.
- **DV-2. L10.** It is reported per the frozen PLAN §3 as U (lead on #914) for R-MM, whatever the member NS scores. R-K and R-CH do not carry NS as a member; their T-C requirement is carried at L19.

## 6. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| Plan `84b763b9`; CK-2a `4a359109`; CK-2b(i) `68b60f6b` | rules, controls, members | this unit's own record |
| #914 c.7286848840 | the kernel-object finding; sibling standing | provenance (owner record) |
| Sibling PRs #1682, #1683, #1686 (relayed standing) | OPEN (owned) entries | provenance; no category rests on their content |
| FACT-PHYS, AOP-KIN, A5-PHYS, BSM-1/2, CAP-PHYS, LIFT, LAW-LIFT | U* entries as listed | support at U* only |
| arXiv texts (CK-2a §2; CK-2b(i) §1) | E-PUB matching | external published support |

## 7. Not done here

- No route is assembled and no closure is decided. No T_cond and no ranking (CK-2c).
- No reduction label (CK-3).
- No sibling result consumed.
- No category here is a judgment of general physical impossibility. U entries record what the frozen register and the evidence on `main` do not yet supply.

**Next step.** CK-2c is to be done after the relevant sibling results are accepted, per the owner's safeguard. It covers T_cond for each route and variant, the closure check against every closure structure, and the §4 ranking with C-3's exclusion requirement applied.
