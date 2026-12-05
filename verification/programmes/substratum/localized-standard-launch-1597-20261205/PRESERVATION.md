# Preservation of the #1597 feed and launch paper record

**Accountable Issue.** #1597. **Basis.** AGENTS.md §A.46 item 8. Owner preservation preparation decision: #1782 c.7443152284 (owner `amaybaum`, 2026-12-05). This authorizes preparation only; merging needs a separate recorded owner decision.

**Goal link (§A.47).** Retain the reviewed negative result on forming a rest standard from static feed banks, which the shared structures record (`structures-1597-1461-20261205/`) cites as the closed formation class.

**Rationale.** The record is nonredundant: no record on `main` found by a corpus search (feed, donor or static banks; prelaunch; rest standard) treats writing a plaquette from prepared feed banks beside a W1 rail, and its failure mode (adjacent residual excitations driving corners to −2 before a cycle completes) is stated nowhere else.

## Scope and retained evidence

`PLAN.md` and `RESULT.md` are preserved byte-identical to the reviewed heads.

| File | Reviewed at | Review and acceptance |
|---|---|---|
| `PLAN.md` | `75cc723d3b63b279b3b5cc21af2820b31a632255` | Independent non-author plan review: REVISE at `06dfa2d6` (#1782 c.7440981748), then ACCEPT at `75cc723d` (#1782 c.7441023438). Execution authorized at #1597 c.7441143266. |
| `RESULT.md` | `6b1d5151f0ef7078ecaf02ee3fb884aff86c567b` | Independent scientific result review: ACCEPT (#1782 c.7441204779). |

The result covers the stated feeding geometry, stock and window, ticks 0–8. Both feeds write into the blank plaquette, and residual bank excitations then drive corners to −2: at tick 3 for the first feed and at tick 2 for the second. No prelaunch period-six cycle forms. Launch, motion, material identity and readback are not reached.

## Dependency trace under §A.42 item 8

| Reference | Classification |
|---|---|
| #1776 c.7440187010 (earlier moving-clock result); #1597 c.7440841707 (owner scope); #1597 c.7441143266 (execution authorization) | Provenance: motivation, scope and authorization. No step of the result uses their content. |
| Accepted plan link at `75cc723d` | Support that lands with the record: the preserved `PLAN.md` is that version. |
| MEAS-Q `RESULT.md` (MQ1, the plaquette and singleton controls) and UNIV-1 `RESULT.md` and checks (W1 rail, finite propagation) at `babf65bd`, an ancestor of `main` | Support on `main`. The result's reduction cites one-step confinement and the published rail sequence as stated there, and derives the feed tables by hand. |

No gap was found.

## Verification status and remediation

The record is verified at the level of paper derivation: one independent non-author review re-derived both feed histories by hand. Nothing is kernel-checked or computed. Open items:
- launch and motion, which require a completed rest cycle;
- formation from other stock, a separate #1597 question.

Neither is a verification gap in this record.

This is a preservation candidate prepared against `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. Landing carries the reviewed bytes and keeps the original commit ancestry, under exact-head CI, the current-base gate and a separate recorded owner merge decision.
