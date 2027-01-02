# Report C: one limiting speed

Started 15:34 UTC. Processor time 57 s of 135 s. Sheets 1–3 are sealed. The paper formulae came before the sheets, and all programs came after them. Proofs: `PROOFS.md`.

## Baseline and terms
OI has no complete interacting law; all results concern test worlds. Three speeds are kept apart.
- **Wave speed:** the coefficient of k² in ω².
- **Inertial speed:** c_in² = d(E²)/d(P²) at P = 0. For a wave it is the same number.
- **Top speed:** the largest speed of free steady motion.

## Main findings

**A. Equal long-wave speeds with a reason, in a quiet world.** *(W1; one dimension)*
- *Law:* a chain. Neighbouring contents f cost gradient energy only through their difference. An extra energy U(f) per cell is the interaction. It is arbitrary, with at least two nondegenerate minima. No symmetry of U is used.
- *Kinds:* small waves about each minimum, and kinks between minima. No symmetry exchanges them.
- *Statement:* every wave has long-wave speed exactly c. Every kink has c_in² = c²(1 − 4D/M) + O(µ⁴), with µ = (mass × spacing)/c and D/M = O(µ²). This holds for every such U. c is a free number, not one cell per tick.
- *Reason:* the interaction depends on contents, not on their differences. It fixes masses, but enters speeds only through µ². Energy flow is c² times momentum in every state.
- *Several fields:* it is enough that a symmetry of the *gradient part* acts irreducibly. U may break it completely, so the resulting kinds are no longer copies.
- *Check:* predicted 1/18 and 1/30 for (1 − c_in²/c²)/µ² in two potentials. Found 0.0548–0.0563 and 0.0327–0.0332. (sealed margin 5 %)
- *Status:* waves proved. Kinks derived on paper to first order, without a rigorous remainder, and confirmed numerically. **Level 2, awaiting a non-author check; I argue level 3–4 inside this class.** Conditional on a Hamiltonian law, µ ≪ 1, one dimension and a quiet start.
- *Strongest objection:* it is the known hidden boost symmetry of a two-derivative field. "One constituent" is route 2. The changed premise is that the second kind is a kink and the interaction is soft. A supplied irreducible symmetry for several fields is also an input.

**B. A state-dependent stiffness splits them, but not their top speeds.** *(W3; proved on paper in the continuum)*
- *Law:* inertia Z(f), stiffness Y(f), u = Y/Z, any U.
- *Statement:* c_wave² = u(vacuum). c_top² = min u along the kink's path. c_in² is a positive weighted average of u along that path.
- (i) c_in = c_wave for every U if and only if u is constant. One kink obeys E² = M² + c²P² if and only if u = c² all along its path.
- (ii) **Unexpected:** if u is larger inside the kink than in the vacuum, the top speeds agree exactly. This holds for an open set of laws, without boost symmetry. The reason: a kink carries a tail in the vacuum, and the tail cannot stay attached above the wave speed.
- *Example:* c_in² = 2.24 c_wave², yet the top speed is c_wave, reached at the finite momentum 8.89 m (c = 1). Pushing to twice that momentum gave no more speed: 1.006–1.014 while pushed, and 0.98–1.016 (mean 1.000) after release. Two windows after release exceed my sealed 1 % margin by 0.6 %. Before saturation, speeds follow the formula within 0.1 % from the second reading on. The first reading is about 5 % off and misses the sealed 3 % on slope; I blame the sudden start of the force.
- *Opposite case:* predicted top speed 0.447; the driven kink stalled at 0.296 (µ = 0.1) and 0.392 (µ = 0.025). The bound holds but is not reached.
- *Consequence:* **equal top speeds are weak evidence for one geometry.** Comparing rest energy with inertia is sharper.
- *Class:* necessary condition (constant u) plus counterexample (top speed ≠ inertial speed).

**C. Hidden noise: one speed needs equal action in every mode.** *(W2)*
- *Law:* probe kinds g_a with one *supplied* bare speed c, masses M_a and couplings h_a f g_a to a hidden Gaussian wave field f. The field has mass m < 2M_a and wave action n(q) per mode. Order h².
- *Statement:* Ω² = M² + c²K² − S. In rapidity, S is the convolution of n with a positive kernel whose Fourier transform has no zero. So S leaves the speed alone **if and only if n is the same for all modes**, meaning energy proportional to frequency. This holds for each M, m and h.
- *Splitting theorem:* if n falls with frequency, then c_a² = c²(1 + h_a²G(M_a)) with G > 0 strictly. This includes equal energy per mode, n = T/ω. The shift does not vanish with the spacing. Two kinds agree only on a tuned surface.
- *Numbers* (h²n(0) = m⁴, M = m, c = 1): equal energy gives +0.0193 → +0.0207 as µ falls from 0.4 to 0.05, against the continuum value 0.0207. Equal action gives −7·10⁻⁴ → −1·10⁻⁵, roughly as µ².
- *Direct simulation:* my first run failed the sealed test for M = 2m, 18–25 % off. I then lowered the coupling in the same world. The gap shrank to 7–9 %, then 2–4 %, as expected from the omitted next order. For M = m the weak-coupling run agrees within about 1 %.
- *Status:* proved on paper at order h² for a prescribed free noise field; computed. Negative class: *splitting proved in a class*.
- *Strongest objection:* no reaction of the probe on the noise. That equal action is the boost-invariant spectrum is known. I cannot check the novelty of the rest.

**D. Classical equilibrium can never look the same to moving observers.** *(proved on paper, exact)*
- *Statement:* take any Hamiltonian lattice law with energy Σp²/2 + V(f), any V, any dimension, in a Gibbs state with T > 0. If its spatial correlations are nonzero and decay, they are not a function of x² − c²t² outside the cone, for any c.
- *Proof in one line:* equilibrium rates at different cells are uncorrelated, so ∂ₜ²C(x,0) = 0 for x ≠ 0. A function of x² − c²t² must then be constant.
- The failure is of order one at the correlation length, however small the spacing.
- *Negative class:* impossibility for a state. It does not by itself prove split speeds.
- *Meaning for OI:* suppose OI's vacuum is hidden motion at classical equilibrium. Then mechanism A is lost, except by tuning. Remaining exits are a quiet vacuum, a long-lived state out of equilibrium, extra conservation laws, or another kind of energy function.

**E. One speed is the same as undisturbed energy flow.** *(proved on paper)*
- For two kinds with E² = E_a² + c_a²p², a collision that exchanges momentum q changes the total energy flow by (c_a² − c_b²)q. So the energy centre of an isolated system moves uniformly if and only if the speeds agree.
- With rich collisions, uniform motion of the energy centre even *forces* E_a² + p·Ap with one common A, so anisotropy is common too.
- On a lattice with rich collisions, exact uniform motion is impossible unless nothing moves. So this can only be a long-wave law.
- *Status:* an equivalence, **not a mechanism**. The premise is as strong as the conclusion. It gives a test without a metric. Rich collisions are assumed.

## Clocks and rulers
- A single kind of clock in an isolated sector cannot reveal a difference.
- Two kinds carried together can. Their tick ratio changes by (v²/2)(1/c_b² − 1/c_a²). This also singles out the state of rest.
- In A this ratio is constant up to order µ². In B and in thermal C it is not.
- So candidate C2 hides nothing once two kinds of clock exist.

## Failed or dropped attempts
- **C1, passing on whole contents:** not pursued. Near the empty state it again seems to mean one cell per tick.
- **C3, a stretched string:** transverse and longitudinal waves agree in every state only for the linear chain (P7).
- **A string whose hidden wiggles set the speed:** the equality is real, but in label space both waves move one label per tick. This is route 1 in disguise.
- **Energy flow as a mechanism:** became the equivalence E.

## Supplied inputs
- F1–F4, F6–F8: none. C *returns* equal action per mode as a condition.
- F5: no metric. C *supplies* the common bare speed c.
- F9: reversibility is a restriction of the test worlds; time is continuous.
- Not covered: spinors, force fields, gravity, more than one dimension for A–C.

## Where it stops
- A fails for thermal noise, for stiffness that depends on contents, for kinks whose moving width nears the spacing, and possibly for quartic interactions with noise in three dimensions. There the lattice may leave an unsuppressed split (argued, not calculated).
- For equal-action noise the starting state is special. Free waves keep it for ever. Collisions that change the number of waves are expected to turn it into equal energy (argued from textbook wave kinetics).

## Recommended deeper question
**Can a local, deterministic, *interacting* law keep hidden noise with equal action in every mode, stationary or very long-lived? If kinds convert into each other, must that action be the same for all?**
- This would tie one limiting speed to one universal action (#1993).
- *What would show it wrong:* a proof that every translation-invariant stationary state of such laws is an ordinary equilibrium state; or a chain in which equal-action noise decays at the lowest order of the interaction, however small the spacing.
