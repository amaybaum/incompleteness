# An eight-direction test of a recovery claim

From B's examination of [the selection bound](SELECT.md) at `c9bb1a818661855c37608ca0a6c18dbc8992921f`. The writer checked the argument and independently reconstructed the tables after reading the review. This sharper result concerns only the specified finite comparisons. Goal #1973 M2 and M4 under #2131.

## What to compare

Choose perpendicular unit directions u and v and positive x,y with $x^2+y^2=1$. The eight inputs are the four poles and four tilted directions $-a x u-b y v$ for signs a,b. For each input h require a common response law, including the actual archive label a drawn with probability $q_a(h)=(2+a u\cdot h)/4$. Count either a failure or a success with one late sign. Use a single late test v. Require **zero wrong accepted trials at the two v poles**. No such accuracy condition is imposed on the other six inputs. Let p be the acceptance probability on the equally weighted v pair. Include failures in each label's probability. A trial may be lost only by counting it as a specified event.

Compare five complete laws to the v pair. One is the equal u pair. The other four are triangles with inputs $a u,b v,-a x u-b y v$ in proportions $x:y:1$. Write δ for the largest total variation distance from the reference among the five comparisons. No other comparisons are imposed. Put $K=1+x+y$. Then

$$
p\ \le\ \min\left(1,\frac{x/2+(4K+2x)\delta}{x+y-1},\frac{1-x/2+4K\delta}{y}\right).
$$

For x=36/85, y=77/85, **accepting every v trial with no mistakes requires at least 5/396, about 1.26%, joint variation**. Some event in one of those comparisons changes probability by at least that amount. This excludes perfect universal return with perfect protection using only a small menu. The number concerns a variation distance. It is neither the detector's error rate nor a finite-sample confidence guarantee.

## Two ways to use the triangles

Write $f_{ab}(h)$ for the joint probability of label a, acceptance and sign b. Write $s_a=\sum_b f_{ab}$, and use a bar for the v average. Each triangle gives

$$
x f_{ab}(a u)+y f_{ab}(b v)+ f_{ab}(-a x u-b y v) \le K(\bar f_{ab}+\delta).
$$

The sum of the first coefficients without x is at least $2(p-\delta)-1/2$. Transfer the event of any acceptance just once from the reference to the u pair, then subtract at most 1/4 at each opposite pole. The sum at the v poles without y is 2p by the perfect accepted signs. Dropping the nonnegative tilted terms and adding gives the first fraction. It improves the conservative per-label charge in SELECT.

Next replace the indicator with the signed difference $f_{ab}-f_{a,-b}$. This costs $2\delta$ per comparison as the score is in [−1,1]. Sum over b. The reference and u terms cancel. The tilted difference is bounded below by $-q_a(-a x u-b y v)=-1/2+x/4$ at each tilt. Thus $2y\bar s_a\le 1-x/2+4K\delta$. Sum over a and divide by two. This gives the second fraction.

## Sharpness on three finite menus

For each row below the maximum p starts at the indicated value, increases linearly to the middle vertex and then linearly to 1 at the final δ. It stays there thereafter. These are optima over tables for this finite test.

| (x,y) | p at zero | middle (δ,p) | first δ allowing p=1 |
|---|---|---|---|
| (3/5, 4/5) | 3/4 | (1/120, 39/40) | 1/96 |
| (20/101, 99/101) | 5/9 | (9/1045, 1873/1881) | 1/110 |
| (36/85, 77/85) | 9/14 | (35/3168, 303/308) | 5/396 |

Construct the six-cell law at each vertex as follows.

1. At $b v$, accept with probability p independently of the fair label. A success gives b. At $a u$, give joint label a and success mass $[(1+x-y)p+4K\delta]/(2x)$ and opposite label and success mass 1/4. Split each successful mass evenly between the two signs. For both types of poles use each label's remaining calibrated probability for failure.
2. For triangle a,b let its target equal the reference with δ shifted from success cell $(a,-b)$ to $(a,b)$. Define the tilted law as K times that target minus x times the $a u$ law and y times the $b v$ law. Each tilt occurs only once.
3. [Exact rational substitution](witness.py) checks nonnegativity, calibration, the two upper bounds, breakpoints and every event of all five comparisons at all nine vertices. Interpolate adjacent tables by one common random choice. Calibration and the zero-error requirement are linear, and variation is convex. The upper bound between vertices is affine on each interval. This proves equality throughout. At larger tolerances the last table remains feasible.

The tables can draw the label first and then use the conditional law for that label at h. This is mathematical attainment with the specified table access. It does not construct a mechanism for an observer who sees only the label. Testing other commands after success, comparing triangles with each other, requiring recovery of the entire physical state, or hiding all closed mixtures asks more. For example at δ zero none of these three small menus by itself imposes the full 1/2 cap of SELECT.
