# Two robustness checks on conditional selection

## A. How a measured calibration error could constrain the geometric claim

A conditional corollary in real coordinates, separate from exact attainment and physical sourcing. Fix the two coordinate axes, the units and the positive orthant Euclidean pairing before taking data. Suppose the following four nonnegative tolerances are given independently of any target radius.

1. For every preparation p in P there is a *tested* gain m within distance η of p. In particular a usable joint trial on that very preparation exists.
2. Every one of these tested pairs has p·m ≤ 1+δ. The common-trial identity allows δ to include an upper bound on the absolute parity moment and the two absolute product-score errors. The parity moment here is E[ST AB]=2Δ, in signed units.
3. Each m in the specified gain menu M is within ζ of some point of P. Require that all these labels are in the claimed common units. The chosen diagonal tests in (1) belong to that menu.
4. Each point of the positive polar M° is within κ of an actual preparation. This one-sided near-completeness assumption can be confined to the square when only the conclusion below is wanted.

Write B for the positive quadrant disk and

    R = (η + √(η²+4(1+δ)))/2,     r = 1/(R+ζ).

Then every preparation has norm at most R, and every point of r B is within κ of an actual preparation. Consequently the two directed distances from P to B and B to P are at most R−1 and 1−r+κ, respectively. No convexity or exact attainment of a limit point is inferred.

Indeed x=||p|| satisfies x²≤p·m+xη ≤1+δ+xη by Cauchy. The positive root gives R≥1. All gains have norm at most R+ζ by the third test, so the smaller disk lies inside M° by the same inequality. Apply the fourth test. Radial contraction to B, or from B to r B, gives the distances. The second direction can also be written with infima and arbitrarily small slack if coverage is only dense. Zero set distance then establishes equality of closures alone. If completeness is absent the triangle remains a counterexample to inner coverage. If paired testing is absent the square control defeats the outer claim even at δ=0 on every tested pair. Calibrating η by first fitting the desired circle would void this test as an explanation.

## B. If clicks on a zero amplitude are allowed

Challenge suggested independently by the operations author after the primary weight proof. Retain the full input and no-signalling conditions in RADIAL except replace f(0)=0 by f(0)=β>0. For any a,b≥0 with s=a+b≤1 use the two first rows (a,b) and (s,0) in intensity units and the common second row (0,1−s). The second row has positive total weight at every s. The identical mixed intensities force f(a)+f(b)=f(s)+β. Hence g=f−β is additive on the whole interval. It is bounded below by −β, and above by g(1)+β from g(x)+g(1−x)=g(1). Subtract the linear function xg(1) and apply the same bounded multiples argument as in RADIAL at period 1. This gives f(x)=β+(f(1)−β)x with f(1)≥0. Conversely the total is 3β+f(1)>0 and each row weight is unchanged under balanced mixing, so every such affine rule passes. Nonnegative intensity weights with a nonzero baseline can have a negative slope. This extension is written, outside RecordLaw.Tests. It isolates precisely what the zero assumption contributes in this experiment.
