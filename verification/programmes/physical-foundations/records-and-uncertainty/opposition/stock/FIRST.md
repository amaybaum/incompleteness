# First derivation before reading the authors

The packet manifest had SHA256 b6dd2c72f66ef654315658a434be49299e1cc8c7ac577b86a3e62662390e5405 and verified cleanly. I have read no solutions yet. I take the challenge to concern a carrier pair at a designated site. All additions below use the binary field.

## Fixed word and pair guessing

Let q be fixed and p have arbitrary joint law μ on n bits. H and C preserve Q(q,p) = q·p by inspection. The image L of the subspace of all p variations is n-dimensional and Q vanishes throughout L. Thus L is its own orthogonal complement for the nondegenerate alternating polar form of Q.

Write outsider q readings as Bp+b and carrier output as Dp+d. Set K = ker B. Restrict the variation of the carrier to K. It is a totally singular subspace of one plane because all outsider q variations vanish, hence a line on a coordinate axis or zero. To exclude zero, put r = rank B. The dimension of L intersected with pure outsider p variations is n−1−r. Indeed an outsider p vector lies in L iff it annihilates all outsider q vectors from L, by self-duality. This intersection accounts for exactly ker B intersected with ker D. Since dim K = n−r, the carrier variation on K is precisely one axis. The assertion concerns the full cube, which is useful even when μ vanishes at many points.

Fix any v in K with Dv nonzero. Each pair x,x+v gives identical readings and opposite carrier values along the unknown axis. Even a decoder told the pair can succeed on at most its heavier mass. The optimum over words and unrestricted guesses, with no abstention, is therefore

    max over nonzero v of Σ_{unordered pairs x,x+v} max(μ(x), μ(x+v))
    = (1 + max over nonzero v of TV(μ, μ translated by v)) / 2.

To attain it, choose an invertible A with Av the carrier coordinate vector. Implement p↦Ap and q↦A⁻ᵀq by C gates, using binary row additions and three additions per swap. Swap q and p on every outsider with H. The outsider readings label precisely these pairs. The deterministic carrier bit equals q·v. Report the carrier value of the heavier atom. This includes n = 1. Guessing a predetermined single component alone can instead be made trivial by leaving the known q there or applying H.

If allowed any positive acceptance rate, optimize the conditional probability on one pair. For n≥1 this gives

    max μ / (max μ + min μ)

by pairing a heaviest atom with a distinct lightest one. In the uniform case any two distinct atoms work. Tiny acceptance can hide poor unconditional success. For a specified minimum acceptance and randomized filtering, sort the pair bins for each v by heavier fraction, accepting in decreasing order and splitting the last bin if necessary. Refining to pairs can simulate any coarser fixed-word filter. Deterministic filtering alone need not be able to split a bin.

## Physical preparation is a different question

For a carrier affine in the original p, D has at least one nonzero row. Any specified pair target therefore has unconditional probability at most the largest single parity probability, optimized over nonzero parities and signs. If arbitrary constants or affine corrections are implementable, the bound is attained by selecting that parity as one carrier row, taking the other bit deterministic and translating to the target. The restriction to homogeneous H,C and fixed q can obstruct the translation. In particular for q = 0 and target 00, the optimum is max over nonzero a of Pr[a·p = 0], attained by a C circuit. The zero input cannot go to a nonzero target under a homogeneous map. For q = 0 and target 11 both rows must be nonzero and independent. Equal nonzero rows would contradict the polar pairing of the carrier rows since each row is itself singular. A bound ignoring such offsets and constraints may fail as an equality.

If arbitrary nonlinear classical correction conditional on all final readings is physically allowed, it can flip the hidden bit according to the heavier label, with the deterministic bit handled separately. That can attain the pair guessing bound if the requisite constants and controlled translations exist. Affine output alone cannot in general implement a nonlinear guess. For example with independent equal biases toward zero on three p bits, pairing by complement is optimal and the heavier member has majority zero. This can beat the probability of every fixed affine parity target.

## Adaptivity to check separately

If every branch freezes to a word and all its controls are determined by the retained readings for that frozen word, a leaf containing x must also contain its paired x+v. Pairing directions can vary by leaf. The sum of the largest half of the atom masses is then a general ceiling, and the extreme-ratio ceiling still holds with filtering. The fixed-direction total variation optimum would require additional justification for adaptive words. One can test for a gap by considering trees of parity queries that successively split the remaining affine subspace until just a pair remains. A branch-specific vector may allow a better matching. Retention as a mere abstract record outside the model is insufficient. H on the carrier, reading q, and H back would already reveal the unknown bit if such records were free. Even a restriction to outsider readings could leak the same bit if swapping a site out and back were allowed without retaining the measurement in the final outsiders.

These provisional claims are scoped to the interpretation above. I will check the exact interface, especially the meaning of retention and which physical preparations are demanded, against the packet.
