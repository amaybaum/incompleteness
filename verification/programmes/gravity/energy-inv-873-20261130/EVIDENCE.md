# ENERGY-INV evidence review (rev1)

## 0. Pin and method

- **Pin.** D = `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`, read from the repository API on 2026-11-30.
- **Revision.** rev1 accompanies PLAN rev1, after the independent plan review of rev0 at `24f48bee44dc58d95a67523b45ff7ed9e8d89172` (draft PR #1688; verdict REVISE). It changes S2, S5 and S9, and §6 N4 and N5.
- **Method.**
  - Read-only `git show` at D, at `17cef481` (GRAV-PHYS) and at `074cb7db` (SUBSTATE-1).
  - `gh api` GET on #873 c.7287260174, #873 c.7123396974, #1169 c.7044998279 and #1245 c.7276768866.
  - No computation.
- **Layers.** [P-main]: a paper statement on `main`. [stmt]: a statement or definition on `main`. [P-rec]: a research record on `main`, with its own stated verification status. [EC]: exact computation in a record on `main`. [O]: external literature, not yet read first-hand by this unit.

## 1. Authority and restriction records

| Record | Author, time | Use |
|---|---|---|
| #873 c.7287260174 | `amaybaum`, 2026-11-30T18:03:09Z | Planning authorization for ENERGY-INV; the scope restatement; E3 closed under decision N; H-GROW excluded; the general #1169 restriction in force |
| #873 c.7123396974 | `amaybaum`, 2026-11-24T05:55:03Z | Q-P3: the rounded rule, paper-only planning; "does not lift the prohibition on new gravitational-mechanism units (#1169 c.7044998279) for any execution" |
| #1169 c.7044998279 | `amaybaum`, 2026-11-20T16:37:21Z | "No new gravitational-mechanism unit is authorized." |
| #1245 c.7276768866 | `amaybaum`, 2026-11-30T11:15:23Z | Decision N: "E3 remains a named, unjustified posit, not an established consequence of OI." "No count, entropy or admissibility reading is privileged." |

## 2. Items on `main` (support)

| # | Item | Source at D | Layer | Use |
|---|---|---|---|---|
| S1 | The exact rule F(u, v) = (v, Av − u); E, Q_B and P_C conserved over ℤ/qℤ for symmetric translation-invariant A; the order bound and the shell splitting at prime q, p ∤ L | SM:296 | [P-main] | §2.1; T1; C-MOD |
| S2 | "conserves E below only modulo q"; the rounded rule has no nonconstant polynomial invariant of degree ≤ 2 in the computed instances | SM:292 (the instances are detailed at SM:294) | [P-main] | T1; OQ-7 |
| S3 | The exact update is modular-linear; the floor of the rounded rule is a different operation | SM:298 | [P-main] | The boundary with Q-P3 |
| S4 | Ledger items (vii) linearity, (x) nearest-neighbour range, (xiii) second-order form | Main:738 | [stmt] | §2.1 |
| S5 | The q = 2 update u′ = Σ u_z + v, v′ = u. Here (u, v) = (x(t), x(t−1)), the reverse of SM:296's ordering; the rule is the same mod 2 | Main:298 | [stmt] | Class P at q = 2 |
| S6 | For a linear update, the dependence graph is the same on every state class | Main:370 | [P-main] | Context for §2.2 (tori and Lemma P) |
| S7 | The counting step with shell energy E and β = s_H′(E) | GR:58 | [P-main], under H-count | Goal link; T4b |
| S8 | Commuting quadratic invariants of the exact rule; mixing open | Sub:135 | [P-main] | T1 context |
| S9 | d = 1, α² ≡ 1: the movers are transported rigidly. The record's convention is F(u, v) = (αSu − v, u) (:66), the reverse of SM:296's, so its directions a′_z = αa_{z−1}, b′_z = αb_{z+1} become a′_z = αa_{z+1}, b′_z = αb_{z−1} in SM's convention (PLAN C-POS-1); their densities are additive real conserved quantities of range 2; the d ≥ 2 analogue "not determined"; Kari–Taati 2015 Theorems 41–42 as read by that record | `verification/audits/foundations/r1-inf-20261119/RESULT.md`, Prop. 6 (:212–:245) | [P-rec], writer's record; delta review required per its status line | C-POS-1; T4b context |
| S10 | d = 1, α = 1: the d'Alembert movers; N_L and N_R; the integer identity 2E = N_L + N_R at q = 2; E as an integer not conserved at d = 1, q = 3 and at d = 2, 3, q = 2; counts by window; "Whether that class has any real additive conserved quantity was not probed" for d = 3 | `verification/programmes/gravity/drafts/g3-hom-20261119/RESULT.md` §1.2 (:80–:150) and `checks/local_conservation_probe.py` | [P-rec], WIP, reviewed ACCEPT WITH NITS; [EC] | C-POS-1, C-NEG-1, C-LIFT, C-T4-1, C-T4-2; OQ-7 |
| S11 | The q = 2 d'Alembert converse (Lemma 1) | `verification/audits/physical-realization/ct3-r2b-q2-period-and-cycles.md` (:32) | [P-rec] | C-POS-1 background |
| S12 | Monomial-count step: no F̂^k-invariant rank-one submodule for prime q, α a unit and d ≥ 2 (Proposition 4.1, Corollary 1.2) | `verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/REPORT.md` Node 4; status in `PRESERVATION.md` §3 | [P-rec], preserved; partially verified, model-reviewed only | D2, re-derived independently (§A.46 item 7); C-D2 |
| S13 | Only λN among the 47 rounded classes | `verification/programmes/gravity/drafts/g3-w1-20261120/RESULT.md` | [EC] over green controls; [P-rec], WIP | Not redone (Q-P3 boundary); its d = 3 trivial-space amendment informs D1 |
| S14 | The choice of constraint set in the d = 1 generalized Gibbs family | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/EVIDENCE.md` (:58–:70) | [P-rec] | T4b uniqueness clause |

**Corpus search (§A.19).** Phrases searched across `papers/`, `book/` and `verification/`: "additive conserved", "conserved additive", "real additive", "conservation law", "number-conserving", Hattori, Takesue, Pivato, cenv. Beyond S1–S14 the hits are:
- the hydrodynamics programme (a hexagonal lattice gas, a different rule; not used);
- OBS-EMERGE reports restating G3-W1 (not used).

No record on `main` decides real additive invariants of the exact rule for d ≥ 2. S10 states that d = 3 was not probed, and S9 that d ≥ 2 is "not determined". The gap GRAV-PHYS reported is therefore confirmed at D.

## 3. Open inputs and interfaces

| Input | Owner or status | Bearing |
|---|---|---|
| Q-P3 (rounded rule) | #873 c.7123396974, planning-only | Interface only (PLAN §8) |
| AW-E (SUBSTATE-1 marker) | Unreviewed, branch head `074cb7db` | T4e, report-only |
| C-REL (GRAV-PHYS's criterion) | Restated in PLAN T4a as a substratum-side precondition | T4a |
| Independent verification of S12 | Not on `main` | Replaced here by an independent re-derivation at CK-C |

## 4. Off-`main` references (§A.42 item 8)

| Reference | Content used | Classification |
|---|---|---|
| GRAV-PHYS at `17cef481` (branch `research/grav-phys-873-20261130`; CHECKPOINT-S4.md R2.0, R3; VERDICT-S5.md §4) | The §A.47 item 4 gap; the lift observation; C-REL | Provenance. The gap is confirmed at D by the §2 search. The lift observation is restated with support S1 and is hand-checked at S4. C-REL is restated as T4a's definition |
| SUBSTATE-1 at `074cb7db` (CK-4.md §6, RESULT.md) | AW-E | Provenance; unreviewed; report-only under T4e; no label rests on it |
| Owner and restriction comments (§1) | Authority, scope, exclusions | Provenance of authority, quoted with author and time |
| The owner's earlier message restated in #873 c.7287260174 | Scope wording | Not readable as a record; the restatement is used (OQ-1) |

No plan statement rests on content held only off `main`. To be rerun at CK-G.

## 5. Literature ([O], not adopted; each read first-hand at CK-C before use)

| Key | Record | Planned use |
|---|---|---|
| HT91 | T. Hattori, S. Takesue, Physica D 49, 295 (1991) | D1: additive conserved quantities and their local currents in lattice maps; T3 |
| P02 | M. Pivato, "Conservation laws in cellular automata", Nonlinearity 15, 1781 (2002) | D1, real-valued against group-valued conservation laws; T1 |
| KT15 | J. Kari, S. Taati, J. Stat. Phys. 160, 1198 (2015), arXiv:1311.2319 | T4b: conservation laws and invariance of Gibbs measures (as cited in S9) |
| FKT11 | E. Formenti, J. Kari, S. Taati, "On the hierarchy of conservation laws in a cellular automaton", Natural Computing 10 (2011) | D1 and T3 in d ≥ 2 |
| T87 | S. Takesue, "Reversible cellular automata and statistical mechanics", PRL 59, 2499 (1987) | T4b background for second-order reversible rules |

Bibliographic details are to be confirmed at CK-C. A source that cannot be read is not used, and the step that needed it is labelled UNDECIDED.

## 6. Implications for the plan (inputs, not conclusions)

- **N1.** d = 1 with α² ≡ 1 is a known positive within the rule family (S9, S10). It calibrates both the method (C-POS-1, C-D2) and T4 (C-T4-1, C-T4-2).
- **N2.** The algebraic step that D2 needs exists on `main` (S12), but it is model-reviewed only. ENERGY-INV must re-derive it and may not cite it as established.
- **N3.** The trivial space in d ≥ 2 needed an amendment in G3-W1 (S13). D1 and E1 construct it explicitly.
- **N4.** Small L gives wrap-around artefacts (S10 reports an L-dependent count at w = 4). PLAN therefore defines conservation on every torus (Lemma P), so wrap-around can only add spurious E1 solutions, which go to CANDIDATE.
- **N5.** OQ-7: S10 records an exception to S2's "only modulo q" at d = 1, q = 2, α = 1. It is real but narrow, and SM's conclusion that no real positive-definite energy is supplied is unaffected.

## 7. Not determined

- Which of lanes 6 and 8 carries ENERGY-INV.
- Whether S9's required delta review has been completed.
- The current status of SUBSTATE-1's result review.
