# Preservation of the OI-QM-APPROX-2 result

**Accountable issue.** [#1216][i1216]. **Guiding pull request.** [#1686][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped paper result with its evidence review, plan, checkpoints, verdict and history. For each named candidate principle, under a named access extension, this unit decides three things: whether the candidate supplies the δ-forms for the observer's theory T_R with an explicit δ(η); whether I-2 equivalence then holds at fixed physical constants and is stable; and what fails without it. BRIDGE-2 consumes the result at its interface level I-2 and lands after it. [Report][report]

**Goal link (§A.47).** #1216 Level B, as frozen in PLAN.

## Result and evidence layer

The verdict, quoted from CK-4-VERDICT §3: "**Verdict: ONE-DIRECTION (A).**"
- **(A), coverage.** It holds at I-2 at every accuracy and is stable. It "is a representation result: it uses the supplied quantum data (G1) and derives no quantum structure". "**No candidate principle is load-bearing**".
- **(B), soundness.** It is not obtained.
  - Under stated access (a), it is refuted for coverage: INTERFACE-DRIFT, and, under unit 2's structure rules, M_C ≥ 1/368.
  - Under extensions (b) and (c), the first open step is supply of the extension inputs. After that come structure rule (c) for T_R, IQ-KIN, and H-obs or H-perm.
- **Printed beside the label (CK-4-VERDICT §3).**
  - Both timing models are kept, and no reading is declared physical. R-TICK (I) is an idealization unless it is independently justified, and its trivial robustness is not credited. R-TICK (II′) is OPEN.
  - Robustness of (A) at fixed η₀ holds given noise-immune storage.
  - Where every information-carrying coordinate is noised every tick and ⟨supp ν⟩ = ℤ_q, (A) needs capacity at least linear in K′ under hypotheses (a) to (d) of R-CK4-5. Whether it is achievable there is OPEN.
  - The capacity-independent horizon of CK-4 r0 is withdrawn.
- **F-NOISE-B.** It holds under its stated noise model only. "It is a property of this noise placement and applies equally to noisy QM. It is not a claim about noisy physical systems in general."
- **PROVISIONAL-ON-INPUTS** is not appended to the label: its deciding links are on `main` or derived in the unit.

REPORT §"Productivity test": "**Verdict: gem.**" It rests on the corrected Q-ENT case (i) bound and on AW-APX2-2. Markers AW-APX2-1 to AW-APX2-5 are recorded. REPORT §"What this report does not establish" states the limits. It does not rule out active error correction or other protective mechanisms outside hypotheses (a) to (d).

**Corrections kept on record.** CK-2a to CK-3 are unchanged. CK-4-VERDICT §4 discloses the r1 corrections R-CK4-1 to R-CK4-9, including the withdrawn r0 horizon bound and the invalid tensorization step (R-CK4-3). The REPORT's opening "Standing: WIP / UNVERIFIED" line and its §A.46 item 4 table were written before the delta check that follows; that check's verdict is recorded below.

Evidence layers: model-written; paper derivations [EA] and readings of located sources; [O] items (Pinsker, D ≤ ln(1 + χ²), χ² data processing) pending first-hand confirmation; independent non-author model review. No computation, enumeration or Lean build.

## Exact contents and review history

At `4d8a7126b84d255b5b526bbaf2374f90f6190be0`:

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d` | `1138ec9a451fe19458e503ea04049492d55a1a4706bb20c49892a1aecf1a8565` |
| [PLAN.md][plan] | `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d` | `9a9bdc8bfb2ca0ad3e4e68a37da5430336879a5bfc98b9e2fd4b94f40f0ba6bd` |
| CK-2a-CONTROLS.md | `d544b5cc98f1cda76e2f17f4e0a43a259c869559` | `0f4d583ede4640731eaa45613218335c0142faad4336b892c61cecff36e1c3c5` |
| CK-2b-MAP-DOSSIERS.md | `90e5b50fddcf147d18696a139b2a0744b2c53d5b` | `c39997b60438c10e32ae94fe9186703ecf62eacb3e0e84ab22947c2d2b6f8102` |
| CK-2c-NODES.md | `5894f4883ec7db504f1b77b37a24096933843be9` | `7adfe0dd8cd136c985528e776523a14f9031ef74a3e141283f2fcd469894cace` |
| CK-3-CEIL-ENT-JOINT.md | `f85312c32da2213312681ef1315b3698735d493d` | `108763be09fdbd5ecd83815e0f876112fc6b875f2844408d4bc20714caf1d86d` |
| [CK-4-VERDICT.md][ck4] | `4d8a7126b84d255b5b526bbaf2374f90f6190be0` | `940cde668767d2689ae0f0a4dc8eb59b27928fa7aaec6d5ccd6bc4ef328c7daa` |
| [REPORT.md][report] | `4d8a7126b84d255b5b526bbaf2374f90f6190be0` | `3f26a902cb635a006fedc3630c4457d2d099f215936ce7dd22f84ebb26e79d43` |

- **Plan.** Rev0 at `c6549ce7`: "REVISE". Rev1 at `ec10f03b`: "ACCEPT-WITH-NITS". Rev1.1 at `c89853f3` applies the nits; it is CK-1.
- **Checkpoints.** CK-2a at `d544b5cc`; CK-2b at `90e5b50f`; CK-2c at `5894f488`; CK-3 at `f85312c3`; CK-4 r0 with the report at `ebd341e9`.
- **Result review.** The result review of `ebd341e9` returned "REVISE, with a narrow scope". The label ONE-DIRECTION (A) was confirmed, and three text corrections were required.
- **Delta check.** The delta check of r1 at `69bc6d60` returned "CONFIRMED-WITH-NITS". It upheld the writer's dispute of R1 ("My earlier confirmation that tensorization holds "for arbitrary correlated inputs" was wrong.").
- **r1.1.** At `4d8a7126`, r1.1 applies the delta check's optional nits, which the reviewer marked as needing no further check.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes the evidence review, the plan, every checkpoint, CK-4 r0 and r1 and their order of commits reachable from `main`. REPORT's own trace requires this: a squash or rebase landing would leave the commit order unsupported.

## Preservation conditions (§A.46 item 8)

- **Substantive, nonredundant result.** It holds: a decided verdict, with the corrected Q-ENT case (i) bound NEW to the corpus.
- **Scope and limits documented.** It holds: CK-4-VERDICT §3, and the REPORT's limits section.
- **Independent non-author review, and the landing checks.** It holds: four model reviews (above). The §A.42 item 8 trace is below; it is to be rerun at the exact landing head.
- **Accountable Issue, verification status and remediation plan.** It holds: see below.
- **Explicit rationale.** It holds: see the landing basis.
- **A separate recorded owner decision authorizing the merge.** It is not yet given. It is recorded on the guiding pull request when given.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The verdict; F-NOISE-B under its noise model; (A) robust at η₀ given immune storage; the corrected case (i) bound; R-CK4-1 to R-CK4-9 | Paper derivations with independent model review (result review and delta check). Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1216][i1216] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| [O] items behind the case (i) bound: Pinsker, D ≤ ln(1 + χ²), χ² data processing | Not read first-hand. | [#1216][i1216] | A bounded literature read. |
| Which R-TICK reading is physical | Owner direction: (I) is an idealization unless justified. | [#1216][i1216] | An owner decision on the timing model. |
| Achievability of (A) in case (i); R-TICK (II′); η_c fault tolerance under reading (I); A2 within the window; the off-diagonal P-prior cell; structure rule (c) for T_R | OPEN, with named steps. | [#1216][i1216] | Successor work, not authorized. |
| The law bound at finite b in the fixed-point regime (G3) | Open. | [#945][i945] | As that Issue records. |
| Owner question: can prepared registers be explained by the record-forming mechanism? | Recorded only. | [#1216][i1216] | An owner decision to open it. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. The branch has not merged `main` yet. `git merge-tree` against `main` at `455796cd6495a6fe5b539d3acd51a4d436d32f20` is clean and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main:60, :576, :608; the δ-record F3; unit 2 Theorem 8; ledger (iv) | The deciding links of the verdict | Support on `main`. |
| AOP-INTERFACE-2 r1 `2b19aad19f3856c5d806ebcc952636399799a1eb` | The (b) and (c) annotations; CK-4 §1–§2 | Support on `main`, landed by merge `cde70b0891714a030b7cef2cf91431ac7b6e9be8` (#1682). Its accepted files are unchanged on `main`; the landing adds only PRESERVATION.md and REVIEWS.md. The narrowing "according to the accepted, unlanded AOP-INTERFACE-2 record" no longer applies. |
| AOP-INTERFACE-2 S2 `8135ad01`; rev2.1 `9ed62212`; rev2 `6d733e56` | The earlier provisional input; IM-ORB | Provenance; superseded by `2b19aad1`. Reachable from `main` through #1682. |
| AOP-KIN r1 `442fca84` | FP-4's scores; a marker | Provenance; on `main` through merge `bd7345afef55ce1c358689b2eab59a8e8315c9b1` (#1678). |
| BSM-2 rev2 `0ff05200` (PR #1677, open) | NC-A definition | Provenance; restated in EVIDENCE §4, which lands with this record. |
| MIX-PHYS r1.2 `13929ede` | NC-A, NC-A′ and related definitions | Provenance; the content used is summarized in EVIDENCE §4. |
| RECFORM-2 rev1 `6796a9c3` | Consumed supply scores (CK-2b); H-PH | Provenance; it decides no link of the verdict. |
| COMP-2 r1 `1306366a` | AW-COMP2-1, now IM-FIN's concern | Provenance. |
| BRIDGE-2 rev2.1 `65cda9e5` (PR #1681) | Categories, support scale, import test and control C-4, adopted by reference (EVIDENCE §3) | Support on `main`: quoted verbatim in this record's appendix from `65cda9e5`. The text is identical in BRIDGE-2's frozen plan at `84b763b9`, which BRIDGE-2's own landing later carries. |
| Plan and checkpoint commits `c89853f3`, `d544b5cc`, `90e5b50f`, `5894f488`, `f85312c3`, `ebd341e9`, `69bc6d60` | The invariants "fixed before argument" and "each stage committed before the next" | Support whose order is used, carried by this normal merge. |
| Owner records on #1216 and #914 | Authorization, directions, acceptance | Provenance of authority. |
| [Draft PR #1686][pr] | Review history | Provenance of model review; the texts are in REVIEWS.md. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #914 at 18:42:26 UTC; quoted verbatim in part. [Acceptance][accept]

> APPROX-2 — Accept the final result at 4d8a7126, with the one-direction-only verdict and all scientific qualifications preserved.

> Preparation of research records is authorized, but each merge still requires separate approval.

Landing this record adopts no candidate principle, posit or extension input, declares no R-TICK reading physical and makes no manuscript change. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

## Appendix: BRIDGE-2 definitions adopted by reference

APPROX-2 adopts four passages from BRIDGE-2's plan by reference (EVIDENCE §3):
- the §2 categories (E, E-PUB, H, IQ, U, U*, REPRESENTED-ONLY, OPEN);
- the physical support scale (SUPPORTED, PARTIAL, ABSENT-AT-BOUND, UNDETERMINED);
- the import test (the vocabulary guard and I-1 to I-6);
- control C-4.

They are quoted verbatim below from `verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/PLAN.md` at `65cda9e5fb2cb5a3d1986c8ef831447f3f30da3d` (rev2.1). Each passage is byte-identical in BRIDGE-2's frozen plan at `84b763b946c48a17b8552516195d17af6bf51684` (rev2.2), at the line ranges given; BRIDGE-2's accepted head `2a50676d` carries that same file. Between rev2.1 and rev2.2 the plan changes only its title, revision note, §1 I-2 definition and §3 I-APPROX mapping, none of them quoted here.

**A.1 Support categories and physical support scale.** Lines 61–87 at `65cda9e5`; lines 64–90 at `84b763b9`.

```markdown
## 2. Support categories and standing rules (fixed now)

Every link and every assumption receives exactly one category.

- **E — established derivation.**
  - The link has a proof on `main` at its stated layer: a kernel theorem, exact algebra, or a paper proof on `main`.
  - The proof must have the verification standing its record states (§A.46 item 1), and the link's location is cited.
  - A record on `main` supports only U* if it states itself WIP/UNVERIFIED, or if its own status or preservation record says that verification is outstanding for established-claim use.
  - E may be conditional (E|h). The conditions are then carried as named assumptions.
- **E-PUB — published theorem.**
  - A theorem published in the literature and confirmed first-hand at execution, with its location.
  - Each of its hypotheses is matched one to one to a named member or an E link, and carried as a condition.
  - It counts as E in the outcome rules and in §4, and is printed separately from E.
  - A hypothesis that matches no member or link leaves the link U.
- **H — provisional physical hypothesis.**
  - A named assumption stated from a physical property before its mathematical form, with a dossier.
  - The dossier gives support at the mathematical, physical and empirical levels; the results it preserves (its controls); one independent prediction or postdiction, or a statement that there is none; and its rejection criterion (§A.29).
  - **Physical support scale:**
    - **SUPPORTED:** the motivation names a physical principle or mechanism, located in a source, with a consequence confirmed independently of the target.
    - **PARTIAL:** a physical motivation is named and located, but no consequence independent of the target is named.
    - **ABSENT-AT-BOUND:** no physical motivation is located within the literature bound (§5), or the only motivation fails I-5 below.
    - **UNDETERMINED:** the motivation's source cannot be confirmed within the bound.
- **IQ — imported quantum assumption.** Decided by the test below, on the member's statement and on its motivation as frozen at CK-2b(i).
- **U — unresolved step.** A needed implication with no proof on `main` and no E-PUB theorem.
  - **U*** marks a candidate proof off `main`, or one on `main` at the standing that the first bullet of E excludes. U* counts as U for every outcome rule. It is never upgraded by citation.
  - **REPRESENTED-ONLY** marks a link closed only by exhibiting a representation of quantum statistics, not a derivation (PT-2). It counts as U and is printed separately.
  - **OPEN** marks a link or member whose question is open. This includes "OPEN (owned by <unit>)" for owned members (§5) and "OPEN (lead on <Issue>)". It counts as U in §4 and §8, and is printed with its owner or lead.
```

**A.2 Import test.** Lines 89–107 at `65cda9e5`; lines 92–110 at `84b763b9`.

```markdown
**Import test (decidable).**
- **Vocabulary guard (closed list).**
  - Hilbert space, complex amplitude, density operator, unitary operator, the trace rule, Kraus operator or instrument, Born dictionary, the tensor product of Hilbert spaces, and quantum mechanics or quantum theory as a named theory.
  - "Entangling", "pure" and "reversible" are read in their GPT-generic meaning only.
  - The GPT tensor product (the locally tomographic composite of real state spaces) is not on the list. The Hilbert tensor product is.
- **Independence clauses** (restated from the AOP-KIN plan, as this plan's own rule):
  - I-1: the motivation names no target as a reason: complex numbers, tensor products of Hilbert spaces, Hilbert space, unitarity, quantum statistics, interference, the Born rule or reproduction of quantum mechanics.
  - I-2: its content is stated in a located source, or it is a physical property statable without reference to the selection outcome.
  - I-3: the motivation is the one frozen at CK-2b(i).
  - I-4: it does not fix a feature's value by reference to which value yields quantum mechanics.
  - I-5: it does not rest on mathematical naturalness, simplicity, symmetry or well-definedness for their own sake.
  - I-6: its source does not state it as equivalent to the postulate it motivates.
- **Rule.**
  - A member is **IQ** iff its statement fails the vocabulary guard, or its only motivation fails I-1 or I-4.
  - A member failing only I-5 is H at ABSENT-AT-BOUND.
  - A member failing I-2 is H at UNDETERMINED.
  - Under I-6, a motivation stated as equivalent to the member is discarded, and physical support is scored without it.
  - A member failing I-3 is re-scored on its frozen motivation.
  - Nothing else makes a member IQ.
```

**A.3 Control C-4.** Line 271 at `65cda9e5`; line 280 at `84b763b9`. It is a row of the §7 controls table, whose columns are Id, Control, Known answer and A failure.

```markdown
| C-4 | Representation is not derivation | The ε-gluing realization (density register in the hidden sector; Main:576, :594), I-2 coverage (A) alone, and the Q_fb construction reproduce quantum statistics. Each is classified REPRESENTED-ONLY and closes no closure structure. | voids the outcome |
```

[i1216]: https://github.com/amaybaum/incompleteness/issues/1216
[i945]: https://github.com/amaybaum/incompleteness/issues/945
[pr]: https://github.com/amaybaum/incompleteness/pull/1686
[reviews]: REVIEWS.md
[accept]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7288246026
[plan]: https://github.com/amaybaum/incompleteness/blob/c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d/verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/PLAN.md#L1
[ck4]: https://github.com/amaybaum/incompleteness/blob/4d8a7126b84d255b5b526bbaf2374f90f6190be0/verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/CK-4-VERDICT.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/4d8a7126b84d255b5b526bbaf2374f90f6190be0/verification/programmes/oi-qm/approximation/approx2-robustness-1216-20261130/REPORT.md#L1
