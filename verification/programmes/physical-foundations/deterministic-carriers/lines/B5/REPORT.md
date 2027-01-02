# B5: settings made inside a closed deterministic world
Research draft, nothing adopted; one AI investigator. **Corrected after opponent review X1:** the chances of each setting must be fixed whatever all cells outside its own source hold. Merely using a fresh source isn't enough; S = 7/2 is possible then (`reviews/X1`, section 4 has the full wording). Tags [Lean] [proof] [finite] [numerical] [reading] [memory]. U universal, T typical, C construction, O open. S = CHSH value of the recorded data. "Past" of a record = the start cells that can influence it. "Paper proof" = not in Lean.

## 1. Answer
1. **For independent starts, S ≤ 2 is a theorem without the posit "settings independent of the hidden start"** [Lean, U]. Settings and answers may be made inside by any devices under any local law. The posit is replaced by one fact: each setting has a source of chance outside the other wing's past, and its chances are the same whatever all other cells hold.
2. **A global constraint cannot help more than a few runs** [Lean, U]. If the start is an independent start restricted to an event of chance 1/K, then a mean S near 2√2 in n runs needs about 0.0463·n bits of log₂K. One parity law gives 1 bit, about 21 runs in the whole history of the world. One conserved sum over 10⁸⁰ two-valued cells gives 133 bits, about 2,900 runs.
3. **Equilibrium does not help either**: the excess over 2 falls exponentially with the distance between the settings and what both wings read, above an explicit temperature [Lean for the bound; paper proof for the decay].
4. **What remains is built, not natural.** S = 4 is reached if *all* chance in both settings comes from the common past and the devices use this [finite, C], or if a condition on the future is aimed at the devices.
5. **These remaining mechanisms allow every table.** They reject neither the negative control nor the value 4, so they explain nothing.
I recommend: exclude for the classes below; do not pursue as a positive mechanism.

## 2. Setting of the theorems
**Law:** cells `V` (any number, also infinite), finitely many values each; next value of a cell = fixed function of finitely many cells. Reversible or not. No symmetry is needed.
**Independent start:** each cell has its own law and the cells are independent. A certainty counts as a law. So a laboratory whose cells are prepared independently is included, with chance in some cells. Usable runs that depend on the setting aren't (`reviews/X1`).
**Record:** any function of finitely many cells at some tick. Wing A has setting record a and answer q; wing B has b and r. S uses the averages in the runs with given (a, b). Runs without a laboratory are a further value of the setting.

## 3. Exclusion theorems
**T1. Disjoint pasts of the settings** [Lean `closed_bell`, U]. If the past of a does not meet the pasts of b and r, and the past of b does not meet the pasts of a and q, then |S| ≤ 2 for all four positions of the minus sign. The pasts of q and r may overlap without limit (source, common history).

**T2. One fresh source is enough** [Lean `closed_bell_fresh`, U]. All pasts may overlap. Suppose some cells U outside wing B's past give a a chance law that is the same whatever the other cells are; likewise some cells W outside wing A's past for b. Then |S| ≤ 2. Example: a is any function of the shared history, plus one fair cell of its own, mod 2.

**T3. A world of any age** [Lean `any_age_bell`, U]. Cells lie in a metric space; reach ρ per tick. If the state at some tick t₀ has independent cells, and the setting regions are farther from the other wing's records than influence travels after t₀, then |S| ≤ 2.
- Whatever happened before t₀ does not matter. In a finite world every reversible law keeps the uniform start at every tick [Lean `uniform_kept`]; laws made of block exchanges and shifts do so in infinite worlds too [proof]. There t₀ may be the moment of choice. So **a world in uniform equilibrium has S ≤ 2 for all wings out of reach, at every age.**

**T4. Budget** [Lean `Runs.budget`, `cond_le`, `Runs.ofCells`, U]. Let the true start law be ≤ K × an independent law. This holds with K = 1/chance for an independent start conditioned on *any* event, past or future. Consider n runs, one after another or side by side, with memory of all earlier runs. Each setting has a fresh source as in T2, with bias at most η, that earlier runs have not read. A run is "won" if the answers agree, except for the setting pair (1,1), where they must differ. Then for every X ≥ 1:
share of worlds with ≥ m wins ≤ K·(1+(X−1)(3/4+η+η²))ⁿ / Xᵐ.
- With η = 0 and the best X: K·2^(−n·D(w)), with D(w) = the information distance between chances w and 3/4.
- Lean instance: 85 % wins in 20N runs has share ≤ K·0.56^N.
- The exponent is sharp. Wins of the best local devices, conditioned on many wins, reach it [finite].

| Mean S | wins | bits per run |
|---|---|---|
| 2 | 75 % | 0 |
| 2.5 | 81.25 % | 0.0160 |
| 2√2 | 85.36 % | 0.0463 |
| 4 | 100 % | 0.4150 |

- T4 concerns the frequency in one world, not only an average over worlds. For any start law at information distance H from an independent one, mean S ≤ 2 + 4√(2 ln 2·H/n) [paper proof: chain rule and Pinsker's inequality].

**T5. Screen bound** [Lean `screen_bound`, U]. Let λ be the state of a screen such that, given λ, the two wings are independent. Then S ≤ 2 + Σ over the four setting pairs of Σ_λ |P(λ|x,y) − P(λ)|. No other property of the start is used.

**T6. Equilibrium** [paper proof, U in its class]. Start law exp(−energy) with energy terms of range R; let κ be the largest sum of single-neighbour influences on one cell, κ < 1. Let Z separate the wings and contain all cells that both read. Let the setting pasts have k cells in all, at distance D from Z, and let all four setting pairs have chance ≥ p. Then **S ≤ 2 + 4k·κ^⌈D/R⌉/p**.
- *Proof.* Independence given Z is the Markov property. Change the values on Z and couple the two laws cell by cell: the chance of a difference at a cell is at most κ times the largest one at its neighbours. This gives κ^⌈D/R⌉ per cell. Then T5.
- For a stationary law, distances are taken at any chosen tick, as in T3.
- For the energy of M+ (#2148 D3: unequal neighbour pairs of three kinds, six neighbours) one influence is ≤ tanh(1/2T). So the theorem holds for T > 2.97; the ordering is near 1.8. Between them decay is expected, not proved here.
- Checked exactly on a strip of five rows; the true decay is faster than κ^D. Two spins of a chain as settings, middle spin known (tanh β = 0.46): best S = 3.52, 2.82, 2.18, 2.008, 2.00002 at distances 1, 2, 4, 8, 16 [finite].
- **Long-range order:** the ordered phase is one shared value for the whole world. It is the same in all runs, so it is a constant in the observed frequencies. If each pure phase has decaying correlations, S ≤ 2 + small in each world [reading; the decay is an assumption].

## 4. Constraints
- **Parity (or any sum in a finite group), uniform otherwise** [proof]. Every set of cells that leaves one cell unread is exactly independent. So S ≤ 2 as soon as *one* cell is not read by the experiment. If all are read: S = 4 [finite].
- **Conserved total** [finite, exact]. 1,000 cells, half filled. The wings know the exact sum of all but m cells; best S: 4 for m ≤ 1, 2.30 for m = 100, 2.10 for m = 500, 2.006 if only one shared cell is known. A useful effect needs a device that reads nearly the whole world.
- **Local constraints, such as flux = enclosed charge** [proof]. For a uniform start on linear constraints, two regions are exactly independent unless some constraint combination lies in both together but does not split into one for each. A distant region shares one bit with A only if it *encloses* A completely and the charges between are certain or read. One free unread charge between them removes it [finite, 9×9]. Balls that do not enclose each other share nothing. T4 does not cover such constraints (K grows with volume).
- All of these vanish exactly if each setting also uses one cell that enters no constraint among the cells read.

## 5. How much dependence, and can it be generic?
| Shared part may depend on | least information for 2√2 |
|---|---|
| simple bound in the papers | 0.031 bits |
| both settings together | **0.0463** = per-run cost in T4 |
| each setting separately (settings independent given the shared part) | **0.080** [literature; one construction checked, optimality not proved here] |

- The least information in the second line equals the least information distance from the table to a local table [proof; checked for four tables]. This is why the number 0.046 known for the retrocausal structure returns.
- **Mixing** [Lean `parity_known`, `one_fresh_source`]. If each setting is the parity of k sources and source i is known with correlation cᵢ, the setting is known with ∏cᵢ. One unknown source gives 0.
- For 2√2 each setting must be known with correlation 0.2346. So each of k sources must be known almost perfectly:

| k | allowed error per source | bits known in all, per run |
|---|---|---|
| 1 | 38 % | 0.080 |
| 10 | 6.7 % | 12.9 |
| 100 | 0.72 % | 188 |
| 1,000 | 0.072 % | 1,983 |

- **Almost all devices** [Lean `parity_devices`]. Take any law of k bits given the shared part, with collision entropy H₂. The mean squared correlation over all 2ᵏ parity devices is exactly 2^(−H₂). So dependence that is not aimed at the device must leave only a few bits of the sources open.
- **Alternative: aim at the parity itself.** Then 0.046 bits suffice for any k, but the start must be made for that device. This is the quantitative meaning of "conspiracy": near-complete knowledge, or a start made for the device.

## 6. Mechanisms
Assumption avoided in all: (2) settings independent of the hidden start. (1), (3), (4), (5) hold unless noted.
| Mechanism | Does the avoidance follow from the dynamics? | Verdict and killer |
|---|---|---|
| Independent start, any devices | no | excluded: T1 to T3 |
| Equilibrium of a local energy | only over the correlation length | excluded at a distance: T6 |
| Long-range order | yes, one value per world | constant in all runs; no help [reading] |
| Conserved total, parity | no: one unread cell or a large rest removes it | excluded: T4, §4 |
| Flux constraints | only for an enclosing wing and certain vacuum | killed by one free charge or one fresh cell |
| Condition on the future, second-order law | only if it reacts to the settings | S = 4 if "setting = message from the source" is demanded at both ends; each demand is local to one wing [finite]. Cost 2 bits per run (0.415 at best). Every table possible |
| Law that merges information | T1, T2, T4 hold also here | escapes only if the common past overwrites every other source |
| All chance from one source | yes | explicit one-dimensional law: S = 4. If a station's own cell changes the setting with chance e: S = 4 − 8e², exactly 2 at e = 1/2 [finite]. Every table possible |

**Why the exception is rare.** For wings out of reach on a cubic lattice (records of one cell each), the far rim of a setting's past always lies outside the other wing's past, at any age [proof]. So fresh cells exist; the question is only whether the law lets them act on the setting. If the law is one-to-one in the rim cell and that cell is fair, T2 gives S ≤ 2 exactly. For random reversible block laws the correlation known without the rim fell from 0.29 to 0.17 (uniform) and 0.47 to 0.26 (biased) between ages 2 and 5, when the rim grew with the age. With a rim of fixed size it *rose* to 0.63 and 0.69 [finite, 12 laws]. So very old worlds near the edge of reach are covered by T3 or T6, not by the rim alone.

## 7. Silent, quantum-compatible?
- The constructions with S = 4 can be silent, but only because the table was put in with uniform marginals.
- Nothing favours quantum tables. Least information: quantum maximum 0.0463; negative control 0.0667; value 4: 0.4150; the non-quantum table (1, 1, 1, 0.95): 0.0063 bits. Non-quantum tables exist at arbitrarily small cost [proof]. So a limited budget is no quantum criterion.

## 8. Strongest objections to my own result
- The world we see did not start in equilibrium, and its records share a long past. Then only T2 and T4 apply, and they *assume* fresh sources that act on the settings. This is weaker than the posit in the papers, but it is still a condition. Someone who denies it for all devices is not refuted.
- The core of T1 and T4 is known (Bell; bounds for tests with memory, from memory: Gill; Barrett et al.). New here, as far as I know: settings as inner records of any local law, infinite worlds, any age, and the budget reading of constraints.
- T4 bounds the *share* of starts. It says nothing about a single chosen start.
- T6 fails near a critical point. There the decay is a power of the distance, so the excess still falls, but slowly.
- Conditions on every cell at the end of time, and constraints on every cell, have a budget that grows with the volume. For these I have only §4 and examples, no general exclusion.

## 9. Recommendation
**Consolidate T1 to T5 as an exclusion theorem of the round, as reviewed in `reviews/X1`.** Clean statement: *in a world with a local law, finitely many values and an independent start, embedded wings whose settings each have fixed chances given all cells outside a source of their own, unread by the other wing, cannot violate CHSH; an extra condition of chance 1/K on the start buys at most about log₂K / 0.0463 runs at the quantum value.*
**One depth question, optional:** a second-order law, uniform start, and at the end a condition of the same kind on every cell that does not mention devices. Prove S ≤ 2 + (term falling with distance and with time to the end), or find a natural condition with a lasting excess. Stopping rule: a decay proof for one mixing law, or one example without a tailored comparison device.
**Do not pursue** dependence of the settings as an explanation of quantum behaviour: it can be paid for only by a tailored start, and then it allows every table.

**Files:** `ClosedWorld.lean` (T1 to T4), `Screen.lean` (T5, mixing); both without `sorry`, standard axioms only. `check.py` (about 15 s, needs numpy and cvxpy) ends "all as expected"; `check.log`. Not in Lean: T6, the entropy form of T4, the best choice of X, §4.
