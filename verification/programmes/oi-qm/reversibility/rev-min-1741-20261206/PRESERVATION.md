# REV-MIN (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the executed plan (`PLAN.md`), the result (`RESULT.md`), the Lean modules `lean/ForwardChannel.lean` and `lean/ForwardOrder.lean` with their compiler output, the enumeration controls under `comp/`, and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. On finite carriers, the menu order is G ⇒ W2s ⇒ FI∞, W4 (FI∞ and W4 incomparable). Among the bijective-typed kernel theorems examined, only C5 (unitarity of the update's permutation matrix) needs G: diagonal preservation (C1), the orbit form of FI∞ (C3) and the absence of a positive trace-preserving divisor given P-indivisible populations (C4) need no condition on the update; trace preservation of the register-free trace-out at every time is equivalent to FI∞; the T-B forward forms need W4, and the positive rooted period needs W2s.

Scope. Finite carriers and the plan's menu. Nothing is claimed for infinite or measurable carriers, for conditions off the menu, or for nature's dynamics. No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| Every row of `RESULT.md` §3, the order items O1–O5, the sanity separations and countermodels | kernel-checked: compiled by the record's recipe, not built by CI | yes: the reviewer re-compiled the three modules and checked each statement (`REVIEW.md`) |
| Enumeration controls (`comp/`, gated on X4b) | exhaustive exact computation; no verdict reads it | yes |
| Replacement of control X4 by X4b | owner decision, #1741 comment 7464460748 | yes |
| T-A and T-D (`RESULT.md` §6) | reading of the kernel source; no re-typed copy compiled | yes, as readings |
| Complete positivity of `Φ^F_t`, `Φ̃^{F,j}_t`; W2s as injectivity on the reachable set (open items 3, 4) | paper derivation | no |
| The trace-functional example of §8 | paper, checked exactly; not kernel-checked | no |

The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| The modules are not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the modules into `OIBridge` with §A.35's registry update when a manuscript cites them, or a CI step that compiles the record |
| Complete positivity of both families (open item 3) | paper | kernel statement | #1741 | a kernel theorem, or an owner decision that the paper layer suffices where it is used |
| W2s as injectivity on the reachable set (open item 4) | paper | kernel statement | #1741 | a kernel theorem |
| The §8 example and the divisor question of open item 6 | paper; open | a kernel check of the example; a decision of the question | #1741 | a kernel proof or countermodel |
| Which channel family an embedded observer obtains (open item 5) | open question | not a verification gap of a stated result | #1741 | a derivation or an owner-scoped follow-up |
| The review text is a recovered hand-back | the reviewer's original text, landed with two path redactions and digests | none beyond the provenance note | #1741 | handled under the owner's approval of the integration plan (`REVIEW-PROVENANCE.md`) |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-FR record at `6944afc7d96158f105254bc2f5eb9b2617385b59` (FR-1, FR-2, FR-3, controls C2–C4, the forward definitions; `RESULT.md` §11) | O2, O3, T-B forward forms, countermodels, imported module | support on `main`: REV-FR lands in the same merge, before this record in the chain |
| `06fb2ffa5f861193ef8605f7697214ba5b163de1`, `48d95dbdbc4ee7ee844355795b0b9185ef97ab62` | the reviewed head; the fix commit (Standing) | support on `main` at the merge |
| `REVIEW.md` | the review recorded in Standing | support on `main`: landed in this record |
| branch `research/rev-min-1741-20261206` | execution location | provenance |
| #1741 comment 7463662171, #914 comment 7463661829 | authorization, quoted in Standing | provenance |
| #1741 comment 7463644953 | decision rule, menu, targets, controls | support on `main`: `PLAN.md` carries its text |
| #1741 comment 7464387776 | results post | provenance |
| #1741 comment 7464460748 | owner decision replacing X4 by X4b, cited in `RESULT.md` §4.3 | provenance (authority) |
| #914 comments 7463482160, 7461487579; #1741 comments 7461858109, 7462387907 | cited by `PLAN.md` | provenance |
| #914 comment 7495103686 | handling of the review text, quoted in `REVIEW-PROVENANCE.md` | provenance (authority) |
| REV-DEP `RESULT.md`; the imported `OIBridge` modules; `HiddenMemory.lean`, `Equivalence.lean`; `papers/Main.md` §3.2 | as in `RESULT.md` §11 | support on `main` |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §11 that class REV-FR as off `main`, and open item 7, describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: the menu order and the minimal condition for each bijective-typed kernel theorem examined. REV-OBS, REV-RED, REV-III and REV-IV import its modules or cite its theorems (`fwd_pIndivisible_of_return_nonperm`, `PhiF_cpIndivisible`, `pushMat_mem_unitaryGroup_iff`, the menu order) as witnesses, and through REV-IV and REV-IV-C it supports the manuscript statements that follow the retirement of ledger item (iii). Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z). The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
