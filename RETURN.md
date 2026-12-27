## 1. Answer

**No, for every fixed local rule (proved).** No finite-range, translation-invariant count on the cubic lattice has a nonzero leading density independent of orientation. The same holds for weighted links of any length if Σ|w(v)||v| < ∞. Approximation is possible, at the cost of range and tuned weights. The spherical calibration of ħ and 1/4 doesn't need "area alone"; the local gravity argument does.

## 2. Derivation

Units: ε_lat = 1. Densities are averaged over the lattice offset, or taken at generic normals.

**Class P (patterns).** N = Σₓ f(pattern of Ω in x+B). B is finite, f is any real function, and f(empty) = f(full) = 0. This includes links, sites, corners, plaquettes and nonlinear rules.

1. For a plane with normal n, the pattern changes only at offsets n·v, v∈B.
2. So η(n) = Σₖ (tₖ₊₁−tₖ) fₖ, where tₖ are the ordered values n·v.
3. While the order of the n·v is fixed, the fₖ are fixed and η is linear in n.
4. Finitely many planes separate the orders. |n| is linear on no open cone. So η = c|n| forces c = 0. ∎

Rules periodic on a sublattice follow by averaging over the period.

**Class W (weighted links).** η(n) = Σ w(v)|n·v|.

1. With Σ|w||v| < ∞, η is the cosine transform of an even measure made of atoms at ±v/|v|.
2. That transform is injective on even measures (textbook). A constant belongs to the uniform measure, which has no atoms. So c = 0, also for signed weights. ∎
3. For w ≥ 0 with Σw|v| = ∞, N/A diverges. The borderline w = |v|⁻⁴ gives N ∝ A[ln(R/ε_lat)+O(1)]. Its leading term is isotropic, but its density depends on size.

**How close (question 2).**

1. Take N link lines, or N distinct difference directions in B. A generic great circle has at most 2N kinks, so it has a kink-free arc θ ≥ π/N.
2. There η = a cos(t−t₀). Comparing the midpoint with the ends gives relative error δ ≥ tan²(θ/4) ≥ tan²(π/4N) (proved).
3. Untuned Gaussian weights of range ℓ gave δ ∝ ℓ⁻² (computed, six normals).
4. The cost is couplings beyond nearest neighbours, chosen weights and a new relation between ε and ε_lat. The single-link reading (120) is given up.
5. If the range grows with R, more slowly than R, δ→0. That is a different rule for each size.

**Escapes that insert the area.** Weighting each crossed link by 1/(|n₁|+|n₂|+|n₃|) is exact at leading order. It uses the smooth surface's Euclidean normal, so the lattice doesn't supply the area law.

**Local response.** Where η is linear, ∫η dA depends only on the patch's boundary. A compact bump that crosses no kink therefore changes the area but not the leading count. Local dN/dA is then zero, not merely anisotropic.

**Conclusions (question 3).** Write N = k(S)A for shape S. The mean of η over a sphere is the same in every direction. So every class P count goes with area on spheres in the lattice frame.

| Conclusion | Surfaces needed | Weakest sufficient dependence |
|---|---|---|
| ħ (90, 166) | the exchange family at one horizon; spherical at 60–64 | dN/dA has a value there; its density isn't needed |
| ħ at all horizons (42, 774) | all compared horizons | equal dN/dA along each one's own exchange |
| 1/4 (336) | the same family | dN/dA = N/A at that horizon; for a laboratory ħ, also equal to the calibrating value |
| Black holes | shapes in the lattice frame | the same k(S), and shape-preserving exchange or a known dk/dA |
| Local gravity (176) | every patch and normal | η(n) constant, and δN = ηδA for local changes |

- **Black holes.** A Schwarzschild hole at rest works if its cross-section is a round sphere in the lattice slice. This is a premise; flat Painlevé slices satisfy it (textbook). Rotating or moving holes aren't decided. The area theorem (338) uses no count.
- **Local gravity.** Suppose the Jacobson argument is run with density η(n), and all stress tensors T are allowed.
  1. Then T(k,k)/η must be a quadratic form in null k, modulo the metric.
  2. So 1/η maps the finite-dimensional space of degree ≤2 functions on the sphere into itself.
  3. It therefore satisfies a polynomial equation and takes finitely many values. Being continuous, it is constant. ∎
  4. A nearly constant η gives approximate gravity with anisotropy of order δ.

**Density and change (question 4).** Let n(A) = kA₀ + λk(A−A₀) active modes.

1. The density is k for every λ. The slope is λk.
2. The calibration gives ħ = c³/(4Gσkλ). The entropy coefficient becomes 1/(4λ). A fixed set of links has λ = 0.
3. So density and change are independent data, and 1/4 needs λ = 1.

*The lattice supplies:* the crossing set, k(S), and N(λS) = λ²N(S) at leading order. So **if** the counted surface moves by dilation, dN/dA = N/A follows.

*Assumed:*
- the surface or the activity follows the state;
- dA/dE (first law) and the energy clause;
- σ is the same for added modes;
- cells that change sides add no entropy, or, at a fixed cut, the active number is proportional to A;
- smoothing below one mode.

## 3. Conditions used

- Single-link reading, cubic lattice, sphere in the lattice frame: 120.
- H-count, first law, first-order energy clause, smooth count: 58, 64, 68, 72.
- H-slope: 90. Symmetric rate ratio with shell weights: 102, 104.
- σ and ε² unchanged as the area changes: 114, 684.
- Same σ and ε at each horizon: 774.
- Translation invariance and finite range (or summable weights) of the count; arbitrary T; round black-hole cross-section in the lattice slice: not in the passages.

## 4. Strongest objection

"Boundary modes needn't be a fixed local rule." This is correct. Rules with growing range, rules using the Euclidean normal, state-dependent activity, disordered lattices and dynamical entropies lie outside the theorem. A single nonlinear rule of infinite range is **not decided**. What remains is that finite-range rules and summable link weights fail for any choice of weights. The local argument also needs a response that such counts lack on generic patches.

## 5. What *GR* may and may not say

**May say:**
- The link count goes with area for spheres in the lattice frame. This suffices for the lattice density in the spherical calibration, with the response assumed.
- No fixed finite-range count gives an orientation-independent density. For this class the question left open at 120 is closed negatively.
- Longer links can reduce the anisotropy, at the stated cost.

**May not say:**
- The lattice supplies an area law for arbitrary horizons, or Jacobson's local argument patch by patch.
- The definition ε² = A/N supplies the response.
- Rotating or moving black holes share the coefficient, without their shape in the lattice frame.

## 6. Numbers

Best weights found (numpy fit on a grid of normals; not proved optimal):

| Longest link² | Lines N | δ found | Proved floor |
|---|---|---|---|
| 1 | 3 | 0.268 | 0.072 |
| 2 | 9 | 0.076 | 0.0077 |
| 3 | 13 | 0.045 | 0.0037 |
| 6 | 37 | 0.014 | 4.5e-4 |
| 35 | 385 | 0.0024 | 4.2e-6 |

- The first row equals (√3−1)/(√3+1), as it must. From link² = 9 on, some fitted weights are negative.
- Gaussian range 1, 2, 4, 8: δ = 0.043, 0.011, 0.0026, 0.00065.
- |v|⁻⁴ tail: at R/ε_lat ≈ 10⁶¹ and 10³⁸ the logarithms are about 140 and 88. The two ħ values would differ by a factor of about 1.6.
- Record check: for n₁⁴+n₂⁴+n₃⁴ I get 1.8π/6π = 0.3 analytically. This agrees.
- Spheroid with axis ratio 0.5 along (001) and (111): k/k_sphere = 0.966 and 1.025. Direct count for (001): 0.966.

**Control that could have failed** (script below, a random nonlinear 2×2×2 rule):
- Direct/predicted density: 1.00002.
- Small bump: ΔA = 40.7, Δlinks = 0, Δpattern = 0.
- Large bump crossing kinks: ΔA = 2518, Δlinks = 4134, Δpattern = 4941.

```python
import numpy as np, itertools
C=np.array(list(itertools.product([0,1],repeat=3))); bit=1<<np.arange(8)
f=np.random.default_rng(2).random(256); f[0]=f[255]=0
def eta(n):
    t=C@n; o=np.sort(t)
    return sum((b-a)*f[((t<(a+b)/2)*bit).sum()] for a,b in zip(o[:-1],o[1:]))
def count(z):
    lo,hi=int(z.min())-2,int(z.max())+3; M=len(z)
    J=(np.arange(lo,hi)<z[:,:,None]).astype(int)
    links=sum(np.abs(np.diff(J,axis=a)).sum() for a in range(3))
    p=sum(int(b)*J[c[0]:M-1+c[0],c[1]:M-1+c[1],c[2]:hi-lo-1+c[2]] for b,c in zip(bit,C))
    return links,f[p].sum()
M=300; x,y=np.mgrid[:M,:M]; r2=((x-150)**2+(y-150)**2)/120.**2
for h in [0,5,40]:
    z=.2137*x+.3391*y+7.3+h*np.clip(1-r2,0,1)**3
    l,p=count(z); g=np.gradient(z); A=np.sqrt(1+g[0]**2+g[1]**2).sum()
    if h==0: l0,p0,A0=l,p,A; print(p/(M-1)**2/eta(np.array([-.2137,-.3391,1])))
    print(h,'dA %.1f dlinks %d dpattern %.1f'%(A-A0,l-l0,p-p0))
```

## 7. Exposure

Written before I opened TEXT.md: from the folder name and session metadata I knew the project's name and its account holder. I had a vague idea of a programme deriving quantum mechanics and gravity from an observer's hidden sector. I didn't know *GR*'s argument or a published answer. I knew Jacobson 1995, lattice entanglement anisotropy and Cauchy–Crofton as textbook background.
