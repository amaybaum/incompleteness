# Independent recheck · draft #2068

**The corrected head demonstrates feasibility for the fixed synthetic example. General R1 admission and scientific use remain blocked.** I reviewed `f98e630562edaf81dec7a99050af98ed6d7b5e32` as the original non-author critic.

## What changed and what ran

- Primary run 52076122222 failed. Its inventory worker exited 125 with a denied hard-limit increase. I matched the archived primary receipt hash to the clean ticket and the archived review hash to the original. The correction checks the inherited ceiling before each fork and assigns inventory two seconds. Both inventory invocations now exit zero.
- The PR and push records, clean manifest, checkout parents and tree, bridge record, receipt and artifact metadata agree on the relevant identities. The seven supplied code and toolchain-manifest files match their SHA-256 pins. Run 52077688368, attempt 1, bridge job 161026840840 and steps 13 and 14 succeeded. The bridge took 6m07s including shared work. The probe reported 4.950s. Queue, retrieval and the full background workflow require separate evidence.
- Two distinct temporary roots in one job used the same input snapshot and installed Lean 4.33.0. All twelve tool invocations succeeded. Both passes report exactly the two expected objects with matching hashes, a positive replay marker for each module, and identical printed types for R1.debit, R1.combine and R1.allocation with empty axiom lists. This demonstrates a small dependent closure on this runner.
- Corrected CPU seconds were 1.907124 and 1.917443 for the Lean passes, 0.775005 for controls and 0.210204 for the supervisor through sampling. Keep the full 19 + 34 Lean reservations across the two attempts. Control output and exits support fork and socket denial, a threaded process stopped by SIGPROF and a cancelled, reaped sleeper. Source and missing-file checks exercise admission. The axiom check mutates printed text.

## Remaining limits

The explicit PR, sender, parent event, prior receipt and phase checks help. The branch still supplies the harness. A protected independent gate must consume a unique funded grant across runs and enforce expiry. Single-process checks leave aggregate child overrun, whole-job cancellation, teardown bounds, local isolation and complete overhead accounting unresolved. Six pins leave distribution and import closure unverified. Printed type hashes do not establish normalized statement and premise identity.

The external checker strengthens receipt validation. Require explicit failures independent of Python optimization, which removes even `assert __debug__`. Independently recompute scheduled caps, replay scope and inventory from diagnostics. Do not extrapolate these costs to research or grant scientific credit or merge authority.

**Exposure.** I read only the original review, supplied clean files excluding ZIP, primary host and bridge JSON, clean PR and push records, and external checker source. I did not run the checker, access the live host, inspect ZIP contents, run tests or Lean, or review a complete workflow result. This is an assessment of archived evidence.
