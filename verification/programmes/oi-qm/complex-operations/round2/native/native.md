# A persistent switch in the rounded cubic rule

**First result for [#2116](https://github.com/amaybaum/incompleteness/issues/2116).** The rounded dynamics admit a prepared channel that transmits an arbitrary binary train when enabled and blocks it when disabled. One fixed site actually takes the product of the command and each successive bit. The command survives every use. Its cost is substantial. It occupies two planes along the entire channel. This establishes conditional transport with a distributed setting. A compact controller placed at one crossing remains open.

## Which dynamics?

Write the two slices as previous and current. At each site the new value is $F(S)$ minus the previous value, reduced modulo $q$, where $S$ sums the six current neighbours in representatives $0,\ldots,q-1$. The [selected rule, SM §4.1.2](https://github.com/amaybaum/incompleteness/blob/47e1d0f6fad05f4385392663077c627fb72f9ebc/papers/SM.md#L308) uses $F(S)=S$. The [rounded alternative, SM §4.2](https://github.com/amaybaum/incompleteness/blob/47e1d0f6fad05f4385392663077c627fb72f9ebc/papers/SM.md#L358) uses $F(S)=\lfloor(S+1)/3\rfloor$. These are separate microscopic hypotheses. The latter violates linearity. Neither experiment changes the update with the command.

**Selected rule obstruction.** Let the two initial slices together be $B+P(h)+D(b)$ for command $h$ and data string $b$. Independent disjoint preparations suffice. For any fixed list of sites and times the raw output $V$ then satisfies

$$
V(1,b)-V(1,0)-V(0,b)+V(0,0)=0\pmod q.
$$

The evolution and projection onto those coordinates are additive for every $q$. Fixed scheduled additive injections preserve the identity. Any two distinct raw codewords for the blocked and transmitted values of a gated bit would violate it when that bit is one. Additive shifts remain possible. Nonlinear final binning, adaptive sampling and joint encoding are outside this obstruction. For example, adding two bits modulo four and testing for two computes AND in the detector.

## Construction and proof

Use $q=2$. The rounded forcing bit equals one exactly when $2\le S\le4$. Work on the cubic lattice with values constant along $y$. On both initial slices set the planes $z=1,2$ to the single command bit $h$. Set all other sites off the data plane $z=0$ to zero. For any string $b_0,b_1,\ldots$ put a pair of ones at $x=t-2-4i$ and $x=t-3-4i$ on the data plane for each $b_i=1$, for $t=-1,0$. Fill the gaps with zeros. The sites used by different bits are disjoint on each slice. The detector at $(0,0,0)$ starts blank on both slices.

1. **Command retention.** With $h=1$ each command site sees five or six ones. With $h=0$ each sees at most one. All exterior blank sites see at most one. The forcing is zero in each case, so both slices keep their prescribed values forever, independently of the data.
2. **Enabled.** Let $l,m,r$ be three successive current data values along $x$. Then $S=l+2m+r+1$. In any train with all runs of length at least two, unequal outer bits give $S=2$ or $4$. Equal outer bits imply a constant triple, giving $S=1$ or $5$. Thus the forcing equals $l\oplus r$. For the stated right-moving train the previous value is $r$, so the next value is $l$. Translation preserves the run condition, proving propagation by induction.
3. **Disabled.** At each of $x=0,1$ the data plane starts with two zero slices. As long as this pair of columns is blank, each of its sites sees at most one active neighbour. Hence it stays blank by induction, regardless of the subsequent motion elsewhere.

Consequently the current residue at the origin at times $2+4i$ and $3+4i$ is exactly $h b_i$. The two intervening ticks are blank. There is no readout computation, clock input, rewrite or reset during the run. Identification of numbered slots uses the preparation time. The output is a passing signal without a permanent diary. Global reversibility follows by solving for the previous slice from the other two. In particular blockage does not erase the data from the world.

## What is reusable?

The command is unchanged and the same detector serves arbitrarily many separately chosen inputs loaded in advance. The enabled pulse continues down the channel. The disabled case prevents arrival, so a collision with an identical incident pulse at the detector under both settings has not been shown. The two command planes, synchronized pulses, empty cells and timing convention are prepared resources. On an infinite lattice a finite experiment needs only the initial backward cones of the observations. Alternatively the pattern works with periods $4(n+1),3,5$ for $n$ bits, using one extra blank slot and two blank layers around the periodic boundary. That costs $24(n+1)$ command sites across both planes, each initialized on two slices. A second lap replays old data. Only the first lap counts as independent uses.

This answers a narrower question than changing the command between operations on a retained state. The test supplies neither a five-way query processor nor the tilted reversible controls of the reconstruction argument. It does not establish spontaneous preparation, resistance to perturbations, or the same mechanism at large $q$.

## Replay

Run `python3 -I -B native.py` and compare stdout with `native.txt`. The full six-neighbour calculation covers both commands, every five-bit string and two laps on 360 sites. It checks the enabled translation, disabled gap, raw output, reverse evolution and selected-rule mixed differences. The periodic calculation is finite evidence. The arbitrary-length argument above is analytic.
