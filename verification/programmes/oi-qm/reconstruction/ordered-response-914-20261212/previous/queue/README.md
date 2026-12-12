# Preservation queue | 12 December 2026

[Owner instructions](https://github.com/amaybaum/incompleteness/pull/1889#issuecomment-7645490354) · [Merge readback](../receipts/merge.json) · [Post-merge verification](https://github.com/amaybaum/incompleteness/actions/runs/48936965192)

**Landed.** #1889 merged at the approved `3452f8afae6a79d531bafc767351a1f2ca581c04`. The merge `7e2a6d61bce3b2aafc35b32a4bd5b574f03729b2` retains the prior main and reviewed head, with all seven original files. The [main check receipt](1889-verify.json) covers that push. No other merge was made.

## Wave and scale

| PR | Head | Evidence and gate |
|---|---|---|
| [#1897](https://github.com/amaybaum/incompleteness/pull/1897) | `245812e7e94ed8c5fa768618b9106114e696a510` | [Next normal merge decision](https://github.com/amaybaum/incompleteness/pull/1897#issuecomment-7645789951). [All three required jobs passed, clean against current main, draft pending approval](1897-verify.json). [Original archive subtree](matched-subtree.json), [five files](matched-ref-receipt.json) and [ordinary workflow](https://github.com/amaybaum/incompleteness/actions/runs/48937886484). |
| [#1905](https://github.com/amaybaum/incompleteness/pull/1905) | `7cd32d980f4cd7ac41c345c52654e6e2551f7d31` | [Accepted](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645106460). [Five files](1905-custody.json). Preserve #1897 first. Refresh in turn against green main. |
| [#1907](https://github.com/amaybaum/incompleteness/pull/1907) | `a827aaf715347e043de8c6f04a20a10f4e9ae277` | [Eight files](../receipts/review-ref-receipt.json) and [successful CI](1907-verify.json). Independent reproduction complete. Owner scientific acceptance sought. Preserve #1897 and #1905 before or with landing. |

## Gravity

| PR | Head | Evidence and gate |
|---|---|---|
| [#1903](https://github.com/amaybaum/incompleteness/pull/1903) | `da237a3f1b551343fa639ca46ef9b73c3137f8b9` | [Five files](1903-custody.json). [Paper acceptance](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7644139786). Independent of #1906. Ready for refresh in its integration slot. |
| [#1906](https://github.com/amaybaum/incompleteness/pull/1906) | `207c799aaa7d859789f55cea004aef58d08fcfcb` | [Eight files](1906-custody.json). [Scientific acceptance](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7645498938). Preserve #1903 before or with dependent integration. |

The independent gravity papers have no scientific dependency on the wave work. Hold refreshes until their turn because main must be current at integration. A merge changes the base for the next draft. Each merge requires separate approval for the then-current head, fresh CI and mergeability checks, a normal merge retaining preregistration ancestry, and ordinary post-merge main CI. No repeats of accepted reviews or kernel builds. No board transition.
