# Kernel-checked sharp recovery bounds

The standalone Lean module proves the two recovery ceilings, attainment and the full four-case hierarchy for complex-linear qubit maps in the specified fair binary-report model. It separately proves the implication from the selected calibrated probabilities and derives those probabilities for CPTP operations from normalized Choi positivity. The optional fixed signed-axis comparison is also checked. [Approved plan](../RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN.md#kernel-check-the-sharp-qubit-recovery-theorems) · [Lean source](RecoveryBounds.lean)

The owner authorized this execution on 2026-12-09 for plan SHA-256 `da36fedaba3d184513ddd4658525c9b797af9f47b25894b6b2aaf6b20cf109df`. The proof is one standalone module. The checked snapshot was continued in the same workspace after a session interruption. The final kernel run completed within the research cap and the accumulated Lean command CPU was 358.944 seconds. [Measured runs](LEAN-TIME.tsv)

## Exact mathematical scope

The channel operations are linear maps on complex two-by-two matrices. The checked `BinaryDevice` hypotheses include unflagged erasure and average or branchwise recovery on the whole calibrated Bloch ball. The proof keeps affine translations. Each encoder is weighted by one half, and `fair_record_trace` proves the resulting branch trace on every normalized input. PTP maps are trace-preserving operations taking positive semidefinite matrices to positive semidefinite matrices. The proof establishes the normalized Bloch-state positivity criterion and derives local ball preservation for that class. CPTP uses the existing OIBridge Choi and trace-preserving definitions. [Channel statements and bridge](RecoveryBounds.lean#L946) · [PTP class](RecoveryBounds.lean#L1435)

| Encoding requirement | Correction requirement | Greatest aggregate gain | Greatest branch-consistent gain |
| --- | --- | ---: | ---: |
| CPTP | CPTP | $2/9$ | $1/9$ |
| CPTP | PTP | $1/3$ | $1/3$ |
| PTP | CPTP | $2/3$ | $1/3$ |
| PTP | PTP | $1$ | $1$ |

Each entry is an `IsGreatest` result, including a realizing device in the stated class. The attaining linear depolarizing maps have the checked branch trace, unflagged erasure and full affine return equations. [CPTP sharpness](RecoveryBounds.lean#L1154) · [Other sharpness theorems](RecoveryBounds.lean#L1592)

The geometric argument constructs the positive singular frame from the real Gram spectrum and proves the proper orientation and transpose trace identities. It derives the inverse-sum bound rather than taking an operator or nuclear-norm estimate as input. The calibration-only theorems take the branch-resolved probabilities in the selected orientations as hypotheses. Separately, the Pauli-Choi bridge obtains those probability bounds from CP and trace preservation, including the normalization and four joint sign effects. The PTP cases use the translation-safe contraction proof and the spectral estimates at the appropriate stage. [Calibrated ceilings](RecoveryBounds.lean#L235) · [Pauli-Choi probability law](RecoveryBounds.lean#L762)

The fixed-menu witnesses are stated in the Bloch-affine ball-preserving model. They have isotropic gains $3/8$ in the aggregate test and $1/4$ in the branch-consistent test and satisfy the four-outcome law in every proper signed-axis frame. This endpoint concerns the specified fixed frames. Physical implementation of the independently selected composite tests, source preparation and native feedback remains outside this mathematical proof. **Physical measurement sourcing remains NOT PASSED.** [Fixed-menu witnesses](RecoveryBounds.lean#L1831)

## Reproduce the kernel check

Use Lean v4.33.0 at compiler commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, OI checkout `825b9ccd7e92eabe661eb695d17f444b2a12687e`, and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The pinned manifest SHA-256 is `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53`. The existing built imports were reused. For a fresh scratch environment use the archived import-specific cache procedure with this module's four import roots. [Pinned setup](../../comp1-lean-bridge-868-preservation/BUILD.md#set-up-the-pinned-project-in-scratch-space)

```bash
cd /tmp/comp1-lean-868.w3iREE/repo/verification/lean-mathlib
PATH=/tmp/comp1-lean-868.w3iREE/lean-4.33.0-linux/bin:$PATH \
  lake env lean -DwarningAsError=true \
  /workspace/oi-research-cycle-20261208/consolidation/quantum-selection-successor-plans/recovery-lean-formalization-execution/RecoveryBounds.lean
```

The final check exited zero, and all printed theorem axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. [Kernel output](LEAN-CHECK.txt)

| Artifact | SHA-256 |
| --- | --- |
| `RecoveryBounds.lean` | `5bff94881ccd719bc114e7f267dddd9ecb9e5a3c99d5207c0abb8123d882d9be` |
| `LEAN-CHECK.txt` | `b9a15194cb75e0fae9df7add9a57ba1fd541afe5f1c363977fc02e657c2a1672` |
| `LEAN-TIME.tsv` | `c1423d77fc019a272861f6764b9ac843310d69fa883406932b93cad6251bf039` |
