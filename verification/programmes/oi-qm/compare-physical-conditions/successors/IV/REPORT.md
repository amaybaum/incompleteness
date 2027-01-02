# IV · A binary rounded copier and a limit on exact questions

**Verdict.** On the rounded cubic rule at q = 2, one prepared three-bit input and one prepared one-bit input give different answers to the *raw two-table* existence test. The larger port reproduces both ideal tables exactly by classical copying. The smaller port cannot pass under any fixed continuation, even with access to the larger apparatus. Both fail the *exact* reconstruction premises. More generally a countable lattice with finite alphabets cannot supply physical R1 in dimension at least two under the finite observation and independence assumptions below. This leaves open coexistence outside those assumptions. No emergence of qubits is claimed.

## Breadth scan and choices

| Candidate separation | Decisive check |
|---|---|
| Hide some coordinates of a common incoming register | Rejected if an allowed later exchange can reveal them. Keep the full incoming law. |
| Restrict only which detector is installed | A failed choice of detector does not exclude a different continuation. Instead bound every unconditional response through an input port. |
| Compare a single bit with several bits in the same update | Works for the raw ranks at fixed input size. Regrouping removes it. |
| Permit infinite preparations but insist on finite observable decisions | A separate countability obstruction applies even to infinitely many controllable sites. |

The two detailed arguments below use Main §3.2, lines 404–415, and the prior #2177 assessment and review. For the update see SM.md lines 358, 370–376 and 404–429 at the coordinator's pinned revision. The rounded rule is a specific comparison dynamics. This is **not** a claim about the unrounded selected linear rule. The control uses independently specified initial slices. Its operation follows directly from the update.

## Depth 1 · A programmed microscopic cycle

At each site the newer bit becomes the older bit. The new bit is the older bit XOR the parity of ⌊(sum of six newer neighbours + 1)/3⌋. On each line (x,3i,0) put newer bits aᵢ and mᵢ at x = 0,2 respectively, and an older bit bᵢ at x = 1. All other entries vanish. Write this pair of slices as C(a,m,b). Arbitrary finite support suffices, though the identity holds for all arrays.

An off-line site has at most one active neighbour and rounds to zero. On a line at most two neighbours contribute and rounding gives their AND. The first update therefore produces only the middle bits b XOR (a AND m). Their field alone generates no rounded contribution at the next step. The original newer rails return. Thus with T the autonomous update,

    T² C(a,m,b) = C(a,m,b XOR (a AND m))
    T⁴ C(a,m,b) = C(a,m,b).

This is a parallel Toffoli layer, with no assertion that successive layers can be rewired autonomously. A marker m = 1 gives a reversible copier into b = 0 and preserves the whole source for every target. A zero marker makes a spectator lane idle at the two-step boundary. These are whole-field identities, so they survive arbitrary correlations among the encoded lanes and commute with simultaneous permutations of lane indices. An independent blank generates a genuine product input by sampling each register separately. Reading a correlated spectator before or after simply restricts the same list of underlying assignments. No shielding from arbitrary off-code disturbances follows. In particular, spacing two produces activity between markers.

**Resources and timing.** Give the experimenter preparations of arbitrary laws on finitely many declared input bits, independent auxiliaries and settings, exact zero surroundings, specified markers, access to both slices at a known phase and local Boolean readings of decoded words. Supply fresh independent trials. Inactive lanes can store data and may be exchanged as labels. The negative result even allows any subsequent classical processing with independent resources. Hardware for loading, clocking, physical swaps, readout and routing has not been derived. After two updates a copy is present and after four the blank returns. Repeat access at phases 2 mod 4 assumes an undisturbed cycle or fresh trials. No autonomous archive of successive independent outcomes is demonstrated. This prepared background does not satisfy the all-configurations premise of SM's finite-region obstruction.

### Three-bit trial

Use a = (z,x,r) in three lanes with unit markers, b = 000. Prepare fair independent z,x,r, or condition that same uniform law on z = 1, x = 1 or z XOR x = 1, respectively. These are four fixed source laws, chosen before the setting. The fair r is part of the source and is copied. Use direct effects P = z, L = x, N = z XOR x. At phase two read P on the source, Q = z on the copy, E = r on the source and F = [x = r] on the copy. Then j = Pr(E and F) = Pr(x = 1)/2. For these trials P and Q agree surely, E and F each have mean 1/2, and the P,F and E,Q joint yes probabilities equal p/2.

| Preparation | p | L | N | j |
|---|---:|---:|---:|---:|
| Uniform | 1/2 | 1/2 | 1/2 | 1/4 |
| z = 1 | 1 | 1/2 | 1/2 | 1/4 |
| x = 1 | 1/2 | 1 | 1/2 | 1/2 |
| z XOR x = 1 | 1/2 | 1/2 | 1 | 1/4 |

The direct difference determinant and first two-column contact minor both equal 1/8. Yet the post-contact joint law is exactly the mixture of point products (a,a) with the original weights. In the full simplex P has four maximizers. The apparently unique definite-record alternatives used under R1 are unavailable. Indeed every finite classical joint law over fully accessible words is a mixture of point products, so **no** contact on those state spaces witnesses R4, even after regrouping. The displayed numbers agree with the supplied qubit control down to the tested marginals. Here E and F are distinct from the direct L. Requiring reuse of the same physical X effect on all three ports would test an additional identity.

### One-bit trial with unrestricted continuations

For each preparation s let t(s) be the chance the incoming bit is one. Assume the rest of the accessible initial configuration, conditioned on that bit, has a fixed law independent of s for each setting. Fresh independent apparatus suffices. All later adaptive processing, exchanges, environmental readbacks, outcomes including failures and fixed randomness then give an unconditional event of probability

    h(s) = (1 − t(s)) h₀ + t(s) h₁.

Here h₀,h₁ can be different for each event. Every difference row is proportional to Δt. This excludes **every** passing choice. The port supports ordinary copying and recurrent retrieval nevertheless. Binary preparation equality is exactly equality of t because direct reading is available. Similarly every point probability of the three-bit source can be read. These notions of equality respect mixing and all permitted continuations.

Exchanging the bit with an independent larger memory cannot increase this rank. Conversely, sending arbitrary three-bit preparations through a single binary channel with fixed ancillas cannot preserve even the three direct differences. If one permits a group of three source bits as the incoming system, the positive experiment transfers immediately. A helper correlated with the preparation can also defeat the argument. Equal mixtures of 00,11 versus 01,10 have identical separate marginals but opposite parity when reunited. Repeated access to independently prepared copies indexed by the same s likewise changes the input. Postselected ratios need not be affine. These are changes in the resource being tested. There is no separation of the two laboratories after free regrouping.

## Depth 2 · A countability obstruction for physical R1

**Claim.** Let K be a compact convex cell of finite affine dimension at least two. Suppose each state has a representative probability law on a common countable array of finite-alphabet variables. The law need not depend affinely on the state. Suppose every R1 question has an implementation under which the following hold.

1. Whenever rejection has positive probability it has a positive-probability finite rejection event. Each such event is an accessible nonnegative affine response on K, bounded above by total rejection. For instance observe rejection by tick n of a terminating protocol.
2. For each such event its probability is a sum over patterns on one fixed finite input patch of the representative pattern masses times nonnegative rejection probabilities conditional on the pattern. The latter are fixed across preparations. The patch and weights may depend on the question and event. Independent apparatus with a finite causal cone suffices. Include preparation-dependent retained records in the array.

Then physical R1 is impossible. This applies to finite-speed rounded dynamics with these readout assumptions, including arbitrary real randomization in the independent apparatus.

**Proof.** R1 makes each boundary point a unique maximizer of an affine response. Thus the midpoint of distinct states is interior relative to the affine hull. Otherwise the exposing question for that midpoint also attains its maximum at both states. A nonnegative affine response vanishing at an interior point vanishes everywhere, by extending the segment from any test point slightly past that interior point. Consequently every nonzero partial rejection vanishing at a sharp point vanishes at that point alone.

For each sharp a choose a finite rejection event with positive probability at its opposite. It vanishes at a. The zero set of the finite sum in (2) depends only on the patch and the subset of patterns with positive rejection weight. No cancellation is possible. There are only countably many such codes, each selecting a single sharp point. But rays in a two-plane through a relative interior point reach distinct boundary points in uncountably many directions. For example, encode a Boolean stream as a slope with ternary digits 0 and 2. This contradicts countability.

The Lean endpoint `noStreamFamily` uses that stream-indexed subfamily. Its midpoint identity follows by writing the interior midpoint of a and b as a mixture of the opposite of a, with positive weight, and a remaining state. Apply the partial rejection for a and double. The remaining contribution is nonnegative. The proof then derives uniqueness of the zero, encodes the patch and support bits as one natural and diagonalizes against the resulting injection.

With a fixed finite hidden alphabet for the whole input, even without partial access, the supports of distinct sharp preparations must be incomparable under inclusion. If the mass law q is bounded pointwise by c times p, then rejection on q is at most c times rejection on p for any common conditional response. This quantitative variant requires domination. It gives no uniform error threshold when c is unbounded.

**Limits.** The countability argument needs accessible affine partial events or finite complete tests. It need not apply to asymptotic verdicts, arbitrarily nonlocal primitives, preparation-dependent apparatus omitted from the input, or inaccessible timing refinements. It excludes physical realization of all R1 questions under its hypotheses. Main counts qualifying mathematical contacts even when unbuilt. Nothing here forbids abstract qubit models or excludes all approximate regimes. A finite table cannot verify the universal R1–R3 premises.

## Checks and scope

From the successors directory run

    lean -j1 IV/Coexist.lean
    lean -j1 IV/Support.lean
    python3 IV/check.py

Lean 4.33 with Std checks the whole-field two- and four-step identities, port readback, eight-seed counts, general binary minor, domination, support antichain and an explicit injection of uniquely witnessed states into the naturals given countably indexed finite pattern lists. The stream contradiction is also checked given the midpoint identity and opposite scores. The geometric and operational reductions are paper arguments. Printed dependencies are subsets of propext, Classical.choice and Quot.sound. The independent sparse-field check covers 64 input pairs, missing marker, wrong blank, spacing failure, exact fractions, 256 deterministic binary events with two fair helpers and a correlated-helper failure.

For M1 and M4 the cycle provides a prepared physical evolution with phase-dependent retrieval. For M2 the obstruction identifies a physical cost of exact questions. For M3 full product decompositions defeat strong links despite the ranks. For M5 recurrent ordinary records and the raw tables coexist, while a quantum-compatible operational family under the same law remains open beyond the stated obstruction.
