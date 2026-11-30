# P8 under #914: diffusivity of the native LCA at T, evidence before the plan (rev 1.1)

**Standing.**
- Read-only evidence review for a proposed bounded unit, P8. It is a model-written planning document. Nothing here is computed, proved, adopted or established on `main`.
- Rev 1 answers nit 11 of the independent review of rev 0 at `bd61c5a2`: owner quotes are now direct, and the owner's further guidance is added. Nothing else changes.
- Rev 1.1 applies nit N1 of the acceptance of rev 1 at `9c9fa618`: the owner's guidance is cited from its GitHub record. Nothing else changes.
- Base: `main` at `c0278589d29a0b6eede749cb48096f367d629add`, AGENTS.md with §A.29 as amended. Repository paths and lines refer to that commit unless another commit is named.
- Authorization: owner `amaybaum`, #914 c.7279706105 (2026-11-30T13:20:36Z). Quoted verbatim:
  - "Approve P8 planning as the next scientific investigation, followed by execution once its plan passes independent review."
  - "However, failure to prove P8 does not settle these questions negatively. Distinguish a proof, a counterexample and an inconclusive investigation."
  - "Maintain the three-lane cap. Targeted verification continues, P8 proceeds, and no other new execution is authorized."
  - The record names the writer: "P8 planning: Claude."
- Earlier owner record: #914 c.7277927374 (2026-11-30T12:05:19Z), "P8: Queue as a bounded mathematical investigation … failure to prove P8 must not be interpreted as evidence that convergence to Haar fails. It would leave the question unresolved."
- #914 c.7277927374, quoted verbatim: "P8 is worth investigating because it addresses a precise mathematical question and could close an outstanding part of #1059 without introducing any new physical assumptions." The unit is mathematics about the unchanged native rule. It adds no physical premise, so §A.29's physical-assumption clause does not apply.
- Owner decision record: owner `amaybaum`, #914 c.7280089613 (2026-11-30T13:36:30Z), quoted verbatim: "P8 — Proceed following independent acceptance." "Preserve the distinction between: Proving P8. Refuting P8. Establishing convergence or non-convergence independently of P8. Refuting a sufficient condition does not refute the conclusion it would have established." In a later message of the same record: "Complete the three preregistration corrections and proceed with execution after independent acceptance." The same record keeps the bounded enumeration deferred: "Start with the paper-only mathematical approach. If it stalls at a specific combinatorial obstacle, consider bounded enumeration to help identify patterns or counterexamples." and "E-ENUM remains unauthorized."

## 1. The question

At T `= (q, α, d) = (2, 1, 3)`, write the native rule `φ(X, Y) = (Y, AY − X)` (`papers/SM.md:296`, `:298`) as a first-order LCA `F` on the pair alphabet `𝒜 = (ℤ/2)²` over `ℤ³`.
- **The question.** Is `F` diffusive in the sense of Pivato–Yassawi II? P8 is the sufficient condition of their Proposition 8 at T.
- **If P8 holds.** Pivato–Yassawi II Theorem 3, with hypotheses H1 and H2 already MET-BY-CITATION (A3-READ §3), gives Cesàro convergence to product Haar from every Bernoulli start.
- **What it decides.** A3 at T: routing row C instead of row B.
- **Who depends on it.** RECFORM-2 scores Q-B and SF-3 as conditional on P8.

## 2. Inputs read

| Input | Where | Standing | Content used |
|---|---|---|---|
| A3-READ | `research/recform-914-20261130` at `9ee5726e` (off `main`) | Model-written reading; reviewed; owner accepted (#914 c.7277927374) | §1: the LCA coefficients; `M² = ΔM + I`; `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`; parity of degree; the diagonal/antidiagonal automorphism test. §2: verbatim definitions and theorems. §3: H1, H2 MET-BY-CITATION; H3a to H3c NOT-MET; H3d STEP-NEEDED (P8); S3, the rank-2 mover character at G; S5, no Lemma 4 splitting. §4: row B |
| RECFORM-1 REPORT | `9ee5726e` (off `main`) | Accepted | Context: E1, P1, the tuples T and G |
| RECFORM-2 REPORT | `research/recform2-914-20261130` at `6796a9c3` (off `main`) | Accepted by the owner (#914 c.7279706105) | Q-B HOLDS-CONDITIONAL-ON-P8, by P8 + PY Theorem 3 ⇒ B-strong. SF-3 CONDITIONAL-ON-P8 |
| O-ACC2 | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md` | On `main` | S1⇐ (`:60-87`): a Haar A3 limit is null. G0 (`:133-150`): movers at G |
| LAW-LIFT | `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md` | On `main` | Q3 (`:214`): A3 INCONCLUSIVE, limit unproved |
| C-ENV | `verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/REPORT.md` | On `main` | D1 (`:242-248`): asymptotic randomization open; it needs the Pivato–Yassawi diffusivity hypothesis |
| R1-INF | `verification/audits/foundations/r1-inf-20261119/RESULT.md` | On `main` (stale header noted in BSM-1) | Prop. 6 (`:212-231`): movers at G; Kari–Taati Theorems 41, 42; the conserved-density question at `d ≥ 2` is "not determined" |

## 3. Literature

| Source | Status | Statement used |
|---|---|---|
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata, II", Ergodic Theory Dynam. Systems 24 (2004) 1961–1980, arXiv:math/0108083 | Full text confirmed online on 2026-11-30 (RECFORM-1 A3-READ) | Definitions of harmonic mixing and diffusive; Theorem 3; Proposition 8 with the definition of V-separating; Lemma 4; §4's reduction to `(ℤ/q)^J`; Example 10; the remark that diffusivity of `F^K` for some `K > 0` implies diffusivity of `F`, and that a cofinal family of `V` suffices |
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata" (I), ETDS 22 (2002), arXiv:math/0108082 | Confirmed online (A3-READ) | Prop. 5 and 6 (Bernoulli harmonic mixing); Theorem 12; the remark that LCA over `ℤ/p` are not diffusive in the strong sense along `p^n` (rescaling) |
| J. Kari, S. Taati, J. Stat. Phys. 160 (2015) 1198–1243, arXiv:1311.2319 | Confirmed online (A3-READ) | Theorems 41 and 42: context only. They concern invariance of equilibrium measures, not limits |
| Lucas' theorem on binomial coefficients mod 2 | Standard [O], cited from memory | Used in route L5 and the controls |

## 4. Internal search (§A.19)

`git grep -i` over `papers/`, `book/` and `verification/` at `c0278589` for `diffusiv`, `Fibonacci`, `Lucas`, `V-separating` and `harmonically mixing`:
- A3-READ is the only record that defines P8. It is off `main`.
- C-ENV, LAW-LIFT and BSM-1 cite Pivato–Yassawi and leave asymptotic randomization open.
- The `native-y-continuation-20261024` records use "Lucas parity" for binomial coefficients of the native spine dynamics, for example `herald_v10/review/REPORT.md:42-44`. That setting is a nonlinear construction and a different object. It is noted, not used. Whether its Lucas-parity lemmas transfer is not assumed.
- No record on `main` proves or refutes diffusivity of the native LCA at any `d ≥ 2`.

## 5. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| A3-READ at `9ee5726e` | The P8 statement, the coefficient form, H1/H2 and S3 | Support off `main`; a gap until it lands with or before P8 |
| RECFORM-2 REPORT at `6796a9c3` | The downstream consequences listed in PLAN §2 | Provenance for the consequences; a gap until it lands |
| #914 c.7279706105, c.7277927374, c.7280089613 | Authority; outcome distinctions; execution authority | Provenance of authority |
| Pivato–Yassawi I, II; Kari–Taati | Definitions and theorems | External literature, confirmed online |
