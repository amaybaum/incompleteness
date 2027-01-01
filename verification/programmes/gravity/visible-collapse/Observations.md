# When two tidal records can be told apart

Track 3 of #2168. Goal link (§A.47) — decide what a receiver could reliably infer about two candidate futures by a deadline. Conditional mathematics, awaiting review. The gravitational input is confined to step 4.

## Breadth and choice

The full label, one prediction and a binary choice are different tasks. The §7.5 corollary in [Vacuum gravitational collapse I](https://www.alphaxiv.org/abs/2612.cosmic-censorship.pdf) addresses identification across a family by adaptive exact queries. Here even the two candidates are known. A pointwise error bound misses the possibility that two individually ambiguous readings cancel a common calibration error. The test for progress is a necessary and sufficient condition allowing a drifting offset, with a finite readout when it succeeds. This extends the peak bound in the opening calculation. No priority claim is made for the underlying Lipschitz envelope argument.

## Depth

**1. Specify the receiver.** On allowed times Q up to deadline h the possible signals are f and g. The passive report is y(t) = x(t) + a(t) + r(t), with

- |a(t)| ≤ B and |a(t) − a(s)| ≤ L|t − s| for one calibration function throughout the run,
- |r(t)| ≤ e(t), with arbitrary residuals and all bounds nonnegative.

Require correctness for every admissible error. There is no known calibration sample unless explicitly included, and errors in two possible explanations can differ. The receiver can schedule any one or two allowed times, with no further spacing or latency constraint. There is no side channel or back reaction.

**2. Sharp alternative.** Write D = g − f. A single complete report is compatible with both worlds exactly when

    |D(t)| ≤ 2(B + e(t))                                      for every t,
    |D(t) − D(s)| ≤ 2(e(t) + e(s) + L|t − s|)                  for every t,s.

Necessity follows by subtracting compatible reports at one time and then at two. For sufficiency take the midpoint report (f + g)/2. For f choose

    a(t) = sup ({−B} ∪ { D(u)/2 − e(u) − L|u − t| : u in Q }).

The first inequality bounds every term above by B. The second and the lower amplitude bound give a(t) ≤ D(t)/2 + e(t). The term at u = t gives the other side. All terms have Lipschitz constant at most L, so the finite-valued supremum has this bound too. Choose the opposite calibration for g. This constructs both error histories before any questions are asked. A deterministic receiver gets identical replies along its entire adaptive path. Even randomization has worst-case error probability at least 1/2 for binary identification on that report, by conditioning on the same random seed in both worlds and averaging.

Conversely, if either bound fails, one reading or the difference of two readings lies in disjoint intervals for the two worlds. Compare that statistic with the midpoint of its predicted values. For a scalar target with values p and q, the optimal guaranteed absolute error is therefore exactly |p − q|/2 under overlap and zero otherwise, allowing the two known outputs or their midpoint. The lower bound is the triangle inequality on identical evidence. Adaptivity cannot improve this worst-case binary test.

**3. Finite records and checks.** If the gap exceeds the relevant right side by m > 0, round each reading with error less than m/4. Even a difference retains its sign relative to the exact midpoint threshold. A finite range [−R,R] follows at the selected times from the two known signals and error budgets. Use N equal bins with N > 4R/m and retain the first bin index until the second arrives. The decision table is finite. This is a sufficient memory bound, assuming implementable sampling and calibrated bin boundaries. It gives no bound on the cost of preparing the clock or computing the table.

For instance take two times one unit apart, f = (0,0), g = (−1,1), B = 1, e = 1/4 throughout. Each reading alone overlaps. At L = 0 the difference separates. At L = 1/2 the increment bound is exactly saturated and the midpoint is feasible with offsets (−1/4,1/4) and their negatives. Strictness matters. Conversely a known calibration shared across possible worlds cancels even in comparing single readings. Independent stochastic noise with a specified distribution changes the statistical task.

**4. Smooth crossing.** For one fixed pair and parallel axis of Theorem 7.2, D and D' vanish at zero and are continuous. Even with *zero* residual error, any B > 0 and L > 0 admit an interval where |D| ≤ 2B and |D'| ≤ 2L. The mean value theorem gives overlap on that entire interval. This persists with a known zero offset at crossing and a perfectly calibrated common past, by taking a = D/2 and its negative, extended by zero before crossing. In contrast, if L = 0 and e = 0, some two positive times separate on every sufficiently early open interval starting at zero. A constant D there would be zero by continuity, contradicting the locally finite coincidences. Thus even tiny allowed drift changes what arbitrarily fast exact sampling achieves. This is pairwise. The theorem gives no common numerical waiting time or physical law for calibration, gain, precision or energy.

## Verification boundary

`VisibleCollapse.Observations.overlap_iff` in `verification/lean-mathlib/VisibleCollapse/Observations.lean` targets step 2's report equivalence on arbitrary query sets with nonnegative symmetric costs satisfying the triangle inequality and zero diagonal. The application substitutes L|t − s|. The two ordered inequalities on increments give the absolute value bound. The file requests an axiom report. Protocol consequences, finite bins, controls and the passage from geometry remain paper arguments. Neither a realizable OI detector nor a fundamental noise floor follows. Changing the calibration law, permitting active probes or requiring a multi-candidate decoder reopens the analysis.
