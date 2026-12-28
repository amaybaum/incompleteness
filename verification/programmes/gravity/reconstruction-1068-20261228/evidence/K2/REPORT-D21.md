# K2 on direction 21

**Lemma, Theorem A, Theorems 1 and 2 are right for every q ≥ 2, d ≥ 2.** Checked by hand, and in small cases by program (0.26 s).

## 1. Attempts to break them
- **Vanishing at one tick:** the front moves −1, 0, +1. Allowed.
- **Composite q:** only the forward neighbour's coefficient 1 is used. Any unit works, so also 1/3 mod q where it exists. The rounded rule isn't covered.
- **p and y together, differing densities, complex values:** harmless. **3W:** safe, not sharp.
- **Wording:** subtract the mean of g (needed at k = 0); on Z^d say "correlation per cell".

Program, q = 2, d = 2, all functions, all displacements: last dependence at tick 1, 1, 3, 3 for W = 1–4. Small cases with q = 3, 4, 6 and d = 3 agree. In d = 1 gliders always return. (First d = 1 control too narrow; repaired.)

**Missing citation:** SM 4.1.2, "no return into a convex region" (line 322, also in Lean), already proves independence for the *same* window. New here: every displacement, hence every wavelength.

## 2. Is the reading right?
Yes, for averages at **two** times in the even count. First-order response vanishes too.

Ways out:
- **Conditioning on a visible past:** weak for a finite observer. By SM's theorem, a reader of a whole convex window gains nothing from its older history. Coarse or scattered readers can have memory. Unlimited pasts aren't covered.
- **Uneven starts:** strongly biased, fixed p, planar.
- **Growing windows:** at least about t/3 wide.
- **Several times, or products of distant cells.** For prime q and P = q^m: x(n,t+P) + x(n,t−P) = Σ x(n±Pe_i, t) mod q. Information moves away; it isn't lost.
- **exp(2πiE/q):** kept, but a product over all space.
- **Small tori** can repeat (q = 2, side 2^m: after 2·side ticks).
- **Another embedding,** or the rounded rule.

## 3. SM 4.1
**Excluded:** getting the 1/d wave operator from two-time averages of fixed-width local quantities in the even count. Theorem 1a's memory equation stays true, but these correlations are exactly zero from tick 3W. So no sharp frequency appears, at any wavelength.

**Not excluded:** the ways out above. SM calls this bridge unproved, so no theorem of SM falls. One natural route closes.

## 4. What I'd sign
*Let d ≥ 2, q ≥ 2, and let x′ = Σ neighbours − x_before mod q act on Z^d, all starts equally likely. Let g, g′ be complex functions of the two slices in boxes of side W, with mean zero. Then g at tick 0 and g′ at tick t are uncorrelated for every t ≥ 3W and every displacement. So are their plane-wave sums, for every k.*

**For the owner:** If every start is equally likely, any quantity built from small neighbourhoods is completely forgotten after a few ticks under OI's basic rule, so waves need special starts, another kind of observer quantity, or another rule.
