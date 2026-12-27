# REV-OBS (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the executed plan (`PLAN.md`), the result (`RESULT.md`), the Lean modules `lean/InterventionNecessity.lean` and `lean/InterventionRealization.lean` with their compiler output, the enumeration `comp/obs_enum.py` with its output, and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. In the stated forms, the observational input that Main §1.2 and ledger item (iii) cite forces at most FI∞ ∧ W4 on the menu. No passive condition forces bijectivity. The stationarity condition is necessary for agreement with a uniform-prior reversible description, exact for passive experiments, and not sufficient in `𝔈_perm` (`fc`). Intervened statistics separate some irreversible updates that every passive statistic leaves indistinguishable (the six-state map, the P1 hidden-merge signature at one visible root under intervention), and never separate an update whose visible output is a bijective function of the visible input (the hidden merge).

Scope. Finite carriers, the families `𝔈_perm`, `𝔈_reset` and the passive family, and a reversible description with the uniform prior and the same visible maps. Nothing is claimed for coherent-level statistics, for interventions outside these families, or for nature's dynamics. Under Main §3.4's comb, where the reversible description chooses its own prior and instruments, every finite update is indistinguishable at every finite horizon. No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| Every row of `RESULT.md` §3, the passive conditions, the named models and the specializations | kernel-checked: compiled by the record's recipe, not built by CI | yes: the reviewer re-compiled the five files and checked the statements (`REVIEW.md`) |
| §5.2 per-update separations; P3 tallies; the conjecture at `|V| = 2`, horizon 2, `𝔈_perm` | kernel for the separations; exhaustive exact enumeration for the tallies; the conjecture is enumeration only | yes |
| E2 ⇒ FI∞ ∧ W4 (label A) | paper, cited, not rendered as a verdict | no |
| §5.3: agreement at every horizon forces FI∞ ∧ W4 (reading (a) of REV-IV's M15) | one paper step (matched records give equal `Γ_t`) with kernel steps | yes: the paper step was checked in this review |
| §5.3 measurable carriers | paper | no |
| §8 item 7 tally (642 Red members, all bijective) | exhaustive exact enumeration, a discovery datum, not a theorem | yes |

The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| The modules are not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the modules into `OIBridge` with §A.35's registry update when a manuscript cites them, or a CI step that compiles the record |
| The paper step of §5.3 (matched records give equal `Γ_t`) and label A (E2 ⇒ NR) (open item 4) | reviewed paper step; label A paper, unreviewed | kernel statements | #1741 | kernel theorems |
| Measurable carriers in P2 (open item 5) | paper | review or kernel statement | #1741 | a reviewed derivation |
| General characterization of P1 in `𝔈_perm`, `𝔈_reset`; the conjecture (open item 1) | open; enumeration evidence only | a proof or countermodel | #1741 | a kernel theorem or countermodel |
| Matching of `fc` in `𝔈_reset` with `|H'| > 4` (open item 2); P2 with interventions (open item 3) | open | a proof or countermodel | #1741 | a kernel theorem or countermodel |
| Agreement with Red forcing G (open item 7) | answered negatively by REV-RED (`fr_reduced_agreement`) | none for this record | #1741 | REV-RED, landing in the same merge |
| Main §1.2's "at some step order" (owner question, open item 6) | kernel facts `six_map_eq`, `e1_of_e2`, `six_marginal_not_doublyStochastic` | an owner decision on the sentence's scope | #1741 | a recorded owner decision |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-FR record at `6944afc7d96158f105254bc2f5eb9b2617385b59` (`RESULT.md` §10) | passive layer, specializations, `nr_of_bijective`, imported module | support on `main`: REV-FR lands in the same merge |
| REV-MIN record at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` (`RESULT.md` §10) | passive verdicts, `chain_e2K`, imported modules | support on `main`: REV-MIN lands in the same merge |
| `6aa2730297416f901a105addf79628dca3da25b9`, `02d0f066929e579c8353a649d6b5b658d5162da6` | the reviewed head; the fix commit (Standing) | support on `main` at the merge |
| `REVIEW.md` | the review recorded in Standing; the reviewed paper step of §5.3 | support on `main`: landed in this record |
| the reviewer's discovery scripts that found `fc` (`RESULT.md` §9) | discovery only; `fc` is checked in the kernel here | provenance |
| branch `research/rev-obs-1741-20261206` | execution location | provenance |
| #1741 comment 7465349404, #914 comment 7465349038 | authorization, quoted in Standing | provenance |
| #1741 comment 7465277643 | decision rule, targets, controls | support on `main`: `PLAN.md` carries its text |
| #1741 comment 7472495439 | results post | provenance |
| #1741 comments 7465023386, 7465056971, 7465079917, 7464460748 | cited by `PLAN.md` | provenance |
| the imported `OIBridge` modules; `papers/Main.md` §1.2, §3.4; the reversibility-consequences brief on `main` | as in `RESULT.md` §10 | support on `main` |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §10 that class REV-FR and REV-MIN as off `main`, and open item 6's landing clause, describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: what the cited observational input forces on the information-preservation menu, with the experiment families defined explicitly. REV-RED imports its modules; REV-III, REV-IV and REV-IV-C cite its models and theorems (`six`, `hidMerge`, `uniformReal`, `nr_of_bijective`, `fiInfty_w4_of_nr`, `E1`) as witnesses, and its §5.3 is the conditional theorem of REV-IV's reading (a) of M15. Through REV-IV and REV-IV-C it supports the manuscript statements that follow the retirement of ledger item (iii), and its P1 signature is the falsifier disclosed as lost under the commitment reading (REV-IV §7(b), REV-IV-C §5(b)). Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z). The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
