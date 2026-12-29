# What a shared three-cell experiment costs

Coordinator's independent calculation for #2116 using the previous round's rational calibration. The target is a table of predictions. This section does not assume that the microscopic dynamics can implement it.

## Sharp bounded-supply result

Prepare three standard qubits at the north pole. Permit signed Pauli-axis permutations that are rotations, controlled bit flips between any two cells and at most N tilted blocks. One block means B, B squared or B cubed on one cell, with the earlier a = 3/5 and b = 4/5. This counts a run of powers on one wire as one block when uninterrupted. End with one X, Y or Z test per cell. There are no intermediate measurements, postselection or open-ended delays.

For a classical **central sampler** with the whole circuit supplied and arbitrary deterministic computation, m independent uniform q-valued inputs suffice for every such joint table **if and only if**

$$
8 \cdot 25^N \mid q^m .
$$

Here q is an integer at least two. Count all random initial values and random supplies affecting the outcome. The bound grants no free random seed and no correlated preparation with nonuniform weights. A bounded number of adaptively consumed digits can be padded to m. The upper bound simulates terminal probabilities, without constructing an embedded apparatus, a separated experiment or a reversible history.

**Upper bound.** Track expectations of the 64 products of identity and Pauli operators. They start integral. A controlled bit flip permutes these products up to signs. In particular it sends X on the control to X on both, Z on the target to Z on both, and fixes the other two single-wire generators. Each allowed tilted block acts on the local Pauli coordinates by a matrix with denominator dividing 25, as checked from B in the first round. Each joint probability is a signed sum of eight expectations divided by eight, by expanding three binary projectors. Thus a partition of the equally likely inputs into correctly sized bins exists whenever the divisibility holds.

**Matching lower bound with two recording contacts.** On the first cell repeat A squared followed by B squared, N times. Call the combined block H. Define integers r and t by

$$
r+it=(3+4i)^N .
$$

The first cell has contrasts X = −2rt/25^N, Y = 0, Z = (r²−t²)/25^N, either by iteration or directly from the X,Z rotation. Its real amplitudes can be chosen as (r,−t)/5^N. Write its computational-basis label reversibly into each blank by two controlled bit flips. The joint state has amplitudes r/5^N at 000 and −t/5^N at 111. With three X readings, each particular triple of signs of product s has probability

$$
P = (r-s t)^2 / (8 \cdot 25^N).
$$

The sum r²+t² = 25^N is odd, so r ± t is odd. For N at least one the real and imaginary parts each obey the recurrence u(n+2) = 6u(n+1) − 25u(n). Modulo five they remain 3 and 4 respectively from N = 1 onward. Neither sum nor difference vanishes modulo five. Consequently **every** triple has the stated denominator in lowest terms, including N = 0 by inspection. Counting input strings proves necessity.

At one block the eight probabilities are four copies each of 1/200 and 49/200. No bounded supply of independent fair bits or quaternary digits produces this table exactly, regardless of nonlinearity. With decimal digits the precise minimum for the circuit family is max(3,2N). With the three initial preparations above and final X readings, even biased classical mixtures of 000 and 111 predict the uniform table if the off-diagonal terms are lost. Equality of the three computational-basis labels alone misses this distinction. The calculation presumes calibrated readings. A classical sampler can reproduce the table if allowed the requisite resources.

### Limits

- This is a probability-resolution obstruction. It imposes no fixed error floor as m grows. Rounding the eight bin sizes by largest remainders has total variation at most 4/q^m.
- A variable-time procedure can draw a uniform integer from the next larger power of two, repeating on the excess. It terminates almost surely but has no fixed worst-case cap. A new source of nonuniform weights changes the accounting as well. For sampling context see [Saad et al.](https://arxiv.org/abs/2003.03830).
- The result counts uniform random symbols and says nothing about memory cost, speed or locality of the upper construction. It neither strengthens OI's axioms nor rules out infinite environments.
- The two coherent contacts are a specified quantum control. This circuit is a test for preservation of coherence, not a derivation of the contacts or an assumption of simultaneous measurement of incompatible variables.

## Replay

Run `python3 -I -B joint.py` and compare with `joint.txt`. The test independently iterates the earlier real contrast matrices and the two integer amplitudes, applies the two controlled flips, and checks all 264 probabilities at N = 0 through 32. The unrestricted claim uses the paper argument.

## Extension to all exact tilts on uniform binary supplies

The preceding three-cell example uses the rational calibration. Here is a separate obstruction already on a single cell. Use the hypotheses and symbols of the [first-round response theorem](../../THEORY.md). No assumption that the sharp states themselves are attained is needed.

Suppose every actually available finite experiment, including calibration, terminates within a bound that may depend on that experiment and obtains all of its randomness from independent uniform q-symbols. Deterministic initial patterns and commands are free. All outcomes are counted. There is no conditioning on a random acceptance event. All three measured contrasts for each preparation are then rational with denominators dividing powers of q. Taking the convex closure for the geometry does not grant arbitrary real mixtures as additional physical inputs.

1. Select three linearly independent actual triples as columns of V. They exist because a proper linear subspace would still contain its convex closure. Write V(G) for the measured columns after a word G. The induced matrix is V(G) times the fixed inverse of V, so A and B have rational entries. In particular a and b are rational. The theorem gives a²+b² = 1.
2. Write a = u/h and b = v/h in common primitive form with positive h. Both numerators are nonzero. Hence h > 1. It is odd by squares modulo four. No prime p dividing h divides u or v. The congruence (u/v)² = −1 modulo p gives an element of order four, so p is 1 modulo 4.
3. On the rotation plane the trace of H = B²A² is t = 4a² − 2, with reduced denominator h². The full three-dimensional trace of the nth power less one is given by P₀ = 2, P₁ = t and Pₙ₊₁ = t Pₙ − Pₙ₋₁. For n positive this is monic of degree n in t with integer coefficients. Its reduced denominator is exactly h^(2n). Clearing that denominator leaves the leading term nonzero modulo every prime dividing h.
4. In contrast, the matrices V(Hⁿ) times the fixed inverse of V can have only bounded denominator factors at primes outside q. This forces **every prime divisor of h to divide q**. If q has no prime factor congruent to 1 modulo 4, no such exact tilted pair exists. In particular this holds for every power of two. Increasing the number of uniform digits with the requested circuit length does not help.

This argument covers arbitrary deterministic nonlinear processing subject to the same supply and deadline hypotheses, without assuming a finite universe. The prime condition alone is not sufficient to realize the controls.

**Stronger statement for a fixed rational tilt.** Even a single extra finite-valued seed with arbitrary fixed probabilities independent of the fresh uniform symbols cannot eliminate a missing prime for unbounded repetitions. Take a fixed preparation with nonzero X or Z, and let fₙ denote one of these contrasts after n blocks with f₀ nonzero. Then (fₙ + f₋ₙ)/f₀ = Pₙ, since the two planar rotations are inverses. The inverse block is a finite reversed sequence of the two half turns. All f values are linear combinations of the same finitely many seed weights with coefficients whose denominators divide powers of q. The same holds for the ratios using weights divided by f₀. Choose a rational vector-space basis of their span together with 1, including 1. The coefficient along 1 in every rational result has bounded denominator factors outside q, since only a fixed finite list of rational coordinates is involved. This contradicts the growth above. The conclusion need not hold for an unbounded stream of freshly biased symbols, a setting-dependent preparation distribution or an unbounded stopping time.
