# OI | Ordered detector plan and preservation | 12 December 2026

## Decisions for the owner

1. **Consider freezing and executing [Revision 1](detector/PLAN-r1.md)** at SHA-256 `0519ae73fa8f8acd3ab71692fcd6017b0f8b8d2e57a33cbc57dac0c68805d002`. The [independent non-author review](detector/PLAN-REVIEW.md) accepted this exact text. [#914 records both documents](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7646345606). The proposed paper cap is 50 minutes, inclusive of the first 10 minutes for admission. Execution and freeze each remain pending.
2. **Consider a normal preservation merge of [#1905](https://github.com/amaybaum/incompleteness/pull/1905)** at `02c0a007936b84ea8b01144498e230e22ecf3fc0` under the existing integration gates. [Ordinary CI](https://github.com/amaybaum/incompleteness/actions/runs/48942263862) passed and the draft is clean against the current main. [Current queue](queue/README.md). No further merge follows from either decision.

## The proposed comparison

Can the same quantum detector respond differently to excitation and relaxation in a way that rules out the specified classical carrier with causal feedback? The comparison gives that rival a disturbing read, a classical bit, feedback and correlated noise. One implementation must fit all calibration and observation arms. A successful fit of the asymmetry alone leaves the complete joint records to be compared. An exposed controller output requires a corresponding operational observation in the other model. Any difference already present in access or calibration must be identified separately.

The [reviewed text](detector/PLAN-r1.md) supersedes the [initial draft](detector/PLAN.md). Its controls now specify the baseline, both individual contacts, a transverse cross check, and a separate known drive and meter for response. The first 10 minutes would test applicability of existing results and simultaneous control feasibility for a nonzero return. If an existing result settles the exact question, cite it and stop. Empty, degenerate, undefined or unsupported controls also stop the comparison. Only a successful admission allows use of the remaining 40 minutes to seek a countermodel first and assess discrimination within the stated class. No admission check or scientific execution has been conducted.

## Completed science

- [#1838 owner acceptance](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7646271007) covers [#1907](https://github.com/amaybaum/incompleteness/pull/1907) at `a827aaf715347e043de8c6f04a20a10f4e9ae277`. The earlier-cut exclusion, loaded-sum identity and exact threshold are kernel-checked on explicit wave rows. Their identification with the archived update remains a reviewed paper argument. Access to an original preparation can depend on other records, including compressed returns. Physical acquisition is a separate open condition.
- [G-QL acceptance](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7645498938) retains the centered theorem in Lean and complete periodic constancy on paper. No wave or gravity proof was repeated.

The `previous/` directory includes the original 43-file evidence package, unchanged. Use this README and [queue](queue/README.md) for the current decisions. The earlier archive records the position before #1897 landed. Its original proposal is kept for provenance.

Quantum reconstruction remains the highest scientific priority. Effective preparation-law independence, physical relativity, active operational equivalence and quantum-specific fluctuations remain distinct open questions. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped. No board workflow, cleanup operation, new premise, manuscript edit or verification infrastructure change.
