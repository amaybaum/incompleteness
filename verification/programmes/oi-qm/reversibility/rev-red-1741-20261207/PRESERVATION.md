# REV-RED (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the executed plan (`PLAN.md`), the result (`RESULT.md`), the Lean module `lean/ReducedAgreement.lean` with its compiler output, the enumeration under `comp/` (`red_enum.py`, its output, and the C helper `red_sweep.c`), and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. In `𝔈_perm`, `𝔈_reset` and the passive family, agreement with a uniform-prior reversible description at every horizon, with reducedness (Red), Rec and full support, does not force bijectivity: the kernel countermodel `fr` on `Fin 2 × Fin 4` is matched at every horizon by its restriction (`fr_reduced_agreement`). The mechanism is general (L1: a transient merge onto a product carrier on which the update is a bijection, with balanced one-step weights). Red with the stationarity condition at every horizon does not force bijectivity either (L3, `fc`). Under tree-separation, bijectivity is equivalent to response-tree stationarity (L4).

Scope. Finite carriers, full support, the uniform prior on both sides and the three families. No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| L1, L2, L3, L4, the refinement bound, `treeSep_of_red` (with an identity letter), the controls of §4.1 | kernel-checked: compiled by the record's recipe, not built by CI | yes: the reviewer replayed the six files and checked the statements (`REVIEW.md`) |
| Enumeration R1–R5, L3, L4s, CS and the `|H| = 4` sweep | exhaustive exact computation; the C helper is checked against Python on a seeded sample | yes |
| The menu consequence "forces FI∞ ∧ W4 and no stronger" | REV-OBS §5.3's paper step with kernel steps from REV-OBS and REV-MIN, and `fr`'s ¬W2s, ¬G | yes, as carried from REV-OBS |
| §6 item 5, the size bound `|H| ≤ |H_E|^{|V|}` under Red ∧ TM | paper, from the definitions | no |
| §8 items 1 and 2 | discovery data from exhaustive computation within `|H'| ≤ 4`; not theorems | yes |

The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| The module is not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the module into `OIBridge` with §A.35's registry update when a manuscript cites it, or a CI step that compiles the record |
| The paper step carried from REV-OBS §5.3 | reviewed paper step | kernel statement | #1741 | a kernel theorem (REV-OBS remediation plan) |
| Size bound of §6 item 5 | paper | review or kernel statement | #1741 | a reviewed derivation or kernel theorem |
| Minimality of the carrier with agreement forcing G (open item 1); necessity of TM (open item 2) | open; discovery data only | a proof or countermodel | #1741 | a kernel theorem or countermodel |
| `treeSep_of_red` without an identity letter (open item 3) | open | a proof or countermodel | #1741 | a kernel theorem or countermodel |
| L5, the horizon bound (open item 4) | not attempted | a proof | #1741 | a kernel theorem |
| The review text is a recovered hand-back | the reviewer's original text, landed with one path redaction and digests | none beyond the provenance note | #1741 | handled under the owner's approval of the integration plan (`REVIEW-PROVENANCE.md`) |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-OBS record at `cc82efdcbcba86034b88e9763451846feceb9b76` (`RESULT.md` §10) | imported module, L2 menu verdict, R1 | support on `main`: REV-OBS lands in the same merge |
| REV-MIN record at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` | menu verdict, imported modules | support on `main`: lands in the same merge |
| REV-FR record at `6944afc7d96158f105254bc2f5eb9b2617385b59` | ¬W2s for `fr`, imported module | support on `main`: lands in the same merge |
| `3a989f730c435a50a3a3f0800d817ba75c1d0119`, `2ac7986f765d852fc538364405b8f24c578d58f9` | the reviewed head; the fix commit (Standing) | support on `main` at the merge |
| `REVIEW.md` | the review recorded in Standing | support on `main`: landed in this record |
| branch `research/rev-red-1741-20261207` | execution location | provenance |
| #1741 comment 7474463363, #914 comment 7474462773 | authorization, quoted in Standing | provenance |
| #1741 comment 7474056604 | decision rule, targets, controls | support on `main`: `PLAN.md` carries its text |
| #1741 comment 7477924331 | results post | provenance |
| #1741 comment 7472495439; #914 comments 7461487579, 7465078572, 7465392532; the exploratory probes of `PLAN.md` §3 | as in `RESULT.md` §10 | provenance |
| the imported `OIBridge` modules; `papers/Main.md` §1.2, §3.4; the external literature of `RESULT.md` §10 | as in `RESULT.md` §10 | support on `main`; external literature as context |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §10 that class REV-OBS, REV-MIN and REV-FR as off `main`, and open item 6's landing clause, describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: it closes the one route REV-OBS left by which the cited observational input could force bijectivity, with a kernel countermodel. REV-III and REV-IV cite `fr_reduced_agreement` for the bound that observation forces at most FI∞ ∧ W4 (REV-IV's reading (a) of M15), and through REV-IV and REV-IV-C it supports the manuscript statements that follow the retirement of ledger item (iii). Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z). The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
