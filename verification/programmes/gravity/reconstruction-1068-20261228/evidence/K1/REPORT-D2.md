# Critic K1 on direction 2 (equal action)

Programs: `k8.py`, `k9.py` (10.8 s). "Paper" means derived by hand here.

| Item | Verdict |
|---|---|
| 1 Existence | Stationarity CORRECT; "equal action" needs a CHANGED STATEMENT |
| 2 Selection | CORRECT as computed; known in kind |
| 3 Equal charge | CORRECT; the comparison with E needs a change |
| 4 The price | Theorem CORRECT; its "meaning" WRONG in general: counterexample below |
| 5 Split speeds | Numbers plausible; conclusion only for density couplings |
| 7 Rounded rule | CORRECT for averages; not for single disturbances |
| 8 The ¼ term | CORRECT; textbook |

## 1. Is it really equal action?

exp(−αN) is exactly stationary; the proof is complete. The wording lacks two conditions.

- **The rule must be canonical.** The class asks only for kept volume and kept N. For such a rule |a|² is a norm, not an action, and N needn't come from a phase symmetry. The report's own examples are canonical.
- **It isn't the noise that stream C needs.** C needs energy/|frequency| equal and *positive* in both signs of frequency. Here it is +n in one band and −n in the other. So ⟨ψ(t)ψ*(0)⟩ vanishes outside the cone of influence; C's correlations don't. The headline "keeps equal-action noise" hides this.

*Say:* "equal norm, or equal signed action, in every mode". In ticks only the norm has meaning, as the report says. Proofs 6(a) and 6(b) on real waves are correct.

**Selection.** Supported. Heating to infinite temperature is known for driven systems. At one tenth of a tick the correlation stays at 0.277, so selection may be extremely slow.

## 2. Conversion and equal charge

**Correct.** For κ(ψ₂*ψ₁² + c.c.) I find N₁ + 2N₂ kept, volume kept, n₁ = 2n₂.

**Comparison with E: two different ratios are mixed.** E's ratio is energy per frequency *in one exchange*. D2's n is the *amount of noise*. In this example, at resonance, frequency is the only additive kept quantity, so E's ratio is common. The noise then has n₁ω₁ = n₂ω₂: equal energy, not equal action.
*Corrected:* both conditions hold together only if all frequencies are equal, but one exchange ratio doesn't need equal noise.

## 3. The price

**The theorem is right.** All steps check. "Linear" must mean complex-linear if the rule has no phase symmetry. Weak couplings only make the loss second order; integrable laws lose one-tick coherence too.

**"An interaction strong enough to matter kills long waves in a number of ticks" is false in general.** The report names the escape, "waves whose own sum is kept", but doesn't follow it up.

*Counterexample world.* Take the report's walk without mass. Let the nonlinear step act only on differences of neighbours: for δ = (ψ_x − ψ_{x+1})/√2, multiply δ by exp(−ig|δ|²) and leave the sum alone; even bonds, then odd bonds. It is local, one-to-one, canonical, and keeps N **and** Σψ. So exp(−αN) is exactly stationary.

| g (n = 1) | k | Fading per tick | Fading/k² | Fading/frequency |
|---|---|---|---|---|
| 0.3 | 0.049 | 0.00044 | 0.18 | 0.013 |
| 1.5 | 0.049 | 0.0020 | 0.83 | 0.06 |
| 1.5 | 0.393 | 0.137 | 0.89 | 0.5 |

Control: the ordinary phase step at g = 0.3 fades by 0.25–0.31 per tick at every k.

- *Selection still works.* From a coloured start at g = 1.5, the neighbour correlation falls from 0.40 to 0.014 in 300 ticks. The norm near k = 0 falls from 1.77 to 1.05.
- **The limiting speed isn't shifted.** Measured speeds fit c + 0.41k at g = 0.3, with c = 0.707, the free value. *Reason (argued):* a step that acts only on differences is orthogonal to the kept sum, so it enters at order k². Any two such kinds share c, but the next term depends on the coupling.

*Limits:* one dimension, one kind run. The waves have no mass, because a mass breaks Σψ. The common c is supplied by the linear step, as in stream C's finding A. The symmetry ψ → ψ + constant is an input.

*Sharper dilemma:* "If the rule mixes, every wave with k ≠ 0 finally fades. If its sum is kept, the rate is only of order k²." So the recommended question's "it can't be an equilibrium that mixes and is exp(−αN)" fails for massless waves.

At gn = 0.06 the one-tick factor gives 0.0054 per tick. The measured fading is 0.033, six times more. Losses add up coherently, so the one-tick factor doesn't set the rate.

## 4. Split speeds

The equal-mass row (0.052 ± 0.006) shows a split for unequal **density** couplings. They aren't boost-symmetric, so this doesn't test C. The scalar row is the relevant one. But its −0.005 has unequal masses, and spacing effects (m² up to 0.09) aren't separated.
*Verdict:* "equal action isn't sufficient for every interaction": shown. For boost-symmetric couplings on long waves: **UNDECIDED**.

## 5. OI's rounded rule

**Correct for averages.** x′ = A − y with y even and independent of A. So x′ is independent of every neighbour, exactly, for finite q. My own integral gives −0.1952 on y, so the nonlinear share is 0.962.

**What it means**

| Start (q = 2^16) | Neighbour | Earlier value |
|---|---|---|
| even count | 0.001 | −0.195 |
| values within about q/20 of the middle | 0.333 | −1.000 |

- *The cause is wrap-around at the edge of the alphabet,* not rounding.
- *Single disturbances do follow the wave rule at first.* A kick of 300 on a neighbour changes x′ by one third in the median. The 0.15% of cases that wrap cancel the mean exactly.
- *Published use:* *SM* §4.2 already separates linear operator, finite update and stationary law. Nothing published is refuted. But the wave law isn't the average behaviour of centred values under the even count. It needs small-amplitude states, and nothing shows that they stay small.

## 6. The ¼ term

**Correct:** I expanded it. The slope at N = ½ is −¼ classically and 0 with the term. This is textbook, for weak two-wave scattering. Quantum theory is used openly, for comparison only.

## Biggest gap
Massive waves: no protection from fading is known, and the common speed remains supplied.
