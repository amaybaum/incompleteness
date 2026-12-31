**1. Answer**

No: b₀ = 2π/κ is not exact in general.
- It is exact for one chiral half on exactly linear flow.
- For a smooth flow of finite width, b₀ = (2π/κ)[1 + ε²κq‴/144 + …]. Here q(v) = v′ is the flow gradient as a function of v, and q‴ is its third derivative at v = −1. Either sign occurs.
- For the full field on linear flow, b₀ = (2π/κ)/(1+2|B|²), where B is the cutoff-made mixing of right and left movers. This is never above 2π/κ.

Verdict: the "no" is computed, with counterexamples. The formulas are derived at physicist's rigour and checked numerically.

**2. Derivation**

Write g(k) = Ω/|k|, so g(0) = 1 and g″(0) = −ε²/12.

**(a) Linear flow, v = κx**

*Chiral half.*
1. The equation is ω − vk = k g(k), with x = i∂_k.
2. Its solutions are |k|^(−iω/κ−1) exp[(i/κ)∫₀ᵏ g dk′], with separate constants for k > 0 (positive norm) and k < 0 (negative norm).
3. The exponential is smooth at k = 0. An outgoing mode on one side of the horizon therefore needs the continuum combination (ik+0)^(−iω/κ−1).
4. So R = e^(−2πω/κ) for every ω, and b₀ = 2π/κ. No adiabatic condition enters.

*Full field.*
1. Each k obeys φ_kk + (Ω²/κ²k²)φ = 0. This mixes right and left movers.
2. Write the ground-state mode as A·u_R + B·u_L near k = 0, with |A|² − |B|² = 1.
3. With q₀ = e^(−2πω/κ), R = (|B|² + |A|²q₀)/(|A|² + |B|²q₀). This gives the formula in section 1.
4. B depends on how modes start:
   - *Instantaneous ground state at the zone edge k = π/ε:* |B| ≈ κε|g′|/(4g²), with g′ taken with respect to kε. For the sine, b₀ ≈ (2π/κ)[1 − (κε)²/32].
   - *Adiabatically corrected start:* |B| ≈ (κε)²/96, so b₀ ≈ (2π/κ)[1 − (κε)⁴/4608].

**(b) Smooth flow with limits v₋ < −1 < v₊ < 0**

1. Two incoming cutoff modes ±k* exist, with g(k*) = −v₊.
2. As ω → 0 the outgoing mode becomes a zero mode, (v + g(p))j = 0, with j → 2Re(C e^{ik*x}) on the right.
3. Matching norms gives 1/b₀ = |g′(k*)||C|²/(∫j)².
4. *Tanh flow,* v = [v₋ + v₊e^{μx}]/(1 + e^{μx}). In k-space this is a first-order difference equation. Taking the solution with minimal growth gives
   **b₀ = (2π/κ) coth(πk*/μ).**
   The deviation is positive and exponentially small, with no power of ε.
5. *General flow.* Then b₀ = 2π|ĵ(0)|², with ĵ normalised to δ(v+g). The second-order Wigner–Kirkwood expansion (textbook) gives b₀ = 2π[1/κ − g″(0)q‴/12]. In terms of x,
   q‴ = (v⁗v′² − 4v′v″v‴ + 3v″³)/v′⁵ at the horizon.
   It vanishes for linear and tanh flows, but not generically.
6. *Full field.* The same steps with g² − v² give an extra −ε²(κ²+v″)/48. Left-mover admixture gives +ε²(κ²+v″)/48. They cancel, so the ε² term is the same.

**(c) Stretching space at fixed proper spacing**

- Redshift empties the cutoff region, so modes must be supplied at k ≈ π/ε. The Ω(k) equation does not say in which state. This is an extra premise.
- In linear flow, H-Hawking (iii) limits B: the mixing after birth and the quality of the starting state. It gives "small", not "zero".
- In (b) with k* < π/ε, modes arrive from the uniform region. The ground state is then well defined there, but the q‴ term remains.
- For the sine, k* lies inside the zone only if |v₊| > 2/π.

**Simpler dispersion Ω² = k² − ε²k⁴/12**

- The ε² term in (b) is the same, because only g″(0) enters. The adiabatic (κε)⁴ term in (a) is also the same.
- What differs is k* in the exponential term, and the zone-edge term. There |B|²/(κε)² tends to 0.766 instead of 1/64.
- This dispersion has no ground state for k > √12/ε.

**What the chiral half leaves out**

It omits right–left mixing. That matters in (a), but not at order ε² in (b).

**3. Conditions used**

| Condition | Where in *GR* |
|---|---|
| Lattice frame is the freely falling frame | 674 (i) |
| Cutoff modes start in the ground state | 674 (ii) |
| Adiabatic cutoff dynamics (full field, linear flow) | 674 (iii) |
| Smooth geometry | 674 (v) |
| Exact de Sitter | 56 |
| State of newly created modes | not in the passages |
| Ω(k) acting on continuous x, so that ω is conserved | not in the passages |
| Limits v₋, v₊, with v₊ < 0 | not in the passages |
| Free field, one dimension | given by the brief |

**4. Strongest objection**

*Objection:* a real lattice of fixed proper spacing in stretching space must insert sites. It then has no exact stationary modes, so b₀ belongs to an idealised equation.

*What remains:* this is correct, and I did not treat site insertion. It limits any transfer to the substratum, in both directions. It does not rescue exactness within the question's model.

*Second objection:* the ε² term could be a chiral artefact. The full-field calculation answers this for the quartic dispersion. I did not run the full field with the sine on finite flow. There the argument is that only g″(0) enters.

**5. What *GR* may and may not say**

*May say:*
- For one free chiral half on exactly linear flow, the slope is exact in this model at any ε.
- For smooth flows, the departure at zero frequency is of order ε² times horizon-profile data. It is tiny when ε is far below the profile scale.
- On exact de Sitter, the full-field departure is of order (κε)² or smaller for the two starts treated here. It depends on the starting state.

*May not say:*
- That the shift vanishes as ω → 0, or that lattice corrections touch only higher coefficients. Line 90 makes that second statement only with H-slope taken as exact. This model does not supply that premise.
- That (εκ/c²)² with coefficient 1/9 (line 672) bounds every smooth flow. For μ = 1, ν = 3 below, the shift is 0.27(κε)². Line 670's formula with this dispersion would allow 1/6. The flow is only moderately smooth, so "≫ ε" matters.
- That κ alone fixes the correction. At order ε², two horizons with equal κ can have different b₀.

*Not decided:* the 3D lattice, interactions, site insertion, and the order-ε⁴ term on general flows.

**6. Numbers**

Flow: v = −1.3 + 0.6(1+e^{−μx})^{−ν}, ε = 1. The entries are b₀κ/2π − 1.

| μ, ν | κε | Chiral, cubic W | Chiral, sine | Full, quartic | Predicted |
|---|---|---|---|---|---|
| 2, 1 | 0.30 | 4.366e−4 | 2.838e−4 | 8.3e−4 | coth: 4.366e−4 (cubic), 2.838e−4 (sine) |
| 4, 1 | 0.60 | 2.999e−2 | 2.411e−2 | not run | coth: 2.999e−2, 2.411e−2 |
| 0.5, 3 | 0.093 | 2.483e−3 | 2.481e−3 | 2.488e−3 | ε² term: 2.527e−3 |
| 1, 3 | 0.186 | 9.44e−3 | 9.41e−3 | 9.51e−3 | ε² term: 1.011e−2 |
| 0.5, 0.3 | 0.041 | −1.587e−3 | −1.587e−3 | −1.587e−3 | ε² term: −1.569e−3 |

- **Control that could have failed:** the tanh flow (ν = 1) must show no ε² term. At κε = 0.075 the chiral residue is 4e−12. Norm conservation held to about 6e−11 in the chiral runs.
- **Failed run:** the full-field case μ = 0.25, ν = 3 overflowed and is not used.
- **Linear flow, full field, sine:** |B|²/(κε)² = 0.01565 (predicted 0.015625). With the adiabatic start, 9216|B|²/(κε)⁴ = 1.0000. Both are at κε = 0.025.

I installed scipy with pip, because it was missing. Decisive script (`work/short.py`):

```python
import numpy as np
from scipy.integrate import solve_ivp
# chiral, W=k-k^3/24 (eps=1): w f = -i(1+v)f' - (i/24)f''' ; v=-1.3+.6(1+e^{-mu x})^-nu
def b(w,mu,nu):
    v=lambda x:-1.3+.6*(1+np.exp(-mu*x))**-nu
    roots=lambda V:np.roots([-1/24,0,1+V,-w])
    k=roots(-1.3); k=k[np.argmin(k.imag)]          # only the decaying mode inside
    y=solve_ivp(lambda x,y:[y[1],y[2],24*(1j*w*y[0]-(1+v(x))*y[1])],(-30/mu,34/mu),
      1e-6*(1j*k)**np.arange(3),method='DOP853',rtol=1e-11,atol=1e-30).y[:,-1]
    k=np.sort(roots(-.7).real); A=np.linalg.solve([(1j*k)**n for n in range(3)],y)
    F=abs(A)**2*abs(k*(.3-k*k/8))                   # norm flux: -k*, low k, +k*
    return -np.log(F[0]/F[2])/w,(F[2]-F[0])/F[1]
for mu,nu in((.5,1),(1,1),(2,1),(4,1),(.25,3),(.5,3),(.25,.3),(.5,.3)):
    (b1,_),(b2,u)=b(2e-4*mu,mu,nu),b(1e-4*mu,mu,nu); a=1+1/nu
    kap=.6*mu*nu*.5*(1-.5**(1/nu)); q3=-mu*nu*a*(a-1)*(a-2)*.5**(a-3)/.36
    pred=1/np.tanh(np.pi*7.2**.5/mu)-1 if nu==1 else kap*q3/144
    print(mu,nu,"%.4f  b0*kap/2pi-1=%.3e  predicted=%.3e  unitarity-1=%.0e"%(kap,(4*b2-b1)/3*kap/2/np.pi-1,pred,u-1))
```

**7. Exposure (written before opening TEXT.md)**

From general training I know the author (Maybaum) argues that quantum mechanics and ħ come from tracing out hidden sectors, with a companion gravity paper. I know the dispersive and lattice Hawking literature (Unruh; Corley–Jacobson; Jacobson–Mattingly; Macher, Parentani, Finazzi, Coutant, Busch). It reports approximate thermality for κ far below the cutoff, with deviations depending on the near-horizon width. I recalled no published exact b₀ for this sine dispersion.
