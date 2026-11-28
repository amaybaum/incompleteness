# Preservation of the UNIFY geometry and observer records

**Accountable issue.** [#1602][issue]. **Guiding draft.** [#1603][pr]. **Basis.** AGENTS.md §A.46 item 8.

**Goal link (§A.47).** Preserve the common-geometry comparisons and the tested boundary of what causal accessibility can establish about observational capacity, with the outstanding physical clock and record requirements. [Scoped completion][closeout]

## Result, scope and verification

UNIFY-1A compares four ways to relate the substratum, quantum operations and geometry. The supplied mathematical and physical inputs leave their ontological alternatives underdetermined. UNIFY-1B shows compatibility with a common static metric in a declared weak-field class when a lapse and calibrated clocks are supplied. Equal binned records can still leave a held-out proper-time bin unresolved. The native branch still needs a source-conditioned clock-rate map and a material clock, event and record identification on the same histories. [UNIFY-1A][one] · [UNIFY-1B][two]

The capacity result fixes the Minkowski causal diamond, waist area, proper duration and two inertial trajectories. In one pulse trial it uses an ideal arrival-time readout with stipulated retention. For every finite $N$, the tested readout with $N$ bins attains all $N$ in-window symbols with error margin $T/(16N)$. The timing precision and readout alphabet vary with $N$. The result rules out a bound depending on that geometry alone across this family of readouts. It leaves capacity for a fixed material readout open. The apparatus and pulse stresses are omitted from the fixed background. [Timing proof and scope][proof]

The reviewed source trace separates the vacuum focusing inequality from the clock-restricted area spectrum bound in Eq. (5.21d). The rank argument also needs the smooth-background sign estimate and the closed-cut limit at the same insertions. Eq. (4.29) supplies convergence for fixed external vectors, and Appendix E.3's finiteness check already uses finite dimension. Eq. (5.64) is a large-Schwarzschild asymptotic under the stated sector and trace-scaling assumptions. Using quantum rank to bound classical record distinguishability would require a physical preparation and readout map. [Null-cone analysis, v1][preprint] · [Report §3–4][rank]

**Citation correction.** The report's Eq. (D.22) reference at line 74 opens page 72 of arXiv:2611.34924v1. The normalized closed-cut state in that equation is on PDF page 71. This locator corrects the citation while retaining the reviewed report bytes. [Eq. (D.22), page 71][d22] · [Report review][proof-review]

The preservation basis is three nonredundant paper-only results with independent model review. The capacity theorem separates geometric access from a readout resource limit under an explicit ideal protocol. UNIFY-1A and UNIFY-1B retain the conceptual and weak-field dependencies that determine the scope of that comparison.

For established-claim use, independent non-model mathematical verification or reviewed formal verification of the relevant conditional arguments remains open. The source comparison remains conditional on the named preprint inputs, including justification of the closed-cut limit for the rank inference. Physical use under #1602 would require a calibrated native clock and source-conditioned rate law with record preparation, retention and readout on the same histories. A bound for material apparatus would also require accounting for its resources and backreaction. The native measurement-source and full unification obligations remain open.

## Exact reviewed files

| File | Reviewed commit and review | SHA-256 |
| --- | --- | --- |
| [UNIFY-1A.md][one] | `36e819c33efc53090d675e9e7b9cab9e9c984371` · [ACCEPT][one-review] | `79697c87169cf5c3e6cfd28b2fdcc8cf63c8dd15e30103dc7166a02993aca35f` |
| [UNIFY-1B.md][two] | `12069ab06e4fa837ba012b290c39468e3aa614c0` · [ACCEPT][two-review] | `622be59da065062b64c89d4f1e4d29cafa09a5ea48d39ccb8af9cc46e014a802` |
| [PLAN.md][plan] | `3acdc2ba8d69a113038dd8c464b0e5f48ace9095` · [ACCEPT][plan-review] | `bbedb206f315eb3b915383870a94e659d44ea1f210d1702ff0f7057daccf1f4e` |
| [REPORT.md][proof] | `857030e21fe9970ef70a29cd358ba30a97a10660` · [ACCEPT][proof-review] | `231a98e28b713b3069d835237951316d11ea1ee8651ad267ec3c20a8c98875a3` |

The draft branch reconciliation at `658e3c0ef92a0adc4eaed8bc42bfa588196b8682` has the reviewed report head as first parent and `main` at `feca0cd4368d8845ea9570f77844df19098b81d8` as second parent. The four reviewed files have identical blobs before and after reconciliation. A normal merge preserves the exact reviewed commits and their order. The report's ordinary CI passed with 26 successes and one skip. The landing candidate requires its own review and exact-head CI. [Reconciliation commit][base-merge] · [Original CI][ci]

## Dependency trace under §A.42 item 8

| Reference | Claim it supports or documents | Disposition through landing |
| --- | --- | --- |
| UNIFY-1A at `36e819c3` | Record map and comparison questions used by UNIFY-1B and the capacity paper | Support carried by the original file and commit in the candidate's ancestry. |
| UNIFY-1B at `12069ab0` | Clock-rate and physical record source gap used in the capacity plan and report | Support carried by the original file and commit in the candidate's ancestry. |
| Capacity plan at `3acdc2ba` and report at `857030e2` | Preregistered scope, proof, source analysis and order of work | Support carried by both complete reviewed files and their original commits. |
| Main, GR, SM, Substratum and cited Lean and assessment files at `942bd5ea` or `feca0cd4` | Finite-horizon representation, conditional instruments, dependency cone, area counting inputs, weak-field feasibility, common interface and common-realization scope | The technical sources are on `main` or in its ancestry at the cited versions. In particular, Main §§1.2, 3.4 and GR §§3.2, 6.2 supply the comparison to the capacity paper. |
| Native observer [#1062][observer] in UNIFY-1A §4, UNIFY-1B §§1, 4 and capacity plan §1 | The declared cut leaves the carrier, retention and readout of a physical quantity to be supplied | Support on `main` in the cited declared-cut Lean module and OBS-EMERGE report r5. The Issue locates responsibility. [Observer assessment][observer-r5] |
| Quantum apparatus [#866][apparatus] in UNIFY-1A §4 | Planning responsibility for source, controls and readout | Coordination provenance. The conditional mathematical results and interface limits are supported by the Main, GR and Lean records cited in UNIFY-1A §§1, 5. |
| Equivalence [#914][equivalence] in UNIFY-1A §4 and UNIFY-1B §4 | Planning for finite-law, source, interface and operational reconstruction obligations | Coordination provenance. The representation theorem and stated hypotheses are in Main §3.4 and `Equivalence.lean` at the UNIFY-1A pin. |
| Coordination [#1169][coord] in UNIFY-1A §4 | Planning for a common realization and its operational obligations | Coordination provenance. The paper's scope is grounded in the theorem and interface files at its pin. |
| Influence [#1245][hbd] in UNIFY-1A §4 | The causal-cone statement and the separate H-BD, H-count and H-slope inputs | Support on `main` in the cited H-BD r5 assessment, with the Issue as the planning pointer. [H-BD assessment][hbd-r5] |
| Gravity coupling [#873][g3] in UNIFY-1A §4 and UNIFY-1B §4 | Responsibility for the missing source-conditioned geometry and total conserved source | Coordination provenance. The conditional G3 comparison uses the feasibility record and GR §6.2 at the UNIFY pin. |
| Premise tracing [#944][premise] in UNIFY-1A §4 | Location of the programme's premise trace | Coordination provenance. The status comparison uses the cited common-realization paragraph of Substratum. |
| Witten/Everett [#1558][witten] in UNIFY-1A §§1, 4 | Earlier comparison of observer-dressed observables and finite matrices | Comparison provenance. The factual Type II comparison has support in the cited Main §4.4, with its original article references. The UNIFY proof arguments do not use any #1558 result. [Main comparison][main-compare] |
| OI/string bridge [#1556][string] in UNIFY-1A §4 | Earlier comparison about bulk and boundary descriptions | Comparison provenance. Its paper assessment is separately on `main`. The bounded timing and weak-field results use their declared models. [Bridge report][string-r3] |
| Chandrasekaran, arXiv:2611.34924v1 | Classical and quantum inputs in the capacity literature audit | Exact external version and equation locators. The report retains the inputs it uses and the points where additional hypotheses are needed. The independent classical argument is in report §1. [Versioned source][preprint] |
| [#1602][issue], [UNIFY-1B authorization][b-owner], [prior comparison proposal][prior], [capacity authorization][cap-owner] and its [common scope decision][common] | Accountable issue, the recorded ordering and the authorized paper scopes | Provenance of planning and authority. The exact report and plan give the substantive scope. |
| [#1603][pr] and `research/unify-1a-20261126` | Guiding draft and the branch named in the plan | Coordination provenance. The complete reviewed commit ancestry is carried by the candidate. |
| [Four exact reviews][proof-review], [report-head CI][ci] and [closeout][closeout] | Original review, check and completion history | Provenance of review and coordination. The individual exact review links are in the table above. |
| [Preparation authority][prep] and [verbatim owner record][verbatim] | Allowed custody additions, reconciliation and citation correction | Provenance of preservation preparation. |

## Landing conditions

The candidate adds the four reviewed historic files and this preservation record. A normal merge can retain the reviewed ancestry. The independent preservation review, exact-head CI, applicable A1 retirement checks and a separate recorded owner merge decision are required. Current protected-path and O-4 checks belong in the landing receipt.

[issue]: https://github.com/amaybaum/incompleteness/issues/1602
[pr]: https://github.com/amaybaum/incompleteness/pull/1603
[closeout]: https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7241400472
[one]: https://github.com/amaybaum/incompleteness/blob/36e819c33efc53090d675e9e7b9cab9e9c984371/verification/audits/foundations/unify-1a-20261126/UNIFY-1A.md#L1
[two]: https://github.com/amaybaum/incompleteness/blob/12069ab06e4fa837ba012b290c39468e3aa614c0/verification/audits/foundations/unify-1b-20261126/UNIFY-1B.md#L1
[plan]: https://github.com/amaybaum/incompleteness/blob/3acdc2ba8d69a113038dd8c464b0e5f48ace9095/verification/audits/foundations/unify-capacity-20261128/PLAN.md#L1
[proof]: https://github.com/amaybaum/incompleteness/blob/857030e21fe9970ef70a29cd358ba30a97a10660/verification/audits/foundations/unify-capacity-20261128/REPORT.md#L9-L41
[rank]: https://github.com/amaybaum/incompleteness/blob/857030e21fe9970ef70a29cd358ba30a97a10660/verification/audits/foundations/unify-capacity-20261128/REPORT.md#L43-L82
[base-merge]: https://github.com/amaybaum/incompleteness/commit/658e3c0ef92a0adc4eaed8bc42bfa588196b8682
[one-review]: https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7194983421
[two-review]: https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7195414782
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7241173015
[proof-review]: https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7241358982
[ci]: https://github.com/amaybaum/incompleteness/actions/runs/46158639775
[preprint]: https://arxiv.org/pdf/2611.34924v1
[d22]: https://arxiv.org/pdf/2611.34924v1#page=71
[observer]: https://github.com/amaybaum/incompleteness/issues/1062
[observer-r5]: https://github.com/amaybaum/incompleteness/blob/942bd5ea1fd09f4223012b0755bce2d6da07c44a/verification/programmes/oi-qm/interface/obs-emerge-1062-20261125/REPORT-r5.md#L150-L163
[apparatus]: https://github.com/amaybaum/incompleteness/issues/866
[equivalence]: https://github.com/amaybaum/incompleteness/issues/914
[coord]: https://github.com/amaybaum/incompleteness/issues/1169
[hbd]: https://github.com/amaybaum/incompleteness/issues/1245
[hbd-r5]: https://github.com/amaybaum/incompleteness/blob/942bd5ea1fd09f4223012b0755bce2d6da07c44a/verification/programmes/gravity/h-bd-1245-20261125/REPORT-r5.md#L211-L235
[g3]: https://github.com/amaybaum/incompleteness/issues/873
[premise]: https://github.com/amaybaum/incompleteness/issues/944
[witten]: https://github.com/amaybaum/incompleteness/issues/1558
[main-compare]: https://github.com/amaybaum/incompleteness/blob/942bd5ea1fd09f4223012b0755bce2d6da07c44a/papers/Main.md#L718-L725
[string]: https://github.com/amaybaum/incompleteness/issues/1556
[string-r3]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/audits/foundations/oi-string-bridge-1556-20261125/REPORT-r3.md#L27-L43
[b-owner]: https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7195257975
[prior]: https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7201594543
[cap-owner]: https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7240992376
[common]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7240989470
[prep]: https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7242783779
[verbatim]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7242667944
