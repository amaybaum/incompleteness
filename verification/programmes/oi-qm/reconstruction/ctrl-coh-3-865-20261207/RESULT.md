# CTRL-COH-3: infinite carrier without point-mass preparations (result)

**Standing.** Execution record of the plan in `PLAN.md`, frozen and approved for execution by the
owner (`amaybaum`, #914 comment 7488341164): "Approve freeze and execution. H-SEL is not adopted
into OI." H-SEL is a unit-local hypothesis, not a premise of the framework. The record is final:
the owner's last decision admits no further extension. Independent non-author review of head
`88072e51`: result REVISE; drafts B5a valid, B5b parity valid with fixes, section 3 (B4 X2, the
passage to the infinite carrier, section 3.6) not established, seed-challenge constant 1/3 valid
with fixes. All its fixes are applied in this revision, under the owner's direction (`amaybaum`,
#914 comment 7495330137, 2026-12-07): "Preserve the original decision criteria and disclose the
implementation departure."; changing "the preregistered criteria to permit a verdict that would
otherwise be void" "requires a separate decision"; "If a paper argument is not established,
retain the corresponding OPEN label rather than commissioning further repairs."; "No additional
computation is necessary." The owner then decided (`amaybaum`, #914 comment 7495561063,
2026-12-07T20:44:02Z): "Keep VOID as the official verdict." (section 10); the disposition of the
findings is in section 11.

**Outcome.** Under the decision criteria fixed in `comp/verdict.py` before execution (commit `52dfc6f4`), the verdict is VOID: every control KB1-KB7 is green over the decided cases, but the generator's consistency check failed, since two computed seed-challenge values (`d0_R1 = 1/5`, shift and BP-swap, q = 3, `Λ = {0}`, the one-intervention word) lie below the bound `1/3` stated in the unreviewed draft section 6 (`out/summary.json`: `consistent` false, `seed_below` 2). No label is issued. The generator was changed after the primary output existed (commit `48abd97d`) so that this check reports instead of voiding; that change departs from the original criteria, the owner has decided that VOID stands (section 10), and the label lines it printed (OPEN on both axes for every named rule) are not the verdict of this record. The frozen written plan's own rule (plan section 6), read independently of the original script, would have permitted a non-void outcome (the OPEN label lines); this is disclosed and not adopted. Five cases are undecided. No case is placed in the owner's interpretation table.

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
`l + r`, R1, R2 at q = 2 with `Λ = {0}`, `{0, 1}`; the seed challenge with Bernoulli weights (1/3, 2/3) at q = 2 and (2/3, 1/6, 1/6) at q = 3 (a design choice: the plan's weights define no q = 3 law other than the uniform one) for the shift and BP-swap). The primary ran once over the grid; the replay ran in two
parts, the second resuming the first without repeating a case. Computed `d` values are suprema
over the enumerated subclass of preparations and tests, and so lower bounds on `d_R` and `d_pt`
(plan section 4).

**Undecided cases** (the 10-minute limit was reached; excluded from every control and summary):
shift q = 3 `Λ = {0, 1}` and BP-swap q = 3 `Λ = {0, 1}` (primary, evaluation stage);
`l + r` q = 2 `Λ = {0}`, R1 q = 2 `Λ = {0}` and R2 q = 2 `Λ = {0}` (replay). The remaining 19
cases are decided in both runs.

## 4. Controls and verdicts

`out/verdict.txt` holds the lines printed by `comp/verdict.py` as changed at commit `48abd97d`
(section 5), from which the label lines below are taken; `out/summary.json` holds the control
details and per-case summaries. KB1's flag check and KB7 exercise the label function only.

| Control | State | Detail |
|---|---|---|
| KB1 positive | green | the countermodel-(d) flags give "X1 and X2, closure SO(2)"; planted `g_k`, k = 1..6: `d_R(g_k, id)` nonzero and at most `q^{R−k}` |
| KB2 negative | green | planted `g_k` give `d_pt = 1`; uniform seed only (as fixed in the generator before execution; plan §1 re-derives the seed-challenge constants): shift and BP-swap, 2,148,102 checks of `d_R ≥ (q−1)/q` on operationally distinct words, no violation |
| KB3 membership | green | (uniform seed only) 39,872 membership checks, no violation; planted point mass rejected; computed `d_{R,T0}` never above the envelope bound; every `K_T0` marginal inside the box, all box vertices reached |
| KB4 import detector | green | CTRL-COH D1 flags the planted (d) specification and passes the specification of `P_R` |
| KB5 Lean | green | section 2 |
| KB6 replay | green | 1,480,368 rows compared, no mismatch |
| KB7 extrapolation guard | green | a planted sequence without a proof flag gives OPEN; a flag over a red control gives VOID |

**Labels (decision rule of plan section 6, over green controls).**

The table below is the output of the changed generator and is reported for information only; under the original criteria (Outcome) no label is issued.

| Named rule | `P_R` (under H-SEL) | `P_R^seq` (without H-SEL) | Withheld |
|---|---|---|---|
| shift q = 2, 3; BP-swap q = 2, 3; `l + r` q = 2 | exact OPEN; approximate OPEN | exact OPEN; approximate OPEN | NATIVE-OBSTRUCTED / NATIVE-APPROX-OBSTRUCTED in both classes: withheld, because the owner decided that VOID stands (section 10); B5a itself is preserved as independently reviewed mathematics (section 11) |
| R1 q = 2, R2 q = 2 | exact OPEN; approximate OPEN | exact OPEN; approximate OPEN | none; the parity step (independently reviewed, valid with fixes) bounds words of odd φ-count only, so both axes stay OPEN |
| envelope, finitary maps (mathematical, not shown native) | finite form of X1 only (kernel) | none | X1 and X2 not established: the draft's passage to the infinite carrier fails for the plan's test-topology closure (independent review); OPEN |
| seed challenge | none | none | none; the constant 1/3 (section 6, independently reviewed: valid with fixes, applied) carries no plan label |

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
not establish X1 refuted. B5a (independently reviewed: valid) refutes X1 for the affine rules on
paper; its label is withheld, because the owner decided that VOID stands (section 10).

**Check of the drafts against the computation.** Two computed values fall below a bound the draft
states. In the seed challenge at q = 3 (weights 2/3, 1/6, 1/6), for the shift and for BP-swap with
`Λ = {0}`, the word consisting of one intervention (φ-count 0) has computed `d_{1,T0} ≥ 1/5`,
below the draft's `1/3`. A lower bound below a claimed lower bound does not refute it. The value comes from the C0 subclass, which applies no intervention between conditioning and `g`; preparing `y_0 = 0` (selection probability 2/3) and then applying the intervention `(0 1)` lies in `P_1` and gives distance 1 for this word, but that preparation is not in the C0 subclass on which the check is run. The draft's own argument prepares on `y_j = a` with selection probability 1/6 below the budget `3^{−1}`, and so does not cover this case as written.

**Interpretation table (owner).**

| Outcome | Interpretation | Cases placed |
|---|---|---|
| Continuity with and without H-SEL | The budget is unnecessary for that result. | none |
| Continuity only with H-SEL | Candidate dependence on bounded selection. | none |
| Obstruction in both classes | Excluding point-mass preparations is insufficient. | none; withheld for the shift, BP-swap and `l + r`, because the owner decided that VOID stands (section 10) |

## 5. Deviations from the plan

- The per-case limit was not enforced in code in the first run; one case ran 21 minutes before it
  was stopped. Enforced from commit `f3914949`, by owner decision (option (a)).
- The replay applies the same per-case limit, skips the cases the primary left undecided, and
  resumes a partial run without repeating a case; the verdict generator treats a case undecided
  in either run as undecided and excludes it from every control. These changes follow the owner
  decisions and were committed before the runs they govern.
- A computed value below a bound stated in an unreviewed draft was, under the generator committed before execution (`52dfc6f4`), a VOID condition. Commit `48abd97d`, made after `primary.json` (which contains the two values) had been written and not stated in its commit message, changed it to a reported discrepancy. This changes the original decision criteria; it is disclosed here, the original criteria are kept (Outcome), and admitting the changed criterion needs a separate owner decision.
- The seed challenge with Bernoulli weights (1/3, 2/3) at q = 2 and (2/3, 1/6, 1/6) at q = 3 (a design choice: the plan's weights define no q = 3 law other than the uniform one) for the shift and BP-swap.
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

- None for the decision rule: the owner's decision (section 10) settles it.
- Section 3 of `drafts/paper-steps.md` (B4 X2, the passage to the infinite carrier, section 3.6)
  is not established; the envelope stays OPEN, under the owner's direction not to commission
  further repairs. Section 7 (B0′) and the B0 and B2 re-derivation of section 6 are unreviewed.
- The five undecided cases.
- B0′ for R1 and R2, and whether the closure of `P_R^seq` for `l + r` contains laws singular to `π`.

## 7. Reproduction

From this directory at the record's commit: `python3 comp/cc3.py OUT` (writes `OUT/primary.json`),
`python3 comp/replay.py OUT`, `python3 comp/lean_controls.py lean/CtrlCoh3.lean ENV LOCK
OUT/lean_controls.json` (ENV a Lake project providing Mathlib and `OIBridge`), then
`python3 comp/verdict.py OUT SUMMARY.json` (needs the CTRL-COH record beside this one);
`comp/budget_run.sh LEDGER CAP CMD...` applies the CPU cap. The undecided set depends on machine
speed. The expected result is stated for the undecided set recorded in §3; on another machine the decided set, and so the control counts, may differ. The large run outputs are not committed: `primary.json` 204,006,590 bytes, SHA-256
`00f4d1653dcbc511ab69978d3ef5a71a6dc0b99dc8b532a654ab333874ddf9e3`; `replay.json` SHA-256
`e7e08c62cf70f41169615fc9680bc8e3bee3ae0eaaf8ad43efbca2bbea9cabbf`. Committed: `out/lean_controls.json`,
`out/summary.json`, `out/verdict.txt`.

## 8. §A.42 item 8 trace

| Reference | Claim it is attached to | Class |
|---|---|---|
| #914 comments 7488341164, 7491298943, 7494279551, 7495330137, 7495561063; #865 comments 7491303179, 7494282737 | authority, H-SEL standing, resumption and completion terms, review direction, verdict decision | provenance |
| Independent non-author review of head `88072e51` (not committed; its fixes are applied in the record's text) | draft statuses, the Outcome and section 4 corrections | provenance |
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

## 10. Owner decision

The question whether to accept the frozen plan's own VOID rule (plan section 6) in place of the
consistency criterion fixed in the generator before execution (`52dfc6f4`) is decided
(`amaybaum`, #914 comment 7495561063, 2026-12-07T20:44:02Z): "Keep VOID as the official
verdict." The reason given: "Retrospectively choosing the more favorable decision rule would
undermine the preregistered procedure." The decision also states: "The record should also
disclose that the frozen written plan, interpreted independently of the original script, would
have permitted a non-void outcome." and "Neither interpretation should be concealed." Both are
stated in the Outcome.

## 11. Disposition

The owner's table (#914 comment 7495561063), with the sections of this record where each finding
stands:

| Finding                     | Disposition                                    | Record |
| --------------------------- | ---------------------------------------------- | ------ |
| Overall execution verdict   | VOID                                           | Outcome; section 10 |
| All seven controls          | Preserve as passed within their stated scopes  | section 4 (control table; KB2 and KB3 on the uniform seed only); section 2 (KB5) |
| B5a obstruction argument    | Preserve as independently reviewed mathematics | `drafts/paper-steps.md` section 4; section 4 (label table) |
| B5b parity argument         | Preserve with the accepted fixes               | `drafts/paper-steps.md` section 5 |
| Infinite-carrier passage    | Not established                                | `drafts/paper-steps.md` section 3; section 12 |
| Seed constant 1/3           | Preserve with its restricted preparation scope | `drafts/paper-steps.md` section 6 (preparations on the symbol of weight 2/3); section 4 (check of the drafts) |
| Stronger operational labels | Withhold                                       | section 4 (label table, interpretation table) |

## 12. Negative finding: counterexample to the infinite-carrier passage

Preserved without repair (owner decision, section 10). Section 3 of `drafts/paper-steps.md`
extends the bound `dμ/dπ ≤ q^R` to every weak limit, by closure under convergence of cylinder
probabilities. The plan's class is closed in the topology of the tests `𝒯∞`, cylinder events on
`Λ` read after an available word, one readout. For the shift with `Λ = {0}` a test reads one cell
`y_n`, through `h_n(y_n)`, so that topology controls only one-cell marginals.

Counterexample (q = 2, every R): let `μ` be the law with `b` uniform, `y_0 = 1 − b`,
`y_1 = … = y_k = b`, and the other cells i.i.d. uniform. Every one-cell marginal is uniform, so
the constant sequence `π` converges to `μ` in the plan's topology and `μ ∈ P_R`; `μ` is singular
to `π`. Under `μ`, `g_k` (flip `y_0` when `y_1, …, y_k` are 0) sends `Pr(y_0 = 0)` from 1/2 to 1,
so `d_{R,T0}(g_k, id) ≥ 1/2` for every `k`. The bound `d_R(g_k, id) ≤ q^{R−k} → 0` therefore fails
on the infinite carrier for the plan's closure, and with it the density bound the draft uses for
X2; the claim of draft section 3.6 that the contents not yet read stay independent under the weak
closures fails for the same `μ`. The well-definedness of the action in plan section 2 ("𝒯∞ closed
under precomposition") covers realized words, not the finitary maps of the envelope. Separately,
draft section 3.4 proves continuity of `θ ↦ ρ_θ` for every `d_{R,𝒯}` with finite `𝒯`; in `d_R`
itself `ρ_{q^{−m}}` changes cell `c_{m−1}` on every `x`, so `d_R(ρ_{q^{−m}}, id) = 1` for every
`m`. The kernel finite forms (`gk_mov_card`, `gk_distance_le`, `gk_distinct`) are unaffected. The
envelope labels stay OPEN.
