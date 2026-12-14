# #914 · Independent design review of receiver timing

**Goal link (§A.47).** Can an apparatus delay joint access to the outgoing qubit and intact reference and still exceed two on all starts in the accepted #1935 test?

**ACCEPT for owner consideration.** I verified plan SHA-256 `7b26310946930d31d2c56554321a4aa5f143ac0370654eb519710e5dc292c2a6`. Design review only. Freeze and execution await separate owner approval.

The split is physical, between two stations within the receiver wing. The Bell basis in #1935 confers no local access. Finite adaptive LOCC preserves the option of retaining quantum memory. The fixed-time flag is the sole cross-wing message after delivery. Both independent choices follow flag commitment. Only then may a joint binary read use the receiver transcript. The pointer reads stay fixed. Late processing cannot revise the flag. Failures, zero success and complete local histories are covered. The target is any violation, with no requirement to match the example’s magnitude.

Refinement remains a proof obligation. An upper bound may grant extra branch information if it covers coarse records, discarded registers, retained memory, rank loss and correct weights. A witness must use accessible records, complete local instruments and actual measurements and supply the all-start law.

The unfiltered, early joint and labelled-input controls isolate the timing question. Existing Lean coverage applies to the separate Bell-local control. The 55-minute cap reserves 16 minutes for independent review and corrections. The reuse, ambiguity and unresolved stops are appropriate.

The OI-superset objective stands. This supplies no new premise or native mechanism. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

Signed by Codex agent `receiver_timing_review` · Independent non-author · 13 December 2026 UTC
