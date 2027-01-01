# Which resource would the shrinking cascade have to exhaust?

Research draft for #2168. The test is to rule out a specific feature of the proposed collapse even when the implementation has parallel paths, or show why a proposed restriction fails.

## Breadth and choice

[Vacuum gravitational collapse I](https://www.alphaxiv.org/abs/2612.cosmic-censorship.pdf), §1.5, uses alternating paths to regenerate information. Counting all internal updates as a single serial computation would impose a schedule. A finite instantaneous memory can recycle one bit forever. A minimum wavelength would cut off that particular sequence of shorter waves if it applied in the relevant frame, but needs a microscopic derivation. Instead use the common output of any implementation reproducing Theorem A(2). This avoids assumptions about the algorithm, the number of internal clocks or the number of independent bits.

## Depth

1. **A bounded output that keeps changing.** On the timelike emitter, §8 (pp. 55–56) gives arbitrarily late values of the Kretschmann scalar K of both signs and arbitrarily large modulus before a finite proper time T. Choose any fixed positive threshold H in curvature-squared units. The dimensionless signal obtained by clipping K/H to [-1,1] visits +1 and -1 alternately at times tᵢ approaching T. Inductively choose the opposite sign in the last half of the remaining time. These are events on one emitter, distinct from the smooth horizon crossings of the receivers. No clock or probe has been constructed to find them.

2. **Sharp cost of reproducing the signs.** Let pᵢ be those alternating values. Require an output yᵢ with error at most 1 − mᵢ, where 0 ≤ mᵢ ≤ 1. Suppose the absolute output change from i to i+1 cannot exceed Cᵢ. A sequence passes this test exactly when

       Cᵢ ≥ mᵢ + mᵢ₊₁    for every i.

   Consecutive allowed intervals are separated by that distance. The choice yᵢ = pᵢ mᵢ attains every lower bound at once. Thus the minimum total variation for the first n transitions is m₀ + 2(m₁ + … + mₙ₋₁) + mₙ for n ≥ 1. For any uniform margin r > 0 a total variation budget B permits at most floor(B/(2r)) transitions. Linear interpolation attains the bound for these samples. This is a criterion for the sign task alone.

3. **Clock and rate.** Suppose a nonnegative locally integrable function R bounds output change over every interval by its integral in emitter proper time. Put Cᵢ equal to that integral from tᵢ to tᵢ₊₁. The same test is sufficient for a rate-limited interpolant. On each interval move linearly in accumulated budget from yᵢ to yᵢ₊₁, staying constant for zero budget. In particular the aggregate rate cannot be integrable up to T at fixed positive margin. Even a diverging upper bound A/(T−t)^β with A finite and β < 1 would exclude the trace. At β = 1, the exact interval condition at constant margin r is

       A log((T−tᵢ)/(T−tᵢ₊₁)) ≥ 2r.

   Infinite total budget alone does not guarantee enough capacity on each interval. For the illustrative schedule T−tᵢ = 2⁻ⁱ in a chosen time unit the critical A is 2r/log 2. For T−tᵢ = 1/(i+1) no finite A suffices at β = 1. These schedules test the criterion, without assuming either is the spacing of the paper's full sequence of peaks.

4. **Counterchecks.** A one-bit oscillator flipping once per unit of the clock −log₂(T−t) meets the first schedule exactly at the selected events. Its flip rate in proper time has no finite bound. If the margin itself falls as mᵢ = 2⁻ⁱ, all transitions together require just 3 units of variation, with no fixed separation from zero. Finally, even a latent trajectory of finite variation can evade the conclusion for a discontinuous decoder. Take xᵢ = pᵢ 2⁻ⁱ and read its sign. This would require arbitrary precision on the shrinking input. Neither finite state count nor finite path length alone yields the required fixed-contrast output budget.

## Transfer to physics

A sufficient microscopic condition would be a whole state relevant to the emitter with finite accumulated path length L in a specified metric, and a time-independent Lipschitz decoding of the clipped invariant with constant G. Include clocks, switches and changes of input location in that state. Summing the Lipschitz bound gives B ≤ GL even if updates overlap. More generally an integrable bound on aggregate output rate suffices. A bound on each processor separately with unrestricted parallelism does not supply it.

For qualitative exclusion a Cauchy tail of the relevant states is enough if states decoding to y ≥ r and y ≤ −r have a positive minimum separation in the sense of a uniform lower bound d > 0 on distance. Uniform continuity of the decoder suffices. A Cauchy tail cannot keep crossing d, and a path of length L permits at most floor(L/d) switches. This argument needs neither a time derivative nor a limiting state inside the state space.

If this restriction holds for the **geometry itself**, the model cannot reproduce even the threshold signs in Theorem A(2) at nonvanishing margin, therefore cannot reproduce that entire example. If it holds only for a **detector**, it limits the detector alone. The geometric result does not supply a physical transmitter delivering the value of K or its sign to a receiver. An exclusion of this example would leave other forms of censorship failure open. The microscopic budget and the stable decoding are additional hypotheses whose physical origin is unresolved. No minimum length, action quantum or restriction on the vacuum equations has been derived.

## Proof scope

The companion file `verification/lean-mathlib/VisibleCollapse/Scales.lean` gives `VisibleCollapse.Scales.change_lower`, `capacity_iff` and `prefix_cost` on sequences of real numbers. The proof uses the triangle bounds on absolute value, linear arithmetic and induction. Check the printed axiom lists in the build. The selection of sample events relies on the cited theorem. Rate interpolation, physical transfer and examples are paper arguments awaiting owner review.
