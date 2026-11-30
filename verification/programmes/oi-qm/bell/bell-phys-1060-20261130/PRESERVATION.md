# Preservation of the BELL-PHYS result

**Accountable issue.** [#1060][i1060]. **Guiding pull request.** [#1689][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped result with its evidence review, plan, checkpoints, scripts, report and history. For each named device-independent candidate principle, stated and motivated without the target, this unit decides two things:
- in which scenarios, and in which direction, the principle excludes the PR box, implies the Tsirelson bound, and coincides with or contains the quantum set;
- whether OI supplies the principle.

[Report][report]

**Goal link (§A.47).** #1060 (BELL-SEL, tier High), sub-questions 2 and 3, and through #914 row 16, as frozen in PLAN.

## Result and evidence layer

The headline, quoted from REPORT §1:

> **TB-SELECTED-CONDITIONAL{IC, IC-ENT, REP-ML; conditions: E-PUB layer for T1 and T2, no-signalling, each principle's resource model as fixed at CK-3}**, printed as a result about the principles, not about OI.

- **OI supply.** OI_screen: DERIVABLE, vacuously (an M5 label). OI_resp: NOT-SUPPLIED (exact). OI_C: OPEN, with H-K2, and with AW-BP-1 and AW-BP-4 for IC and IC-ENT. The three Tsirelson selections are literature-known.
- **The owner's question (REPORT §2).** "Not for any OI class specified on `main`: OI_resp excludes all three exactly, and OI_screen supplies them only vacuously, since it realizes no CHSH value above 2. For an independently specified sector OI_C the question is OPEN."
- **Full-correlation-set selection: none (§3.2).** No principle reaches SUPPORTED (§3.3). Level 2 and level 3: none (§4).
- **BRIDGE-2's L19.** The REPORT prints it beside the headline at U, as BRIDGE-2's accepted record states it.
- **Productivity (§5).** CONFIRMING throughout, F-M5-1 included (a result-review decision). The §A.31 fixed point is not claimed: the unit made one pass.

REPORT §8 states what is not concluded, including: "No impossibility is claimed for any OI sector. The negatives hold for OI_resp, and for the candidates as formalized within the literature bound."

**Kept on record.**
- *Deviations.* DV-1 to DV-6, as disclosed in their checkpoints (REPORT §7).
- *Corrections.* REPORT §11 lists the result-review corrections R1–R4 and N1–N4. The checkpoints are unchanged, and the REPORT governs where they differ.
- *Empty commit.* `c922a8f45a7b2237d5d9290410912a5f0b6625cd` was created in error. Its tree is identical to its parent `7dfad726`. The commit message of `1055d6e5` discloses it, and the delta check confirmed it (`git diff --stat` empty).
- *SC-39 side finding.* At `c862eb5a`, the SC-39 card check's PIN predicate fails while its stored output records PASS (REPORT §6, CK-2 DV-2). It is not repaired here. It is recorded as targeted verification debt at [#1385 c.7289699061][sc39], and no BELL-PHYS control depends on PIN.

Evidence layers: model-written; paper derivations; exact checks by standard-library scripts; published results read first-hand at the passages cited; independent non-author model review. No Lean build.

**Recipe (§A.42 item 1).** From the unit directory, run `python3 -I -B <script>`. The expected output is the committed `.out` file, and the exit status is 0. The coordinator re-ran each script with identical output. They were re-run again in landing preparation with `python3 -I` (Python 3.13), and each output matched the digest below.

| Script | Expected output | SHA-256 of the expected output |
| --- | --- | --- |
| `ck2_controls.py` | `ck2_controls.out` | `67cf6e90d672135bc80161e9c6a34da3e6fe4f641241563bac3b2a2b894ab34f` |
| `ck3_checks.py` | `ck3_checks.out` | `0d1c673f2b927675baf9c5160e50c23c89e460ee83154be141edfe0b374299c0` |
| `ck4_checks.py` | `ck4_checks.out` | `26268b13ff15e616b99996eb94a1a5ddd0774802892e6656cf62ad6cf85808cd` |
| `ck6_checks.py` | `ck6_checks.out` | `5bc433ef6fcc986b22fe942c3351297657c96811085c26bcc0fb58959d2b891a` |

## Exact contents and review history

At `064bae7478546335685c184a16437c9614788b8a`:

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| EVIDENCE.md | `41ed374a9daa90b3c2d1335fb5cd640291f9010e` | `ab3db787ac24905cf1796e24194035e458acaaff7aece9e8d7c2000fb51dc837` |
| [PLAN.md][plan] | `55e3593f982d32201ea69435db61ceeb677b31db` | `8e4a7d674d035194d4530d427c81d1defaf45da270b9bc7b54d00fe7ccdda7ec` |
| CK1.md | `f96603bef2dfec368498614cae8960a4f5aa4999` | `9197f684eb79612b616de59a36f74c9ce2406b0faa0dc12ac1378760b8b0ad76` |
| CK2.md | `9473409ec739bc6ccd1031f33895be3c45c87fd0` | `44dc0a51eef805d186544cc2088629767172a514d60abce1fd8c897f2f5245e9` |
| ck2_controls.py | `9473409ec739bc6ccd1031f33895be3c45c87fd0` | `6938e789e45b6b55aa2c6e39ce855d33fb30a6107af7dfb7e2c276215cde3cb5` |
| ck2_controls.out | `9473409ec739bc6ccd1031f33895be3c45c87fd0` | `67cf6e90d672135bc80161e9c6a34da3e6fe4f641241563bac3b2a2b894ab34f` |
| CK3.md | `a4b2275472fab9c65dab9054a8772f4fcc305fcc` | `4d670b7ffb0739cda171af3b6667aaf18287808ee41c372369ac6d760183364d` |
| ck3_checks.py | `a4b2275472fab9c65dab9054a8772f4fcc305fcc` | `90d5f127ea8cebf37cfcd8fa8d131493ba34275092b7000cac6b67c7326c5dd2` |
| ck3_checks.out | `a4b2275472fab9c65dab9054a8772f4fcc305fcc` | `0d1c673f2b927675baf9c5160e50c23c89e460ee83154be141edfe0b374299c0` |
| CK4.md | `c54a36834a1eeb3b3f14aa5c6fd7f8ed61c188fa` | `5d25bc7d09b22b8f554db91e038fe07025421cd78be2dd571e30cff8a8fb8332` |
| ck4_checks.py | `c54a36834a1eeb3b3f14aa5c6fd7f8ed61c188fa` | `3c886199b83c00cbe7da411af8f29456dfd5cbe432250dc24e872eab9ce94799` |
| ck4_checks.out | `c54a36834a1eeb3b3f14aa5c6fd7f8ed61c188fa` | `26268b13ff15e616b99996eb94a1a5ddd0774802892e6656cf62ad6cf85808cd` |
| CK5.md | `be8242005f6317cbd781cbcb39349371b29ad076` | `2e99d6b396ce52d17bfae31a5af97cc12dd3661f667534fb32e528f6949830dd` |
| CK6.md | `35754c7bd4a295505ba892754b3ce54eab165393` | `03ce78bc644420acd0c350cb4229d8172fc070b57b4c06333ab00e0fb8fa0c28` |
| ck6_checks.py | `35754c7bd4a295505ba892754b3ce54eab165393` | `dcbf3478986f5076ac4dbd7431d75901ff5f5e296aca82dd3f784d4a0a934aad` |
| ck6_checks.out | `35754c7bd4a295505ba892754b3ce54eab165393` | `5bc433ef6fcc986b22fe942c3351297657c96811085c26bcc0fb58959d2b891a` |
| [REPORT.md][report] | `064bae7478546335685c184a16437c9614788b8a` | `5407dbbf18c93e517220a4f68e839c3c7b037b6aa50e06bd34ae036dc5cfd9a0` |

- **Plan.**
  - Rev0 at `96d32947`: "REVISE".
  - Rev1 at `7cf49f5a`: "REVISE".
  - Rev1.1 at `d6fcbf84`: "ACCEPT-WITH-NITS".
  - Rev1.2 at `41ed374a`: the diff check returned "ACCEPT, conditional on F1 and F2". The two single-cell fixes are applied verbatim at `55e3593f`, the frozen plan.
- **Checkpoints.** CK-1 at `f96603be`; CK-2 at `9473409e`; CK-3 at `a4b22754`; CK-4 at `c54a3683`; CK-5 at `be824200`; CK-6 at `35754c7b`; the CK-7 report at `7dfad726`.
- **Result review.** The result review of `7dfad726` returned "REVISE": four wording and scope edits, with every computation, control, label and the headline confirmed. The empty commit `c922a8f4` follows, and the corrections are at `1055d6e5`.
- **Delta check.** The delta check of `1055d6e5` returned "ACCEPT-WITH-NITS". Its three residual one-line fixes are applied verbatim at `064bae74`.

The full review texts are kept in [REVIEWS.md][reviews]. A normal merge commit makes every plan revision, every checkpoint, REPORT r0, the empty commit and their order of commits reachable from `main`.

## Preservation conditions (§A.46 item 8)

- **Substantive, nonredundant result.** It holds: the OI-supply reduction against the named OI classes (§2), and the scenario-by-scenario table (§3), as scoped.
- **Scope and limits documented.** It holds: REPORT §§1–4 and §8.
- **Independent non-author review, and the landing checks.** It holds: six model reviews (above). The §A.42 item 8 trace is below; it is to be rerun at the exact landing head.
- **Accountable Issue, verification status and remediation plan.** It holds: see below.
- **Explicit rationale.** It holds: see the landing basis.
- **A separate recorded owner decision authorizing the merge.** It is not yet given. It is recorded on the guiding pull request when given.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The rung tables, the OI-supply labels, F-M5-1 and F-M5-2 | Paper derivations and exact checks, reproduced, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1060][i1060] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| OI_C: whether an independently specified sector supplies IC, IC-ENT or REP-ML (AW-BP-1, AW-BP-4, H-K2) | OPEN; no such sector is specified on `main`. | [#1060][i1060], [#914][i914] | Separately authorized work. |
| REP-NTCC T1; the OPEN rung II cells (COMP-DYN, OBS-BHK-S, ACC-CAP); the OPEN Q^c, Γ4 and Γ∞ cells; IC at the almost-quantum set | OPEN. | [#1060][i1060] | Separately authorized work. |
| Whether cl Q and Q^c coincide in the two-setting scenarios | Not confirmed within the bound. | [#1060][i1060] | A source confirmation. |
| Physical justification of any candidate | None reaches SUPPORTED. | [#1060][i1060] | Separately authorized work. |
| O-K2, H-Bell, BELL-QSET; #914 row 16 | Not discharged; unchanged. | [#914][i914] | As #914 records. |
| COMP-LT's reused Q1/Q3 scores | PROVISIONAL-ON-INPUTS; no label depends on them. | [#1060][i1060] | COMPLEX-PHYS (#1683) landing. |
| The SC-39 PIN predicate | Verification debt, recorded. | [#1385][sc39] | A small scoped unit, when authorized. |
| The propagation flags of REPORT §10 | Report-only. | [#1060][i1060] | Owner decisions. |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `c862eb5ab9eee181c66e95562766f3c452482cfd`. `main` at `76fe81dd60bdc7a6e7f8fb92a686c03b057d84fb` merges into the branch without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main:372, :420, :422, :492 (at the drafting snapshot; :374, :422, :424, :494 at `76fe81dd`, with the same text) and the kernel and check results cited in the checkpoints | OI_screen, OI_resp, K-OBS, K-OIPR | Support on `main`. |
| SEL-DISC-1, BELL-LADDER-r3, BELL-SCOPE-UNIT1, NO-SIGNALLING.md, the Phase-1 report r3 | Comparisons; AW-BP-1's quotation | On `main`; used as comparisons and quotation only, at their own stated standing (several are WIP/UNVERIFIED). |
| COMPLEX-PHYS at `b5cd7e721ba0913ba165770b564e3ecd6688b3a8` (PR #1683, not on `main`); its report commit `dde8b336` | COMP-LT's reused Q1/Q3 scores; CX-COMP's Q4 | Support off `main`: a gap, as the REPORT classifies it. COMP-LT's label NO-BOUND rests on Barrett's framework, not on the reused score, so no label depends on it, and the score stays PROVISIONAL-ON-INPUTS. The gap closes if #1683 lands first. |
| BRIDGE-2 plan `84b763b9`, CK-2b(ii) `d46c3bf0`, accepted result `2a50676d` (PR #1681, not on `main`; later head `7a7cb314` adds landing records only) | Restated rules; the L19 line printed beside the headline | Provenance, as the REPORT classifies it: printed, not a premise of any cell. |
| AOP-INTERFACE-2 at `2b19aad19f3856c5d806ebcc952636399799a1eb` | Marker AW-AIF2-1, adopted as this plan's rule | Provenance, as the REPORT classifies it. It is now on `main` through merge `cde70b0891714a030b7cef2cf91431ac7b6e9be8` (#1682), with its accepted files unchanged, so read as support it is support on `main`. |
| Storz et al. (journal page); the arXiv sources | Empirical table; E-PUB cells | External published sources, read first-hand at the level stated. |
| Scripts, expected outputs, plan, checkpoints and report at their own commits | Every exact cell, label and verdict | Support carried by this normal merge. |
| Owner records on #1060, #914, #1169 and #1245; #1385 c.7289699061 | Authorization, rulings, acceptance, the SC-39 debt | Provenance of authority. |
| PRs #1173, #1681, #1682, #1683, #1689 | Coordination; review history | Provenance; the review texts are in REVIEWS.md. |

ENERGY-INV, now on `main`, is not cited by this unit as support. Apart from the COMPLEX-PHYS score, which no label uses, no claim rests on support off `main` once this merge lands.

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-11-30, recorded at #1060 at 20:06:30 UTC; quoted verbatim in part. [Acceptance][accept]

> BELL-PHYS: Accept the result at `064bae74`, preserving the conditional Tsirelson-selection verdict, its scenario restrictions and the absence of an independent OI derivation. Release its execution lane and prepare the research record for landing.

> No A5 retirement, new physical premise or manuscript modification is authorized yet.

Landing this record adopts no principle or premise and makes no manuscript change. The propagation flags of REPORT §10 stay report-only. The merge decision is recorded on the guiding pull request when given (§A.46 item 8).

[i1060]: https://github.com/amaybaum/incompleteness/issues/1060
[i914]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1689
[reviews]: REVIEWS.md
[sc39]: https://github.com/amaybaum/incompleteness/issues/1385#issuecomment-7289699061
[accept]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-7290419657
[plan]: https://github.com/amaybaum/incompleteness/blob/55e3593f982d32201ea69435db61ceeb677b31db/verification/programmes/oi-qm/bell/bell-phys-1060-20261130/PLAN.md#L1
[report]: https://github.com/amaybaum/incompleteness/blob/064bae7478546335685c184a16437c9614788b8a/verification/programmes/oi-qm/bell/bell-phys-1060-20261130/REPORT.md#L1
