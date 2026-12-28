# N: does a local law permit gravity?
Proofs: PROOFS.md. Sheets: SEALED.txt. Programs: w1–w4.py, 16 s. One author, unreviewed, no novelty claimed. "Energy" = kept whole-number label per cell, not the generator, unless stated.

## Answer
**There is no general classical prohibition against reading energy from outside.** A one-to-one local law can do it from independent, unadapted starts, with no constraint written into the law (F5). **But gravity isn't reached:** in all my worlds emission proportional to energy is supplied, and the medium's own energy isn't read.
**A sharp prohibition does hold** when cells are free, energy is positive and energy generates the motion: then the interior stands still, also in discrete time and for irreversible laws (F2, F3).
**Seeing only part never improves a reading.** What helps is a hidden medium that carries the information.

## Baseline (records 01, 02)
Known: positive energy can't be read in all states if cells are free; constrained classes can read; a "leak" can restore a constraint, but was put in by hand.

## Findings
**F1. Readability costs freedom** *(proved; any state, any law)*. Mean square reading error ≥ the energy variance that is still free, given everything else. So a reading better than √volume needs matter that is almost fixed by the rest of the world. *Partial observers:* with the same energy and places, discarding data never lowers the best error. *Objection:* elementary.

**F2. Free cells: exact or hopeless** *(proved; class: homogeneous local energy)*. Either no local change alters the total, or some state gives an error ∝ volume. With energy ≥ 0 and an empty state, the first case means zero energy. One hidden lump of energy M already gives error ≥ M/2. *Typical states:* for a one-to-one local law with finite alphabet and uniform independent start, the mean square error at one tick is ≥ c·volume **at every tick, for ever**, for every observer whose variables are local functions *(proved; uses the known theorem that such laws keep the uniform state)*. *Not covered:* long histories, other starts, infinite alphabets. *Overlap:* the worst case for positive energy is record 02.

**F3. Freezing without a Hamiltonian** *(proved)*. Hypotheses: free interior with ≥ 3 states; energy depends on the outside only; (S) every exchange of interior contents that leaves the energy unchanged also leaves the law unchanged. Then the interior stands still and never influences the outside. This covers discrete time, irreversible laws and unitary steps; for Hamiltonian flows (S) holds by itself. With homogeneous energy, F2 turns *any* error smaller than the volume into *exact* freezing. This is the classical counterpart of the locality result.
*Each hypothesis is needed, except that the first is untested here with (S) kept:* without (S), "energy = net outflow of a free link number" is readable in all states and moves; it has both signs. *Objection:* (S) is the assumption that energy generates motion. OI doesn't supply it.

**F4. Dimension limits for hot matter** *(proved; extends record 01 from bounded whole numbers to any finite variance)*. Let matter fluctuate independently from cell to cell. A homogeneous linear flux register for the **total** exists exactly for d ≥ 3, one for the **centre** exactly for d ≥ 5. In d = 3 a readable centre needs calmer matter: ∫S(k)/k⁴ finite. *Remark, no evidence:* cosmology knows the same integral for the gravitational potential.

**F5. Energy becomes readable without a constraint in the law** *(proved; computed under sealed sheets)*. Matter at rest emits a hidden medium in proportion to its energy. The medium spreads, isn't lost, and only its differences count.

| World | Start | Result |
|---|---|---|
| W1: medium diffuses (irreversible) | **every** bounded start; one uniform bound | flux → energy inside, minus the mean background. Largest error in 5 starts: 0.006 of 9 after 1,500 ticks |
| W2: medium is a wave (**one-to-one**), isolated matter | empty medium | flux → energy. Mean 8.89 of 9 on a finite net |
| W2 with noisy medium | independent, finite variance | error² ≤ const·surface at every tick |
| W2, **filled** world | independent matter | **fails at one tick for ever:** error² ≥ ½·variance·volume (predicted 0.514, computed 0.515 and 0.536) |
| W2, filled, patient observer | same | averaging over T ticks: error² falls like (R/T)² for d ≥ 3; computed 0.0003 at T = 400 |

*Mechanism:* a conserved medium, steadily fed, must flow out as fast as it is fed. The ground's heat flow reads its radioactive content in the same way. This gives the "leak" of record 02 a reason of its own: nothing in the law mentions a mismatch.
*Controls:* noisy wave (one tick) and lossy medium both failed, as required.
*Corrects a wider reading of record 01:* bodies don't need a pattern reaching to infinity in the start. It grows.
*Supplied:* emission ∝ energy (F6), hence Poisson's equation as static limit (F2). Real numbers. Matter at rest.
*Level:* 1, compatibility, for gravity; a counterexample to a universal impossibility of readability. *Strongest objection:* any kept label could be emitted instead of energy; nothing selects energy.

**F6. Attraction isn't implied by readability, but by reciprocity** *(known in substance; short proof)*. In W1 I made matter step along the medium's slope. Both signs work: bodies meet or part; the reading held (8.87 of 9 when they met). If instead matter and medium act on each other through one common energy function, and the medium's own energy is positive, like bodies always attract, ∝ e₁e₂/r in three dimensions. This is a scalar force, not general relativity.

**F7. In heat balance, reading freezes matter** *(proved; sampled in 24 cases without violation, but the bound was loose there: the tightened control didn't fail either)*. For this reciprocal medium at inverse temperature β and coupling κ, in any finite box: the mean energy variance per cell, given the medium, is ≤ 2d/(Rβκ²) in a cube of side R. In large regions nearly every cell is decided by the medium: full or empty. So reading and attraction in equilibrium cost the local freedom of matter. That is a freezing result that does **not** assume (S). *Objection:* it is the known instability of self-attracting matter in another form.

## The six published results (from memory; provisional)
| Result | Hypotheses → for OI |
|---|---|
| Gravitational closure | smooth 4-dimensional manifold: **open** (F5). Matter equations with one hyperbolic cone: **open**. Its requirement that energies can be distinguished is motivated by quantum matter: *hidden quantum use*. Diffeomorphism invariance: **open**. Common evolution of matter and geometry: **open** |
| Lovelock | Lorentzian metric: **open**. Four dimensions: **open**, assumed. Only the metric: **open**. Second order, covariant, divergence-free: **open** |
| Massless spin two (Weinberg; Deser) | Lorentz invariance, scattering theory: **open**, *quantum*. Massless spin-two wave: **open**. Coupling to total energy, own energy included: **open**; violated by W1–W3 |
| Thermodynamic gravity | Horizon first law, Unruh temperature, entropy ∝ area, conserved symmetric source: **open**, *quantum*, F1/F3/F4/F7 |
| Causality without boosts (1704.05071) | Translations, rotations: *exactly contradicted* by a net, approximately **open**. Two-mode spin-two field: **open**, *quantum* |
| Locality (1409.2509) | Local kinematics: **supplied** at micro level (free cells, posit viii); **open** for emergent places. Hamiltonian: **open**; the selected update is discrete. Universal coupling to total energy: **open**. Same time evolution, compatible locality: **open** |

Apart from micro locality, OI supplies none of the decisive hypotheses. So none of these theorems forces gravity in OI, and the last doesn't forbid it either.

## Ways out, each tested
| Way out | Verdict |
|---|---|
| Discrete time, irreversibility | *not enough*: F3 covers both, given (S) |
| Irreversibility against F2 | works (W1); not necessary (W2) |
| Emergent places as local functions | *not enough*: F2 |
| Non-local definition of places | works trivially: every quantity is its own flux by definition. Empty |
| Boundary storage | with free cells the shell at one tick is independent of the inside (record 02). It fills only through time |
| Restricted starts | work. Needed: finite noise and time, not a tailored pattern |
| Energy isn't the generator | works; it gives up exactly what makes gravity universal |

**Can a partial observer find gravity that the law lacks?** *Half.* In W2 the full law is a neighbour rule without constraint or action at a distance. If matter also responds, someone who sees only matter finds an inverse-square influence. He doesn't find universality, geometry or energy of the field itself.

## Where it stops
Matter at rest in the proofs; no measuring device or clock modelled; medium numbers unbounded; no geometry responds. The stream's success criterion (readable energy **and** responsive geometry) is **not met**.

## Failed attempts
- One-tick reading in a filled one-to-one world: my first idea was that W2 suffices. It fails.
- A finite-alphabet W1: not found.
- A lower bound on information loss for W1: not found; W2 shows that loss isn't necessary.
- Extending F2's typical-state bound to long histories: open.

## Recommended question
**Must a reciprocal, one-to-one, local law whose medium also feeds on its own energy freeze or collapse its matter?** That is: extend F7 from heat balance to motion, and add the medium's energy to the source. This joins F3 and F7 exactly where gravity differs from a scalar force.
*It would be shown wrong by* one explicit reciprocal local law with independent starts in which, over times ≫ R, the total energy, medium included, is readable with error² ≪ volume while matter keeps a fixed local variance per cell and moves.
