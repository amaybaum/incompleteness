# Report D2: one action for every mode?

Start 15:50 UTC. Processor time 148 s of 300 s. Four sheets sealed before their runs. Proofs in `PROOFS.md`. Nothing here has been checked by anyone else.

## Answer
- **Yes, exactly.** A simple class of interacting local laws keeps equal-action noise at any strength.
- **Ticks can even select it.** If they destroy energy and leave one kept total, equal action is the only equilibrium.
- **But the price is high.** The same property makes every visible wave fade.
- **Conversion doesn't force one action.** Equal charge does.
- **One speed doesn't follow.**

So the route "one speed from one action" doesn't close in this class.

I use the critic's corrected version of C: a second-order shift is the same at all K if and only if n is constant. That was for a prescribed, free noise.

## Results

### 1. Which laws keep it *(proved on paper; elementary)*
Take complex contents ψ, a volume-keeping one-to-one rule and N = Σ|ψ|². The noise exp(−αN) is stationary for all α if and only if N is kept.
- Any mixture of local rotations, shifts and norm-keeping nonlinear steps qualifies. Nothing must be small.
- Every mode of every kind and band then has mean |a|² = 1/α.
- *Is it energy over frequency?* Yes, with **signed** frequency and in continuous time. Half the modes have negative energy, and for a symmetric spectrum the mean energy is zero. In ticks, frequency is defined only up to 2π/τ, so only |a|² has meaning.

### 2. Why it could arise *(conditional on mixing; computed)*
- If the rule mixes each shell of fixed N, every smooth start ends with equal action in all modes and kinds.
- With continuous time, energy is kept too. The equilibria then have two numbers (T, µ), and equal action is only the point T = ∞.
- *Computed,* one kind, start with 40 % neighbour correlation:

| Step | Correlation at time 10 | at time 400 |
|---|---|---|
| full tick | 0.006 | 0.002 |
| one tenth | 0.285 | 0.277 |

- With two kinds, starting actions 1.5 and 0.5 became 1.00 and 1.00 within about 20 ticks. Without conversion they stayed.
- *This is a mechanism with its own reason: the tick removes energy, the phase symmetry keeps N.* The size 1/α stays a free property of the start.

### 3. One action for all kinds? *(proved on paper)*
- Let Q = Σq_aN_a be the only kept charge. Then the action of kind a is proportional to 1/q_a.
- **Counterexample.** Two waves of kind 1 merge into one of kind 2. The law is local and interacting, and N₁ + 2N₂ is kept. An exactly stationary noise has n₁ = 2n₂. At resonance, frequency is passed on exactly.
- A second kept quantity gives a second free number.
- *Compared with E, claim 5:* E needs frequency to be the only additive kept quantity. Equal action needs the opposite: a kept **number of waves**, counted equally for all kinds. The two conditions exclude each other in a classical noise.

### 4. The price *(proved on paper; main new result)*
Same class; finite reach; noise exp(−αN).
- **Exact identity:** the mean response to a small kick is α times the correlation ⟨ψ(t)ψ*(0)⟩, at any interaction strength.
- **Theorem.** If the rule is nonlinear, waves lose coherence within one tick at almost every wave number. The average loss is the nonlinear share of one cell's variance.
- **Dilemma.** If the rule mixes, as selection in 2 requires, every mean wave fades to zero.
- For a local phase step the one-tick factor is (1 + ign)^−3 with two components. It is the same for long and short waves. (Sampling agrees.)
- *Computed:* with gn = 0.06, waves fade by 0.033–0.039 per tick, at k ≈ 0 and at k ≈ 0.4 alike. The free wave turns by only about 0.1–0.4 per tick.
- *Meaning:* an interaction strong enough to matter kills long waves in a number of **ticks**, not of wave periods.
- *Escapes:* very weak or soft couplings; waves whose own sum is kept; laws with a kept quantity for each wave number.
- *Objection:* mixing isn't proved for my rules. "Fades" concerns averages over the noise.

### 5. One speed under this noise? *(computed; negative)*
Two kinds, exactly stationary noise. Masses 0.1 and 0.3 unless stated. The split is the difference of the *shifts* of c² against the free values.

| Interaction | Split |
|---|---|
| density, equal couplings 0.06, with conversion | 0.038 ± 0.001 |
| same, no conversion | 0.043 ± 0.001 |
| density, couplings 0 and 0.1, **equal masses** | 0.052 ± 0.006 |
| scalar form, equal couplings 0.06 | −0.005 ± 0.001 |

- **Correction to my sheets:** the free c² are equal only at zero mass. At masses 0.1 and 0.3 they are 0.55 and 0.63. So only the equal-mass row is a clean test. It splits by nine errors.
- So equal action is **not sufficient** once the interaction acts. White noise has a nonzero density of N, and a density coupling feels its rest frame (argued).
- The scalar form, boost-symmetric in the continuum, splits about nine times less, but not zero.
- *Failed prediction:* I had sealed that equal couplings would protect the speed. The decision rule failed. I had also lowered the coupling after a first test, under a new sheet.
- *Limits:* effective speeds for 8–40 ticks. Fading is not small against the frequencies.

### 6. Real second-order waves *(proved in part)*
- No single-cell density in (f, ḟ) is kept by an interacting chain wave law. *(proved)*
- For the free field, total action has no finite-range density at all. With mass it has one with exponential tails. *(proved)*
- Textbook wave kinetics: equal action is stationary **if and only if every real process keeps the number of waves.** One process that emits or absorbs a wave excludes it. *(argued)*
- So light coupled to matter can't have it as a classical equilibrium. If wave-making processes have amplitude ε, it lasts about 1/ε².
- I found no full theorem for all finite-range densities of interacting laws. This stays **open**.

### 7. Whole numbers and finite alphabets *(proved on paper)*
- Unlike energy under rounding (B, theorem 1), N **can** survive. Example: ψ → i^{|ψ|²}ψ on whole complex numbers, with shifts and exchanges of kinds.
- But a *linear* whole-number rule that keeps N only permutes places, up to a unit factor. Its waves move whole cells per tick, without mass or adjustable speed.
- For any one-to-one rule on a finite alphabet, the even count over all states is white and stationary without any N. The alphabet sets the size.
- **Consequence for OI's rounded rule** (q = 2^16, d = 3, even count). Centred cell values can't follow the wave rule on average. The one-tick coefficient on the earlier value is −0.195 instead of −1; on each neighbour it is exactly 0 instead of 1/3. 96 % of the variance is not linear.
- So the even count over **all** states isn't a vacuum for waves of these readouts. *Objection:* other readouts or a restricted set of states may do better.

### 8. Is it like ħ? *(on paper)*
Not in the decisive respect. For two-wave scattering, the quantum rate has one extra term, ¼(N₁ + N₂ − N₃ − N₄). It exactly cancels the fading of a particle in the vacuum. Classical noise lacks it. It has the right fluctuations, but it doesn't leave particles alone. The mean energy per pair of bands is also zero.

## Has the action been supplied?
- **Supplied:** the complex structure, meaning a phase symmetry common to all kinds with equal charge. That is close to a common count of action (**F8 in weak form**).
- **Supplied:** the size 1/α, by the start or by the alphabet.
- **Not supplied:** equality over modes. It follows from N alone being kept.
- F4 and F1–F3, F5–F7 aren't used as premises. The free speeds in 5 are chosen by hand. One-to-one rules and ticks restrict the test worlds (F9).

## Level
- Results 1 and 2: level 2 (existence), awaiting a non-author check.
- Result 3: counterexample and necessary condition.
- Result 4: impossibility for the stated class.
- Result 5: counterexample to sufficiency.

## Recommended next question
**Which feature of a deterministic local law can give the missing ¼ term: noise that acts on visible waves without making them fade?** By result 4 it can't be an equilibrium that mixes and is exp(−αN). The candidates are a hidden state that isn't an equilibrium, and an observer whose waves are not averages of cell contents.
*What would show it hopeless:* a proof that in every stationary state of a local interacting law with free starts, mean waves fade at a rate per tick set only by the coupling.
