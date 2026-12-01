# Preservation of the A5 feasibility result

**Accountable issue.** [#1049][i1049]. **Guiding pull request.** [#1691][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve the scoped result with its dependency audit, plan, selection round, checkpoints, scripts, S6 review and corrections, and history. Under a frozen plan, this unit asks three questions:
- which established physical results require fundamental update linearity (A5);
- whether a reversible nonlinear rule recovers emergent physical linearity;
- whether cross-level dynamics gives useful access or persistent records.

[S5 verdict][s5] · [S6 corrections][s6c]

**Goal link (§A.47).** #1049 (highest foundational priority, owner c.7289574909), as frozen in the plan.

## Result and evidence layer

The verdict, quoted from CHECKPOINT-S5 §1 and restated in CHECKPOINT-S6-CORRECTIONS §6: "**Verdict: INCONCLUSIVE.**" Under the corrections, O1 fails because no control has a NEC label. O2 fails on two controls, since K4 and K6 are UNDETERMINED. O3 is unreachable at freeze. The first matching row is unchanged.

**The owner's interpretation table** (#1049 c.7292348801, quoted):

| Outcome | Interpretation |
| --- | --- |
| Retain A5 | Fundamental linearity is demonstrated necessary within the stated hypotheses, including the relabelling-invariant reading. |
| Weaken A5 | Only observer-level linearity is demonstrated necessary within the investigated scope. |
| Inconclusive | The available evidence does not justify either conclusion. |

Owner, quoted (c.7292348801; c.7295474027): "Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary." Owner, quoted (c.7295474027): "These results reject particular candidates under specified conditions. They do not establish that A5 is necessary."

**The corrected four-part summary**, quoted from CHECKPOINT-S6-CORRECTIONS §6 in part; that section governs:
1. **What genuinely requires fundamental linearity.** "No physical result (K1 to K6) is shown to require NL1 or NL2, under either reading." "K5's necessity is refuted under both bridge readings and under every uniform site-wise relabelling (R_q, UNIV-1 Proposition 1.4). That refutation is conditional on A5-PHYS §5.4, which has model review only. Were §5.4 to fail, K5 would lose the refutation but gain no NEC label." R9, R17 and R23 are NEC only definitionally.
2. **What requires only observer-level linearity.** "K5 is NEEDS-NL5-ONLY (SM Theorem 1, Corollaries 1a and 1b), as is Theorem 5's stabilizer (B1)." K1 to K3 need no linearity beyond NL4. "This shows only that A5 is not an input of those proofs. No rule, linear or not, is shown to supply the observer-level hypotheses: the closure, Corollary 1b and SM:232." "It is not O2."
3. **What remains unexplained by either.** K4 (the strong-CP bound); K6 (interacting emergent fields); K7 (the gauge algebra and couplings); the SM:232 bridge and the observer-level closure; NL5 recovery by an independently motivated rule; a real conserved local density ("none exists at any tested window, for the linear rule and all three non-linear members alike"); persistent record formation.
4. **Cross-level access and records.** Transfer occurs for R_q, X-NL and S1. Useful access (access evidence only) occurs for R_q only, with TV ≈ 0.14 to 0.18 against the control's 0, "for D = digit 1 at +ê₁ in C1's ball family at q = 4". Persistent records are not established for any member, and the C2 co-occurrence holds for R_q only as the q = 2ⁿ family.

The findings F1 to F10 of CHECKPOINT-S5 §3 stand "as candidates, with F1, F4, F5 and F6 as corrected in C14"; they are candidates, not mechanisms.

**Disclosed deviations, kept on record.** CHECKPOINT-S5 §4 lists nine, as follows:
1. Single-site evaluations above the alphabet bound q ≤ 16.
2. S1 was added to C1's member list.
3. The RC method correction at `f2e02ff9`, made before any RC computation.
4. The void RF test.
5. The order of computation.
6. Floating-point use in x2 (a).
7. Reductions and citations.
8. The frozen Q-A label set.
9. Scratch hygiene: S1's files were moved, with no collision.

CHECKPOINT-S6-CORRECTIONS C16 adds eight more:
1. The n = 5 evaluations, and S1's inaccurate bound statement.
2. X-NL's Q-C tests ran in C1's common setting, not in the §4b interface.
3. x2 (a)'s tie rounding at k = 0; the label is unchanged.
4. EL and SL at different alphabet sizes.
5. The digest of `s4_c2.py` was not recorded before its run; "run unchanged" rests on the writer's statement.
6. C-PHYS's layer.
7. S1's K4 known-answer row overstated SM §5.
8. The RC method approval was given off GitHub, now quoted at #1049 c.7295474027.

The pre-freeze computations disclosed in plan §13 (x1, x2, x3 and `s1_defchecks.py`) are review findings, not execution results; x1 and x2 are repeated at S3. The committed checkpoints S1 to S5 are unchanged, and CHECKPOINT-S6-CORRECTIONS supersedes only the passages it quotes.

**Evidence qualifications.**
- *K5's refutation* rests on A5-PHYS §5.4, a paper derivation with model review only.
- *The 20 RC absence certificates* are exact (rank mod a prime). The S6 reviewer rebuilt four of the five cells independently, with positive controls; the n = 3, 2×1×1 cell was not rebuilt independently.
- *No label depends on the evaluations above q = 16* (S6 review).
- *Layers.* [K] kernel on `main`; [EA] exact algebra; [EC] exact computation; [P] paper derivation; model-written throughout.
- *Review.* Independent non-author model review. No Lean build.

**Recipe (§A.42 item 1).** From this directory, run `python3 -I <script>` with the standard library; `s4_c1.py` and `s4_c2.py` also need numpy. The expected output is the committed file named below. The S6 reviewer and the coordinator reproduced each output byte for byte, and each was reproduced again in landing preparation (Python 3.13). `s4_c2_rc.py` reproduces every result line of `s4_c2_rc.out` except its timing figures (CHECKPOINT-S5); it was not re-run in full by the S6 reviewer or in landing preparation.

| Script | Expected output | SHA-256 of the expected output |
| --- | --- | --- |
| `s1_controls.py` | `s1_controls.out` | `dc27d6be91d1f17e14d3c4e1c89d78b5c8bba86e55a4228210008ed4afca152b` |
| `xnl_check.py` | `xnl_check_rerun.out` | `b81eed0a061a0afad56d76b8920417db5b4a0b06a2ca752052e9445ab44f4b3c` |
| `s3_qb.py` | `s3_qb.out` | `eb479e2d12499c88840ab3152675da16b95c3e488d001a24cd38aee45c3f68e1` |
| `x1_separability.py` | `x1_rerun.out` | `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432` |
| `x2_qb_and_px.py` | `x2_rerun.out` | `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e` |
| `s4_c1.py` | `s4_c1.out` | `e3931d473b2adb083c30183143c6763b4b42fc4dbf2a623205169e582342d7d9` |
| `s4_c2.py` | `s4_c2.out` | `4442a3e1147b08b943191a1326a0f2111d7c2ea28e65dce406b4a86f18a436cd` |
| `s4_c2_rc.py` | `s4_c2_rc.out` (result lines) | `1aaa746f1fe519600a34273a9a7cb151eed3361602c89362c023efe82c8b7e97` (file as committed, timings included) |

## Exact contents and review history

At `f44fcc751e6cc798c065918d9dd18e5c2ca60229`:

| File | Accepted commit | SHA-256 |
| --- | --- | --- |
| A5-DEPENDENCY-AUDIT.md | `069ce5db0fd289c6397eccc6e28796731f8fe407` | `347c0725b2335c610ea07fcb85dad48f40d3d12a7189786ca361a0b933e16ee3` at `f44fcc75`; `f2a37d03f245d448e035defc0f4287921aa5149c23acb3669e13e2be9a0da62f` as landed (see the note below the table) |
| [A5-FEAS-PLAN.md][plan] | `47964c9d416f0c2e69fdc622dbd913fe4d121e43` | `7a25ee80fd35f1d604b0478fa212a9dfc9e58a4d478ee300b6fe819c5e30f998` |
| A5-SELECTION-LIST.md | `8b9f93abc7d848b551ad1ec6f2ff1d16b88d65d6` | `80fc62d0f8bb111368dc7abcff50a38d8930754a467cf61d5c7b5834c830e8a9` |
| A5-SELECTION-RESULT.md | `47964c9d416f0c2e69fdc622dbd913fe4d121e43` | `39d6c334d79146013a8d5069dc7c5bc33a24956ad18e54d670688528a693c8cf` |
| CHECKPOINT-S1.md | `688108621b2e719bc1ad39fd014e237cd6cb091b` | `138a9d5f799c689d446bbf01d57298168bc54288686db1e595173b6283bd4f64` |
| s1_controls.py | `688108621b2e719bc1ad39fd014e237cd6cb091b` | `81eb149387319b121fe0eff0b2368d0bca2087cc7bcf109b7b668d44c46d8a72` |
| s1_controls.out | `688108621b2e719bc1ad39fd014e237cd6cb091b` | `dc27d6be91d1f17e14d3c4e1c89d78b5c8bba86e55a4228210008ed4afca152b` |
| xnl_check.py | `688108621b2e719bc1ad39fd014e237cd6cb091b` | `df920d5b2e472eb88dd2759db6b17cecb78c37cb02606623182f8f79d66dee5f` |
| xnl_check_rerun.out | `688108621b2e719bc1ad39fd014e237cd6cb091b` | `b81eed0a061a0afad56d76b8920417db5b4a0b06a2ca752052e9445ab44f4b3c` |
| CHECKPOINT-S2.md | `08d23bdf71a8a7243b851d1c27fd6eb043ce9130` | `8ea457fcf77057d1830f605c59d23ba714d09cd7053022f3c9dba04fd997817c` |
| CHECKPOINT-S3.md | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `b69313d53c86fd04e2d7c3442ee95ae835bb725e3ce12afc05e53188eb628b66` |
| s3_qb.py | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `816f8bf22e1c88c69008903727343f3ea52c89475d5e96c041da1bd253d7b524` |
| s3_qb.out | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `eb479e2d12499c88840ab3152675da16b95c3e488d001a24cd38aee45c3f68e1` |
| x1_separability.py | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `f62211b7868ec80e120868ecf4788dfed45741a6206fd5b5f0b1d81910b081bf` |
| x1_rerun.out | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432` |
| x2_qb_and_px.py | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `2a08bcbcc263357ccb09a0e71792fe4b686574995ff3099e6da3cb130d99f27d` |
| x2_rerun.out | `d5d2df5feb7c905c6a55927f6f1da2d6464e5f3a` | `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e` |
| CHECKPOINT-S4-C1.md | `ed572d5e4a6ad1ae4d330979dc21d8003a695cdf` | `7c63de2c439811ff7d5c2a7b4e1943d0526d94270f260eb90cf03acc07e9675d` |
| s4_c1.py | `ed572d5e4a6ad1ae4d330979dc21d8003a695cdf` | `1dcde725e0fd5753f11950682257ffe836309d2d30b40e7af7ac3382827b2bf4` |
| s4_c1.out | `ed572d5e4a6ad1ae4d330979dc21d8003a695cdf` | `e3931d473b2adb083c30183143c6763b4b42fc4dbf2a623205169e582342d7d9` |
| CHECKPOINT-S4-C2-METHOD.md | `f2e02ff9d62d02eb673f7271ac6ae02a730abdec` | `3478f178c4bba1429a1a83aaf7b5b928e26854f03c4c1bf28a0351334ac7be06` |
| CHECKPOINT-S4-C2.md | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `7ea5191c1e1932ebb77cac519afafd42e7cfe5e2a75054d16c55e2c908064301` |
| CHECKPOINT-S4-C3.md | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `d2578d47220084e1055b8877e529648be6d1faf3b67e375b12926ebc239395bc` |
| s4_c2.py | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `7ad6160e1ae619a02861cebac7388d177b997fcbb2b159b92e1111e0cd71435f` |
| s4_c2.out | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `4442a3e1147b08b943191a1326a0f2111d7c2ea28e65dce406b4a86f18a436cd` |
| s4_c2_rc.py | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `3f1c2bd8b209507375d5e9ac0738e4cb4b3cbef076cb9610469203773df5aa7a` |
| s4_c2_rc.out | `4a98f3e959e7d78574cbb15fe59f195a4f0ec085` | `1aaa746f1fe519600a34273a9a7cb151eed3361602c89362c023efe82c8b7e97` |
| [CHECKPOINT-S5.md][s5] | `e028755cea94adac9ca55ec27ac68574a6ac2955` | `6f3db67f20166bd452a5932590a058845fd77877f7556de93938fc59be1e990c` |
| A5-S6-REVIEW.md | `f44fcc751e6cc798c065918d9dd18e5c2ca60229` | `48ca9c153a2711b6f940eb07dc992ff0ec241d856d39b6485821a8138186f28e` |
| [CHECKPOINT-S6-CORRECTIONS.md][s6c] | `f44fcc751e6cc798c065918d9dd18e5c2ca60229` | `d7d5f1e79e5ddb31716c0fa8a749a0f52256877a320ce1b02ff81b4fe66a7535` |
| x3_transfer.py | added in the landing commit (not present at `f44fcc75`) | `4b162f883a77de0fe8082f53d6890794a86bf59223772eea7bdb316f13808e59` |
| x3.out | added in the landing commit (not present at `f44fcc75`) | `fec976518d604e4955bf70c14e3cfb7852783020d3e7ffca7fb2187505b8c535` |
| s1_defchecks.py | added in the landing commit (not present at `f44fcc75`) | `1ada6206bc6d033fe402ad7ac8bfff9dfb138f28171c163799955c20baeb2968` |
| s1_defchecks.out | added in the landing commit (not present at `f44fcc75`) | `0250453b165f4a91c4a71d297998aac2a248fe0ad1fadf4d875a4c0d20359075` |

**Landing-commit wording change.** In A5-DEPENDENCY-AUDIT.md, two occurrences of "state-independent", describing the coupling graph in rows L4 and the finite-linear table, read "independent of the state" as landed. The release gate's withdrawn-claim check reserves "state-independent" for a withdrawn gravitational claim about T_Q, which the audit does not make. The meaning is unchanged. REVIEWS.md likewise redacts one local git ref name.

**Review history** (verdicts as each reviewer wrote them):
- **Dependency audit.** Review of the audit draft: "overall verdict ACCEPT-WITH-CORRECTIONS". Audit revision 1 at `fa42ac51` / `069ce5db`: "CONFIRM with two small record fixes".
- **Plan.**
  - At `fa42ac51`: "REVISE and not ready to freeze".
  - Revision 1 at `069ce5db`: "ACCEPT-WITH-NITS".
  - Revision 2 at `4461c87c`, with X-NL: "REVISE — not ready for freeze as written".
  - Revision 3 at `75edbb17`: "ACCEPT once one disclosure line is added to §13"; the line is at `ddcf414d`.
  - Selection criteria, revision 4 at `4f37e90f`: "REVISE".
  - Revision 5 at `83c7decd`: "ACCEPT".
- **Selection round.** The joint check of revision 6 and the selection round at `c8dbe82d` returned "REVISE (text only), then to the owner". The edits at `640a1d2c`: "ACCEPT". Its two non-blocking standing-line nits are applied at `47964c9d`, the frozen commit.
- **Execution.** S1 `68810862`; S2 `08d23bdf`; S3 `d5d2df5f`; S4 C1 `ed572d5e`; RC method `f2e02ff9`; S4 C2 and C3 `4a98f3e9`; S5 `e028755c`.
- **S6 result review.** "REVISE (text only). INCONCLUSIVE stands." Its corrections are applied at `f44fcc75`.

The full review texts are kept in [REVIEWS.md][reviews], and the S6 review in `A5-S6-REVIEW.md`. A normal merge commit makes every plan revision, every checkpoint and their order of commits reachable from `main`.

## Preservation conditions (§A.46 item 8)

- **Substantive, nonredundant result.** It holds: a decided verdict under a frozen rule, with the K5 refutation, the RC absence certificates and the cross-level findings, as scoped.
- **Scope and limits documented.** It holds: CHECKPOINT-S5 and CHECKPOINT-S6-CORRECTIONS.
- **Independent non-author review, and the landing checks.** It holds: ten model reviews (above). The §A.42 item 8 trace is below; it is to be rerun at the exact landing head.
- **Accountable Issue, verification status and remediation plan.** It holds: see below.
- **Explicit rationale.** It holds: see the landing basis.
- **A separate recorded owner decision authorizing the merge.** It is not yet given. It is recorded on the guiding pull request when given.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| The Q-A labels, Q-B labels, the C1 to C3 results, F1 to F10 and the verdict | [EA], [EC] and [P], reproduced, with independent model review. Independent mathematical verification beyond model review is outstanding for established-claim use. | [#1049][i1049] | A retained independent non-model proof check, or a reviewed kernel formalization of the exact statements. |
| K5's refutation | Conditional on A5-PHYS §5.4, model review only. | [#1049][i1049] | Independent verification of A5-PHYS §5.4. |
| K4 (strong-CP bound): H-top, H-det | UNDETERMINED; open. | [#1049][i1049] | Separately authorized work. |
| K6 (interacting emergent fields): B4, B5, SM §6.1's coupling, SM:144, GR:162 | UNDETERMINED; open. | [#1049][i1049] | Separately authorized work. |
| K7 (gauge algebra and couplings) | Reported only; an obligation before any retirement (OQ-1). | [#1049][i1049] | The retirement unit's plan. |
| The SM:232 bridge and the observer-level closure | Open for every rule. | [#1049][i1049] | Separately authorized work. |
| NL5 recovery by an independently motivated rule; persistent record formation; SL in the RZ regime | Not achieved; not established; not shown. | [#1049][i1049] | Separately authorized work. |
| The RC cell n = 3, 2×1×1 | Exact certificate; not rebuilt independently. | [#1049][i1049] | An independent rebuild. |
| F9: SM:428, SM:511, SM:1432 overstate the gauge stabilizer | A propagation item. | [#1049][i1049] | The retirement unit (owner c.7302596688). |

The open obligations keep their own gates, and investigating them needs separate authorization.

## Dependency trace (§A.42 item 8)

The drafting snapshot is `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d`. `main` at `955ec9272da41aeaab27c4dafc3033148718fb6f` merges into the branch without conflict and adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Main, SM, Substratum and GR at the drafting snapshot; the kernel; the recursive-substates and NATIVE-PADIC-1 records; UNIV-1 | Controls and their corpus routes; C1's known answers; K5's relabelling invariance | Support on `main`. |
| A5-PHYS r1.1 `5990f8fa` (§5.1, §5.4, N-b, N-c, H-bridge, (h3), MS3) | K5's refutation; B-H; R_q's flag; the import guard | Support on `main` through merge `8d9499a2d54fdf01f966b7bc98b887e5404402bf` (#1690), at its standing (model review only). |
| ENERGY-INV `cc826415` | Part I A; audit row R22 | Support on `main`; ENERGY-INV is on `main`. |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924`, MIX-PHYS `13929ede` | Part I A's statements; candidate mechanisms M2 to M4; audit rows R16, R27 | Support off `main`: a gap, as the plan (§10) and the audit (§6) classify it. These statements are labelled provisional wherever used, and no §4 or §5 rule and no S2 to S5 label consumes them (owner OQ-4). |
| The dependency audit r1, the selection result's D3 witness for S4, X-NL's C-XNL result (`47964c9d`, `68810862`) | Part I; Q-A's item list; R28's and R5's refutations | Support carried by this normal merge (CHECKPOINT-S6-CORRECTIONS C4). |
| The audit's and the plan's reviews | Part I; review history | Support on `main` once landed: their texts are in REVIEWS.md. |
| `x3_transfer.py` and `s1_defchecks.py`, with outputs (plan §13 digests) | Pre-freeze review findings: P-X not credited; S1 selected under D1 to D7 | Preserved on `main` with this landing; no label rests on them. The four files are added to this directory in the landing commit, with the digests plan §13 records, so CHECKPOINT-S1's "preserved as disclosed" now holds in full. Re-run with `python3 -I` in landing preparation, each output matches its digest. |
| #1232, #1271 drafts | Audit §4.1 | Provenance; carried results are cited from their copies on `main`. |
| Owner records on #1049, #914 and #873 | Authority, rulings, freeze, acceptance | Provenance of authority. |
| [Draft PR #1691][pr] | Review history | Provenance of model review. |

## Owner decisions

Owner `amaybaum`, in the coordinating session on 2026-12-01, recorded at #1049 at 06:11:46 UTC; quoted verbatim in part. [Acceptance][accept]

> I accept the A5 feasibility study at "f44fcc75" as INCONCLUSIVE, including its corrections and documented limitations. Prepare the landing records for #1691.

> The scientific verdict remains INCONCLUSIVE. Removing A5 is a framework decision, not a claim that fundamental linearity is false.

> Proceed with landing preparation and retirement planning. Freeze, retirement execution and merging remain subject to separate approval.

The same record approves the withdrawal of A5 under §A.50 item 6, with no replacement posit. Landing this record does not itself change A5, the posit ledger or any manuscript, and adopts no premise. A5's withdrawal is carried out by a separate retirement unit, whose plan is drafted under its own authorization; freezing, executing and merging it each need separate owner approval. The merge decision for this record is recorded on the guiding pull request when given (§A.46 item 8).

[i1049]: https://github.com/amaybaum/incompleteness/issues/1049
[pr]: https://github.com/amaybaum/incompleteness/pull/1691
[reviews]: REVIEWS.md
[accept]: https://github.com/amaybaum/incompleteness/issues/1049#issuecomment-7302596688
[plan]: https://github.com/amaybaum/incompleteness/blob/47964c9d416f0c2e69fdc622dbd913fe4d121e43/verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/A5-FEAS-PLAN.md#L1
[s5]: https://github.com/amaybaum/incompleteness/blob/e028755cea94adac9ca55ec27ac68574a6ac2955/verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/CHECKPOINT-S5.md#L1
[s6c]: https://github.com/amaybaum/incompleteness/blob/f44fcc751e6cc798c065918d9dd18e5c2ca60229/verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/CHECKPOINT-S6-CORRECTIONS.md#L1
