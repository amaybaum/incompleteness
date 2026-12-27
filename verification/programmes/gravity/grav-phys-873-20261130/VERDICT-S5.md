# GRAV-PHYS (#873, #1245): stage S5 verdict

## Header

- **Frozen plan.** `7e581335b93eb2a964f0b96b523cfa94b9719e98`.
- **Checkpoints.**
  - S2 at `d8a0e52ad413a647c1a5f0595a9cbf80db4a39b8` (CK-A, CK-B, CK-C).
  - S3 at `ed388f2fece97672a095b3f3e343c803295490c2` (CK-D; every control GREEN; D-IMP valid).
  - S4 at `47b877a669a5954487a4658d2a9e661065709e8b` (labels).
- **Base.** D is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, and line numbers are at D.
- **Rule applied.** PLAN §3, the headline per target (first match), with the S4 label table as input. The four coordinator rulings below are disclosed as readings for the S6 result reviewer.
- **Status.** Paper derivations [EA-here] await independent result review (S6) and owner acceptance (S7). Nothing here is established on `main`, and no premise is adopted (§A.50 item 6).
- **Revision.** The independent S6 result review of head `a7296bc9` returned ACCEPT-WITH-NITS. It hand-checked every [EA-here] derivation as correct, found that the labels follow the frozen ladder and the four readings are defensible, and confirmed the order of work, non-adoption and the non-use of E3. Its wording nits N1–N5 are applied in place here and in CHECKPOINT-S4.md. No label and no headline changed.
- **Named conditions on every verdict.**
  - Decision N (#1245 c.7276768866); E3 is not used.
  - SUB-CAP (SUBSTATE-1's boundary-capacity result) is carried as an explicit conditional dependency (#914 c.7286622061).
- **Scope**, quoting the owner (#914 c.7286622061): "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility." The verdicts concern the principles in PLAN §2, at D, under the named conditions.

## Readings disclosed for the result reviewer (coordinator rulings, S5)

1. **H-EQ combination.** H-EQ is reported as **negative in every Q-P3 branch**: REJECTED-EMPIRICAL if Q-P3 finds no real E (S4 R4.1); REFORMULATION (Rf4) if Q-P3 = E (S4 R4.2). The fall-through label 11 is not used.
   - This follows the owner's instruction "Distinguish a demonstrated absence of selection from an unresolved question" (#873 c.7285834372).
   - The ladder's labels are unchanged. The ruling only declines to report two demonstrated negatives as UNDECIDED.
2. **D-IMP on a kinematic H** (S4 R2). H enters only as the expansion of a supplied metric and the domain scale c/H, with no value used. It is read as neither an upstream T item (the list targets the measured H₀) nor 𝓘3 (which is dynamics). D-IMP is therefore silent. This is a reading, put to the S6 reviewer.
3. **The exact-rule real-invariant question** is recorded as a §A.47 item 4 finding for the owner (§4 below). It is not resolved here.
4. **Departures from the plan's preregistered expectations** are recorded as findings (§3 below). The plan stays frozen.

## 1. G-REF: what physically selects the energy reference (λ in λN)

**Inputs** (S4 label table):
- H-NULL: NO-SELECTION.
- H-COV, Q-R2(a): UNDECIDED. Q-R2(b): NO-SELECTION over LAT-EXP (i)–(iii). Source: UNDECIDED {Q-P3}.
- Q-H: UNDECIDED.
- H-EQ: negative in every Q-P3 branch (reading 1).
- H-EP and H-BI: NO-SELECTION (records).

**First match.**
- (i) No control failed (CK-D): not VOID.
- (ii) No SELECTED or SELECTED-CONDITIONAL label.
- (iii) No FIXED-UNPREDICTIVE label.
- (iv) Some labels are UNDECIDED.

**Headline G-REF: OPEN-STEP.** The steps are:

| Step | Bears on | Status of the input |
|---|---|---|
| LAT-EXP (the lattice–expansion relation) | The covariant form of the λN term, Q-R2(a) | Named open input; no owner |
| Time dependence of the ε calibration, under LAT-EXP (i) | The form under (i): w = k/3 | Downstream condition, not pursued (PLAN §1) |
| Condition U (site-local, translation-invariant stress) and the horizon-scale domain, under LAT-EXP (ii) | The form under (ii): λ′g | Named, not derived |
| Q-P3 (a real additive conserved E for the rounded rule) | Whether H-COV's source depends on the configuration; Q-H (rounded rule) | Planning-only lane (#873 c.7123396974) |
| A real additive invariant beyond N for the exact rule | Q-H (exact rule) | Open, not owned (§4) |

**Demonstrated within G-REF** (reported apart from the open steps, as the owner instructed):
- **The value of λ: NO-SELECTION** for every value of LAT-EXP in (i)–(iii), by C-ZERO. No tested principle fixes the energy zero. (iv) is not tested.
- **H-EQ: negative in every Q-P3 branch.**
  - **If no real E exists:** λ = 0 and the residual vanishes identically, so the implied vacuum density is zero: REJECTED-EMPIRICAL. This shows that the equilibrium principle leaves the observed Ω_Λ unexplained. It is not a claim that the framework predicts Λ = 0 overall. C-REL also fails in this branch, since the only source is the uniform λN term.
  - **If E exists:** the mean residual is a conserved preparation constant that can be adjusted (Rf4): REFORMULATION.
  - In both branches, the prediction that relaxation fixes the sign of w + 1 is contradicted by conservation of the mean.
- **H-NULL, H-EP and H-BI: NO-SELECTION.**
- **H-COV's source:** if Q-P3 finds no real E, H-COV's source is the uniform λN term alone, which C-REL rejects.

No route to an imported target value was used. D-IMP was silent on every chain, under reading 2 for R2.

## 2. G-BD: the deep-to-boundary influence bound

**Inputs** (S4 label table):
- H-MEAS: UNDECIDED. Decided sub-branches REJECTED: the uniform law, and product laws above the threshold.
- H-CONE-EM and H-BX: REJECTED (records).
- Q-B2: negative.

**First match.**
- (i) Not VOID.
- (ii) and (iii) No SELECTED, SELECTED-CONDITIONAL or FIXED-UNPREDICTIVE label.
- (iv) H-MEAS is UNDECIDED.

**Headline G-BD: OPEN-STEP + NO-CONSUMER.** The steps are:

| Step | Bears on | Status of the input |
|---|---|---|
| The pushforward (Markov) condition: whether the V×B dynamics with the deep law is Markov in (v, b) on the window, given the lateral echo through deep sites shared by several boundary sites | Near-deterministic product laws below the threshold (S4 B1.2) | Open; not settled by hand |
| Deep-law selection: a physically stated deep-sector temperature, or a correlated non-invariant law | S4 B1.2 and B1.3 | Not on `main`. The hidden-sector temperature on `main` is T_cl under H-count, which is 𝓘2 |
| SUB-CAP | The boundary count K in the product-law threshold | SUBSTATE-1 (#1014); conditional dependency |

**NO-CONSUMER.** Outside the E3-coupled set U*, every clause citing H-BD is UNCONSUMED, CONE-CARRIED or EXCLUDED (H-BD derive record, Part 1; collar restatement a063286f), and no bound was obtained. No result on `main` consumes G-BD.

**Demonstrated within G-BD:**
- **Uniform law:** REJECTED (C-LIN, fraction ≥ ½).
- **Product laws:**
  - The measure-form bound at step 0 requires p_min ≤ (31/K)·ln(1/(1−δ)), independent of H. For δ ≤ ½ this is p_min ≤ 21.5/K, about 1.4 × 10⁻¹²¹ at the GR cut (K ≈ 1.5 × 10¹²²). Laws above the threshold are REJECTED.
  - The threshold assumes a common p across sites. With site-dependent p, it applies to the minimum of min(p_x, 1 − p_x) over the chosen K/31 sites.
- **H-CONE-EM and H-BX:** REJECTED in exact and counting form (CHECKPOINT-S3 §2).

## 3. Findings (§A.31 output, carried from S4)

| Finding | §A.31 class | Meets the frozen test? |
|---|---|---|
| The fork for the site-count term. Under (i), w = k/3, where k is the scaling exponent of the physical energy per site: dust only for k = 0, radiation-like for k = 1, and λ′g only for k = −3. Under (ii), condition U forces λ′g, realizable only within a horizon-scale patch. w = k/3 is the standard scaling algebra and λ′g under U is standard relativistic hydrostatics; their content here is the application to the site-count term and the dependence on the ε calibration | NEW (conditional) | Yes: decided branches of the fork |
| H-EQ: on a fixed site set, conservation fixes the mean equilibrium residual at preparation, so MIX-ROUTE drops out of it and the relaxation-signed prediction fails | NEW (exposes a hidden assumption) | No: the assumption is in the plan's dossier, not on `main` |
| Product-law threshold for measure-form H-BD on the selected update | NEW (a necessary condition for L10) | No: a necessary condition, not a bound with independently fixed thickness |
| N carries no thermal information; the ℤ/qℤ invariants need a non-additive lift | ELABORATING | No |
| The exact rule's mod-q invariants give no real local current | ELABORATING | No |

**Productivity test (§A.31): met, through the fork finding alone.** The other two NEW findings keep their §A.31 classes but do not meet the frozen test's wording. None is a selection: each is a conditional constraint or an exposed assumption.

**Assumption-watch markers.**
- On a fixed site set, the spatially averaged density of a conserved additive source is fixed by preparation; relaxation redistributes it but cannot change the mean. This does not cover local densities, sources exchanging with another component, or LAT-EXP (iv).
- The physical form of any per-site lattice quantity under expansion depends on the time dependence of the ε calibration (w = k/3).

**Departures from the plan's preregistered expectations** (reading 4; the plan is frozen at `7e581335`):
- PLAN §2.3 expected a "non-comoving preferred-frame fluid" under (ii). Under condition U, conservation forces the frame-independent form λ′g within a horizon-scale patch.
- PLAN §2.3 stated dust under (i). Dust holds only for k = 0; in general w = k/3.
- PLAN §2.5 expected H-EQ's best outcome to be "UNDECIDED (MIX-ROUTE)". MIX-ROUTE drops out by conservation, and H-EQ is negative in every Q-P3 branch.
- PLAN §6 expected Q-R2(a) to end UNDECIDED on LAT-EXP, Q-R2(b) to end NO-SELECTION, Q-H to end UNDECIDED on Q-P3, and G-BD to carry NO-CONSUMER. These were met.

## 4. Findings for the owner (§A.47 item 4)

- **Unowned item.** Whether the exact linear rule (SM:294–:296) has a real-valued additive conserved invariant beyond the site count N is needed by Q-H (exact rule) and by H-COV's source for that rule. No active item serves it: Q-P3 (#873 c.7123396974) concerns the rounded rule only. Accountable Issue: #873.
- **LAT-EXP** (the lattice–expansion relation) decides the covariant form of every per-site lattice quantity under expansion. It has no owner (OQ-4 asked; carried as a named open input).

## 5. Stage-S5 checkpoints

**CK-E (dossiers unchanged; E3 guard; no adoption): met.**
- At branch head `47b877a669a5954487a4658d2a9e661065709e8b`, `PLAN.md` is blob `e1279a91098689c10766013a0967c72b19899a03` and `EVIDENCE.md` is blob `9176104ab2197f423f51b456a3cbb15895829eb8`, identical to the frozen commit.
- The commits after `7e581335` add only CHECKPOINT-S2.md, CHECKPOINT-S3.md and CHECKPOINT-S4.md.
- Commit order is linear: S2 `d8a0e52a` → S3 `ed388f2f` → S4 `47b877a6`. So the controls (S3) precede every label (S4) by ancestry (CK-D), and the source confirmations (S2) precede the first use of those sources (CK-C).
- **E3 guard, node by node:**
  - R1–R4: no E3 contact.
  - B1: K is a geometric site count, not a configuration count, and no deep law bounds |C_V × C_B|.
  - B2: U* is not a target.
  - No node is E3-BLOCKED.
- **No adoption.** No checkpoint or this verdict contains adoption text. No label 8–10 was assigned, so nothing is routed to the owner under §A.50 item 6.

**CK-F (off-`main` trace, §A.42 item 8): met for S5. To be rerun before landing.**
- **`main`.** Still `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, read from the repository API at 2026-11-30T17:51:36Z.

| Reference | Used for | Classification |
|---|---|---|
| G3 at 31c181ff | The R-B open step; Rf1–Rf5 and P3; the 𝓘 list | Provenance. Each is restated in PLAN §3 and §4 |
| MIX-PHYS at 13929ede | AW-3 framing | Provenance. H-EQ rests on SM:122 and Sub:407 on `main` |
| SUBSTATE-1 PLAN at 778aff64; SUBSTATE-1 approval at 3c1cc1be | Ownership split; SUB-CAP | Provenance. SUB-CAP is a named conditional input only |
| G3-HCOUNT at 95a02691; G3-OFFDS at 9b84dbe9 | Scheduling no duplicate; the H-BI merge | Provenance |
| #1169, #873, #914, #1245 comments; PR #1685 c.7285906526 | Authority, restrictions, acceptance | Provenance of authority, quoted with author and time (CHECKPOINT-S2) |
| F07 and BvB86 | C-REL | Literature [O] at the confirmed levels (CHECKPOINT-S2) |
| The checkpoint commits d8a0e52a, ed388f2f, 47b877a6 and this file, on `research/grav-phys-873-20261130` | The unit's own result | Support off `main` until the unit lands. The landing must carry them (§A.42 item 2; §A.46) |

- Every derivation in S4 rests on `main` sources: SM:122, SM:294–:296, Main:298, Main:426, GR:58, GR:128, GR:130, Sub:407, and the H-BD derive record.
- No label rests on content held only off `main`, apart from the unit's own records, which must land with it.
