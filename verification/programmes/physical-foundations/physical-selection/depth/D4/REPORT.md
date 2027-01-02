# D4 (priority 5): can species acquire a common limiting speed without assuming the symmetry?

Research record by one AI agent. No second reader. Nothing adopted. Tags [Lean] [proof] [finite] [numerical] [reading]; U universal in its class, C construction, O open. "Memory" = literature not looked up.

**Proposition.** In at least one candidate law, two interacting species acquire the same limiting speed through a common physical mechanism, without assuming the symmetry.
**Smallest example.** Two waves with speeds c₁ ≠ c₂ that turn into each other.
**Counterexample looked for.** Two fully interacting species, one law, one stable medium, no drift, two speeds for ever.
**Stopping rule.** An exact example of locking with its mechanism named, or a counterexample to each mechanism. **It fired: both were found.**

## 1. Answer
1. **Locking exists and is exact.** Waves that turn into each other share one speed at long wavelengths. Its square is the average of their squared speeds, weighted by inertia. No symmetry between them is needed.
2. **But locking merges species, it does not equalise them.** The number of long-wave speeds equals the number of separately conserved charges. Species that stay distinct by a conserved label keep different speeds, unless parameters are tuned.
3. **It is not a limit for everything in the medium.** Heavy partner waves, single constituents and hard-pushed bodies need not obey it.
4. **In OI's printed wave rule one speed has a different cause:** every kind reads only its nearest neighbours, never itself. This was on record (*SM* Lemma 4a). I found a weaker sufficient condition and a strict bound. It is a condition on all carriers, not a dynamical locking, and it fails in warm nonlinear surroundings.
5. **Nothing here is quantum.** All examples are classical.

## 2. Statements
**S1. One flow, one cone** [Lean `one_cone`, `speeds`, U]. Take a medium with any finite number of conserved densities, only one of which is a flow (it changes sign under time reversal). Its long waves, without friction, have only the speeds 0, c and −c. The other combinations do not travel. *Assumptions:* one line of motion, state at rest and unchanged by time reversal.
- So any mixture that shares only its momentum has one sound speed, whatever its constituents.
- A second flow allows a second cone. Second sound is an example (memory).

**S2. Exact gas** (`gas5.py`) [finite, C]. Five kinds on a line: A± with speed 1, B± with speed 2, R at rest. At a cell: A⁺A⁻ ↔ B⁺B⁻, A⁺B⁻ ↔ A⁻R, A⁻B⁺ ↔ A⁺R, and the same with full and empty exchanged. The law undoes itself. Of the sums of particle weights, exactly two are conserved: number and momentum.
- Predicted sound speed at half filling: √2 [proof]. Measured 1.4138 to 1.4145, whether only A, only B or only R is disturbed [numerical].
- **In empty space A still has speed 1 and B speed 2.** In the medium a marked front of B runs ahead at speed 2 and halves at every tick (0.49, 0.25, 0.12, …).
- This is a smaller relative of a recorded example with 34 kinds. It shows one sound and two particle speeds in one law, although all kinds convert.

**S3. Conversion network** [proof, U for this class; 300 random cases checked]. Waves θᵢ with inertia mᵢ, stiffness sᵢ and conversions of cost K(1 − cos r·θ), where r is a list of whole numbers.
- Around the calm state the massless waves are exactly the vectors v with r·v = 0 for every conversion r. These are the conserved charges. *Proof:* only they cost nothing at infinite wavelength; first-order perturbation then gives the speeds.
- One charge left: one cone, with **c² = Σ sᵢvᵢ² / Σ mᵢvᵢ²**.
- n charges left: n cones. They coincide only if n(n+1)/2 − 1 independent conditions on the parameters hold.
- A sector that converts with nothing has its own charge, so it keeps its own speed. This agrees with P4A B1.

**S4. Two waves, exact error** [Lean `locked`, U]. Equal inertia, conversion K. With a = c₁²k² and b = c₂²k² the lower branch satisfies (a+b)/2 − (a−b)²/8K ≤ ω² ≤ (a+b)/2. So the lock holds for k² ≪ K/|c₁²−c₂²| and is lost above.

**S5. The heavy partner is not locked** [proof, exact]. At small k its ω² has slope (c₁²m₂ + c₂²m₁)/(m₁+m₂); the light wave has (c₁²m₁ + c₂²m₂)/(m₁+m₂). The slopes add up to c₁² + c₂². They agree only if c₁ = c₂ or m₁ = m₂.
- **This is the counterexample asked for:** two kinds that convert completely, one law, one stable medium, no drift, two speeds.

**S6. Conserved labels** [proof, numerical]. In A + B ↔ 2C every kind takes part, yet two charges survive. With squared speeds 1.5, 0.4 and 0.9 the two long-wave speeds are 1.179 and 0.702. Equality would need all three to be equal.

**S7. OI's wave rule** [proof; bound in Lean `group_speed`]. New = weighted sum over the six neighbours − past, with any number of kinds and any mixing that may differ between axes but not between opposite directions. The matrices are symmetric with sum M.
- Along the space diagonal every massless kind obeys ω = k/√3 at every wavelength. **So if each kind has the same speed in all directions, all kinds have 1/√3.** Equality between kinds is not assumed.
- In general, the squared speeds along the three axes, summed over all massless kinds, equal their number.
- If the mixing is the same along all axes (the form of Lemma 4a) and |mass number| ≤ 1, **no kind exceeds 1/√3 at any wavelength in any direction**, heavy kinds included.
- The first two points hold for smooth nonlinear rules around a uniform resting background, by linearising.
- *New against the record:* isotropy of each kind replaces the common factor assumed in Lemma 4a; the bound. Lemma 4a itself, with the tiny shift m²/6 for heavy kinds, is not mine.

## 3. Branches
| Candidate | What locks | What breaks it | Verdict |
|---|---|---|---|
| Law C, gas and T = {3} spins | nothing to lock: number, momentum and spin energy contain one flow, so S1 allows one cone; no spin wave | a lone gas particle has speed 1, sound 1/√3 | one cone, no second species [reading, S1] |
| Rotors, two kinds, energy exchange through differences only | nothing: both charges stay | – | **two speeds for ever**; 1.38 and 0.91 at T = 0.3 [numerical] |
| Rotors with conversion cos(θ₁−θ₂) | loss of one charge | S5; short waves | **locked**: 1.22 and 0.62 become 0.98 for both; also at T = 0.3 (0.94) [numerical] |
| Gas with shared momentum | one flow (S1) | lone constituents | sound locked, particles not (S2) |
| One exchanged energy | not enough by itself | rotors above; recorded example | refuted |
| Bodies in the locked medium | body consists of the locked wave | weak conversion | partly, below |
| OI's rule, no self-reading | equal reach per tick (S7) | warm nonlinear surroundings, further neighbours, self-reading blocks | holds in calm space only |

**Bodies** (`kink.py`) [numerical]. A 2π step pushed against friction follows the known one-field formula with c = 0.79 in the locked medium (measured 0.76 to 0.79; the shortfall grows with speed and also appears without conversion). Without conversion the two kinds of step follow 1 and 0.5. So waves and bodies of one locked field share a limit that belongs to neither constituent. With weak conversion (K = 0.02) the same push gave 0.98: the body broke the limit.

**Warm nonlinear law** (`warm.py`) [numerical]. I added g·Σ sin(neighbour − mean) to OI's rule. It keeps uniform shifts and reads no centre. In noise of width 1 the speed is 0.999, 0.995 and 0.967 of 1/√3 for g = 0, 0.1 and 0.3. The shift grows like g². So kinds with different interactions differ in warm surroundings, also without self-reading. One lattice size, few runs.

## 4. Would observers notice?
"All observers see one speed because all they use are collective waves of one medium" is honest under three conditions:
- there is only one conserved charge, or one flow;
- their matter is wide compared with the locking length;
- they cannot make single constituents or heavy partners.

These would reveal the medium: a k⁴ term of size (a−b)²/8K; a heavy kind whose rest energy and speed do not fit E = mc²; precursors faster than sound; transverse waves or second sound; a species with its own conserved label.

## 5. Assumptions
| Assumption | Mark |
|---|---|
| reversible finite-reach or energy-conserving law | motivated, part of the candidates |
| conversion that removes all but one charge | **extra**, and it removes distinct species |
| only one flow is conserved | extra; true in the gas by enumeration of local sums, not proved for all quantities |
| no self-reading, nearest neighbours, for every kind at the observer's level | extra; *SM* states that the microscopic rule does not hand it on |
| each kind isotropic (S7) | motivated by observation, not derived for multiplets |
| calm background | extra; a vacuum with strong fluctuations violates it |
| quantum in disguise | none used |

## 6. Strongest objection
Nature has several species with separately conserved labels (charge, baryon number), and their speeds agree very closely. S3 says that conversion cannot explain this for waves. S1 concerns sound, where one speed is unsurprising. S7 has the right form, but it needs a calm background and says nothing about blocks. So none of the three explains the observed common speed. S3 treats weakly excited waves; bound states of a strongly interacting medium are outside it.

## 7. What it changes for the central question
- **One speed as a universal effective property:** yes, in a limited sense. Different microscopic laws give one long-wave cone when only one charge or flow survives. The common speed is not universal: it depends on the law.
- **Selection of quantum behaviour:** none. The classical examples have it.
- **Reach of "inaccessible sectors do not matter":** a non-converting sector is invisible to these waves, so its other speed does no harm to them. Once observers can use it, two speeds show.
- **Sharper demand on a candidate law:** all lasting species must be large excitations of *one* surviving field, with their labels carried by shape (for example by windings), not by separate waves. S3 does not exclude this.

## 8. Recommendation
**Consolidate** S1 to S7. **Stop** conversion, shared energy and shared momentum as explanations for distinct species. **Continue only with one question:** can two bodies with different conserved windings in one locked field have the same limit up to errors that vanish with body size, in a warm background? Smallest case: vortex rings and phonons of the locked rotors in three dimensions. Stop at one body whose limit stays apart as its size grows.

**Literature to check** (memory): relative phase modes in two-band superconductors (Leggett); tuned equal speeds in two-component condensates (Weinfurtner, Liberati, Visser); emergent equal speeds near critical points (Chadha, Nielsen and later); mode counting in fluids. S1, S3 and S4 are probably known in substance.

## 9. Files
`Cones.lean` (Mathlib, standard axioms, no `sorry`); `check.py` ends "all as expected" (`check.log`); `gas5.py`, `rot2.py`, `kink.py`, `warm.py`. `NOTES-capacity.md`: unverified notes on the postponed questions. One threshold in `check.py`, for the first value of the B front, was a wrong guess of mine and was corrected after the run. Paper only: S3, S5, S7 except its bound, and the passage from laws to the equations in Lean.
