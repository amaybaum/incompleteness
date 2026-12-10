# Independent result review of native clock memory

**ACCEPT.** I reviewed `RESULT.md` at `1ab91095d2950db596a595f0eef5a9fba64ca81e`, SHA-256
`94ade80cbea95114793f28aee01364d79c9b1f17f653db1261d516317132308b`, against the frozen Revision 2
plan, SHA-256 `028db234ea1166fd9e40f5241b3a232bc79d0207e3c36316f9cc03abf4a9a9ac`. I did not
author the plan or result. I reproduced N2 and N3 for both members and checked the other steps
by hand. No amendments are required. The review concerns the two conditional linear real-lift
models, with the packet and readout hypotheses carried explicitly. [Reviewed head](https://github.com/amaybaum/incompleteness/commit/1ab91095d2950db596a595f0eef5a9fba64ca81e) · [Owner authorization, item D](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911)

## Realization and domain

The inverse of `(v,w) ↦ (2A v − w,v)` is `(v,w) ↦ (w,2A w − v)`, the conjugate by slot exchange.
In the `z` fibre the second slot is `z⁻¹` times the first, leaving the pencil `2(xI − A)`. The
visible Schur term is the product of the two cross couplings over `x − h`. It is `qF/(x − h)`
for S and `qd/(x − h)` for T, where `d = 1 − h` and `q = 2g²`. The T diagonal shift combines
with the latter term by `q − qd/(x − h) = −q(1 − x)/(x − h)`. Simultaneously changing visible
and hidden component bases preserves the scalar couplings. The scalar spatial symbols have
the required cubic symmetry. This verifies the reversible comparator and its fibre response.
PB still supplies the observer and measure conditions.

In S the selected rest root is `μ`. At nonzero coupling the separation condition excludes
`μ = h`. The signal coefficient is positive for `q < d`, and the packet curvature has the sign
of `μ − q/(μ − h)`. The old flat example gives zero curvature with a positive signal coefficient
and has no operational clock ratio. In T write the rest equation as
`(x − h)(x − μ + q) − qd = 0`. Its value at `h` is negative at positive coupling and its value
at 1 is positive. The lower root is at least −1 exactly when `2q ≤ (1 + μ)(1 + h)`. For `μ > h`
the selected branch is upper. For `μ < h` it is lower and the inequality must be strict for an
interior selected root. The discriminant is strictly positive at positive `q`, and decreasing
`q` preserves the rest-real inequality. The coupled continuation from coincidence stays
ROOT-OPEN. The edge of the unselected rest branch does not certify general stability. These
conditions give local simple clock shells and positive signal coefficients on the stated domain.

## Independent clock coefficient and null test

Let `m′ = arccos x_*` and `L(x_*) = sin(m′)/m′`. Along the selected scalar zero the slope of
`x` in `F` is `−d_F/d_x = −σ`. Since `F = |k|²/6 + O(|k|⁴)`, the slope of `ω` in `|k|²` is
`σ/(6 sin m′)`. The carrier phase `ω − k·v` has quadratic coefficient `−1/(2H)` in `|v|²`,
where `H = σ/(3 sin m′)`. In the predecessor's two-way transfer-factor ratio the logarithm of
`R²/(c² − v²)` therefore has coefficient `1 − c²/(m′H)` in `|v|²/c²`. This uses the predecessor
read formula with H-PK′ and the supplied signal and read hypotheses. [Predecessor transfer formula](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L44-L55)

- **S.** At rest `d_x = 1` and `d_F = σ = μ − q/(μ − h)`. Taking the signal limit separately
  gives `3c² = a = 1 − q/d`, so `r = a L(μ)/σ`. Write `ε = 1 − μ`. The identity
  `a − σ = ε[1 + q/(d(d − ε))]` and `L(1 − ε) = 1 − ε/3 + O(ε²)` give
  `r = 1 + [(1 + q/d²)/a − 1/3]ε + O(ε²)`. The term in brackets is at least `2/3`.
- **T.** Here `d_F = μ` and `d_x = D(x) = 1 + qd/(x − h)²`. At the signal root `x = 1`,
  `D(1) = A₀ = 1 + q/d` and `3c² = 1/A₀`. This gives `r = D(x_*)L(x_*)/(A₀μ)`. On the upper
  branch reaching the signal, the rest equation gives `ε = u[1 + q/(d − u)]` for `u = 1 − x_*`,
  hence `u/ε → 1/A₀`. Expanding the factors in the closed ratio gives the coefficient of `ε`
  as `1 + 2q/(d + q)² − 1/(3A₀)`, at least `2/3`.

Both inequalities become strict at positive coupling. The leading coefficient of `g₂ = 1 − r`
is negative on the fixed-parameter families that reach the signal. The conversion to rest angle
uses `m′² ∼ 2ε` in S and `m′² ∼ 2ε/A₀` in T. This verifies the two DECIDED and two SIGN-DEFINITE
verdicts. A finite-mass or joint-limit null is outside the decided leading-order question.

## Derivatives and boundary checks

The derivative of the T rest equation gives `∂μ x_* = 1/D(x_*)`. Differentiation then gives
the reported `L′`, `D′` and normalized derivatives. With fixed admissible `q,h`, both reproduce
the negatives of the respective `ε` slopes as `μ ↑ 1`. The separated S domain gives
`μ − h ≥ d/2` and `σ ≥ a/2`. Thus the two S derivative terms are bounded by `2L′` and
`4(1 + 4/d_*)/a_*`. In T, `x_* ≥ μ ≥ 1/2` gives `x_* − h ≥ d/2`, `D/A₀ ≤ 4` and
`|D′/D| ≤ 4/d_*`. The stated constants follow using `L ≤ 1` and `L′ ≤ π/6`. For the second
T estimate the rest secant is `Δμ/Δx = 1 + qd/(s₁s₂)` with `s_i = x_i − h`. Dividing the
change of `D/A₀` by this secant yields a bound of `(1/s₁ + 1/s₂)/A₀ ≤ 4/d_*` per unit `μ`.
The resulting product estimate reproduces the second finite-difference constant.

| Approach | S check | T check |
| --- | --- | --- |
| Clock curvature closes | At the fixed `h,q` witness, `σ ∼ 2t` and `σ_μ → 2`. The inverse-square term has coefficient `−3L(1/2)/8`. | In the fixed `h = −1/2, q = 1/8` family the upper root tends to `(√57 − 5)/16`. The strict rest-real bound holds and the `−D L/(A₀μ²)` term dominates. |
| Pole approaches | For `q = δ³`, `q/δ² → 0` and the full derivative stays finite. For `q = δ/4`, `σ → 1/4` and the derivative is asymptotic to `−4L(h)/δ`. | Substitution in the rest equation gives `μ > h` on both paths for small positive `δ`. For `q = δ³`, `D′` is finite. For `q = δ²`, `D = 3/2` and `D′ = −1/δ`, giving `−4L(h)/(3δ)` to leading order. |
| Signal cone closes | With `q = 1/2 − 2ε`, the admissible `σ ∼ ε` and `a = 4ε` give `r → 4` and `∂μ r ∼ −12/ε`. On the fixed lower-side comparison `a → 0` with positive limiting `σ`, the derivative tends to zero. | Both choices satisfy the strict rest bound for small `d`. The rest equation gives `u/d ≤ 1/(2A₀) → 0`. Therefore `D/A₀ → 1` and `(q + d)D′/(DA₀) → −2`. The fixed partial derivative tends to `−3` for `q = 1` and is asymptotic to `−2/√d` for `q = √d`. |

The paths evaluate the partial derivative at fixed `q,h` before moving the parameters. Both
UNBOUNDED verdicts and the explicitly separated uniform bounds hold. No uniform operational
velocity window or physical sensitivity bound follows from these derivatives.

## Controls and evidence

The WIP commit directly descends from the preregistration `d47d6b9973bf28c176340215f9d3789e65098749`.
The C-pre SHA-256 is `5ae4a715573f063cddab297d464a1cc799d0fd4c19191bd27b60e5b4b470d852` and its
entries agree with Revision 2. K1 uses the common cone. At zero coupling the ratios reduce to
`L(μ)/μ = tan(m)/m` for K2. The quadratic coefficient cancels for the frequency-independent Rg
kernel in K3′. K3 is a spectral split outside PB with one shared comparison normalization.
K4 gives `r = L(μ) < 1` and the opposite sign. The K5 fixed-parameter pole derivative is
`−q/δ²`, giving the two prescribed orders. K6 scales `c²` and `H` together, so the order-two
comparison in common signal units is unchanged. No control or stop is triggered against the
reported cases. [Preregistration](https://github.com/amaybaum/incompleteness/commit/d47d6b9973bf28c176340215f9d3789e65098749)

The operational interpretation, free reductions and known-answer comparisons use #1870 at
`23aed33f939c8dcd0f2a37b692fb9604e8a344db` as support off `main`. Retain that dependency for
landing. The accepted result remains conditional on the frozen model and readout hypotheses.
P1 and P2 remain open. Physical measurement sourcing remains **NOT PASSED**. [Off-main predecessor](https://github.com/amaybaum/incompleteness/pull/1870)
