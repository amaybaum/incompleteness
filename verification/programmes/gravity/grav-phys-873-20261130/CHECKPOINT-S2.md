# GRAV-PHYS (#873, #1245): stage S2 checkpoint (CK-A, CK-B, CK-C)

## Header

- **Unit.** GRAV-PHYS, executing under the frozen plan. Writer: Claude (designated). The unit is paper-only.
- **Frozen plan.** Commit `7e581335b93eb2a964f0b96b523cfa94b9719e98`. Its parent is rev1 `c5ed179a57111f16783c3a9dfefe220f7d26212e`, and its merge base with D is D.
  - `PLAN.md`: SHA-256 `96162bd0845a0ba3a6acd8e93e48bef9c190bec7e5d85657e53eda1410408621`, blob `e1279a91098689c10766013a0967c72b19899a03`.
  - `EVIDENCE.md`: SHA-256 `635d2be9dc94f394db985c7225d0be19843ce80fd445a56b8a8fb4c68f79da05`, blob `9176104ab2197f423f51b456a3cbb15895829eb8`.
- **Scope of this file.** It covers stage S1 (CK-A) and stage S2 (CK-B and CK-C) only. It contains no control result, hypothesis label or verdict. Stage S3 (controls and D-IMP) has not started.

## CK-A (S1): authority — met

- **Execution approval.** Owner `amaybaum`, #914 c.7286622061 (2026-11-30T17:38:24Z), quoted:
  - "Confirmed. Approve execution of all six investigations at the independently accepted commits."
  - Lane table row: "6 | GRAV-PHYS | 7e581335".
  - "Accept all remaining owner-question defaults specified in the plans."
  - "The other five units remain paper-only." (SUBSTATE-1 is the unit named as exempt.)
  - "GRAV-PHYS: Carry SUBSTATE-1's boundary-capacity result as an explicit conditional dependency. The scoped #1169 lift is confirmed."
  - "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."
  - "Every new hypothesis remains provisional."
  - "Commit required checkpoints before proceeding to subsequent stages."
- **Independent acceptance of rev2.** PR #1685 c.7285906526 (posted under `amaybaum`, 2026-11-30T17:13:06Z), quoted:
  - "Plan rev2 at `7e581335b93eb2a964f0b96b523cfa94b9719e98` was accepted by the independent non-author plan reviewer: ACCEPT-WITH-NITS".
  - "this acceptance brings the scoped #1169 lift into effect for GRAV-PHYS only".
  - The record leaves one optional nit in place: label 6 does not name the case where different input values fix the output differently, and that case falls through to label 11 (UNDECIDED).
- **Scoped lift.** Owner `amaybaum`, #873 c.7285834372 (2026-11-30T17:10:25Z), quoted:
  - "Approve a scoped lift of the #1169 restriction for GRAV-PHYS only, conditional on independent acceptance of rev2."
  - "This lift does not authorize execution yet, reopen E3, adopt any physical premise or remove the general restriction on other gravitational-mechanism investigations."
  - Its condition is met by the acceptance above. Execution is authorized by #914 c.7286622061.
- **Lane.** Lane 6 of the eight-lane cap (#914 c.7286622061).
- **Owner-question defaults, as applied.**
  - OQ-1: resolved by the lift.
  - OQ-3: paper-only. The existence of a native E stays with Q-P3.
  - OQ-4: SUB-CAP and LAT-EXP are carried as named open inputs. SUB-CAP is SUBSTATE-1's boundary-capacity result, carried as an explicit conditional dependency, as the owner instructed.
  - OQ-5: Q-R2 and Q-H are labelled separately for the rounded rule and the exact rule.
  - OQ-7: home `verification/programmes/gravity/grav-phys-873-20261130/` on `research/grav-phys-873-20261130`.
  - OQ-2 and OQ-6 state no default. The plan's own text applies:
    - G3's records remain provenance through the restatement in PLAN §3 and §4 (EVIDENCE §4).
    - H-GROW is "Not tested" (PLAN §2.1).
- **Named conditions on every verdict.** Decision N (#1245 c.7276768866); E3-VOL is not reopened.

## CK-B (S2): re-pin — met, no cited line changed

- **`main` at check time.** `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, read from the repository API at 2026-11-30T17:39:33Z. This equals D. The re-pin clause therefore triggers no amendment and no re-review.
- **SHA-256 at D, cited manuscripts.**
  - `papers/GR.md`: `b7aa7ca6dabb444296eb9e2c3de75e8ab690512c0335550812dce8c5ca742c25`
  - `papers/SM.md`: `7aaf7fc2b14d85ff0bacc910f8e82923b847e0a224e5918a575fee78fa1f3126`
  - `papers/Main.md`: `2b6fd8f67a964ee1abd20a5431b3e1eb25eb66d021b6894cbb4bf14ee1cab3ae`
  - `papers/Substratum.md`: `6c137e7c052b6e5e3290d9e20b1eb5dc233274710f2c9bedc52893760271f711`
- **SHA-256 at D, cited records.** The first two match the values recorded at G3's pin.
  - `verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`: `e89534819affd01cf157e793f54a3afdf47278f874268bf750ef8ad10ffd85b0`
  - `verification/programmes/gravity/drafts/g3-w1-20261120/RESULT.md`: `222bfcde20d16e0b427ec0bebce9c1d15aae6ba62f93d653447980d8903e2cfc` (":35 Decision (ii) met for 47 of 47 rounded classes")
  - `verification/programmes/gravity/drafts/g3-hom-20261119/RESULT.md`: `d3b2241c450021c14b23b89b83ed55989a4cb1fbb2e5227c401b6c428c784ba3`
- **Kernel names at D.**
  - `shift_modsq`: `OIBridge/BohrFrequency.lean:235`.
  - `phase_families_shift'`: `OIBridge/AntiunitaryInvariance.lean:285`.
- **Cited lines resolved at D.** Every line resolves to the content the plan attributes to it:

| Site | Opening at D |
|---|---|
| GR:48 | (C2) slow-bath example, hidden mixing time of order the Hubble time |
| GR:58 | Classical horizon temperature as a counting derivative, under H-count |
| GR:98 | Jacobson relation; η = σ/ε², ε² = A/N_modes |
| GR:112, :122, :126, :128, :132 | Boundary-only dependence lemma; H-BD (posited); proof of (b); linear criterion and φ_0 example; deep-sector cardinality corollary |
| GR:162 | Independent necessity statement |
| GR:342, :352, :354, :358 | Pre-trace-out coupling; laboratory superposition completions; descriptive distinction, decoupling conditional; classical vacuum energy scale |
| GR:422–:432 | Boundary-density normalization |
| GR:575, :581 | Higgs potential; reconstruction-gauge form |
| GR:699, :701 | Weak-field gravity at the fixed G; "weak-field, consistency-level results" |
| SM:122, :124 | Area-law lemma (uniform class, H-µ(φ,Θ)); its proof |
| SM:160 | Lattice corrections to Einstein's equations (conditional) |
| SM:294, :296 | Exact linear rule not shell-ergodic; cycle-structure remark with E, Q_B, P_C |
| Main:16–:18 | S ⇔ D ⇔ Q_fb; exactness of the representation |
| Main:298 | Update u′ = Σ u_z + v, v′ = u |
| Main:370 | Coupling-graph causal cone |
| Main:426 | Graph cone against wave speed 1/√3 |
| Main:562–:566 | Equivalence theorem, proof and remark |
| Sub:82 | (E3) finite boundary entropy, a theoretical input |
| Sub:407 | Layered cascade; "low-entropy or product boundary condition" |

- **Changed cited lines.** None.

## CK-C (S2): source confirmations — met

These confirmations are committed in this file, before stage S3, which is the first stage to use them (C-REL, C-NULL and the H-NULL comparison).

| Key | Source read | Level | Result | Effect on the plan |
|---|---|---|---|---|
| F07 | Fulling, Milton, Parashar, Romeo, Shajesh, Wagner, "How Does Casimir Energy Fall?", arXiv:hep-th/0702091v2; Phys. Rev. D 76, 025004 (2007) | Full text | See "F07 detail" below | Confirms C-REL in its passive form, as PLAN §4 states it. F07 does not establish active sourcing by Casimir energy. The clean D-IMP countercontrol uses F07's source-side difference E_c, which is unaffected |
| BvB86 | D. F. Bartlett, D. Van Buren, "Equivalence of active and passive gravitational mass using the moon", Phys. Rev. Lett. 57, 21–24 (1986), doi:10.1103/PhysRevLett.57.21 | Abstract (APS abstract, via the INSPIRE record) | See "BvB86 detail" below | Usable for C-REL's active-mass clause only in this composition-level form. It is not evidence that configuration-dependent energy, binding or Casimir, sources gravity; that reading needs an inference not in the source as read. No classification rests on it beyond the composition-level statement |
| J95 | T. Jacobson, arXiv:gr-qc/9504004v2; Phys. Rev. Lett. 75, 1260 (1995) | Abstract | "The Einstein equation is derived from the proportionality of entropy and horizon area together with the fundamental relation δQ = TdS", with δQ and T "the energy flux and Unruh temperature seen by an accelerated observer just inside the horizon" | Context for C-NULL. C-NULL itself is exact algebra (g_μν k^μ k^ν = 0) |
| EvEMU11 | Ellis, van Elst, Murugan, Uzan, arXiv:1008.1196v2; Class. Quantum Grav. 28, 225007 (2011) | Abstract | Trace-free Einstein equations "together with an independent assumption of energy–momentum conservation by matter fields"; "this does not solve the fundamental issue of why the cosmological constant has the value that is observed" | Supports H-NULL's comparison (λ as a free integration constant) |
| ADGS04 | Ahmed, Dodelson, Greene, Sorkin, "Everpresent Lambda", arXiv:astro-ph/0209274v1; Phys. Rev. D 69, 103523 (2004) | Abstract | Draws on "unimodular gravity, which predicts fluctuations in the cosmological constant, and causal set theory, which predicts the magnitude of these fluctuations" | H-GROW only, which is not tested. Not used |
| W89 | — | Not read | — | Not used by the plan |

**F07 detail.**
- Abstract: "the inertial and gravitational masses of a system possessing Casimir energy E_c are both E_c/c²".
- Setup: "for a weak field we define g_μν = η_μν + 2h_μν. To first order we can ignore √−g".
- The field is the external field of the earth, in the Fermi metric "g00 = −(1 + 2gz), gij = δij, in terms of the gravitational acceleration g". The result (eq. (6)) is "the gravitational force per area A = L² on the apparatus", F/A = −gE_c.
- On the reference: "Omitted here is a constant divergent term that is present both between and outside the plates, and also in the absence of plates, which cannot have any physical significance."
- So the gravitational mass established is passive (how the system falls in an external weak field, to first order), and the reference is fixed by assertion.

**BvB86 detail.**
- "A limit is established for the violation of the equality of passive and active gravitational mass."
- "Our test is based on an asymmetry in the composition of the moon."
- "the ratios of active to passive mass for Fe and Al are the same to a precision of 4×10−12".
- The abstract states a composition-level equality, for Fe against Al. It says nothing about binding energy or vacuum energy.

**Method.** arXiv abstracts were read from the arXiv export interface, and F07's full text from its arXiv PDF. BvB86 was read from its INSPIRE record (abstract source: APS). No result in this section depends on a background-level item.

## Not done here

- No control, countercontrol or D-IMP run (stage S3).
- No hypothesis analysis, label or verdict (stages S4 and S5).
- No change to PLAN.md or EVIDENCE.md, which are frozen at `7e581335`.
- The checkpoints that G3 (I18) and FACT-PHYS (D-1) did not meet in form apply to those units' own records only. This file is committed before any stage that uses it.
