# GRAV-PHYS evidence review (rev0)

## 0. Pin and method

- **Pin.** D = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Line numbers are at D.
- **Changes since G3's pin.** No line of `papers/` or `book/` changed between G3's pin `c5f36e50` and D.
- **Method.**
  - Read-only `git show` and `git grep` at D, at 31c181ff (G3) and at 13929ede (MIX-PHYS).
  - `gh api` GET on #873, #1245 and #914.
  - One GET of PR #1663 comment 7281182338, the G3 plan review record. This is a scope deviation, disclosed here.
  - No computation.

## 1. Authority records

| Record | Author, time | Use |
|---|---|---|
| #873 c.7285204073 | `amaybaum`, 2026-11-30T16:46:25Z | Planning authorization and scope (quoted in PLAN §0) |
| #914 c.7282543616 | `amaybaum`, 2026-11-30T15:10:01Z (instruction 15:08:10Z) | GRAV-PHYS queued; E3-ADM closed under decision N |
| #873 c.7282169876 | `amaybaum`, 2026-11-30T14:56:23Z | G3 accepted at 31c181ff; "does not establish that an OI-native gravitational coupling is impossible"; I18 deviation approved |
| #1245 c.7276768866 | `amaybaum`, 2026-11-30T11:15:23Z | Decision N |
| #914 c.7284538982 | `amaybaum`, 2026-11-30T16:21:38Z | MIX-PHYS accepted at 13929ede; "No further diffusivity investigation is authorized." |
| #914 c.7283685716 | `amaybaum`, 2026-11-30T15:50:36Z | Eight-lane cap |
| #1169 c.7044998279 | as quoted in G3 EVIDENCE §3 | "No new gravitational-mechanism unit is authorized." Not read directly; current standing undetermined (OQ-1) |

## 2. Items on `main` (support)

| # | Item | Source at D | Layer | Use |
|---|---|---|---|---|
| S1 | Common shift invisible to transition probabilities | `shift_modsq`, `phase_families_shift'` (OIBridge) | [K] | G-REF premise; not a gravity theorem (GR:581) |
| S2 | Two completions differing by ρ_C g share all OI data; native map, reference and vacuum response open | GR:342, :354, :358, :581 | [P-main], [stmt] | Defines G-REF |
| S3 | Jacobson implication conditional; Λ free | SM:160; GR:98, :162 | [P-main], conditional | C-NULL context |
| S4 | Only trivial (λN) additive conserved quantities in 47 tested classes of the rounded rule | `drafts/g3-w1-20261120/RESULT.md` | [EC] over green controls; [P-rec]; no independent review at its commit | Named input to Q-R2; not a premise of an established claim |
| S5 | Exact linear rule conserves E and Q_B over ℤ/qℤ; not shell-ergodic | SM:294–:296 | [P-main] | Q-R2: E is not real-valued |
| S6 | ρ_s = ρ_crit at every H | GR:422–:432 | [EA] | C-FRW |
| S7 | Cone lemma (a), H-BD posited (:122), linear criterion (:128), collar-form corollary | GR:112–:132 | [P-main]; cone step [K] | Defines G-BD; C-LIN |
| S8 | H-BD derive: Part 1 (non-E3 consumers collar-carried; U* E3-coupled), Part 2 W-FAILS in φ_sel, W0, K1–K8; L10, other cuts, q > 2 open | `h-bd-derive-1245-20261130/` REPORT, PRESERVATION | [P-rec], preserved under §A.46 item 8, model-reviewed | G-BD open list; K1, K7 |
| S9 | Collar restatement of the non-E3 clauses | a063286f, merged in 73341899 | Manuscript | Consumer statement |
| S10 | Graph cone vs emergent wave speed 1/√3; which is physical c not derived | Main:426 | [P-main] | H-CONE-EM |
| S11 | Area law in the uniform class under H-µ(φ,Θ), assumed not adopted | SM:122, :124 | [P-main], conditional | H-EQ (AW-3 facts) |
| S12 | Low-entropy branch is an input; ρ_s = ρ_crit an identity | Sub:407 | [stmt] | H-EQ |
| S13 | Newtonian limit at framework's G is consistency only | GR:699 | [P-main] | Preserved result |
| S14 | Laboratory superposition completions (a)–(c) open | GR:352 | [stmt] | H-BI preserved |
| S15 | Main update u′ = Σu_z + v, v′ = u | Main:298 | [stmt] | K7 |
| S16 | E3 status: unjustified posit; no reading privileged | #1245 c.7276768866; Sub:82; Main:226, :714 | owner record, [stmt] | G-E3 |

## 3. What G3 and H-BD left open (restated, not re-analysed)

- **G3** (31c181ff, accepted).
  - Headline: NOT-FORMULABLE-WITHOUT-IMPORT for R-A to R-F under both E3 readings.
  - R-B is UNDECIDED. Its open steps are a nontrivial conserved local real E for the published rule outside the tested classes, and the covariant form of its λN freedom.
  - The energy-zero assumption-watch marker: a reference through a native conserved energy needs a selection of the zero beyond conservation, which is a posit judged under §A.29.
  - The I18 checkpoint was unmet in form, and the owner approved a substitute.
- **H-BD.** See S8: GAP for counting-measure H-BD, conditional on the E3 cardinality reading. L10 is open.
- **MIX-PHYS AW-3** (13929ede, accepted). E8's area-law input to the Jacobson chain is stated for a posited uniform class. Applying it to a low-entropy history needs a route, axis-T or noise. Which route gravity needs is not determined.

## 4. Off-`main` references (§A.42 item 8)

| Reference | Content the plan uses | Classification |
|---|---|---|
| G3 REPORT and EVIDENCE at 31c181ff (research/g3-scope-873-20261130; not an ancestor of D) | R-B open step; λN energy-zero argument; 𝓘1–𝓘5 categories; route list (not re-analysed) | Provenance. Each used element is restated in PLAN with its own support: C-ZERO is a two-line identity in PLAN §4, the 𝓘 list is restated, and S4 and S5 are on `main`. OQ-2 asks whether to land G3 |
| PR #1663 c.7281182338 | G3 plan review status | Provenance of model review |
| MIX-PHYS REPORT at 13929ede (not on `main`) | AW-3 framing | Provenance; the facts used are S11 and S12 on `main` |
| #873, #914, #1245 comments in §1 | Authority, restrictions, decision N | Provenance of authority, quoted with author and time |
| #1169 c.7044998279 | Restriction | Provenance; standing undetermined (OQ-1) |
| SUBSTATE-1 (#1014) | Its outcome, as the open input SUB-CAP | Not used as support; any verdict that depends on it is SELECTED-CONDITIONAL or UNDECIDED |

No claim in the plan rests on content held only off `main`. To be re-run at CK-8.

## 5. Literature (used for controls and motivation; [O], not adopted)

| Key | Record | Level |
|---|---|---|
| J95 | Jacobson, PRL 75, 1260 (1995), gr-qc/9504004 | Abstract; null-flux drop is [EA] (C-NULL) |
| F07 | Fulling et al., PRD 76, 025004 (2007), hep-th/0702091 | Source text, as confirmed in G3 §1 (provenance); to be reconfirmed at CK-3 |
| EvEMU11 | Ellis, van Elst, Murugan, Uzan, CQG 28, 225007 (2011), arXiv:1008.1196 | Background; H-NULL comparison |
| ADGS04 | Ahmed, Dodelson, Greene, Sorkin, PRD 69, 103523 (2004) | Background; H-GROW, not tested |
| W89 | Weinberg, RMP 61, 1 (1989) | Background; hypotheses to be confirmed from source before any use |

Literature at background level supports no classification (rule carried from G3 I17).

## 6. Implications for the plan (inputs, not conclusions)

- **N1. Beyond conservation.** Conservation plus additivity cannot fix λ (C-ZERO), so every G-REF principle must add a non-conservation property. H-COV is kept as a test of whether covariance does that.
- **N2. Null-flux principles.** A principle that acts only through null fluxes reproduces J95's free Λ (C-NULL). H-BI must state a non-null element, or it lands at NO-SELECTION.
- **N3. The equivalence principle and the vacuum.** It fixes ρ + p, not ρ, for a Lorentz-invariant vacuum (C-EP). Its only possible content in OI is the lattice frame (S10).
- **N4. Counting form.** A counting-measure thin layer fails in φ_sel (S8 Part 2). G-BD candidates must be in measure or coarse-grained form, and the measure must be physically selected, not chosen (C-DIRAC, C-TUNE).
- **N5. The G-BD consumer.** Outside U*, no consumer of G-BD exists on `main` (S8, S9). This is the basis of NO-CONSUMER.
- **N6. Exact linear rule.** Its conserved quadratic E takes values in ℤ/qℤ (S5). A real-valued E needs the rounded rule (S4: none found in the tested classes) or an L0 change.

## 7. Not determined

- Whether #1169's ban still applies to new gravitational units.
- SUBSTATE-1's status and outputs.
- Whether PR #1663 will land.
- Whether F07's source text has been re-read since G3.
