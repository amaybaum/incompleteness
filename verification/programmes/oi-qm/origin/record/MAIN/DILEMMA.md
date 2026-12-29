# Why OI's lattice law can't have both the pairing and a store (coordinator, 17:00 UTC, unchecked by others)
**Class.** Second-order law on a graph: next_i = P_i(values of the neighbours now) - before_i, digits mod a prime p. No self-term (OI: centre independence, A4). Nearest neighbours. Neighbours share no neighbour (true for the cubic lattice: no triangles).
**Mutual influence** (the pairing of (before, now) is kept): dP_i/dx_j = dP_j/dx_i for all i, j.
**Theorem (LEAN, `Dilemma.lean`, `linear_form`).** Then every P_i is a constant plus multiples of single neighbours: **the law is linear.**
*Why.* dP_i/dx_j can only contain neighbours of i, and dP_j/dx_i only neighbours of j. They are equal and share no variable, so they are constant.
**With `Linear.lean` (LEAN):** a closed store under a known linear law is foretold with one running digit and a clock, whatever its size.
**So in this class:** the pairing (needed for the limit) forces linearity (OI's A5), and linearity makes the window digits of a closed store foreseeable (known law, inputs fixed beforehand). The attack itself is proved for the window model (`Border.lean`, `linear_store_falls`); carrying it over to a region of the lattice is by hand.
**"Mutual"** is judged on the reduced form of the functions (exponents below p); without that the theorem is false (x^p y^p).
**Reading.**
- Good for OI: A5 doesn't have to be a separate stipulation if mutual influence is demanded. On the cubic lattice A5 follows from pairing + A4 + nearest neighbours. (It replaces one premise by another. Whether mutual influence is better motivated is a separate question.)
- Bad for the last round's store: it can't be built from this law.
**Ways out.** (a) triangles or longer range (control in Lean: three sites that are all neighbours, P_i = product of the other two; mutual, not linear); (b) a self-term; (c) a second kind of digit on the links: site-link-site is a triangle, and the sum over links of m_ij x_i x_j gives a mutual law that is linear in the sites once the links are given. OI has link variables (A6), but no law of motion for them. (d) giving up the pairing somewhere, as OI's own state-dependent example does.
**Limits.** Prime p, polynomial form, formal derivatives as the meaning of "mutual"; known couplings. It says nothing about laws outside the class.
