# Advance knowledge and the three binary laws

The experiment asks one of X, Y and P (parity), uniformly. The original labels X,Y are independent fair bits. The target binary channels get each bit right with probability 17/20 at every label and parity with probability one. This section concerns the calibrated binary decisions. The raw digit, retained history and back-action could pose stronger requirements.

## What information is counted?

Assume a common one-way encoding conditional on all prior information available to the encoder, including prearranged coins and the state of timing equipment. Model that information beyond the input by a finite hint H with row laws p_i(h) conditional on setting i, jointly independent of the labels and of the common flip. More precisely draw setting and hint from their joint law independently of labels and flip. Give the receiver the hint too. Additional independent randomness is free. No other path carries label or mask information, no entanglement is shared. One bit or one qubit crosses the cut. The only dependence of the encoding on the setting is through H.

Let G be the best advance guessing probability of the setting. Put T = 3G = sum over h of max_i p_i(h). The fresh case has T=1. Complete foreknowledge gives T=3. Timing or equipment uncorrelated with the labels can still increase T. An exact setting predicted from the whole two-slice field counts as 3 if that whole state is offered as prior information. The comparison involving a physically restricted encoder requires the independence of the information actually available there.

The encoder either sees original labels, g=1, or only the two loads, g=7/10. In the latter case, conditionally on the loads, the common independent flip still has probability 3/20 by uniformity. Therefore each bit bias at the original labels is g times the corresponding input bias. The parity bias is unchanged. Knowledge of the flip, including through correlated equipment, invalidates this reduction.

## A tradeoff at every budget

Write b=7/10 and S=3-T. At a nonnegative weight x at least one, define F(x) as follows.

For the qubit put

    K = max(0,S-1)                J = max(0,2S-3)
    B = S-2K                      D = K-J             E = J
    A = 1-B-D-E                   C = 1-2D-E
    F(x) = 2A + x C + sqrt(2) B + 2 sqrt(1+x^2) D + sqrt(2+x^2) E.

For the bit use

    F(x) = (1-S/2)(2+x) + (S/2) max(x,(2+x)/2).

For either unassisted model the exact least worst-label, worst-setting binary TV error with guessing probability at most G is

    max(0, sup_{x >= 1} (2b/g+x-F(x))/(4/g+2x)).

For the bit the maximum with zero and evaluation at x=2 suffice. In fact on [1,2] the derivative of the displayed quotient is nonnegative for both g values. Above 2 the numerator is constant.

Some values, rounded from the certified intervals of margin.txt, follow.

| G | Qubit, originals | Qubit, loads | Bit, originals | Bit, loads |
|---|---:|---:|---:|---:|
| 1/3 | 0.120119 | 0.165882 | 0.175000 | 0.205882 |
| 2/5 | 0.094796 | 0.145402 | 0.150000 | 0.185294 |
| 1/2 | 0.057155 | 0.114718 | 0.112500 | 0.154412 |
| 3/5 | 0.021778 | 0.091122 | 0.075000 | 0.123529 |
| 2/3 | 0 | 0.075935 | 0.050000 | 0.102941 |
| 4/5 | 0 | 0.045561 | 0 | 0.061765 |

### Upper bounds on the scores

For each hint, expand the four Bloch vectors as functions of the input pair in the orthonormal sign basis 1,X,Y,P. Binary-effect differences have vector part of norm at most one and their constant parts have zero correlation with each sign. By Parseval the squared lengths of the three nonconstant coefficients sum to at most one. The three input biases, each twice accuracy minus one, lie in the unit ball. Conversely for any such triple, encode its signed magnitudes on orthogonal axes, then measure the specified axis. At a fixed hint this attains the biases with the same accuracy at every input.

For a bit, fix the private or shared seed first. A signed message f on four inputs gives correlations bounded in magnitude by its three nonconstant Walsh coefficients. Constant functions give zeros. Every balanced function on two bits is a signed coordinate or signed parity, giving one unit bias. Every unbalanced nonconstant function gives three magnitudes of one half. These bounds are attained by choosing the signs of the tests. Thus for one positive weight the best value is that weight. For two it is the larger weight. For three weights 1,1,x with x at least one it is max(x,(2+x)/2). Independent random XOR shifts on the input with the corresponding signs corrected on output make any such protocol equally accurate per input. This symmetrization preserves G.

Split each hint column into nested levels by sorting its three probabilities. For example if u <= v <= w, use mass u on all three rows, v-u on the two larger rows and w-v on the largest row. Each part carries the original common preparation and readouts. The new columns are constant on their supports. They preserve all row laws and their maxima still sum to w. This gives an upper bound by allowing independent strategies on the new columns. Conversely any such split experiment is an admissible hint law in its own right.

Pool the two symmetric orders of X,Y. Denote by A each singleton bit mass, C the singleton parity mass, B the XY mass, D each of XP,YP, and E the triple mass. All are nonnegative, A+B+D+E = C+2D+E = 1 and B+2D+2E = S. These are exactly the row and guessing constraints after symmetrization for a fixed T. Smaller actual T can be raised to the budget by sometimes revealing the setting too, with a flag, and ignoring the extra information in the protocol.

For a qubit the weighted sum at 1,1,x is bounded by the sum of the norms of the weights restricted to each support, multiplied by its mass. Relative to 2+x the lost value is

    l B + 2d D + 2e E,
    l = 2 - sqrt(2)
    d = 1 + x - sqrt(1+x^2)
    e = (2 + x - sqrt(2+x^2))/2.

Here l <= d since d increases from l. Also d <= e by concavity of the square root applied at x^2 and x^2+2. Rewrite the loss as l S + 2(d-l)(D+E) + 2(e-d)E. The first row constraint forces D+E >= S-1. The parity row forces E >= 2(D+E)-1. Nonnegativity and these bounds give D+E at least K, E at least J. The masses in the formula attain both lower bounds simultaneously and are feasible on the whole interval. This proves the qubit expression. For a bit both pair costs per unit of S equal one, and the triple cost per unit is at most one. Set E=S/2 and B=D=0. This gives the bit formula. PulseLeak proves the common overlap optimization for integer-scaled masses and ordered losses. The inequalities here apply to real masses by the same algebra.

### From scores back to the minimax error

An error f needs input biases at least a=(b-2f)/g for each bit and c=1-2f for parity. This gives the displayed lower bound by weighted summation. For sufficiency it is enough to consider f no larger than the fresh optimum from the table, where a,c are positive and c >= a. Work in the space of input biases. By the finite subset representation the attainable region with shared randomness is compact and convex. In the qubit case take the closed unit balls at each subset, and for a bit the convex hull of finitely many strategies. Multiply each by its mass and sum. Zero-mass subsets can be omitted. Mixing experiments with a shared flag mixes the guessing probabilities too. The region is permutation invariant and invariant under independently flipping output signs. If (a,a,c) is unattainable, a separating linear functional would witness it. Replace weights by their absolute values, permute the largest onto c, and average the two symmetric bit weights. None of these steps can reduce the separation. After normalization this gives 1,1,x with x >= 1 or only a parity weight. The latter cannot separate since perfect parity alone is allowed. The former contradicts the bound on f, as F is the exact support by the constructions above.

The signed-axis encodings or shifted bit protocols give uniform per-input accuracies. Averaging the independent common flip consequently gives the claimed uniform per-original-label TV. This attains the minimax value, with no promise about joint responses or feedback.

### Endpoints and controlled errors

At fresh G the qubit optimum is the smaller solution of 2((b-2f)/g)^2+(1-2f)^2=1. For g=1 it is (24-sqrt(282))/60. For g=7/10 it is (189-7 sqrt(231))/498. An original-label qubit at two 85% scores has parity at most (1+sqrt(0.02))/2, approximately 57.07%. With loads alone those two bit scores already require two unit biases.

To fit all three laws exactly at g=1, every hint in parity support must give perfect parity, leaving no bit bias there. The remaining column maxima must sum to at least b sqrt(2) for a qubit or 2b for one bit by projecting onto the two-bit diagonal. Together with the parity mass this gives G at least (1+b sqrt(2))/3 or (1+2b)/3, achieved by the common-bit and separate-bit hints respectively in B first. At g=7/10 the three perfect input biases require disjoint supports and G=1.

If observed scores are lower bounds, reduce each by the maximum loss per setting in a chosen coupling before using the weighted inequality. This works for arbitrarily correlated errors, including phase failures. For sums of bit scores assumed equal, symmetrize first or use their mean. If a full binary channel differs from K by TV at most e at every label and setting, every exact explanation must have minimax error at most e on K. Thus strict inequality below the appropriate threshold here suffices for exclusion. Correlations supplying label-dependent side information change the admissible models and require new bounds.

### Numerical verification

margin.py obtains two rational bounds at each listed budget. At a rational x it rounds each radical upwards, giving an upper support bound and hence a lower bound on necessary TV. Using those same upward roundings as denominators of the signed norm-maximizing vectors makes every norm at most one and supplies a feasible upper TV bound. It also allows random permutations, interpolation with the fully symmetric strategy and independent attenuation of excess correlations. The choice of x by bisection affects tightness only. The certified gap is less than 10^(-14) on this grid. Printed intervals are enlarged to integer multiples of 10^(-10). The bit protocol mixes a parity-only answer and a half-bias triple on the overlap. The program checks exact equality against the bound at x=2 and enumerates the 16 sign functions at representative weights. The comparison is mathematical and uses no empirical parameter estimation.
