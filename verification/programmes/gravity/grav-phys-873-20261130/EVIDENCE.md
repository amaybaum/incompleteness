# GRAV-PHYS evidence review (rev2)

## 0. Pin and method

- **Pin.** D = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. No line of `papers/` or `book/` changed between `c5f36e50` and D.
- **Revision.** rev1 accompanies PLAN rev1, after the review of rev0 at `930963d8acc5db251a1d51cb3b5e697492f55fa3`. It adds SUBSTATE-1, Q-P3, G3-HCOUNT and the #1169 records, corrects the citations under N2–N4 and N6, and reruns §4.
- **Revision.** rev2 accompanies PLAN rev2, after the delta review of rev1 at `c5ed179a57111f16783c3a9dfefe220f7d26212e`. It changes the §1 #1169 records (N3), S14 (R2), the G3-HCOUNT row of §4 (N5) and §6 N2 (R1). It adds the owner decision #873 c.7285834372 to §1.
- **Method.**
  - Read-only `git show` at D, 31c181ff, 13929ede, 778aff64 and 95a02691.
  - `gh api` GET on #873, #914 and #1245.
  - In rev0, one GET of PR #1663 c.7281182338, disclosed.
  - No computation.

## 1. Authority and restriction records

| Record | Author, time | Use |
|---|---|---|
| #873 c.7285204073 | `amaybaum`, 2026-11-30T16:46:25Z | Planning authorization |
| #873 c.7285834372 | `amaybaum`, 2026-11-30T17:10:25Z | Owner decision on the rev1 corrections: central objective; R1–R3 approved; scoped #1169 lift for GRAV-PHYS only, conditional on independent acceptance of rev2, authorizing no execution |
| #914 c.7282543616 | `amaybaum`, 15:10:01Z (instruction 15:08:10Z) | GRAV-PHYS queued; E3-ADM closed |
| #873 c.7282169876 | `amaybaum`, 14:56:23Z | G3 accepted at 31c181ff |
| #1245 c.7276768866 | `amaybaum`, 11:15:23Z | Decision N |
| #914 c.7284538982 | `amaybaum`, 16:21:38Z | MIX-PHYS accepted; "No further diffusivity investigation is authorized." |
| #873 c.7123396974 | `amaybaum`, 2026-11-24T05:55:03Z | Q-P3/W1-0 planning-only; "does not lift the prohibition on new gravitational-mechanism units (#1169 c.7044998279) for any execution"; G3-HCOUNT final at `95a02691` |
| #1169 c.7044998279 | `amaybaum`, 2026-11-20T16:37:21Z | The ban |
| #1169 c.7076731666 | `amaybaum`, 2026-11-22T08:46:51Z | Lift for G3-OFFDS only |
| #1169 c.7078857457, c.7079945577 | `amaybaum`, 2026-11-22T12:04:30Z and 13:37:40Z | Named gravity units authorized, without a general lift |
| #873 c.7280724333 | `amaybaum`, 2026-11-30T14:01:45Z | Lift for G3 only |

The four #1169 records are as reported by the independent plan and delta reviews; #1169 is outside this writer's GET scope. For GRAV-PHYS the ban is lifted by #873 c.7285834372, for GRAV-PHYS only and conditional on independent acceptance of rev2. The general restriction stands.

## 2. Items on `main` (support)

| # | Item | Source at D | Layer | Use |
|---|---|---|---|---|
| S1 | Common shift invisible | `shift_modsq`, `phase_families_shift'` | [K] | G-REF |
| S2 | Completions differing by ρ_C g; native map, reference and vacuum response open | GR:342, :354, :358, :581 | [P-main], [stmt] | G-REF |
| S3 | Conditional Jacobson; Λ free | SM:160; GR:98, :162 | [P-main] | C-NULL |
| S4 | Only λN in 47 classes of the rounded rule | `drafts/g3-w1-20261120/RESULT.md` | [EC] over green controls; [P-rec]; independent reproduction on PR #1452 (#873 c.7036602074) is provenance | Named input; not a premise of an established claim |
| S5 | E, Q_B, P_C conserved over ℤ/qℤ; not shell-ergodic | SM:294–:296 | [P-main] | C-ZERO; Q-R2 |
| S6 | ρ_s = ρ_crit at every H | GR:422–:432 | [EA] | Planted D-IMP chain |
| S7 | Cone lemma; H-BD (:122); linear criterion (:128); collar corollary | GR:112–:132 | [P-main]; cone step [K] | G-BD; C-LIN; H-MEAS |
| S8 | H-BD derive: Part 1 labels UNCONSUMED / CONE-CARRIED / EXCLUDED except U*; Part 2 W-FAILS; R-tri; K1–K8; L10, other cuts, q > 2 open | `h-bd-derive-1245-20261130/` | [P-rec], preserved (§A.46 item 8), model-reviewed | G-BD; §2.1 |
| S9 | Collar restatement | a063286f (merge 73341899) | Manuscript | Consumer statement |
| S10 | Graph cone vs wave speed 1/√3; c not derived | Main:426 | [P-main] | H-CONE-EM record |
| S11 | Uniform class under H-µ(φ,Θ), assumed | SM:122, :124 | [P-main], conditional | H-EQ |
| S12 | "low-entropy or product boundary condition" | Sub:407 | [stmt] | H-EQ |
| S13 | Weak-field results are consistency-level | GR:699–:701 | [P-main] | Preserved |
| S14 | Hidden mixing time of order the Hubble time (C2 example; a posited input) | GR:48 | [stmt] | H-MEAS consistency check (§A.23), not a falsifier |
| S15 | Shell energy in H-count's counting derivative | GR:58 | [P-main], under H-count | Q-H |
| S16 | E3 a theoretical input | Sub:82; decision N | [stmt]; owner record | G-E3 |
| S17 | Representability universal | Main:16–:18, :562–:566 | Main theorem | C-UNIV, Rf5 |
| S18 | Main update | Main:298 | [stmt] | K7 |
| S19 | G3-HOM: missing off-de-Sitter functional, temperature, exchange law | `drafts/g3-hom-20261119/RESULT.md` | [P-rec], WIP | Not repeated |

## 3. Open inputs named in the plan

| Input | Owner or status | Bearing |
|---|---|---|
| Q-P3 (native real additive E) | #873 c.7123396974: planning-only lane | Q-R2, Q-H |
| LAT-EXP (lattice–expansion relation) | Not on `main`; ownership asked (OQ-4) | Q-R2 fork |
| MIX-ROUTE (route to the uniform class) | Axis-T branch is diffusivity, not authorized | H-EQ |
| SUB-CAP | SUBSTATE-1 (#1014) | H-MEAS where capacity enters |

## 4. Off-`main` references (§A.42 item 8), rerun

| Reference | Content used | Classification |
|---|---|---|
| G3 REPORT and EVIDENCE at 31c181ff | R-B open step; energy-zero argument; criteria R1–R5 and P3; 𝓘1–𝓘5 | Provenance. Each is restated in PLAN (§1, Rf1–Rf5 and P3 in §3, C-ZERO and D-IMP in §4) with its own support or as a definition. No "E4" citation remains: C-UNIV cites S17 |
| PR #1663 c.7281182338 | G3 plan review status | Provenance |
| MIX-PHYS at 13929ede | AW-3 framing | Provenance; the facts are S11 and S12; MIX-ROUTE is a named input only |
| SUBSTATE-1 PLAN at 778aff64 | Ownership split (H-count energy clause, ε calibration) | Provenance of coordination; no claim rests on it |
| G3-HCOUNT NOTE at 95a02691 | (a1) open; (a2) refuted on a stated class (:37) | Provenance; used only to schedule no duplicate and to scope Q-H |
| G3-OFFDS at 9b84dbe9 | Misner–Sharp fixes no w or Λ | Provenance; used only for the H-BI merge |
| #1169 records (§1) | Ban and lifts | Provenance of restriction |
| PR #1452 reproduction of E10 | Review status | Provenance |
| Owner comments in §1 | Authority, decisions | Provenance of authority, quoted with author and time |

No plan statement rests on content held only off `main`. To be rerun at CK-F.

## 5. Literature ([O], not adopted)

| Key | Record | Level and use |
|---|---|---|
| J95 | Jacobson, PRL 75, 1260 (1995), gr-qc/9504004 | Abstract; C-NULL is exact algebra |
| F07 | Fulling et al., PRD 76, 025004 (2007), hep-th/0702091 | Passive mass, source text per G3 §1 (provenance); reconfirm at CK-C |
| BvB86 | D. F. Bartlett, D. van Buren, PRL 57, 21 (1986) | Background: active vs passive mass from lunar ranging; no classification rests on it until confirmed at CK-C |
| EvEMU11 | Ellis, van Elst, Murugan, Uzan, CQG 28, 225007 (2011), arXiv:1008.1196 | Background; H-NULL |
| ADGS04 | Ahmed, Dodelson, Greene, Sorkin, PRD 69, 103523 (2004) | Background; H-GROW, not tested |

## 6. Implications (inputs, not conclusions)

- **N1. Beyond conservation and additivity.** The reference is a choice in the span {E, Q_B, P_C, N} and the scale μ (C-ZERO). Conservation and additivity cannot make it.
- **N2. The fork.** Continuity ties the covariant form of λN to the lattice–expansion relation (LAT-EXP):
  - a comoving lattice (i) gives dust;
  - a fixed-ε lattice (ii) gives a non-comoving preferred-frame fluid;
  - λ′g needs (iii), a site density not identified with a fluid stress, or (iv), site creation.
- **N3. Equivalence principle.** Under λg shifts it fixes nothing (C-EP). Its content appears only in the dust branch, as ρ + p ≠ 0.
- **N4. Measure-form H-BD.** It needs invariance, or a bound uniform over pushforwards. The invariant uniform law is already excluded by GR:128.
- **N5. G-BD consumer.** Outside U*, no consumer exists (S8, S9).
- **N6. H-EQ.** It needs a departure per site of about 10⁻¹²², and its route is MIX-ROUTE.

## 7. Not determined

- Who owns LAT-EXP.
- The current outputs of SUBSTATE-1.
- Whether PR #1663 will land.
- Whether F07 and BvB86 have been read in source since G3.
