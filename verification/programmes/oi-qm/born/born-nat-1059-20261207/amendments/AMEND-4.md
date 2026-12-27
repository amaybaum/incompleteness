# BORN-NAT (#1059): AMEND-4, resumption under bounded memory

This amendment changes `PLAN.md` of `verification/programmes/oi-qm/born/born-nat-1059-20261207/`, as amended by AMEND-1, AMEND-2 and AMEND-3, on branch `research/born-nat-1059-20261207`. Its base is the corrected AMEND-3 record at `1d13006ab6bf9e30257aa7cb1bf88a2e9e1776a3` (`RESULT-AMEND3.md`). Only the handling of computational resources changes. Every other clause of the plan and of AMEND-1 to AMEND-3 stands as written:
- the candidates;
- the labels;
- the LP and its certificates;
- S1–S4;
- the checker's acceptance;
- the stage order;
- the verdict table of AMEND-3 C10.

The rulings and clauses this amendment changes are listed in §D9.

## D1. Standing, authority and Goal link

**Standing.** Draft. It awaits independent plan acceptance and then a separate owner decision on execution. Not frozen. No instance runs before both (§A.50 item 5). No merge and no premise adoption follow from it.

**Owner direction, quoted** (#914 comment 7500658078, `amaybaum`, 2026-12-08T00:25:30Z, recorded verbatim from the coordinating session):
- "When an individual worker reaches its memory cap, mark that instance UNDECIDED and continue with the next instance, provided the failure is safely isolated."
- "A computational resource limit is neither a mathematical counterexample nor evidence against the hypothesis."
- "Apply explicit memory limits to all four identified memory users, with an aggregate limit that protects the host."
- "Preserve the frozen candidates, scientific criteria, stage order and mathematical tests."
- "Resume the LP stage from the last valid checkpoint, followed by the Born-exponent stage in its frozen order."
- "Record resource-limited instances separately from mathematical failures and charge all attempted work against the remaining 31,718-second budget."
- "Stop the entire run only for systemic failures, compromised evidence integrity, inability to enforce resource limits or budget exhaustion."
- "Retain the independently reviewed partial record and all established results."
- "Obtain independent plan acceptance before execution, using minimum-sufficient verification."
- "Do not expand the scientific scope or increase the existing computational budget."

**Owner direction, quoted** (#914 comment 7500704659, `amaybaum`, 2026-12-08T00:27:48Z, recorded verbatim from the coordinating session):
- "Please record the missing value as , the exponent corresponding to the standard quantum Born rule."
- "The budget allocation must be fixed before execution, without adjustment based on emerging scientific results."
- "Any untested or resource-limited candidates must remain undecided, with conclusions restricted to the instances successfully evaluated."
- "Execution authorization remains pending until the reviewed amendment is presented."

The sentence of comment 7500658078 that reads "Even if the Born-exponent stage identifies , distinguish between" is missing a value after "identifies". Comment 7500704659 identifies that value as the exponent of the standard quantum Born rule. That is $p=2$ in the plan's notation (PLAN §6, exponent analysis at $p\in\{2,3,4\}$). The symbol was lost in transmission in both comments; they are quoted as received.

**Goal link (§A.47).** #1059 (Foundational), and Q3 of #914 comment 7463668990. The work would decide, within the remaining budget:
- the stage-4 classicality sub-label of the 347 stage-4 candidates without a completed reading;
- the stage-5 exponent reading of the 548 eligible `mixing` instances. For these, compatibility, selection within the tested grid and physical derivation are kept distinct (§D8).

These outcomes are named, not expected.

## D2. What stands

1. **The partial record.** The AMEND-3 record at `1d13006a` is kept unchanged under `amend3/`, together with `RESULT-AMEND3.md`, and every established reading in it stands:
   - the stage-1 labels;
   - the stage-2 columns;
   - the 18 + 158 certified sub-labels;
   - the 43 stage-4 readings at the 60 s limit.

   No recorded stage-4 reading is recomputed. No stage that completed is rerun, except to regenerate input under K-replay (AMEND-3 C3.2).
2. **AMEND-2's outcome.** AMEND-2's historical incomplete outcome stands as recorded in `RESULT-AMEND2.md`.
3. **The 14 `nonclassical` readings.** Their support chain is unchanged (`RESULT-AMEND3.md` §2):
   - an exact Farkas vector for the generator LP, accepted by `check2._check_lp`;
   - generator lists of both $C_{\rm eff}^*$ and $C_{\rm state}^*$, independently re-enumerated;
   - the cited Minkowski–Weyl theorem for both cones, which gives "a simplex embedding implies the generator LP is feasible". This step is paper-level and not kernel-checked.

   The 14 readings therefore show, exactly, that the generator LP is infeasible. Through the cited step they show that no simplex embedding exists. They are 7 rules with 2 mirror-related preparation sets each, and comprise 6 distinct fragments.
4. **The cause of the AMEND-3 stop.** It is probable and not confirmed (`RESULT-AMEND3.md` §4). This amendment bounds every path named there; it does not assume which one failed.
5. **Frozen order.** The candidate order `amend3/order4.json` (AMEND-3 C6) and the stage-5 order (AMEND-3 C7, the same order) are used as frozen. No instance is chosen, skipped or reordered by any outcome.

## D3. Memory limits

**Machine figures** (read 2026-12-08 on the execution host, by reading `/proc/meminfo`, `ulimit -v`, `vm.overcommit_memory` and the filesystem):

| Quantity | Value |
|-|-|
| `MemTotal` | 16,473,404 kB (15.71 GiB) |
| `MemAvailable` | 16,072,312 kB (15.33 GiB) |
| Swap | none |
| `vm.overcommit_memory` | 0 (heuristic) |
| Process address-space limit (`ulimit -v`) | unlimited |
| Control-group memory limit | none readable (`/sys/fs/cgroup/memory.max` absent) |
| CPUs | 4 |
| Free disk on the work filesystem | 1,073,094,656 B (1.0 GB) |

These figures are re-read at launch and recorded in `amend4/sched.json`. The launch checks of §D4 S-res apply to the figures at launch, not to these.

**Disk estimate.** The estimate comes from AMEND-3's writes:
- all 9,824 AMEND-3 certificates took 1.9 MB gzip;
- the largest stage-4 certificate is 0.87 MB uncompressed;
- stage-5 certificates are about the size of a label-stage context.

The run's writes are therefore well below the 570 MB above the 500 MB disk stop. That stop remains the guard against other writers on the shared filesystem.

**Per-process caps.** Each process sets its cap with `resource.setrlimit(RLIMIT_AS, ...)` before it imports the computation modules.

| Process | Cap |
|-|-|
| Each of the 4 workers | $C_w$ = 3.0 GiB |
| The parent | $C_p$ = 1.5 GiB |

**Aggregate limit.**
- A process's resident memory cannot exceed its address space. The run's resident memory is therefore at most $4C_w+C_p$ = 13.5 GiB, which leaves 2.2 GiB of `MemTotal` to the system.
- At launch, the parent requires `MemAvailable` ≥ 14.5 GiB, that is 13.5 GiB plus a 1.0 GiB host margin.
- During the run, the parent reads `MemAvailable` at every scheduler poll (every 0.5 s). A reading below 1.0 GiB means memory outside the run's caps is under pressure, and is a stop under S-res (§D4).

**Worker baseline.**
- At each worker's start, a handshake reports:
  - its `RLIMIT_AS`, which must equal $C_w$;
  - its `VmSize` $B$, which must be ≤ 1.0 GiB. $B$ is read after the worker imports numpy and `scipy.optimize` and runs one tiny `linprog`, since the frozen code imports them lazily inside task functions.
- The worker environment sets `OPENBLAS_NUM_THREADS=1` and `MALLOC_ARENA_MAX=2` if they are adopted at the freeze. They reduce reserved address space and affect only float proposals, which never decide a reading.
- Each task's allowance is $M_{\rm task}=C_w-B-256$ MiB.

**Guards on the four identified memory users** (stage 4; `RESULT-AMEND3.md` §4).
- With $d=\dim Q$, the guard runs after both generator lists are enumerated, before any structure of size $O(n_Xn_W)$ is built. S3 runs before the guard, unchanged.
- The run proceeds to S4 and the LP only if the sum of the four estimates is at most $M_{\rm task}$. Otherwise the candidate reads `undecided`, category `resource-limited (guard)`, with the four estimates recorded.
- The sum is used because the four users can be live at once.

| User | Estimate (bytes) |
|-|-|
| `lp_i1`'s unreduced float matrix and its reindexed copy | $2\cdot 8\cdot d^2n_Xn_W$ |
| S4 orbit bookkeeping (`s4_setup`) | $\beta_{\rm orb}\,n_Xn_W$ |
| certificate expansion (`expand_vec` and the stringified vector) | $\beta_{\rm exp}\,n_Xn_W$ |
| the checker's exact column list (`check2._check_lp`) | $\beta_{\rm chk}\,d^2n_Xn_W$ |

- The float matrix guard is on the unreduced size, so the float build is unchanged. The existing reduced-size guard (`FLOAT_ENTRY_GUARD`) stays.
- The checker is not changed; its acceptance predicate is the frozen one.

**The coefficients $\beta$** are fixed before the freeze by a rule stated now.
- A development test on off-grid fragments only measures, with `tracemalloc`, the peak bytes per unit of each user at three sizes.
- It uses the K-S4 fragments L1–L6 and synthetic fragments of $d\in\{4,6,8\}$, with no grid instance.
- Each $\beta$ is 1.5 times the largest of its three ratios.
- The test is recorded and is not counted (AMEND-3 C9: at most 30 CPU minutes, off-grid inputs).

**Other paths.** Stage 5, regeneration, the B3 preconditions, double description and S3 have no identified unbounded user. They are bounded by $C_w$ alone.

**What a cap reading means.** By the owner's direction, a resource limit is neither a mathematical counterexample nor evidence against a hypothesis. A `resource-limited` reading is an `undecided` reading at that stage, recorded in its own category. It is distinct from:
- the 60 s CPU limit (`cpu limit`);
- the routine's own `undecided`, for example the exponent routine's (AMEND-2 B8);
- every mathematical outcome.

## D4. Outcomes, isolation and stops

**Categories of a stage-4 or stage-5 task.**

| Category | How it arises | Reading |
|-|-|-|
| `done` | completed, reading certified as AMEND-3 requires | the reading |
| `cpu limit` | the 60 s CPU limit | `undecided` |
| `resource-limited (guard)` | the guard of §D3 refuses | `undecided` |
| `resource-limited (memory cap)` | `MemoryError` raised in the worker under $C_w$; the worker sends the record and exits | `undecided`, if the isolation test passes |
| `resource-limited (worker death)` | the worker ends without a result, and the death is attributed to its cap (below) | `undecided`, if the isolation test passes |
| `stopped` | terminated at a cap or a whole-run stop (AMEND-3 C9) | counted with the not-run instances |

**Attribution of a worker death.** The parent reaps the dead worker and reads its exit status. The death is attributed to the cap if both of the following hold:
- the worker ended by `SIGABRT`, `SIGSEGV` or `SIGBUS`, or exited with a nonzero status after an uncaught `MemoryError`;
- the maximum `VmSize` the parent sampled during the task was at least $0.75\,C_w$. The maximum is reset at each task start; `VmPeak`, the lifetime peak, is not used.

A spike missed between samples gives no attribution, and so S-sys: the conservative side.

A `SIGKILL` not sent by the parent is not attributed to the cap. It falls under S-res, because it indicates the host's out-of-memory killer or another process. Any other death is not attributed, and falls under S-sys.

**Isolation test.** It runs after every `resource-limited (memory cap)` and `resource-limited (worker death)` event. A failure of any item is a whole-run stop in the category named.

| Item | Test | Category on failure |
|-|-|-|
| I-1 | the parent completes this test, and its `VmSize` is below $C_p$ | S-sys |
| I-2 | every other worker that was running a task at the event is alive (`is_alive()`), and none dies within the next two polls | S-sys |
| I-3 | the stage's record file and the certificates file have exactly the sizes the parent recorded after its last write to each; the last line of the record file parses as JSON with the expected key | S-int |
| I-4 | no record or certificate for the failed task exists other than the record the parent now writes (workers never write files; I-3's size equality checks it) | S-int |
| I-5 | `MemAvailable` ≥ 1.0 GiB after reaping | S-res |
| I-6 | the replacement worker passes the handshake of §D3 | S-res |

If the test passes, the parent writes the `resource-limited` record and continues with the next task in the frozen order.

**Whole-run stops (mechanical).** The run stops only for the four categories below. At a stop, running tasks are recorded `stopped`, the records are kept, and the summary is produced from the reserve, as AMEND-3 C9 provides.
- **S-sys, systemic failure:**
  - an unattributed worker death;
  - a failed I-1 or I-2;
  - an exception in the parent;
  - a Python exception other than `MemoryError` raised by task code (an implementation outside its specification).
- **S-int, compromised evidence integrity:**
  - a failed I-3 or I-4;
  - any control failure (K-exact, including a checker rejection of a certificate the code proposes, K-replay, K-G, K-exhaust, effect closure, B13 item 5);
  - a contradiction with the preserved results;
  - a change to any file under `amend3/`. The SHA-256 list at `1d13006a` is checked at launch, at each stage boundary and at the end.
- **S-res, inability to enforce resource limits:**
  - a failed handshake (`RLIMIT_AS` ≠ $C_w$, or $B$ > 1.0 GiB);
  - `MemAvailable` below 14.5 GiB at launch or below 1.0 GiB during the run;
  - a `SIGKILL` not sent by the parent;
  - a failed I-5 or I-6;
  - free disk below 500 MB (the AMEND-3 disk stop).
- **S-bud, budget exhaustion:** the ledger total, with the running tasks' CPU, reaches the limit (AMEND-3's `TOTAL − 300 s`).

The other AMEND-3 stops are placed as follows.
- **Lean.** AMEND-4 has no Lean step, so the Lean-failure stop does not arise.
- **Authority boundaries.** These are a hypothesis outside PLAN §3, an outcome that would alter the posit ledger, and a step outside the authorization. They are not run failures. They are limits of authority that AGENTS.md imposes whatever a plan says (§A.50, §A.51 item 5), and they stay in force.

**Rule replaced.** In the AMEND-3 frozen code, a worker that ends without a result is recorded as a K-exact control failure, and so is a stop (`RESULT-AMEND3.md` §4). That rule is replaced by the categories and stops above. This is approved by the owner's direction at #914 comment 7500658078 (§D9).

## D5. Resumption

**Stage 4.**
- The queue is every entry of `amend3/order4.json` without an AMEND-3 stage-4 record of status `done` or `cpu limit`, in `order4.json` order. That is 347 candidates:
  - the killed candidate `R1b 103 C3 q=2 X k=2` (the 201st entry; its `error` record is not a completed stage);
  - the 3 stopped candidates (R1b rules 230, 61 and 188 on $C_3$, $q=2$, $X$, $k=2$);
  - the 343 not run.
- The killed candidate is the last valid checkpoint. The queue is the 347 entries of `order4.json` without a `done` or `cpu limit` record, in frozen order, starting at index 198.
- Each candidate runs the AMEND-3 C6 steps unchanged, with the guard of §D3 inserted before S4, under the 60 s CPU limit.

**Stage 5.**
- It starts when stage 4 finishes or reaches its cap (AMEND-3 C9).
- Its queue is all 548 entries of `order4.json`, in that order, as the frozen code builds it: every `mixing` instance whose stage 1 completed, the 18 excluded (AMEND-3 C7).
- Under the Q4 ruling it runs whatever the instance's stage-4 reading, `resource-limited` included.
- The 18 preserved instances keep their AMEND-2 stage-5 readings (AMEND-3 C7), which the summary includes unchanged in the representability classification.
- The exponent stage and K-generic are unchanged (AMEND-1 A2, AMEND-2 B8), under the 60 s CPU limit and $C_w$.

**Records.**
- New records go under `amend4/`:
  - `stage4.jsonl`, `stage5.jsonl`, `certs.jsonl.gz`, `sched.json`, `run.log`, `controls.out`, `replay.out`, `summary.out`.
- `amend3/` is not written.
- The summary reads `amend3/` and `amend4/` together. An instance's stage-4 state is its AMEND-4 record where one exists, otherwise its AMEND-3 record.
- `stopped` and not-run instances stay as AMEND-3 C9 defines them. The 275 preserved candidates that are again not reached keep their AMEND-2 `undecided`.

**Code.**
- The changes are made in a new module, `comp/amend4.py`. It imports the AMEND-3 functions and replaces only:
  - the worker entry (caps, handshake, `MemoryError`);
  - the scheduler's death handling, isolation test and ledger;
  - the guard;
  - the budget constants.
- `comp/amend3.py`, `natcore.py`, `natalg.py`, `frag.py` and `check2.py` are not changed.
- The code is frozen before the controls run, and no code change follows the freeze.

## D6. Budget and accounting

**Total unchanged.**
- The run's limit stays 39,600 s.
- `CPU_BEFORE` is 7,882 s: the AMEND-3 run, with its killed task charged 60 s (`RESULT-AMEND3.md` §7).
- The remaining 31,718 s is allocated as follows, fixed in the frozen code before execution.

| Item | Allocation |
|-|-|
| Reserve: controls at the AMEND-4 freeze, replay of new certificates, summary | 1,800 s |
| Stage 4 cap | 11,000 s |
| Stage 5, fixed reserve | 18,618 s |
| Margin of the frozen `TOTAL − 300 s` limit | 300 s |
| Total | 31,718 s |

**Fixed in advance.**
- The split is never adjusted on emerging scientific results.
- Unspent stage-4 budget flows to stage 5 by the AMEND-3 C9 rule: when a stage finishes, its remainder passes to the next stage.
- Nothing flows from stage 5 or from the reserve to stage 4. The reserve is not released to the stages.
- Stage 5's 18,618 s is available to it whatever stage 4 does.
- The reserve is spent in this order: the controls; then stages 4 and 5; then the summary; then the replay of new certificates.
- Any overrun of the controls beyond the reserve is charged against stage 4's cap before stage 4 starts, never against stage 5.

**Rationale.**
- Stage 4 has 347 candidates. At 11,000 s that averages 31.7 s each, against AMEND-3's measured 14.8 s per stage-4 task (3,025 s over 205 tasks).
- Under round-robin, the 68 R4/E candidates are interleaved with the R1-preserved ones. The guard reads the largest R1 candidates `resource-limited` before any large allocation, at small cost.
- Stage 5 has 548 tasks. At 18,618 s that averages 34.0 s each. Its per-task cost on grid instances is not measured; the cap, not an estimate, bounds it.
- This follows the owner's priority ("Breadth first, mathematical discovery second, exhaustive computation last"). It also follows the owner's statement that the exponent stage carries the unit's most important question: stage 4 cannot consume stage 5's share.

**Accounting.**
- All attempted work counts against the 31,718 s. That includes completed tasks, tasks at the CPU limit, `resource-limited` tasks, killed tasks, stopped tasks, model construction (within the stage's cap, AMEND-3 C9), the controls and the summary.
- A dead worker's task CPU is the change in `resource.getrusage(RUSAGE_CHILDREN)` user and system CPU across its reaping, less the worker's CPU at task start. The kernel adds a reaped child's usage there whoever reaps it.
- Only if that cannot be measured is the task charged 75 s. That exceeds the largest task CPU recorded in AMEND-3 stage 4 (65 s).
- A worker that exits after a `MemoryError` is reaped the same way.

## D7. Controls

All AMEND-3 controls are rerun at the AMEND-4 freeze, before any task. They must be green, and `controls.out` must equal `amend3/controls.out` except for the CPU lines and the new controls below. The per-instance controls stay on every task.

New controls. These are the minimum that tests each new mechanism in both directions.

| Control | Test |
|-|-|
| K-mem | In the real scheduler with 4 workers, beside a normal burn task, synthetic tasks (no grid instance) must read: (a) a fragment whose $(d,n_X,n_W)$ makes the guard sum exceed $M_{\rm task}$: `resource-limited (guard)`, with the task's `VmPeak` within 64 MiB of $B$; (b) a task allocating numpy arrays beyond $C_w$: `resource-limited (memory cap)`; (c) a task raising `VmSize` above $0.75\,C_w$ and then calling `os.abort()`: `resource-limited (worker death)`, with its CPU charged from the change in child usage and positive. (a) and (c) run on a fresh worker. In (a)–(c) the burn task completes with its record, the isolation test passes, the record and certificate files have the recorded sizes, the replacement worker passes its handshake, and the next queued task runs. Negatives: (d) a worker killed by `SIGKILL` from a third process: S-res stop; (e) a worker exiting with status 3 at low `VmPeak`: S-sys stop; (f) an injected `MemAvailable` reading of 0.5 GiB: S-res stop; (g) `SIGSEGV` at low per-task `VmSize`, in a worker whose earlier task was large: S-sys stop |
| K-bypass | two mutants built in memory: the guard comparison removed, and `setrlimit` skipped. Each must make K-mem fail: (a) does not read `guard` for the first; the handshake fails for the second |
| K-frozen | The SHA-256 lists of `amend3/` and of the frozen `comp/` files equal those at `1d13006a`. K-replay of the 68 AMEND-3 label stages: all equal. The budget constants equal §D6 |

K-mem's (a) and (b) bound the stop on the AMEND-3 failure mode. Whether the killed candidate reads `resource-limited` or completes is not predicted.

## D8. Interpretation and verdict

**Three readings, kept distinct** (owner, #914 comment 7500658078). The exponent of the standard quantum Born rule is $p=2$ in the plan's notation.
- **Compatibility:** native dynamics can reproduce the Born rule. At the instance level, the stage-5 exponent set contains $p=2$ over $\mathbb R$ or $\mathbb C$, by a verified certificate.
- **Selection within the tested grid:** native dynamics uniquely require the Born rule, among what was tested.
  - At the instance level, this is the head `Born-type candidate`: representable at $p=2$ and at no other tested $p\in\{3,4\}$, over the tested fields, with K-generic `non-generic`.
  - It is selection among $p\in\{2,3,4\}$ and $\mathbb F\in\{\mathbb R,\mathbb C\}$, for that fragment. It is not selection among all exponents, and not selection for a family or for OI.
- **Physical derivation:** the conditions responsible for the selection follow from OI rather than from additional assumptions. No output of this unit bears on it. The owner states that it remains the ultimate objective.

Stage 5 bears at most on compatibility, and on selection within the tested grid. As AMEND-3 C7 rules, a reading at $p=2$ is not read as quantum nonclassicality or as physical selection of the Born rule.

**Conclusions restricted to the instances successfully evaluated.**
- An instance is successfully evaluated at a stage when its reading there is `done` and certified (AMEND-3 C10).
- Not-run, stopped, `cpu limit` and `resource-limited` instances stay `undecided` at that stage. None is assigned a reading, and none is extrapolated to, selection claims included.
- Counts and proportions are over the successfully evaluated instances only, and are descriptive (AMEND-3 C10, "No extrapolation").

**The verdict table stands** (AMEND-3 C10). Under "complete search", a `resource-limited` instance counts as having reached its stage's limit, as `cpu limit` does. A family with such an instance is therefore at most row 3, "Unresolved". The table has no row that generates a positive family-wide selection statement, and none is added.
- Row 1 can state that a `Born-type candidate` exists in a family, naming its witness.
- Row 4 can state only that no such head occurs in a fully decided family.

**Verdict condition.** The frozen code generates verdict text only over green controls (AMEND-3 C10). Under AMEND-4 that condition reads: every control green at the AMEND-4 freeze, and no whole-run stop in the AMEND-4 run other than S-bud. At the budget stop, the coverage-qualified verdict of AMEND-3 C9 is rendered. The AMEND-3 record of the killed task is governed by §D4 and §D5. It does not by itself withhold the verdict (§D9). While Q3 is unanswered, the default holds: no verdict, readings only.

**Template.** This is AMEND-3 C10's form, with its representability clause replaced:

"…; representability classification, reported separately from classicality, over successfully evaluated instances only: $p=2$ compatible $c$; Born-type candidate (selection within the tested $p\in\{2,3,4\}$, $\mathbb F\in\{\mathbb R,\mathbb C\}$) $s$; exponent-other $e$; non-Born rule $n$; represents $r$; undecided $u$ (routine $u_1$, CPU limit $u_2$, resource-limited $u_3$); not run or stopped $m$. No reading bears on physical derivation of the Born rule; …"

The stage-4 clause adds "resource-limited $u_3$" within its undecided count.

**Reach.** PLAN §6 Reach stands, with AMEND-3's qualification. A native `Born-type candidate` without `kinematic-2` or `represents` is stated as a finding of compatibility and of selection within the tested grid. It is conditional on Main §3.1's open conditions, and is never stated as a physical derivation.

## D9. Changed rulings and clauses

| Clause | Current text | Change | Status |
|-|-|-|-|
| AMEND-3 frozen code and C9 "a failed control" as applied to a worker that ends without a result (`RESULT-AMEND3.md` §4) | a stop | §D4: `resource-limited` and continue when attributed and isolated; whole-run stop only under S-sys, S-int, S-res or S-bud | approved in direction, #914 comment 7500658078 |
| AMEND-3 C9 stage caps (3.0 h stage 4, 0.5 h stage 5) | as AMEND-3 | §D6 split of the remaining 31,718 s, fixed in advance; total unchanged | direction approved, #914 comment 7500704659; numbers for approval (Q1) |
| AMEND-3 C10 verdict condition | controls green, no stop | §D8: AMEND-4 controls green and no AMEND-4 stop other than S-bud; the AMEND-3 killed-task record does not by itself withhold the verdict | for approval (Q3); default no verdict, readings only |
| AMEND-3 C10 template, representability clause | as AMEND-3 | §D8 template, with the three readings distinct | approved in direction, #914 comments 7500658078 and 7500704659 |

Unchanged: the candidates, the labels, I1 and its binding conditions, S1–S4 and their lemmas, the checker, the stage order, the per-instance limits, the four-row table, the Q4 and Q6 rulings, the 11 h total and the reserve rule.

## D10. Owner questions

1. **Budget split.** Is the §D6 split of 31,718 s approved: 1,800 s reserve, 11,000 s stage 4, 18,618 s fixed for stage 5 and 300 s margin, with stage-4 surplus to stage 5 only?
2. **Memory figures.** Are the following approved: $C_w$ = 3.0 GiB, $C_p$ = 1.5 GiB, the launch minimum of 14.5 GiB `MemAvailable`, the 1.0 GiB host margin, the 1.0 GiB worker baseline and the 0.75 $C_w$ attribution threshold?
   - *Alternative:* $C_w$ = 2.5 GiB, with an aggregate of 11.5 GiB, a launch minimum of 12.5 GiB, and $M_{\rm task}\approx1.6$ GiB at a measured $B\approx0.65$ GiB.
   - Either way, every S-res outcome is safe: it stops the run and makes no reading.
3. **Verdict condition.** Under AMEND-4, may the verdict be generated over green AMEND-4 controls and a run without a whole-run stop other than S-bud? Under this condition the AMEND-3 killed-task record is governed by §D4, rather than counting as a standing control failure.
   - *Default*, while unanswered or if the owner declines: AMEND-4 records readings and generates no verdict.

## §A.42 item 8

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record at `1d13006a` (`PLAN.md`, AMEND-1 to AMEND-3, `RESULT*.md`, `amend2/`, `amend3/`, `comp/`, `lean/`) | preserved readings, frozen order, code reused, controls | support off `main`: in this record's history, lands with it |
| Minkowski–Weyl theorem | the 14 `nonclassical` readings (§D2 item 3) | external mathematics, cited; paper-level |
| Python `resource` (`setrlimit`, `getrusage`), `tracemalloc`; Linux `/proc` | caps, death accounting, coefficient measurement | external software and operating-system interfaces |
| #1059 comment 7499593391; #1059 comment 7499812002 | the stop post; the independent review of the AMEND-3 record | provenance |
| #914 comments 7500658078, 7500704659 | owner direction for AMEND-4 | provenance |
