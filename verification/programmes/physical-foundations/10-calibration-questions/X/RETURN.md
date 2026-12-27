The work is finished; this is the complete return.

## Answer
Set κ = 1, δ = κε, Si(π/2) = 1.370762.

1. **Ground state at the edge, smooth sensitivity:** (κ/2π)b₀ − 1 = −(δ/4) sin(4Si(π/2)/δ) + O(δ²). The leading power is 1 and the coefficient 1/4. **The sign is not fixed:** it flips near δ = 1.745/n, n integer.
2. **Adiabatic start:** there is no δ² or δ⁴ term, nor any other power. What remains comes from truncating the WKB series at the start.
3. **Unsmoothed start:** adds −(δ/√(2π)) cos(2Si(π/2)/δ). The power stays 1, but the coefficient and phase change.
4. **Origin:** the whole O(δ) term is mixing. Dispersion along the way gives only −δ²/48, plus the phase inside the sine.

## Derivation
Let W(z) be the sensitivity, with W = 1 at small z. Then A = ∫W z^{iω−1}χ dz. Expanding about its pole at ω = 0 gives

b₀ = 4 ∫ W Im[χ(z)/χ(0)] dz/z.

With unit Wronskian, Im[χ/χ(0)] = S(z)/|χ(0)|², where S is the real solution with S(0) = 0, S′(0) = 1. So

b₀/2π = D·M, with D = (2/π)∫W S dz/z (independent of the state) and M = 1/|χ(0)|².

**Adiabatic state.** Let f be the solution that decays along z = iy. Since Q = Ω²/k² is even and real on that axis, f is real there and f(−z) = f̄(z) for real z. Also S = Im[f̄(0)f]. Rotating the contour leaves only the quarter circle at 0, so D = |f(0)|² and b₀ = 2π exactly. The same rotation gives R = e^{−2πω/κ} at every ω. Separately, D = 1 − δ²/48 + …, which M cancels exactly in this state.

**Ground state.** At the edge χ′ = ipχ, with p = Ω/k = 2/π and dp/dz = −2δ/π². Writing χ = αf + βf̄:

- β/α ≈ i p′/(4p²) e^{2iΘ} = −i(δ/8)e^{2iΘ}, with Θ = ∫p dz = 2Si(π/2)/δ.
- |χ(0)|²/|f(0)|² = |α+β|² ≈ 1 + (δ/4) sin 2Θ, which gives answer 1.
- Averaged over Θ at fixed |β/α|, 1/|α+β|² is exactly 1, so there is no steady offset.

**Sharp start.** The endpoint z₀ = π/δ adds −(2/π)cosΘ/(p^{3/2}z₀) = −(δ/√(2π))cosΘ.

## Numbers
Values are (κ/2π)b₀ − 1.

| δ | smooth | −(δ/4)sin | sharp | leading, sharp | sharp, Ω=k | exact, Ω=k |
|---|---|---|---|---|---|---|
| .02 | .003743 | .003703 | .000449 | .000472 | −.004053 | −.004053 |
| .03 | −.004079 | −.003958 | .007335 | .007551 | .003089 | .003089 |
| .05 | −.003343 | −.003631 | −.000780 | −.000702 | −.010127 | −.010127 |
| .07 | −.003092 | −.003657 | −.005328 | −.006592 | −.009082 | −.009082 |
| .10 | .025110 | .024729 | .052567 | .050785 | −.020224 | −.020224 |
| .14 | −.034131 | −.034806 | −.071817 | −.076323 | .026003 | .026003 |
| .20 | −.033500 | −.037862 | −.060388 | −.071091 | .040214 | .040214 |

- **Coefficient:** over one full phase turn near δ = .02, the fitted sine coefficient is −.24994 and the constant part of shift/δ is 1×10⁻⁵.
- **Controls:** the smooth Ω = k shift is zero almost by construction. The sharp Ω = k column, with exact value (2/π)Si(π/δ) − 1, is the control that could fail.

**Adiabatic starts (45 digits).** Residual at the best WKB order tried (up to 12 iterations):

| start kε | δ=.02 | δ=.05 | δ=.1 | δ=.2 |
|---|---|---|---|---|
| 1 | 7e−40 | 3e−29 | 1e−21 | 7e−14 |
| 2 | 7e−35 | 2e−24 | 9e−17 | 1e−9 |
| π | 7e−28 | 3e−17 | 3e−10 | 1e−5 |

Low-order starts do show powers: lowest-order WKB leaves about δ² (envelope .123δ² at the edge), and one iteration about δ⁴. Both oscillate and depend on the starting k, so they belong to the start.

At δ = .02, kε = 1, any universal coefficient is below about 2×10⁻³⁶ (δ²) or 5×10⁻³³ (δ⁴), barring cancellation. The numbers can't exclude terms smaller than every power, or smaller than these residuals.

## Separating the switching-on
- **Main method:** the smooth part uses the rotated contour, so no window is needed. The sharp part integrates directly to z₀.
- **Independent check:** I computed R(ω) at ω = .02 and .04 from the amplitudes, with a smooth window over .3 < kε < π. At δ = .02 it gave .00374274, against .00374274 from the main method. Its Ω = k error grows from 2×10⁻⁸ there to 6×10⁻³ at δ = .2, so it confirms the smooth result well only at small δ.

## Status
- **Proved (physicist's rigour):** b₀ = 2πDM; b₀ = 2π/κ for f.
- **Derived asymptotically and checked numerically:** the 1/4, 1/√(2π) and −1/48 coefficients.
- **Argued:** that a smooth window reproduces the rotated contour up to terms smaller than any power.

**Weakest point:** the physical meaning of "smooth". Here W depends on k, as for a detector with finite spatial resolution. If modes really appear abruptly at the edge and the detector responds there, the sharp result applies. The coefficient 1/4 also assumes the ground state of this field's own Hamiltonian; rescaling the field by powers of a(t) would change it.

## Decisive script (1 s)
```python
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import sici
Si=sici(np.pi/2)[0]
def run(d,c):  # c=1 lattice, c=0 control
    Q=lambda z:np.sinc(c*d*z/2/np.pi)**2
    q=lambda y:(np.sinh(d*y/2)/(d*y/2))**2 if c and y>1e-9 else 1.
    o=dict(method='DOP853',rtol=1e-11,atol=1e-13)
    m=solve_ivp(lambda y,v:v*v-q(y),[30,0],[q(30)**.5],**o).y[0,-1]
    z0=np.pi/d; p=Q(z0)**.5
    Y=solve_ivp(lambda z,y:[y[1],-Q(z)*y[0],-y[0]/z],[z0,1e-7],
                [p**-.5,1j*p**.5,0j],**o).y[:,-1]
    x=Y[0]-1e-7*Y[1]
    return 1/m/abs(x)**2-1, 2/np.pi*((Y[2]/x).imag+1e-7*(Y[1]/x).imag)-1
for d in (.02,.03,.05,.07,.1,.14,.2):
    s=-d/4*np.sin(4*Si/d); t=s-d/np.sqrt(2*np.pi)*np.cos(2*Si/d)
    print(d,*run(d,1),s,t,*run(d,0),2/np.pi*sici(np.pi/d)[0]-1)
```
Here 1/m = |f(0)|² = D.

## Prior knowledge
I knew the general trans-Planckian literature: adiabatic states keep the thermal result, and instantaneous vacua at a cutoff give oscillating corrections linear in H/Λ. I did not recall these coefficients or the D·M factorization; both were derived here.
