# RECFORM-2 under #914: H-PH as a named candidate posit for record formation, evidence before the plan (rev 0)

**Standing.**
- Read-only evidence review for a proposed bounded unit, RECFORM-2. Model-written planning document. Nothing here is computed, derived beyond what is quoted, adopted or established on `main`.
- Base: `main` at `77ae508d71853cc183830bfec8373ce1a632bcc8` (AGENTS.md with the amended §A.29). Repository paths and lines refer to that commit unless a different commit is named.
- Authorization: owner `amaybaum`, 2026-11-30, recorded at #914 c.7278145390. The owner's words (quoted verbatim from that record):
  - "Authorize preparation of the research plan under the amended §A.29, once #1670 lands."
  - "Introduce H-PH as a named candidate physical posit: a low-entropy initial condition that supplies the resource necessary for record formation."
  - "The two model-internal predictions are promising, but their independence, scope and ability to distinguish H-PH from alternative hypotheses must be established. Do not classify H-PH as empirically validated."
  - "Planning is authorized. Adoption of H-PH into OI and execution remain subject to separate approval."
  - "However, do not immediately assume that two fundamentally distinct probability laws are necessary. Investigate whether stationary typicality and non-stationary recording conditions could arise within a single underlying probabilistic framework."
  - "Do not start P8 or BSM-2 planning yet."
- Further owner requirements (`amaybaum`, 2026-11-30, relayed by the coordinating session, verbatim): "H-PH supplies a physical resource rather than assuming successful record formation. Its predictions distinguish it from competing hypotheses. The single probabilistic framework remains an open question. Failure to construct persistent records is an admissible scientific outcome. The investigation should ultimately explain not merely how information can be stored, but how it can become a persistent, physically accessible record." A GitHub record of this relay is to be cited when the plan lands (§A.42 item 7).
- Owner guidance on W3 (`amaybaum`, 2026-11-30, #1245 c.7277618675 as recorded in #914 c.7277927374): "Do not retrospectively strengthen W3 to exclude the favourable example. Preserve the original criterion and document its weakness. Any improved criterion should be justified independently before a subsequent investigation."

## 1. AGENTS.md §A.29 as amended (read at `77ae508d`)

- The Layer-0 test: "state *in advance* the existing results the revision preserves (these become its controls); deliver at least one independent prediction or postdiction beyond the problem it was built to fix; reject any variant that can be adjusted to fit any outcome."
- The posit clause: every posit of the substratum model, "the measure selection" included, "is a hypothesis that may be false"; a posit added because the framework needs it is judged by the Layer-0 test.
- The new bullet "Introduce, then challenge": introduce assumptions explicitly when they enable progress; "record which results depend on each, and subsequently investigate their necessity, sufficiency, derivability and eliminability"; "Each introduced assumption is a named hypothesis with a stated status"; "Never present an assumed result as an independently derived result."

An initial law is a measure-selection posit, so H-PH falls under the Layer-0 test.

## 2. Inputs read

| Input | Where | Standing | Content used |
|---|---|---|---|
| RECFORM-1 rev 1 `REPORT.md`, `A3-READ.md`, `PLAN.md` | branch `research/recform-914-20261130` at `9ee5726e` (off `main`) | Model-written paper derivation; independent model review REVISE at `24dbc8ea`, targeted re-review accepted; owner accepted results and verdict (#914 c.7277927374) | The objects, criteria W0–W3, P, H, R (Rd1–Rd4), N and IL list (PLAN §§1–3). Theorem E1, Theorem P1, Prop. W2 (the star write at `|1−2p| ≥ y*`, `y* ∈ (0.519, 0.520)`), Lemma H0, C5. The disclosed W3 weakness: the star write's consumption holds only through a self-excluding marker, and at `t_w = 0` the conditioned law is C2's prepared start up to W0's excess. A3-READ: row B; P8 named; S3 at G (mover character of rank 2; Fourier coefficient `(1−2p)²` for every `N`) |
| Cross-thread planning pass | #914 c.7278145390 | Model-written planning document, corrected | Row T2 (H-PH, H-A3, rejection criterion T2(f), predictions T2(e)); T3 (H-P4, AW-PASS-1); T4 (H-OBS-FORM, "cannot yet be stated independently of its target"); unit U1; AW-PASS-1 |
| O-ACC2 | `verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/REPORT.md` | On `main`, preserved record | S1⇐ (`:60-87`): invariant laws with independent slices give no value channel. T4 (`:113-125`): noise selects only Haar. G0 (`:133-150`): movers at G |
| BSM-1 | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md` | On `main`, preserved record | Label (ii) (`:34-39`; rule 4 `:41`): "The dynamics constrains the admissible laws to `Inv_⟨F⟩` without …" selecting one. On S-inf every listed selector gives product Haar (`:58`). Mechanism (b), observer formation, untested |
| `papers/Main.md` | `:768` | Manuscript | The anti-Boltzmann-brain corollary: a local fluctuation within an equilibrium neighbourhood fails the timescale form of C2 |
| `papers/Substratum.md` | `:58`, `:407` | Manuscript | The rule has no arrow; the direction of coarse-grained entropy increase rests on a low-entropy or product boundary condition; on an infinite carrier an incoming low-entropy supply is not excluded; the record arrow is fixed by a non-stationary preparation and the observer's orientation convention |
| MR-1 Lemma R | `verification/programmes/oi-qm/reconstruction/measurement-record-formation/preregistration.md:177-179` | Frozen preregistration | Register-only reset is impossible for a bijection |
| Decision N | #1245 c.7276768866, c.7277618675 (summarized in #914 c.7278145390) | Owner decision | E3 is a named, unjustified posit; every E3-dependent result stays conditional |

## 3. What the inputs jointly bear on (no new argument)

1. **The resource is located, not produced.** P1 (RECFORM-1 §5): along an IL-2 trajectory, `D_t(W) ≤ D_0(W)` for every window and time. Any record under IL-2 spends readiness supplied by the start. IL-3 transport can raise a window's readiness (shown at G), which is still start-supplied.
2. **A write exists only at the robust grade, and only so far at the start tick.** E1 excludes exact two-sided copies under full-support laws. The one robust write found (Prop. W2) is at `t_w = 0`. Its consumption is met only by a marker bit, and conditioning on its ready event is a prepared register up to excess.
3. **Persistence and access are untouched.** H requires `τ_g ≥ 3` with the source at baseline (Lemma H0). R requires a read through the register (Rd3). Both are OPEN at every value in RECFORM-1.
4. **Stationary typicality gives no record.** AW-PASS-1: the selectors of BSM-1 pick Haar on S-inf; under Haar, S1⇐ and RECFORM C1 give no record. The planning pass concluded that a typicality law and a resource law differ. The owner directs that this conclusion not be assumed.
5. **The two predictions as first stated are restatements.** The planning pass's "record budget" is P1's per-time bound, and its "two-sided arrow" is C5's mirror symmetry. Each needs a stronger form to count as independent (PLAN §3.2).
6. **At G readiness is renewable.** By A3-READ S3, the mover cylinder `{a_0 = 0}` has the same probability `(1+ε²)/2` at every time under the IL-2 start. P1 still holds at G. So "non-renewable stock" is a property of the rule at hand, not of P1.

## 4. Literature

| Source | Status of the bibliographic record | Statement used | Use |
|---|---|---|---|
| S. M. Carroll, J. Chen, "Spontaneous inflation and the origin of the arrow of time", arXiv:hep-th/0410270 | Title and authors confirmed by the arXiv API on 2026-11-30; content cited from memory | Arrows of time pointing away from a minimum-entropy point on both sides | Context for the two-sided arrow (PLAN §3.2) and for H-FLUC |
| J. Barbour, T. Koslowski, F. Mercati, "Identification of a gravitational arrow of time", Phys. Rev. Lett. 113 (2014) 181101, arXiv:1409.0917 | Confirmed by the arXiv API on 2026-11-30 (journal reference, DOI); content cited from memory | A "Janus point" with arrows pointing away from it on both sides | Context for the two-sided arrow |
| D. Z. Albert, *Time and Chance* (2000) | Cited from memory | The Past Hypothesis as a low-entropy macrostate condition on a single probability measure | Context for SF-1 (PLAN §5) |
| P. Diaconis, D. Freedman, "Finite exchangeable sequences", Ann. Probab. 8 (1980) 745–764 | Cited from memory | Uniform laws on sequences with fixed counts are close to i.i.d. on small blocks | Candidate input for SF-1; to be confirmed before use |
| Pivato–Yassawi II (arXiv:math/0108083) | Confirmed online in RECFORM-1 A3-READ | Theorem 3: diffusive LCA plus harmonically mixing start gives Cesàro convergence to Haar | The P8 conditional (PLAN §3.2, §5) |
| Wolpert–Kipper 2024; Rovelli 2022 | Confirmed in RECFORM-1 EVIDENCE §5 (bibliographic records) | Time-symmetric memory types; separation and thermalization as sufficient conditions for traces | Context only |

None of these is used as support for a verdict. Any use in execution requires confirming the statement first.

## 5. Internal novelty search (§A.19)

`git grep` over `papers/` and `verification/` at `77ae508d`, Markdown only, for: `H-PH`, `past hypothesis`, `Past Hypothesis`, `two-sided`, `Janus`, `record budget`, `equivalence of ensembles`, `macrostate`.
- `H-PH` and `record budget` appear on `main` in no record. They are named only in #914 c.7278145390 and in RECFORM-1 rev 1 (off `main`).
- `past hypothesis` occurs in the A1-exit audits and the manuscripts as context (RECFORM-1 EVIDENCE §6).
- No record on `main` treats a single probability law whose stationary sector is Haar typicality and whose non-stationary sector supplies readiness.

"New" in the plan means only this.

## 6. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-1 rev 1 at `9ee5726e` | E1, P1, W2, H0, C5, W3 weakness, A3-READ S3 and P8: preserved results and known answers | Support off `main`: a gap until RECFORM-1 lands, with or before RECFORM-2 |
| #914 c.7278145390, c.7277927374; #1245 c.7277618675, c.7276768866 | Authority, ranking, Decision N, W3 guidance | Provenance of authority, quoted with author and date |
| Coordinator-relayed owner requirements | Plan §0, §8 | Provenance of authority; GitHub record to be cited at landing |
| Literature (§4) | Context and SF-1 candidate input | External; provenance only until confirmed |
