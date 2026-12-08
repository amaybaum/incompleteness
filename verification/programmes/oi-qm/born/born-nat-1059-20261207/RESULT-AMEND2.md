# BORN-NAT: result under AMEND-2 (stopped at the total CPU limit)

**Standing.** This is the execution of `PLAN.md` in this directory, as amended by `amendments/AMEND-1.md` and `amendments/AMEND-2.md` (frozen as recorded at #1059 comment 7491322865). The halted record `RESULT.md` is unchanged.
- Branch `research/born-nat-1059-20261207`. Code frozen at `0bb5a04fbc0f9b094365a66333f4e603e2ea483b` before any control or grid instance ran; the controls ran at that code (`c14ff612`).
- `main` baseline `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.
- Not merged. Model-written; no independent result review has been made. Nothing here is established (§A.46 items 1 and 7).
- No premise is adopted. No manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** AMEND-2 B13 ruling 7 (#914 comment 7489559802, `amaybaum`, 2026-12-07T16:59:02Z): "Approve with these rulings incorporated." The run was made by the WP-2 writer under that record.

**Stop.** The run reached the total CPU limit of B13 item 3 ("reaching it is a stop that publishes partial state") after 3,485 of the 13,136 grid instances. Every control of the plan, AMEND-1 and B4 is green, and every instance control over the written instances is green, but the grid is incomplete. The frozen code therefore generates no verdict line, and none is stated here. The `RecMono⁺pt` and `RecMono⁺prep` columns were not computed for any grid instance (§3). Continuing needs a recorded owner decision.

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q3. The run decides neither of the unit's questions. It supplies kernel results on the signed and non-negative record classes (§4), and a measurement of where the grid's CPU goes (§7).

## Files

All under `amend2/` except the Lean files.

| File | Content |
|-|-|
| `controls.out` | output of `run.py controls amend2/nonnative.jsonl` |
| `nonnative.jsonl` | the eight non-native K-red instances the controls run (reported, not controls) |
| `grid.jsonl` | one record per written grid instance (pass 1), in completion order |
| `grid.out` | the grid run's progress and stop lines |
| `summary.out` | output of `run.py summary amend2/grid.jsonl amend2/nonnative.jsonl` |
| `table.out` | output of `run.py table amend2/grid.jsonl`, one sorted line per instance |
| `lean/BornNat.lean`, `lean/BornNat.out` | kernel file (898 lines) and its compiler output |

## 1. Controls

All green at the frozen code (`controls.out`, last lines: "failed controls: none", "controls green: True").

| Control | Reading |
|-|-|
| K-reach square (A2.1 as amended by B3) | `mixing`, `nonclassical` by the LP, exponent sets $\emptyset$ over $\mathbb R$ and $\mathbb C$, head `non-Born rule`; all four stages completed |
| K-reach native monomial; K-red N1, N2 (C4 and $K_{1,3}$) | as expected |
| K-hand (i)–(iv), routine controls K5-int, K5-facet, K5-sharp | as expected |
| K-generic non-vacuity (square draws; K5-int) | non-vacuous |
| B4 decompositions of L4 and L6 | verified by the checker before the LP controls |
| L1 coordinates and the preregistered Farkas matrix $Y$ | verified by the checker; the run returns the same $Y$ |
| L1 square, L2 hexagon, L3 noisy hexagon ($\eta=33/100$) | `nonclassical`, checker accepts each Farkas certificate |
| L4 noisy hexagon ($\eta=1/3$), L5 triangle, L6 noisy square ($\eta=1/2$) | `simplex-embeddable`, checker accepts each decomposition |
| L7 | precondition failure `non-spanning`, confirmed by the checker; no LP run |
| L8 | precondition failure `not complement-closed`, confirmed by the checker; no LP run |

Instance controls over the 3,485 written instances (`summary.out`): no control failure; no instance with the G1 condition true and a non-monomial label; no K-exhaust failure, K-exact rank mismatch or effect-closure mismatch. The classification control of B13 item 5 applies to 268 instances ($N=0$ in $k^X$ and injective restriction, decided exactly); all 268 read `monomial`, so it has no failure.

## 2. Grid measurements (partial; no verdict)

The grid is processed in the order of `run.py all_instances()`. Written: R1a 806 of 806, R1b 2,679 of 2,804. No R2, R3 or R4 instance ran (9,651 instances).

| Family | n | uninformative | monomial | mixing | undecided (record) | undecided at label | undecided at LP | at exponent | at K-generic |
|-|-|-|-|-|-|-|-|-|-|
| R1a | 806 | 252 | 536 | 18 | 0 | 0 | 18 | 0 | 0 |
| R1b | 2,679 | 380 | 1,962 | 302 | 35 | 35 | 284 | 0 | 0 |
| R1 total | 3,485 | 632 | 2,498 | 320 | 35 | 35 | 302 | 0 | 0 |

Every undecided reading is the 60 s CPU limit (`grid.jsonl` field `why`); no resource guard was reached. No instance reads `classical-noisy` or `stochastic`; `stochastic` is excluded for R1 by G4, since the rule is a bijection.

`mixing` sub-labels by the exact LP: 18 `simplex-embeddable` (all R1b), 0 `nonclassical`, 302 undecided at the LP stage. The 18 `simplex-embeddable` instances completed every stage; their exponent analysis returns `no` for $\mathbb R$ at $p=3,4$ and `undecided` (the routine's own reading, not the CPU limit) for the other fields and exponents, so their head reads `undecided`. On fixed-rest cylinders (one free site) all 569 instances read `monomial`.

Among the written instances, 300 (all R1b) read `monomial` while the G1 condition fails. G1 is not contradicted (it gives the converse direction); these are grid instances of the phenomenon of the kernel theorem `g2_bij_counter`.

K-reach records for R1 (`summary.out`): `uninformative`, `monomial`, `mixing` and `simplex-embeddable` are reached (witness instances listed there); `stochastic` is unreachable by G4; `classical-noisy`, `nonclassical` and every head other than `undecided` remain reach-undetermined. R2–R4 have no record.

Under the precedence of B6 the native `mixing` instances with an undecided sub-label would place any verdict at "native mixing; sub-label undetermined for N instances", but the precedence applies to the complete grid, and the frozen code renders no verdict on an incomplete one.

## 3. Signed and non-negative record classes on the grid

The signed `RecMono` column is decided wherever the label stage completed: true on 2,498 instances (all `monomial`), false on 952, undecided on 35.

The `RecMono⁺pt` and `RecMono⁺prep` columns were not computed for any grid instance. The frozen code computes them in a second pass, after the label stages of every instance (B7: "computed after every label stage of the instance has completed"); the total limit was reached in the first pass. Both columns read undecided on all 3,485 instances, and no per-family comparison of the three classifications can be tabulated from the grid. §4 gives the kernel results that separate them.

## 4. P1–P5 (kernel)

All in `lean/BornNat.lean`, lines 660–898; `#print axioms` for each is `[propext, Classical.choice, Quot.sound]` (`lean/BornNat.out`). No `sorry`, `admit`, `native_decide` or new axiom.

Definitions. `RecMonoSet ρ V C` states $V\le\big(\bigsqcup_{\lambda}\operatorname{span}(C\cap\mathrm{Conc}(\lambda))\big)\sqcup N_X$. `RecMonoPt` takes $C=\{v\in V: v\ge0\}$, the pointwise definition of B13 item 4. `RecMonoPrep ρ V T P` takes $C$ the cone generated by $\{T^t\mu:\mu\in P,\ t\ge0\}$, the preparation-mixture definition. The signed `RecMono` is unchanged.

| Question | `RecMono⁺pt` | `RecMono⁺prep` |
|-|-|-|
| P1: implies `RecMono` | proved, any field (`recMonoSet_recMono`, with $C\subseteq V$) | proved over an ordered field when $P\subseteq V$, $P\ge0$, $V$ is $T$-invariant and $T$ preserves non-negativity, via `recMonoPrep_pt` (prep ⟹ pt) and P1 for pt |
| P2: a non-negative vector of $\mathrm{Conc}(\lambda)$ vanishes off the atom $E_\lambda$ | proved (`conc_nonneg_eq_zero`), ordered field | covered by the same theorem (the orbit cone consists of non-negative vectors) |
| P3: for a bijection, probability preparations and invariant $V$, does it imply `Cond`? | refuted (`p3_counter`) | refuted (`p3_counter`) |
| P4: does `Cond` imply it? | refuted (`p4_counter`) | refuted (`p4_counter`) |
| P5: is `g2_bij_counter`'s $V$ in the class? | no (`p5_pt`) | no (`p5_prep`) |

The witnesses, over $\mathbb Q$ on $X=\mathrm{Fin}\,4$:
- `p3_counter`: the swap bijection and readout of `g2_bij_counter`; $V$ spanned by $\delta_0$, $\delta_1$ and $\tfrac12(\delta_2+\delta_3)$, the three preparations. $V$ is invariant, both non-negative classes hold, and `Cond` fails.
- `p4_counter`: the identity update with readout $(0,0,1,1)$; preparations $\tfrac12(\delta_0+\delta_2)$ and $\delta_3$. `Cond` holds, and both non-negative classes fail.

Consequences, each a direct combination of kernel theorems:
- The three classes are distinct. On `g2_bij_counter`'s $V$, `RecMono` holds and both non-negative classes fail (`g2_bij_counter`, `p5_pt`, `p5_prep`). On `p4_counter`'s $V$, `Cond` holds, so `RecMono` holds by G1, and both non-negative classes fail.
- Neither P3 nor P4 admits a universal positive answer on the stated hypotheses, so no equivalence between `Cond` and either non-negative class is available in either direction (§A.34).
- The kernel does not separate `RecMono⁺pt` from `RecMono⁺prep`: prep ⟹ pt is proved, and no instance with pt true and prep false is in the kernel. The column code would decide this per instance (§3), but it did not run.

Support levels. These are mathematical results about the stated definitions. The physical reading of either non-negative notion (pointwise non-negative vectors, or mixtures of physically available preparations) is the motivation stated in B7 and B13; no result here supports one notion as the physically intended one, and no empirical support is involved. No physical claim is drawn from any label.

## 5. Deviations and interpretation choices

1. **CPU accounting.** The 6 h limit was read as covering this run: controls, grid, columns, summary and Lean compiles. The frozen code keeps 900 s of the limit back from the grid's share for the summary and the Lean compiles (`RESERVE`); the grid's share was $21{,}600-115-900=20{,}585$ s, and the stop fired when the reported task CPU reached 20,618 s. The total for the run is about 20,940 s (5.82 h), below 6 h; the stop is the 6 h limit as the frozen code implements it. Development tests of the code before the freeze (about 15 min of CPU, off-grid inputs only) are not counted.
2. **Two-pass order.** The frozen code runs the staged pipeline of every instance first and the `RecMono⁺` columns second, so that the label stages are not displaced by the investigation item. A consequence is that no column was computed when the limit fell in the first pass. Computing the columns per instance would have produced columns for the written instances and fewer written instances.
3. **Lean appendix after the freeze.** The Lean appendix was compiled into `lean/BornNat.lean` after the code freeze. It is not run code and does not affect any control or instance; lint warnings were removed (`omit` for unused section variables, one unused `ring`, one linter option) without changing any statement.
4. **Column code.** `natcore.recmono_plus` decides the pointwise column by a basis computed modulo $2^{31}-1$ and lifted to rationals, then verified exactly (membership in $V$ and an exact LP per atom), with an exact rational fallback. Before the freeze it agreed with the exact route on 119 off-grid instances. It did not run on the grid.
5. **Summary wording.** `summary.out` prints "instance controls green: True" (no instance control failed) and, at its end, "controls green (instances): False", which is the code's flag for "no failure and grid complete". The two lines measure different things; no instance control failed.

No other deviation. No code change was made after the freeze commit.

## 6. Owner questions

1. **Total CPU.** 337 instances reached the 60 s per-instance limit and used 20,169 s, 98% of the grid's CPU; 302 of them are `mixing` instances undecided at the LP stage, and 35 are undecided at the label stage. At this rate the complete grid needs several times the 6 h limit. Which of the following is chosen: a higher total limit; a lower per-instance limit; a change to the LP's implementation (a code change under a new amendment); a reduced grid by a rule fixed before any outcome; or stopping the unit at this partial record?
2. **Columns on the written instances.** Should the `RecMono⁺pt` and `RecMono⁺prep` columns be computed for the 3,485 written instances under their separate 60 s limit, with their CPU counted against a stated limit? Before the freeze their cost was about 1 s per instance on off-grid inputs of the same families.
3. **Accounting.** Is the reading of §5 item 1 (the 6 h limit covers this run, with 900 s kept back from the grid) the intended one?

## 7. Resources

| Item | CPU |
|-|-|
| Controls | 115 s (wall 1 min 56 s) |
| Grid pass 1, 3,485 instances, 4 workers | 20,722 s user and system (wall 1 h 51 min); reported task CPU 20,618 s |
| of which 337 instances at the 60 s limit | 20,169 s |
| Grid pass 2 (columns) | not reached |
| Lean compiles after the freeze (4) | about 102 s |
| Summary and table | 2.3 s |
| Total for the run | about 20,940 s (5.82 h) |

Peak resident memory: 103 MB (controls), 94 MB (largest grid process). Free disk on the work filesystem stayed above 1.1 GB.

## 8. Support off `main` (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record on this branch (`PLAN.md`, AMEND-1, AMEND-2, `RESULT.md`, `comp/`, `lean/`) | the plan, amendments and code this run executes; G1, `g2_bij_counter` | support off `main`: in this record's history, lands with it |
| BORN-PHYS `644b914f` and its ancestors | K-red dynamics and the $(3,2)$ model imported by `run.py` | support off `main`: this record lands only with or after it |
| BORN-MIX `RESULT.md` §4 | K-hand (iii) B-b1 | as in the plan |
| Main §3.1 and the posit ledger on `main` (`3bc7a926`) | A3, A5 | support on `main` |
| Mazurek et al., Nat. Commun. 7, 11780 (2016) | L2, L3 expectations | external literature |
| #914 comments 7489559802, 7488014461, 7463668990; #1059 comments 7491322865, 7489563344 | authorization, rulings, Goal link, freeze record | provenance |

## 9. Recipe and digests

From the repository root at this record's commit, with the toolchain `leanprover/lean4:v4.33.0`, a built Mathlib (as in `verification/lean-mathlib`) and Python 3 (run with 3.13; numpy used by the column code):

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
cd ../programmes/oi-qm/born/born-nat-1059-20261207/lean
LEAN_PATH="$LP" lean BornNat.lean | cmp - BornNat.out
cd ..
python3 comp/run.py controls nn.jsonl | cmp - amend2/controls.out
cmp nn.jsonl amend2/nonnative.jsonl
python3 comp/run.py summary amend2/grid.jsonl amend2/nonnative.jsonl | cmp - amend2/summary.out
python3 comp/run.py table amend2/grid.jsonl | cmp - amend2/table.out
```

Expected: each `cmp` prints nothing. The control run takes about 2 minutes. Rerunning the grid (`python3 comp/run.py grid OUT.jsonl 4 115`) reproduces the records of the instances it completes; which instances complete before the limit depends on CPU timing, as does each `task_cpu`.

SHA-256 (of the files at this record's commit):
- `PLAN.md` `b9b0d49237bad9d5c28d47ad4816d85b38aa87059eba983562f66c271fa3440b`
- `amendments/AMEND-1.md` `4a2145dedfdb34cb52b3f718676815438037052b12f1aa5ba390e786d09e36aa`
- `amendments/AMEND-2.md` `0924145854983a5a9dff0b4816a5ea3d9fb6c4a8242e904831db8f4e0fdd599f`
- `lean/BornNat.lean` `5a43cfd10eb05a031c8ef59031254eabaa6c70920c1b37511c6c5b1fda117d6a`
- `lean/BornNat.out` `e3d83d97e3f0860702a7e2249da59e0bf8eddfe38196c7a46b4d0dcc39fa2636`
- `comp/natcore.py` `9a557b1b3a1ec7d052fb17021243a901b23687b739024ec58c023b81c2259a00`
- `comp/frag.py` `29f0c72f1b72fa042ab06c54ae2840ba7205a1fcd177b652275894b45718c755`
- `comp/rules.py` `1e4f027f95d91717f7ae858c5c64803bcccfabfc24de53d36e7b128a2c85469d`
- `comp/run.py` `a26eda32adaba8ffa3a5886f1c7609e7625555ec8fb15605f64493444d887e38`
- `comp/check2.py` `d51a4c523b20e9507cd49bed23c67f487ad5d477145d34c1d96253b4aa25499a`
- `comp/natalg.py` `7c232752947086ead687597eb76b4d1f351e94b7f651d903f5623e66f8f35895`
- `amend2/controls.out` `234761024467d147376d10b30f6c8c8cb2f1e8ff3eaf92203264be3c1c45ddee`
- `amend2/nonnative.jsonl` `8c0246d961d96a7923a1d4f5b1bdb0705f2bc0f80c2e3c8414626e52c87aff0b`
- `amend2/grid.jsonl` `5ce7c0af914eb900c3eec3e8beeaff7a9cdfeb445d0f549a23422ae0e68f2756`
- `amend2/grid.out` `e734a539650ac13ac81f9ac2550ca35af8ab0c9b13612206e0d0423ff5f41748`
- `amend2/summary.out` `4466f8937b91422655115c7b4206a848ccc0e86d5451476fe27e72f6ca3db340`
- `amend2/table.out` `11eee83e8e8e592fa45bce822a3cca6b7be023dc3d148d8c970488e7d357e55c`
