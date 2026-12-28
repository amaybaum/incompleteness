# Critic K1 on stream C

Program: `k4.py` (25.7 s). "Paper" means derived by hand here.

| Finding | Verdict |
|---|---|
| D thermal no-go | CORRECT result, gap in the proof; closed and strengthened here |
| C equal action | CORRECT WITH A CHANGED STATEMENT |
| A waves and kinks | Formula CORRECT; "level 3–4" WRONG: level 2 |
| B top and inertial speed | CORRECT WITH A CHANGED STATEMENT |
| E energy flow | CORRECT; known in substance |

## 1. D: thermal states

**The gap.** ∂ₜ²C(x,0) = −Tδ is right. On a lattice it gives F′(s) = 0 only at squared lattice distances s = |x|². So "F is constant" doesn't follow.

**Exact repair (paper).** Take any s > 0 and a lattice point with |x|² > s. At c²t² = |x|² − s:

⟨ḟ_x(t)ḟ_0(0)⟩ = 2c²F′(s) − 4c²(|x|² − s)F″(s).

The left side is at most ⟨ḟ²⟩. Let |x| → ∞: F″(s) = 0 for every s. F is then linear and bounded, so constant.

*Consequence:* this uses no Gibbs state. **No stationary lattice state with finite ⟨f²⟩ and ⟨ḟ²⟩ has exact, decaying boost form,** not even equal action. So the exact version doesn't single out heat.

**Stronger approximate form (paper).** In a Gibbs state, for local readouts A and B, the time derivative of ⟨A_x(t)B_0(0)⟩ is ±T times the mean response to a kick (classical fluctuation–response identity). So:
- *Outside the cone of influence, thermal correlations don't change with time.*
- Suppose responses beyond speed v are negligible and correlations match F(x² − c²t²) with error ε. Then ε ≥ ½|C(y,0) − C(x,0)| for lattice points with y² = x² − c²t² and |x| > v|t|, |x| > c|t|.
- For v comparable to c, this is of order one at the correlation length, for any spacing.

It holds for **every** local Hamiltonian law. So the exit "another kind of energy function" is closed within that class.

*Checks.* Free chain, x = 1/m, t = 0.9x, C(x,t)/C(x,0):

| m × spacing | Thermal | Boost form needs | Equal action | Boost form needs |
|---|---|---|---|---|
| 0.2 | 0.961 | 1.776 | 2.240 | 2.735 |
| 0.0125 | 1.000 | 1.758 | 2.486 | 2.484 |

Interacting sine chain, 4,000 samples, readout sin f, t = 2: at distance 3, 0.0427 → 0.0418 ± 0.0009. At distance 1, inside the cone, 0.129 → 0.036.

**Known?** That heat has a rest frame is textbook. That only energy proportional to frequency is boost-invariant is Marshall and Boyer. The version for all interactions uses known tools; I haven't seen it stated for this purpose.

**Meaning for finite cell values**
- *Not covered as it stands.* Finite values and ticks have no p²/2 and no derivatives. A finite version isn't proved.
- *The even count over all states isn't touched.* With independent starting cells, correlations outside the cone of reach are exactly zero. The no-go is then empty.
- It could matter for a finite world held at a **fixed mean energy** whose long waves act like a Hamiltonian field. That is a conjecture.
- "Mechanism A is lost, except by tuning" says too much. D shows a state with a rest frame. C shows a shift of order h²T in one model. Neither gives a size for OI.

## 2. C: equal action

I re-derived S, the kernel, its transform, the Wiener step, monotonicity and G > 0. All hold. The continuum shifts 0.0617, 0.0207 and 0.00104 are reproduced.

**Error in wording.** "S leaves the *speed* alone if and only if n is the same for all modes" is false for the long-wave speed of one probe. *Counterexample:* M = m, n = 1 + ½(sech θ − 0.587 sech⁴θ). It's positive and not constant, yet the shift is 0. At M = 2m it's 3.6·10⁻⁵.

*Corrected:* S is constant in K if and only if n is constant. The long-wave speed is unchanged **for every probe mass M > m/2** if and only if n is constant. *Proof (paper):* expand in 1/M². With I_p = ∫n sech^pθ dθ, no shift means pI_p = (p+1)I_{p+2} for p = 2, 4, … These moments fix n.

*Limits:* order h², prescribed noise, one dimension, bare c supplied. The first sealed simulation failed; the weaker-coupling reruns came afterwards.
**Importance:** the best result of the stream. It ties one speed to one action, but as a condition, not a mechanism.

## 3. A: is level 3 justified?

**No.** The formula is right. My own static-chain solution gives 0.0560 for 1/18 (sine). For an asymmetric potential it gives 0.1444 at µ = 0.25, falling towards the predicted 0.1421.

But the quadratic difference term supplies the speed:
- Waves and kinks belong to one field with one coefficient c². Boost symmetry follows at once.
- **Finding B says so.** There, c_in = c_wave for every U if and only if the stiffness ratio u is constant. "The interaction depends on contents, not differences" *is* that constancy. Premise and conclusion are equivalent.
- In one dimension a term e(1 − cos f)f_x² isn't suppressed by µ. At e = 1, c_in² = 2.24c².

*Verdict:* level 2, now with a non-author check. It is robust in U only. For several fields the irreducible symmetry is a further input.

## 4. B: equal top speeds

**Correct:** first integral, averages, moment argument, 2.2402 and 8.886µ.

*Change:* equality needs both end vacua to have the same wave speed. The report omits this. In general c_top = min(u(f₁), u(f₂)) when u is larger inside. "Open set" holds only among laws with u(f₁) = u(f₂).
*Limits:* free steady kinks in the continuum; stability isn't shown.
**Importance:** a useful warning. Equal top speeds don't show a common geometry.

## 5. E: energy flow

**Correct,** including the clock ratio. It is the uniform motion of the energy centre, long known. In (ii), the list of kept vectors is a strong supplied premise. The report rightly calls E an equivalence.

## Biggest gap
No mechanism makes the stiffness independent of contents, or the hidden action equal in all modes. Each restates one common speed in its own class.
