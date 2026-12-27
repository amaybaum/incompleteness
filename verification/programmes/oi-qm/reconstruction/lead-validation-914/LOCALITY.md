# 1 · When can a new choice reach a distant record?

**Goal link (§A.47).** For #914 and H-Bell, can an observer's fresh local choice change the other commitment by its deadline? Forming a connection in advance, storing shared information and transmitting the new distinction are separate requirements.

**Decision.** A fixed finite patch of a finite alphabet choosing actual relative offsets by a fixed interpretation gives a uniform reference bound. Degree and translation covariance alone permit unbounded one-step influence in that metric. The proposed prepared OI branch lacks an operative address rule on which to decide between these cases.

## Which distance?

Fix one site identification throughout. On $\mathbb Z^d$ use $d_1(i,j)=\|i-j\|_1$, and on periodic cubes use the minimum over lifts. Bounds must hold across arbitrarily large boxes and times. Separately count hops in the current coupling graph, symmetrized for spatial distance. For causation retain the input directions and times. A snapshot of chosen edges can omit the reads that choose them. [Main's full dependency graph][main] collects possible dependencies across states. For changing graphs even a path in their union need not occur in temporal order. A physical distance needs an operational calibration by rods, clocks or actual propagation. No equivalence among these three distances is assumed.

## A sufficient address hypothesis and its consequence

A device with the same finite local description wherever it is used might plausibly interpret the same local instruction the same way. What matters is what the instruction resolves to. Write $A$ for the **whole** finite site alphabet, including both phase slots and auxiliary memory. Fix a finite reference patch $P$ and $m$ ports. For every update, box and site $i$, let port $j$ resolve the word on $i+P$ by the same map

$$
f_j:A^P\longrightarrow \mathbb Z^d\cup\{\bot\}.
$$

Here $\bot$ means no address. The other outputs are actual displacements from $i$ before periodic reduction. A token requiring a further lookup has yet to satisfy this condition. No upper length is specified.

**Bound.** The union $D$ of nonempty outputs contains at most $m|A|^{|P|}$ vectors. This includes even addresses selected on words that never occur. For a pull update reading only the patch, self and these addresses, put

$$
E=\{0\}\cup P\cup D,\qquad L=\max_{e\in E}\|e\|_1 .
$$

Agreement on $i+E$ fixes the word, therefore each selected location, every value consulted there and the entire next site. Reduction modulo a box can identify addresses but cannot increase their minimum-image lengths. The count bounds the number of vectors. Even a single output can have a very large fixed length.

Include all tests of rejected candidates, selector inputs, creation, erasure and later interpretation of edges, incoming writes, conflicts, lag and memory updates. For example, if a sender with read set $E$ writes at offsets in a finite menu $W$, a recipient must allow senders at $-W$ and hence inputs throughout $\bigcup_{w\in W}(E-w)$ relative to itself. Include the recipient's own reads and any arbitration inputs too. Take $L$ on the expanded finite set. Fixed finite stages of such reads compose by sums of offsets. An unrestricted pointer traversal, global arbitration or an uncharged decoder stops this inference.

Translation covariance can be weakened to a finite uniform menu of these assignments with selection itself supported in a fixed patch or specified in advance independently of state and settings. Even with infinite alphabets, a common bounded offset menu on this lattice and a uniform bound on all selection and interpretation reads suffice. In fact bounded length of resolved addresses is equivalent to a finite union of possible vectors on the lattice, using minimum representatives for a family of tori. The weaker issue for outcomes is **functional support**. A long read always cancelled before any output need not enlarge it. A bound on effective reads does not bound unused labels.

**Composition.** [RegionTower][cone] supplies the induction given a finite reading set at each site. Here each predecessor adds at most $L$ in $d_1$ by the triangle inequality. For a post-intervention difference confined to $U$ at cut zero and a fixed record supported on $V$ at cut $k$, a changed record requires

$$
d_1(U,V)\le kL .
$$

Indeed if the bound fails the inputs agree everywhere on the iterated predecessor set, so the two restrictions to $V$ agree. Any common function of that restriction agrees as well. This uses explicit support, even on the infinite lattice. Single-coordinate insensitivity tested only on a restricted family need not ensure agreement under joint changes.

For a record built over time, take the union of the predecessors of **each** input to the record, including which inputs to keep, clock, routing, failure flags, commitment and any subsequent use. At fixed response-relevant start and fixed other choice, trace any difference back to an actual setting difference. Some launch or new local write $(u,s)$ and contributor $(v,t)$ must have $s\le t$ and $d_1(u,v)\le (t-s)L$ for intervening updates bounded as above. Count any additional within-cut operation by its actual reads and writes. For a controlled apparatus use the supports for both programs, both phase slots, residuals and all admissible starts. Repeat with the wings exchanged. An early program difference starts its own clock. A longer setting-independent preparation does not add ticks to a later choice. Intersection of cones leaves delivery and response to prove.

## Removal controls

**Stored relation.** On an odd ring of $N\ge5$ sites allow a stored directed $N$-cycle $\sigma$ as well as bit pairs $(p_i,c_i)$. Use, solely as a counterexample,

$$
\sigma'=\sigma^2,\qquad p'_i=c_i,\qquad c'_i=p_i\mathbin{\oplus}c_{\sigma(i)} .
$$

Each site reads its own pointer and pair, then the successor's pointer and current. Squaring preserves a single cycle since $N$ is odd. The current cycle has one outgoing and one incoming arc per site and the rule commutes with relabelling, in particular translations. From the ordinary successor, induction gives $\sigma_t(i)=i+2^t\bmod N$. Take $N=2^{t+1}+1$ for $t\ge1$. After $t$ updates with zero data, compare that cut to the same cut with just $c_{i+2^t}$ flipped. The next $c'_i$ changes from zero to one. One graph hop costs $2^t$ in reference distance. There is no uniform bound over time and size.

On the single-cycle domain the inverse is unique. Recover $\sigma=(\sigma')^{(N+1)/2}$ since $\sigma^N=1$, then $c_i=p'_i$ and $p_i=c'_i\oplus p'_{\sigma(i)}$. On the new cycle the requisite data site lies $(N-1)/2$ undirected hops away. Varying just that bit changes the inverse output. Thus even graph locality of the inverse would be an additional condition.

An arbitrary stored neighbour needs an identity from a growing set, or a primitive incidence relation. The latter supplies the distant dereference. There is no fixed finite reference patch implementing the displayed dependence on the bit pairs. The degree bound holds per current graph. The union over all possible cycles is complete.

If only fixed-size site data are allowed and the relation has no encoding, the size-dependent fallback on even rings is $p'_i=c_i,\ c'_i=p_i\oplus c_{i+N/2}$. Flipping that single current on zero data flips the output at distance $N/2$. Here the interpretation uses the box size explicitly. Neither control is an OI formation claim. In the cycle example the ring-wide relation evolves everywhere from the outset.

## OI boundary and first missing operation

In the [SM ring][sm] the right read is $i+2$ when $c_{i+1}=0$, otherwise $i+1$. The other inputs to the new current are $c_{i-1}$ and $-p_i$. At $q=4$, length eight, with every unlisted entry in both slots zero, substitution gives

| $c_{i+1}$ | $c_{i+2}$ | Right offset | Next pair at $i$ |
|---|---|---|---|
| 0 | 0 | 2 | (0,0) |
| 0 | 1 | 2 | (0,1) |
| 1 | 0 | 1 | (0,1) |
| 1 | 1 | 1 | (0,1) |

Rows 1–2 transmit the farther change, rows 3–4 block it, and rows 1 and 3 show the selector itself matters. Rows 2 and 4 change the address without changing the result. This is the [published radius-two distinction][pair] on local equations. Selection has radius one and the full rule has radius at most two on **all** starts including modified ones. Its inverse uses the same current reads to recover the lag. The ring is separate from the nearest-neighbour cubic reference.

In [F4][f4] at first clock 4, start 8 and Bob request 1, a direct unit switch at site 4 changes Bob's pair at tick 6. The unchanged source lacks that contrast. At clock 5 the direct route fails. The autonomous program from site 8 can reproduce the first contrast via site 3 without delivering the switch at site 4. [The residual and removal checks][res] give no qualified native disconnection of a delivered unit effect. This finite comparison cannot supply an unbounded edge. [#1951][counts] shows a two-contact rule can fail to transfer products of paired counts even with the stipulated operations. It supplies no distant read.

The [reference cubic rule][option] has $L=1$ where every relevant update reads only self and face neighbours. SM's bounded reference graph selection, centre independence and statistical isotropy do not specify the full support on every prepared trajectory. Before inferring an exception one needs the fixed rule that resolves, writes and uses the prepared address, then its forward creation from common compact stock, persistence through separation, a fresh delivered choice and a changed remote record. Compare the source-free case and, where available, a native disconnection at matched distance, clock and delivery retaining all residuals. A shared read-only mediator as the sole route supplies only common past under local interventions. A fixed edge can carry a changing state. The [correction][correct] requires no rewiring during the run.

**Physical limit.** A visible-only metric would add a premise to [geometry from the coupling graph][space]. Even the reference cubic hop metric retains diagonal stretch. Sparse contamination bounds do not give endpoint or global curvature control [in SM][curv]. The [prepared metric and curvature condition][geometry] remains open. No physical speed, support of preparations, or laboratory result follows from the mathematical controls.

[main]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Main.md#L380-L382
[cone]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/lean-mathlib/OIBridge/RegionTower.lean#L254-L307
[sm]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/SM.md#L104-L112
[pair]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L71-L83
[f4]: https://github.com/amaybaum/incompleteness/blob/12db4f8709588ec7a3a77df431df47cda0dddfe9/verification/programmes/oi-qm/bell/selector-1060/RESULT.md#L5-L31
[res]: https://github.com/amaybaum/incompleteness/blob/12db4f8709588ec7a3a77df431df47cda0dddfe9/verification/programmes/oi-qm/bell/selector-1060/DETAILS.md#L37-L53
[counts]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/history-pairing-914/RESULT.md#L1-L13
[option]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Main.md#L432-L438
[correct]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-6814363546
[space]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/SM.md#L76-L82
[curv]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/SM.md#L150-L156
[geometry]: https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/papers/Substratum.md#L131-L133
