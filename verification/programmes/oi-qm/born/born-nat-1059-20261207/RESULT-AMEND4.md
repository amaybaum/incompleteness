# BORN-NAT: result under AMEND-4 (stages 4 and 5 resumed under bounded memory)

**Standing.** This is the execution of `PLAN.md` in this directory, as amended by `amendments/AMEND-1.md` to `amendments/AMEND-4.md`. `RESULT.md`, `RESULT-AMEND2.md`, `RESULT-AMEND3.md` and `amend3/` are unchanged; the run checked at its end that `amend3/` is unchanged.
- Branch `research/born-nat-1059-20261207`. AMEND-4 text at `68550106e9602ee3e6ad727cc45a9017727d7082`. Code frozen at `d875d4e459a7031665b1508d18ec4231816b77bc`, before any grid task, and corrected twice before the controls that the run used, as approved (§1): at `80fe5f7eab1237189534984bf2d77e82d07f1803` and `17ef6668418b3a9db14d6c95cd1d4de47fb3f00c`. The controls and the run used the code at `17ef6668`; no code change was made after it.
- Model-written. One independent non-author review of this record at `e134add5` (#1059 comment 7509310049; text in `REVIEW.md`) returned ACCEPT WITH CORRECTIONS; its nine corrections are applied at `b10657a9`. Nothing here is established (§A.46 items 1 and 7).
- No premise is adopted. No manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** The owner's approval of AMEND-4 for freeze and execution, with rulings Q1–Q3, at #914 comment 7505525625 (`amaybaum`; relayed by the coordinating session); the controls correction at #914 comment 7507079897; the instruction to proceed at #914 comment 7507259010; and the reporting directions at #914 comments 7507932176, 7508263414 and 7508781512. The owner's qualification of Q2, quoted as relayed: "the 0.75 × cap attribution is an operational classification criterion, not proof that memory caused a death. Unexplained failures that cannot be isolated stop the run."

**Goal link (§A.47).** As in AMEND-4 §D1: #1059 (Foundational), Q3 of #914 comment 7463668990. The run decides, within the fixed budget, the stage-4 classicality sub-labels it reached and the stage-5 exponent readings of the 548 candidates.

## Files

All under `amend4/` except the code and the amendment.

| File | Content | SHA-256 |
|-|-|-|
| `amendments/AMEND-4.md` | the amendment | `ca536afae757c767f9151b6cd553ad0b35734edc7a6cdd109b90447a3d781495` |
| `comp/amend4.py` | the AMEND-4 runner at `17ef6668` | `e1d3b1f30e4424b63d069a0504a388bc9e0a51e5332c81134e4bf50344c5ce31` |
| `beta.out` | the guard coefficients measured before the freeze (§D3) | `531a91e084102739de7c50d9dd0c0a02273bcae9d7187ed9ef4f19e7cb739571` |
| `controls.out` | output of `amend4.py controls`: the AMEND-3 controls rerun, then the AMEND-4 controls | `884f0c726a718ceae5dff7b4c5795c9f8aa4fbb8ae7d9ed3aa34517e0e89a3cf` |
| `controls3.json`, `controls3.stderr` | the AMEND-3 controls process's record and its captured error stream (empty) | `42e023dbdfbe2c01a821ae3b18792d3ac1334f71b21ecddd513c550ccdd48721`, `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `stage4.jsonl`, `stage5.jsonl` | one record per task, in completion order | `e58b360e5aabf1549e16556f50cb35fa501d5bb9a20350d4a322d8b501debd2e`, `a1befc41a27533a3bb971d97c09b6c9360c2f21a2fe43def84a41a04552ebe0b` |
| `certs.jsonl.gz` | every certificate accepted in stages 4 and 5 (104 LP, 534 exponent) | `0605625930f69e6aae98e42c0975940050876b2d43dfd54b50c0e55318bfe6f8` |
| `sched.json` | caps, budget, CPU per stage and stratum, stopped and not-run lists, the host's memory figures | `8c77557ae4063d8a61c959845905790e861f080071c6d1c0ae79cd1bdbfe4e3a` |
| `run.log` | progress lines | `7b7d0e7f653eb5fb1e436e5751005acc5d6e64cf9ea1e036133ecbbabcbb832c` |
| `summary.out` | coverage, sub-labels, exponent readings and the generated verdict (§D8) | `a5e7fd352b6c7514c8d0041401a67d394b8b68efa6c9508fa577496eff8ba2a8` |
| `replay.out` | the checker over the new certificates | `ee2d3f5c6d758b639f391886854ad52585fdb456658b5d7aa1392b5511af1ed9` |

## 1. Controls

**First attempt (failed; no task ran).** The first controls run at `d875d4e4` ended with exit status 1. The AMEND-3 controls ran in a worker process that produced no `controls.out`, and the parent then raised `FileNotFoundError` on reading it. No grid task had started, and no reading was made. The worker's own error output was not captured, so the cause was not observed. The most likely cause is that the worker was started with `daemon=True`: the AMEND-3 controls start their own worker processes, which a daemonic process may not do. This is inferred from the code in the review of `80fe5f7e`; it is plausible and not established. The owner approved a correction (#914 comment 7507079897):
- `80fe5f7e`: the AMEND-3 controls run in a separate process under their original memory conditions (the soft address-space limit lifted to the hard limit), with their error stream captured to `controls3.stderr` and their result written to `controls3.json`; 600 s is charged to the reserve for the failed attempt.
- `17ef6668`: that process is started with `daemon=False`, the one change the review required.

The failed attempt's output is held outside the record (SHA-256: standard output `7254f1a12da30a10a467a78fff276fa007f8705881a5c273b744c51df664c292`, standard error `c6d25fe37dac77b0f4b76ccb36ff047d9e7cef449c10b63de5a45a44ee8c137e`, exit status `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865`). No claim uses it.

**Second attempt (green).** At `17ef6668`, `controls.out` ends "failed controls: none" and "AMEND-4 controls green: True", with 707.5 s CPU for the controls process and its reaped children.

| Control | Reading |
|-|-|
| AMEND-3 controls rerun | green; equal to `amend3/controls.out` in all 128 lines except the CPU line; 588.6 s |
| K-frozen | the 20 `amend3/` and `comp/` files equal those at `1d13006a`; K-replay of the 68 label stages equal; the budget constants equal §D6 |
| K-mem (a)–(c) | guard, memory cap and worker death read as specified, with isolation, file sizes, replacement handshake and next task as specified. (a): guard sum $3.29\times10^9>M_{\rm task}=2.616\times10^9$, `VmPeak` − $B$ = 64.0 MiB. (b): exit status 72. (c): SIGABRT at task `VmSize` 2,625 MiB, CPU charged 1.02 s |
| K-mem (d)–(g) | (d) foreign SIGKILL: S-res; (e) exit 3 at low `VmSize`: S-sys; (f) injected `MemAvailable` 0.5 GiB: S-res; (g) SIGSEGV at low task `VmSize` after a large task: S-sys |
| K-bypass | guard comparison removed: K-mem fails, (a) does not read guard; `setrlimit` skipped: K-mem fails at the handshake |

Per-instance controls recorded no failure on any task. The replay accepts all 104 LP and 534 exponent certificates written in this run and rejects none (`replay.out`).

## 2. Run, coverage and CPU

The run ended without a whole-run stop: stage 4 reached its cap; stage 5 finished. There were no worker deaths, memory-cap records or isolation events (`events` empty in both stages). The largest task `VmSize` recorded was 881 MiB, against $C_w$ = 3,072 MiB.

**Stage 4 (the AMEND-4 queue, 347 candidates from index 198 of `order4.json`).** 281 done, 4 stopped at the cap, 62 not run; all 66 stopped or not run are R1.

| Stratum | LP `simplex-embeddable` | `nonclassical` | CPU limit | resource-limited (guard) | stopped | not run |
|-|-|-|-|-|-|-|
| R1 (279) | 73 | 0 | 112 | 28 | 4 | 62 |
| R4/E (68) | 31 | 0 | 33 | 4 | 0 | 0 |

The killed AMEND-3 candidate `R1b 103 C3 q=2 X k=2` reads `resource-limited (guard)`, guard sum $8.72\times10^{11}$ against $M_{\rm task}=2.62\times10^9$ ($d=11$, $n_X=n_W=7776$). All 32 guard readings have sums from $4.7\times10^9$ to $8.7\times10^{11}$. A guard reading is made before any large allocation, so it does not confirm the cause of the AMEND-3 stop, which stays probable and unconfirmed (`RESULT-AMEND3.md` §4).

**Coverage per stage and family, AMEND-3 and AMEND-4 records together** (`summary.out`; 566 `mixing` instances: the 548 candidates and the 18 preserved simplex-embeddable instances).

| Family | `mixing` | Stage 4 decided | Stage 4 undecided: CPU limit | resource-limited | stopped | Stage 5 test completed | Stage 5 CPU limit | Stage 5 head decided |
|-|-|-|-|-|-|-|-|-|
| R1 | 382 | 144 | 206 | 28 | 4 | 368 | 14 | 0 |
| R2 | 0 | – | – | – | – | – | – | – |
| R3 | 8 | 8 | 0 | 0 | 0 | 8 | 0 | 0 |
| R4/X | 20 | 9 | 11 | 0 | 0 | 20 | 0 | 0 |
| R4/E | 156 | 119 | 33 | 4 | 0 | 156 | 0 | 6 |
| Total | 566 | 280 | 250 | 32 | 4 | 552 | 14 | 6 |

- R1's 206 CPU-limit readings are 112 from this run, 32 from AMEND-3 and 62 preserved candidates not reached again, which keep their AMEND-2 reading at the 60 s limit (§D5).
- "Stage 5 test completed" counts the 534 stage-5 tasks that ended `done` and the 18 preserved AMEND-2 readings. On 546 of these 552 the head is `undecided` by the routine category (§3); 6 have a decided head.
- The 20 R2 instances undecided at stage 1 remain undecided (AMEND-3 §3).

**CPU.**

| Item | CPU |
|-|-|
| AMEND-3 run (`CPU_BEFORE`) | 7,882 s |
| Failed first controls attempt (charged) | 600 s |
| AMEND-4 controls | 707.5 s |
| Stage 4 | 11,000 s of 11,000 s: R1 8,817, R4/E 2,181, worker start 2 |
| Stage 5 | 4,181 s of 18,618 s: R1 3,832, R3 2, R4/X 128, R4/E 218, worker start 2 |
| Summary, replay | 3.4 s, 322.8 s |
| Scheduler (parent) | 10 s |
| Run total | 24,707 s of 39,600 s |

Stage 5 received no carry from stage 4, which ended at its cap (§D6).

## 3. Is $p=2$ distinguished from the other tested exponents?

Not shown on any evaluated instance. On 6, $p=2$ is excluded together with every other tested exponent; on 546, $p=2$ is undecided while $(\mathbb R,3)$ and $(\mathbb R,4)$ are excluded; on 14 there is no exponent reading. The record shows $p=2$ compatible on no instance.

**The exponent readings** (the five tested pairs $(\mathbb F,p)$ are $(\mathbb R,2)$, $(\mathbb R,3)$, $(\mathbb R,4)$, $(\mathbb C,2)$, $(\mathbb C,4)$; 552 instances with a completed test):

| $(\mathbb R,2)$ and $(\mathbb C,2)$ | $(\mathbb C,4)$ | $(\mathbb R,3)$, $(\mathbb R,4)$ | Head | Instances |
|-|-|-|-|-|
| no, no | no | no, no | `non-Born rule` | 6 |
| undecided, undecided | no | no, no | undecided (routine) | 22 |
| undecided, undecided | undecided | no, no | undecided (routine) | 524 |

No pair reads `yes` on any instance, so K-generic did not run on any instance.

**Compatibility** (a certified $p=2$ representation over $\mathbb R$ or $\mathbb C$): 0 instances.
- $p=2$ is excluded over both fields on 6 instances: R4 rules 2, 24 and 74 on $C_4$, carrier $E$, each at two three-site preparation sets; each has $\dim Q=3$ and 4 extreme rays and is simplex-embeddable. Every tested exponent is excluded on these 6.
- $p=2$ is undecided on 546. For a pair that no exclusion rule excludes, the frozen procedure reads `yes` or `no` only through the A2.3 routine, whose domain is $p=2$, $\dim Q=3$ and at least five extreme rays, or through a closed-form certificate, which only the controls supply (AMEND-1 A2.3). None of the 566 `mixing` instances lies in the routine's domain: the 28 with $\dim Q=3$ have 4 extreme rays, and all others have $\dim Q\ge4$. These 546 readings are therefore undecided by the scope of the decision procedure, not by a resource limit.
- 14 R1 instances reached the 60 s limit in stage 5 and have no exponent reading.

**Selection within the tested grid** (head `Born-type candidate`): 0 instances. There is no family, record class or fragment on which $p=2$ is selected among $p\in\{2,3,4\}$, $\mathbb F\in\{\mathbb R,\mathbb C\}$.

**Physical derivation:** no output of this unit bears on it (§D8).

$(\mathbb R,3)$ and $(\mathbb R,4)$ are excluded on all 552 completed tests, and $(\mathbb C,4)$ on 28. On the 534 stage-5 certificates (`certs.jsonl.gz`, which names the rule for each pair): $(\mathbb R,3)$ is excluded by L-ind, on 28 instances by the dimension count at $\dim Q=3$ and on 506 by an exhibited set of 4 rays of rank 3; $(\mathbb R,4)$ by L-d3 on the 28 with $\dim Q=3$ and by L-ind on 506 (20 by the dimension count at $\dim Q=4$, 486 by an exhibited set of 5 rays of rank 4); $(\mathbb C,4)$ by L-d3 on the 28 with $\dim Q=3$. The other 18 are AMEND-2 readings, certified there. L-eff excludes only $p=2$, on 6 instances. These exclusions concern PLAN §6's representation class at the named $(\mathbb F,p)$ (for $p=3$, with AMEND-1 A3's convention), and use only the extreme rays: they show that no linear isomorphism of $Q$ carries the extreme rays to $p$-th power images, whatever $B$ and the effects. They do not concern the dynamics or the measurements. The corresponding test cannot fire at $p=2$, or at $(\mathbb C,4)$ when $\dim Q\ge4$, since three extreme rays of a pointed cone are always linearly independent. The contrast between excluded $p\in\{3,4\}$ and undecided $p=2$ therefore reflects how far the rules reach, not evidence for $p=2$. Exclusion of the alternatives with $p=2$ undecided is not a selection of $p=2$: selection requires a certified $p=2$ representation and a K-generic reading `non-generic`, and neither exists on any instance.

## 4. Nonclassicality among the candidates, and what distinguishes the nonclassical ones

**Prevalence over the decided instances.** Stage 4 decided 280 of the 566 `mixing` instances (262 of the 548 candidates and the 18 preserved).

| Family | Decided | `nonclassical` | `simplex-embeddable` | Undecided (CPU limit, resource-limited, stopped) |
|-|-|-|-|-|
| R1 | 144 | 0 | 144 | 238 |
| R3 | 8 | 0 | 8 | 0 |
| R4/X | 9 | 0 | 9 | 11 |
| R4/E | 119 | 14 | 105 | 37 |
| Total | 280 | 14 | 266 | 286 |

All 14 `nonclassical` readings are from AMEND-3; this run's 104 new LP readings are all `simplex-embeddable`. The 14 comprise 6 distinct (rays, effects) fragments (`RESULT-AMEND3.md` §3). Proportions are descriptive over the decided instances only. The undecided instances are concentrated at larger sizes: R1 with $\dim Q$ from 9 to 20, R4 with $\dim Q$ from 10 to 28. Every decided instance with $\dim Q\ge5$ is simplex-embeddable, and this says nothing about the undecided ones.

**Features shared by all 14 `nonclassical` instances.**
- Family R4 (elementary rules), graph $C_4$, carrier $E$ (the eventual image).
- ECA rules 2, 24, 34, 56, 74, 130 and 152, each at exactly two preparation sets.
- Preparation: the site coordinates of two adjacent sites containing site 0, $(3,0)$ or $(0,1)$ (mirror images about site 0), with record function `sum`.
- $\dim Q=4$, 8 extreme rays, $\dim M=4$, 2 preparation signatures.
- Record classes (signed, pt, prep) = (F, F, F); $A$ invertible on $Q$; direct; G1 condition false. Every decided `mixing` instance shares the record classes, invertibility and G1 false; the sum is direct on all decided R3 and R4 instances and on 10 of the 144 decided R1 instances.

**What separates them from the simplex-embeddable instances, on the decided instances.**
- No nonclassical reading occurs in R1, R3 or R4/X, on carrier $X$, or on $C_5$ (R4/E on $C_5$: 50 decided, all simplex-embeddable).
- Within R4/E on $C_4$ (69 decided), all 14 nonclassical instances have the two-adjacent-site `sum` preparation. Of the 34 decided instances with that preparation, 14 are nonclassical and 20 simplex-embeddable (rules 3, 27, 30, 35, 58, 62, 162, 168, 172 and 184).
- Size narrows it further: of those 34, the 16 with $\dim Q=4$ and 8 rays are the 14 nonclassical instances and rule 172 at its two preparation sets of that kind, which are simplex-embeddable.
- Rules 2, 24, 74, 130 and 152 are simplex-embeddable at their three-site `eq` preparation sets ($\dim Q=3$, 4 rays). Rules 34 and 56 have no other `mixing` instance on $C_4$, carrier $E$.

So, on the decided instances, no conjunction of the recorded features other than the rule's identity (family, graph, carrier, preparation set, record function, $\dim Q$, number of rays, record classes, invertibility, directness) separates the nonclassical instances from the simplex-embeddable ones: rule 172 shares all of them, and also the number of effects and the generator counts of both dual cones, and is simplex-embeddable. On these instances neither the rule nor the preparation set alone determines the reading: rule 172 is simplex-embeddable at the same preparations, and rules 2, 24, 74, 130 and 152 are simplex-embeddable at their three-site `eq` preparations. The separating property is one of the fragment's geometry and is not among the recorded features. The 14 R4/E instances on $C_5$ with the analogous two-adjacent-site `sum` preparation are LP-undecided at the CPU limit, and no reading is assigned to them. Identifying a separating mathematical condition would not by itself explain its physical origin, and none is identified here.

## 5. Classicality against the exponent stage

LP outcome against stage-5 outcome, over the 566 `mixing` instances:

| Stage-4 LP outcome | `non-Born rule` | Undecided, test completed (routine) | Undecided, CPU limit | Total |
|-|-|-|-|-|
| `simplex-embeddable` | 6 | 260 | 0 | 266 |
| `nonclassical` | 0 | 14 | 0 | 14 |
| Undecided (CPU limit or resource-limited) | 0 | 268 | 14 | 282 |
| Stopped | 0 | 4 | 0 | 4 |
| Total | 6 | 546 | 14 | 566 |

- 272 candidates have a completed Born-exponent test and an undecided or stopped LP classification: R1 224 (192 CPU limit, 28 resource-limited, 4 stopped), R4/X 11, R4/E 37. All 272 have stage-5 head `undecided` (routine). They are kept separate from the decided instances and are not assigned an LP reading.
- The only decided stage-5 heads (6, `non-Born rule`) are on simplex-embeddable instances. The 14 nonclassical instances all have head `undecided`.
- No instance has both a decided LP reading and a decided head other than those 6. No relation between nonclassicality and exponent selection is drawn.

**Features shared by the candidates that pass.** No candidate passes the exponent test: none reads $p=2$ compatible or `Born-type candidate`, so there are no shared features to report. The features shared by the 14 that read `nonclassical` are in §4.

## 6. Native mechanism or mathematical compatibility

The results identify neither. Mathematical compatibility with the Born rule is not shown on any instance (no certified $p=2$ representation), and no mechanism is identified.

The negative is a negative of decidability on 546 instances, and of exclusion on 6.
- What is missing first is mathematical: a decided $p=2$ reading on the 546 instances outside the A2.3 domain, by a decision procedure or certificate for $\dim Q\ge4$ or for $\dim Q=3$ with 4 rays, which the frozen plan does not contain.
- If such a reading were `yes`, selection within the grid would further need exclusion of $(\mathbb C,4)$ where it is undecided and a K-generic reading `non-generic`.
- A Born-type reading would bear on H0 or W6 only conditionally on Main §3.1's open conditions (PLAN §6 Reach). Those are the physical conditions any positive reading would still depend on. This run reaches none of them, and it identifies no physical condition whose absence explains the negative.
- For the 6 instances where $p=2$ is excluded, the exclusion is a property of that fragment's rays and effects under the frozen rules ($\dim Q=3$, 4 rays). In PLAN §6 Reach's sense it is a finding about the effective rule of those R4 fragments (a rule family that departs from posits (xi) and (xiii), PLAN §3), and it closes $p=2$ representability, within PLAN §6's class, for those 6 fragments only. The exclusion holds for every fragment with $\dim Q=3$, at least 4 rays, and an effect vanishing on two rays and not on all.

## 7. Established, negative and undecided

None of these is established in the §A.46 sense; this classifies the readings by their certificate status.

- **Certified readings.**
  - Stage 4: 266 `simplex-embeddable` (LP decomposition accepted by the checker; "LP feasible implies a simplex embedding" kernel-checked as `simplexEmb_of_lp`) and 14 `nonclassical` (Farkas vector for the generator LP accepted, with both generator lists independently re-enumerated; the step "a simplex embedding implies the generator LP is feasible" expands each factor in the generators of its pointed cone, by the cited Minkowski–Weyl theorem, and is paper-level, `RESULT-AMEND3.md` §2, AMEND-4 §D2 item 3).
  - Stage 5: 534 exponent certificates accepted on replay, and 18 preserved AMEND-2 readings. The certificates verify, exactly, the hypotheses of the exclusion rules: an exhibited linearly dependent set of rays, $\dim Q=3$ with at least 4 rays, or an effect vanishing on two rays. The step from those hypotheses to non-representability is the paper-level lemmas L-ind, L-d3 and L-eff (`RESULT.md` §3), which are not kernel-checked except for L-eff's core, `psd_eq_zero_of_span`.
- **Negative readings, on the stated instances only.** $p=2$ excluded over $\mathbb R$ and $\mathbb C$ on 6 instances (`non-Born rule`). $(\mathbb R,3)$ and $(\mathbb R,4)$ excluded on 552, by the ray configuration alone (§3). $(\mathbb C,4)$ excluded on 28. No `Born-type candidate` on any instance with a completed test; this is the absence of a positive reading, not an exclusion, on the 546 undecided ones.
- **Undecided, kept as undecided.**
  - Stage 4: 282 (250 CPU limit, 32 resource-limited) and 4 stopped.
  - Stage 5: 546 by the routine's scope and 14 at the CPU limit.
  - Stage 1: 20 R2 instances.
  - None of these is assigned a reading or extrapolated to.
- **Not re-checked by the independent review of this record.** The 18 preserved AMEND-2 exponent readings rest on AMEND-2's certificates alone. Closure of the effect lists under $A$, and the permutation of the rays by $A$, were re-checked on the fragments with $\dim Q\le4$ only, not on those with $\dim Q\ge5$.

## 8. Verdict (generated over green controls; coverage-qualified)

The verdict condition of §D8 holds: the AMEND-4 controls are green, and the run has no whole-run stop. The stages ended with stage 4 at its cap and stage 5 finished (Q3 ruling: a coverage-qualified verdict over green controls). The frozen code's generated text, from `summary.out`:

> Unit verdict (B6 precedence over the completed instances): native mixing / nonclassical; 306 instances undecided, stopped or not run at a stage the label depends on: labels above the stated one are not excluded

> Representability readings at p = 2 are not read as quantum nonclassicality or as physical selection of the Born rule (Q4 ruling); a Born-type candidate is selection within the tested grid only, not a physical derivation (AMEND-4 D8).

Per family, `Born-type candidate` reads "unresolved": R1 382, R2 20, R3 8, R4/X 20 and R4/E 150 undecided. `nonclassical exists in R4/E` (witness `R4 2 C4 q=2 E k=3`). "nonclassical not found within the investigated subset of R1". "no nonclassical in R3". "nonclassical in R4/X: unresolved (11 undecided)". The per-family representability clause reads, for R4/E: "p=2 compatible 0; Born-type candidate (selection within the tested p in {2,3,4}, F in {R,C}) 0; exponent-other 0; non-Born rule 6; represents 0; undecided 150 (routine 150, CPU limit 0, resource-limited 0); not run or stopped 0. No reading bears on physical derivation of the Born rule". The other families read 0 in every class except undecided.

The 306 are the 20 stage-1 undecided, the 282 stage-4 undecided and the 4 stopped. The "routine" undecided count of the generated text includes the 546 instances outside the A2.3 domain (§3).

## 9. Memory limits and the host

- Caps as approved (Q2): $C_w$ = 3.0 GiB per worker, $C_p$ = 1.5 GiB for the parent; aggregate $4C_w+C_p$ = 13,824 MiB. Measured worker baseline $B\approx321$ MiB, $M_{\rm task}=C_w-B-256\ {\rm MiB}\approx2.62\times10^9$ B. Launch `MemAvailable` 15,633 MiB, above the 14.5 GiB minimum.
- The process's memory cgroup (v1) limit is 14,338,433,024 B (13.35 GiB), below the 13.5 GiB aggregate of the caps. If the aggregate had reached that limit, the kernel would have killed a process with SIGKILL, which the scheduler reads as an S-res stop, making no reading. This was not a blocker (coordinating session), and no such event occurred.

## 10. Support off `main` (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record on this branch (`PLAN.md`, AMEND-1 to AMEND-4, `RESULT*.md`, `amend2/`, `amend3/`, `comp/`, `lean/`) at `17ef6668` and this record's commit | preserved readings, frozen order, code, controls, merged state | support off `main`: in this record's history, lands with it |
| L-ind, L-d3, L-eff (`RESULT.md` §3; first-run text at `43452c9b`) | every stage-5 exclusion | paper-level links in this record's history; lands with it |
| Minkowski–Weyl theorem | the 14 `nonclassical` readings (§7) | external mathematics, cited; paper-level |
| SciPy 1.18.1, numpy 2.5.3 | floating-point proposals only, never a reading | external software |
| Python `resource`, Linux `/proc` and cgroup files | caps, death accounting, host figures | external software and operating-system interfaces |
| Output of the failed first controls attempt (§1) | none | provenance; not used by any claim |
| #914 comments 7505525625, 7507079897, 7507259010, 7507932176, 7508263414, 7508781512; the review of `80fe5f7e` | approval, rulings, correction, reporting directions; the `daemon=True` finding | provenance |

## 11. Recipe

From the record directory at this record's commit, with Python 3.13, SciPy 1.18.1 and numpy 2.5.3:

```sh
python3 comp/amend4.py controls OUT     # OUT/controls.out ends "AMEND-4 controls green: True"
python3 comp/amend4.py summary amend4   # regenerates amend4/summary.out from amend3/ and amend4/
python3 comp/amend4.py replay amend4    # 104 LP and 534 exponent certificates accepted, 0 rejected
```

The tables of §3–§5 are read from the same merged state, by this script run from the record directory:

```python
import sys; sys.path.insert(0, 'comp')
from collections import Counter
import amend4 as A4
A4._load()
S = A4.merged_state('amend4')[0]
mx = [e for e in S.values() if e['l1'] == 'mixing']
lp = lambda e: e['sub'] + (' (%s)' % e['sub_u'] if e['sub_u'] else '')
s5 = lambda e: e['head'] + (' (%s)' % e['head_u'] if e['head_u'] else '')
size = lambda e: (e['rec'].get('dimQ'), e['rec'].get('n_rays'))
for k, v in sorted(Counter((e['fam'], lp(e), s5(e)) for e in mx).items()): print('A', k, v)
for k, v in sorted(Counter((e['fam'], lp(e)) + size(e) for e in mx).items(), key=str): print('B', k, v)
for k, v in sorted(Counter((e['fam'], lp(e), e['key'][2], str(e['meta'])) for e in mx if e['fam'].startswith('R4')).items(), key=str): print('C', k, v)
for k, v in sorted(Counter(tuple(sorted((e['exponent'] or {}).items())) for e in mx).items(), key=str): print('D', k, v)
print('E routine domain (dimQ 3, n_rays >= 5):', sum(1 for e in mx if size(e)[0] == 3 and size(e)[1] >= 5))
```

It prints the LP-by-stage-5 cross-tabulation (A), the sizes by LP outcome (B), the R4 preparation kinds by LP outcome (C), the exponent patterns (D) and the count in the routine's domain, 0 (E). `controls.out` and `summary.out` are deterministic apart from the CPU lines. The stage run (`python3 comp/amend4.py run OUT CONTROLS_CPU`) depends on CPU timing for which tasks complete before a cap, so the stored records and certificates are the replay object.
