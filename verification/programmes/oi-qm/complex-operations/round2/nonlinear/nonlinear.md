# A digital mirror gives exact tilted controls at growing cost

Independent first report for #2116 / #2117, investigation 2

**Yes in a designed reversible lattice. The physical origin remains open.** A single rule on a finite alphabet executes any finite word over A, B and idle. Its three terminal binary means satisfy the calibrated identities exactly on the six axial preparations, their continuations and independent mixtures. No word-specific probabilities are stored. Each extension needs more space. This is an engineered classical realization of the interface in the baseline Theory §2, with no derivation from the selected additive OI rule.

## Where the tilt comes from

Allow signed permutations and an elastic reflection that keeps components tangent to a plane and reverses the normal component. For an integer plane normal n in X,Z, these requirements give

$$
T v=v-2n(n^T v)/(n^T n).
$$

Minimize squared normal length within this family. A genuine tilt needs two nonzero entries of different absolute values. The smallest cost is five, attained by n = (1,0,−2). Then T takes (X,Y,Z) to (U,Y,−W) with U = (3X+4Z)/5 and W = (−4X+3Z)/5. Use A(X,Y,Z) = (Y,−X,Z) and B = T A⁻¹ T. Immediately YB = U, UB = −Y and WB = W.

The local mixer uses integer dot products, doubling and subtraction. Its plane is program data. Neither a table of B entries nor complex amplitudes occur in that mixer. **Euclidean reflection, the chosen plane, signed turns and the linear probability calibration are supplied.** The economy of this derivation does not explain why an OI substrate should provide them.

## Local construction

For a word of length L start with a signed axis vector followed by 2L zero triples. These are balanced base-five digits, least significant first, from −2 through 2. Each slot has three consecutive sites.

| Slot | First site | Middle site | Last site |
|---|---|---|---|
| A | 5I | A | 5I |
| B | 5T | A⁻¹ | 5T |
| Idle | 5I | I | 5I |

For a mixer M, digit v and stationary carry c, form r = Mv+c. Emit the balanced remainder of r modulo five and keep the quotient. Starting at zero carry, each component stays within ±4 since the largest absolute row sum is seven. A signed permutation acts digitwise. Summing the carry equations with place weights proves integer multiplication. After each mixer the vector norm grows by five, so every intermediate integer fits the width and the final carries vanish. After L slots the integer vector divided by D = 25^L gives the exact target. Padding the input with more zeros leaves every earlier represented value unchanged.

Use an infinite square lattice. Each tick performs a local permutation then shifts eastbound and northbound tracks one site in their respective directions. Program labels and carries stay put. Allow plane normals with components in −2 through 2, with only the chosen normal used here. Only one row has active labels, ending at a fixed detector at the origin. The initial digit train enters from the west with a validity bit on each digit. Other labels and invalid packets bypass collisions. The program is static from the start. In the baseline Limits §2 protocol the data source writes only its A/idle slots and the query source writes only its B/idle slots. The geometry, clock and padding depend only on length.

At a live site let p be the digit and carry fields, F their specified next values and s an equally wide northbound spare. The collision is

$$
(p,s)\longmapsto(s\mathbin{\mathrm{XOR}} F(p),p).
$$

The second output recovers p and another XOR recovers s. Use six signed six-bit fields per bundle, reducing outputs modulo 64 on unused encodings. An additional coin lane shifts north everywhere. At the detector only, that lane takes the place of the second carry field in p for both input and output, leaving that stationary carry untouched. Validity and labels are unchanged. Blank spares arrive from below. All spent inputs travel north without another active encounter. Independent shifts and collision inverses give a global inverse even off the prepared states. This costs O(L) ticks and O(L²) fresh local bundles including discarded history. Operational reversal of a rotation does not erase that history.

At the level of reversible Boolean gates the local permutation needs just one nonlinear gate **type** in addition to affine wiring. Compute each output bit of F as an XOR of Boolean monomials, forming products by Toffoli gates into local clean bits, toggling the target and undoing scratch work. Include label and validity controls in the Boolean functions. Swap by affine wiring. Zero nonlinear types cannot suffice for a fixed terminal bit under separate source encoding. Affine updates leave that bit a parity of separate contributions, which cannot give the five-block predictions of Limits §2. In particular the all-zero string forces yes for every query, eliminating query dependence even conditional on a common random seed almost surely. This is a gate-type minimum only. The site permutation can be large.

## Fixed binary detector and a sharp resource bound

For a chosen coordinate let x be its final integer value. Take a fair bit b and independent uniform balanced digits forming V on [−(D−1)/2,(D−1)/2]. Then 2V−b is uniform from −D to D−1. Return yes when x exceeds it, giving probability (D+x)/(2D). A local implementation starts carry g at b−1 and updates

$$
g' = \lfloor(g+x_i-2V_i)/5\rfloor
$$

on successive digits, with a final zero coin digit. The last outgoing bit tests g′ ≥ 0. Iterated division tests the sign of x−2V+b−1. Only the final bit is read at the scheduled time.

**Exactly 2⌈L/2⌉ uniform five-way digits suffice and are necessary in the worst case**, allowing additional independent fair bits and deterministic axial input. Every consecutive run of B has the form T A⁻ᵏ T with denominator dividing 25. There are at most m = ⌈L/2⌉ such runs. Thus the first 2(L−m) digits of x vanish. Set those coin digits to zero as well. They leave g unchanged, reducing the comparison to scale 25^m.

For necessity, start north and alternate B,A beginning with B. Normalize integer numerators by multiplying the denominator by 25 only at B. Modulo five each B makes the Y numerator zero and maps the Z numerator to −12X+9Z. X is zero modulo five before every B because the intervening A takes X from Y. Hence Z ends at 4^m modulo five. The yes probability retains the entire factor 5^(2m) in its reduced denominator. A bounded deterministic sampler with k uniform five-way digits and any bounded number of fair bits has denominator dividing 5^k times a power of two. Biased sources and unbounded stopping times fall outside this bound.

## Evidence and scope

Run `python3 -I -B nonlinear.py` and compare with `nonlinear.txt`. The replay simulates the active row with blank inputs and scheduled coins, checks 182,250 mixer inputs and inverses, all six axes through length five, 3,750 direct detector paths with full coins, all 160 five-block cases and 32 repetitions of A² then B². Longer readout checks count paths by carry using the reduced coin budget. The alternating denominator check covers lengths 1–128.

The checks use exact integers. No formal certification is claimed. The construction spends an independent seed, prepared apparatus and growing storage. A fixed finite installation still faces the baseline Limits §3 obstruction. Neither operational completeness, joint recording, spectator consistency nor a spontaneous source of these programs follows. The next physical question is whether comparable scattering and readout arise without installing this arithmetic apparatus.
