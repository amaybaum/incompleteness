# RECFORM-2 under #914: H-PH as a named candidate posit for record formation, evidence before the plan (rev 1.2.1)

**Standing.**
- Read-only evidence review for a proposed bounded unit, RECFORM-2. Model-written planning document. Nothing here is computed, derived beyond what is quoted, adopted or established on `main`.
- Rev 1 answers the independent review of rev 0 at `92e6afbd` (REVISE: RC-1 to RC-9, N1 to N10). The evidence changes are:
  - the GitHub record of the owner's requirements (N9);
  - the IC-B note in §3 item 6, now worded as a fact about H-PH(2) at G (RC-1);
  - §3 item 7 (RC-4).
- Rev 1.2 adds the owner record for plan rev 1.2 and D-1/D-2, and answers RC-B and N-3 of the review of the first rev 1.2 draft at `c00ec5bc`. It adds the rows for `papers/GR.md` Theorem A.6, `papers/Substratum.md` §5.4, `book/ch18-beyond.md` §18.8 and `papers/Complexity.tex:756-761` to §2, the Penrose row to §4, and the wider search to §5. Nothing else changes.
- Rev 1.2.1 aligns §6's owner-records row with PLAN §14 (nit 5 of the acceptance of rev 1.2 at `45509b2a`). Nothing else changes.
- Base: `main` at `77ae508d71853cc183830bfec8373ce1a632bcc8`. Repository paths and lines refer to that commit unless a different commit is named.
- Authorization: owner `amaybaum`, 2026-11-30, #914 c.7278145390. Quoted verbatim from that record:
  - "Authorize preparation of the research plan under the amended §A.29, once #1670 lands."
  - "Introduce H-PH as a named candidate physical posit: a low-entropy initial condition that supplies the resource necessary for record formation."
  - "The two model-internal predictions are promising, but their independence, scope and ability to distinguish H-PH from alternative hypotheses must be established. Do not classify H-PH as empirically validated."
  - "Planning is authorized. Adoption of H-PH into OI and execution remain subject to separate approval."
  - "However, do not immediately assume that two fundamentally distinct probability laws are necessary. Investigate whether stationary typicality and non-stationary recording conditions could arise within a single underlying probabilistic framework."
  - "Do not start P8 or BSM-2 planning yet."
- Owner requirements, #914 c.7278518855 (`amaybaum`, 2026-11-30T12:29:51Z), quoted verbatim: "H-PH supplies a physical resource rather than assuming successful record formation. Its predictions distinguish it from competing hypotheses. The single probabilistic framework remains an open question. Failure to construct persistent records is an admissible scientific outcome. The investigation should ultimately explain not merely how information can be stored, but how it can become a persistent, physically accessible record." The record adds: "They do not authorize execution or the adoption of H-PH."
- Owner decision record #914 c.7278823197 (`amaybaum`, 2026-11-30T12:42:58Z), quoted verbatim:
  - item 3: "RECFORM-2 rev 1.2 — Approved. Add Q-PM and assess H-PH against the three support levels. In particular, investigate whether the low-entropy initial condition has physical motivation independent of the need to produce records."
  - item 4: "D-1 and D-2 — Keep both MARKER-ONLY and AT-START. Retain them as candidate improved criteria, with precise definitions. W3 remains unchanged, and previous results must not be retrospectively reclassified."
  - item 5: "D-3 — Conditional execution approval. Proceed once rev 1.2 passes independent review, including its Layer-0 and physical-motivation assessments. H-PH remains a provisional hypothesis, not an adopted OI posit."
  - "An independent prediction is not itself empirical confirmation. Likewise, mathematical consistency is not itself physical justification."
  - The record states: "Writer: Claude, the plan's writer, with an independent non-author reviewer."
- Owner guidance on W3 (#1245 c.7277618675, recorded in #914 c.7277927374): "Do not retrospectively strengthen W3 to exclude the favourable example. Preserve the original criterion and document its weakness. Any improved criterion should be justified independently before a subsequent investigation."

## 1. AGENTS.md §A.29 as amended (read at `77ae508d`)

- **The Layer-0 test:** "state *in advance* the existing results the revision preserves (these become its controls); deliver at least one independent prediction or postdiction beyond the problem it was built to fix; reject any variant that can be adjusted to fit any outcome."
- **Measure selection is a posit.** The posit ledger, "the measure selection" included, holds hypotheses that may be false.
- **"Introduce, then challenge":** introduce assumptions explicitly; "record which results depend on each, and subsequently investigate their necessity, sufficiency, derivability and eliminability"; "Never present an assumed result as an independently derived result."

An initial law is a measure-selection posit, so H-PH falls under the Layer-0 test.

## 2. Inputs read

| Input | Where | Standing | Content used |
|---|---|---|---|
| RECFORM-1 rev 1 `REPORT.md`, `A3-READ.md`, `PLAN.md` | branch `research/recform-914-20261130` at `9ee5726e` (off `main`) | Model-written paper derivation; review REVISE at `24dbc8ea`, targeted re-review accepted; owner accepted results and verdict (#914 c.7277927374) | Objects and criteria (PLAN §§1–3); E1, P1, Prop. W2, Lemma H0, C5; the star family's failure for `0 < |ε| < y*` and at G; the W3 weakness; A3-READ row B, P8 and S3 |
| Cross-thread planning pass | #914 c.7278145390 | Model-written planning document | Rows T2, T3, T4; U1; AW-PASS-1 |
| O-ACC2 | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md` | On `main` | S1⇐ (`:60-87`), T4 (`:113-125`), G0 (`:133-150`) |
| BSM-1 | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md` | On `main` | Label (ii) (`:34-41`); Haar on S-inf for every listed selector (`:58`) |
| `papers/Main.md` | `:768` | Manuscript | Anti-Boltzmann-brain corollary |
| `papers/Substratum.md` | `:58`, `:407` | Manuscript | No arrow in the rule; low-entropy or product boundary condition; incoming supply not excluded on an infinite carrier; record arrow fixed by a non-stationary preparation |
| `papers/GR.md` Theorem A.6 | `:779-783`, cited at `:607` | Manuscript | Sector-entropy inequality: from a product state at `t = 0` under `U_φ`, the summed sector entropies are bounded below by their `t = 0` value at every earlier and later time; two-sided, not monotone; the generalized second law is open (`:785`) |
| `papers/Substratum.md` §5.4 | `:399-411` | Manuscript | The arrow as a third projection; observer exclusion is time-symmetric; the thermodynamic arrow rests on a low-entropy or product boundary condition, with Theorem A.6 as a two-sided bound (`:407`); the direction along the horizon clock is imposed by the observer, not derived |
| `book/ch18-beyond.md` §18.8 | `:194` onward; `:326` | Book | The arrow is traced to the partition's low-entropy initial state (a Boltzmann-type account); the thermodynamic–cosmological alignment is open; the arrow "is not directly testable as a framework prediction" |
| `papers/Complexity.tex` | `:756-761` | Manuscript source | Same incoming-supply statement as `papers/Substratum.md:58`, which is the maintained Markdown source |
| MR-1 Lemma R | `verification/programmes/oi-qm/reconstruction/measurement-record-formation/preregistration.md:177-179` | Frozen | No register-only reset under a bijection |
| Decision N | #1245 c.7276768866, c.7277618675 | Owner decision | E3 is a named, unjustified posit |

## 3. What the inputs jointly bear on (no new argument)

1. **The resource is located, not produced.** By P1, readiness along H-PH(2) never exceeds its start value. IL-3 transport can raise a window's readiness (at G), which is still start-supplied.
2. **The one write found is limited.** It is robust, at `t_w = 0`, with consumption met only through a marker. The star family fails for `0 < |ε| < y*` and at G.
3. **Hold and read are open.** H needs `τ_g ≥ 3` with the source at baseline (H0). R needs a read through the register (Rd3). Both are OPEN everywhere in RECFORM-1.
4. **Stationary typicality gives no record.** AW-PASS-1: under Haar there is no record. The owner directs that "two laws are needed" not be assumed.
5. **The planning pass's predictions are restatements.** Its budget restates P1, and its arrow restates C5.
6. **Readiness is renewable at G.** At G, H-PH(2) itself keeps the mover-cylinder excess at `ε²/2` forever (A3-READ S3) while P1 holds. Non-renewability is therefore a property of H-PH together with the rule's mixing, not of H-PH alone.
7. **Two competitors have no law on the unchanged rule.** A maintained supply (H-SUP) and a time-asymmetric supply (H-ARR) have no law on `main`. Their predictions can only be stipulated. H-A3 (a stationary non-Haar law) and H-FLUC (Haar) are laws in the model.

## 4. Literature

| Source | Record status | Statement used | Use |
|---|---|---|---|
| Carroll, Chen, arXiv:hep-th/0410270 | Title and authors confirmed (arXiv API, 2026-11-30); content from memory | Two-sided arrows from an entropy minimum | Context (H-FLUC; A2S) |
| Barbour, Koslowski, Mercati, PRL 113 (2014) 181101, arXiv:1409.0917 | Confirmed (arXiv API); content from memory | Janus point | Context |
| Albert, *Time and Chance* (2000) | From memory | Past Hypothesis as a macrostate condition on one measure | Context (SF-1) |
| Penrose, "Singularities and time-asymmetry", in *General Relativity: An Einstein Centenary Survey* (1979) | From memory | Low gravitational entropy of the early universe as the origin of the thermodynamic arrow | Context for PM-1 only; to be confirmed before use |
| Diaconis, Freedman, Ann. Probab. 8 (1980) 745–764 | From memory | Fixed-count uniform laws are close to i.i.d. on small blocks | SF-1 input; to be confirmed before use |
| Pivato–Yassawi II, arXiv:math/0108083 | Confirmed online (RECFORM-1 A3-READ) | Theorem 3: convergence to Haar along a density-one set `J` and in Cesàro mean | The P8 conditional for B and SF-3 |
| Wolpert–Kipper 2024; Rovelli 2022 | Bibliographic records confirmed (RECFORM-1 EVIDENCE) | Memory types; traces | Context only |

None of these is used as support for a verdict.

## 5. Internal novelty search (§A.19)

`git grep` over `papers/` and `verification/` at `77ae508d`, Markdown only, for `H-PH`, `past hypothesis`, `Past Hypothesis`, `two-sided`, `Janus`, `record budget`, `equivalence of ensembles`, `macrostate`.
- `H-PH` and `record budget` occur in no record on `main`.
- No record treats a single law with a Haar stationary sector and a readiness-supplying non-stationary sector.
- Rev 1.2 widens the search to `papers/`, `book/` and `verification/` (Markdown, plus `papers/*.tex` for PM-2), adding `arrow of time`, `low-entropy`, `product state`, `boundary condition`, `incoming supply` and `spatial infinity`. It finds GR Theorem A.6, Substratum §5.4, book §18.8 and `papers/Complexity.tex:756-761` (§2). Whether any of these links a physical-motivation candidate to H-PH in OI variables is not decided here; it is scored at execution (PLAN §4.2).

## 6. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-1 rev 1 at `9ee5726e` | Criteria, preserved results, known answers | Support off `main`; a gap until it lands, with or before RECFORM-2 |
| #914 c.7278145390, c.7277927374, c.7278518855, c.7278823197; #1245 c.7276768866, c.7277618675 | Authority, requirements, ranking, D-1/D-2, conditional execution approval, Decision N, W3 guidance | Provenance of authority, quoted with author and date |
| Reviews of rev 0 at `92e6afbd` and of the first rev 1.2 draft at `c00ec5bc` | Rev 1 and rev 1.2 changes | Provenance |
| Literature (§4) | Context; SF-1 and PM-1 inputs | External; provenance until confirmed |
