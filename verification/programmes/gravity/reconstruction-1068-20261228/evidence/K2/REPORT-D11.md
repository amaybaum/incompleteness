# Critic K2 on direction 11
Programs: `j1.c` (own version of law 3), `j2.py`, `j3.py`, `j4.py`; 28 s.

## Verdicts
| Claim | Verdict |
|---|---|
| T1 impossibility | **CORRECT**; can be made much stronger |
| T2 carried residue | CORRECT; "60 times" depends on the wavelength |
| T2 memory bound | CORRECT WITH A CHANGED STATEMENT |
| Law 3: one-to-one, local, exact energy | **CORRECT** |
| Law 3: only energy and momentum kept, so one isotropic speed | **WRONG as stated**: three hidden kept numbers |
| T4 | CORRECT |
| "Nothing makes energy a source" | CORRECT; can be sharpened |

## 1. Impossibility theorem
I checked every step. The trace has at most K² terms (Parseval). Growth is excluded for fractional leading powers. The limit t → ∞ works for all directions at once. Uniqueness of finite sums of exponentials closes the proof.

**Exact hypotheses**
- Needed is only that the *characteristic polynomial* of T(k) has whole-number coefficients.
- "No growing waves" can't be dropped. *Counterexample:* x′ = S(x) − 4x − x_before in d = 3. There cos ω = Σcos k_i − 2, so ω ≈ |k|: one isotropic speed 1. Short waves grow.

**Stronger.** A monic whole-number polynomial in e^{ik} whose roots all have modulus ≤ 1 is a product of cyclotomic polynomials of monomials (Kronecker's theorem in several variables; Boyd, Smyth, *from memory*). Hence:
> *Every eigenvalue is 0 or satisfies λ^N = e^{ik·s} for one N and whole vectors s. After N ticks every surviving wave, long or short, has been moved by a whole vector.*

So there is no dispersion at all. Test: of 8,748 two-number rules in d = 2 (coefficients −1, 0, 1), 36 have no growing waves; all 36 are pure shifts. The control ½S − x_before stays bounded and is isotropic.

**Reach theorem.** That theorem says an isotropic speed lies below the reach in almost all directions. T1 says whole numbers leave only shifts. So isotropy needs slowing by averaging, and averaging needs fractions.

**OI's 1/3.** This is the best reading: with a linear rule, the fraction is *forced* by isotropy. Exact values then need ever finer fractions, and rounding them costs the energy. OI's rounded rule itself isn't covered, since it isn't linear.

**Lean.** Not the general form (Puiseux series, or a deep theorem). The finite core suits it well:
> *(a) Let a: Z^d → Z have finite support and |Σ a_s e^{ik·s}| ≤ K for all k. Then Σ a_s² ≤ K².*
> *(b) Let d ≥ 2, a unchanged under all permutations and sign changes of the axes, and |Σ a_s e^{ik·s}| ≤ 2 for all k. Then a_s = 0 for every s ≠ 0.*

*Proof of (b).* By (a), Σa_s² ≤ 4. The orbit of s ≠ 0 has at least 2d members. For d ≥ 3 that is at least 6: impossible. For d = 2 it must have 4 members with a = ±1, and nothing else is left. At k = 0 the sum is ±4: contradiction. ∎
*Meaning:* the rule x′ = Σa_s x_s − x_before has no growing waves exactly when |Σ…| ≤ 2. **So no cube-symmetric whole-number rule of second order carries waves without growth.** This is the statement I would formalise.

## 2. Residues
Own run (32³, rough start): total 0.0734 without and 0.1479 with carry. Heat per wave follows (2/27)(2 − 2cos ω) in all well-filled groups, for example 0.0424 against 0.0427, and 0.2509 against 0.2491.
- *Change:* the gain is 1/(2 − 2cos ω) ≈ 3(λ/2π)²: about 44 at wavelength 24, about 175 at 48. "60 times" is an average. Put the formula.
- *Memory:* 1.58 bits per tick holds if a cell must show its own exact value from its own register. It isn't a general information bound: starting values plus a clock hold everything without growth, but can't be read locally.

## 3. The lattice gas
**Confirmed with my own code and my own permutations:** one-to-one, one step of reach, energy and momentum exact.

**Hidden kept numbers.** Every mover that carries P_x changes x by ±1. So
> **Σ(−1)^{x+t} P_x is exactly kept,** likewise for y and z.

In my run they stay at 214, −81, 48 from start to end; the staggered energy changes. The report found the parity trap in law 1 and missed this one. *(Known for lattice gases as staggered momentum, from memory.)*

It matters. With a uniform staggered background (stationary, ordinary momentum zero):

| Speed / 0.7559 | along x | along y |
|---|---|---|
| no background | 1.0073(4) | 1.0068(7) |
| staggered P_x | **1.0326(18)** | **1.0116(4)** |

So isotropy holds only if these numbers are zero on average. "All else is forgotten" is false.

**The unexplained 1%.** Partly wave height: the excess is 1.64(2)%, 0.72(4)% and 0.40(18)% for heights 0.12, 0.05 and 0.025 (λ = 128).

**Does it deserve "long waves with one speed"?** Only as "sound with one speed at a given filling". By the author's formula c runs from 0.58 (nearly empty) to 0.77 (half full). It is a property of the medium, not of the law.

**Known:** the type (lattice gas automata with several speeds), exact energy, sound, k² fading. **New:** little; the clear comparison with OI's needs is useful.

**What blocks light-like waves**
1. Linear and whole-number: only shifts (T1).
2. Nonlinear, in noise: stress fluctuates, loss ~k² (T4; one tick proved).
3. No waves in empty space; only pressure waves travel; speed depends on filling.

The fading estimates (0.1 λ² cells) are right.

*Not excluded:* nonlinear laws outside this gas class.

## 4. "Nothing makes energy a source"
Correct. Sharper: the stationary noise is a product over cells, so energies in different cells are uncorrelated at equal times. **In equilibrium there is no static field and no force between distant energies.** Exact energy is a candidate for a source, nothing more.

## New and important?
T1 is the most general result of this direction: it explains why whole numbers, linearity and isotropy exclude each other. As mathematics it is probably a corollary of known theorems. For this programme it is important.

## Required changes
1. T1: stronger form and the counterexample with growth.
2. Law 3: list the staggered momenta; restrict the isotropy claim.
3. "Sound at a given filling", with the range of c.
4. Residues: formula instead of 60; restrict the memory bound.
