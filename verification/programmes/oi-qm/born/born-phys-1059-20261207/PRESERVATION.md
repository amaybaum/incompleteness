# BORN-PHYS (#1059): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds:
- the plan (`PLAN.md`) and the result (`RESULT.md`);
- the code `comp/classify.py`, `comp/physalg.py` and `comp/cp6.py`, with the outputs `comp/first.out` and `comp/phys.out`;
- the Lean file `lean/BornPhys.lean` with its output;
- the independent result review (`REVIEW.md`), with its provenance in `REVIEW-PROVENANCE.md`.

The directory is unchanged from the BORN-PHYS head `644b914f50673ac8d5f21d058b048957a8763afe`. It lands in the same merge as BORN-NAT, whose code imports `comp/classify.py` and `comp/physalg.py`.

**Result.** D4: `nonmonomial-fitted-only`, on C4, C5, C6, $K_{1,3}$, $K_{3,3}$ and the cube at $q=3,5$, with the native class taken as N1 and N2. The native negative follows from the definitions of N1 and N2 on the listed instances. The non-monomial actions found are fitted, on $K_{1,3}$. C5 is open at every listed time. The lane criterion is not met: no outcome derives H0, W6 or the Born rule.

**Scope.** Kernel theorems certify the stated implications, not the physical standing of full HM, DQ (i), the stabilizer rule or the fixed-rest preparations. No premise is adopted. No manuscript, posit-ledger entry, registry, `OIBridge` module or `AGENTS.md` text is changed.

## 2. Verification status

| Claim | Evidence layer | Independently reviewed |
|-|-|-|
| `JE`, `JE_map`, `JE_indep`, `blockMonomial_of_diag` (L4), `orbitSpan`, `diag_on_K_of_diag_on_S`, `blockMonomial_of_diag_S`, `weilForm_eq_zero`, `nonvac` | kernel-checked (`lean/BornPhys.lean`; 7 axiom lines, each `[propext, Classical.choice, Quot.sound]`); compiled by the record's recipe, not built by CI | yes: the reviewer recompiled it |
| Per-instance labels and controls (`phys.out`) | exact finite computation | yes: the reviewer re-ran `cp6.py` with byte-identical output |
| `monomial-forced` on C4, C6, $K_{3,3}$ and the cube | composition of BORN-HM's FH with `blockMonomial_of_diag_S`, on paper; on C4 the $\{0,1\}$-diagonal decomposition is assumed, not derived | reviewed; it stays a paper step |
| N2 admissibility, NS models, frame functions | paper links (`RESULT.md` §2) | reviewed; not kernel-checked |
| Answer (a) and the verdict's second clause | cited BORN-MIX results (model-reviewed, not established) and the frame-function paper lemma | reviewed; they carry BORN-MIX's status |

A review is evidence of review, not independent mathematical verification, and preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4).

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|-|-|-|-|-|
| Composition of FH with `blockMonomial_of_diag_S` | reviewed paper step | a kernel proof | #1059 | a kernel theorem |
| The $\{0,1\}$-diagonal decomposition on C4 | assumed | a derivation | #1059 | a derivation, or the label kept conditional |
| C5 fitted models at times with $\ell^K_t\neq0$ and $C_t\bigcap_iN_i^{01}=0$ | open | a model or an exclusion | #1059 | BORN-HM's open item, sharpness beyond NS |
| Native rules outside N1 and N2; preparation sets without single-site fixed-rest preparations; even $q$, non-additive or rounded updates | not examined | an investigation | #1059 | separately authorized units |
| `lean/BornPhys.lean` is not built by CI | kernel, compiled by the record's recipe | a CI build | #1059 | as for BORN-NAT |

## 4. Off-`main` reference trace and supporting units

The trace for this record is part of BORN-NAT's (`../born-nat-1059-20261207/PRESERVATION.md` §4). Every commit this record cites is an ancestor of the merge `663de825ca630ebf3ed898a8aaf9d6ae2aa698b3`. That includes its reviewed head `90a71fef`, its head `644b914f` and the heads of BORN-HM, BORN-W6-SYMP, BORN-WINDOW, BORN-GRAPH and BORN-PARITY-LEAN.

The rows of `RESULT.md` that class those five as support off `main` are support on `main` at the merge. The five land as supporting material at their own verification status, set out in `../born-nat-1059-20261207/PRESERVATION.md` §6. Owner decision, #914 comment 7510142842 (`amaybaum`, 2026-12-08): "Inclusion on `main` does not independently establish its scientific claims, adopt new premises or resolve outstanding research obligations."

BORN-MIX `RESULT.md` §4 and Main §3.1 and §3.4 are on `main`. The #1059 and #914 comments cited are provenance.

## 5. Rationale for preservation

BORN-NAT's code imports this record's `classify.py` and `physalg.py`. The record's kernel theorems (L4, `blockMonomial_of_diag_S`, `weilForm_eq_zero`) are the reduction BORN-NAT's plan builds on. Owner decision, #914 comment 7510026930 (`amaybaum`, 2026-12-08): "Reproducibility requires the BORN-PHYS code, and the freeze-order claims require the original commit ancestry." The merge needs a separate owner approval (§A.46 item 8, §A.50 item 1).
