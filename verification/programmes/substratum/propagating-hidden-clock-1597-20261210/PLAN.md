# Native-clock planning draft for reciprocal propagating hidden fields

**Accountable Issue #1597.** Decide whether hidden fields that propagate on the same fixed spatial stencil admit leading-order frame invisibility in the conditional native-clock comparison. The previous paper determines the sign for two single-pole models with flat hidden rest dispersion and fixed admissible parameters. This proposal tests what changes when the spatial stencil also transports the hidden fields and can couple them to the visible channel. Physical measurement sourcing remains **NOT PASSED**. [Native clock baseline](https://github.com/amaybaum/incompleteness/pull/1870) · [Accepted S and T comparison](https://github.com/amaybaum/incompleteness/pull/1874#issuecomment-7581405823) · [Planning authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7582561821)

## Fixed comparator

Work on the same conditional linear, real two-slice lift, with the same cubic-invariant spatial symbol `f(k)=(cos k₁+cos k₂+cos k₃)/3`. In each decoupled component fibre use one visible and finitely many hidden fields, with the same component copies in the symmetric sector. Write the real reciprocal nearest-neighbour fibre as

```text
u(t+1) = 2 Aμ(f) u(t) − u(t−1)
Aμ(f) = A₀ + f A₁ + (μ−1) f P
```

Here `A₀,A₁` are fixed real symmetric matrices and `P` is the rank-one coordinate projection onto the visible field. The stencil gives onsite and reciprocal nearest-neighbour coupling. The affine dependence on `f` fixes the spatial range, and only the visible stencil varies with `μ`. The matrices are comparator inputs. Physical reciprocity, the selected symmetry sector and the massless calibration retain their conditional status. [Existing local lattice symbol and lifted hidden-sector response](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L226-L252) · [Eigenbasis and component-complete hypothesis](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L370-L394)

Pin these comparison conditions before the derivation:

- Fix an admissible left interval `[1−η,1]`, with `0<η<1`. At `μ=1,f=1`, require one simple visible eigenvalue `x=1`. On the interval require a positive visible residue and fixed positive lower bounds on the gap from the other rest roots and from the spectrum of the hidden rest block. Continue the simple root into `0<x<1` for the massive branch. Calibrate the massless signal at `μ=1` using these same matrices.
- Require a real-frequency band on that interval by bounding the spectra of the two endpoint matrices for `f=±1`. Record any endpoint degeneracy separately. Positive signal and selected clock curvature and the inherited packet readout conditions are distinct checks.
- Keep matrices fixed as `μ` approaches the calibration point. Changes of hidden parameters with `μ` form a separate scope. Matrices picked to cancel a coefficient can witness formal attainability and leave selection of those entries open.

The measured-law target is the inherited O3 coefficient `g₂(μ)=1−c²/[m′(μ)H(μ)]`, where `c` is the signal speed calibrated at `μ=1`, `m′=arccos x` is the massive rest frequency and `H` is the Hessian coefficient in `ω(k)=m′+H|k|²/2+O(|k|⁴)`. Take the coefficient of `(v/c)²` at each fixed admissible `μ` first. Then decide `lim[μ↑1] g₂(μ)/(1−μ)`. A zero of this limit is the leading-order cancellation target. Retain the same operational normalization throughout. [Inherited O3 definition](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L44-L55)

## Decisive steps

1. Use the spectral projection of the selected simple root to express the spatial curvature and its first variation in `μ`. Determine a necessary and sufficient equality for the leading coefficient of the existing normalized frame reading to vanish. Carry explicit gap and positive-curvature conditions.
2. Decide if the equality is feasible with one reciprocal propagating hidden component and the fixed full-band conditions. A witness needs an explicit fixed operator, admissible signal and massive roots, and a direct coefficient check. An exclusion needs an inequality holding throughout that finite-dimensional class. A general finite-sector statement is useful only if the same evidence supplies it.
3. Report the scope of the first nonzero residual term where a leading cancellation is found, or a stated bound on a separated parameter domain if feasible. Treat exact leading cancellation, approximate suppression and a residual frame reading as different outcomes. A paper comparison leaves native clock preparation and readout as separate sourcing requirements.

**Controls.** Decoupling the hidden coordinates must reproduce the established free dispersion coefficient. A common-stencil block proportional to `f` cancels the common spatial scale in the ratio `c²/[m′H]`, recovering `tan(m′)/m′` on the stated normalized branch. Use the earlier flat-pole results as local-dispersion comparisons. They have their own domain and need a separate check before any full-band classification. An artificial branch switch, a zero residue, a gap closure or a degenerate clock fails the proposed frame-invisibility comparison. [Control and operational definitions](https://github.com/amaybaum/incompleteness/pull/1874#issuecomment-7581405823)

**Scope and limits.** Propose one 60-minute paper investigation with one independent plan review before freeze and one independent result review after any authorized execution. The substantive candidate is a criterion for physical curvature matching, with a witness or a no-go in the minimal propagating class. A Lean successor could certify a substantive finite-dimensional implication if its hypotheses and statement emerge cleanly. This planning draft carries no execution authorization. Keep the comparator result and any proposed physical justification separately evidenced. The clock baselines in #1870 and #1874 supply material off-main definitions and controls until their preservation lands.
