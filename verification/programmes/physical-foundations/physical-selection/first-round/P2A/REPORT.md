# P2A: which local laws can support a world like ours?
First stage: baseline and breadth-first search. Research record, conditional results. No premise, status or manuscript is changed.
Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]. U universal, T typical, C construction, O open.

## 1. Answer
1. **Viability requirements shrink the space of laws, but they do not select one law and they do not point to quantum behaviour.**
2. The sharpest filter is the answer to one question: does a lone excited cell excite its neighbour in empty space? If always, no body can exist. If never, nothing can travel. This was known in the record for resting backgrounds (#2097, D). Here it is machine-checked and extended to backgrounds that tick uniformly.
3. **New: two values per cell are enough for matter and messengers in three dimensions,** if the empty background ticks. In the law {0,1,5} a body of 2 cells stays, a messenger of 4 cells travels, and after a collision both survive. The messenger is turned aside and the body is changed.
4. **The rounded rule {2,3,4} fails here.** With two values it has no moving body around any uniform history. It passes the tests for calm and for bodies. It is calmer than most of its class, not typical and not selected.
5. No binary law tested has everything together: bodies, messengers, a simple conserved quantity and calm under 1 % dirt.
6. **A requirement of the form "there is a body, a signal, a reader", stated for cell configurations, can never favour quantum mechanics.** The quantised copy of a classical law passes exactly when the classical law passes (section 6).

## 2. Baseline
- *Papers.* Nearest neighbours, two slices in time, no dependence on the cell itself, cubic symmetry and linearity (A5) fix the wave rule up to a coefficient (Substratum §3, SM §4.1). A5 is a hypothesis of that step, not a posit. Reversibility and finiteness are not derived either. A1 is retired.
- *#2097 (Codex, paper proofs).* If every lone excitation excites its neighbour and d ≥ 2, every finite pattern spreads towards the full octahedron. If none does, every pattern stays in its box. With two values and a resting background these are the only cases. Three values suffice for a mover. Conservative particle laws exist, but free finite packets stop colliding.
- *#2098 (Codex).* Four different laws satisfy the same observer conditions.
- *#2121* classifies contacts between observables, not microscopic laws. *#2135*: the full repair of a store exists for {0,2}, not known for {2,3,4}; the rounded rule is among the 12 hardest of 128.
- *#2140, #2143.* With two values the rounded rule carries signals only in prepared patterned backgrounds such as stripes. If the mean number of cells changed by one error stays bounded, bounded local observables cannot carry an isotropic wave that travels ever more of its wavelengths.
- *Do not repeat:* resting binary backgrounds, linear laws with an invertible coefficient, devices for {2,3,4}, selection by "four laws, same conditions".

## 3. The space of laws, and what can be derived
Parameters: alphabet (2, q, infinite), memory in slices, reversible or not, linear or not, neighbourhood, dimension, homogeneous or not, state-dependent links, noise, conserved quantities.

| Property | Follows from | Does not follow from |
|---|---|---|
| Reversible | *All* differences last for ever, also infinitely extended ones (Hedlund, Richardson) [memory] | "Every *finite* difference lasts": this gives only that every state has a past (Moore, Myhill) [memory]. Counterexample: new value = left xor right |
| Reversible | – | Conservation. The traffic rule 184 conserves its particles and merges histories [memory] |
| Finite speed | The same law everywhere, a finite alphabet, and each new value fixed by finitely many old ones (Curtis, Hedlund, Lyndon) [memory] | The same with an infinite alphabet: x'(i) = x(i + x(i)) has no bound [proof] |
| Two slices, "sum minus past" | No restriction on histories: if G is reversible, its histories also solve x(t+1) = G(x(t)) + G⁻¹(x(t)) − x(t−1) [proof] | That the extra histories of the larger law are physical |
| Toggle form x(t+1) = x(t−1) xor f(neighbours) | Two values, two slices, reversible step at each cell: only two permutations exist [proof] | – |
| Nonlinear | A finite body in a uniform background, if the linear coefficient is invertible [Lean, d ≥ 2 as below] | Records or signals: linear laws have both (#2097) |
| Homogeneous, cubic | – | No viability test used here needs it |

## 4. Theorems
**Loud and silent.** Take the deviations from a uniform history. A direction is *loud* at a tick if a lone excited neighbour always excites a calm cell, *silent* if never.
- **T1, front [Lean `front_iter`, U].** Any alphabet, any set of neighbour vectors, law may change with time. If the highest neighbour vector is loud at every tick, a front in that direction moves on by the full step at every tick, for ever.
- **T2, no body [Lean `no_body`, U].** Then no history of finite height, except the empty one, repeats itself shifted, if the shift is slower than that front. For nearest neighbours and d ≥ 2 such a direction exists for every possible shift [proof: choose a direction almost at right angles to the shift, with one largest coordinate]. So there are no resting, pulsing or moving bodies.
- **T3, confinement [Lean `confined`, U].** If the only neighbour across a face is silent at every tick, nothing crosses that face.
- **T4, crystal-shaped cone [proof, U].** In a loud background the hull of a disturbance grows like t times the hull of the neighbour vectors. This is a polytope for every finite neighbourhood. So a loud background and an equal top speed in all directions exclude each other. *Limit:* this is the outermost front, not the speed of a wave packet.

T2 and T3 follow #2097 for resting backgrounds. New are the Lean proof, general alphabets, neighbourhoods and ticking backgrounds.

**Consequence for 3-D counting laws.** S is the set of neighbour counts at which a cell flips; 128 laws, 72 up to exchange of 0 and 1. Four bits (0, 1, 5, 6 in S or not) decide:

| Class | Laws | Bodies | Movers |
|---|---|---|---|
| silent in every uniform history | 32, among them {2,3,4} | yes, all finite patterns stay | **none** |
| loud in every uniform history | 32, among them the linear law {1,3,5} | **none** | **none** |
| mixed: loud at some ticks, silent at others | 64 | possible | **possible** |

## 5. Computation
Rules were fixed in `PLAN.md` before the runs. `check.py` repeats the claims marked [finite].

**Movers in ticking backgrounds** (all cells run 0,0,1,0,0,1,…). Each was rechecked with a second program on full states [finite, C].

| Law | Seed | Motion |
|---|---|---|
| {0,1,5}, {0,1,4,5} | 4 cells | (1,1,1) in 3 ticks |
| {0,1,3,5}, {0,1,3,4,5} | 4 cells | 2 cells along an axis in 6 ticks |
| {0,1,2,5} | 11 cells | 2 cells along an axis in 6 ticks |
| d = 2: {0,1,3} | 2 cells | 2 cells along an axis in 6 ticks |
| d = 2: {1,2}, background 0,1,0,1 | 3 cells | (1,1) in 2 ticks |

- All 32 classes of mixed 3-D laws were searched: symmetric seeds in 3×3×5 completely, 40 000 random seeds per phase in 3×3×4, and 400 000 for the period-2 backgrounds. Five have movers. "None found" is a search range, not a proof.
- All five contain 0, 1 and 5 and not 6. Only 8 of the 128 laws have this form (and 8 mirror images). I have no proof that it is necessary.

**Collisions** (messenger against resting bodies of at most 3 cells, 60 ticks) [finite, samples]. {0,1,5}: 631 of 741 grow, 93 pass without effect, 17 change and stay finite. {0,1,4,5}: 626 of 744 grow, 110 pass, 8 change with the body intact. {0,1,3,5} and {0,1,3,4,5}: every effective collision grew. One clean case each was followed for 600 ticks:
- {0,1,4,5}: the messenger turns off its path and the body is exactly as before.
- {0,1,5}: the messenger turns, and the 2-cell body ends in a different state. That is an elementary written mark.

**Conserved quantities** [finite, modular rank; densities on one cell and its six neighbours]. Laws that flip at a single count k have one of the form "neighbouring pairs minus k times cells" (k = 3 is the known Q2R energy). {2,3,4}, {odd} and all five mover laws have none. The nearly frozen laws {0}, {0,6}, {0,…,6} have many. {1,…,5}, {0,…,5} have five, {0,1,2,4,5,6} has one. Wider densities were not searched.

**Dirt** [numerical, 1 % wrong cells, 60 ticks, 32³]. Silent backgrounds mostly stay near 1 % (worst 8 %). Every uniform background of the five mover laws melts to about 50 %. Only {1} and {1,2} have a mixed background that stays near 1–2 %; no mover was found there.
**Damage** by one flip in a half-filled random state after 14 ticks: {2,3,4} changes 4.4 % of the reachable cells, place 17 of 72 from the calm end. {0,1,5} 6 %, {3} 33 %, {0,2,4} 45 %.

| Requirement | {2,3,4} | {odd}, linear | {3}, Q2R | {0,1,5} |
|---|---|---|---|---|
| uniform resting background | yes | yes | yes | yes (all ones), but loud; the bodies need the ticking one |
| finite body | yes | no [Lean] | yes | yes |
| messenger in a uniform background | no [Lean] | no [Lean] | no [Lean] | **yes** |
| interaction that both survive | – | – | – | **yes**, rarely |
| conserved star quantity | none | none | yes | none |
| calm under 1 % dirt | yes | no | yes | no |

## 6. Selection principles
- **"Bodies and messengers in one uniform background"** removes 64 of 128 laws by proof. It is met by at least 10 (5 and their mirror images). They have different movers and speeds and no star quantity. Nothing in them looks wave-like: movers have fixed lattice directions, and their resting background has an octahedral front.
- **Two worlds that meet it.** Classical: {0,1,5}. Quantum: the same law as a unitary that permutes basis states. All statements above about finite patterns hold unchanged in both. The smallest physical difference is one extra kind of preparation and reading, one that is not a list of cell values. No requirement in the list mentions it.
- **General form [proof, short].** Let R be any statement about which configurations follow which under a reversible local law. R holds for the classical law exactly when it holds for the configurations of its quantised copy. So requirements that say "there is a configuration such that …" can never prefer the quantum world. Only two kinds of requirement can: a *prohibition* (something cannot be copied, read or compared), or a capability that the classical copy provably lacks.
- **A stronger classical rival [memory].** The billiard-ball law of Fredkin, Toffoli and Margolus is reversible, conserves particles, has resting blocks and moving balls, and computes universally. It meets every requirement here except calm under dirt. Its cells use a block pattern, so it lies outside the class T(3).
- **Statement.** In this class stable matter and messengers force a threshold: some excitations must be loud and some silent, in the values or in time. This excludes fundamental linearity with an invertible coefficient. It does not lead to quantum mechanics, a common speed or a unique law.

## 7. Breadth-first list
| # | Direction and question | Main risk | What the cheap test shows | Verdict |
|---|---|---|---|---|
| 1 | Loud or silent: does it decide matter and messengers? | only for uniform backgrounds | T1–T3 in Lean | keep, done |
| 2 | Are three values necessary for movers? | resting background was assumed | no, two suffice when it ticks | refuted |
| 3 | Do all requirements together leave few laws? | "not found" is not "none" | none of 72 classes has all; the reasons differ | depth A |
| 4 | Does lasting memory force reversibility? | finite and infinite differences | only for infinite ones | closed |
| 5 | Does conservation force reversibility or the rounded rule? | – | no; the rounded rule has no star quantity | closed |
| 6 | Is the second-order form a restriction? | extra histories | not on histories | closed |
| 7 | Do viable laws share an isotropic top speed? | front is not wave speed | loud ones cannot (T4) | negative |
| 8 | Is {2,3,4} special? | class has two values only | calm, but no messenger in uniform space | negative for two values |
| 9 | Can viability favour the quantum copy? | hidden prohibitions | not by existence requirements | negative; depth B |
| 10 | Is linearity selected by viability? | wave packets are not finite bodies | the opposite in uniform backgrounds | negative |

## 8. Recommended depth (two)
**A. Matter, messengers and a positive conserved cost.** *Proposition to prove or refute:* a binary toggle law in d ≥ 2 with a local additive conserved quantity that is positive on every non-empty finite deviation from a uniform history has no mover there. *Smallest example:* {1} and {1,2} in the background 0,1,0,1. *Counterexample sought:* the five mover laws with densities wider than one star, then three values. *Stop:* a proof, or one law with both, or no result after densities on two neighbouring stars. *Gain:* tells whether an energy that protects matter already needs a richer alphabet.
**B. Which prohibition can select?** *Proposition:* every requirement built from "there is a preparation such that …" about configurations has the same truth value for a law and its quantised copy. *Task:* list the prohibitions that a finite embedded observer obeys in {0,1,5}, and find the weakest one that the classical law violates and quantum theory keeps. *Smallest example:* one body and one messenger. *Counterexample sought:* a prohibition of this kind already met by a classical reversible law. *Stop:* when each candidate either holds classically or names a quantum fact. This belongs with P1.

## 9. Strongest objections to my own result
- "Uniform background" is my choice. The real vacuum need not be uniform. In stripes the rounded rule has signals (#2140). So its failure in section 5 says nothing against prepared backgrounds.
- The ticking background is a prepared state with one common phase in all of space. It melts under dirt.
- The clean collisions are rare and were chosen. They are neither a reader nor a memory.
- The class has two values and no links. A result about 128 laws is not a result about nature.
- Finite bodies are exact here. Bodies with weak tails, as in real wave theories, are not covered by T2.

## 10. Questions for the literature
1. Gliders in second-order (Fredkin) reversible 3-D outer-totalistic laws with the von Neumann neighbourhood; are {0,1,5} and its relatives known?
2. Takesue 1987, Hattori and Takesue 1991: conserved quantities of second-order reversible laws. Is there a classification in 2-D or 3-D?
3. Is the loud or silent dichotomy published, for example as "no spaceships" theorems for permutive laws or for B1 laws?
4. Pomeau 1984, Goles and Vichniac: pair energy only for one flipping count?
5. Reversible 3-D billiard-ball laws with nearest neighbours: smallest alphabet with rest, motion and conservation.
6. Kari 1996, Durand-Lose: every reversible law as block permutations, and the relation to second-order form.

## 11. Files and deviations
`PLAN.md`, `Loud.lean` with `lean.log`, `mover.cpp` and `mover_blink.cpp` (search), `raw.py` (second program), `coll.py`, `ex.py`, `inv.py`, `stats.py`, `dam.py`, `check.py` with `check.log`; tables in `m3sym.txt`, `m3rnd.txt`, `m3blink.txt`, `inv3.txt`, `stats.txt`, `dam.txt`.
Deviations from the plan: the q = 3 control ran in the second program, because the search program handles two values only. Random laws with q = 3 were not sampled. Damage was measured after 14 ticks, not 40, to avoid wrap-around. The first damage figures used one flip each; the reported ones use 16.
No independent critic has checked this record.
