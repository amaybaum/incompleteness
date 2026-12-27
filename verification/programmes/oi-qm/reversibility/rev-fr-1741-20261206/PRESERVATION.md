# REV-FR (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the executed plan (`PLAN.md`), the result (`RESULT.md`), the Lean module `ForwardRootedReturn.lean`, the enumeration `r29_class_enum.py`, and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. For finite carriers and rooted preparations, a return on the prepared support (W2s) suffices for the periodicity of the rooted family (row R15→ of the REV-DEP audit); identity return (W4) does not (C4); W2s is not necessary (C2); with a full-support prior W2s is bijectivity (FR-3). The rooted families of finite forward realizations satisfying W2s are exactly `PPer`. For the R29 class of `F₂`-linear updates with `A` invertible and `C A⁻¹ B = 0`, Lemma 2(ii)–(iv) and Corollary 1 of Main hold with no condition on `D`, so global bijectivity of the update is not needed within the class.

Scope. Finite carriers. Nothing is established about the six full-carrier rows of REV-DEP, infinite carriers or nature's dynamics. No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. The module lies outside the Lake project; a manuscript citation of its identifiers needs §A.35's registry update and a move into `OIBridge`.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| FR-1, FR-2, FR-3, the `PPer` identification, controls C1–C4 | kernel-checked: compiled by the record's recipe (`RESULT.md` §1), not built by CI | yes: the reviewer re-ran the compile and checked every statement against the plan (`REVIEW.md`) |
| R29 class statement | paper derivation, with exhaustive exact enumeration for `s + r ≤ 4` and countercontrols X1–X4 as control; Corollary 1's last step uses the kernel's separability-threshold theorems | yes: the reviewer checked every step and re-ran the enumeration, output byte-identical |
| Replacement of one P4 sub-check | owner-approved under §A.41 (#1741 comment 7462387907); first-run output kept in `RESULT.md` §5 | yes |
| The audit classification carried in `RESULT.md` §4 (H12-2, R28b at W4) | REV-DEP's paper classification, not re-examined here | not by this record |

The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| The module is not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the module into `OIBridge` with §A.35's registry update when a manuscript cites it, or a CI step that compiles the record |
| R29 class statement in the kernel | reviewed paper derivation with exact enumeration for `s + r ≤ 4` | a kernel form; it needs a channel layer for non-unitary `V_F` with partial trace | #1741 | a kernel module, or an owner decision that the reviewed paper layer suffices |
| H12-2 and R28b at W4 | REV-DEP paper classification | independent review of those rows | #1741 | a reviewed derivation in REV-DEP's remediation plan |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| `123b66f9305e4ce3bd79715066295d9a5d69b074`, `6944afc7d96158f105254bc2f5eb9b2617385b59` | the reviewed head; the fix commit (Standing) | support on `main` at the merge |
| branch `research/rev-fr-1741-20261206` | execution location | provenance |
| `REVIEW.md` | the review recorded in Standing | support on `main`: landed in this record |
| #914 comment 7461857781, #1741 comment 7461858109 | authorization, quoted in Standing | provenance |
| #1741 comment 7461641276 | decision rule, controls, R29 statement | support on `main`: `PLAN.md` carries its text |
| #1741 comment 7462620228 | results post | provenance |
| #1741 comment 7462387907, #914 comment 7462387544 | owner approval of the checker replacement, cited in `RESULT.md` §5 | provenance (authority) |
| #914 comments 7461487579, 7369522074 | earlier authority cited by `PLAN.md` | provenance |
| #914 comment 7494279551 | preservation of the review text, quoted in `REVIEW-PROVENANCE.md` | provenance (authority) |
| `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md`; `papers/Main.md` Lemma 2, Corollaries 1–2; the imported `OIBridge` modules | as in `RESULT.md` §8 | support on `main` |

No reference is support off `main`.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result. REV-MIN, REV-OBS, REV-RED, REV-III, REV-IV and REV-IV-C import its module or cite FR-1, FR-3 and controls C2–C4 as witnesses, and through REV-IV and REV-IV-C it supports the manuscript statements that follow the retirement of ledger item (iii). Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z). The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
