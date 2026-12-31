# A copy after reversal — two path comparisons and the exact error

## Scope and prediction before testing

Take unit vectors in a real Euclidean space of dimension at least two. A hidden preparation path is a finite closed polygon. Sampling an edge with probability proportional to length returns its unit direction h. Equivalently this is a finite distribution with mean zero, since one can concatenate the weighted directions as edges. Initially allow retraced paths. The sender does not disclose the edge or path.

An observer reads a binary meter along unit u, attempts to undo the interaction, retains a usable sign a, and later obtains a binary result b along a chosen unit v. Signs take values ±1. For each fixed v suppose there is a common conditional response given h across paths. Write A, B, C for conditional means of a, b, ab. Assume A = g u·h, with 0 < g ≤ 1. The return error δ is the maximum absolute difference between B and v·h, or the supremum if needed. A probability error is half the mean error. Any genuinely complete return must pass this test.

Let ε in [0,1] bound total variation between the complete accessible record laws for any two paths at fixed v. The observer can compare a with b on the same run without disrupting the promised return. Any means of decoding the signs from richer records suffices. This indistinguishability is an independent physical protection, for example if one can remotely choose the ensembles and signalling is forbidden. Closure alone does not imply it. The measure includes correlations and is taken without filtering runs by success.

My prediction, written before running the check, is that the smallest possible uniform error, for a perpendicular v or simultaneously for all externally fixed v, equals

    D = max(0, sqrt(1+g²) − 1 − ε, 1 − ε − sqrt((1+2ε)² − g²)).

In particular exact hiding costs 1 − sqrt(1−g²) in mean error. A perfect return with the copy separates two paths by at least sqrt(1+g²) − 1 in total variation. The two positive terms can dominate separately. I expect the finite rational cases (g, ε) = (153/250, 1/100) and (3/4, 1/20) to attain 87/500 and 1/5 respectively, and I expect controls based on opposite directions alone to miss a specific false return.

## Necessary experiment

Choose v perpendicular to u. For positive x,y with x² + y² = 1 prepare the four directions

    h_st = s x u + t y v,     s,t = ±1.

Use subscripts st for responses there. Denote by F, d, K the uniform averages over the four directions of s A_st, t B_st, st C_st respectively, and put E = (B(v) − B(−v))/2. The probability of a = −s and b = −t is (1 − s A_st − t B_st + st C_st)/4. Averaging its nonnegativity gives

    F + d ≤ 1 + K,      F = g x.

First compare the equal mixture on st = +1 with that on st = −1. Their ab means differ by 2K. The event ab = +1 therefore gives |K| ≤ ε. Next compare two triangles indexed by t. Mix h_(+,t) and h_(−,t) with weights 1/[2(1+y)] each, and −t v with weight y/(1+y). Each triangle closes. Their b means differ by 2(d − yE)/(1+y), whence

    |d − yE| ≤ (1+y) ε,      d ≤ 1 − g x + ε.

The return promise gives both d ≥ y − δ and E ≥ 1 − δ, so

    δ ≥ g x + y − 1 − ε,
    δ ≥ 1 − ε − (1 + 2ε − g x)/y.

The first is strongest at (x,y) proportional to (g,1). For the second set S = 1 + 2ε. Cauchy–Schwarz gives g x + sqrt(S²−g²) y ≤ S, with equality at x = g/S. This proves the prediction as a lower bound. The second inequality only checks return at the two poles ±v. Its tilted inputs are used to test calibration and hiding.

At a specified g and ε, choose the comparison giving the larger bound. At most six input directions suffice except when g = 1 and ε = 0 for the sharp value D = 1. Then take x tending to one. Any specified δ < 1 is still excluded finitely. For that fixed perpendicular v, no finite input subset in the plane forces D = 1 by itself. On that set put A = u·h, B = η v·h, C = 0, with 0 < η ≤ 1 small enough that η |v·h| ≤ 1 − |u·h| everywhere on the set. These probabilities are valid and hide every closed mixture on the set, with error below one.

If retracing is forbidden, pad both opposite pairs by the same fraction θ of an equal mixture on ±v, making parallelograms. The parity contrast is multiplied by 1−θ. Taking θ arbitrarily small recovers the bound without continuity in h. A finite padded test uses ε/(1−θ) for the parity bound.

Only the indicated one-sided contrasts are needed. No path independence of C is used outside the first comparison. The mean d must agree between protocols for the second bound. The first bound needs only calibration, return and the parity contrast in the two pair experiments. A lower calibration contrast F ≥ gx − κ changes the upper bound on d by adding κ. A decoded copy with mismatch probability at most r on each input costs at most another 2r there. No reversibility axiom or affine response assumption entered the necessity proof.

## Attaining the bound

Here is an explicit operational model with one later use and no other accessible information. It suffices to specify joint probabilities with A independent of v. Sample a first, then sample b given a by conditioning the table after v is chosen. Zero-probability branches need no response.

Set R = 1 + ε + D, S = 1 + 2ε, T = 2 − R. Thus 1 ≤ R ≤ 2, R² ≥ 1 + g² and 0 ≤ T ≤ sqrt(S²−g²). For any unit v write c = u·v, n = v − c u, and define

    w = (S c/R) u + T n,        k = g c/R.

We have |w−v| ≤ R−1 since 2−R ≤ S/R ≤ R, and |w| ≤ 1+ε since S/R ≤ (1+2ε)/(1+ε). Also

    |v ± g u| ≤ R ± k,         |w ± g u| ≤ S ± k.

Indeed for (Z,L) equal to (R,1) or (S,T), subtract the squared norm of (Z c/R)u + L n ± g u from (Z ± k)². The difference is (Z²−g²)(1−c²/R²) − L²(1−c²), nonnegative in both cases.

Choose B closest to v·h in the intersection of the following intervals, given by center and radius.

    center        radius
    0             1
    v·h           D
    w·h           ε
    −A            1+k+ε
     A            1−k+ε

The norm bounds just proved and |A| ≤ 1 ensure every pair overlaps, hence all overlap. Choose C closest to k in

    [ |A+B| − 1,  1 − |A−B| ].

This interval is nonempty since max(|A|,|B|) ≤ 1. Its endpoints express precisely positivity of all four probabilities (1+aA+bB+abC)/4. The last two intervals for B ensure |C−k| ≤ ε.

In any closed mixture A averages to zero, B averages within ε of zero, and C averages within ε of k. Between two such mixtures the total variation of the joint bits is max(|ΔB|,|ΔC|)/2 by summing the four absolute probability differences, using mixture averages. This proves attainability for every fixed v with the same first readout.

For the perpendicular test alone, suppose return is checked only at ±v. Then the last term of D, clipped below at zero, is sharp even when hiding is required on every path. Put m = min(1, sqrt(S²−g²)), z = v·h, and take B equal to m z + ε sign(z) clipped to ±min(1,1−|A|+ε). Because |A| + m|z| ≤ S, this stays within ε of m z. Choose C as above with k = 0. The pole contrast reaches min(1,m+ε).

## A criterion for a single arbitrary angle

In finite dimensions the same interval argument is exact for any specified v. Error at most δ is feasible precisely when a vector w and a number |k| ≤ 1 exist with

    |w| ≤ 1+ε,             |w−v| ≤ δ+ε,
    |v ± g u| ≤ 1 ± k + δ + ε,
    |w ± g u| ≤ 1 ± k + 2ε.

Sufficiency follows from the intervals with δ replacing D. For necessity average the given table with the one obtained by reversing h and both signs. This preserves the bounds by convexity. Then B is odd and C even. Comparing opposite pairs puts all C within ε of their range midpoint k. Comparing every closed mixture with its reflection puts its average B within ε of zero.

There must be w with B(h) − ε ≤ w·h for all h. Otherwise some finite subsystem fails by compactness after including both signs of a basis to bound w. Minimize the maximum of B(h) − w·h on that finite set. A minimum exists because the signed basis makes this maximum grow at infinity. The maximizing directions at the minimum must contain zero in their convex hull. Otherwise stepping w slightly toward the nearest hull point strictly decreases every active term, contradicting minimality. Thus some closed mixture of active directions averages B above ε, a contradiction. Oddness supplies the other inequality. Taking suprema using |A ± B| ≤ 1 ± C now gives the four bounds above. In particular at δ = 0 the minimum ε is (|v+g u| + |v−g u|)/2 − 1. Add the two v inequalities for necessity, then choose w = v and k half the difference of the two norms.

## Attacks on interpretation

For perpendicular u,v a simulated return can keep h and sample the signs independently with the ideal means. Every separate marginal and every joint control using only the opposite pairs on u and v passes. But C = g(u·h)(v·h). At x = y = 1/sqrt(2) the two diagonal paths are separated by g/2 in parity probability.

A more selective deception fools *all* opposite pairs for perpendicular v. Take C = 0 and B equal to v·h clipped to ±(1−|A|). Positivity holds, B is odd, and the poles are perfect. Every opposite pair yields uniform joint bits. For g = 1 and (x,y) = (3/5,4/5) the two triangles differ by 2/9 in b probability. This is why the second comparison adds information.

The strongest objection is that the table model need not return a body in an independently specified state space. Its sharpness concerns the stated operational promises. It allows an inaccessible internal direction but no extra readout of that direction. Choosing v after seeing a may enlarge path distinguishability. The construction bounds it by 2ε by summing the separate variations on each branch, and by ε when D = 0 (then ΔB = 0). A reviewer found an explicit adaptive failure for a positive tolerance, documented in REVIEW.md. For ε = 0 the exact bound even has an ordinary unit-ball realization. With x = u·h and t = sqrt(1−g²), the conditional returned vector is

    [(x+a g)u + t(h−x u)]/(1+a g x)

on nonzero branches. Its norm is one. The squared numerator is (1+a g x)². The denominator is twice the probability of the branch. Omit branches of zero probability only. Taking the dot product with v for the later mean gives affine B and constant C = g c, so adaptive reading also hides the path.

Conversely suppose every conditional returned state has a mean vector of norm at most one for all tests. Exact return for every v forces each occupied branch to have vector h, because a mean of one at v = h forces each branch to achieve one there. Thus C must equal the independent model above. In this stronger model exact return requires ε ≥ g/2 and that value suffices. For general v the range of (u·h)(v·h) has width at most one, since four times the product equals ((u+v)·h)² − ((u−v)·h)² and |u+v|² + |u−v|² = 4. Hence each fixed choice gives |ΔC| ≤ g, also enough for adaptive reading since ΔB = 0.

If a is erased or made permanently unreadable, the joint comparison is unavailable. For v = u alone, sampling b with mean u·h then a with mean g b gives a valid perfectly hidden table with exact return. Nothing here rules out reversal when no usable copy persists, or guarantees a particular implementation of an undo from agreement on the tested means.

## Checks and inspection exposure

The rational check passed both predicted cases, the exact return threshold at g = 3/4, and the continuum construction at g = 1 with ε = 0. It checks all 12 choices of input and 12 of later axis in a rational plane sample. Total variation is computed directly over events in the four-outcome record. Six pairs and 40 positive triangles suffice for this finite sample. Any closed mixture with larger support has a nonzero perturbation preserving mass and both coordinates, so it splits into smaller mixtures by moving in both directions until a weight vanishes. The check also detected both deceptions. At g = 1 the independent model gives 12/25 on this sample, which excludes the 45-degree directions. These finite checks do not certify the continuum proof or show finite optimality at the exceptional endpoint.

I inspected only the supplied brief, the private directory listing, my own files and local command results. I used no external sources or other investigators' output. The timing wrapper failure is recorded separately.
