# Freeze push of F: incomplete pre-push trigger check (2026-11-29)

**What happened.** Before pushing F = `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd` to `research/a1exit-deletion-20261121` (2026-11-29T20:45:09Z, a fast-forward from P), the pre-push check was run as a separate step and its result read before the push. It examined only the `push` triggers of the workflows in F's tree against the changed paths, and found no match. It did not consider `pull_request` triggers. The branch is the head of the open pull request #1477, and `verify.yml` has an unfiltered `pull_request` trigger, so the push started run 46308269046 (`verify.yml`, event `pull_request`, on #1477's synthetic merge).

**Owner ruling** (amaybaum, coordinating conversation, 2026-11-29, received before this record was written), quoted in part: "Treat the incomplete pre-push check as a documented procedural deviation, non-blocking provided the run does not alter the frozen candidate or compromise trial evidence." The ruling also directs: preserve the deviation and its evidence; retain the corrected pre-push procedure covering both push and pull-request triggers; leave the ordinary PR CI running; do not count it as trial evidence or retrospectively classify the original check as complete.

**Finding.** The pre-push check was incomplete: it omitted pull-request triggers of an open pull request whose head is the pushed branch. It is a documented, non-blocking procedural deviation. The original check is not classified as complete.

**The run.** Ordinary pull-request CI on a synthetic merge (AGENTS.md §A.43 item 4). It writes nothing to the repository and moves no ref, so it does not alter F; it is not a governed launch, not a `check-run` attestation and not T0″ or T1″ evidence (§31.12.7 counts only the trial workflow's dispatches from `main` and the `verify.yml` dispatch on the T1″ ref). It is left running.

**Corrected procedure, retained.** Before each push the check reads both the `push` triggers of every workflow in the pushed tree against the changed paths (against H and against `main`) and the open pull requests whose head is the pushed ref. It was applied in that form to the next push, `trial/a1exit-T0dprime-f0fc684e`: no filter match, no open pull request with that head, 0 runs.

**Outcome of the run.** Run 46308269046 completed with conclusion `success`; its host record is kept beside this file as `freeze-push-run-46308269046.json`. It is not counted as evidence for any trial or gate item.
