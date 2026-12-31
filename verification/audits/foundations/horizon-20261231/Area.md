# C. How much information crosses a boundary?

**Goal link to #1973 and #2141.** Test whether a causal boundary can supply the area scaling used in GR §§2.2 and 8.5 without assuming gravitational entropy. Count exact distinguishable records, in bits as the base-two logarithm of their number. This differs from thermodynamic entropy and from what one individual can retrieve at one site.

## Breadth check

- A single section of A cells of alphabet q holds at most A log₂ q bits if it contains every relevant degree of freedom. Repeating the count at different times can count the same bit twice.
- A receiver can use feedback to decide where to look. Fix its initial state and local coins. If every influence is charged at the interface, the entire receiver history is a function of the incoming transcript. An uncharged arrival time, route choice, new cell swept in by a moving cut, or hidden long edge invalidates the premise. For example, sending exactly one identical pulse in one of T slots conveys log₂ T bits even though only one pulse arrives.
- A fixed final register limits what survives there. A distributed record on a slice, an entire transcript, and the final value at a tip are three different outputs. A small tip does not bound the entropy of the full transcript.

## Interactive bound

Consider a finite decision tree. A node receiving at most q^d possible symbols or tuples costs d q-ary digits. Include silence and timing in these alternatives. A fixed deterministic receiver may ask a different question after every reply. If every path costs at most B, there are at most q^B leaves. Indeed the subtrees under a cost-d node have at most q^(B−d) leaves apiece. Their sum has the required bound. This is sharp by accepting all strings on a noiseless link. Zero-cost steps with a single continuation add no capacity. Choosing fixed slots gives B equal to the sum of the numbers of input ports over time. Allowing R initial receiver states multiplies the bound by at most R if that choice is the only other source of variation.

If **all** finite prefixes obey the same leaf bound K, there are at most K distinct infinite transcripts. Otherwise take K+1 transcripts and the maximum of their pairwise first separation times. Conversely K possible complete transcripts give at most K prefixes at every one depth. This equivalence is about counts. The product of branching bounds need not be sharp on an unbalanced tree. The one-pulse example has T possibilities despite T binary slots.

## A reversible counterexample even on a contracting face

Use integer spacetime with unit propagation speed in the maximum norm. The diamond between the origin at times 0 and 6n has spatial radius min(t,6n−t). Its largest surface has (6n+1)³−(6n−1)³ = 216n²+2 sites. The geometry is a causal envelope. The signal rule is a reversible unit shift along x on binary cells. Other velocity channels can be left empty. There is no assertion that a single tip can control the entire envelope.

For 0 ≤ i,y,z < n, put an arbitrary bit at (−2(n+i),y,z) at time zero, with other sites blank. At time t it is at x=t−2(n+i).

| Event | t | x |
|---|---:|---:|
| First point inside, growing face | n+i | −n−i |
| Widest slice | 3n | n−2i |
| Last point inside, contracting face | 4n+i | 2n−i |

These are distinct spacetime slots for every label on each face. All n³ bits coexist at the widest slice and can be read separately. Each face carries n² bits on each of n successive layers, meeting the interactive bound on the selected slots. The rest of each face contains no further independent choices. No message needs to cross the contracting face twice. Even a single passage per bit allows n³ bits, exceeding K times the largest surface for n > 218K. The construction starts with independent exterior data. It concerns incoming information, with no claim that a sender at the first tip created it. A single bounded detector at the final tip cannot recover all these data at once.

Consequently finite speed, bounded local alphabets, reversibility and a shrinking cross section alone do not imply a universal area bound on data crossing the face. This lattice has no gravitational backreaction, field equations or energy bound. It does not test the validity of a gravitational light-sheet bound in its own domain.

## Sharp area criterion in a model of constrained preparations

Use the same n layers of n² bits. Allow the first layer freely. Each next layer is predicted by a fixed rule on the preceding layer, then XORed with a binary error mask. Copying the preceding layer is already a local example. A spatially local predictor also works. This constrains the prepared data on the shift lines. It changes no dynamics. Assume **all** masks with at most d errors in total are allowed. Let M=(n−1)n² and 0 ≤ d ≤ M. The exact number of bits in the largest distinguishable family is

$$
C_n=n^2+\log_2\left(\sum_{j=0}^d {M\choose j}\right).
$$

Every transcript reconstructs its seed and its masks by applying the known predictor and XORing back. The forward recursion supplies every such transcript. Thus for a family of these models as n grows,

$$
C_n=O(n^2)\quad\Longleftrightarrow\quad d=O(n^2/\log n).
$$

For sufficiency encode up to d error positions in sorted order with a padding symbol. This costs at most d log₂(M+1) bits in log-count units. For necessity take j=min(d,n²). For j>0 the product formula gives binom(M,j) ≥ (M/j)^j ≥ (n−1)^j. Under an area bound j must therefore be strictly smaller than n² for all sufficiently large n and at most order n²/log n.

**Adverse control.** Just one change at an arbitrary transition of each column admits (n−1)^(n²) different masks, already too many. Conversely if only n² specified locations can fail, even every subset of them still gives at most 2n² total bits. Locations matter. This is a worst-case support result. Tiny-probability errors can affect support greatly while having little effect on mean entropy.

**Physical test.** Seek an independently derived restriction on where new degrees of freedom can enter, or on the number and positions of failures of an independently specified predictor. The model shows exactly how stringent such a restriction would have to be in this family. Locality alone supplies neither the predictor accuracy nor a universal coefficient. No identification with horizon entropy, no Planck scale and no new OI premise follow.

## Verification boundary

`Area.lean` checks the adaptive leaf inequality, exact diamond passage interval and face times, shift and inverse, retrieval for arbitrary data, the area comparison for integral K, and both directions of predictor inversion. The tree reduction, surface count, asymptotic estimates and physical interpretation are paper arguments. `python3 -I -B area.py` checks 12 diamonds and three small exhaustive mask counts including the known-location control. The scripts use no external data.
