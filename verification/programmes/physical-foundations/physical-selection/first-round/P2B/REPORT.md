# P2B. Viability, natural formation and an assessment of the rounded rule
Rule: X(t+1) = floor((S+1)/3) − X(t−1) mod q, S = sum of the six neighbours. At q = 2: a cell toggles its older value when 2, 3 or 4 neighbours are one, written T = {2,3,4}.
Tags [Lean] [proof] [finite] [numerical] [reading]; U universal, T typical, C construction, O open. "Known, memory" = known from the literature as I remember it.

## 1. Answer
1. **No background of the rounded rule has all twelve capabilities.** Stripes at q = 2 come closest. Isotropic waves are missing there. Lasting operation under errors is missing everywhere.
2. **The old diagnosis "devices need q = 2, waves need large q" is wrong as a law.** At q ≥ 128 one background carries isotropic waves and a working AND gate [numerical, C, new]. The gate works at the ends of the alphabet and tolerates an error of one unit in every cell. What is missing there is memory.
3. **The main defect is a missing conservation law, not the alphabet.** Changing one feature at q = 2, T = {2,3,4} to T = {3}, gives an exactly conserved local energy [Lean]. Then a record survives 15 to 19 % wrong cells everywhere. Order also forms by itself from a disordered start [numerical, T]. The rounded rule loses the same record at 1 %.
4. **A simple classical law combines** isotropic sound, exact conservation, a record with 10 % errors everywhere and repeated reading. The start needs a random gas and a spin layer of low energy, no exact pattern [numerical, C]. It lacks writing, gates and moving bodies.
5. **Recommendation:** demote the rounded rule to a test bed. The decisive missing capability is a record that lasts in surroundings with a fixed density of errors, *together with* waves.

## 2. Baseline (what is established; sources by pull request)
| Capability | Best result under the rounded rule | Evidence | q, background | Prepared | Source |
|---|---|---|---|---|---|
| Stable structure | every finite pattern stays in its box and returns | Lean, U | 2, empty | empty space | #2142 |
| Mobility | impossible for finite patterns in empty space at q = 2 (same theorem); 23 movers for larger q, fragile (6 to 65 % survive one disturbance) | Lean; finite | 5 and more, flat, cold | flat space | #2099 |
| Communication | free bits along a column, one cell per tick | Lean, C | 2, stripes | stripes in all space | #2140 |
| Interaction | AND for all endless words beside any outside | Lean, C | 2, stripes | endless exact rod of 35 columns | #2147 W2 |
| Waves | mean wave law, speed 1/√3; lost after 0.2 to 0.4 q² ticks | Lean for the mean; numerical | large, warm | uniform or weak noise | SM §4.2, #2127 |
| Memory: write, read, reuse | two-bit reader; endless reader; counter | finite; Lean; finite | 2, empty or stripes | exact device | #2117, #2145, #2147 |
| Memory: erase | only by export | Lean | 2 | outlet | #2145, #2146 |
| Observation | full cycle compare, store, react, reset | Lean, C | **8**, flat, cold | infinite in one direction | #2127 |
| Renewal | own clock, helper signals and resets; the background is not renewed | Lean, C | 2, stripes | rod as long as the life | #2145 |
| Robustness | single errors leave (stripes); no pair grows (8×8); empty space calm for exp(c/√ρ) ticks | Lean; finite; proof, T | 2 | background | #2140, #2143, #2147 W1 |
| Conservation | no real-valued local energy for q ≥ 5 | Lean, U | 5 and more | – | SM §4.2 |
| Common limiting speed | none: 1 per tick along an axis (q = 2), 1/√3 for waves, up to 0.75 of sound for movers | reading of the above | – | – | – |
| Quantum compatibility | no device-independent limit found; known devices read and copy everything | Lean, finite | 2 | known apparatus | #2117, #2144 |

**Coexistence (same q, same background, same preparation).** Y shown, – not shown, N excluded (scope in section 3).
| | structure | mobility | signals | gate | iso. waves | memory | observing | renewal | errors everywhere |
|---|---|---|---|---|---|---|---|---|---|
| q = 2, empty | Y | N | Y (prepared) | Y | – | Y | Y | supply line only | calm below about 0.5 %, devices break |
| q = 2, stripes | Y | Y (counter) | Y | Y | – (one axis only) | Y | Y | Y (rod) | works to about 0.1/ρ ticks |
| q ≥ 8, flat, cold | Y | Y | Y (weak edits, 1/3) | Y (one cycle) | N for one-unit errors that stay put | Y | Y | – | rare starts of growing disorder |
| q ≥ 128, warm | – | – | Y (waves) | **Y (new)** | Y | – | – | – | Y for the gate, up to about 0.001 q² ticks |
Exhausted, not to be repeated: copying bans in the bare rule, finite walls, containment together with isotropic waves at bounded damage (#2143), large bodies held by an average force (#2099).

## 3. Which feature causes which limitation
| Limitation | Cause | Test |
|---|---|---|
| Finite patterns stay in a box, so no movers at q = 2 | dead zone (one neighbour never suffices), alphabet and lattice: holds only if every possible single deviation rounds to zero (q ≤ 3) and a flat face has one neighbour outside. With 18 neighbours the face counts 5, with 26 it counts 9, and rounding the mean then leaks | [proof], two lines |
| Devices of #2142, #2117 fail at q ≥ 3 | built on that dead zone. Not a law: q = 8 cycle (#2127) and the gate below | [Lean], [numerical] |
| Waves need many ticks and large q | rounding heats the background (variance +0.06 per tick, measured) until values meet the ends of the alphabet. Not the alphabet itself: a gas with 64 values has isotropic sound for ever | [numerical], section 4 C |
| The mean wave law and gates | in the noise where the mean law is exact, mean effects of two inputs just add, so no gate shows in the mean (U for that state, before any wrap) | [Lean] `MeanGate.additive`, `and_error` |
| Records melt | no conserved energy. The set {3} has one and keeps records; the "2" in {2,3,4} lets two wrong cells infect a third | [Lean] `Energy.spin`, `only_three`; [numerical] |
| Self-clearing signals | special to the rounding function: of all 128 sets T, only {2,3,4}, {0..4}, {2..6} and {0,1,5,6} have a background in which every single error leaves | [finite], family: patterns g(bt+a·r mod N), N ≤ 6, 16 ticks |
| No cleaning, no attraction | reversibility (general theorem, section 5) | [proof] |
| Two worlds that never meet | second-order update on a two-coloured lattice; gone with 18 or 26 neighbours | [proof] |
| Device life grows only with prepared length | background without an energy that favours it; the end of a rod decays | [finite] #2147 |

**One-feature changes** [numerical unless stated; warm start ±1; wave of 16 cells]
| Law | wave after 160 ticks | heating per tick | record with 15 % wrong cells |
|---|---|---|---|
| rounded rule, large q | unchanged | energy +0.45 per cell | no record found |
| rounding each neighbour difference instead of the sum (momentum kept) | unchanged | energy +2.7 per cell, faster | vortex rings: metastable, gone within 100 ticks at q = 257, after 500 to over 2,000 at q = 4097 |
| reflect about the mean only when it is a whole number, else stay | below 10 % | exactly zero [Lean `Energy.reflect`] | not tested |
| q = 2, T = {3} (known as Q2R; Ising energy) | none seen | exactly zero [Lean] | order 0.60 of 0.70 after 16,384 ticks |
So in these single-field rules either the energy is exact and waves die, or waves run and the world heats. For the harmonic energy of one integer field this is forced in part: a cell may only stay or reflect [proof]. In general it is O.

## 4. New results
**A. Gate at the ends of the alphabet.** Background q/2 with noise ±1. A cell gets a prepared offset 0.275 q; two pulses of 0.45 q arrive beside it. Only both together push it over the end. Four neighbours then show the answer with a jump of q/3.
- 192 of 192 right for q = 128 to 4096, also with a wave of amplitude q/40 passing. At q = 64: 0.91 to 0.95; at q = 16: about 0.6. Noise up to 3 % of q everywhere is tolerated (q = 4096).
- The change near the gate falls to 0.1 % of q after 64 ticks: the place clears itself by radiating.
- By age of the background: right in all trials up to 0.001 q² ticks (q = 128, 256, 512), 0.85 to 1 at 0.003 q², 0.81 to 0.94 at 0.01 q². Then the heat spoils it. Waves in that world end at 0.2 to 0.4 q². Both come from heating.
- Control: without reduction mod q the same start is additive. *Not shown:* two gates in a row, memory, arrival of the pulses from far away.
**Scaling reason** [proof, one line]: the rounding error is at most 1/3 whatever the field. So the rule is nonlinear for the weakest and, through the wrap, for the strongest fields, and linear between. Devices at one unit need cold surroundings. Devices at size q do not.
**B. T = {3}.** 64³ cells, wrong cells in both slices: order survives 15 % (0.70 → 0.60) and 19 % (0.62 → 0.39), and dies at 23 %. The Ising threshold for this energy is about 21 % (known, memory).
- Finite records: a block of side R in opposite surroundings, 10 % of all cells wrong inside and outside, falls to a share of 0.5 after about 40, 140, 330, 900 ticks for R = 8, 12, 16, 24. That grows about like R². The rounded rule loses it in about 10 ticks at 2 %, for R = 16.
- Formation: from blocks of side 4 with random signs plus noise, order grows from 0 to between 0.36 and 0.72 in 7 of 9 runs (65,536 ticks; one run shows 0.00, one 0.01; the two halves of the lattice may order oppositely).
- Lost: no background in the scanned family lets single errors leave. Known devices do not carry over. Gates in this world are O.
**C. A joint classical law.** Eight bits per cell: a T = {3} spin (two slices) and a gas of six moving bits. Head-on pairs turn only where the spin is 0. Reversible, local; energy, particles and momentum exact [Lean for the energy, finite check].
- Sound at 0.996 and 1.010 of 1/√3 along an axis and a face diagonal, with 10 % wrong spins. In the pure gas the damping falls from 0.038 to 0.009 per tick from 24 to 48 cells. The random gas is stationary, so nothing heats.
- A gas front that crosses 32 cells keeps 0.63 to 0.67 of itself over record 1 and 0.01 to 0.06 over record 0, also after 300 ticks. Reading does not touch the record.
- It is classical by construction. So waves, one sound speed, conservation, lasting records, reading and natural order do **not** select quantum behaviour. Writing, gates, moving bodies and self-supply are not shown there.
**D. Block variables of q = 2** [reading of known results]. Weak waves need a slow local quantity. None of range one was found (#2143, K1), and in the uniform state an added signal is invisible (SM §4.2). So large-q waves on collective variables of the q = 2 rule have no known carrier. O.

## 5. Natural formation
- **Positive chance per volume is trivial.** In a random start every finite pattern occurs.
- **Exact theorem** [proof, known]. A one-to-one map that keeps a measure cannot send a set B for good into a set A of smaller measure. In the uniform start each pattern on n cells has the chance 2^(−2n) at every tick. So no reader or ring becomes commoner than chance, ever (U for that start, q = 2).
- **Order budget** [proof, standard]. A shift-invariant start with entropy s per cell keeps s. The share of space in one fixed regular pattern is at most about 1 − s/(2 ln 2), for large blocks.
- **What replaces attraction:** low entropy at the start and room for the disorder to go. With an exact energy the ordered state is typical among states of the same energy, so order appears although nothing is attracted (section 4 B). Without one this route is closed.
- **Basin of good starts.** Device in a prepared rod, life t: the chance falls like (1−ρ)^(140 t). T = {3} below its threshold: the failure chance should fall with size [reading; seen at 32³ to 64³]. This contrast is the best single argument against the rounded rule.
- Sparse starts in empty space at q = 2: nothing moves, isolated cells and small clusters blink or rest in their boxes below about 0.5 %, and above about 1 % all melts (#2147 W1). Self-made devices: none known.

## 6. Directions, ranked
| # | Direction | Decisive test | Outcome now |
|---|---|---|---|
| 1 | A law with energy, waves, records and gates together | add a back-reaction to law C | worth depth |
| 2 | Exact energy against waves for one field | classify nearest-neighbour rules | worth depth |
| 3 | Gate chains and memory at size q, rounded rule | two gates in a row; trapped states | possible, but life ≤ about q² |
| 4 | Waves on blocks of q = 2 | find a conserved local density | weak |
| 5 | Vortex records with rounded differences | life against q | killed: heats faster |
| 6 | Other thresholds at q = 2 | scan of 128 | done: self-clearing sets do not include {3}, the one with Ising energy |
| 7 | More neighbours | confinement count | killed for confinement |
| 8 | Irreversible first-order rules | records with noise | clean by design (majority control in #2147); drop reversibility, not needed after B |

**Depth 1.** *Proposition:* there is a local reversible classical law with exact positive energy in which a pulse writes a finite record, a later pulse reads it, and isotropic sound exists, all at a fixed density of errors. Smallest case: law C with the spin flip allowed only for chosen gas contents (still reversible, same three conserved quantities) and a field term that lets gas energy pay for a flip. Counterexample looked for: a count showing that writing must break one conserved quantity. Stop after one explicit device or after a proof for up to 10 bits per cell.
**Depth 2.** *Proposition:* a second-order nearest-neighbour rule for one Z_q-valued field with an exactly conserved positive local energy has no undamped long waves in its thermal state. Smallest case: q = 3, 4, 5, six neighbours, all energy-keeping involutions. Counterexample looked for: one rule with damping falling like 1/wavelength². Stop when q ≤ 5 is enumerated or a counterexample appears.

## 7. Two worlds test for "energy + waves + records"
Classical: law C. Quantum-compatible: a lattice of atoms with its phonons has the same list [reading]. The smallest difference found is not among the twelve capabilities. It is whether all readings of one system have a joint value. In law C they do.

## 8. Strongest objections
- Law C was built by hand and its record ignores the gas. That is reading without back-action. A world where records can be written may behave differently.
- T = {3} is not the rounding of anything in OI. As a new law it needs its own justification (P2A's question).
- Results A to C are numerical, small boxes, few seeds. Only the algebra is in Lean. R² life means a finite record is not lasting without repair.
- The scan of 128 sets covers one family of backgrounds and single errors only.

## 9. Literature questions for the coordinator
1. Q2R in three dimensions: does it thermalise below the critical energy, and are there theorems? 2. Computing and signals in Q2R (Goles and co-workers, from memory). 3. Reversible lattice gases with binding and exact energy: is there one with sound *and* a solid or liquid phase? 4. Integer or cellular versions of the wave equation with an exact positive energy: known no-go results? 5. Creutz demon and microcanonical over-relaxation for clock models: spin waves at finite q? 6. Conserved densities of second-order binary rules in three dimensions.

## Files
`check.py` (about 10 s, `check.log`); `rules.py`, `gate*.py`, `vortex.py`, `vrun.py`, `heat.py`, `gas.py`, `joint.py` with logs; `q2*.cpp` (order, blocks, squares); `aff2.cpp`, `aff3.cpp`, `aff2.txt`, `aff3.txt` (scan); `lean/MeanGate.lean`, `lean/Energy.lean` (Mathlib, standard axioms).
