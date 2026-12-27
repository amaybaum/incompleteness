# Return: Task A

## 1. Answer
**No, not in general.** b₀ = 2π/κ is exact for one chiral half in the linear flow (proved). For a smooth flow of finite width, b₀ shifts at relative order ε², with either sign (formal expansion, confirmed numerically):

Δb₀/b₀ = ε²(κ²v⁗ − 4κv″v‴ + 3v″³)/(144κ⁴) + higher orders, derivatives at the horizon.

The dispersion Ω² = k² − ε²k⁴/12 gives the same leading term. With both chiralities, even the linear flow shifts, by an amount that depends on the initial state.

## 2. Derivation

**(a) Linear flow, one chiral half.**
1. Take ω = vk + Ω(k), Ω odd, x = i∂_k, v = −1 + κx.
2. The stationary mode built from k > 0 is k^(−iω/κ) × (a fixed power of k) × e^{iS(k)}, with S smooth at k = 0.
3. At large |x| only k → 0 matters. The amplitude ratio between the two sides is e^{πω/κ}; e^{iS} drops out.
4. So R = e^{−2πω/κ} for all ω and ε. The behaviour at k = π/ε doesn't matter, provided only k > 0 is populated.

**(a) Linear flow, both chiralities.**
1. With z = k/κ, χ″ + (Ω²/k²)χ = 0. For Ω = k this has no mixing.
2. Dispersion mixes right- and left-movers: χ → αe^{iz} + βe^{−iz} as z → 0. Put ρ = |β/α|².
3. Each outgoing mode then contains both norms: R = (ρ + q)/(1 + ρq), q = e^{−2πω/κ}.
4. Hence **b₀ = (2π/κ)(1 − ρ)/(1 + ρ)**, never above 2π/κ.
5. For an adiabatic start, first order gives |β| = (κε)²/96, so Δb₀/b₀ ≈ −(κε)⁴/4608.
6. For the instantaneous ground state set at k = π/ε, |β| ≈ κε/8, so Δb₀/b₀ ≈ −(κε)²/32.

**(b) Finite width, limits −1 < v₊ < 0 and v₋ < −1.**
1. Put G = Ω/k and u = −i∂φ. At ω = 0 the chiral equation is (v + G)u = 0. The solution that decays inside is real, so R(0) = 1.
2. On the right, u → A cos(k₀x + θ) and φ → C = ∫u dx, up to a constant phase. Flux conservation gives b₀ = 4k₀C²/(|v_g|A²).
3. With both chiralities, (v² − G²)u = 0, and C² becomes ∫u·∫(−v)u. This includes the outside left-mover.
4. In k-space, solve W(i∂_k)u + g(k)u = 0. Leading WKB gives |u|² ∝ 1/W′, hence 2π/κ.
5. The next order multiplies |u(0)|² by exp 2F, with F = −(g″/W′)[W⁗/(24W′) − W″W‴/(6W′²) + W″³/(8W′³)].
6. Chiral: W = 1 + v, g″(0) = −ε²/12. This gives the formula in section 1.
7. Both chiralities: W = 1 − v², g″(0) = −ε²/6, plus the correction from the −v factor. The extra terms cancel, leaving the same formula.
8. Only g″(0) enters, so lattice and quartic agree at ε². They differ at higher order.

**(c) Fixed proper spacing.**
- Stretching space needs new sites, so k flows down from the cutoff. The free equation doesn't supply the state of the new modes.
- I used the continuum operator with periodic Ω on the whole k line, not a true site lattice.
- Ω vanishes at k = 2π/ε, where adiabaticity fails. A state started above that zero gives ρ → 1/2 and b₀ → (2π/κ)/3. H-Hawking (iii) must therefore start modes inside the first zone.
- Condition (iii) also chooses between −(κε)⁴/4608 and −(κε)²/32. "Ground state" alone doesn't.
- Even perfect adiabaticity at the cutoff doesn't remove shift (b).

## 3. Conditions used
| Condition | Line in *GR* |
|---|---|
| Freely falling frame, (i) | 674 |
| Ground state of cutoff modes, (ii) | 674 |
| Adiabatic cutoff dynamics, (iii) | 674, assumed there |
| Smooth geometry, (v) | 674 |
| Translation-invariant Ω(−i∂) on continuous x | not in the passages |
| Start inside the first zone | not in the passages |
| \|v₊\| > 2/π, so that k₀ < π/ε | not in the passages |
| Low-k incoming left-movers in their vacuum, (b) with both chiralities | not in the passages |
| Free massless field, 1+1 dimensions | question; *GR*'s horizon is 3+1 |

## 4. Strongest objection
*GR* calibrates on exact de Sitter (line 56), where shift (b) vanishes. What remains there comes from right/left mixing. It relies on defining "outgoing" at |x| → ∞, beyond the horizon.

A detector at rest at the centre may see something else. A formal contour rotation suggests slope 2π/κ to all orders in ε for an adiabatic state. My numerical test of that was inconclusive, so it is **not decided**.

Against (b): the expansion is formal, without an error bound. The shift is nevertheless non-zero in direct numerical solutions at finite ε.

## 5. What *GR* may and may not say
**May say:**
- In the 1+1 chiral model with linear flow, the slope is exact.
- In general the departure does not vanish as ω → 0. For smooth flows it is O(ε²), fixed by derivatives of v at the horizon.
- H-slope as an exact statement remains an assumption.

**May not say:**
- That the infrared limit removes lattice corrections.
- That (εκ/c²)²/9 (line 672) bounds the slope shift from H-Hawking alone. The flow T + 2T⁴ below gives ε²κ²/3, three times that. The bound needs v″, v‴ and v⁗ to be limited in units of κ.
- That these results settle the 3+1 de Sitter horizon. Transverse momenta, curvature, interactions and a true site lattice are untreated.

**What the chiral half leaves out:** right/left mixing, meaning ρ in (a) and higher orders in (b). At order ε² in (b) it loses nothing.

## 6. Numbers
κ = 1, T = D tanh(x/D), D = 0.3. Entries are (b₀/2π − 1)/ε².

| 1 + v | Predicted | Quartic, chiral / full, ε = 0.025 | Lattice, chiral / full, ε = 0.1 |
|---|---|---|---|
| T + T²/2 | +0.02083 | +0.02101 / +0.02102 | +0.02297 / +0.02278 |
| T | 0 | 0.00000 / −0.000003 | 0.00000 / −0.00003 |
| T − T²/2 | −0.02083 | −0.02065 / −0.02067 | −0.01711 / −0.01716 |
| T + 2T⁴ | +0.33333 | +0.33371 / +0.33410 | +0.32382 / +0.32400 |
| T + 0.4T² + 1.5T³ | −0.18933 | −0.19221 / −0.19249 | −0.21438 / −0.21430 |

- **Control that could have failed:** the last two flows test the terms separately. At ε = 0.05 the lattice gives +0.02147 / +0.02141 for the first flow, closer to the prediction.
- **A run that did fail:** my first lattice run had errors of about 6·10⁻⁵ in b₀/2π. Wider windows removed them, and three settings then agreed.
- **(a), chiral:** ln-ratio/(2πω) = 1.0000 at ε = 0.2 and 0.5.
- **(a), edge start:** 64ρ/(κε)² = 1.009 and 0.996 at κε = 0.1 and 0.05.
- **(a), adiabatic start:** 9216ρ/(κε)⁴ = 1.08 (quartic) and 1.19 (lattice) at 0.05. It scatters at larger κε (0.2 to 7.7), so this coefficient rests mainly on the perturbative step.
- **(a), start at 3π/ε:** ρ = 0.488 and 0.494.

Decisive script (quartic, chiral):
```python
import numpy as np
from scipy.integrate import solve_ivp
D=.3
def b0(e,a,b,c):
    def S(x): T=D*np.tanh(x/D); return T+a*T**2+b*T**3+c*T**4
    q=24/e**2; X0,X1=-1.6,12*D; k=np.sqrt(-q*S(X0))
    s=solve_ivp(lambda x,y:[y[1],-q*S(x)*y[0],y[0]],[X0,X1],
      [1e-60,k*1e-60,1e-60/k],method='DOP853',rtol=1e-12,atol=1e-200)
    u,p,C=s.y[:,-1]; k0=np.sqrt(q*S(X1)); C+=p/k0**2
    return 48*C*C/(e*e*k0*(u*u+(p/k0)**2))
for f in [(.5,0,0),(0,0,0),(0,0,2),(.4,1.5,0)]:
    v2=2*f[0]; v3=-2/D**2+6*f[1]; v4=24*(f[2]-2*f[0]/(3*D**2))
    print(f,(v4-4*v2*v3+3*v2**3)/144,
          [(b0(e,*f)/2/np.pi-1)/e**2 for e in (.1,.05,.025)])
```

## 7. Exposure
Written before opening TEXT.md: I knew the author's programme only in outline (quantum mechanics from an embedded observer, ħ tied to a de Sitter horizon), and didn't recall this passage. I knew the dispersive-horizon literature from memory (Unruh, Corley–Jacobson, Jacobson–Mattingly, Macher–Parentani, Coutant–Parentani–Finazzi, Busch–Parentani), which finds small deviations from 2π/κ. I recalled no published zero-frequency slope for this exact question. I used no website or other project file. I installed numpy, scipy, sympy and mpmath with pip.
