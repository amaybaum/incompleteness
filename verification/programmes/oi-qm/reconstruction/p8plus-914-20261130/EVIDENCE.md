# P8⁺ under #914: the one-sided separating condition for the native LCA at T, evidence before the plan (rev 1)

**Standing.**
- Read-only evidence review for the bounded unit P8⁺. It is a model-written planning document. Nothing here is computed, proved, adopted or established on `main`.
- Rev 1 accompanies PLAN rev 1, which answers the independent review of rev 0 at `6c8c2a28`. Here it changes only the source of H1 and H2 (§2, §6). Nothing else changes.
- Base: `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`, AGENTS.md with §A.29 as amended at `6e52c68e`. Repository paths and lines refer to that commit unless another commit is named. The on-`main` records cited below are unchanged between P8's base `c0278589` and this base.
- Authority: owner `amaybaum`, #914 c.7280723092 (recorded 2026-11-30T14:01:42Z), quoting the owner's message of 2026-11-30T14:00:15Z verbatim: "Yes. I recommend increasing the execution cap from three to five lanes." and "Do not increase administrative or verification complexity merely because more investigations are running." The record states that the "Yes" answers "acceptance of the result, and a separate unit for P8⁺", and lists lane 2 as "P8⁺ (planning, then execution after independent acceptance, as for P8)". It also records: "E-ENUM remains unauthorized."
- Owner outcome definitions and lane objective, quoted verbatim: "PROVED — Establishes the sufficient condition for Haar convergence. REFUTED — Rejects P8 without necessarily rejecting Haar convergence. INCONCLUSIVE — Leaves the question unresolved. Any independently established convergence or non-convergence result should be reported separately." Lane 2 objective: "Resolve Haar convergence." Record: #914 c.7280910024, quoting owner `amaybaum`, 2026-11-30T13:57:22Z (outcome definitions) and 2026-11-30T14:00:15Z (lane objective).
- Standing owner guidance carried from P8 (#914 c.7280089613, 2026-11-30T13:36:30Z), quoted verbatim: "Preserve the distinction between: Proving P8. Refuting P8. Establishing convergence or non-convergence independently of P8. Refuting a sufficient condition does not refute the conclusion it would have established." and "Do not treat finite enumeration as proof of the general statement."
- Dependent planning: #914 c.7280802292 (2026-11-30T14:04:49Z) records the owner's "MIX-PHYS — Defer until P8⁺ reports".
- The unit is mathematics about the unchanged native rule. It adds no physical premise (#914 c.7277927374: "without introducing any new physical assumptions").

## 1. The question

At T `= (2, 1, 3)`, the native rule `φ(X, Y) = (Y, AY − X)` (`papers/SM.md:296`, `:298`) is the LCA `F` of P8 PLAN §1.
- **P8's result.** The literal hypothesis of PY II Proposition 8 (all finite `V ⊂ ℤ³ ∖ {0}`) fails for `F` and every power: for `V = E` and `R = 0`, no `N ≥ 1` admits a nonempty `E`-separating set (P8 REPORT §0, Theorem R).
- **What PY's proof consumes.** Only `V = (U − u₀) ∖ {0}` for a point `u₀` of the character's support that may be chosen freely. With `u₀` the lexicographic minimum, `V` lies in the lexicographically positive half-space (P8 REPORT §7.3).
- **The question.** Does P8⁺, the hypothesis restricted to finite `V` in that half-space, hold for `F` or a power?
- **What it decides.** If it holds, and the `u₀` step is reproduced, `F` at T is diffusive, and PY II Theorem 3 gives convergence to Haar in density and in Cesàro mean from every Bernoulli start; A3 at T routes to row C. If it fails, that route closes and diffusivity stays undecided.

## 2. Inputs read

| Input | Where | Standing | Content used |
|---|---|---|---|
| P8 PLAN rev 1.1 | `research/p8-914-20261130` at `ab365e20` (off `main`; PR #1675) | Independently accepted plan | §1: objects, coefficient tests, PY definitions, reductions. §2: consequence chain; REFUTED-DIFFUSIVITY and NON-HAAR-LIMIT-POINTS forms. §4: controls. §9, §10 |
| P8 EVIDENCE rev 1.1 | same, at `ab365e20` | Planning record | Literature and internal search, reused (§3, §4 below) |
| P8 REPORT | same, at `91165c7b` | Independently reviewed; accepted by the owner (#914 c.7280723092) | §1: controls green; §1.6, H1 and H2 re-read. §2: L0–L3, L3′ proved. §3: Lemma N, Theorem R proved. §4: L5 proved. §7.2: Example 10 cross-check. §7.3: the `u₀` step. §8: P8⁺ statement, case (a) binds, the `N = 3` witness |
| A3-READ | `research/recform-914-20261130` at `9ee5726e` (off `main`) | Accepted (#914 c.7277927374) | S1, S2: H1, H2 MET-BY-CITATION, as re-read in P8 REPORT §1.6. S3: the mover at G |
| RECFORM-2 REPORT | `research/recform2-914-20261130` at `6796a9c3` (off `main`) | Accepted (#914 c.7279706105) | Q-B and SF-3, as restated conditional on diffusivity in P8 REPORT §0 |
| O-ACC2 | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md` | On `main` | S1⇐ (`:60-87`), used in consequence link 3 |
| LAW-LIFT | `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md` | On `main` | Q3 (`:214`): A3 INCONCLUSIVE |
| C-ENV | `verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/REPORT.md` | On `main` | D1 (`:242-248`): asymptotic randomization open |

## 3. Literature

| Source | Status | Statement used |
|---|---|---|
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata, II", Ergodic Theory Dynam. Systems 24 (2004) 1961–1980, arXiv:math/0108083 | Full text confirmed online (P8 EVIDENCE §3); quoted in P8 REPORT from §4, pp. 8–10 | Definitions of diffusive and V-separating; Proposition 8 and its proof ("Fix u0 ∈ U and let V = {u − u0 ; u ∈ U \ {u0}}"); Theorem 3; Example 10 ("it suffices to prove that F² is diffusive. So, fix V = (0 . . . 2V] ⊂ Z", sites with "ϕ^{(2j)}_{2w} ≠ 0 ≠ ϕ^{(2j−2)}_{2w}"); the remark that diffusivity of `F^K` implies diffusivity of `F`. Execution re-reads the proof of Proposition 8 and the shift convention from the full text |
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata" (I), ETDS 22 (2002), arXiv:math/0108082 | Confirmed online (A3-READ) | Prop. 5 and 6 (Bernoulli harmonic mixing), behind H2 |
| Lucas' theorem mod 2 | Standard [O] | Behind L5 and Example 10's coefficients |

## 4. Internal search (§A.19)

`git grep -i` over `papers/`, `book/` and `verification/` at `c5f36e50` for `P8⁺`, `P8+`, `V-separating`, `lexicographic minimum`, `lexicographically positive`, `half-space` and `diffusiv`:
- No record on `main` states P8⁺, uses V-separating sets, or proves or refutes diffusivity of the native LCA at any `d ≥ 2`.
- `half-space` hits concern unrelated objects (boundary spectral measures in `papers/GR.md`, the Bisognano–Wichmann lemma in `papers/SM.md`, and audit records about them).
- `diffusiv` hits on `main` are C-ENV, LAW-LIFT, O-ACC2 and BSM-1's evidence, which cite Pivato–Yassawi and leave asymptotic randomization open; `phase1-post-a1-obstructions-20261127/REPORT-r3.md:216`, which states PY's hypotheses as unestablished for the rule; and an unrelated use in `papers/Structure.md:1277`.
- P8's records (off `main`) are the only records that define P8⁺.

## 5. What is reused, and on what standing

| Item | Source | Standing | Use in this unit |
|---|---|---|---|
| L0–L3, L3′ | P8 REPORT §2 | Proved, exact algebra; reviewed | Cited |
| Lemma N, Theorem R | P8 REPORT §3 | Proved, exact algebra + paper derivation; reviewed | Cited; Theorem R is countercontrol C-R; case (a) is obstacle O1 |
| L5 | P8 REPORT §4 | Proved, paper derivation; reviewed | Cited for the density step |
| The `N = 3` witness | P8 REPORT §8 | Exact algebra | Positive instance C-W3; obstacle O4 |
| Controls C-EX10, C-G, C-HAND, C-AUT, C-SPLIT, C-H12 | P8 REPORT §1 | Green | Reused for the same objects (§A.41) |
| The `u₀` step | P8 REPORT §7.3 | Paper derivation, stated briefly | Motivation only; Lemma U reproduces it in full from PY II |
| Example 10 cross-check | P8 REPORT §7.2 | Exact algebra + [O] | Known answer of C-EX10⁺; obstacle O3 |

## 6. Off-`main` references (§A.42 item 8)

The full trace is PLAN §13. In summary:

| Reference | Attached to | Classification |
|---|---|---|
| P8 PLAN, EVIDENCE at `ab365e20`; P8 REPORT at `91165c7b` (PR #1675) | Objects, reused lemmas, controls, obstacles, consequence forms | Support off `main`: a gap until #1675 lands; this unit's records land no earlier |
| P8 REPORT §7.3, §7.4 | Lemma U motivation; disclosure | Provenance |
| P8 REPORT §1.6 at `91165c7b` | H1, H2 (consequence link 2) | Support off `main`: a gap until #1675 lands |
| A3-READ at `9ee5726e` | Origin of H1, H2 | Provenance; link 2 rests on P8 REPORT §1.6 |
| RECFORM-2 REPORT at `6796a9c3` | Consequence link 3 | Provenance for the consequence; a gap until it lands |
| #914 c.7280723092, c.7280089613, c.7277927374, c.7280802292, and the record of the outcome definitions | Authority; outcome definitions; E-ENUM status; MIX-PHYS | Provenance of authority |
| Pivato–Yassawi I, II | Definitions and theorems | External literature; support |
