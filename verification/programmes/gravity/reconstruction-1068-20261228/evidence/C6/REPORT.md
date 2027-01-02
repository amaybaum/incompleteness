# C6: second check of K2 on direction 11

1.1 s; sheet sealed. Proofs: `PROOFS.md`.

## 1. Pure shifts: CORRECT, now with an elementary full proof
**Theorem S.** *Hypotheses:* d ≥ 1; the coefficients of the characteristic polynomial of T(k) are finite sums of whole-number multiples of e^{ik·s}, s ∈ Z^d; for every real k all eigenvalues have modulus ≤ 1. *Claim:* for one N each eigenvalue is 0 for all k, or λ^N = e^{ik·S} with whole S.

*In plain words:* after N ticks every surviving wave has only been moved by whole cells.

- *Idea.* The nonzero eigenvalues have a whole-number product bounded by 1, so all have modulus 1. The trace never has more than K² terms, so wave velocity takes at most K² values; being continuous, it is constant.
- Boyd, Smyth not needed.
- *Check:* all 531,441 two-number rules in d = 1 with coefficients −1, 0, 1. The 41 classes without growing waves are pure shifts. The ½ control fails.

**Finite core:** (a), (b) CORRECT.

**Meaning.** A linear whole-number law with finitely many registers per cell and no growing waves can't carry one isotropic speed (d ≥ 2), nor a massive wave ω² = m² + c²k² (any d). Rules periodic in cells or ticks are included. Growing registers, fractions, arithmetic mod q and nonlinear rules aren't.

## 2. Staggered momenta: CORRECT; I missed them
Every mover carrying P_x changes x by one, so Σ(−1)^{x+t}P_x is kept.
- **General:** for every gas on the cubic net with step entries −1, 0, 1 and momentum proportional to step. One-to-one plays no role; other collisions don't help.
- **A changed step rule removes them:** add double steps along the axes, or carriers that sometimes wait. A scan of a 24³ torus finds 3 extra one-body kept numbers for law 3, 0 after either change.
- *Simulation (d = 2, 200 ticks):* constant without double steps; with them 2,572 falls to 16.
- Many-body kept numbers aren't excluded.

## 3. Answers I would sign
**Direction 11.** Whole numbers, linearity and isotropy exclude each other. A linear whole-number law with finite memory and no growing waves only shifts its waves by whole cells. It has no isotropic speed in two or more dimensions, and no massive waves. Exact residues keep the energy, but registers showing their own value must grow.

A nonlinear law can meet the four points in a weaker sense. A known type, a one-to-one lattice gas, has exact, local, non-negative energy and two kinds that exchange it. Its long waves are sound. At a given filling, and with staggered momenta zero on average, measured speeds agree within about 1.5% in all directions tested. The speed belongs to the medium. A staggered background spoils isotropy; double steps remove these kept numbers. The waves fade like k², need a filled background and can't be light. Exact energy is only a candidate source: in equilibrium distant energies are uncorrelated, and no force between them arises.

**Direction 6.** If the interaction keeps, for each component, the sums Σxʲψ for j < n, uniform waves evolve exactly linearly, massive ones included. In Gaussian white noise, loss after t ticks is at most of order t²k²ⁿ. For n ≥ 3 this protects mass, inertia and supplied speeds without assuming forgetting. The symmetry is supplied; equal speeds aren't explained. Conversely, full strength at k = 0 in independent noise forces linearity at k = 0, not freedom. Waves are blind to uniform fields: for n ≥ 3 no force acts on the inertial time; for n = 1 an interaction remains. Gravity and electric potentials on protected matter are excluded.
