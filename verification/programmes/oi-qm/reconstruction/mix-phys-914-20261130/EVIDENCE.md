# MIX-PHYS under #914: evidence before the plan (rev 1)

**Standing.**
- Read-only evidence review for the planning unit MIX-PHYS. It is a model-written planning document. Nothing here is computed, proved, adopted or established on `main`.
- Base: drafting snapshot `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, with AGENTS.md §A.29 as amended on 2026-11-30 (physical assumptions stated physically first, with mathematical, physical and empirical support levels). Repository paths and line numbers refer to `D` unless another commit is named. Off-`main` records were read with `git show` at the commits named; #914 records with `gh api` GETs.
- Writer: Claude. Accountable Issue #914.
- Revision 1 accompanies PLAN rev 1, which answers the independent review of rev 0 at `13dcf14d`. Here it adds the state-class consumers (§2), the search terms for them (§3), and the off-`main` reports of BSM-2 and A5-PHYS (§1).

## 0. Authority and owner background (quoted verbatim)

- Planning authorization, owner `amaybaum`, 2026-11-30T15:08:10Z, recorded at #914 comment 7282543616: "MIX-PHYS | Determine which mixing properties OI actually requires, without repeating P8 or P8⁺." and "Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria." and "Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval."
- Deferral and its condition, owner, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292: "MIX-PHYS — Defer until P8⁺ reports. Avoid duplicating the mathematical investigation already underway. Once P8⁺ concludes, determine what physical mixing properties OI actually requires and whether they are weaker than Haar convergence."
- P8⁺ acceptance, owner, 2026-11-30T14:48:35Z, recorded at #914 comment 7282165377: "Accept the result at `493bb7f1`. ... Diffusivity remains undecided. Haar convergence remains undecided. A3 remains in row B. RECFORM-2's Q-B and SF-3 remain conditional. R6 remains unauthorized." and "Do not initiate another mathematical continuation immediately. The result should inform the future MIX-PHYS investigation, particularly whether OI actually needs the stronger mixing properties under examination."
- P8 acceptance and propagation, recorded at #914 comment 7280723092 (owner message of 2026-11-30T14:00:15Z): REFUTED-P8 for the literal statement, for `F` and every power; "Haar convergence is not rejected"; Q-B, SF-3 and A3-READ's route to row C "hold conditional on diffusivity of F at T ..., which is undecided". The same record quotes: "Do not increase administrative or verification complexity merely because more investigations are running."
- Standing distinction, owner, #914 comment 7280089613 (2026-11-30T13:36:30Z): "Refuting a sufficient condition does not refute the conclusion it would have established."
- Background (not an owner record): an earlier assessment text pasted into the coordinating session proposed that the unit ask whether full Haar convergence is necessary for OI's explanatory results, whether weaker operationally relevant mixing suffices, or whether a modification of the dynamics is needed. The owner confirmed only the authorization quoted above; this background shapes no rule of the plan.

## 1. Results used, not redone

| Record | Where | Standing | What MIX-PHYS takes from it |
|---|---|---|---|
| P8 REPORT | `research/p8-914-20261130` at `91165c7b` (PR #1675, off `main`) | Accepted by the owner (#914 c.7280723092) | REFUTED-P8 (all finite `V`; `F` and every power); diffusivity and Haar convergence undecided; the assumption-watch marker that a cited theorem's hypothesis may exceed what its proof consumes. Used for the guard G-P8 and the framing only |
| P8⁺ REPORT | `research/p8plus-914-20261130` at `493bb7f1` (off `main`) | Accepted by the owner (#914 c.7282165377) | REFUTED-P8⁺ for every `K`; the one part of PY's route left undecided is a choice of `u₀` depending on `U` (its §6.4); the separate slot is empty. Used for G-P8, which also excludes that remaining variant |
| A3-READ | `research/recform-914-20261130` at `9ee5726e` (PR #1662, off `main`) | Accepted (#914 c.7277927374) | H1, H2 MET-BY-CITATION (S1, S2: the harmonic-mixing bound); no cited sufficient condition for diffusivity is met (H3a to H3c); the mover at G (S3); routing row B, with row C reachable only through diffusivity |
| RECFORM-2 REPORT | `research/recform2-914-20261130` at `6796a9c3` (PR #1673, off `main`) | Accepted (#914 c.7279706105); Q-B and SF-3 restated conditional on diffusivity | B-strong (Cesàro along every progression, on every cylinder); the route "density-one convergence ⇒ B-strong"; IC-B at G; SF-1 and SF-2 (no mixing used) |
| BSM-2 PLAN rev 2 | `research/bsm2-1059-20261130` at `0680073b` (PR #1677, off `main`) | Accepted plan; execution in lane 3 | Noise classes NC-A to NC-Z, core and periphery (§4.1); the costs under E-ext and E-int (§2.2, §3); the age question, with product starts labelled CONDITIONAL-ON-DIFFUSIVITY (§4.4) |
| BSM-2 REPORT | same branch at `c670a0f7` (off `main`) | Execution report, awaiting review and landing | Read only once on `main`; until then any support-level score from it is PENDING in Stage 3 |
| A5-PHYS PLAN r3.2 | `research/a5-phys-1049-20261130` at `952d5ef1` (off `main`) | Plan; execution in lane 2 after its re-review | Rule classes W0, W1f, W1, W3, W4, X1 and their inclusions (§2, §4) |
| A5-PHYS REPORT | same branch at `c36d498a` (off `main`) | Execution report, awaiting review and landing | As for BSM-2's report |
| BSM-1 REPORT | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md` (on `main`) | Model-reviewed record | Selectors and their Haar classes (`:98` to `:108`); Q-N1, Q-N2, H-IND (`:194` to `:225`) |
| δ-conditions REPORT | `verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/REPORT.md` (on `main`) | Accepted and landed (#1664) | V_0 in R-dyn uses only P-prod of the uniform product prior, "Uniformity is not used" (`:308`), finding F6 (`:347`, `:530`) |
| O-ACC2 REPORT | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md` (on `main`) | Preserved record | T3 dichotomy (`:111`); T4, NC-A noise gives product Haar as the unique stationary law for every `d` (`:113`); G0 mover transport (`:133`) |
| C-ENV, LAW-LIFT | `cenv-screen-20261127/REPORT.md:236` to `:252`; `law-lift-914-20261130/REPORT.md:214` (on `main`) | Records on `main` | Asymptotic randomization OPEN; entropy density conserved; A3 INCONCLUSIVE |
| SMD-SRC-1, SMD-CL-1 | `smd-sourcing-20261126/REPORT.md`, `smd-clustering-20261127/REPORT.md` (on `main`) | WIP / UNVERIFIED research records | Spatial clustering and strong-mixing notions (K0 to K3, Kα) consumed by SM Theorem 5's sourcing |

## 2. Consumers in the manuscripts (read at `D`)

| Source | Lines | What is stated |
|---|---|---|
| Main, measure selection | `:62`; ledger `:738` (iv) | On a finite representative, the uniform measure on the actual orbit is the unique invariant measure; the selection among orbits is a maximal-entropy principle, posited |
| Main, ledger (v) | `:738` | "the hidden-sector mixing hypothesis (ETH-motivated) conditioning the slow-bath form of the C2-necessity direction ... whether the realized hidden sector satisfies the mixing hypothesis remains open — this is the same open dynamical question as the typicality selection in (iv), one conditional wearing two hats" |
| Main, (C2) | `:76`, `:82` | Two forms: (C2-structural) "holds by reversibility in every bijective realization"; (C2-slow) a timescale form, conditional on the mixing hypothesis; the persistence form needs no mixing hypothesis |
| Main, physical-memory theorem | `:479` | The "conditional-mixing hypothesis, that every realized hidden conditional lies within ε of π_H in total variation at the coupling time" |
| Main, fast-bath erasure lemma | `:163`, `:167`, `:173` | "Suppose the coarse-grained channel mixes fast relative to the visible step"; suppression, not exclusion, outside (C2-slow) |
| Main, readback lemma and recurrence theorem | `:139`, `:175`, `:184` | No mixing hypothesis; "The recurrence theorem uses no form of (C2)" |
| Main, (EM) and observer selection | `:756` to `:770` | (EM): "The local effective channel ... mixes, with mixing time ... set by its (dissipative) spectral gap"; the theorem is conditional on (EM) and the rate `τ_mix ≪ τ_S` |
| Substratum | `:24`, `:58`, `:129`, `:135`, `:137` | Reconstruction theorem under "C2-mixing"; the mixing hypothesis "remains open"; the (C3) bound "with no mixing hypothesis" |
| Structure | `:138`, `:718` | Local residue "conditional on C2-mixing"; slow local mixing as an observer-admitting feature under (EM) |
| SM | `:290` to `:298` | "Single-cycle ergodicity is needed to identify the empirical law of one occupied orbit with the uniform law on the whole shell, not for the existence of that invariant ensemble"; "Whether one realized map supports both the structural chain and the required stationary law remains open" |
| GR | `:48`, `:460` to `:536`, `:565`, `:801` to `:833`, `:885` | Hubble-time mixing scale as a physical input for (C2); a relaxation time of order `H⁻¹` with an uncomputed relaxation kernel; (D5), the uniform hidden prior; Theorem A.8 conditional on H-scramble; the Haar measure on Hilbert space differs from counting on configurations (`:817`) |
| SM, state-class results | `:48`, `:122`, `:150`, `:160`, `:252`, `:1225` | The area law "in the uniform state class, for a law invariant under the update and the reversal (H-µ(φ,Θ)), assumed as a hypothesis and not adopted", obtained from "uniform initial conditions" and feeding the Jacobson input; Lemma 1c under H-µ(φ,Θ); the open stationary-law obligations |
| Main, priors and equilibrium state | `:449`, `:455` to `:475`, `:465`, `:764`, `:766` | The common uniform hidden prior; ETH dephasing and the quantitative mixing form with reference prior `π_H`; a local equilibrium macrostate in the sense of canonical typicality, which `:766` separates from the temporal mixing (EM) posits |

Book mirrors (`book/*.md`, `book/The-Incompleteness-of-Observation-FULL.md`) carry these statements and are checked in execution only for consistency with the rows' sources.

## 3. Internal search (§A.19)

`git grep` at `D` over `papers/`, `book/` and `verification/` (number of files with a hit):

| Term | papers | book | verification |
|---|---|---|---|
| `mixing hypothesis` | 15 | 9 | 55 |
| `(EM)` | 4 | 3 | 74 |
| `typicality` | 4 | 5 | 89 |
| `ergodic` | 7 | 3 | 104 |
| `diffusiv` | 2 | 0 | 6 |
| `asymptotic randomi` | 0 | 0 | 5 |
| `H-scramble` | 4 | 8 | 54 |
| `C2-mixing` | 5 | 3 | 8 |
| `conditional-mixing` | 2 | 4 | 5 |
| `invariant (law\|measure)` | 5 | 3 | 147 |
| `uniform state class` | 2 | 0 | 32 |
| `uniform (hidden )?prior` | 5 | 7 | 135 |
| `equilibrium` | 7 | 14 | 104 |
| `typical` | 10 | 12 | 125 |
| `relaxation` | 5 | 9 | 83 |
| `stationary law` | 1 | 2 | 67 |
| `H-µ` (in either spelling) | 1 | 0 | 9 |

Paper counts for the first nine terms include the generated `.tex` files; for the last eight they count `papers/*.md` and `book/*.md` only. Findings of the search, as search results only:
- In `papers/`, the only hits for `diffusiv` are `Structure.md:1277` and its `.tex`, an unrelated use ("subdiffusive vs diffusive transport"). No paper on `main` states or uses diffusivity of the native rule, asymptotic randomization, or convergence of `F^t_* µ_0` to Haar. Paraphrases ("Cesàro", "limit law", "randomization", "approach to Haar") are to be searched at the execution snapshot (PLAN §2) before this is relied on.
- In `verification/`, `diffusiv` and `asymptotic randomi` occur in C-ENV, LAW-LIFT, O-ACC2, BSM-1's evidence and `phase1-post-a1-obstructions-20261127/REPORT-r3.md:216`; each cites Pivato–Yassawi and leaves the question open.
- The mixing hypotheses the papers do state are on axes H and R of PLAN §1 (posit (v), (EM), the conditional-mixing hypothesis, single-cycle ergodicity, H-scramble), not axis T.
- Several paper results are stated for a posited state class rather than for a dynamics (axis Q): the uniform state class and H-µ(φ,Θ) in SM, the uniform and reference hidden priors in Main and GR, and the local equilibrium macrostate in Main §4.6. Whether reaching such a class from a preparation needs an axis-T property is PLAN §3 step 5's question.
- The axis-T consumers are programme records: A3 (C-ENV, LAW-LIFT, O-ACC2 T3), RECFORM-2's B and SF-3, BSM-2's age question.

## 4. Literature

| Source | Status | Use |
|---|---|---|
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata" I and II (arXiv:math/0108082, arXiv:math/0108083) | Confirmed online in A3-READ and P8 | Definitions of harmonic mixing and diffusivity; II Theorem 3 (T4 with a harmonically mixing start ⇒ T3); I Proposition 5 (the bound used by route R-T1) |
| Ergodic theory of automorphisms of compact abelian groups (Halmos 1943; standard texts) | Standard [O], to be cited with hypotheses before use | Route R-S only: ergodicity and mixing of Haar under a continuous automorphism through its action on characters |
| Marcovici, Sablik, Taati (2019); Taati (2021) | Cited in BSM-1 | Noise-driven unique stationarity, context for axis N |

## 5. Planning notes

- The P8 and P8⁺ results bound what MIX-PHYS may do (no further route to T3 or T4 for the native rule); they are not inputs to any placement.
- The axis-T levels of PLAN §1 were chosen so that the consumers' stated properties appear as levels: B-strong is T2(all); A3's limits need T2′ for existence and identity; the PY route supplies T3 from T4. T1 is included because the observer's access is finite in window, accuracy and duration (Main's finite-capacity premise, ledger (xv)); its parameters are read per consumer, not chosen.
- Disclosed before any argument, as reading only: the scope E rows state hypotheses on axes H and R, and §3's search found no axis-T hypothesis in `papers/`. This bears on scope E's label but does not fix it: each row still needs its sufficiency trace, and a hypothesis on axis H or R may turn out to imply an axis-T property for the native rule (PLAN §10, hidden reintroduction).
