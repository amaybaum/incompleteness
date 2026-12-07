# CTRL-COH-3: infinite carrier without point-mass preparations (result, in progress)

**Standing.** Execution record of the plan in `PLAN.md`, frozen and approved for execution by the
owner (`amaybaum`, #914 comment 7488341164): "Approve freeze and execution. H-SEL is not adopted
into OI." H-SEL is a unit-local hypothesis, not a premise of the framework. Work in progress; no
verdict is stated in this checkpoint.

## STATUS

Halted at the plan's computation budget (section 7, "a budget limit is reached"; section 8, at most
2 CPU-hours in total, counting the earlier run, owner decision `amaybaum`, #914 comment
7491298943, quoted in section 1). No verdict is rendered and no label is stated: the replay (KB6)
did not finish, and the verdict generator was not run. Done: KB5 green; the primary computation
complete over the unchanged grid, with two cases undecided; the replay partial. Next, only on an
owner decision: the replay of the remaining cases and the verdict generator need compute that the
owner has not granted.

## 1. Authority and scope

- Plan: `PLAN.md` in this directory, frozen and approved for execution (`amaybaum`, #914 comment
  7488341164): "Accept H-SEL as a unit-local hypothesis, with B0′ retained as its challenge...
  However, a finite number of experimental runs does not itself imply a strict lower bound on
  preparation probability. H-SEL must remain an explicit additional restriction." and "Approve
  freeze and execution. H-SEL is not adopted into OI."
- Resumption after the first budget stop (`amaybaum`, #914 comment 7491298943, pointer at #865
  comment 7491303179): "Choose option (a): Enforce the ten-minute per-case timeout in code.
  Report timed-out cases as undecided. Keep the search grid unchanged. Preserve the existing
  drafts as explicitly unreviewed checkpoints. Count resources already consumed toward the
  original total budget. Approve resumption. No additional compute budget is granted."
- H-SEL is a hypothesis of this unit only. It is not a premise of the framework and does not
  enter the posit ledger of `papers/Main.md`. The class with H-SEL is written `P_R`, the
  sequential class without it `P_R^seq`; every result below names its class.

## 2. Kernel results (control KB5 green)

`lean/CtrlCoh3.lean` (508 lines, namespace `OIBridge.CtrlCoh3`) compiles in the shared prebuilt
environment. `out/lean_controls.json` records the control: C0 the file builds; C1 no `sorry`,
`admit` or `native_decide`; C2 every one of the 17 audited theorems depends on `propext`,
`Classical.choice` and `Quot.sound` only; C3 the mutant with the proof of `translation_count`
replaced by `sorry` turns C1 and C2 red (`sorryAx` in `translation_count` and
`affine_cond_count`). The proof of `law_push` is an unreviewed repair.

| Theorem | Statement (finite form: finite carrier, uniform law) | Target |
|---|---|---|
| `budget_mass_le`, `budget_no_point_mass` | under the selection budget every prepared law has each mass at most `Q/#X`; below 1 when `Q < #X` | B0, under H-SEL |
| `law_sum_one`, `law_push`, `law_cond`, `law_mix`, `budget_mix` | the coin form is a probability law and is closed under pushforward, conditioning and mixture, with the budget kept | B0, under H-SEL |
| `rare_action_bound` | `|μ(g⁻¹T) − μ(T)| ≤ C π(Mov g)` for densities at most `C` | B2 (→) |
| `dpt_isolated` | with point masses, the distance takes values in `{0, 1}`; any carrier, any tests | B3 |
| `gk_mov_card`, `gk_distance_le`, `gk_distinct` | `g_k` moves a `q^{−k}` fraction, has distance at most `q^{R−k}`, and is operationally distinct | B4 X1, finite form |
| `translation_count`, `affine_cond_count`, `affine_single_cell` | counting step of the affine obstruction | B5a, counting step |
| `wordsAt_finite`, `wordsUpTo_finite` | finitely many realized maps per φ-count | B5b (i) |

The passage from the finite forms to the carrier `F_q^ℤ`, B2 (←), B4 X2, the rest of B5a, B5b
(ii)-(iii), the seed challenge and B0′ are paper derivations. They are preserved as an unreviewed
draft in `drafts/paper-steps.md` and support no label in this record.

## 3. Computation

Primary `comp/cc3.py` and independent replay `comp/replay.py` (imports nothing from the primary),
both exact, each case under a 10-minute CPU limit enforced in code, results written per case.
The grid is the plan's, unchanged: 24 cases (shift and BP-swap at q = 2, 3 with `Λ = {0}`,
`{0, 1}`; `l + r`, R1, R2 at q = 2; the seed challenge with Bernoulli weights 1/3 and 2/3).

- **Primary: complete.** 22 cases decided, 2 undecided (limit reached in the evaluation stage):
  shift q = 3 `Λ = {0, 1}` and BP-swap q = 3 `Λ = {0, 1}`. The class-membership data of KB3
  (39,872 membership checks of enumerated `P_R` preparations, no violation; planted point mass rejected) and the planted
  `g_k` of KB1/KB2 (k = 1..6) were produced; the controls built on them were not evaluated, since
  the verdict generator was not run.
- **Replay: partial, halted at the total budget.** Replayed: shift q = 2 `{0}`, `{0, 1}`, q = 3 `{0}`;
  BP-swap q = 2 `{0}`, `{0, 1}`, q = 3 `{0}`; `l + r` q = 2 `{0, 1}`; R1 q = 2 `{0, 1}`. Undecided
  in the replay (limit reached): `l + r` q = 2 `{0}` and R1 q = 2 `{0}`. Not reached: R2 (both),
  and the ten seed-challenge cases. The replayed values were not compared with the primary.
- **Undecided cases.** shift q = 3 `{0, 1}` and BP-swap q = 3 `{0, 1}` (primary); `l + r` q = 2
  `{0}` and R1 q = 2 `{0}` (replay).

## 4. Controls and verdicts

| Control | State |
|---|---|
| KB1 positive | not evaluated |
| KB2 negative | not evaluated |
| KB3 membership | not evaluated (inputs produced, see section 3) |
| KB4 import detector | not evaluated |
| KB5 Lean | green |
| KB6 replay | not evaluated; the replay did not finish |
| KB7 extrapolation guard | not evaluated |

No verdict is rendered on either axis, and no case is placed in the owner's interpretation table:

| Outcome | Interpretation | Cases placed |
|---|---|---|
| Continuity with and without H-SEL | The budget is unnecessary for that result. | none |
| Continuity only with H-SEL | Candidate dependence on bounded selection. | none |
| Obstruction in both classes | Excluding point-mass preparations is insufficient. | none |

## 5. Deviations from the plan

- The per-case limit was not enforced in code in the first run; one case ran 21 minutes before it
  was stopped. Enforced from commit `f3914949`, by owner decision (option (a)).
- The replay applies the same per-case limit, skips the cases the primary left undecided, and
  writes per case; the verdict generator treats a case undecided in either run as undecided and
  excludes it from every control. Both changes follow the owner decision and were committed
  before the runs.
- Recorded design choices carried from the draft: the record outcome is read as an event of the
  record and mixtures are in coin form; the second-order carrier has two layers, with `Λ` read and
  intervened on in the current layer; q = 3 with `|Λ| = 2` uses product subsets; per-case caps on
  φ-count are below 6 for some cases (q = 3 `{0, 1}`: 2; second-order `{0, 1}`: 4); only
  single-readout tests are enumerated; induced maps (B1) are not computed.
- Mixing of R1 and R2 and the literature attributions of plan section 0 were not checked; none
  supports a statement here.
- The Lean environment's `OIBridge` was built from `main` at `4a2c1d9b`.

## 6. Reproduction

From this directory at the record's commit: `python3 comp/cc3.py OUT` (writes `OUT/primary.json`),
`python3 comp/replay.py OUT`, `python3 comp/lean_controls.py lean/CtrlCoh3.lean ENV LOCK
OUT/lean_controls.json` (ENV a Lake project providing Mathlib and `OIBridge`), then
`python3 comp/verdict.py OUT SUMMARY.json` (needs the CTRL-COH record beside this one). The run
outputs are large and not committed: `primary.json` 204,006,590 bytes, SHA-256
`00f4d1653dcbc511ab69978d3ef5a71a6dc0b99dc8b532a654ab333874ddf9e3`; the partial `replay.json`
105,860,462 bytes, SHA-256 `7f885ba88604c139b498fa8bb6ede02d79091b2217e9b280ccb7bd5dda5ce8e3`.
`out/lean_controls.json` is committed. No claim of this record rests on the uncommitted outputs.

## 7. §A.42 item 8 trace

| Reference | Claim it is attached to | Class |
|---|---|---|
| #914 comments 7488341164, 7491298943; #865 comment 7491303179 | authority, H-SEL standing, resumption terms | provenance |
| #865 | accountable Issue | provenance |
| CTRL-COH record at `4361bbee` (off `main`): D1 detector, countermodel (d), `polytope_group_finite`, `dpt_id` | KB1, KB4 (not evaluated); B1, B3 in the draft | support off `main`: a gap, closed by landing CTRL-COH no later than this record |
| Lean environment built from `main` at `4a2c1d9b` | KB5 | support on `main` |
| Uncommitted run outputs (digests in section 6) | none (no claim rests on them) | provenance |

## 8. Resources

- Computation, against 2 CPU-hours: about 0.30 h in the first run and its development checks,
  0.95 h in the primary (3,437 s), 0.72 h in the replay (2,599 s, stopped by the total limit set at
  the remaining budget); about 1.98 h in all. Peak memory 2.5 GB.
- Lean, against 3 hours of wall time: about 20 minutes (four compiles and the two KB5 compiles,
  including lock waits). Largest single invocation under 20 minutes.
- Disk: free space stayed above 1.2 GB.
