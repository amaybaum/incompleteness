# #1556 STRING-2: evidence review (rev2.1)

## 0. Status, authorization, pin

- **Stage.** Evidence review for PLAN.md, revised (rev1) after the independent review of rev0 at `9867c03e` (verdict REVISE), and (rev2) after the delta check of rev1 at `ca137f10` (verdict REVISE); rev2.1 changes PLAN only, applying the nits of the delta check of rev2 at `be44fbfb` (verdict ACCEPT-WITH-NITS). No argument and no computation has been made. Both files go to independent non-author plan review.
- **Authorization.** Owner `amaybaum`, decision of 2026-11-30T15:08:10Z in the coordinating session, recorded at #914 comment 7282543616 (posted 2026-11-30T15:10:01Z) and #1556 comment 7282546438 (posted 2026-11-30T15:10:07Z). The parts this unit relies on, verbatim:

  > Confirmed. Approve lightweight planning for COMP-2, STRING-2, FACT-PHYS, AOP-KIN and MIX-PHYS, with the following scope restrictions.
  >
  > | STRING-2 | Build on OI-STRING and distinguish native confinement from emergent effective strings. |
  >
  > Also approve OI-STRING execution under its existing accepted plan at `e29c73a6`, using lane 5. This can establish the mathematical baseline while STRING-2 is being planned.
  >
  > Maintain the five-lane execution cap for now: 1 Targeted verification; 2 A5-PHYS; 3 BSM-2; 4 CAP-PHYS; 5 OI-STRING.
  >
  > Planning remains outside the execution cap. Once the five new plans are independently accepted, reassess their scientific value, dependencies and readiness together, and consider increasing the cap to eight.
  >
  > Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria.
  >
  > Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval.

  The #914 comment records "Accountable Issues for the new planning units: … STRING-2, #1556" and "Writer for all: Claude". Quoting the decision here, with author and time, is what §A.42 item 7 requires.
- **Background (not an owner record; an earlier assessment text pasted into the coordinating session, which the owner did not confirm; it shapes no rule).** The first milestone is a physically meaningful string-like excitation with independently derived stability and dynamics; correspondence with string theory comes afterwards; the confinement obstruction stays valid within its original scope, and a new mechanism may circumvent its hypotheses but not contradict its mathematics. PLAN §1 (D8), §2 (guard G) and §10 implement these; no verdict depends on the relayed wording.
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. The line citations used here were read at the pin. Between OI-STRING's pin `73341899` (an ancestor) and this pin, `papers/Main.md`, `papers/SM.md` and `papers/GR.md` change only by one-line replacements at lines that this unit does not cite, so OI-STRING's line citations carry over.
- **Governing rules.** AGENTS.md at the pin, including the amended §A.29 ("A physical assumption begins from the physical property it describes, stated before its mathematical representation, and carries a stated level of support at each of three levels: mathematical …, physical … and empirical …"), §A.31, §A.41, §A.42 item 8, §A.46 and §A.47.

## 1. Sources read

- AGENTS.md at the pin.
- OI-STRING unit, branch `research/oi-string-tmax-1556-20261130` (draft PR #1666): PLAN.md and EVIDENCE.md rev2 at `e29c73a6c36edd946d39981bc3383d3e30a33187`; REPORT.md at `c21bc3c3` (§0, §2.2 Theorem 1, §2.5, §3, §4, §5, §8), executing PLAN rev2.1 (blob `6595434e`, on the branch at `f0947fb3`).
- The landed record `verification/audits/foundations/oi-string-bridge-1556-20261125/`, REPORT-r3.md §2 (bridge rows S1, S1′, S2–S4, H1–H6) and §5.
- A5-PHYS, branch `research/a5-phys-1049-20261130`: PLAN.md r3.3 at `45cea5c4` (§1–§5, §7; r3.3 differs from r3.2 at `952d5ef1` only by two bridge-rule clarifications); EVIDENCE.md §0–§2; REPORT.md revision 1.1 at `5990f8fa` (§0, §5.1, §5.4, §5.5; first match unchanged from r0 at `c36d498a`).
- `papers/Main.md`: lines 272, 298, 370, 738 (ledger (vi), (vii), (xiii), (xv)).
- `papers/SM.md`: lines 224, 232, 240, 294, 298, 799–815 (§6.5), 835, 1416.
- `papers/GR.md`: lines 112–118 (§3.2 lemma (a)).
- `verification/programmes/oi-qm/reconstruction/deliver-1-20261119/RESULT.md` (DELIVER-1): lines 120–122, 180–216.
- `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` (UNIV-1): lines 60–75, 225–240, 270–310, 385, 425–435; `checks/univ_checks.py` lines 505–600 (`bbm_step` and countercontrol F1).
- `verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md` (MEAS-Q): lines 1–30, 200–262.
- `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` (A5-LA): row D2.
- Issue #1556 (body and comments) and its planning-status block.
- Corpus search (§A.19) at the pin in `papers/`, `book/` and `verification/` for `string-like`, `flux tube`, `vortex line`, `line sector`, `winding number`, `topological defect`, `topological charge`, `breather`. Hits: the landed record, SM:835, UNIV-1, UNIV-2 and MEAS-Q (line sector); nothing else bears on extended native excitations.

## 2. The obstruction and OI-STRING

| # | Item | Source | Status |
|---|---|---|---|
| E1 | The rule x(t+1) = alpha · Σ_j (x(t)_{·+e_j} + x(t)_{·−e_j}) − x(t−1) mod q on Z^d, the class 𝓛 for d ≥ 2 and alpha a unit modulo every prime factor of q | REPORT-r3 §5.1 | Paper |
| E2 | Corollaries 1–3: no bounded-for-all-time finitely supported solution; tube exit for every t ≥ 4r + 4; z-periodic data with gcd(L_z, q) = 1 | REPORT-r3 §5.2 | Paper proof, one independent review, preserved under §A.46 item 8, not kernel-verified. Re-derived and sharpened by OI-STRING (E8) |
| E3 | Scope sentence: "The result excludes confined excitations only for this microscopic linear rule. It does not establish the absence of emergent string-like excitations at the observer level" | REPORT-r3 §5.6 | As E2 |
| E4 | Bridge rows: S1 "Excluded for one rule"; S1′ "Unsupported; the earliest unsupported OI -> strings step", with routes (a) confining flux tubes of the induced SU(3) and (b) vortex lines of the lifted compact phase | REPORT-r3 §2 | As E2 |
| E5 | OI-STRING definitions used or adapted in PLAN: data classes (F), (P_{L_z}), (X); Tube_r, Cyl_r; stay time; N-diff, E-diff, E-def; admitted descriptions Π-V, Π-L, Π-M; level labels | OI-STRING PLAN D1–D11 at `e29c73a6` | Restated in PLAN §1 where used, so that PLAN stands alone |
| E6 | OI-STRING controls K1, K2, K3 and their known answers (reused as KS1–KS3, KS11) | OI-STRING PLAN, Controls | Hand-computable; reproduced in the report |
| E7 | OI-STRING decision labels: Part A (CONFIRMED … VOID), Part B (T-EXACT, T-BRACKET, T-KNOWN, T-NARROWER, T-OPEN, REFUTES-RECORD), QB5–QB8 (EXTENDS, NOT-EXTENDED, NOT-REACHED), Part C cells | OI-STRING PLAN, Decision rules | Consumed by PLAN §4 |
| E8 | OI-STRING verdicts: core of Part A CONFIRMED (A-C2 by Theorem 1, route D). Theorem 1: for E1, every d ≥ 1, α a unit and data of class (X) in Tube_r, supp x(t) ⊄ Tube_r for every t ≥ 2r + 3; in its proof, e_t ≥ t − r − 2 for t ≥ m with m ≤ r + 2 (step (4)). Part B T-EXACT(2r + 2) for E1, d ≥ 2, class (F), Tube_r, Z^d; QB5 EXTENDS(2r + 2, 2r + 2) for every (P_{L_z}) (d ≥ 2) and for (X) (d ≥ 1); QB6 EXTENDS for Cyl_r; QB7 EXTENDS on tori with L_T ≥ 6r + 7; QB8 EXTENDS for d = 1. Part C: N1–N3 × Π-V TRANSFERS, N2 × Π-V for class (F) data and V ⊇ D + (2r + 3)·oct; Π-M UNDETERMINED; Π-L UNDETERMINED (fixed); E-def NOT-COVERED (fixed) | OI-STRING REPORT at `c21bc3c3`, §2.2, §2.5, §3.1, §3.2, §4, §5 | Hand proof, not yet independently reviewed (the report's own statement of its layer); under independent result review |

## 3. Native confinement already in the corpus (rules outside 𝓛), and related systems

E9–E15 concern nonlinear members of the A5-PHYS classes; E16 is a block rule outside those classes, used only as a positive control (KS12); E17 is A5-PHYS's report on R_q. All lie outside E1's class and do not bear on E2.

| # | Statement | Source | Layer and standing |
|---|---|---|---|
| E9 | U₂: x_{t+1}(i) = g(Σ_{j∈N(i)} x_t(j)) ⊕ x_{t−1}(i), g(s) = ⌊(s+1)/3⌋ mod 2; g(s) = 1 exactly for s ∈ {2, 3, 4} | DELIVER-1:120–122 | [EC E1] |
| E10 | Theorem 2.2: "For every solution y of U₂, cl₂(A_t) = cl₂(A_0) for all t ∈ ℤ; in particular supp y_t ⊆ cl₂(A_0)", for perturbations y of each of sixteen parity-uniform backgrounds; Lemma 2.3(a): "A box (product of intervals) is closed on ℤ³" | DELIVER-1:203–216 | [W, EC E3–E6]; author record with independent review (ACCEPT WITH NITS) as its standing states |
| E11 | Q, the rounded rule x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q at q = 2^16 on ℤ³ (SM:294); Proposition 1.4: no relabelling of the pair alphabet into an abelian group makes Q affine | UNIV-1:60–70, 225–240 | [W, EC A4]; independent review ACCEPT WITH NITS, delta CONFIRMED |
| E12 | Lemma 2.2 (line sector): an RZ configuration zero off an axis line with values in {−1, 0, 1} on it stays zero off the line at the next tick, and on the line follows y_{t+1}(k) = ⌊(y_t(k−1) + y_t(k+1) + 1)/3⌋ − y_{t−1}(k), as long as values stay in {−1, 0, 1} | UNIV-1:282–290 | [W] |
| E13 | W1 signal on Ze_1, background c = 2^15: shifts by +2 every 6 ticks, off-line sites stay at c; W2: speed 1/3; finite W1 segments leave the line sector; finite W2 segments frozen; no off-line transfer found ("Absence is not shown") | UNIV-1:292–310 | [EC E1, E2, E6a, E6]; bounded searches S1–S4 |
| E14 | Vacuum c = 0 explosive: seeds grow at the light-cone speed; "A statement about 'the q = 2^16 rule' is a statement about a stated background" (AW-UNIV-1) | UNIV-1:68–70, 432–435 | [EC C1, C2] |
| E15 | Lemma MQ1: for D closed and the background c outside D, x_{t+1} = c off D if the inner boundary layer of D lies in [c−1, c+1]; conversely a background site with one non-background neighbour of representative r stays at c iff r ∈ [c−1, c+1]. Theorem MQ2: confinement over any window in which that boundary condition holds | MEAS-Q:213–262 | [W, EC K1, K2, K2b]; independent review found MQ1–MQ2 correct; delta re-review ACCEPT-WITH-NITS |
| E16 | Margolus billiard-ball block rule (`bbm_step`): "one particle moves to the opposite corner, a diagonal pair rotates, every other block is unchanged"; a single particle is a diagonal glider, (4 + t, 4 + t) for t = 0, …, 7 | UNIV-1:385; `checks/univ_checks.py`:505–530 | [EC F1]; countercontrol of UNIV-1, outside the A5-PHYS classes |
| E17 | R_q about the mid-alphabet background c = q/2 (a background the report states was chosen knowing UNIV-1's outcome): for deviations y = Aη small against q, the leading-order rule is η(t+1) = (1/3) Σ_nn η(t) − η(t−1) + O(1/A), isotropic at speed 1/√3; R_q at q = 2^16 is in X1 and W4. Under H-bridge with (L0)–(L3) and (T), every scalar-coupled linear or affine member (offsets cancel) has a leading-order lift that is unstable or not massless, and none exists when \|a\|·A ≥ q/4 or α ≡ q/2 | A5-PHYS REPORT revision 1.1 §5.4, §5.1 at `5990f8fa` | [P-here] in that report, under review (X4a) |

## 4. A5-PHYS candidate classes and must-preserve set (as used)

From A5-PHYS plan r3.3 §2 and §4 at `45cea5c4` (the class definitions are unchanged from r3.2), restated so that PLAN stands alone. A5-PHYS's report (revision 1.1 at `5990f8fa`) is used only for per-member M-8 status, as P3 costs (X4).

| Class | Definition (A5-PHYS §2) | Corpus member used in PLAN |
|---|---|---|
| W0 `LIN_V` | F additive over the site group of (xiii) (A5) | E1 (𝓛) |
| W1f `AFF_V^fix` | affine with a fixed point of φ | none named |
| W1 `AFF_V` | F = A + b, A additive | S1 (SM:240) |
| W3 `LIFT` | `G` at O-rule plus a linearity posit at O-lift | the observer-level linear wave equation (SM:224), under H-bridge |
| W4 `G` | any local F of second-order form | U₂ (E9) |
| X1 `G` \ `AFF_*` | not affine under any site-uniform relabelling into an abelian group | Q (E11) |

Must-preserve entries, observed content at the observer level (A5-PHYS §4): M-1 (finite-horizon statistics and their quantum representation); M-8 ("isotropic propagation of long-wavelength disturbances at one finite speed, with superposition at low amplitude"); M-10 (the observed local gauge algebra su(3) ⊕ su(2) ⊕ u(1)); M-11 (the measured gauge couplings as targets, gated only against contradiction). H-bridge: "the observer-level lift of a candidate's rule is the leading-order description of that rule's dynamics about a stated background, in a stated small parameter. It is unproved (SM:232)". Controls K6 (relabelling) and K7 (target-citing) are reused by PLAN §7.

A5-LA D2 (on `main`): for an affine rule "The linear part is unchanged. The offset sources only the uniform sector".

## 5. Observer-level objects and statements

| Anchor | Content at the pin | Use |
|---|---|---|
| SM:232 | "the map φ→L_obs→Δ_g is not proved anywhere in this framework" | Π-L fixed UNDETERMINED |
| SM:809 | the induced-measure identification is "a load-bearing commitment"; the readout is under-determined | Q2; gauge flux tubes not opened |
| SM:811 | The map from Z/q-valued matter data to the group is the exponential of (2πi/q) times the Lie-algebra image of the link difference, the composite of the roots-of-unity homomorphism with the Lie exponential; it is set down "as a candidate" | H-PH (its U(1) reading) |
| SM §6.5 (SM:799–807) | Confinement in the gauge sense of the induced SU(3); Haar-measure confinement called "an artifact of the Haar measure" | Different sense from E2 (OI-STRING EVIDENCE O4) |
| SM:835 | "No GUT-chain cosmic strings. Topological defects from SO(10) → SM chains with non-trivial π_1 of intermediate vacuum manifolds do not occur in OI." (mathematics transcribed) | P6, for C2 |
| GR:112–118 | Boundary-only dependence: the visible transition law equals the one computed from the visible sector's causal cone | L1 level (Π-V) |
| Main:738 (xv) | finite-capacity clause: "the observer having finitely many distinguishable internal states" | Physical motivation offered for H-CG; to be tested (PLAN §3 C4) |

## 6. Observations (to be checked by the unit; none is a finding yet)

- **O1.** Native confinement for all time is already proved in the corpus for a nonlinear member (E10), and windowed or sector confinement for Q (E12, E15). OI-STRING's corpus search (its EVIDENCE §1) did not list them; they lie outside 𝓛, so this does not affect OI-STRING or the S1 row ("Excluded for one rule"). It moves the open question from "is there native confinement" to "is any native confinement string-like, stable and dynamic" (PLAN D8).
- **O2.** Every confinement mechanism on record is a threshold: the rounded update ignores neighbour sums of modulus at most 1 (E12, E15) or outside {2, 3, 4} (E9). C3 states this physically first.
- **O3.** No confined excitation on record moves transversally: U₂'s support never leaves the closure of its initial support (E10), and Q's signals stay on pre-laid axis lines with no off-line transfer found (E13). DY2 is therefore the decisive open requirement, and axis pinning bears on isotropy (P4).
- **O4.** Q's confinement depends on the background (E14): the vacuum c = 0 is explosive, a mid-alphabet background confines. Which background is physical is H-BG, an open selection question.
- **O5.** The H-PH winding depends on the identification of Z/q with U(1) phases; an automorphism k ↦ uk changes it (KS10). C2 inherits SM:809's under-determination.
- **O6.** #1556's planning-status block still gives the r3 report as off `main` with acceptance not authorized, although r3 landed at `83e08bd9` (as OI-STRING EVIDENCE O5 recorded). By §A.45 rule 1 the source governs; reported to the owner for maintenance, not edited here.
- **O7.** Plan-time §A.29 support levels (re-assessed in the report):

| Candidate | Mathematical | Physical | Empirical |
|---|---|---|---|
| C1 | Consistent at L2 (linear lift); at L0 REJECTED(P1) for fixed tubes under B1, subject to the OI-STRING report's acceptance; moving families open (node N-MOVE) | Plausible mechanism stated; independent motivation not assessed | Not assessed |
| C2 | Consistent as a readout (L2 by construction); productivity open (ST1) | Independent motivation open (H-PH is a candidate readout) | Compatibility with P6 and [background] bounds open |
| C3 | Consistent; productive for confinement (E10, E12, E15) | Independent motivation open; to be tested against target-citing | Tension with P4 open; M-8 regime disjoint from the confining sector (E17) |
| C4 | Consistent; productivity open | H-CG motivated by ledger (xv); independence to be tested | Not assessed |

- **O8. Literature, [background], verified before use.** Local energy decay and dispersion for the homogeneous linear wave equation (C1); non-diffracting (Bessel) beams carry infinite transverse energy (C1); Lüscher's admissibility condition for lattice topological charge (1982) as the pattern for A (C2); cosmic-string tension bounds from the CMB and pulsar timing (C2). None is cited as support until checked.

## 7. Off-`main` references (§A.42 item 8)

| # | Reference | Claim it is attached to | Classification |
|---|---|---|---|
| X1 | #914 comment 7282543616; #1556 comment 7282546438 (`amaybaum`, decision 2026-11-30T15:08:10Z) | Authorization, writer, accountable Issue (§0) | Owner decision relied on; quoted with author and time in §0 (§A.42 item 7) |
| X2 | OI-STRING plan at `e29c73a6` (rev2) and `f0947fb3` (rev2.1), branch `research/oi-string-tmax-1556-20261130`, PR #1666 | Definitions and controls (E5–E7) | Provenance for wording; the content used is restated in PLAN §1 and §5 |
| X3 | OI-STRING REPORT at `c21bc3c3` (under review), with its Theorem 1 and verdicts (E8) | P1's sharpening, branch B1, D10's bound t ≤ 2r + 4 and L1 consequence, C1's REJECTED(P1) at L0 for fixed tubes, KS11's exit time (PLAN §1, §2, §3, §4) | **Support off `main`, a gap at landing time.** Closed before STRING-2's record lands by landing OI-STRING's reviewed report first, or by narrowing those verdicts to branch B3, which uses only the landed record |
| X4 | A5-PHYS plan r3.3 at `45cea5c4`, branch `research/a5-phys-1049-20261130` | Candidate classes, must-preserve set, K6, K7, H-bridge (§4) | Provenance for the selection; the definitions are restated in §4, and their corpus anchors (Main:738, SM:224, SM:232, SM:240, UNIV-1, A5-LA) are on `main`. If A5-PHYS revises its list, STRING-2 uses the list as restated here and records the difference |
| X4a | A5-PHYS REPORT revision 1.1 at `5990f8fa` (under review): §5.1 (scalar-coupled linear and affine members: leading-order lift unstable or not massless, or none, under H-bridge, (L0)–(L3) and (T)), §5.4 (R_q's M-8 content in the regime 1 ≪ A ≪ q; Q in X1 and W4), §5.5 | P3 costs of C1 and C3, C3's regime cost, U₂/Q class membership statements (PLAN §2, §3) | **Support off `main`, a gap until A5-PHYS's report lands.** Closed by landing it before STRING-2's record lands; otherwise PLAN reports P3 costs as "not assessed" and drops the regime cost |
| X5 | PR #1563 comments (reviews and landing of the record) | Standing of E2 | Provenance; REPORT-r3 §0 on `main` states the review standing |
| X6 | Review comments on PRs #1425, #1432, #1455 | Standing of E10–E15 | Provenance; each RESULT.md on `main` states its standing |
| X7 | #1556 comment 7163940263 | Tier and the owner's reason (Goal link) | Provenance; planning data (§A.45 rule 1) |
| X8 | #1556 comment 7188019554 | Holography direction, deferred (PLAN §10) | Provenance; not used |
| X9 | PR #1549 (a localized oscillating pattern in Q, off `main`) | None | Provenance; not used |
| X10 | Background text pasted into the coordinating session, not an owner record (§0) | Framing of D8, G, §10 | Provenance; no verdict depends on it |
| X11 | Commits `83e08bd9`, `73341899` | Landing of the record; OI-STRING's pin | Support on `main`: both are ancestors of the pin |
| X12 | `bbm_step` in UNIV-1's checks and its [EC F1] glider | Control KS12 | Support on `main` (at the pin); KS12's answer is also hand-checkable from the block rule |
