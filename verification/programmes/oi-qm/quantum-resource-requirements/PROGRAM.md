# A preparation ladder with an explicit circuit

Use the [matching test](CUT.md). A random table of $2^n$ signs costs that many independent bits. The large communication bound alone does not show that the source was inexpensive. The following variation controls this expense and still separates early readout from a later measurement.

## 1. A compact family

Let $p\ge2$ be even. Index basis states by $\mathbb F_{2^n}$ in a fixed polynomial basis. Use any nonzero binary linear functional l. Draw p independent uniform field elements $A_j$ for odd $1\le j\le2p-1$ and use signs
$$
x_i=(-1)^{l(\sum_{j\ {\rm odd}}A_j i^j)} .
$$
The program costs np random bits, possibly with redundant encodings. The mean of every product of distinct signs of positive even length at most $2p$ vanishes. Otherwise every odd power sum of the indicated indices vanishes by nondegeneracy of multiplication against l. Squaring gives all power sums through $2p-1$. The constant sum vanishes by even cardinality. For r distinct indices the first r equations (powers 0 to $r-1$) give an invertible Vandermonde matrix times an all-ones vector equal to zero. This is impossible. No assertion about odd products or literal independence of the entire table is needed. In particular $x_0=1$.

Prepare Hadamards on n blank qubits, reversibly compute the polynomial, apply a binary phase and uncompute. A fixed irreducible modulus is supplied for each n and must be counted in circuit specification. Polynomial convolution into workspace, reduction and controlled additions cost $O(n^2)$ elementary Boolean gates per multiply with stored modulus and arbitrary wiring. Iterating the powers or using Horner with fresh working words gives $O(pn^2)$ reversible gates and polynomial space (even a separate bit per gate suffices). The inverse clears scratch, preserving the seed and with no postselection. A nearest-neighbor line can serialize a circuit on W wires with at most $O(W)$ swaps per fixed-size gate. These are conditional control costs with accurate gates, routing, blanks and initial program randomness supplied. The program itself, work area, and all copies must stay out of the receiver's independent data for a claim about one received system.

For $p=2$ the phase is a binary quadratic polynomial since squaring is linear. There are at most n single-qubit Z gates and $\binom n2$ controlled Z gates after computing coefficients classically. The choice-dependent measurement uses only a change of binary coordinates and a Hadamard. Thus [the early-reading bound](ACCESS.md) already applies to an efficiently generated stabilizer family. All moments relevant there match. If codewords are equally weighted and the seed is fixed before a measurement query, no need for an arbitrary continuous preparation.

For even n and a spanning menu this same family has an exact classical predictive cost of **n bits** with public coins. For the lower bound fix a public tape and the cubic coefficient. All linear characters remain, and the edge parity for every nonzero s determines the corresponding linear bit once the edge and cubic are known. Perfect responses for distinct linear coefficients cannot have common support. For the upper bound choose a nontrivial cube root of unity ω in the field and pair $\omega s,\omega^2s$. Their difference is s and their cubes coincide. Translate by a uniform public r and send the n coefficients of
$$
i\longmapsto l(A_1 i + A_3 (r i^2+r^2 i)).
$$
The constant cancels and the untranslated cubic cancels on that pair. The shifted pair is uniform. On the basis vectors the cubic alone need not vanish. An initial implementation that retained those evaluations failed. [The repaired control](cheap.py) removes them and tests all linear masks at once. More generally the exact cost for even n is the binary rank of the menu. Send this linear form restricted to its span. For the converse hold the cubic term fixed and vary the restriction of the linear term to that span. Any two different restrictions disagree on some query, so require disjoint records. For odd n the same cube-root construction is unavailable.

## 2. More memory from a longer program

For the one-way result require the choice S independent of (seed,T) **jointly**, and a response kernel depending only on (S,T). Use joint TV including the input, the choice and failures as in CUT. Separate marginal independence fails. Draw a uniform offset r, and encode the pair (r, product of signs at r and r+S). Each edge parity is balanced. S is independent of the seed and separately of this record, yet one bit beyond r suffices at perfect score. This counterexample from the information review uses dependence between S and the seed-record pair.

Let $v>0$ be the signed score with uniform later choice independent of the full pre-choice cut T and of the program. Write $P$ for the law of the program. For each record t, choose a best deterministic signed edge for each query using the conditional law. For a given program let $Z_t$ be the mean signed score over those m edges. Replacing randomized responses by this choice can only raise the mean. Fix $0<\theta<v$, $0<L<1$. Under the product $P\otimes P_T$,
$$
\Pr(Z_t\ge\theta)\le
\delta=\min\{1,\ p!\, e^{c(L)}(\sqrt{2/m}/(L\theta))^p\}.
$$
Indeed, the p-th moment of the unnormalized sum is identical to that for independent signs by the even-product condition. Its absolute value is at most the p-th raw moment of the positive-coefficient Gaussian quadratic in CUT §3. All Taylor coefficients of that moment generating function are nonnegative by expanding vertex multiplicities. Retain the p-th term at $L/\sqrt{2m}$, then use Markov for the even power. Under the actual joint law the event has probability at least $(v-\theta)/(1-\theta)$ by the score ceiling. Binary relative entropy gives, in nats,
$$
I(\text{program};T)\ \ge\ \frac{v-\theta}{1-\theta}\ln(1/\delta)-\ln2 .
$$
If the cut uses the program beyond the sign string, this proof still works. Applying the event argument just to the sign string also bounds information about the signs themselves. A score of at least 0.98 on the full menu with $n=40,p=16,\theta=0.30,L=0.95$ requires over 229 bits by this estimate, with a 640-bit program. This is a mathematical resource estimate. The cost of making sufficiently accurate gates may dominate. The exact expression controls any rounding in the displayed value.

For polynomial p and constant v on the full menu this gives order pn bits, matching transmission of the seed up to factors. In particular $p$ of order n separates order $n^2$ classical preparation information from n qubits. For $p$ comparable to $\sqrt d$ choose a sufficiently small constant multiplier to retain a positive exponent. A use of a table from a short fixed list still costs at most its index plus any nonfree side information if the receiver can compute the response without a time or memory limit. An exponentially large lower bound in **bits** cannot hold when a polynomial-length description and such an interpreter actually suffice.

**Worst-case feedback.** With uniform independent input seed and choice, a counted interactive protocol as in CUT §5 and at most b backward bits can discard query leaves with fewer than $\tau m2^{-b}$ choices, $0<\tau<v$. For each fixed seed and tape there are at most $2^b$ such leaves, so the discarded probability is at most τ. At each remaining leaf use its actual subset size for m in the moment proof, bounding δ by its value at $\tau m2^{-b}$. Define Z to be zero on discarded leaves. On the retained leaves the conditional choice is uniform and independent of the conditional seed. Apply the same comparison with the product of seed and transcript (including tapes), replacing v by $v-\tau$ and taking $0<\theta<v-\tau$. This bounds forward information. It need not be tight.

## 3. What is accessible?

These statements charge for the construction of test cases. They do not derive physical quantum gates, a stable common phase, the ability to place a classical observer across a cut, or a cost-free source of coefficients. A receiver with access to the seed before the test can implement the classical protocol without ever measuring the specimen. A simulator with free two-way traffic can return the choice. Conversely for a one-copy quantum test with no preparation side information, an early quantum-to-classical extraction of an equivalent program would violate ACCESS. The seed cost, its causal availability and its physical readability are distinct.
