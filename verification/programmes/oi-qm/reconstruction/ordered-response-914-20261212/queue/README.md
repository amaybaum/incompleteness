# Scientific preservation queue | 12 December 2026

[Normal merge authority](https://github.com/amaybaum/incompleteness/pull/1897#issuecomment-7646270347) · [#1897 merge commit](https://github.com/amaybaum/incompleteness/commit/88fbc0286486ae289896dbd8a7211d6e7ceeff17) · [Exact read-back](../receipts/merge.json) · [Post-merge verification](https://github.com/amaybaum/incompleteness/actions/runs/48941342820)

#1897 landed at the approved head `245812e7e94ed8c5fa768618b9106114e696a510`. The [five reviewed files](1897-ref-original.json) retain their [original subtree](1897-subtree-original.json). Main advanced to `88fbc0286486ae289896dbd8a7211d6e7ceeff17`. Both original parents and the reviewed evidence are preserved. The ordinary post-merge workflow passed. Automatic review initially withheld the #1905 refresh while it considered that workflow pending. No branch update was made in the blocked attempt. GitHub confirmed the successful run at 06:32:35 UTC. The subsequent guarded operation required all 27 checks to be settled, confirmed the required successes and checked main again before updating the branch.

| PR | Head | Status and remaining step |
|---|---|---|
| [#1905](https://github.com/amaybaum/incompleteness/pull/1905) | `02c0a007936b84ea8b01144498e230e22ecf3fc0` | [Prior custody](1905-custody.json) · [new head](returns-ref-receipt.json) · [unchanged five-file tree](returns-subtree.json) · [CI](1905-verify.json). [Five files unchanged and all required checks passed](https://github.com/amaybaum/incompleteness/pull/1905#issuecomment-7646613190). Next exact-head merge decision. |
| [#1907](https://github.com/amaybaum/incompleteness/pull/1907) | `a827aaf715347e043de8c6f04a20a10f4e9ae277` | [Eight files](1907-custody.json). Accepted. Refresh after #1905 lands and post-merge main CI passes. Request new head approval then. |
| [#1903](https://github.com/amaybaum/incompleteness/pull/1903) | `da237a3f1b551343fa639ca46ef9b73c3137f8b9` | [Five files](1903-custody.json). Paper result accepted. Independent of wave work and #1906. Refresh at integration to retain freshness. |
| [#1906](https://github.com/amaybaum/incompleteness/pull/1906) | `207c799aaa7d859789f55cea004aef58d08fcfcb` | [Eight files](1906-custody.json). Centered theorem accepted. Preserve #1903 before or with dependent landing. |

The custody files reflect comparisons against main immediately after #1897. In particular, `1905-custody.json` refers to the head before refresh. The current commit retains it as first parent. Each merge changes main, so only the immediate successor was refreshed. No other merge was performed or approved here. Recheck the head, current main, ordinary CI and mergeability at each approved integration. Coordinate with the separate cleanup writer.
