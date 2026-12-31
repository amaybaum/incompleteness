# How narrow can a sustained information channel be?

Independent comparison for #1062 · 29 December 2026 · Keep outside ongoing first attempts

**A straight 3 × 3 channel cannot deliver fresh information indefinitely under our tetrahedral rule.** For every initial pattern along its entire infinite length, every fixed finite receiver eventually repeats with period dividing six. Six is attained. A channel only two sites thick in one transverse direction eventually stops changing locally, however wide the other direction is.

**A separate obstruction covers all fixed widths with independent random starts.** A section can permanently cut the line. In any finite cross-section, a nonzero chance of an empty section suffices under independent identically distributed sections. Consequently, increasing the width alone cannot give sustained service on a typical such start. Carefully correlated starts remain a separate question.

These are statements about one comparison law. The ambient lattice is three-dimensional with empty space outside the channel. A channel in an active surrounding medium can obtain information through its sides. No conclusion about that case, all microscopic laws or quantum mechanics follows.

## What the test removes

Our previous flow construction used tilted incoming pulses of infinite transverse extent, a repeated array of receivers and a correlated train of inputs. The present test asks whether just the transport part can work on a strip of finite cross-section. A supply extending indefinitely along the strip is allowed. Success would remove the need for infinite width in a transport example. It would still leave preparation and spontaneous formation open.

On the integer cubic grid assign one bit to every vertex. A unit cube fires if all four corners of either parity are occupied. The next value of each vertex is the parity of the number of incident firing cubes. All updates are simultaneous. Initially occupied sites lie in the tube along x with y and z in the prescribed finite intervals. Each firing tetrahedron touches both faces along each axis. No activity can leave the transverse bounds. There is no later injection, wall rule or wraparound.

A receiver is any fixed finite set of vertices. Positive sustained information rate requires that the number of possible length-T receiver histories grow at least exponentially in T for that receiver. This is a necessary capacity test. It does not by itself establish that a receiver can decode or use a signal.

## 1. Two sites thick

With only two adjacent y layers, every possible firing reaches both layers. After one tick their values agree pointwise. A subsequent firing requires all four positions in the corresponding x,z square to be occupied in the common layer. Thus an empty position stays empty. Each bit can fall from one to zero at most once after the first update. Any finite receiver eventually becomes constant. This also holds for an arbitrarily extended second transverse direction.

## 2. Three by three, including arbitrarily correlated starts

### A reduction to 16 slices

Consider a slice at constant x. Its nine vertices surround four unit squares. Number the squares by 2y + z with y,z in {0,1}. A four-bit mask selects squares. Write D(m) for the nine-bit pattern formed by toggling the four corners of each selected square. The four outer corners recover the mask, so the encoding is injective.

At each interface between consecutive slices let F be the four-bit mask of firing cubes. A firing needs one occupied diagonal in the first slice and the opposite diagonal in the second. At the next tick a slice equals D(left F XOR right F). Thus after one update every slice has one of just 16 masks, even on the doubly infinite tube.

Let P(m) be the mask of squares with at least one occupied diagonal in D(m). Write integers in decimal in the following table.

| Slice type | Masks m | P(m) | Additional label |
|---|---|---|---|
| Inactive | 0, 3, 5, 10, 12, 15 | 0 | None |
| Single | 1, 2, 4, 8 | m | None |
| Full | 6, 9 | 15 | 0 |
| Full | 7, 11, 13, 14 | 15 | m |

“Full” refers to the availability of a diagonal in each square. It does not mean nine occupied vertices.

The following two interface identities can be verified directly on the 256 pairs.

- Between two full slices, F equals the XOR of their additional labels.
- At every other interface, F equals the intersection of their P masks.

The new P is a subset of the previous P. For a full slice the statement is automatic. A single slice can only emit its own square or nothing through each interface, so its next mask is itself or zero. An inactive slice becomes zero. Hence each slice changes P at most twice. Its eventual P can be used locally without assuming a common settling time along the infinite line.

### The interior of a full region

Set H = {0, 7, 11, 13, 14}. Let g convert a full mask to its label from the table and be undefined on all other masks. For a full triple, the middle label cancels from the two firing masks. The new middle label, if full, is g(left XOR right).

Take three labels u, v, w at positions i−2, i, i+2. Suppose the intervening slices are full, the two intermediate results are full, and the final central result is full. Then

    a = g(u XOR v)
    b = g(v XOR w)
    g(a XOR b) = v.

One way to see this is to place the labels in two triples {0,7,14} and {0,11,13}. A pair gives a defined result exactly when its members are different and belong to one triple. The result is the third member. For both stages to be defined, u, v, w must be three different members of the same triple. Direct enumeration gives 12 admissible cases among 125.

Every full slice with two persistently full neighbours on each side therefore repeats its label every two ticks. This argument also covers the interior of a semi-infinite or doubly infinite full region.

### Ends and short regions

Once a neighbouring slice has fixed non-full P, the firing mask it supplies to a full slice is constant, in E = {0,1,2,4,8}. The following finite cases exhaust the remaining possibilities.

1. For a full block of length one to four with two fixed exterior masks from E, iterate the label tuple. The internal firing masks are adjacent XORs. Each new label is g of the XOR of its two incident masks. Exit if any label becomes undefined.
2. In a block of length at least five, the two slices at either end have one constant exterior mask and a driving interior label of period dividing two. Iterate the two end labels with the drive phase. The drive on the interior side enters by XOR with the neighbouring end label. Reversing the line covers the other end.

The following counts classify initial states by exit or eventual period. The last row counts ordered pairs of driving labels with initial phase zero. Including both orders covers either phase.

| Case | Total | Exit | Period 1 | Period 2 | Period 6 |
|---|---:|---:|---:|---:|---:|
| Length 1 | 125 | 105 | 20 | 0 | 0 |
| Length 2 | 625 | 593 | 32 | 0 | 0 |
| Length 3 | 3,125 | 3,113 | 4 | 8 | 0 |
| Length 4 | 15,625 | 15,609 | 16 | 0 | 0 |
| Two end slices with drive phase | 3,125 | 3,085 | 0 | 16 | 24 |

These are exhaustive transition checks, including boundary choices that might be impossible in an actual trajectory. Exit cannot occur once the relevant P masks have settled. A period in the driven row includes the phase, even if the input is constant.

For any fixed slice the argument needs only a finite neighbourhood. Radius four suffices to decide interior, short block or end and supply the interior recurrence. The local P masks stabilize, so labels in every fixed window eventually repeat with period dividing six. The two physical masks 6 and 9 share label zero. Recover the actual slice from the two incident firing masks at the preceding tick, using neighbouring labels and P masks. This establishes the result for the physical bits as well.

### Why arbitrarily delayed changes cannot hide a positive rate

On any interval where all P masks within radius five of a chosen slice are constant, the preceding argument applies to the central slice and the labels of its two neighbours. Every case has a uniformly bounded transient because the end and short-block systems are finite. An interval that ends before a cycle starts is a prefix of the same finite computation. A few ticks at the endpoints can be left unrestricted. There are at most 22 P changes among the eleven slices, independent of the length of the observation. Thus a length-T record can be specified by at most 22 change times and a bounded amount of other information. This gives at most a constant times (T+1)^22 histories for a single slice. For any fixed finite receiver the product bound is still polynomial. Its history entropy per tick tends to zero under every initial distribution. The exponent is only an upper bound.

### Six is attained

Use the following consecutive slice masks, applying D to each. All other slices are empty.

- 6, 7, 14 enters period two after one tick.
- 1, 7, 11, 6, 13, 14, 8 has period three from the start.

Place the two patterns on the same tube with one blank slice between them. That slice remains blank. The union has eventual period six. The replay checks the witnesses directly by listing physical vertices and firing cubes. The example concerns the finite receiver covering both patterns. It does not assert that one site has least period six.

## 3. Any finite width with random starts

A slice with no occupied diagonal in any transverse unit square makes both adjacent firing masks zero. It becomes entirely empty after one tick and stays empty forever. Neither side can transmit across it, even at the first update.

For independent identically distributed slices let q be the probability of that event. For independent sites of occupation probability p < 1 on A sites per section, q is at least (1−p)^A. In a 3 × 3 tube at p = 1/2 the exact q is 119/512, far larger than the empty-slice probability 1/512.

For q > 0 the probability that L specified consecutive slices have no such cut is (1−q)^L. Almost surely a fixed finite receiver is bracketed by cuts at finite distances. Its evolution is then determined by a finite random patch and eventually repeats. Under independent slices the cut distances have finite means and finite entropy. The two distances and the initial bits between the cuts encode the entire receiver history with finite expected length. Thus even the entropy of the entire history is finite in this case. No universal bound of six is claimed for wider tubes.

For independent random starts, keeping the probability of an uncut length L above a fixed positive level requires cross-sectional area growing at least logarithmically with L for fixed 0 < p < 1. This necessary condition follows from empty slices alone. It says nothing about sufficiency.

## 4. Next discriminating test

Begin with 3 × 4, the smallest rectangular cross-section left open by the thickness and 3 × 3 results. Seek a periodic background with two finite local encodings of a bit. Prove that arbitrary allowed sequences advance, give distinct readings at a fixed position and leave a reusable channel. Check collisions between consecutive symbols, the full earlier local history and whether a stored bit can affect an output. Compare with a silent channel and a periodic oscillator. If a restricted search fails, state the exact periods and encodings excluded. A general impossibility claim needs a separate proof.

The random-start obstruction tells us to try a prepared background or an initial distribution that rules out permanent cuts. A random sequence of allowed symbols can still provide fresh data. A complementary route is an extended three-dimensional background that can route around cuts. A successful engineered channel would establish transport. Spontaneous formation, noise tolerance and quantum selection would remain separate issues.

## Evidence

The finite examples and rule are specified here. Run three.py with Python 3.9 or newer and assertions enabled. Infinite-line arguments are written proofs. No Lean certification or outside review.
