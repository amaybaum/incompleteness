# Inspection push of the candidate plan head: sequencing deviation (2026-11-29)

**What happened.** The coordinating session pushed the candidate plan head `f1d878235c4d63e5f96eefbb1f40b473c7e100e6` to the new ref `tools/a1-candidate-F-f1d87823` so that the owner could inspect it. The workflow-trigger check ran in the same shell command as the push, ahead of it, but did not gate it: the push ran regardless of the check's result, and the result was read only after the push had completed.

**What the check showed.** Against H, the check matched four changed paths: `.github/workflows/a1exit-trial-verify.yml`, `ledger-coverage.yml`, `pdf-build.yml` and `verify.yml`. These are the candidate tree's own copies of workflow files, which differ from H's because the candidate descends from the plan commit P, not from H. A follow-up check read the `on:` blocks of every workflow in the candidate tree: the only `push` triggers are `bg2-orientation-design.yml` and `bridge-compatibility-research.yml`, filtered to paths the candidate does not change, and `verify.yml` and `hidden-sector-replay.yml`, limited to `main`. The host's runs list for the ref and for the commit showed 0 runs about 40 seconds after the push.

**The applicable instruction.** The session's standing operating rule requires the workflow triggers to be checked before each push. A successful check after the push does not substitute for that required pre-push check.

**Finding.** This is an executed instruction violation: a procedural sequencing violation of the pre-push trigger check. It had no consequence (no workflow run was started, the plan branch did not move, nothing was frozen and no evidence was affected). The push itself is a work-in-progress push of the kind AGENTS.md §A.43 item 4 permits by default; it is not a freeze, a trial ref or a governed launch.

**Prevention.** The pre-push check is now a separate step whose result is read before the push command is issued. It was applied in that form to the next push (the Juno workflow branch `ci/a1exit-trial-workflow-juno-20261129`, 0 filter matches, 0 runs).
