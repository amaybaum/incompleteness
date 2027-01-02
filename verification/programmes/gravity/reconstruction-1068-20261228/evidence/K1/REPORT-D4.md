# Critic K1 on direction 4 (responding space)

Program: `k10.py`. "Paper": derived by hand here. "Recalled": from memory, unchecked.

| Claim | Verdict |
|---|---|
| Theorem 1, one cone | Proof WRONG at the decisive step; statement in PROOFS false; TRUE with one added hypothesis and a new proof |
| "One speed is a consequence of self-sourced energy" | Too strong: most of it sits in M and U |
| Theorem 2, metric shifted | CORRECT; "space must respond" says more than is proved |
| Uniqueness | Smaller class CORRECT; full version textbook, needs more postulates |
| Theorem 3, first law | CORRECT; textbook method, with F2 inside |
| Net with ticks | Conclusion right, reason WRONG |

## 1. The one-cone theorem

**The gap.** The proof reverses two kinds with p_a = f, p_b = −f. It calls both states allowed because the *total* momentum stays zero. But it isn't shown that the constraint concerns total momentum. With two cones, order-independence gives

V(Z) + γ_a p_a + γ_b p_b ≈ 0.

The two states then belong to different Z. That p_a isn't a function of Z stays true: three conditions act on six components. Applied to *one* kind, the same reversal would "prove" γp = 0.

**A valid proof (paper; bracket checked numerically).** Preserve this new constraint, smeared with ξ. Each kind contributes its energy flow:

∫N ∂_i[(γ_a h_a + γ_b h_b)^{ij} ξ_j] + (stress terms without derivatives of h).

Use h_b ≈ −h_R − h_a. What remains is (γ_a − γ_b)^{ij} ξ_j ∂_i h_a, plus terms of Z and of point values. At fixed Z and fixed point values, ∂h_a can still be chosen freely. So γ_a = γ_b, unless the energy of each kind is itself fixed by Z. ∎
(Two scalar kinds, speeds 1 and 0.6: bracket and formula both give 283.554871. Without the flow part: 167.)

**The missing hypothesis is essential.** *Counterexample to the version in PROOFS:* two worlds side by side. Each has its own metric, general relativity, matter and speed. Push both with one N. The total h vanishes, the order doesn't matter, and S0, U, M, C and R as listed there all hold. Preservation then forces h₁ ≈ 0 and h₂ ≈ 0 separately. Two cones survive.
REPORT's phrase "no further constraints on matter" does exclude this. State it exactly:

> *The total energy density is the only scalar condition at each place; it isn't a sum of parts that vanish separately.*

**How much is assumed?** Much. M says that for *every* slice and *every* kind the push gives energy flow = γ × momentum, with no term proportional to h_a. In space-time language, the push is upright in the metric of each kind.
*Lemma (paper):* if two Lorentz metrics have the same upright direction for every slice, they are proportional. *Proof.* G₂G₁⁻¹ then has every covector of an open set as eigenvector. ∎
So when the kinds have space-time metrics, one cone follows from M on all slices **without S**. M and U together say: *no kind can tell how the slice is tilted.* That is one principle of relativity for all kinds.

**Two cones with order-independent pushes**

| World | What fails |
|---|---|
| Two separate worlds | the added hypothesis |
| Clock field that marks rest | U |
| Two metrics that act on each other, one per kind (recalled) | upright push, M |
| Fixed preferred frame | S |

So "only if no field marks rest" is nearly circular: two unequal cones mark a state of rest themselves.

**Known?** Barbour, Foster and Ó Murchadha derive a common cone from preserving constraints (recalled). Hojman, Kuchař and Teitelboim give the frame. Schuller's closure programme starts from the matter's cone, as input. Not new in substance, but usefully sharp.

**Value for #2030.** A common speed is protected if all kinds share one push, one energy condition and direct reading of the field. Tuning is replaced by a relativity principle.

## 2. The metric theorem

**Correct;** I checked both steps.

**What it proves:** the constraint P must relabel g correctly. **What it doesn't prove:** that matter bends space.
*Example (argued):* add a field λ that multiplies the whole curvature tensor of g. Matter reads g directly. The law is covariant and the metric is a variable, yet space stays flat for all matter; only λ responds. So "responding space is forced" needs the extra clause of section 3: *the metric and its partner are the only responding variables.*

The place-and-clock trap is right and valuable.

## 3. What is textbook

The published list (Kouletsis, section 2) has six postulates: lapse–shift form; the algebra holding *strongly*; correct relabelling of g; g changing only at the pushed place; reversibility (redundant); order-independence. Two points for D4:
- D4 proves closure only on allowed states. That text calls the strong form an extra assumption. D4 must add it before quoting uniqueness.
- The algebra alone has infinitely many solutions. The fourth postulate selects general relativity; U contains it.

## 4. The first law

**Correct.** I re-derived each step. For b = −1/(16πG) it gives K = 1/(8πG).

**"Doesn't imply general relativity" is right:** for k quadratic in π, the static solutions with π = 0 are the same for all λ.

**Is it assuming K?**
- In content, yes: K = −2b. For matter at rest and π = 0, h = 0 *is* the field equation b·R + ρ = 0: the static law of gravity (**F2**). So F1 is derived from F2, by the standard Regge–Teitelboim and Sudarsky–Wald argument.
- New at most: which hypothesis enters where, and that k is arbitrary.

**The converse is overstated.** That one K requires *linear* curvature isn't proved. *Counterexample (paper):* h = k + √g(bR + αR²), vacuum, π = 0. The static holes have R = 0, the allowed changes keep R = 0, and dE = −2bκ dA still holds.

## 5. The net

Order-independence is free, and tick pushes commute: both right. **But commuting isn't "the wrong algebra".**
- In the flat trap world, pushes counted in ticks commute too. The other algebra appears only for pushes in proper time at right angles to the slice.
- General relativity with dust has commuting constraints as well (Brown and Kuchař; recalled).

So commutation neither supports nor excludes gravity. The real defects are those D4 lists: no generator, recorded heights, no distances as variables.

## Level
Theorem 1, repaired: conditional, **not** level 6. Sections 3 and 4: known reconstruction. Inputs: F5 per kind (M), a relativity principle (U with M), F2 in section 4, continuum, and a generator that OI lacks.

## Biggest gap
Why should every kind of matter be blind to the tilt of a slice? On a net nothing explains this. So one limiting speed has moved into the hypotheses.
