# P4A: gravity, relativity, empirical discrimination. Baseline and breadth-first search

Research record by an AI agent. No outside check. Nothing adopted. "Rounded rule": new = floor((sum of six neighbours + 1)/3) − old, mod q where stated. Tags: [Lean] [proof] [finite] [numerical] [reading]; U universal, T typical, C construction, O open. "Memory" marks literature or data that was not looked up here.

## 1. Answer so far
1. **OI's dynamics explains neither one limiting speed nor gravity.** This confirms the earlier records. No derivation was found here.
2. **The existence of observers cannot select either of them.** Two exact results: a second sector with another speed can always be added without touching the observers (B1). Working detectors live in a law in which separated bodies provably never influence each other (C1).
3. **Counting all states gives no attraction, for any reversible law** (C2). An "entropic" force needs a conserved energy or special starts.
4. **One quantitative exclusion** (D1): the rounded rule cannot be the law of light together with the counting reading of the cell entropy and the recorded cosmic-ray limit.
5. **One possible future test** (D2): a net with Planck-size cells and finitely many values per cell has a computing capacity. Ideal quantum computers of about 500 to 800 qubits would exceed it.

## 2. Baseline
**Derived, with conditions.** Cubic symmetry forbids direction dependence of long waves at order k² [Lean, U]. The normalised wave rule has speed 1/√3 cell per tick [proof]; the link from the selected rule to it is open. ħ, G, cell size and σ obey one equation, conditional on named horizon inputs.
**Calibrated.** ħ or G, the three couplings, Λ; only the ratio ε²/σ is fixed.
**Assumed.** Smooth metric; horizon first law; quantum horizon temperature; entropy proportional to area; one energy scale for all matter; one cone for all species (H-blind, H-link); α = 1/3 at the observer's level.
**Circular steps on record.** (a) Three passages of *Substratum*: classical horizon temperature → Einstein's equations. (b) One speed → Einstein's equations → gravity wave → one speed, if offered as a derivation. (c) The energy law at all local horizons *is* Einstein's equations. (d) In the worlds where the first law was derived, gravity of resting matter was already assumed. GR's ħ relation itself has no circle.
**Known negatives.** No exact local energy for the basic rule (any q) nor the rounded rule (q ≥ 5) in two or more dimensions [Lean]. Balance laws of the basic rule hold only modulo q [Lean]. Finite-range counts give direction-dependent entropy per area [Lean]. The rounded rule heats by 2/27 unit per active cell and tick; its waves last about 0.25 q² ticks [numerical, extrapolated].
**Exhausted; do not repeat.**
- horizon comparisons and first-law derivations with the area put in by hand; #873 energy invariants;
- lattice symmetry as a source of one speed; equal couplings as a repair;
- weak running to one speed: it needs a logarithm near 10¹³, about 50 is available (recorded; Anber and Donoghue);
- local time steps as variables: each cell keeps its own energy, nothing radiates [proof on record];
- free heat noise as Sakharov gravity on a fixed net; more simulations of the rounded rule as a source of gravity.

## 3. Breadth-first search
Cost: S = under an hour, M = some hours, L = days (agent time, estimated).

### 3.1 Common speed
| | Direction and test | Result | Verdict |
|---|---|---|---|
| A1 | Symmetry | Fixes each species, not their equality. Time treated like space would do it, but conflicts with the wave rule and enlarges cosmic-ray effects (record) | closed without a new premise |
| A2 | Interaction-driven flow to one speed | Weak running fails by about 11 powers of ten in the logarithm (record). Strong dynamics over many decades is not OI's | closed |
| A3 | Coarse-graining | Passes equality on, does not make it (record) | closed |
| A4 | All matter made of one field | **Not enough.** One elastic solid has two sound speeds (memory). In OI's wave rule excitations near k = (π,0,0) have cos ω = 1/3 + (k₁² − k₂² − k₃²)/6: another "cone" of the same field [proof]. A *single scalar* with on-site forces and only long waves is Lorentz-covariant automatically [proof, textbook]. Equality there is the premise "one scalar", not a result | weak |
| A5 | Stability: faster species radiate and slow down | Radiation limits a particle's *velocity*, not its limiting speed. Below the threshold nothing radiates. A world with limits 1 and 0.9 and only slow matter is stable for ever [proof by kinematics] | killed as a mechanism; it is a source of limits |
| A6 | Clocks and rods made of the same waves | Hides the medium from observers whose *whole* matter follows one long-wave law. With two speeds, two kinds of clock show the frame. So it presupposes the equality | restates the problem |
| B1 | Observers select one speed | **No** [Lean, U], below | killed |

**B1. Adding a sector** (`Adjoin.lean`). Let f be any reversible law and O any condition of the form "some start contains such a history". Adjoin any sector that f drives.
- The joint law is reversible, and the first sector's histories are unchanged.
- So O still holds, while the new sector may have any speed. `two_speeds` is an explicit law with speeds 1 and 2.
- Two-way contact is allowed, provided it leaves the empty second sector alone (`two_way`).
- *Consequence:* no pure existence condition on observers selects a property that *all* kinds must share: one speed, universal gravity, one ħ, or a quantum limit on every subsystem.
- *Not covered:* conditions that speak about every sector, or that observers actually use every sector.
- *Physical scale* [reading, memory]: atoms are nearly non-relativistic, so they would tolerate relative speed differences of per cents. Measured limits are 10⁻¹⁵ to 10⁻²¹. Even a condition "stable atoms" misses by more than ten powers of ten.

**Causal and physical speed.** The causal limit is one cell per tick by reach. Isotropic waves are slower in almost every direction (record). Neither fixes the other. The causal limit is common to all species by construction, but it is not a sphere and nothing need move at it.

### 3.2 Gravity
**C1. Detectors without any force** (`Apart.lean`) [Lean, U for this law]. Rounded rule, q = 2, empty surroundings. Two groups of marks separated by two empty layers evolve for ever exactly as if each were alone. With one empty layer they do influence each other (control: all 200 random pairs).
- The four-cell detector and the two-bit reader of #2142 and #2117 live in this same law, alphabet and background.
- So prepared detectors need no gravity. Those devices are prepared by hand, without repair or supply; self-sustaining observers are not shown in any law.
- *Broader* [proof, U]: under any finite-reach law, lasting confined bodies in a resting background do not influence each other beyond contact. A far force between lasting bodies therefore needs either a pattern that already reaches to infinity in the start, or signals without end.

**C2. Counting gives no attraction** (`NoAttraction.lean`) [Lean, U].
- `factorise`: over all states, "body 1 here and body 2 there" occurs exactly as often as chance gives, at every separation.
- `no_net_approach`: for laws with a reversal, as many states go from X to Y in n ticks as from reversed Y to reversed X. All second-order rules qualify.
- *Consequence:* shadow or entropic attraction is zero in the uniform law, for every q. GR §8.7 uses an energy shell for its entropic force and says that the shell is assumed. C2 shows that the shell carries the effect. For the two OI rules no local energy defines one (q ≥ 5 for the rounded rule).
- *Limit:* other laws on states, and special starts, are not covered.

**C3. Small alphabets.** The energy theorem needs q ≥ 5, but the devices use q = 2. I tested the gap in three dimensions [finite]: no additive conserved quantity for q = 2 (blocks 2×2×1; also one cell with its six neighbours, cubic-symmetric), nor for q = 3 (two cells), nor q = 4 (one cell). Each was tested over one and two ticks. Larger blocks at q ≤ 4 stay open.

**C4. "Refraction" by dirt in the rounded rule.** Independent noise with density p of ±1 marks changes the mean response exactly to 3α = 1 − (1 − 3p/2)⁵ in one tick [proof, checked exactly].
- Thin dirt thus gives small waves a mass-like gap, which is smaller where there is more dirt. Such waves would be drawn towards dirt.
- But the pull falls with frequency as 1/ω². It vanishes once the dirt is dense (p = 2/3), and strong waves average it out, because a shift by one unit is an exact symmetry. It is not universal, so it is not gravity. Several ticks were not proved.

**C5. A neighbouring law with universal refraction.** Rotors on the net: energy ½p² − cos(differences) is conserved, and only differences act. Hot regions are slow: speed 0.997 at T = 0.05, 0.898 at T = 0.95, as the measured stiffness predicts [numerical, 10³ cells].
- Around a steadily heated body, T falls as 1/r if heat diffuses (memory: textbook). So all long waves of the field are drawn towards it with a force like 1/r².
- This corrects a recorded argument: matter that reads only differences is blind to uniform *fields*, but not to the density of a medium. Protection and a far force can coexist.
- **As gravity it fails.** (i) It needs endless heating. (ii) The halo must diffuse on the scales where 1/r² is tested, so D ≤ c·r/3. For r = 50 µm and motion of 30 km/s through the medium, the halo reaches 0.17 m upstream; 30 AU are needed. Freely flying signals would thin out as 1/r² instead, so they do not help. With tests only from 1 m it still fails by nine powers of ten [proof, data from memory]. *Assumption:* the Solar System does not drag the medium along. (iii) If rods keep their number of cells, gyroscope precession would be one third of the relativistic value; Gravity Probe B confirmed that value to about 0.3 % (memory).
- *Lesson:* a far force must be carried by a wave field with a constraint, not by a substance that wanders.

**C6. Information capacity and geometry.** The basic rule obeys the area bound for information and has finite capacity, but has no local real-valued energy and, in the uniform law, no attraction. Same information restriction, no gravity. Landauer-type statements need an energy scale and a temperature, which that law lacks. So capacity alone does not give geometry [from recorded theorems and C2].

**C7. Scalar attraction.** A massless scalar with a static source gives 1/r on the net (textbook). Attraction is cheap. Equal response of all matter, its strength and its two wave polarisations are what must be explained. The coupling is supplied in every example.

### 3.3 Predictions
| | Scale and prediction | Adjustable | Status |
|---|---|---|---|
| D1 | Life of light under the rounded rule, 0.25 q² ticks | q, σ | **excluded in combination**, below |
| D2 | Capacity 2^502 cell-ticks for 1 m³ and a day, 2^812 for the visible universe (σ = 1) | values per cell, only logarithmically | not excluded; testable in principle |
| D3 | Dispersion −(2σ/15)(E/M_Pl)², strengths 4 : 1 : 0 along axis, face, space diagonal | σ | σ = 1 conflicts with proton primaries under recorded assumptions; the mixture is open |
| D4 | Two polarisations of net light | choice of curl | exact nearest-neighbour curls give no splitting at any wavelength [proof]. Null results do not test this law |
| D5 | Smallest length, noise floor | cell size; for noise also q | no derived amplitude. No honest exclusion possible |

**D1.** If light is a wave of the rounded rule, it must live at least as long as it is seen to travel.
- One nanosecond needs ln q ≥ 39. Light from 13 billion years ago needs ln q ≥ 69.6, about 100 bits per cell.
- With the counting reading σ = ln q, the recorded cosmic-ray analysis allows at most σ = 37 even if all primaries are iron. The gauge fit was checked only for q = 15 to 200.
- **So these cannot hold together:** rounded rule = law of light; σ = ln q; one common dispersion coefficient; the recorded treatment of nuclei.
- *Weak points:* the 0.25 q² law is a simulation result, extrapolated by many powers of ten. At one nanosecond the margin is small. A reading of σ other than ln q escapes. This is about one candidate rule, not about OI.

**D2.** *Assumptions:* finitely many values per cell; Planck-size cells; everything seen is fixed by the cells and ticks of the region; no answers stored in advance in the start; random quantum circuits really cost about 2ⁿ classical steps (unproved, standard).
- Then devices with more than about 500 ideal qubits cannot work in 1 m³ within a day, nor about 810 anywhere in the visible universe.
- Factoring tests this much later: RSA-2048 would *not* refute the net, since known classical methods need only about 2^117 steps. Keys near 74,000 bits (1 m³, one day) or 250,000 bits (visible universe) would.
- The idea is known from 't Hooft and others (memory). The numbers here are for OI's cell size. *Main* leaves the size of the hidden set open, and nothing in the axioms forbids stored answers. So this tests finite nets, not OI as such.

## 4. The candidate selection principle, tested by two worlds
*Principle:* "the law contains stable, interacting observers." World 1: any observer-carrying law. World 2: the same law with a second sector of another speed, or a freely readable classical sector. Both satisfy it by B1. **Smallest physical difference:** whether *every* sector must share one exchanged, conserved quantity. That is a universal premise, not an existence condition. An example on record keeps energy and its flow yet has top speeds differing by two. The recorded continuum argument also needs mutual deflection in every possible way.

## 5. Ranking and recommendation
Order by importance and discriminating power: C1/B1 (done), D2, far-force trichotomy (C1 broader, C7), D1, C3 for all block sizes, C5.

**Depth 1: capacity test (D2).** Cost M.
- *Prove or refute:* under a finite-value, finite-reach law whose starts are independent of the later chosen circuit, the output of every n-qubit experiment in a region of V cells and T ticks can be sampled classically in O(V·T) steps.
- *Smallest example:* 2 qubits with chosen settings, where the independence premise already meets Bell's theorem. State which premise OI gives up, and whether the capacity bound survives that.
- *Smallest counterexample:* a start that stores the answers and still looks independent of the setting.
- *Stop* when a stored-answer start compatible with OI's premises is exhibited, since the prediction then loses its force.

**Depth 2: where a far force can come from.** Cost M to L.
- *Prove or refute:* in a finite-reach reversible law, lasting bodies with a static far force require starts that obey a constraint reaching to infinity (a discrete Gauss law); free starts exclude it.
- *Smallest example:* whole numbers on links with a conserved charge at cells, one dimension, then three.
- *Counterexample looked for:* a resting far force from finitely many changed cells. C1 excludes it for resting backgrounds; moving backgrounds are open.
- Then ask whether detectors survive under the constraint. *Stop* if the constraint must be put in by hand in every example: then gravity needs a restriction on starts as an extra premise.

## 6. Strongest objections
- **B1** is nearly trivial. Its force is only to show that the integrated hypothesis needs a universal clause. A defender will say "observable world" means the sectors observers use.
- **C1** concerns prepared devices at q = 2 in empty space, not self-sustaining observers.
- **C2** treats evenly counted states, which resemble infinite temperature. Real gravity acts far from there.
- **D1** leans on an extrapolated simulation law and on the recorded iron limit, which uses only the measured part of the nuclear data.

## 7. Questions for the web
1. Present composition of cosmic rays above 100 EeV, and published limits on quadratic dispersion with heavy nuclei.
2. Published statements that finite local automata limit quantum computers ('t Hooft, Aaronson and later), with numbers.
3. Shortest range at which 1/r² gravity is confirmed, and the final Gravity Probe B figure.
4. Known no-go statements for shadow or entropic forces in reversible equilibrium.
5. Heat conduction and sound speed in the three-dimensional rotor lattice.
6. Gravity-free or two-speed "toy universes" with observers in the anthropic literature.

## 8. Files
`Adjoin.lean`, `Apart.lean` (core Lean), `NoAttraction.lean` (Mathlib): standard axioms only, no `sorry`. `check.py` (12 s, uses `inv.py`, `rotor.py`) ends "all as expected".
