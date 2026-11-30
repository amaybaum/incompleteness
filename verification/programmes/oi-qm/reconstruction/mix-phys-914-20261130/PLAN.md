# MIX-PHYS under #914: which mixing properties OI actually requires (plan, rev 1.1)

**Standing.**
- Planning record only. No argument has been run, nothing here is computed, proved, adopted or established on `main`, and no premise is proposed for adoption. Execution needs an independent non-author acceptance of this exact plan and a separate owner approval; premise adoption, weakening or replacement needs its own owner decision (AGENTS.md §A.50 items 5 and 6).
- Authority: owner `amaybaum`, 2026-11-30T15:08:10Z, recorded at #914 comment 7282543616 (quoted in EVIDENCE §0), MIX-PHYS row: "Determine which mixing properties OI actually requires, without repeating P8 or P8⁺." and "Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria." Planning only.
- Accountable Issue #914. Writer: Claude. Branch `research/mix-phys-914-20261130`. Directory `verification/programmes/oi-qm/reconstruction/mix-phys-914-20261130/`, beside the P8, P8⁺ and RECFORM units whose results it uses.
- Drafting snapshot `D`: `main` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n`, `SM:n`, `GR:n`, `Sub:n` (`papers/Substratum.md`) and `Str:n` (`papers/Structure.md`) are lines at `D`.
- Revision 1 answers the independent review of rev 0 at `13dcf14d` (REVISE: RC1 to RC5, nits N1 to N5) as a minimal change; the hierarchy's axis-T order, a state-class axis with its consumer rows, a POSITED status, the guard's reach over the skepticism pass and R-T1, Stage 3's support levels and the rounded rule, and control scopes are the changes. The change list is in the record of this revision.
- Revision 1.1 applies the nits of the acceptance of rev 1 at `5ad0e9db` (ACCEPT-WITH-NITS): voiding per scope, with NOT-TRIGGERED controls; rule 5's text for Q rows; G-P8 named in §10; a one-line Stage 3 entry for a candidate off the row's axis.
- Paper-only. No computation, enumeration, simulation or Lean; E-ENUM stays unauthorized. No manuscript, Issue, census or registry edit.
- Evidence: `EVIDENCE.md` in this directory (inputs, literature, the §A.19 search, the off-`main` trace).
- Proportionality (owner, #914 comment 7280723092: "Do not increase administrative or verification complexity merely because more investigations are running."). Every element below feeds the decision rule (§8) or a control (§7).

**Goal link (§A.47).** #914, the OI ↔ QM proof gate (Foundational), through the open diffusivity question at T that P8 and P8⁺ left undecided and the conditionals that rest on it (A3 row B; RECFORM-2's Q-B and SF-3), and through Main's own mixing hypotheses (posit (v), (EM)). The unit decides, for each result of the corpus that consumes a mixing, ergodicity, typicality or stationary-law property, which property in a hierarchy fixed in advance (§1) the result actually needs, whether that property holds or is open for the setting the result uses, and therefore whether Haar convergence of the native rule is load-bearing for OI's explanatory results. It names no expected outcome.

## 0. Distinctions held throughout

- **The owner's three-way distinction** (#914 comment 7280089613): proving a sufficient condition, refuting it, and establishing convergence or non-convergence are different results. "Refuting a sufficient condition does not refute the conclusion it would have established." MIX-PHYS adds a fourth question, kept apart from all three: whether a consumer needs the conclusion at all.
- **Use, sufficiency and necessity are separate.** That a derivation uses property `P` places no lower bound on what it needs. Sufficiency of a weaker `P′` is shown by tracing the derivation with `P′` in place of `P`. Necessity is shown only by a directional witness (§A.34): a proof that the consumer's conclusion implies `P`, or a model in which every weaker listed property and the consumer's other hypotheses hold while the conclusion fails.
- **Which object mixes.** The corpus uses mixing of at least five objects, and none is identified with another without a proof: the native rule `F` acting on laws on the infinite lattice (axis T); the invariant law itself under `F` and translations (axis S); a finite representative's orbits and shells (axis R); the coarse-grained hidden sector relative to an observer (axis H); and a noisy chain `K_ε ∘ F` (axis N).
- **Which Haar.** Product Haar on `(𝔽_q^{ℤ^d})²`, the uniform law on a finite orbit or shell, and Haar measure on a unitary group or Hilbert sphere (GR Theorem A.8) are different measures (`GR:817` states this for the last two). A statement about one is not used for another. The laws named by state-class consumers (axis Q, §1) are kept apart from these as well: a law invariant under the update and the reversal (H-µ(φ,Θ)), the uniform hidden prior, a reference prior `π_H`, and a local equilibrium macrostate in the sense of canonical typicality, whose typicality is a property of Haar measure on a Hilbert sphere (`Main:764`, `:766`).
- **Physical first.** Each consumer's physical role is recorded before the mathematical property it uses, and each placed property carries a physical reading: what a finite observer with stated windows, accuracy and duration would see if it holds or fails.
- **Introduce, then challenge (§A.29).** If a placement replaces a stated hypothesis by a weaker one that is not proved, the weaker one is recorded as a named hypothesis `H-MIX(<row>)` with status "open", with the three support levels (mathematical, physical, empirical) stated and with the results that depend on it. It is not adopted, and it is never presented as derived. Weakening a ledger posit (for example item (v), `Main:738`) is a premise change under §A.50 item 6 and is only reported.
- **Mathematical consistency is not physical justification; producing a desired result is not physical justification; an independent prediction is not empirical confirmation** (§A.29).

## 1. The mixing hierarchy (fixed now)

**Axis T: the native rule acting on laws.** `F` is the native rule `φ(X, Y) = (Y, AY − X)` (`SM:296`, `:298`) at the tuple the consumer uses, with T = `(2, 1, 3)` as the headline and G = `(2, 1, 1)` as the diagnostic. `µ_t = F^t_* µ_0`, with `µ_0` in the start class the consumer uses (default: Bernoulli product laws with parameter in `(0, 1) ∖ {1/2}` on both slices; H-PH(2) where a consumer uses it). `𝒪` is a class of cylinder events, either all cylinders or those on a stated family of windows.

| Level | Property |
|---|---|
| T0 | none (invariance, or a property of `µ_0` at one tick only) |
| T1(𝒪; W, η, τ) | operational approach: `|µ_t(E) − Haar(E)| ≤ η` for every `E ∈ 𝒪` on the window family `W`, (T1a) at every tick of a stated interval of length `τ` after a stated time, or (T1b) at a fraction at least `1 − η` of the ticks of such an interval |
| T2′(𝒪) | Cesàro convergence to Haar on `𝒪` |
| T2(𝒪) | Cesàro convergence to Haar on `𝒪` along every arithmetic progression (RECFORM-2's B-strong when `𝒪` is all cylinders) |
| T3 | convergence to Haar along a set of ticks of density 1, on all cylinders |
| T4 | diffusivity of `F` (Pivato–Yassawi II, §2.3) |
| T5 | convergence `µ_t → Haar` along all ticks, on all cylinders |

**Haar-level** means T3, T4 or T5; "Haar convergence" in the owner's wording is T3 and its consequences, and "full Haar convergence" is T3 or T5.

Implications used without proof (each standard or quoted): T5 ⇒ T3; T3 ⇒ T2(all) ⇒ T2′(all) (a density-zero set has relative density zero in every progression, as RECFORM-2's route records); every level on all cylinders implies the same level on any `𝒪`; T4 with a harmonically mixing start ⇒ T3 (PY II Theorem 3). No implication between T1 and T2 to T5 is assumed. Any other implication a report uses is proved there, one direction at a time.

**Axis S: the invariant law.** For a stated invariant law `λ` (default product Haar) under `F` and translations: S0 invariance; S1 ergodicity; S2 weak mixing; S3 strong mixing (correlations of cylinder events decay along all ticks). Spatial: SP1 ergodicity under translations; SP2 clustering or strong mixing in space at a stated rate (the notions K0 to K3 and Kα of the SMD records on `main`).

**Axis R: finite representatives.** R0 invariance of the uniform law on an orbit or a shell; R1 single-cycle ergodicity on a shell; R2 a typicality or scrambling hypothesis over a shell (GR's H-scramble).

**Axis H: the hidden sector relative to the observer.** H0 none; H1 conditional decorrelation: every realized hidden conditional lies within `ε` of the reference law in total variation at the coupling time (`Main:479`, the physical-memory theorem); H2 (EM): the local effective channel mixes, with mixing time set by its spectral gap (`Main:758`); H2r: (EM) at the rate `τ_mix ≪ τ_S`.

**Axis N: noisy chains.** N1 unique stationary law of `K_ε ∘ F`; N2 convergence to it from every start; N3 a zero-noise limit set that is a singleton (BSM-2's `Z(K)`).

**Axis Q: state classes.** Q(𝒮): the consumer's result is stated for states in a class `𝒮` whose law is posited or assumed, not reached by a stated dynamics; the law is named in each row (H-µ(φ,Θ), the uniform state class, the uniform hidden prior, a reference prior `π_H`, a local equilibrium macrostate). Q is distinct from S0 (a property of the dynamics on an invariant law) and from H2 (temporal mixing of a coarse-grained channel). Axis T enters a Q row only through the question of Stage 1 step 5: how the consumer's preparation reaches `𝒮`.

Order on axis T is only what the listed implications give: T1 is placed by its own parameters, with no rate assumed and no implication to or from the other levels; T2′ and T2 are ordered by the implications above for a stated `𝒪`. No other order among T3, T4 and T5 is assumed (T4 is a property of `F` alone, T3 and T5 of `F` and a start). On the other axes, levels are ordered by index. Across axes no order is assumed. A placed property on axes S, R, H, N or Q is not Haar-level unless the report proves it implies a Haar-level property of `F` in the consumer's setting.

## 2. Consumers (fixed now; additions only from the execution-start search)

Rows are read at `D`. The "stated property" column quotes or paraphrases the source and is checked against it in Stage 1. Two scopes are kept apart: **scope E**, results stated in `papers/` (with their `book/` mirrors), and **scope P**, programme results in verification records under #914 and #1059, on `main` or off it.

**Scope E.**

| Row | Consumer | Where | Stated property (at `D`) |
|---|---|---|---|
| E1 | Measure selection on a finite representative, ledger (iv) | `Main:62`, `Main:738` (iv) | R0 on the orbit; the selection among orbits by a maximal-entropy principle; ledger (v) calls (iv) and (v) "one conditional wearing two hats" |
| E2 | Physical-memory theorem, slow-bath form of (C2)'s necessity; ledger (v) | `Main:76`, `Main:455` to `:475` (ETH dephasing and the quantitative mixing form), `Main:479`, `Main:738` (v); `Sub:129`, `Sub:135` | H1 (the conditional-mixing hypothesis) |
| E3 | Fast-bath erasure lemma and the exclusion arguments that use it | `Main:163`, `Main:167`, `Main:173` | "the coarse-grained channel mixes fast relative to the visible step", uniform erosion |
| E4 | Structural observer selection and its anti-Boltzmann-brain corollary | `Main:756` to `:770`; `Str:718`; `Sub:58` | H2 and H2r |
| E5 | Reconstruction theorem of the substratum paper | `Sub:24`; `Str:138` | "C2-mixing" (to be resolved to an axis and level in Stage 1) |
| E6 | Full-shell sampling for the scalar sector, and SM Theorem 5's clustering | `SM:290` to `:298`, `SM:1225`; SMD-SRC-1 and SMD-CL-1 records on `main` | R1 for the empirical law of one orbit ("Single-cycle ergodicity is needed to identify the empirical law of one occupied orbit with the uniform law on the whole shell, not for the existence of that invariant ensemble", `SM:292`); SP2 for Theorem 5 |
| E7 | Cycle typicality, and the Hubble-time mixing input for (C2) | GR Theorem A.8, `GR:801` to `:833`; `GR:48`, `GR:565`; relaxation time of order `H⁻¹` and the uncomputed relaxation kernel, `GR:460` to `:536` | R2 (H-scramble); H-axis input as a stated physical value |
| E8 | Mod-`q` area law, Lemma 1c, and the Jacobson input they feed | `SM:48`, `SM:122`, `SM:150`, `SM:160`, `SM:252` | Q(𝒮): "uniform initial conditions"; "in the uniform state class, for a law invariant under the update and the reversal (H-µ(φ,Θ)), assumed as a hypothesis and not adopted" |
| E9 | Common uniform hidden prior and the reference prior | `Main:449`, `Main:465`; GR (D5), `GR:885` | Q(𝒮): the uniform hidden prior; the reference probability `π_H` |
| E10 | Local equilibrium macrostate in the observer-selection bound | `Main:764`, `Main:766` | Q(𝒮): a local equilibrium macrostate in the sense of canonical typicality; `Main:766` separates this state hypothesis from the temporal mixing (EM) posits |

**Scope P.**

| Row | Consumer | Where | Stated property (at `D`) |
|---|---|---|---|
| P1 | The δ-condition V_0 in the dynamical reading | `verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/REPORT.md` N3 (`:290` to `:347`, `:530`) | T0: the product content P-prod of the uniform product prior at the preparation tick ("uniformity is idle") |
| P2 | BSM-1's selectors and typical-orbit readings on S-inf | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md` (`:98` to `:108`, `:194` to `:225`) | S0 with an entropy or symmetry principle (P0∧P2, P3a); N1 under NC-A noise (P4, Q-N1); S1 for typical-orbit statements (P3b) |
| P3 | A3: existence and identity of the Cesàro limits from Bernoulli starts, and their consumers | C-ENV D1 R3 (`cenv-screen-20261127/REPORT.md:236` to `:252`), LAW-LIFT Q3 (`law-lift-914-20261130/REPORT.md:214`), O-ACC2 T3 (`o-acc2-914-20261130/REPORT.md:111`); A3-READ routing rows B and C (off `main`) | T2′ (existence and identity of the limit); O-ACC2 T3's dichotomy turns on whether the limit's two slices are independent (S1⇐, S1⇒) |
| P4 | RECFORM-2's Q-B (B-strong), SF-3, and B's separation from H-A3 | RECFORM-2 REPORT §4, §5 at `6796a9c3` (off `main`); restated conditional on diffusivity at #914 comment 7280723092 | B-strong is T2(all) for H-PH(2) at T; its route uses T4 through T3 |
| P5 | BSM-2's age question for product starts | BSM-2 PLAN §4.4 at `0680073b` (off `main`, not executed) | labelled CONDITIONAL-ON-DIFFUSIVITY there |

**Rows with known answer "no mixing used"** (they are controls, K-NOMIX, §7, and are not placed as consumers): the readback lemma (`Main:175`); the history-readback and finite-recurrence theorem (`Main:139`; "The recurrence theorem uses no form of (C2)", `Main:184`); (C2-structural), "holds by reversibility" (`Main:76`, `:82`); the persistence form of the physical-memory theorem ("no mixing hypothesis enters", `Main:76`); the (C3) data-processing bound ("with no mixing hypothesis", `Sub:137`).

**Execution-start search.** Before any placement the report repeats the §A.19 search of EVIDENCE §3 at its own snapshot, including paraphrases, and adds any consumer found as a new row with the next free identifier. Rows are never renumbered or removed; a row found not to consume a mixing property is placed NONE.

## 3. Stage 1: the requirement map (the core of the unit)

For each row, in table order:
1. **Physical role** (one sentence, before any mathematics): the observed phenomenon or explanatory claim the consumer carries.
2. **Exact use.** The step of the consumer's derivation that consumes the property, quoted with its location; the axis and level of §1 it corresponds to, with the parameters (`𝒪`, `W`, `η`, `τ`, start class, tuple) read from the consumer's own text. Parameters are fixed here, before step 3, and are never chosen after a placement is known.
3. **Placement** (one of):
   - NONE: no step uses a listed property; a T0 placement is recorded as NONE;
   - PLACED(P): the derivation is traced with `P` in place of the stated property and goes through [PD]; `P` is the lowest level on its axis found sufficient; its necessity is recorded as WITNESSED (with the witness) or OPEN;
   - NEEDS-H: a directional witness (§0) shows the conclusion needs a Haar-level property of `F`;
   - USES-H: the only available derivation uses a Haar-level property, no lower level is found sufficient, and necessity is open;
   - NARROWED: a placement exists only for a conclusion narrower than the one the source states (reported as a propagation flag under §A.25 for owner decision; no manuscript is changed);
   - UNPLACED: not determined within the budget, with the open step named.
4. **Status of the placed property** in the consumer's setting: HOLDS, only when backed by [K], exact algebra, a paper proof on `main`, or [PD] here, each cited with its layer; POSITED, when the property is supplied only by a posit or named hypothesis (ledger (iv) or (v), (EM), H-µ(φ,Θ), H-scramble, a stated prior), naming it; OPEN; or FAILS (with the witness). A property that FAILS with necessity OPEN is recorded as ROUTE-FAILS. POSITED never counts as HOLDS.
5. **Relation to Haar convergence.** Whether T3 at T would supply the placed property, and whether the placed property, for the native rule, implies T3 (each direction separately, or "not determined"). For a Q row: whether some axis-T property is the only route, not itself posited, from the consumer's stated preparation to the class `𝒮`; answered by citation, or recorded as "not determined" (§10).

## 4. Stage 2: routes to the weakest sufficient property (bounded)

Stage 2 runs only for a property that Stage 1 places for some row, is not Haar-level, and is OPEN. At most one route per such property and three in total, each at most two pages. Allowed routes:

- **R-CITE.** Results already proved and their direct consequences, by citation only: F preserves product Haar (NR-1 Lemma 2.1); entropy-density conservation and the lower bound on limits (C-ENV D1 R3); NC-A noise gives a unique stationary law, product Haar (O-ACC2 T4; BSM-1 Q-N1); the uniform law is the unique invariant law on an orbit ([K] `orbit_invariant_unique`); P-prod in the δ-conditions record.
- **R-S (axis S).** Ergodicity or mixing of the invariant law under `F`, through the standard criterion for automorphisms of compact abelian groups by the action on characters [O, cited with hypotheses]. This concerns correlations under the invariant law, not convergence from a product start, and it is used only for a row placed on axis S.
- **R-T1 (axis T, operational).** A bound at the row's fixed finite `(𝒪, W, τ)` and horizon by exact algebra: the harmonic-mixing bound `|µ̂_0(ψ)| ≤ |1 − 2p|^{rank ψ}` (PY I Proposition 5, re-derived as in A3-READ S2) and the coefficients of `F^N` for `N` up to the stated horizon, with every rank obtained in closed form by hand (otherwise S-4). No bound uniform in `N`, and no density, Cesàro or asymptotic statement, is drawn from it.
- **R-H (axis H).** Whether a record on `main` decides H1 or H2 for the coarse-grained channel the row uses, by citation. A new derivation of (EM) or of H1 for the native rule is out of scope and is named as an open step.

**Guard against repeating P8 and P8⁺ (G-P8).** None of the following appears in any argument of the report, as a step, a lemma or a motivation: a V-separating set, or any site condition of the form "`g_w ∈ Aut` and `g_{w−v} = 0` for `v ∈ V`"; Pivato–Yassawi II Proposition 8 or its mechanism, with any rule for `u₀` (lexicographic, signed, corner, orthant, or depending on `U`, the variant P8⁺ REPORT §6.4 leaves open); a Lucas-type support construction aimed at rank growth; any lower bound on `rank[χ ∘ F^N]` used toward T3, T4 or T5; any attempt to prove or refute T3, T4 or T5 for the native rule by any route. P8 and P8⁺ results are used only as accepted statements of what is undecided. A drafted step of a forbidden form stops the unit (§9, S-1).

## 5. Stage 3: dynamics modifications (mapping only)

Stage 3 runs only for a row whose placed property is OPEN, POSITED or FAILS. It draws candidates from two existing lists and one candidate of the papers, and introduces none:
- **The noise classes of BSM-2** (PLAN §4.1 at `0680073b`): the core NC-A, NC-A′, NC-B-mix, NC-C-mix, NC-D1, NC-D2, and the periphery NC-B-gen, NC-C-gen, NC-Z. Definitions are restated in the report, so that the report carries them.
- **The rule classes of A5-PHYS** (PLAN §2 and §4 at `952d5ef1`): W1f (`AFF_V^fix`), W1 (`AFF_V`), W3 (`LIFT`), W4 (`G`), X1 (`G ∖ AFF_*`). Definitions are restated in the report.
- **The rounded bijection of SM §4.2** (`SM:294`): the corpus's own candidate for the H-axis question that `Sub:135` leaves open (ledger (v), `Main:738`, takes its numerical motivation from it). Its chaos diagnostics are numerical evidence about that map and certify no mixing property.

For each candidate and each such row, the report states only the items below; a candidate that does not act on the row's axis gets the single line "supplies nothing on this axis" instead, so that S-5's page limit holds:
- **Physical property first**, quoted from the source plan's PM-0 or candidate statement (for the rounded bijection, from SM §4.2);
- **the mixing property it supplies, and on which axis**, with the result that establishes it (for example N1 for NC-A by O-ACC2 T4), or NOT-ESTABLISHED;
- **support at the three levels of §A.29**: mathematical (consistent, productive), physical (independently motivated, or a plausible mechanism) and empirical (observation, including observed distinctive predictions), each as the source unit records it once its report is on `main`, otherwise PENDING; for the rounded bijection, as SM §4.2 states it. MIX-PHYS does not re-score;
- **preserved results**: the controls of §7 and the source unit's own preserved set; under external noise (BSM-2's E-ext reading) ledger (xvi), the deterministic-bijection statements and the readback results are at risk, as BSM-2 §3 names them, and are listed as costs;
- **independent prediction** beyond supplying the property, quoted from the source (for example BSM-2's age question), or NONE-STATED, which fails §A.29's Layer-0 requirement for that row;
- **rejection criteria**, fixed now: the candidate is rejected for the row if the property it supplies depends on a free choice within its class (BSM-2's ν-DEPENDENT or NO-LIMIT), if it contradicts a preserved result, or if it supplies the property only on periphery classes.

No candidate is proposed for adoption. A row of Stage 3 is a candidate for a separate owner decision under §A.50 item 6, and nothing more. MIX-PHYS does not duplicate BSM-2 or A5-PHYS: it reads their results when they are on `main` and records PENDING otherwise.

## 6. Order of work

Controls (§7) → execution-start search → Stage 1 for every row, physical role first → Stage 2 for the properties it selects → Stage 3 for the rows it selects → verdict (§8) → skepticism pass (§10) → productivity test (§11).

## 7. Controls (evaluated first; known answers)

| ID | Scope | Applied to | Known answer | Source |
|---|---|---|---|---|
| K-NOMIX | E | the five no-mixing rows of §2 | each placed NONE by Stage 1's procedure | the sources' own statements, `Main:76`, `:82`, `:175`, `:184`; `Sub:137` |
| K-EM | E | E4 | Stage 1 locates the consuming step "under (EM) its dissipative gap ... bounds the decay of such coarse-grained correlations", and the placement is not NONE | `Main:766` |
| K-PROD | P | P1 | placed NONE on axis T (T0): only the product content at the preparation tick is used | δ-conditions REPORT `:308`, `:347`, `:530` |
| K-FIN | E | E1, E6 | the orbit measure needs R0 only; the identification of one orbit's empirical law with the shell law needs R1 | `Main:62`; `SM:292` |
| K-B | P | P4 | B-strong is T2(all); RECFORM-2's route to it uses T3 as an input, not as its definition | RECFORM-2 PLAN §3.2 and REPORT §4 at `6796a9c3` |
| K-G | both | every route of Stage 2 on axis T | at G, from a Bernoulli start with parameter `p ≠ 1/2` on both slices, the mover `a_z = c_z + p_{z+1}` (`o-acc2-914-20261130/REPORT.md:131`) satisfies `a′_z = a_{z−1}` (G0, `:133`). So at tick `t`, `a_0 = a_{−t}` evaluated at tick 0, which is `c_{−t} + p_{−t+1}`, a sum of two independent Bernoulli(`p`) bits; hence `E(−1)^{a_0} = (1 − 2p)²` at every tick, while Haar gives 0. A route that would give, at G from such a start, T1 on a window containing the mover's two sites with `η` below that distance, or T2′ or above, is void; each route names its step that fails at G | O-ACC2 G0 (on `main`); RECFORM-2 IC-B and A3-READ S3 (provenance) |
| K-NOISE | both | Stage 3 rows on NC-A (either scope) | N1 holds with the unique law product Haar | O-ACC2 T4; BSM-1 Q-N1 (both on `main`) |
| K-DIR | both | two synthetic consumers | "conclusion = T3 itself" is placed NEEDS-H (trivial witness); "conclusion = T2′ on one fixed cylinder" is not placed Haar-level | definitional |

A control that fails, or is vacuous, voids the scope or scopes in its Scope column (§8 rule 1, read per scope). A control with no application in a scope (for example K-NOISE when no Stage 3 row on NC-A arises there, or K-G when no Stage 2 route on axis T runs there) is recorded NOT-TRIGGERED in that scope; NOT-TRIGGERED is distinct from vacuous and voids nothing.

## 8. Decision rule (first match, applied to scope E and to scope P separately)

1. **VOID** (per scope): a control whose Scope column includes this scope failed or is vacuous in it; or the guard G-P8 was breached; or a stated-property quotation of §2 is found wrong and the placement used it.
2. **MODIFICATION-NEEDED**: some row's placed property FAILS for the native rule in the row's setting, with necessity WITNESSED. The report names the row, the Stage 3 candidates that would supply the property with their §A.29 entries, and the alternative of narrowing the consumer. No modification is proposed for adoption.
3. **NEEDS-HAAR**: some row is NEEDS-H. The label carries the status of the Haar-level property at T as recorded on `main` at the report's snapshot; this unit does not decide it.
4. **HAAR-FREE-HOLDS**: every row is NONE or PLACED(P) with `P` not Haar-level, and every placed `P` HOLDS (backed as §3 step 4 requires; POSITED does not qualify). Printed as: "OI's [scope] results need only properties weaker than or other than Haar convergence of the native rule, and each holds in the setting used."
5. **HAAR-FREE-OPEN**: every row is NONE or PLACED(P) with `P` not Haar-level, and some placed `P` is OPEN, POSITED or ROUTE-FAILS. Printed with each open property and each posit named, and, for each Q row, the answer of §3 step 5: "only route is axis-T level X", "another route cited" or "not determined".
6. **INCONCLUSIVE**: otherwise (some row USES-H, NARROWED or UNPLACED), naming the first such row in table order and its open step.

The headline is the scope E label, with the scope P label beside it. The scope P label is provisional until #1673 lands, since K-B and row P4 rest on RECFORM-2 off `main`; rows are always reported individually. A NARROWED row also carries a propagation flag. A label of rule 4 or 5 on scope E is not evidence that T3 holds or fails, and it changes nothing in scope P.

## 9. Stop conditions

- **S-1** A step of a form excluded by G-P8 is drafted: stop, discard the step, report the breach.
- **S-2** A placement or route would need a new premise, or the adoption, weakening or replacement of a ledger item: report it, adopt nothing, continue only with the rows it does not affect.
- **S-3** A counterexample to a claim on `main` is found: stop and report to the owner for correction without delay.
- **S-4** A node needs computation or enumeration: stop at that node (E-ENUM is unauthorized); the row is UNPLACED with that step named.
- **S-5** Budget: the report at most about eight pages; Stage 2 at most three routes; on exhaustion, rule 6 with the open step named.
- **S-6** A consumer's text admits two readings whose placements differ: the row is UNPLACED and the question goes to the owner.
- **S-7** A provenance anomaly (§A.26): sweep, then halt.
- **S-8** A cited source changes on `main` after `D`: re-pin and record the changed passages; stop only if a placement depends on a changed passage.

## 10. Skepticism pass (§A.31; required on every favourable placement)

Favourable means NONE, or PLACED(P) with `P` not Haar-level, or HOLDS. For each:
- **Hidden reintroduction.** Does `P`, for the native rule in the row's setting, imply T3? For an axis-T question this is answered only by citation, or recorded as "not determined" with an assumption-watch marker; a derivation that would establish or refute T3, T4 or T5 is forbidden by G-P8 and triggers S-1. If an implication is shown by citation, the row counts as Haar-level for the verdict.
- **Silent narrowing.** Does the traced derivation reach the conclusion exactly as the source states it, or a narrower one? A narrower one is NARROWED, never PLACED.
- **Parameters after the fact.** Were `𝒪`, `W`, `η`, `τ` and the start class read from the consumer's text before placement (Stage 1 step 2)?
- **The countercontrol.** Does the argument also apply at G, where K-G gives the known answer? An argument that does not fail at G is void for T.
- **Object and measure.** Is the property of the object and measure the consumer uses (§0), and not of another axis or another Haar?
- **The competitor.** Would the same placement follow for a stationary non-Haar law in `Inv` (an H-A3 law), and does the consumer distinguish them?

For each unfavourable placement (NEEDS-H, FAILS with WITNESSED), the witness is checked one direction at a time (§A.34).

## 11. Productivity test (fixed now)

The unit is a gem iff it places some consumer strictly below the property its source states, or exposes a mixing assumption no record on `main` names; otherwise its result is record-only (coherence relabelling). Output classification: NEW, POSITIVE, ELABORATING, CONFIRMING or BORDERLINE (§A.31).

## 12. What this unit does not do

- It does not repeat, extend or re-run P8 or P8⁺, and it does not decide diffusivity of `F`, convergence in density, Cesàro convergence or convergence to Haar for the native rule at T, at G or elsewhere. It decides nothing new about the native rule's convergence; the result at G used by K-G is cited from O-ACC2.
- It adopts, weakens or replaces no premise; it proposes no posit; it does not score the physical motivation of any candidate modification.
- It changes no manuscript, frozen record, Issue, census or registry; propagation flags go to the owner.
- It establishes nothing on `main` by planning; its report is a model-written paper derivation that needs an independent non-author review before any use.

## 13. Invariant → checkpoint

| Invariant | Checkpoint |
|---|---|
| Hierarchy, consumer list, parameters, outcomes and rule fixed before any argument | This plan at the commit accepted; Stage 1 step 2 before step 3 |
| P8 and P8⁺ not repeated | G-P8; S-1; §10 countercontrol |
| Use, sufficiency and necessity kept apart; equivalences one direction at a time | §3 step 3; K-DIR; §10 |
| Objects and measures not conflated | §0; §10 |
| Physical role before mathematics | §3 step 1 |
| No premise adopted; modifications mapped only, with the §A.29 apparatus | §5; S-2; §12 |
| POSITED never counts as HOLDS | §3 step 4; §8 rule 4 |
| Controls green before the verdict | §7; §8 rule 1 |
| No computation | S-4 |
| Off-`main` support traced | §14 |
| Size within budget | S-5 |

## 14. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| P8 PLAN, EVIDENCE, REPORT at `91165c7b` (PR #1675) | §0 distinction; G-P8 (what is excluded); the statement that T4 is undecided | Provenance. The openness of T3 and T4 used by rule 3 rests on records on `main` (C-ENV D1 R3, LAW-LIFT Q3, O-ACC2 T3); no P8 lemma or theorem is used |
| P8⁺ PLAN, EVIDENCE, REPORT at `493bb7f1` (branch `research/p8plus-914-20261130`) | G-P8, including the `U`-dependent `u₀` variant of its §6.4 | Provenance; no result used |
| A3-READ at `9ee5726e` (PR #1662) | P3's routing rows B and C; R-T1's harmonic-mixing bound (S2); K-G (S3) | P3 rows B and C: support off `main`, a gap until #1662 lands, and the P3 row is reported on its on-`main` sources until then. R-T1: the bound is re-derived in the report from PY I Proposition 5, so A3-READ is provenance. K-G: the known answer rests on O-ACC2 G0 on `main`; A3-READ is provenance |
| RECFORM-2 PLAN and REPORT at `6796a9c3` (PR #1673) | Row P4; K-B | Support off `main`: P4 and K-B read RECFORM-2's own statements. A gap until #1673 lands; the report lands no earlier, or P4 and K-B are reported as provisional on that landing |
| BSM-2 PLAN at `0680073b` and REPORT at `c670a0f7` (PR #1677) | Row P5; Stage 3 class list | P5: support off `main`, a gap until #1677 lands (P5 then reported as provisional). Stage 3: definitions restated in the report, so the plan is provenance; any support-level score, from the plan or the report at `c670a0f7`, is used only once on `main` (otherwise PENDING) |
| A5-PHYS PLAN at `952d5ef1` and REPORT at `c36d498a` (branch `research/a5-phys-1049-20261130`) | Stage 3 class list | Definitions restated in the report: provenance. Scores: as for BSM-2 |
| #914 comments 7282543616, 7282165377, 7280723092, 7280089613, 7280802292 | Authority; owner background and distinctions | Provenance of authority |
