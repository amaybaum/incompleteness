# REV-III (#1741): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the executed plan (`PLAN.md`), the census record (`CENSUS.md`), the result (`RESULT.md`), the Lean files `lean/Census.lean` and `lean/RevIII.lean` with their output and the cited list, the enumeration and decision scripts under `comp/` with their outputs, and the independent result review (`REVIEW.md`, provenance in `REVIEW-PROVENANCE.md`).

Result. The record's kernel results K0, K1 and K3 (finite carriers): every invariant probability lives on the eventual image, on which the update is a bijection and the uniform law is invariant with maximal entropy (K1); double stochasticity of every one-step kernel is equivalent to a uniform visible marginal at every step under any prior, and to E1 (K3); forward deterministic realizations have exactly the stochastic laws (K0). The preregistered decision rule returns `keep`. Its only supporting row, Nat-1, restates item (iii), so the support is circular, and the verdict is not evidence for retaining reversibility (owner direction, #914 comment 7483443612, `amaybaum`, 2026-12-07T13:25:17Z). The frozen verdict is not reinterpreted (§A.39); REV-IV and REV-IV-C classify the rows without Nat-1.

Scope. Finite carriers. The answer to the owner's question in `RESULT.md` §4.1 covers the rows this record examines and is not corpus-wide. No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. The record carries the label WIP / UNVERIFIED.

## 2. Verification status

| Result | Evidence layer | Independently reviewed |
|-|-|-|
| K0, K1, K3 and their controls (`RESULT.md` §2) | kernel-checked: compiled by the record's recipe, not built by CI | yes: the reviewer replayed the kernel, the enumeration, the census self-test and the decision script (`REVIEW.md`) |
| Enumeration controls E-C1 to E-C7 and the replayed REV-OBS tally | exhaustive exact computation | yes |
| The census (`CENSUS.md`) | mechanical classification from a Lean run; hand adjudication for the cited, typed, hypothesis-position rows, eight of them left unadjudicated | yes, with the reviewer's reading of the eight rows (not kernel-backed) |
| The `need` table and the verdict `keep` | entries made by the writer; the script checks witnesses and axiom lines, not row content | yes; the review states that `keep` is decided by the choice of `Nat` rows, not by the mathematics |
| Classes and witnesses of §4.1 | as given by the independent review | yes |
| Fixes 1–9 at `e8d72a11` | applied by the writer | the verification that they implement the review's fixes is open |

The review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation stays open until it is resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| Fixes 1–9 (`e8d72a11`) against the review's texts | applied by the writer; label WIP / UNVERIFIED | a recorded verification that each fix implements the review's text | #1741 | the integration pull request's reviewer recording that verification; the label is then removed by a Standing correction, or stays with the failed fixes named |
| The eight unadjudicated census rows of `RESULT.md` §4.1: `PhysicalC4Discharge.routed_forces_indivisible_somewhere`, `PhysicalC4StorageReadback.routedAtStorage_forces_indivisible_somewhere` (both cited in Main), `Reciprocity.theorem_19`, `StructuralClosure.bijectiveOperator_conjTranspose`, `LiftSource.correlationExtension_preservesDiag`, `ThermalOrientation.transported_gibbs`, `PairIdentification.twoBranch_of_signed_spectral_classification`, `MinimalRepertoire.phaseFree_of_cyclic` | the REV-III reviewer's reading, not kernel-backed; unclassified in this record | a classification of each row | #1741 | REV-IV rows I1–I8, accepted by its result reviewer and carried unchanged in REV-IV-C's row table: I1 and I2 class C at W4>s (W2s sufficient), kernel; I3 class B, kernel (exact algebra); I4 and I5 class B, reading; I6 to I8 class D, reading. They land in the same merge. This record keeps them unadjudicated, as frozen |
| The verdict `keep` rests only on Nat-1 | frozen preregistered verdict, circular support | none: a frozen verdict is not reinterpreted | #1741 | the classification without Nat-1 in REV-IV and REV-IV-C, and the owner's decision on item (iii) at #914 comment 7493547671 |
| Census and C2 coverage beyond the rows examined (`RESULT.md` §4.1, §6 items 2–4) | mechanical counts outside Main; no K0 row for the cone of §3.3, §4.6, the continuous path, the readback and stochastic-inverse lemmas | trace of the remaining sites | #1741 | REV-IV's trace and row table (264 row-directions) |
| The Lean files are not built by CI | kernel, compiled by the record's recipe | a CI build | #1741 | moving the modules into `OIBridge` with §A.35's registry update when a manuscript cites them, or a CI step that compiles the record |

## 4. Off-`main` reference trace (§A.42 item 8)

Every commit below is an ancestor of the integration head and becomes reachable from `main` in the integration merge.

| Reference | Claim it is attached to | Class |
|-|-|-|
| REV-FR record at `6944afc7d96158f105254bc2f5eb9b2617385b59` (`c3_support_return_not_bijective`, `fr3_full_support`) | Nat-1 countermodel; W2s = G at full support | support on `main`: lands in the same merge |
| REV-MIN record at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` (`ForwardChannel`, `ForwardOrder`) | CP- and P-indivisibility rows, `m2`, `m3_facts`, C5 | support on `main`: lands in the same merge |
| REV-OBS record at `cc82efdcbcba86034b88e9763451846feceb9b76` (`InterventionNecessity`) | `E1`, `six`, `hidMerge`, `uniformReal`; the replayed tally; the FI∞ ∧ W4 bound | support on `main`: lands in the same merge |
| REV-RED record at `2ac7986f765d852fc538364405b8f24c578d58f9` | the FI∞ ∧ W4 bound under Red | support on `main`: lands in the same merge |
| `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` | the Lean environment's `OIBridge` sources | support on `main` |
| `412ff4a26216abf4ab9ecb5eae1934510ff96af3`, `e8d72a113b2a59069f63e83478bceb7804e66131` | the reviewed head; the fix commit (Standing) | support on `main` at the merge |
| `REVIEW.md` | the review, and the classes and witnesses of §4.1 given by it | support on `main`: landed in this record |
| REV-IV and REV-IV-C (rows I1–I8; the classification without Nat-1) | the remediation of the eight rows; Standing | support on `main`: land in the same merge, after this record in the chain |
| branch `research/rev-iii-1741-20261207` | execution location | provenance |
| #914 comments 7482199278, 7483140555; #1741 comment 7479986709 | resumption authority; the owner's question; the plan (`PLAN.md` carries its text) | provenance; the plan's text is support on `main` through `PLAN.md` |
| #914 comment 7483443612 (`amaybaum`, 2026-12-07T13:25:17Z) | the owner direction on the verdict, quoted in `RESULT.md` §4.1 and §6 | provenance (authority) |
| #1741 comment 7483477059 | results post | provenance |

No reference is support off `main` once the integration merge lands. The rows of `RESULT.md` §7 that class the predecessors as off `main` describe the state before that merge.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: K1 and K3 are new kernel results that REV-IV cites as witnesses (Lemma 3 on the eventual image, the doubly stochastic marginal at E1), its census output is the input of REV-IV's census map, and its preregistered `keep`, with the circularity of its support stated, is part of the record of how item (iii) was assessed. Preparation follows the owner's approval of the integration plan at #914 comment 7495103686 (`amaybaum`, 2026-12-07): "Preserve historical verdicts, including REV-III's circular KEEP and REV-IV's INCOMPLETE." The merge needs a separate owner approval naming this record (§A.46 item 8, §A.50 item 1).
