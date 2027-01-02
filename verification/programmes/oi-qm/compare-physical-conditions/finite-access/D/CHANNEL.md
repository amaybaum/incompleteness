# One channel costs strictly more in the noisy-copy example

Goal #1973 M3. Keep [the accepted comparison](../../successors/II/REPORT.md), the same four inputs O, X, Y, Z (center and positive poles), and the maximum of the nine Pauli-pair total variation errors across these inputs. Put h=γ/18 for 0<γ≤3/4. For a competitor allowed a separate common mixture per input the optimum is h. Require instead **one affine device defined on the input ball producing product mixtures on every input**. For ordinary two-qubit outputs this includes a completely positive trace-preserving channel with separable outputs for every one-cell state. It does not mean entanglement breaking between input and a reference.

For the latter channel class we obtain

$$
\frac{65}{64}h < d_{\rm channel} \le \frac{25-\sqrt{369}}4 h .
$$

The upper coefficient is about 1.448. We have not determined the optimum. The lower exclusion applies even to certain nonphysical affine fits, using only one more unscored input. A model required to give mixtures **only** on the four tested inputs need not satisfy this exclusion.

## Lower bound

Write b,c for outcome probabilities 01,10 of ZZ. Use signed correlations and set

    U = (XX−YY)/4,   V = (XY+YX)/4,   S = 9b+c,   G = S−6U.

On products the complex number U+iV is the product of the two local X+iY means divided by four. The transverse calibration from II and Cauchy–Schwarz over a common list therefore give U²+V² ≤ bc. Thus G≥0 and G≤10(b+c), using (9b+c)²≥36bc and (b+9c)²≥36bc. This uses the same physical calibration on the competing states as before. No local tomography is needed for this part.

Suppose all errors are ≤65h/64. Hereafter measure b,c,S,G,U,V in units h/64. In these units any change of S is at most 9·65 (the coefficient range of the statistic), and any change of 6U or 6V is at most 6·65 since a correlation changes by twice the TV error. At O, X and Y the target S is 576, at X the target 6U is 1536 and at Y the target 6V is 1536. At Z the total mismatch is zero. Consequently

* G(O) ≤ 1551, G(X) ≤ 15 and G(Z) ≤ 650.
* At Y, S≤1161 and 6V≥1146. The disk bound gives (6U)²+(6V)²≤S², hence G(Y)≥974. Indeed S−√(S²−1146²) is decreasing on this interval and the square root at 1161 is less than 187.

Now W=(241,−22,22)/243 is on the unit sphere. No accuracy at W is required. Affinity fixes

    243 G(W) = 2 G(O) + 241 G(X) − 22 G(Y) + 22 G(Z)
              ≤ 3102 + 3615 − 21428 + 14300 = −411.

This contradicts G(W)≥0. [Channel.lean](Channel.lean) checks the scalar obstruction. The input geometry, calibration and statistical transfer are analytical. The minimum exists in the channel class by compactness of normalized Choi matrices, closure of the separable-output condition at each input and continuity of the finite objective. A discrepancy here concerns that fixed calibration and single device. It does not establish a measurement on the rounded lattice.

## Physical quantum competitor for the upper bound

Use b₀=k h where k=(25−√369)/4 solves 8−2k=√(18k). For an input with diagonal A,D and off-diagonal w, use diagonal

    ((1−b₀)A, b₀ A, γ D, (1−γ) D)

and just one off-diagonal pair, 00 to 11 with entry √(γ b₀) w and its conjugate. This linear map preserves the first Z marginal. Its Choi matrix has a single off-diagonal block with determinant 1−γ−b₀≥0, all other diagonal entries nonnegative, and it preserves trace. Every output is separable. For instance its coherence squared is bounded by bc and ad. A direct decomposition at coherence magnitude r>0 uses a rank-one subtable (a,b,r²/b,r²/a) under the given diagonal (a,b,c,d). Take the corresponding unnormalized product of pure states, adjusting the sum of phases for the desired coherence. Average over the four opposite quarter-turns on the two factors to leave only that coherence pair. Fill the remaining diagonal with deterministic products. Zero coherence requires no subtable.

Record TV is b₀ A and mixed settings cost at most this much. At the transverse settings the maximum cost is (8h−√(γ b₀))/2 = b₀. All nine settings are covered. This channel requires the supplied quantum kinematics and imposes no reversibility, autonomy or microscopic construction. Extension to arbitrary two-cell inputs can discard the original second system.

## Why the competing class matters

Even a single quantum channel can attain h if separability is required only on the **four** inputs. Use diagonal ((1−h)A,h,γD,(1−γ−h)D), coherence 6h w. The Choi block is positive since (1−h)(1−γ−h)≥36h². At X,Y it reaches the separable boundary, O and Z are diagonal. The four record errors are h, mixed settings cost at most h and transverse ones at most h. This variant need not preserve the first Z marginal. At W the product-mixture test fails. Thus requiring a common linear implementation and requiring mixtures on all inputs are distinct physical restrictions.
