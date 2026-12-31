# XD4: opponent of D4, and the mechanism it left out

Research record by one AI agent. Nothing adopted. Tags [Lean] [proof] [finite] [numerical] [reading]. "Memory" = literature not looked up. Units: common speed 1, ħ = 1.

## 1. Answer
1. **D4's main sentence is too wide.** It holds for sound-like waves of an ordered medium, one per conserved label. It does not hold for particles that exchange a third wave with a coupling that does not die out. There vacuum fluctuations do pull the speeds together.
2. **The pull exists but is far too weak at weak coupling.** For two fermion species and one neutral scalar the gap shrinks like (energy)^(g²/24π²). With the coupling's own running it shrinks only like a 1/21 power of a logarithm.
3. **Quantum vacuum is not sufficient.** Two exact and two perturbative classes keep two speeds at zero temperature (section 3).
4. **Quantum is not needed for the averaged effect at one loop either.** What is needed is noise with the *same action in every mode, for all partners*. In the simplest exchange class classical laws cannot keep this noise; quantum theory keeps it with action exactly ħ/2. This is a real link between programme 1 and programme 4, but perturbative and one way only.
5. **No mechanism found here gives OI one speed for distinct species.**

## 2. The pull, derived (`flow.py`)
Species ψ₁…ψ_N (four-component fermions, own labels, speeds c_a), scalar φ of speed b, coupling g_a φψ̄_aψ_a. Let l = ln(start energy/energy).
- dc_a/dl = g_a²(b − c_a) / [6π² b (b + c_a)²]; db/dl = Σ g_a²(c_a² − b²)/(8π² c_a³ b) [proof; coefficients found in momentum and in position space, 50 random pairs agree].
- **Equal speeds are attractive from everywhere:** every speed moves into the range spanned by the others [proof; Lean `towards` for the fermion sign; 100 random starts].
- Near equality, in units g²/24π²: scalar to fermions 1 + 6N; **between two species exactly 1, whatever N is.** So more matter species do not help directly. More exchanged fields do.
- Coupling: dg²/dl = −(2N+3)g⁴/8π². Hence gap/gap₀ = (g²/g₀²)^(1/(3(2N+3))), for N = 2 the power 1/21.

| Case | Result |
|---|---|
| g² = 1, 28 decades, start 1 and 0.5 | gap 0.50 → 0.44 |
| coupling held fixed, g² = 1 / 4π / 24π² ≈ 237 | 10⁻²⁰ after 4737 / 377 / 20 decades |
| coupling running, N = 2 | 10⁻²⁰ needs g² to fall by 10⁴²⁰: never in practice |
| QED, same charge: rate 4α/3π (memory), one species running | logarithm 6.5·10¹²; agrees with the recorded 10¹³ |
| QCD, two quarks, Planck to 1 GeV (memory) | gap shrinks by about 5 only |

**Needed for 10⁻²⁰ in 19 decades:** a gap exponent of about 1.05 *throughout*. In this model that is g² ≈ 250, outside its validity, or some 250 exchanged fields with g² ≈ 1.
**General form** (memory, unitarity bound): at a scale-free quantum vacuum with one cone, the gap is governed by a spin-2 operator of dimension Δ ≥ 4. Δ = 4 only if the species do not exchange energy. So the pull is never repulsive near equality, and its exponent is Δ − 4. A critical point alone is not enough: for two-component scalars in 2+1 dimensions the exponent is about 0.015 (memory), that is over 1300 decades.

## 3. Where the quantum vacuum does not pull
**Criterion** [Lean `gap`, `closes`, `stays`]. Near equality gap = gap₀·e^(−R), R = total pull. The gap closes if R grows without bound. If R stays bounded, part of the gap stays for ever.
- **Quartic scalars, 3+1.** The pull starts at two loops, rate ⅔x² with x = λ/48π², two species. But x dies like 1/(10 l), so R ≤ x₀/15. With x₀ = 0.1 the gap shrinks by 0.7 % *in total* [rate computed; agrees with the known formula from memory; perturbative]. Interacting, zero temperature, two speeds for ever.
- **Phase waves of an ordered medium** (D4's rotors as a quantum system). Each label gives one wave, and symmetry allows only gradient couplings. In 3+1 these fade like powers of the energy, so R is finite [proof by power counting; textbook]. Speeds² = eigenvalues of (inertia⁻¹ × stiffness). **D4's S3 and S6 survive here, with corrected parameters.**
- **Two quantum liquids on a line** with density coupling g: (u₁² − u₂²)² = (v₁² − v₂²)² + 4g²K₁K₂v₁v₂ [proof, Lean `apart` for the algebra]. The coupling drives the speeds *apart*. Exact for the quadratic model; resonant extra terms are not covered.

## 4. Does the pull need quantum fluctuations?
**(a) Warm classical lattice** (`warmvac.py`). In the rotor model each speed² is an eigenvalue of the stiffness, because inertia is exactly 1. With density and current coupling and own labels, T = 0.3: speeds 0.877/1.410, 0.875/1.409, 0.875/1.409, 0.876/1.410 at box 4, 6, 8, 12 [numerical]. No drift with scale. At warm critical points waves are normally overdamped, so there is no cone to share (memory).

**(b) Classical zero-point noise.** Give a classical wave law random starts with action ½ in every mode.
- For bosons with triple couplings, the one-loop mean response is *identical* to the quantum one: the commutator of a product is F₁ρ₂ + ρ₁F₂ in both [proof]. F is the noise, ρ the response. The two differ in how noise is made: F₁F₂ classically, F₁F₂ − ¼ρ₁ρ₂ in quantum theory.
- **Stationarity.** Balance of splitting and merging reads s₂s₃ + κ = s₁(s₂ + s₃), κ = 0 classical, ¼ quantum. For scale-free noise of matter (s) and exchanged wave (m): κ = 0 forces s = 0; κ > 0 forces s = m = √κ [Lean `silent`, `both`]. The classical alternative is s = T/ω.
- **With silent matter the pull is gone.** For Dirac-type matter waves in a free field with zero-point noise, an exactly stationary classical state, d ln c/dl = −g²(2b² + ⅔c²)/[4π² b(b² − c²)²]. All matter only slows. Two species starting at 0.5b and 0.25b end at a frozen ratio of 1.65, not 1 [closed form checked by expansion].
- **Counterexample to a stronger claim.** If a classical law conserves total action, equal action per mode *is* stationary. In a test with f⁴ on sites the noise stayed for 400 to 800 time units even at strong coupling. With couplings on links it turned towards heat: slow waves rose from 0.5 to 1.1–1.5, fast ones fell to 0.42 [numerical, box 12, one start each]. So "classical laws cannot keep zero-point noise" is false in general. Whether such a law can also carry the marginal exchange that pulls is **open**.

**(c) Four-dimensional classical statistics.** The calculation in section 2 *is* one: speeds are anisotropy ratios, and the pull is the same for real, positive weights. Reading a direction as quantum time needs reflection positivity. That does not come free with a reversible law:
- *Theorem* [Lean `still`]. Finitely many states, uniform start, reversible law U. If the full records are reflection positive (Σ f·f∘U ≥ 0 for all f), then U = 1: nothing moves.
- Partial records may satisfy it. But then their correlations in that same time decay without oscillation [proof: powers of a positive contraction], so they show no waves. Such a system needs a time different from the law's own.

**Exact strength of the link.** Within weakly coupled triple-exchange laws, at leading order: a lasting pull at all scales needs scale-free noise in the matter itself; classical balance forbids it, quantum balance fixes it at ħ/2. This is not a selection of quantum theory. It fails outside the class, the quantum pull is itself too weak, and nature's one speed would have to be used as input.

## 5. Verdicts on D4
| Claim of D4 | Verdict | Correct wording |
|---|---|---|
| Species with own labels keep different speeds unless tuned | **too wide** | True for phase waves and warm sound-like waves; true for quartic scalars at weak coupling. False for particles exchanging a lasting marginal or strong coupling: there equality attracts, at weak coupling uselessly slowly |
| Number of long-wave speeds = number of conserved charges | restrict | Only in the ordered phase, weakly excited; without order the charges spread or fade |
| Conversion locks, S1, S3–S5 | stands | Locking merges species. Not refuted |
| "Unless parameters are tuned" | incomplete | A symmetry, or strong pull over many decades, also gives equality |
| "Nothing here is quantum" | stands | It also means the main quantum mechanism was not examined |
| S7, one speed 1/√3 | stands, calm only | At one loop each species is corrected by its own couplings; H-blind remains a premise |
| Warm rotors: two speeds "for ever" | supported | D4 had one box size; four sizes agree here |
| Bodies with different windings in one field, error vanishing with size | **mostly the same assumption** | See below |

**Bodies of one field.**
- A closed vortex ring has no conserved winding: it can shrink away. It also has no rest state. D4's smallest case does not test its question.
- A point-like body with conserved winding in 3D needs a field with several components. That gives several waves again, and their one speed is a symmetry assumption (one irreducible multiplet).
- By scaling, such a body needs a quartic gradient term, carrying *half* its energy at every size. If this term has its own speed c₄, then for a round body energy/(mass·c₂²) = 1/[⅓ + ⅔(c₂/c₄)²] [proof, scaling]. **The error does not vanish with size.** Its covariance is a second assumption.
- Honest exception: bodies held by a potential without gradients (steps on a line, charged lumps) do inherit the field's one cone. But all share one field and its label. A second independent label brings back a second speed.

## 6. What stays open for OI
1. **Symmetry:** one multiplet and an observer map that respects it (*SM* H-blind). A premise, not a mechanism.
2. **Strong pull:** all matter arises from one strongly coupled, scale-free vacuum lasting many decades. *Decisive test:* is the lowest Δ − 4 at least 20/(number of decades), about 1? And do species keep equal speeds when they leave that regime? OI has shown no such vacuum.
3. **Smallest new test:** a classical, action-conserving law with marginal exchange, noise on all partners. Does the noise last, and does the gap close with the quantum exponent? Success would break the link of section 4.

**Recommendation:** redirect. Do not pursue vortex rings. Correct D4's sentence. Keep weak running closed.

## 7. Strongest objection to this report
Sections 2 and 4b rest on lowest-order perturbation theory, just where the useful case is strong. The balance equation assumes random phases and resonant triples, and for fermions only the analogy is used. Nothing excludes a strongly coupled classical law with a lasting pull.

## 8. Files
`Pull.lean` (Mathlib, standard axioms, no `sorry`); `flow.py`, `noise.py`, `warmvac.py`, `long.py`; `check.py`, log in `check.log`. Dropped: a second test with real scalar matter, since its coupling is not marginal and shell results depend on the cut. My first guess that classical zero-point noise always decays fast was wrong for f⁴. One check first failed because its time step was too coarse.
