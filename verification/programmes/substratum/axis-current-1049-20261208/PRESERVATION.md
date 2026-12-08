# Fixed-axis residual and projected-current bounds

Accountable issue #1049. Preserve the first-step projected residual and the obstruction to the proposed current-persistence estimate for the same dyadic AX-WIN family. The two exact source histories are `86b314d8c0680bc5a2c847377fc4282650fe74a5` and `1eb07b685e893b6a791a770010175d898d9663df`. [Initial projection review](https://github.com/amaybaum/incompleteness/pull/1820#issuecomment-7514488119) · [Persistence review](https://github.com/amaybaum/incompleteness/pull/1830#issuecomment-7519085723)

## Evidence and dependencies

- #1820 computes the first projected bias and bounds the contribution of the early window on paper. AX-CH and AX-WIN provide the fixed rounded update, initial family and target on main. [Earlier amplitude records](https://github.com/amaybaum/incompleteness/pull/1815)
- #1830 uses #1820's phase law and early estimate, which are preserved in this package. The independent review re-derived the second-slice expansion and checked the strict inequality using the exact rational partition. The evidence is at paper-proof level. The published review text is carried alongside its result. [Exact persistence evidence](https://github.com/amaybaum/incompleteness/pull/1830#issuecomment-7519085723)

## Remaining gaps

| Gap | Evidence that would resolve it |
| --- | --- |
| Horizon PC remains OPEN | A trajectory estimate of the weighted absolute projection on the actual horizon, or a subsequence lower bound at order \(NA_N\). The measured contribution of the first two slices vanishes in the normalized horizon test. |
| Physical wave and control consequences | Independent sourcing on the declared interface if a suitable mathematical wave bound is obtained. CTRL-COH-3 retains its VOID verdict and existing holds apply. |

Preserve the scoped failure of a sufficient estimate together with the clean open statement for PC. [Reviewed conclusion](https://github.com/amaybaum/incompleteness/pull/1830#issuecomment-7519085723)
