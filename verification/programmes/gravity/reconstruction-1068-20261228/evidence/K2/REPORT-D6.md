# Critic K2 on direction 6 (and K1's difference world)
Program: `f1.py`, 2.8 s.

## 1. Protection theorem: CORRECT
I checked every step.
- Volume and norm are kept at fixed s, so g_s keeps the even measure on spheres. Hence the disturbance has mean zero, doesn't correlate with s, and blocks are independent.
- The layer bound 4p, ε = 2Σ√p, and the constants ½ and 3/2 are right. |⟨φ,ρ⟩| ≤ ε²/2 even holds.
- Amplitudes needn't be bounded. Dimension and coupling don't matter. The noise must be this Gaussian (any strength).
- T2 is correct as a conditional statement. Forgetting is assumed.

**How much is put in?** "Σxʲψ kept in each component" *is* the result at k = 0. The rest is a Taylor expansion plus adding errors. So this is a clean stability statement for a supplied symmetry, not an explanation.

**Wording:** "don't fade" means loss → 0 at fixed k²t as k → 0. At fixed k nothing is promised beyond about k⁻ⁿ ticks.

**K1's world: CONFIRMED**, with my own linear part and now with mass 0.2. Loss after 30 ticks (g = 1.5): 5·10⁻²⁹ at k = 0; then 0.035, 0.142, 0.46 at k = 0.049, 0.098, 0.196, so ∝ k². The on-site control fades completely. *Correction to K1:* "a mass breaks Σψ" is wrong. A uniform mass rotation only turns Σψ.

## 2. Converse (T4): core CORRECT, headline too strong
**Proof:** right. D_k ≥ 0 is a trigonometric polynomial and D₀ = 0, so D_k = O(k²).

**Not needed:** one-to-one. Any finite-reach law that keeps the noise stationary will do; F then acts as an isometry, which is enough. "All waves" can also be weakened: one unfading component suffices for its own sum.

**Needed and to be stated:** finite variance; correlations independent of place; a readout linear in ψ, with mean removed; independent cells, or correlations that fall off fast enough.

**What it doesn't show.** The error bound is C|k|t. For t ≪ 1/|k| a wave moves far less than one wavelength. In that time Ω_k can't be told from Ω₀, so the theorem says nothing about propagation. It proves only this:

> *At k = 0 the sum follows a linear rule exactly, and the one-tick loss is O(k²).*

"Unfading means **free**" must therefore become "unfading means **linear at k = 0**".

**Real second-order waves: not covered in general.** For x′ = G(neighbours) − y with independent noise of equal strength in x and y, full strength at k = 0 forces ΣG = 0, so the sum obeys x(t+1) = −x(t−1). So no slow long wave of this kind exists in such noise. Ordinary thermal noise of a massive field is correlated between cells. The proof extends if S_k is invertible near k = 0 and correlations fall fast. For massless fields S_k diverges: open.

**Is it the most general result here?** Yes, in its corrected form, but the core is the equality case of Cauchy–Schwarz. The exact finite statement for Lean:

> *X finite, F: X → X a bijection, M: X → ℂ not identically zero. If |Σₓ M(x)\* M(Fx)| = Σₓ|M(x)|², then there is c with |c| = 1 and M(Fx) = c·M(x) for all x.*

That is a few lines. It becomes valuable **together with stream B**. The proof of Theorem 1b also covers E∘F = cE, since its steps ask only for zero or non-zero. So (paper, unreviewed):

> *For OI's rounded rule (c = 3, r = 1, q ≥ 6, large torus) under the even count, no non-constant readout with windows at most 2 wide along one axis keeps full strength at k = 0, even for one tick.*

This turns "no additive energy" into "every such long wave fades". It concerns the even count, not small-amplitude states. I would put this pair into Lean, not T4 alone.

## 3. "No force"
**T5: CORRECT** for t ≪ ℓⁿ.

**n = 1: explicit counterexample to freedom on the inertial time.** Two kinds; d₁, d₂ are neighbour differences. Generate the step by a|d₁|²|d₂|²/(|d₁|²+|d₂|²). It is local, one-to-one and canonical, and it keeps norms and sums. A packet alone moves freely. With a second packet beside it, packet 1 changes after ℓ² ticks by:

| Width ℓ | 8 | 16 | 32 |
|---|---|---|---|
| height 1 | 0.125 | 0.131 | 0.142 |
| height 30 | 0.125 | 0.132 | 0.141 |

(a = 1.5, no noise; alone: 0). The effect doesn't fall with width. So the Answer's "no force, no conversion" is **WRONG for n = 1**, although D6's section 4 allows for weak effects there. The effect needn't be weak. For smooth interactions it does fall. For n ≥ 3 the statement stands; n = 2 stays open.

**Does gravity fit the class? No.** Newtonian gravity turns the phase of matter by mΦ|ψ|², also for a uniform Φ. The electric potential does the same. This doesn't vanish as the matter wave gets long, so the k = 0 sum of matter doesn't follow a linear rule. And the long gravitational field is driven by total energy; it isn't free either. **So the class excludes gravity and electric forces on protected matter.**

**Is GR a counterexample to the converse?** No. It has no independent cell noise, so the hypothesis fails. But this shows the limit: "the price is freedom" holds for *exact* persistence in strong white noise. With weak noise ν and coupling g, one-tick loss is of order (gν)², while a packet of height a² ≫ ν feels gν·(a²/ν). Long life and strong force can then coexist *(argued)*.

**Better words:** "blind to uniform waves" or "coupled only through gradients", not "free".

## 4. #2030 and #1993
- **#2030, one limiting speed: nothing is explained.** All speeds sit in the linear part U(k). The theorem shows that this noise doesn't spoil a supplied equality (n ≥ 3; n = 2 with forgetting). For n = 1 the shift depends on kind: 11% and 27% of the curvature in D6's own run.
- **#1993, smallest length and universal action: no gain.** n sets no scale, only a power of k in cell units. Equal norm is put in as noise, and from unequal starts the class delays its equalisation for exactly the long waves that matter. D6 says so. Kinds that keep separate sums and separate norms needn't equalise at all.

## Importance
Good and clean, moderately new. Best parts: the order table and the corrected converse. Level 6 "for the class" is formally right but the class contains the symmetry.

## Required changes
1. Replace "free" as above; limit the converse to k = 0.
2. Drop "one-to-one"; list the noise conditions.
3. Restrict "no force" to n ≥ 3; add the n = 1 example.
4. Say that gravity and electric potentials are excluded.
5. Add the link to stream B.
