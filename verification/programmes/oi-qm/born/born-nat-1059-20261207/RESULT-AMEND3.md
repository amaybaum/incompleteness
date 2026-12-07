# BORN-NAT: result under AMEND-3 (stopped at a control failure in stage 4)

**Standing.** This is the execution of `PLAN.md` in this directory, as amended by `amendments/AMEND-1.md`, `amendments/AMEND-2.md` and `amendments/AMEND-3.md`. `RESULT.md` and `RESULT-AMEND2.md` are unchanged; AMEND-2's incomplete outcome stands as recorded there (AMEND-3 C10).
- Branch `research/born-nat-1059-20261207`. AMEND-3 frozen at `6e6ac0806645fb989a5c785d20af14252ff27dde`; Lean (stage 3) at `0ae75321414381d43399f29563822dadd07b1391`; code frozen at `93c89fa26f9f55e64586ba7b6f2a5c07351c9f9b` before any control or grid instance ran. The controls and the run used that code; no code change was made after it.
- Not merged. Model-written. An independent non-author review of this record at `bd1692c7` (#1059 comment 7499812002) returned "accept with fixes". It independently verified the 14 `nonclassical` and the 144 feasible stage-4 certificates; its findings are addressed in this revision. Nothing here is established (§A.46 items 1 and 7).
- No premise is adopted. No manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** The owner's approval of AMEND-3 for freeze and execution, #914 comment 7497446915 (`amaybaum`, 2026-12-07T21:59:20Z), and the confirmation at #914 comment 7497560782 (`amaybaum`, 2026-12-07T22:04:05Z): "Confirmed. Proceed under the approved AMEND-3 and reversibility retirement plans."

**Stop.** In stage 4, the worker process running the preserved candidate `R1b 103 C3 q=2 X k=2` was killed by the operating system for lack of memory (5.4 GB resident). The frozen code records a task that ends without a result as a K-exact control failure, which is a stop (C8, C9). The run stopped at 7,822 s of the 39,600 s total as the scheduler counted it, or 7,882 s with the killed task charged 60 s (§7). At that point:
- stages 1, 2 and 1D had finished;
- stage 4 had decided or reached the limit on 201 of its 548 candidates;
- stage 5 had not started.

Because the run ended on a plan stop, the frozen code generates no verdict text (C10: "only when every control is green"), and none is stated here. The measurements below are partial and are reported descriptively. Continuing needs a recorded owner decision (§6).

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q3. The run decides neither of the unit's questions. It supplies:
- the stage-1 labels of the whole grid;
- the record classes on every instance whose label stage completed;
- certified classicality sub-labels for 176 `mixing` instances: 18 from AMEND-2 and 158 new.

## Files

All under `amend3/` except the Lean files and the code.

| File | Content |
|-|-|
| `controls.out` | output of `amend3.py controls amend3` at the frozen code |
| `stage1.jsonl`, `stage2.jsonl`, `stage1D.jsonl`, `stage4.jsonl` | one record per task, in completion order; `stopped` and `error` records included |
| `order4.json` | the stage-4 candidate order of C6 (stratum, instance) |
| `certs.jsonl.gz` | every certificate accepted in stages 1, 1D and 4: extreme-point certificates, LP decompositions and Farkas vectors expanded to full columns, with generator lists and the fragment (`ctx`) |
| `sched.json` | per-stage caps, carried budget, CPU per bucket and stratum, stopped and not-run lists, the stop |
| `run.log` | the run's progress and stop lines |
| `summary.out` | output of `amend3.py summary amend3` (coverage, labels, sub-labels, stage-2 report; no verdict) |
| `replay.out` | output of `amend3.py replay amend3` |
| `lean/BornNatStruct.lean`, `lean/BornNatStruct.out` | stage-3 kernel file (328 lines) and its compiler output |
| `comp/amend3.py` | the AMEND-3 runner; `comp/natcore.py` (S1) and `comp/check2.py` (`check_s3`) changed at the freeze |

## 1. Controls

All 82 controls are green at the frozen code (`controls.out`: "failed controls: none", "AMEND-3 controls green: True"; 493 s CPU).

| Control | Reading |
|-|-|
| Plan, AMEND-1 and AMEND-2 (`run.py controls`, B4 table included) | green. Its output differs from `amend2/controls.out` in 0 of 55 lines, so the AMEND-2 path of the changed `natcore.py` (S1 off) is unchanged on the controls |
| K-S2 | L5: the decomposition $\sum_i\rho_iw_i^{\mathsf T}$ is accepted. L1's rays with its effects: S2 does not apply (4 rays, $d=3$), and the LP reads `nonclassical` |
| K-S3 | L1 and the full-dual hexagon read `nonclassical_by_S3` with the certificate accepted, and the LP agrees on each. L5: inclusion holds, a basis. Negatives: L6 has a generator outside the ray cone; L2–L4 do not apply, and the LP reads as B4 states; L1 with one generator dropped is rejected by the checker |
| K-S4 | L1–L6 with the maps of C8: the reduced and unreduced LPs agree, and both certificates are accepted. The shear in L2 is rejected (no finite order) and the fallback reads `nonclassical`. A reduced Farkas vector $z'=z+1000(q-q\circ g)$ with non-negative orbit sums is rejected unexpanded and accepted after $\pi$. The toy orbit expansion $(1,1)$ is accepted and $(\tfrac12,\tfrac12)$ rejected |
| K-LP3 | L1–L8 as B4; HEX `nonclassical`; L1 under 4 relabellings and L2, L3 under $R$ `nonclassical`. Mutations: a changed coefficient or Farkas entry is rejected; an injected infeasibility claim on L4 and L6 reads `simplex-embeddable` by the fallback; a wrong support on L1 reads `nonclassical` |
| K-S1 | 68 instances (the 18 and a sample of 50 of the 302). AMEND-2's per-point routine and S1 return the same extreme points, and the checker accepts every transported certificate. S1 was used on all 68. Negatives: a corrupted transported certificate is rejected; with a point removed from the square's $P$, the routine falls back |
| K-replay | 68 of 68 regenerated label stages equal their records; one altered field is reported |
| K-S4, K-LP3 on the 18 preserved instances | `simplex-embeddable`, reduced and unreduced, both accepted |
| K-cap | a stratum stops at its cap; running tasks are recorded `stopped`; the not-run list is kept; an empty stratum's cap is released without loss |

Per-instance controls (K-exact ranks, K-G, K-exhaust, effect closure, B13 item 5, K-replay on every stage-4 regeneration) recorded no failure on any task except the one that stopped the run.

## 2. Stage 3 (Lean)

`lean/BornNatStruct.lean` proves `t_full`, `t_simp`, `t_sym`, `t_orb`, `s3_not_simplexEmb`, `ray_hyps_of_sep`, `s3_certified`, `simplexEmb_of_lp` and `s3_lp_infeasible`. `#print axioms` reports `[propext, Classical.choice, Quot.sound]` for each (`lean/BornNatStruct.out`). There is no `sorry`, `admit`, `native_decide` or new axiom, and `BornNat.lean` is unchanged.

S3's support chain:
- **Kernel-checked:** `s3_lp_infeasible`, given the instance's certified hypotheses. Those hypotheses are:
  - the unit is positive on every ray;
  - for each ray, a covector negative on it and non-negative on the other rays (extremality and pairwise non-proportionality, checked directly as rays of the cone);
  - $C_{\rm eff}^*$ is contained in the ray cone;
  - there are more rays than the dimension.
- **Cited:** Minkowski–Weyl, for the statement that the generators enumerated by exact double description (and independently re-enumerated by `check2._gens_by_enumeration`) generate $C_{\rm eff}^*$.

Two paper links of the drafting are not load-bearing:
- extremality in the normalized hull is not used; ray extremality is certified directly by separation;
- "LP feasible implies a simplex embedding" is kernel-checked as `simplexEmb_of_lp`.

No S3 reading was counted in this run (§3).

Support chain of the LP readings:
- **`simplex-embeddable` (158 new, plus the 18 of AMEND-2):** an exact decomposition accepted by `check2._check_lp`, with "LP feasible implies a simplex embedding" kernel-checked as `simplexEmb_of_lp`.
- **`nonclassical` (14):**
  - an exact Farkas vector accepted by `check2._check_lp`, with the generator lists of both $C_{m eff}^*$ and $C_{m state}^*$ independently re-enumerated by `check2._gens_by_enumeration`;
  - the converse direction "a simplex embedding implies the generator LP is feasible", which expands each $x_i$ and $w_i$ in the generators of its cone. That expansion is the cited Minkowski–Weyl theorem for both cones, a paper-level step that is not kernel-checked.

  The 14 readings therefore show that the generator LP is infeasible (exact and checked) and, through that cited step, that no simplex embedding exists.

## 3. Measurements (partial; no verdict)

**Coverage.** All 13,136 grid instances reached stage 1: 3,485 preserved and 9,651 new. Stage 1 ran within its caps, using 937 s of 14,400 s. Twenty R2 instances remain undecided at stage 1:
- 17 reached the orbit cap at stage 1D;
- 3 reached the 60 s limit at stage 1D.

No instance was stopped or not run at stage 1.

**Stage-1 labels** (preserved and new, stage 1D included):

| Family | Labels |
|-|-|
| R1 (3,610) | `mixing` 382, `monomial` 2,578, `uninformative` 650 |
| R2 (104) | `monomial` 76, `uninformative` 8, undecided 20 |
| R3 (1,644) | `mixing` 8, `monomial` 1,004, `uninformative` 632 |
| R4/X (4,532) | `mixing` 20, `monomial` 3,701, `stochastic` 308, `uninformative` 503 |
| R4/E (3,246) | `classical-noisy` 57, `mixing` 156, `monomial` 2,709, `uninformative` 324 |

All 35 preserved label-undecided instances met the admission rule of C3.2 and completed in stage 1D as `mixing`; their AMEND-2 reading `undecided` stands beside the new one (C2 item 2). Every `classical-noisy` instance (R4/E, 57) carries `simplex_by_theorem` (S2). It is a separate field, outside the sub-label and B6.

**Stage 4.** There were 548 candidates: 211 new, plus 302 preserved LP-undecided and 35 preserved now labelled `mixing`. Of these, 201 were decided (158) or reached the 60 s limit (43), 1 was the task killed at the stop, 3 were stopped, and 343 were not run; 158 + 43 + 1 + 3 + 343 = 548 (C6 order: round-robin over strata, by (`n_rays`, `dimQ`)).

| Family | `mixing` | simplex-embeddable | nonclassical | undecided at 60 s | not reached |
|-|-|-|-|-|-|
| R1 | 382 | 18 (AMEND-2) + 53 (LP) | 0 | 32 | 1 killed at the stop (no reading); 3 stopped; 275 preserved not reached, which keep their AMEND-2 `undecided` |
| R3 | 8 | 8 (LP) | 0 | 0 | 0 |
| R4/X | 20 | 9 (LP) | 0 | 11 | 0 |
| R4/E | 156 | 74 (LP) | 14 (LP) | 0 | 68 not run |

- Of the 53 R1 readings, 52 are preserved instances undecided at the LP under AMEND-2, now completed under I1; the AMEND-2 reading stands beside each (C2 item 2).
- The 14 `nonclassical` readings are R4 rules 2, 24, 34, 56, 74, 130 and 152 on $C_4$, carrier $E$, preparation sets 3 and 5. Each rests on an exact Farkas vector found from the I1 proposal and accepted by `check2._check_lp`. They are 7 rules, each with 2 preparation sets that mirror each other about site 0. The 14 stored fragments comprise 6 distinct (rays, effects) pairs, so they are not 14 independent fragments.
- S3 did not apply to any of the 164 candidates that reached it: in each, a generator of $C_{\rm eff}^*$ lies outside the ray cone. There are no `nonclassical_by_S3` readings.
- `summary.out` is the frozen code's output and is left as generated. Its R1 stage-4 cell "71/308/3/0" counts as undecided three groups: the 32 instances at the AMEND-3 limit, the 275 preserved candidates not reached, and the killed task (status `error`, which the frozen summary maps to undecided). The killed task did not reach a limit and does not count as such toward C10's complete search.
- `amend3.py replay` accepts all 158 stored LP certificates and rejects none (`replay.out`).

These are classicality sub-labels only. Stage 5 (exponent and K-generic) did not run, so this run makes no representability reading and no statement on physical Born-rule selection (C7, Q4).

**Stage 2.** The `RecMono`, `RecMono⁺pt` and `RecMono⁺prep` columns completed on 13,116 instances. The 20 R2 instances without a completed label stage did not get them. Cross-tabulations per family and preparation kind are in `summary.out`.

Totals of (label; signed, pt, prep):

| Label | Signed, pt, prep | Instances |
|-|-|-|
| `monomial` | TFF | 6,309 |
| `monomial` | TTF | 1,941 |
| `monomial` | TTT | 1,818 |
| `uninformative` | FFF | 2,054 |
| `uninformative` | TFF | 50 |
| `uninformative` | TTT | 13 |
| `mixing` | FFF | 566 |
| `stochastic` | FFF | 308 |
| `classical-noisy` | FFF | 57 |

- 1,941 instances have `RecMono⁺pt` true and `RecMono⁺prep` false, all of them `monomial`, and all are listed in `summary.out`. In the computed columns they separate the two non-negative record classes on the grid, which the kernel examples of `RESULT-AMEND2.md` §4 did not do. The stage-2 columns are computed exactly by `natcore.recmono_plus`, but no certificate is stored and `check2` has no stage-2 check, so they are not independently checked.
- No instance has `RecMono⁺prep` true and `RecMono⁺pt` false.
- (P1) has no violation.

**Correction to a frozen record (C2 item 6).** `RESULT-AMEND2.md` §2 gives 9,651 as the number of R2–R4 instances. By `run.py all_instances()`, R2–R4 have 9,526 instances. The 9,651 instances not written under AMEND-2 are those 9,526 plus 125 R1b instances. This run's plan line confirms the count: 125 / 104 / 1,644 / 4,532 / 3,246 new instances in 13 / 12 / 48 / 176 / 176 models.

## 4. The stop

The killed task is the 201st candidate of `order4.json`, the preserved instance `R1b 103 C3 q=2 X k=2` ($\dim Q=11$). The kernel's out-of-memory record names the worker process, at 5.4 GB anonymous resident memory.

The cause is probable, not confirmed. The task's memory use grows with $n_Xn_W$, the number of generator pairs, along four unguarded paths, and the task could have exhausted memory in any of them:
1. `lp_i1`'s floating-point matrix. The guard is on the number of *reduced* (orbit) columns, `nO·d² ≤ 4·10^7`, but the *unreduced* matrix of $d^2\cdot n_Xn_W$ entries is materialized first, together with a reindexed copy, before the orbit sums. Under S4 it is up to the group order larger than the guarded one.
2. The S4 orbit bookkeeping (`s4_setup`): a dictionary and orbit lists with $O(n_Xn_W)$ Python objects.
3. Certificate expansion (`expand_vec` and the stringified vector), $O(n_Xn_W)$.
4. The in-budget checker `check2._check_lp`, which builds the exact column list: $n_Xn_W\cdot d^2$ Fraction objects.

The record shows path 3 or 4 at scale. Six R1 candidates with $\dim Q=9$ (R1b rules 38, 44, 52, 100, 183, 237; 1,679,616 columns, 140,082 orbits) found an exact feasible certificate by the I1 route, with float solves of 14–17 s. They then reached the 60 s limit during expansion or checking, at 61–65 s of task CPU, and read undecided.

The instance was not rerun to confirm, since a rerun would be a step outside the plan. The frozen code treats a worker that ends without a result as a K-exact failure, so the run stopped there. No reading was made for the instance.

## 5. Deviations and implementation choices

1. **Aborted first launch.** The first launch of the run was started under a two-hour host limit on background jobs, which would have ended it partway. It was stopped after about 5 s, before any record was read. Its 8 stage-1 records (3.6 s of task CPU) were set aside outside the record, in the session's temporary work area off the branch, with a SHA-256 manifest (manifest SHA-256 `5dd1db74d3d1d1f84d86a9f45c8fded18745489f569b442ec9cccc0a2d2f7d81`). The run was then relaunched from an empty output directory.
   - The 8 records are R1b rule 251 on $C_3$, preparation sets 0, 1, 3, 4, 5, 7, 8 and 9.
   - Each equals the relaunch's record for the same instance in every field except CPU, which is a replay check of the deterministic label stage.
   - No claim uses them. 60 s was charged for the aborted launch (`CPU_BEFORE` 559.4 s = controls 499.4 s + 60 s).
2. **Implementation choices fixed at the freeze.**
   - S3 takes each ray's separating covector from the label stage's certified extremality certificate, re-checked exactly against the other rays (with an exact LP otherwise).
   - The effect-dual generators are enumerated once and shared by S3 and the LP.
   - Stage 2's round-robin order is R1-preserved, R1, R2, R3, R4/X, R4/E.
   - The 35 preserved label-undecided instances are left out of stage 2; their columns are computed in stage 1D after admission.
   - A preserved candidate not reached in stage 4 keeps its AMEND-2 `undecided`, which was reached at the 60 s limit (C2 item 2).
   - Certificates are written gzip-compressed.
3. **Stage-4 cost.** In off-grid development tests, the unchanged B3 precondition check (one exact LP per effect) took most of a 60 s budget on fragments with 121 effects. No shortcut beyond the plan was added.

## 6. Owner questions

1. **Continuation.** The probable cause (§4, unconfirmed) is unbounded memory in the implementation at sizes the K-controls did not exercise, not a scientific outcome. Which is chosen?
   - (a) A corrected implementation under a new amendment. Memory would be bounded on every $O(n_Xn_W)$ and $O(n_Xn_Wd^2)$ path of §4, the checker included, and a per-worker memory limit would make exhaustion a recorded outcome. Whether that outcome reads `undecided` or remains a stop is itself to be decided. The implementation would be frozen and controlled anew. Stage 4 would resume at the stopped candidate in the frozen order, then stage 5, within the remaining 31,718 s of the 11 h total (39,600 s less 7,882 s, §7).
   - (b) Stopping the unit at this partial record.
2. **Stage-5 order.** The default is the frozen order of C6, (`n_rays`, `dimQ`) round-robin, as C7 states. Running stage 5 first on the 14 R4/E `nonclassical` instances would select them by a reading, contrary to C3.1 and C6 ("No instance is chosen or reordered by any outcome"). If that were adopted, the 14 would be reported as an outcome-selected subset and excluded from any coverage-based conclusion.

## 7. Resources

| Item | CPU |
|-|-|
| Controls | 499.4 s user and system CPU of the controls process, which is the figure charged to the run; `controls.out` reports 493.1 s measured inside the process (wall 8 min 20 s) |
| Aborted launch (charged) | 60 s |
| Stage 1 (9,651 tasks, 4 workers) | 937 s: R1 65, R2 676, R3 16, R4/X 100, R4/E 80 |
| Stage 2 (13,061 tasks) | 406 s: R1-preserved 35, new 371 |
| Stage 1D (95 tasks) | 2,864 s: R1 878, R2 1,986 |
| Stage 4 (205 tasks recorded) | 3,025 s: R1 2,352, R3 5, R4/X 663, R4/E 5 |
| Stage 5 | not reached |
| Killed task | charged 0 s by the scheduler (its process record was gone when CPU was read); charged here at the 60 s per-instance limit |
| Run total | 7,822 s as the scheduler counted it; 7,882 s with the killed task charged 60 s; of 39,600 s (process user and system CPU 7,305 s, wall 31 min) |
| Summary, replay | 3 s, 262 s |
| Development tests before the freeze (off-grid models only; not counted) | about 1,270 s |

Free disk on the work filesystem stayed above 1.0 GB. One worker exceeded the memory limit (§4).

## 8. Support off `main` (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record on this branch (`PLAN.md`, AMEND-1 to AMEND-3, `RESULT.md`, `RESULT-AMEND2.md`, `amend2/`, `comp/`, `lean/`) | preserved results, code, controls, kernel results | support off `main`: in this record's history, lands with it |
| BORN-PHYS `644b914f` and its ancestors | as in the plan and `RESULT-AMEND2.md` §8 | as there |
| Mathlib `image_extremePoints` and its convex-hull lemmas (pinned Mathlib of `verification/lean-mathlib`) | T-orb | support on `main` (the pinned dependency) |
| Minkowski–Weyl theorem | the 14 LP `nonclassical` readings: a simplex embedding implies the generator LP is feasible, by expansion in the generators of $C_{\rm eff}^*$ and $C_{\rm state}^*$ (§2); also S3's hypothesis (no S3 reading counted) | external mathematics, cited; a paper-level step that supports counted readings |
| Schmid et al. 2021; Mazurek et al. 2016 | the LP criterion; B4 expectations | external literature |
| SciPy 1.18.1 (`linprog`, HiGHS dual simplex), numpy 2.5.3 | floating-point proposals only, never a reading | external software |
| #914 comments 7497206022, 7497446915, 7497560782 | rulings, approval for freeze and execution, confirmation | provenance |
| set-aside records of the aborted launch (§5 item 1) | none | provenance; not used by any claim |

## 9. Recipe and digests

From the record directory at this record's commit, with Python 3.13, SciPy 1.18.1 and numpy 2.5.3:

```sh
python3 comp/amend3.py controls OUT        # OUT/controls.out ends "AMEND-3 controls green: True"
python3 comp/amend3.py summary amend3      # regenerates amend3/summary.out from the stored records
python3 comp/amend3.py replay amend3       # the checker over the stored certificates: 158 LP accepted, 0 rejected
```

`controls.out` and `summary.out` are deterministic apart from the CPU lines. The stage run (`python3 comp/amend3.py run OUT CPU_BEFORE`) reproduces the label-stage records of the instances it completes. Which instances complete before a cap, and which certificate I1 finds, depend on CPU timing, so the stored certificates are the replay object (C6). The Lean file compiles as in `RESULT-AMEND2.md` §9, with `BornNatStruct.lean` in place of `BornNat.lean`.

SHA-256 digests are listed in the commit message of this record's commit.
