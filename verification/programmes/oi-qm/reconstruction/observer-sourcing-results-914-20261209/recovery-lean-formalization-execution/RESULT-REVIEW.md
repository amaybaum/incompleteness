# Independent result review

**Verdict — ACCEPT.** The submitted result meets the approved Lean plan's mathematical and verification requirements. The sharp recovery hierarchy, calibrated Bell-frame sufficiency and fixed signed-axis menu witnesses are kernel-verified within the scopes below.

| Reviewed record | SHA-256 |
| --- | --- |
| `RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN.md` | `da36fedaba3d184513ddd4658525c9b797af9f47b25894b6b2aaf6b20cf109df` |
| `RecoveryBounds.lean` | `5bff94881ccd719bc114e7f267dddd9ecb9e5a3c99d5207c0abb8123d882d9be` |
| `LEAN-CHECK.txt` | `b9a15194cb75e0fae9df7add9a57ba1fd541afe5f1c363977fc02e657c2a1672` |
| `RESULT.md` | `c6cfc7815b69b6c9bd98d2dfb8be6116d00d4177e5e52b6df65cc1da050a6f51` |

## Mathematical scope

- The signed polar argument constructs a singular frame from the positive definite Gram matrix, chooses a proper orientation for the encoder and its transpose for the corrector, and proves the reciprocal singular-value inequality. The calibrated ceiling theorems use the recovery block equations and the selected branch outcome bounds to derive the gains. [Signed polar argument](RecoveryBounds.lean#L47) · [Calibrated ceiling theorems](RecoveryBounds.lean#L261)
- The normalized Pauli–Choi argument proves the Bell test interval with affine translations present. It identifies the normalized Choi matrix of a CPTP map with its affine representation. The four joint-sign projectors yield probabilities in `[0,1]` summing to one. Both report branches must pass the relevant stage's frame tests for the calibrated implication. The selected frame can depend on the device. [Bell interval](RecoveryBounds.lean#L517) · [Channel representation](RecoveryBounds.lean#L658) · [Bell frame](RecoveryBounds.lean#L722)
- Each maximum below is an `IsGreatest` theorem over complex-linear, trace-preserving maps on two-by-two matrices in the stated class. The device hypotheses require erasure and the respective return law on the whole Bloch ball. Each theorem includes an attaining map witness. Here P denotes positivity with trace preservation. [CPTP maxima](RecoveryBounds.lean#L1154) · [Positivity and mixed-class maxima](RecoveryBounds.lean#L1592)

| Encoding | Correction | Aggregate | Branch-consistent |
| --- | --- | --- | --- |
| CP | CP | `2/9` | `1/9` |
| CP | P | `1/3` | `1/3` |
| P | CP | `2/3` | `1/3` |
| P | P | `1` | `1` |

- The fixed-menu witnesses are affine Bloch-ball devices. They give aggregate gain `3/8` and branch-consistent gain `1/4` while passing the normalized outcome tests for the 24 proper signed-axis frames. The witness statements concern that affine test class. [Fixed-menu witnesses](RecoveryBounds.lean#L1833)

## Independent kernel check

I confirmed Lean v4.33.0 at compiler commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, OI checkout `825b9ccd7e92eabe661eb695d17f444b2a12687e` and Mathlib checkout `db584cd6d46c92f209a44c0f1c829460d327499d`. The resolved `lake-manifest.json` SHA-256 was `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53`.

```bash
cd /tmp/comp1-lean-868.w3iREE/repo/verification/lean-mathlib
PATH="/tmp/comp1-lean-868.w3iREE/lean-4.33.0-linux/bin:$PATH" \
  lake env lean -DwarningAsError=true \
  /workspace/oi-research-cycle-20261208/consolidation/quantum-selection-successor-plans/recovery-lean-formalization-execution/RecoveryBounds.lean
```

The standalone check exited `0`. All 35 audited statements reported only `propext`, `Classical.choice` and `Quot.sound`. The run used the existing pinned environment without rebuilding dependencies.

Physical availability and independent calibration of the required composite tests remain open. Physical measurement sourcing remains **NOT PASSED**. No new physical premise is adopted.
