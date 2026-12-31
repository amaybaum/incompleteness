# What a physical implementation must supply

The target is the two controls in [the reconstruction argument](THEORY.md). These examples test different restrictions. A bound on one implementation class does not bind every OI world.

## 1. A real signal in the selected rule

Use SM §4.1's selected rule in three dimensions modulo four. Each site's next value is the sum of its six current neighbours minus its own previous value. Let j be the first lattice coordinate. With values uniform across each transverse plane,

$$
v_t(j)=f(j-t)+g(j+t)\pmod 4
$$

is exact for arbitrary profiles. The transverse contribution is 4v = 0 and the previous slice cancels the unwanted axial terms. Choose f(−k) = s+k−1 and g(k) = h for k from 1 to 4, with all other entries zero. The initial state consists of the slices at −1 and 0. At the origin both initial values are zero. The next four values there are s+h, s+h+1, s+h+2, s+h+3 modulo four.

Thus a command h on an independently prepared incoming path shifts the signal. This is ordinary motion of the rule. It holds on the infinite lattice and in the tested 13 by 3 by 3 periodic geometry before wraparound. A finite cone matching the two initial slices suffices for this interval. In the two binary readings f₀(s), f₀(s+1) with f₀ = (+1,+1,−1,−1), a unit shift realizes (X,Y) ↦ (Y,−X). The two readings here are specified mathematical functions. The lattice has carried the residues to a previously blank site. No autonomous binary decoder, renewable phase reference, persistent memory or second tilted control has been constructed. Input repetition and the blank region are prepared resources. SM §4.1.2 concerns a different initial law.

## 2. A finite test of additive controls

### Protocol and predictions

Use the calibrated example a = 3/5, b = 4/5 and W = −bX+aZ. Put R = A² and S = B². Both are self-inverse. Prepare the north pole Z = +1 and finish with the binary Z reading. For a string x of n bits and a query j in {1,...,n}, use n equal-duration blocks. In block i apply, in time order,

$$
R^{x_i},\quad S^{[i=j]},\quad R^{x_i},\quad S^{[i=j]} .
$$

Exponent zero means an identity of the same duration. This requires an idle or matching padding in the implementation. All unselected blocks and each block with xᵢ = 0 act as identity. At the selected block with xⱼ = 1 the net action is (SR)². On X,Z, SR is a rotation with cosine 2a²−1. Therefore

$$
P(+\mid x,j)=
\begin{cases}
1 & x_j=0,\\
(2a^2-1)^2=49/625 & x_j=1.
\end{cases}
$$

This is a probability prediction for repeated runs. The bit controls are used twice in their block and the query is interleaved. This is **not** a protocol for storing n unknown bits in a single qubit before the query. The inputs are independent in the sense of separate control sources. A controller allowed to compute xⱼ and send the answer directly has a different interface.

### Deterministic displacement bound

Suppose every input to the final detector is in an m-coordinate vector over the residues modulo q. Include auxiliary records and timing information if they depend on the data. Give the detector j for free. Assume the input vector has the form

$$
D(x,j)=C+F(x)+G(j)\pmod q ,
$$

where F is fixed and deterministic, C has the same law for all strings, and any other randomness available to the detector is independent of the string jointly with C. More generally C and G may depend on j and shared background randomness, provided the combined background and decoder side information have the same conditional law for every x at fixed j. The decoder may be arbitrary and stochastic. All dependence on x must pass through F.

**Why the model applies.** A fixed additive update of both slices, followed by a fixed selection of sites and times, distributes over a sum of an initial background, a data programme and a query programme. Independent additive injections at fixed scheduled positions give the same decomposition by induction. This holds for arbitrary q, without a field assumption. It includes a programme on one incoming wave and another programme on a second wave, and permits arbitrary preprocessing within either source. It does not cover jointly prepared inputs, state-dependent routing, data-dependent sampling outside the counted vector, or controllers that first read records and then rewrite the programme nonlinearly.

**Bound.** If the worst absolute error in yes probability is strictly below 288/625, every F(x) must be different. Otherwise choose j at a differing bit. The two detector laws are identical for that j while the targets differ by 576/625. One of their probability errors must be at least half the gap. Consequently

$$
q^m \ge 2^n,\qquad m\log_2 q \ge n .
$$

With two residues modulo four, an observer at one site with access only to its two final slices has 16 detector inputs. Five choices give 32 strings. At least one of the 160 input and query pairs must incur **46.08 percentage points** of probability error or more. This is worst case, not an average. Without further restrictions the constant is sharp for insufficient capacity. A decoder returning the midpoint 337/625 for every input attains that error. A detector with access to the full time series has more resources than the example allows.

### A finite tolerance for testing the controls

At the rational calibration the target matrices are Euclidean isometries. With one primitive slot per A, B or idle, the five-block schedule uses 40 slots. Suppose each actual slot differs from the prescribed map on the actual input triple by at most δ in Euclidean norm, uniformly over the histories used. An initial vector error η leads by the triangle inequality to final vector error at most η + 40δ. Include an additional final probability calibration error τ. Then the worst probability error is at most τ + (η + 40δ)/2. The two-residue implementation above must therefore have

$
\tau+\eta/2+20\delta \ \ge\ 288/625 .
$

With perfect preparation and readout, a uniform per-slot error smaller than 0.02304 in **contrast-vector norm** is impossible in that class. This is a bound for the stated schedule, not a stability theorem for reconstruction. Averages over nominal test preparations alone do not certify the uniform slot hypothesis.

### Robust variant with preparation randomness

If the displacement is F(x,r) for a shared random seed r independent of x,j, fixed-string injectivity need not follow. Give r to a hypothetical decoder, which can now simulate the actual experiment given F(x,r) and j, as long as all data dependence still passes through this message. With uniform independent bits, uniform independent j and mean bit error e ≤ 1/2, ordinary random access coding gives

$$
m\log_2 q \ge I(x;F(x,r)\mid r) \ge n[1-h_2(e)] .
$$

The first inequality uses the message alphabet. For the second, bound conditional entropy of the whole string by the sum for its bits, bound each by the binary entropy of its decoding error, and use concavity. For the rational calibration, guessing zero on yes gives ideal mean bit error 49/1250. Mean absolute probability error ε increases it by at most ε when this bound stays below 1/2. For orientation see [Nayak, 1999](https://arxiv.org/abs/quant-ph/9904093). The classical entropy argument here is elementary.

### A crucial negative control

The bound detects a limitation of **additive control**, not quantum behaviour. On the six classical vertices of the perpendicular example use R = A, let S be the half turn about X and replace the third slot by the inverse of the first. For an active query S conjugates A to its inverse. On a starting +X vertex the result is +X or −X according to the selected bit, with certainty. This six-state permutation machine processes choices as they arrive. Its current permutation depends on the command, so its terminal data do not obey the fixed additive separation above. Passing a test of noncommuting controls alone is insufficient.

## 3. A different obstruction for any fixed finite stochastic memory

This argument drops additivity and keeps time homogeneity and finite total memory for one repeated block. It concerns **all variables that can matter on later steps**, a different resource from the previous detector size.

Repeat H = SR from the north pole. In the calibrated example combine the two terminal contrasts into z + ix, with a choice of angle sign so the target is λⁿ. Here |λ| = 1 and Re λ = −7/25, so λ is not a root of unity. The i is just a convenient way to store a pair of real numbers. Read X or Z on separate runs from the same preparation after the requested number of blocks.

Suppose a fixed N-state column-stochastic M describes each repetition. Let p be the initial distribution and f the fixed pair of readouts combined into a complex row. A clock, hidden programme or history used by the device must be included in those states. No length advice may enter the readout or initial state.

**Exact finite horizon.** If fMⁿp = λⁿ at all n from 0 to L, then N ≥ L+1. Otherwise L ≥ N and the characteristic polynomial of M annihilates the sequence at the first N+1 times by Cayley–Hamilton. It would vanish at λ. A finite stochastic matrix has only roots of unity on the unit circle. For a short proof use a complex right eigenvector of the transpose at an entry of largest absolute value. Equality in the triangle inequality forces every positive-probability successor to have the same modulus and the eigenvalue times that entry. Follow successors to a cycle. The eigenvalue raised to the cycle length must be one. Contradiction.

The bound is tight for this two-readout task alone. A counter walking through L+1 positions and then stopping can use position-dependent stochastic readouts with those two prescribed means. This construction does not give the required control group. If the physical state is m residues modulo q the exact bound gives only m log₂ q ≥ log₂(L+1) here, unlike the preceding linear bit bound.

**Uniform error for unbounded time.** On each residue class of a common period, powers of a fixed finite stochastic matrix converge. Indeed the unit-circle eigenvalues have finite order, bounded powers forbid nontrivial Jordan blocks there, and all other blocks decay. The target Z probability along that same class is dense in [0,1] by irrational rotation. Any convergent prediction incurs supremum absolute error at least 1/2. The constant fair predictor attains it for this reading. This statement has no fixed finite deadline. Finite tests at nonzero tolerance require separate error analysis.

These restrictions do not exclude an unbounded environment, a growing memory budget, fresh correlated resources or other classes of control. No assumption of a finite universe is made.
