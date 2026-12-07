# CTRL-COH-3: infinite carrier without point-mass preparations (result)

**Standing.** Execution record of the plan in `PLAN.md`, frozen and approved for execution by the
owner (`amaybaum`, #914 comment 7488341164): "Approve freeze and execution. H-SEL is not adopted
into OI." H-SEL is a unit-local hypothesis, not a premise of the framework. The record is final:
the owner's last decision admits no further extension. It awaits its independent non-author
result review (plan section 11).

**Outcome.** All controls KB1-KB7 are green over the decided cases. No native or envelope label
is issued: every label the decision rule would produce beyond OPEN relies on a paper step that is
an unreviewed draft, and is withheld pending its independent review (section 4). Without those
steps the rule gives OPEN on both axes for every named rule, in both classes. Five cases are
undecided. No case is placed in the owner's interpretation table.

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
- Limited completion (`amaybaum`, #914 comment 7494279551, 2026-12-07; pointer at #865 comment
  7494282737): "Additional computation | Approve up to one additional CPU-hour."; "Cases without
  successful replay | Keep undecided."; "Paper derivations | Require independent review before
  issuing labels that rely on them."; "Use the additional budget exclusively to complete the
  existing replay, evaluate the outstanding controls and render the verdict. Do not repeat the
  primary computation or expand the search grid. If the additional budget is insufficient,
  preserve the partial findings and stop. No further extension."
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
both exact, each case under a 10-minute CPU limit enforced in code, results written per case. The
grid is the plan's, unchanged: 24 cases (shift and BP-swap at q = 2, 3 with `Λ = {0}`, `{0, 1}`;
`l + r`, R1, R2 at q = 2 with `Λ = {0}`, `{0, 1}`; the seed challenge with Bernoulli weights 1/3
and 2/3 for the shift and BP-swap). The primary ran once over the grid; the replay ran in two
parts, the second resuming the first without repeating a case. Computed `d` values are suprema
over the enumerated subclass of preparations and tests, and so lower bounds on `d_R` and `d_pt`
(plan section 4).

**Undecided cases** (the 10-minute limit was reached; excluded from every control and summary):
shift q = 3 `Λ = {0, 1}` and BP-swap q = 3 `Λ = {0, 1}` (primary, evaluation stage);
`l + r` q = 2 `Λ = {0}`, R1 q = 2 `Λ = {0}` and R2 q = 2 `Λ = {0}` (replay). The remaining 19
cases are decided in both runs.

## 4. Controls and verdicts

`comp/verdict.py` printed the lines in `out/verdict.txt`, from which this section is taken;
`out/summary.json` holds the control details and per-case summaries.

| Control | State | Detail |
|---|---|---|
| KB1 positive | green | the countermodel-(d) flags give "X1 and X2, closure SO(2)"; planted `g_k`, k = 1..6: `d_R(g_k, id)` nonzero and at most `q^{R−k}` |
| KB2 negative | green | planted `g_k` give `d_pt = 1`; shift and BP-swap: 2,148,102 checks of `d_R ≥ (q−1)/q` on operationally distinct words, no violation |
| KB3 membership | green | 39,872 membership checks, no violation; planted point mass rejected; computed `d_{R,T0}` never above the envelope bound; every `K_T0` marginal inside the box, all box vertices reached |
| KB4 import detector | green | CTRL-COH D1 flags the planted (d) specification and passes the specification of `P_R` |
| KB5 Lean | green | section 2 |
| KB6 replay | green | 1,480,368 rows compared, no mismatch |
| KB7 extrapolation guard | green | a planted sequence without a proof flag gives OPEN; a flag over a red control gives VOID |

**Labels (decision rule of plan section 6, over green controls).**

| Named rule | `P_R` (under H-SEL) | `P_R^seq` (without H-SEL) | Withheld |
|---|---|---|---|
| shift q = 2, 3; BP-swap q = 2, 3; `l + r` q = 2 | exact OPEN; approximate OPEN | exact OPEN; approximate OPEN | NATIVE-OBSTRUCTED / NATIVE-APPROX-OBSTRUCTED in both classes, pending independent review of B5a (`drafts/paper-steps.md` section 4) |
| R1 q = 2, R2 q = 2 | exact OPEN; approximate OPEN | exact OPEN; approximate OPEN | isolation of words of odd φ-count, pending independent review of the B5b parity step (section 5) |
| envelope, finitary maps (mathematical, not shown native) | finite form of X1 only (kernel) | none | X1 and X2 in `P_R` for every observer, and in `P_R^seq` for the shift and BP-swap observers, pending independent review of B4 X2, the passage to the infinite carrier and section 3.6 |
| seed challenge | none | none | isolation with constant 1/3, pending independent review of section 6 |

The kernel supports, for the envelope under H-SEL, the finite form only: on a finite carrier with
the uniform law, `d_R(g_k, id) ≤ q^{R−k}` and each `g_k` is operationally distinct (`gk_mov_card`,
`gk_distance_le`, `gk_distinct`).

**What the computation alone supports.** Smallest nonzero computed lower bound over the decided
cases, per budget `R` and in the sequential class (finite evidence on words of bounded φ-count,
not a limit):

| Case set | `d_R`, R = 1 | R = 2 | R = 3 | `d^seq` |
|---|---|---|---|---|
| shift q = 2 (`{0}`, `{0, 1}`) | 1/2 | 1/2 | 1/2 | 1/2 |
| shift q = 3 (`{0}`) | 2/3 | 2/3 | 2/3 | 2/3 |
| BP-swap q = 2 (`{0}`, `{0, 1}`) | 1/2 | 1/2 | 1/2 | 1/2 |
| BP-swap q = 3 (`{0}`) | 2/3 | 2/3 | 2/3 | 2/3 |
| `l + r` q = 2 (`{0, 1}`) | 1/2 | 3/4 | 3/4 | 3/4 |
| R1 q = 2 (`{0, 1}`) | 3/8 | 5/8 | 5/8 | 175/256 |
| R2 q = 2 (`{0, 1}`) | 39/128 | 87/256 | 87/256 | 87/256 |
| seed challenge, shift q = 2 | 4/9 | 2/3 | 2/3 | 2/3 |
| seed challenge, shift q = 3 | 2/3 | 5/6 | 5/6 | 5/6 |
| seed challenge, BP-swap q = 2 | 4/9 | 2/3 | 2/3 | 2/3 |
| seed challenge, BP-swap q = 3 | 2/3 | 5/6 | 5/6 | 5/6 |

For the shift, BP-swap and `l + r`, every computed operationally distinct word has computed
`d_{R,T0}` and `d^seq_{T0}` at least `(q−1)/q` (4,304,382 checks, none below), as B5a states; for
R1 and R2, every computed word of odd φ-count has `d_{R,T0}` at least `(q−1)/q` (1,632 checks), as
the parity step states. This is finite evidence on bounded words; it does
not establish X1 refuted, which the withheld B5a and parity steps would.

**Check of the drafts against the computation.** Two computed values fall below a bound the draft
states. In the seed challenge at q = 3 (weights 2/3, 1/6, 1/6), for the shift and for BP-swap with
`Λ = {0}`, the word consisting of one intervention (φ-count 0) has computed `d_{1,T0} ≥ 1/5`,
below the draft's `1/3`. A lower bound below a claimed lower bound does not refute it; but the
draft's argument for φ-count 0 prepares on `y_j = a`, whose selection probability can be 1/6,
below the budget `3^{−1}` at R = 1, so that step does not cover this case. Its review must
address it.

**Interpretation table (owner).**

| Outcome | Interpretation | Cases placed |
|---|---|---|
| Continuity with and without H-SEL | The budget is unnecessary for that result. | none |
| Continuity only with H-SEL | Candidate dependence on bounded selection. | none |
| Obstruction in both classes | Excluding point-mass preparations is insufficient. | none; the shift, BP-swap and `l + r` would be placed here if the B5a step passes review |

## 5. Deviations from the plan

- The per-case limit was not enforced in code in the first run; one case ran 21 minutes before it
  was stopped. Enforced from commit `f3914949`, by owner decision (option (a)).
- The replay applies the same per-case limit, skips the cases the primary left undecided, and
  resumes a partial run without repeating a case; the verdict generator treats a case undecided
  in either run as undecided and excludes it from every control. A computed value below a bound
  stated in an unreviewed draft is reported against that draft instead of voiding the verdict,
  since the labels resting on those drafts are withheld. These changes follow the owner decisions
  and were committed before the runs they govern.
- Undecided cases leave gaps in the grid: the q = 3 cases with two observed cells, and the
  second-order cases with one observed cell.
- Recorded design choices: the record outcome is read as an event of the record and mixtures are
  in coin form; the second-order carrier has two layers, with `Λ` read and intervened on in the
  current layer; q = 3 with `|Λ| = 2` uses product subsets; per-case caps on φ-count are below 6
  for some cases (q = 3 `{0, 1}`: 2; second-order `{0, 1}`: 4); only single-readout tests are
  enumerated; induced maps (B1) are not computed.
- Mixing of R1 and R2 and the literature attributions of plan section 0 were not checked; none
  supports a statement here.
- The Lean environment's `OIBridge` was built from `main` at `4a2c1d9b`.

## 6. Open items

- Independent review of the paper steps in `drafts/paper-steps.md`: B5a, the parity step, B4 X2
  and the passage to the infinite carrier, section 3.6, the B2 converse, the seed challenge
  (including the φ-count 0 case of section 4 above) and B0′. Labels withheld here depend on it.
- The five undecided cases.
- B0′ for R1 and R2, and whether the closure of `P_R^seq` for `l + r` contains laws singular to `π`.

## 7. Reproduction

From this directory at the record's commit: `python3 comp/cc3.py OUT` (writes `OUT/primary.json`),
`python3 comp/replay.py OUT`, `python3 comp/lean_controls.py lean/CtrlCoh3.lean ENV LOCK
OUT/lean_controls.json` (ENV a Lake project providing Mathlib and `OIBridge`), then
`python3 comp/verdict.py OUT SUMMARY.json` (needs the CTRL-COH record beside this one);
`comp/budget_run.sh LEDGER CAP CMD...` applies the CPU cap. The undecided set depends on machine
speed. The large run outputs are not committed: `primary.json` 204,006,590 bytes, SHA-256
`00f4d1653dcbc511ab69978d3ef5a71a6dc0b99dc8b532a654ab333874ddf9e3`; `replay.json` SHA-256
`e7e08c62cf70f41169615fc9680bc8e3bee3ae0eaaf8ad43efbca2bbea9cabbf`. Committed: `out/lean_controls.json`,
`out/summary.json`, `out/verdict.txt`.

## 8. §A.42 item 8 trace

| Reference | Claim it is attached to | Class |
|---|---|---|
| #914 comments 7488341164, 7491298943, 7494279551; #865 comments 7491303179, 7494282737 | authority, H-SEL standing, resumption and completion terms | provenance |
| #865 | accountable Issue | provenance |
| CTRL-COH record at `4361bbee` (off `main`): D1 detector, countermodel (d) | KB1, KB4 | support off `main`: a gap, closed by landing CTRL-COH no later than this record |
| CTRL-COH `polytope_group_finite`, `dpt_id` (same record) | B1, B3 in the draft only | support off `main`: same gap |
| Lean environment built from `main` at `4a2c1d9b` | KB5 | support on `main` |
| Uncommitted run outputs (digests in section 7) | the control states and section 4 tables, reproducible by the recipe; committed summaries in `out/` | provenance |

## 9. Resources

- Computation under the plan's 2 CPU-hours (reached and closed): about 0.30 h in the first run and
  its development checks, 0.95 h in the primary (3,437 s), 0.72 h in the first part of the replay
  (2,599 s).
- Computation under the additional CPU-hour (`comp/budget_run.sh`, hard cap 3,600 s): 1,792 s
  (0.50 h): checks on small cases 14 s, the rest of the replay 1,667 s, the verdict generator
  111 s. The primary was not repeated. Peak memory 2.5 GB.
- Lean, against 3 hours of wall time: about 20 minutes. Largest invocation under 20 minutes.
- Disk: free space stayed above 1.1 GB.
