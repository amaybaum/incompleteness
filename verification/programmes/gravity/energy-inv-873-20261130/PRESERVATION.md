# Preservation of the ENERGY-INV result

**Accountable issue.** [#873][i873]. **Guiding pull request.** [#1688][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped result with its evidence review, plan, checkpoints, scripts, verdict and history. GRAV-PHYS recorded an open question as a §A.47 item 4 gap: whether the exact linear rule has a real-valued additive conserved invariant beyond the site count N. This unit decides it on paper, with bounded exact cross-checks, for a stated class. [Verdict][verdict]

**Goal link (§A.47).** #873: answer GRAV-PHYS's gap for the exact rule, needed by its Q-H (exact rule) and by H-COV's source for that rule. The owner's objective (#873 c.7288015351): "to determine whether the underlying dynamics possesses a physically meaningful conserved energy, rather than merely a mathematical invariant."

## Result and evidence layer

The headlines, quoted from VERDICT-S5 §3:

| Class | Headline |
| --- | --- |
| P (d = 3, nearest-neighbour A, α a unit mod q) | "**MOD-Q-ONLY** (rung 6: T2 NONE-IN-CLASS, T1 PRESENT)" |
| d = 2 | "**MOD-Q-ONLY**" |
| d = 1, α² ≡ 1 (control class) | "**EXISTS-MATHEMATICAL-ONLY** (rung 5; T4b not met)" |

- For the target class, the exact linear rule has invariants modulo the alphabet size (E, Q_B, P_C and certain linear totals), each with a mod-q local current. It has no real-valued additive conserved quantity beyond the site count, of any finite range.
- Scope rule (VERDICT-S5 §3): "This is a statement about the class, ranges, periodicities, q and α covered (§6). It is not a general impossibility." T2's scope is stated in §2: densities of every finite range on the full phase space, translation-invariant or periodic under a finite-index sublattice.
- E1's certificates are a computational cross-check at their windows only and are not promoted (§4). The §6 GRAV-PHYS consequences are conditional inputs within class P, not GRAV-PHYS labels.
- VERDICT-S5 §5: the productivity test is "**Met**, by T2 NONE-IN-CLASS for class P, with proof". The NEW findings are new relative to the corpus; novelty relative to the literature is not assessed (§10 R1). Markers AW-EI-1 and AW-EI-2 are recorded there.

**Kept on record.**
- *E1 early stop.* E1 stops adding equations at certificate saturation. The S6 review found the stop outcome-invariant. It is recorded as a disclosed procedural deviation from PLAN §4.2's "exhaustive" wording, and no rerun is required (§10 N1).
- *The SM:292 tension (§7).* It is reported and not corrected. SM:292's "conserves E below only modulo q" holds in class P and at d = 2. It fails at d = 1, q = 2, α = 1, where the integer value of E is conserved. Any wording change is the owner's decision and a separate unit.
- *Corrections.* §10 lists the S6 corrections R1–R3 and N1–N3. The committed checkpoints are unchanged, and "No label, headline or GRAV-PHYS consequence changes."

Evidence layers: model-written; paper derivations [EA-here] (Lemmas A–C, Propositions D1 and D1′, D2, D4, D5), checked in the result review; exact computation [EC-here] with integer, `Fraction` and mod-P arithmetic, standard library only; sources on `main`; independent non-author model review. No Lean build.

**Recipe (§A.42 item 1).** Run each script with `python3 -I <script>` in an empty directory holding that script at its accepted commit; exit status 0 means every check passed. The coordinator reproduced each digest, and they were reproduced again in landing preparation (Python 3.13).

| Script | Accepted commit | Standard output SHA-256 |
| --- | --- | --- |
| `s3_controls.py` | `698b889b6590956411754ac0ce616f0d50587627` | `bbdfa28a5af64f43aa4d2a64222c1ef02ed943cbb2e69d95e7813ad4452fd42a` |
| `s4p1_checks.py` | `3ef0316edcf3741d90ff85995f8763cccdac8346` | `1bda35fc1eb7a39f53428e03b629fe8113c386564a8efdf3befdf8619ab9c0da` |
| `e1_bounds.py` | `24548ea6b0cb4f1f2bdbf6e2f4ce0b83b843a307` | `522a11fbc6b9a367fbbcd001c944c3c8eb3fc8416550a03a9e5c68c9c2bc750c` |

## Exact contents and review history

At `cc8264151ec791a8889c15672264f49f8ec79ca4`:

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `ea0c350bf7c1adeaf9216efc8524f55fed72d226` | `8ebadf1099b2f911a6ee1f2f1dea7c5f6b64c480d2835040ce47b5dfd06f8093` |
| [PLAN.md][plan] | `ea0c350bf7c1adeaf9216efc8524f55fed72d226` | `74fe50176c415fd55e6d43b13fe40e8d50c88b5560a8aa39f68cc06d786a604e` |
| CHECKPOINT-S2.md | `c1c494beaa3d573d9fc1acc1cd60d390aefe3ffb` | `af90a4e18e474868d6974e4f95acc5adcece92a41319ab8dd89760fe866f2216` |
| CHECKPOINT-S3.md | `698b889b6590956411754ac0ce616f0d50587627` | `e34516b3ab15633ecccf436217445fc58e3e280ba93e389f160a3ed95b76806f` |
| s3_controls.py | `698b889b6590956411754ac0ce616f0d50587627` | `fcfda04642ade138d19135cca25834640053450c1389cbc96d9e33810c3e6b5b` |
| CHECKPOINT-S4-PART1.md | `3ef0316edcf3741d90ff85995f8763cccdac8346` | `e407195c43248aa93839541d9ff11e50105de33559570a43f42df221370ac1de` |
| s4p1_checks.py | `3ef0316edcf3741d90ff85995f8763cccdac8346` | `3b076302b1cfd6e1f24802fe9b1b5bb0745f394c21d334012d165654fcc99523` |
| CHECKPOINT-S4-PART2.md | `24548ea6b0cb4f1f2bdbf6e2f4ce0b83b843a307` | `d6e11ce6daec1a2bbad3f53dad852168275eaeec9981e70351d0c8f8cfeeeafb` |
| e1_bounds.py | `24548ea6b0cb4f1f2bdbf6e2f4ce0b83b843a307` | `df7dc156225eecac5dc3f87e4d56b1949236dc86a20d2923386b9dfae5d5eff0` |
| [VERDICT-S5.md][verdict] | `cc8264151ec791a8889c15672264f49f8ec79ca4` | `39b38af151ff3dced8ef9fa9137b5dea652c38c06e990ab92d05f7c818753eff` |

- Plan rev0 at `24f48bee`: REVISE. Plan rev1 at `ea0c350b`: ACCEPT.
- S2 at `c1c494be`; S3 at `698b889b` (Lemma P and the controls, all green); S4 part 1 at `3ef0316e`; S4 part 2 at `24548ea6`; VERDICT-S5 at `1e7d63f5`.
- The S6 independent result review of `1e7d63f5` returned "REVISE, edits only". It found the negative result's load-bearing steps sound, and all three scripts reproduced their output digests. The corrections are at `915eb6aa`.
- The diff check of `915eb6aa` returned "ACCEPT once that one fix is made". The fix, a cross-reference from §4 to §2 in §10 N2, is the one-line change at `cc826415`.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes the evidence review, the plan, the checkpoints, the scripts, VERDICT-S5 and their order of commits reachable from `main`.

## Preservation conditions (§A.46 item 8)

- **Substantive, nonredundant result.** It holds: a decided T2 label for class P, with proof (VERDICT-S5 §5).
- **Scope and limits documented.** It holds: VERDICT-S5 §§2–4, §7 and §10.
- **Independent non-author review, and the landing checks.** It holds: four model reviews (above). The §A.42 item 8 trace is below; it is to be rerun at the exact landing head.
- **Accountable Issue, verification status and remediation plan.** It holds: see below.
- **Explicit rationale.** It holds: see the landing basis.
- **A separate recorded owner decision authorizing the merge.** It is not yet given. It is recorded on the guiding pull request when given.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| Lemmas A–C, Propositions D1 and D1′, D2, D4, D5, the single-torus strengthening, the degree-1 T1 inventory | Paper derivations with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#873][i873] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| E1, D1-ORBITS and C-D2 certificates; the d = 1 control results | Exact computation, reproduced; cross-check or control only, at their windows. | [#873][i873] | None needed for their stated scope. |
| Whether E, Q_B and P_C with the linear totals exhaust the degree-2 T1 invariants | Not decided. | [#873][i873] | Separately authorized work. |
| Novelty relative to the literature (HT91, FKT11, T87 unread) | Not assessed. | [#873][i873] | A reading of those sources. |
| Scope exclusion: densities of unbounded range (quasi-local) | Not tested. | [#873][i873] | Separately authorized work. |
| Scope exclusion: invariants conserved only on a sector of states | Not tested. | [#873][i873] | Separately authorized work. |
| Scope exclusion: couplings not translation-invariant or not nearest-neighbour, or α not a unit | Not tested. | [#873][i873] | Separately authorized work. |
| Scope exclusion: other site identifications (ledger (viii)) | Not tested; selection by other data is open (Main:740). | [#873][i873] | Separately authorized work. |
| Scope exclusion: the rounded rule | Not tested; held by Q-P3. | [#873][i873] | Q-P3, planning only. |
| Scope exclusion: d = 1 with α² ≢ 1; the d = 1 formula for composite q (§10 R2) | Not tested. | [#873][i873] | Separately authorized work. |
| The d = 1 control's T4d at q = 2 and T4e | NOT-EVALUATED. | [#873][i873] | Separately authorized work. |
| The SM:292 tension (OQ-7) | Reported; not corrected. | [#873][i873] | An owner decision on a wording unit. |
| The GRAV-PHYS consequences (§6) | Conditional inputs; applying them is GRAV-PHYS's step. | [#873][i873] | GRAV-PHYS, under its own authorization. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `c862eb5ab9eee181c66e95562766f3c452482cfd`. `main` at `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` merges into the branch without conflict and adds only this directory. At that head the posit ledger reads Main:740 (VERDICT-S5 §1).

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| SM:292–:298; Main:298, :370, :738 (:740); GR:58; R1-INF Prop. 6; G3-HOM §1.2 | Inputs, controls, the d = 1 comparison, OQ-7 | Support on `main`, at their stated standing. |
| C-ENV Node 4 | Agreement with D2's step | On `main`; agreement only, not cited as support (AW-EI-2). |
| GRAV-PHYS at `17cef481ef5930a597e684f9b12191bddcf55ccb` (PR #1685) | The origin of the gap; R2.3 named in §6 | Provenance; R2.3 is named, not applied. Unchanged if #1685 lands first. |
| SUBSTATE-1 at `074cb7db` (plan) and `e2fbc164faf241989d47dad3eb6b42a0e2486755` (S5) (PR #1684) | AW-E for T4e and §6 | Provenance; report-only, and no label rests on it. Unchanged if #1684 lands first. |
| LAT-EXP (PR #1687) | Coordination only (PLAN: "No overlap") | Provenance. Unchanged if #1687 lands first. |
| Literature (CHECKPOINT-S2 §3) | Background; KT15 and P02 read where stated | External; no label rests on an unread source. |
| Plan, checkpoints, scripts and VERDICT-S5 at their own commits | Derivations, computations, labels and scope | Support carried by this normal merge. |
| Owner and review records on #873, #1014 and PR #1688 | Authority, rulings, acceptance | Provenance of authority. |
| [Draft PR #1688][pr] | Review history | Provenance of model review; the texts are in REVIEWS.md. |

No claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #873 at 19:25:37 UTC. The owner's confirmation and the decision it confirms, quoted verbatim. [Acceptance][accept]

> Confirmed. Proceed with the BRIDGE-2 rulings, ENERGY-INV acceptance and BELL-PHYS execution as previously approved. Do not pause the other research threads.

> Accept the independently reviewed MOD-Q-ONLY verdict.
>
> Preserve the finite-range restriction, the exact nearest-neighbour rule, the dimensional and algebraic hypotheses, and the distinction between real-valued and modular conservation.
>
> The result does not rule out fundamental linearity in general, nor does it exclude emergent energy, nonlocal energy or sector-dependent conservation.
>
> Include the accepted result in the A5 dependency audit. Prepare the research record for landing and release its execution lane.
>
> No manuscript correction or new gravitational investigation is authorized.

Landing this record adopts no premise, identifies no quantity with physical energy, and authorizes no manuscript correction, including for SM:292. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[i873]: https://github.com/amaybaum/incompleteness/issues/873
[pr]: https://github.com/amaybaum/incompleteness/pull/1688
[reviews]: REVIEWS.md
[accept]: https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7289372272
[plan]: https://github.com/amaybaum/incompleteness/blob/ea0c350bf7c1adeaf9216efc8524f55fed72d226/verification/programmes/gravity/energy-inv-873-20261130/PLAN.md#L1
[verdict]: https://github.com/amaybaum/incompleteness/blob/cc8264151ec791a8889c15672264f49f8ec79ca4/verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md#L1
