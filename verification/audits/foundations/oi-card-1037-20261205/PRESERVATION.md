# Preservation of the OI-CARD records (#1037)

**Accountable issue.** #1037. **Guiding pull request.** #1771.

**Landing basis.** AGENTS.md §A.46 item 8. The unit asks whether complete observational laws can bound the underlying physical capacity of an embedded observer's world, and under which conditions the capacity asymmetry holds or fails, without assuming total microscopic finiteness or unrestricted hidden-state extensions. Its records contain conditional, negative and positive results at stated scope, and a literature assessment with stated access limits. The owner authorized their preservation merge (owner decisions, below).

**Goal link (§A.47).** #1037: the records decide, class by class and horizon by horizon, whether complete observational knowledge bounds hidden capacity; they do not decide interventions (Stage 3), which remain deferred.

## Result and evidence layer

- **Stage 1** (`STAGE1.md`), classes K0, K1, K1-min, K2: no upper bound in extension-closed classes or at any finite horizon without a known state bound; the asymmetry fails, with exact value `ρ(L)` (the Hankel rank), only where `H = ℕ` and OC hold together: `κ_pred = ρ(L)` in K1, K1-min and the finite members of K2, `κ_min = ρ(L)` in K1, and `κ_car = ρ(L)` in K1-min under H-IC(passive). Argument A (`|Q_r| = ρ(L)`) is a standard reachable-subspace reduction (ELABORATING).
- **Stage 2** (`STAGE2.md`), classes K3, K5, K6: LOWER-ONLY in K3 and at every finite horizon in K5; in K5 at `ℕ`, UPPER-BOUND on `κ_car` for the torus members under (K5a–d) (rule known, cubic tori, `s ≥ 2`, non-point-mass product preparation), with `ℤ^d` alone in its fibre; K6 LOWER-ONLY without ledger item (x), and with (x) LOWER-ONLY at finite horizon and OPEN at `ℕ`; the #1478 pair's first differing horizon lies in `[3, 1024]`.
- **Stage 4** (`STAGE4-K5.md`, `STAGE4-FULLTEXT.md`), limited to the K5 result: **potentially new as a statement, provisional**. No source found states or implies the finitely-many-sides half; the `ℤ^d` clause is an application of standard facts; the proof assembles standard ingredients. Access: Martin–Odlyzko–Wolfram 1984 read in full; Morris–Ward 1998 abstract only (full texts refused); Hedlund 1969 not available; Shereshevsky–Afraimovich through a secondary account only.
- **Not done:** Stage 3 (interventions, K4) and the open cells (K6 with a uniform range bound at `ℕ`; anisotropic tori), deferred by owner decision.

Evidence layers: model-written paper derivations and literature assessment; each record received one independent non-author model review, recorded in its own review section. No computation, no Lean build, no manuscript change. H-IC is used only as a labelled antecedent; no premise is adopted. Nothing in these records is an established claim (§A.46 item 1).

## Exact contents and review history

Directory `verification/audits/foundations/oi-card-1037-20261205/`, at head `3d0b7089fd76c82dee576ef806cfb9619e0a4388`:

| File | Commit | SHA-256 |
| --- | --- | --- |
| PLAN.md | `cd1afc9753a8c02ee5658232a0067da37fb19f3c` | `365772ec0955de11b1d07fd69a87a7b15ff88391d0e164027949d8cb6e03673e` |
| STAGE1.md | `3679761aca30bf619fda59dda9f1ea2959181d6b` | `0556917640125c7d02c92961975897f0116f1834c03fa349da461385cc16c43a` |
| STAGE2.md | `38efed46a0435c646876db2a510b59fbd0829d5f` | `78967dde5c530e3d0f4335e555a0db024c6eb989b9959c9f1a11277f16640204` |
| STAGE4-K5.md | `cd305cfaff657266bdb3a89d202dfec719fd7979` | `e27d1d59aad96597d4c3e63934a00bb160741d56fa01ca5be6ef033e52963e0e` |
| STAGE4-FULLTEXT.md | `3d0b7089fd76c82dee576ef806cfb9619e0a4388` | `22049d86d2ddd6bd35f8a24609826fa211769e095d99be911a681374a53aad7f` |

- Plan `807c31f1`: REVISE (three blocking findings); `215bcc27`: ACCEPT WITH NITS; `cd1afc97` applies the nit.
- Stage 1 `b5fae5f7`: CONFIRMED WITH CORRECTIONS; `3679761a` applies them.
- Stage 2 `11cf6c29`: CONFIRMED WITH CORRECTIONS (1 blocking, 10 non-blocking); `38efed46` applies them.
- Stage 4 `e18de4e1`: CONFIRMED WITH CORRECTIONS (1 blocking, 4 non-blocking); `cd305cfa` applies them.
- Full-text check `aa754b4b`: CONFIRMED WITH CORRECTIONS (1 blocking, 3 non-blocking); `3d0b7089` applies them.

The verdicts and applied findings are stated in each file's review section and in the checkpoints on #1771; the full review texts are not retained in the repository or on GitHub. A normal merge commit makes every commit above reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Stage 1 and Stage 2 verdicts, including the K5 upper bound | Paper derivation with one independent model review per stage; independent verification beyond model review is outstanding for established-claim use. | #1037 | A retained independent non-model check, or a kernel proof. |
| Novelty of the K5 finitely-many-sides statement | Provisional; three of four sources not read in full. | #1037 | Full-text reading of Morris–Ward, Hedlund and Shereshevsky–Afraimovich. |
| Stage 3 (K4) and the open cells | Not executed, by owner decision. | #1037 | A separate owner authorization and its execution. |
| Full review texts | Not retained; verdicts recorded in the files and on #1771. | #1037 | Retrieval into a review record, or an owner decision. |

## Dependency trace (§A.42 item 8)

The branch merges with `main` without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Corpus sources pinned at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (`papers/Main.md`, `papers/Substratum.md`, `papers/Structure.md`, the A1-04 protocol, the #1478 result, the `OIBridge` Lean modules) | Every verdict | Support on `main` (ancestor of `main`). |
| #1634 plan at `acba4596830ecdcfa11096856cf324dac4359af7` | Scope division with #1634 | Support on `main`. |
| Record commits `807c31f1`, `215bcc27`, `cd1afc97`, `b5fae5f7`, `3679761a`, `11cf6c29`, `38efed46`, `e18de4e1`, `cd305cfa`, `aa754b4b`, `3d0b7089` | Plan, stage results and their reviews | Carried by this normal merge. |
| Issues #914, #1634, #1723 and others named in the plan | Scope and authority | Provenance; no verdict uses their content beyond the records on `main`. |
| Owner record #914 c.7439048549 | Authority | Provenance of authority. |
| Published literature (Moore; Kalman; Ho–Kalman; Hedlund; Shereshevsky–Afraimovich; Martin–Odlyzko–Wolfram; Morris–Ward; Boyle–Maass; others named in Stage 4) | Attribution and novelty assessment | External; access levels as stated in the records. |

No claim in these records rests on support off `main` once this merge lands.

## Owner decisions

Plan and execution, owner `amaybaum`, #914 c.7439048549 (2026-12-05T13:48:27Z); quoted in part:

> #1037: technical law-level, cardinality and intervention questions. […] Also authorize preparation of a bounded #1037 paper-only plan investigating whether complete observational laws can establish an upper bound on underlying physical capacity. Execution follows independent plan acceptance.

Continuation, Stage 4, full-text check and preservation, owner `amaybaum`, 2026-12-05, given in the WP-2 writer session chat (no GitHub comment); quoted:

> Continue #1037 and the existing merge queue. Leave #1723 deferred.

> I authorize #1037 Stage 4, limited to the reviewed K5 result.

> I authorize a bounded full-text literature check of the K5 finite-fibre result under #1037.

> I authorize: 1. The preservation merge of #1771 after completion of the outstanding literature review, subject to green CI and preservation of approved content.

Landing these records adopts no premise and establishes no claim.
