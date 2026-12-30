# Can an observer find the sampling times by itself?

**Yes for a finite-state reader under explicit timing conditions. There is a sharp obstruction for a single positive command from the original lattice port.** The ordinary six-neighbour rule splits space and time into two channels. Pooling their readings is a real assumption. That distinction changes the answer even before any limitation on memory.

## Port and clock

Use the [scanner](../search/measurement.md) with analyzer zero. Each block lasts 48 ticks. A chooses $s=0,2$ equally. B chooses $1,4$ with weights $3/4,1/4$. The mixtures have equal priors. Starting at an unknown integer $T$, send an arbitrary sequence of blocks. Write $l=x+y+z$, $u=t-T-l$, $v=t-T+l$. The two train profiles are $-u-8s_{\lfloor u/48\rfloor}$ and $2v-(v\bmod4)+8C_{v\bmod4}$ on their respective windows, zero outside, with $C=(2,1,1,0)$. Initialize the two slices with their sum modulo 48 before contact. The three neighbours on either adjacent layer reduce the rule exactly to the one-dimensional wave update.

At the original port $l=0$ the raw value and click at block offset $i$ are

$$
X_s(i)=(8(\lfloor i/8\rfloor+C_{i\bmod4}-s)+4\lfloor(i\bmod8)/4\rfloor)\bmod48,
\qquad W_s(i)=[X_s(i)<24].
$$

Idle gives raw zero and hence click one. All tests use only this point. The stipulated service supplies its unmodified history, with no additional beam, timing line or launch-dependent apparatus initialization.

**Control with all ticks pooled.** Wait for the first miss. Relative to it, the clicks at offsets 2 and 8 are respectively 10, 11, 01, 00 for sources 0, 1, 2, 4. Equality means B. These pairs identify the whole first symbol, hence its first-miss offset (8, 3, 1, 0 respectively) and the frame. The first eight bits starting at the miss coincide for 0 and 1, so offset 8 is needed in the worst case. Subsequent blocks at known timing take just their clicks at 1 and 3, with unequal bits meaning B. This is a finite-state decoder. Waiting for the first miss across **both** parities is consequential.

## A physical command has a channel

Use the infinite cubic lattice, or periodic lengths all even with no wrap into the tested episode. Color a spacetime event by $(t+x+y+z)\bmod2$. Every input to the rounded update has the output color, including the two-ticks-old term. Therefore an action event in one color can depend only on port inputs of that color, provided that **all** changes from the source reach the reader via that one port. This holds for arbitrarily large memory and any fixed preparation of the reader. Jointly inspecting two colors externally violates this restriction.

Here is the alias, including the raw values:

$$
X_{s+1}(2k)=X_s(2k+1),\quad s=0,1,\quad 0\le k<24.
$$

It follows because the even entry of $C$ is one higher than the next odd entry. Compare a single source-1 block beginning at $T$ with two alternatives.

* On the color of the launch, its entire port history equals source 0 starting at $T-1$.
* On the other color it equals source 2 starting at $T+1$.

Idle padding agrees as well, including both edges. Thus **every single action event** in that B run is reproduced in at least one of the two A runs. No B-only positive command can always fire on B and remain absent on A. This allows variable command time, as long as success means that at least one event in a fixed set occurs. Defining the acceptance window from the true launch would supply an external clock. The alias also applies blockwise to streams, e.g. a sequence taking values 1 and 2 and the same sequence decreased by one with the launch advanced one tick coincide on the launch color. Each intended mixture label changes.

### A sharp quantitative version

Let $p_s(T)$ be the probability of a positive B command, coupling all initial reader randomness identically. For a single block,

$$
p_1(T)\le p_0(T-1)+p_2(T+1).
$$

For a uniform launch over any $m$ consecutive possible times the averaged probabilities thus satisfy $\bar p_0+\bar p_2\ge\bar p_1-2/m$. The mean success probability is

$$
\frac12+\frac38\bar p_1+\frac18\bar p_4-\frac14(\bar p_0+\bar p_2)
\le \frac34+\frac1{2m}.
$$

Consequently no reader can guarantee more than **75%** average success over the source distribution uniformly over arbitrarily late launches. This bound allows treating silence as the negative answer. Requiring a positive action for both answers is stronger.

The bound is tight for abstract readers obeying this separation, even with only clicks. Each color independently starts at its first zero and looks at five consecutive samples of that color, including the zero. Emit a B command for 01011 or 00000. The two words in launch and opposite color are

| $s$ | Launch color | Other color | Any command |
|---|---|---|---|
| 0 | 01010 | 01010 | No |
| 1 | 01010 | 01011 | Yes |
| 2 | 01011 | 00001 | Yes |
| 4 | 00000 | 01010 | Yes |

Only source 2 is wrong. The bound concerns the specified positive-command interface. A distributed output which an external agent combines may carry more information.

## Fresh streams can supply a reference

A useful short clue emerged in a search through unaligned words. In a continuing train, four same-color samples 1001 occur only across a $0\to4$ transition at offsets $-3,-1,1,3$ relative to the second symbol. But this transition need never occur. For broader coverage, run the same finite-state machine in both colors, once every two ticks per copy. It gets no indication which copy coincides with the launch. Group the four possible symbols into $\{0,1\},\{2\},\{4\}$. These groups differ from A and B.

1. **Seek.** Keep the last 18 clicks of that color. For every ordered pair $a,b$ in different groups form the word of nine odd clicks at offsets $31,33,\ldots,47$ of $a$ followed by nine at $1,3,\ldots,17$ of $b$. On a match emit $b$, clear the buffer and go to tracking. An exhaustive certificate checks all $2\cdot5^2\cdot24=1200$ possible alignments, including idle on either side. Each match is in the opposite color, exactly at offset 17 of the new block, and gives the correct source. These ten words cover every group change. Seventeen samples fail to certify this same triple of color, phase and source for three transitions by the trailing word alone. This is a window bound, not a general memory minimum.
2. **Track.** After emitting, skip 15 samples and read nine. These are offsets 1 through 17 on the next odd half-stream. The nine-bit prefixes distinguish all four symbols and exclude idle. Thus all future decisions follow by induction, one every 48 ticks. The first two of those samples already decide A versus B if another block is guaranteed. Waiting for nine also excludes the end of the train. Source 0 starts with eight ones on this channel.
3. **Release.** Reset after 18 successive ones or an idle tracking prefix. There are at most 16 consecutive ones in an ongoing half-stream, checked across all adjacent pairs. A gap of 48 idle ticks suffices for reuse. At startup, seek with an empty buffer and ignore initial ones. Every full block has a zero within its first nine samples on each channel. Thus the reader need not see the train begin. A full observed block followed by a block from another group suffices. The replay checks that the reader returns to its exact initial state after each idle gap.

The cost is an initial segment with no answers. With independent fair choices of A or B and independent draws within each, the probability of no group change among $n\ge1$ full blocks is $(5/8)^n+(2/8)^n+(1/8)^n$. Summing the tail gives a mean of $22/7$ complete or partial blocks through the first decision, counting the block of that decision. This is a block index, not elapsed clock time. No finite waiting bound holds for arbitrary streams. An indefinitely constant source remains ambiguous without an edge.

## One extra missed click

For guaranteed answers starting with block one, add a single source value 24 at $u=-1$. This yields a zero click one tick before the train. It changes no data click or raw value on the original port. The point is to supply a timing reference at that port. It is an extra preparation.

Each copy waits for its first miss and collects six samples of its color starting there. The copy seeing the marker reads one of 011111, 010101, 000001, 001010. The unmarked copy reads one of 010100, 010111, 000000. The sets are disjoint. The marked copy recognizes its role, keeps the five data bits and collects four more to emit at offset 17. It then tracks as above. The other remains silent until reset. Thus a one-tick leading symbol suffices, and zero such symbols cannot guarantee the positive B command under the preceding single-block conditions.

## Physical scope and replay

The two trains, including the optional marker, use the ordinary lattice. The recognizers are finite-state transducers respecting its two colors. The responding copy clears its decision buffer and emits a symbol each round. The other copy can retain recent history. Their threshold, memory, clock division and output gates are not compiled into that lattice. A literal one-edge threshold tap is already problematic. The first raw values 16 and 8 both click. Holding the other five neighbour contributions and older input fixed, changing 8 to 16 shifts the next raw neighbour by 2 or 3 modulo 48. A native adapter would have to handle this hidden difference. No proof of a service-preserving physical adapter or return-free coupling follows.

The [replay](clock.py) checks the timing tables, alignment uniqueness, 1,024 four-block runs using both launch parities and both protocols, plus 18,432 raw data samples across all three-block inputs with and without a marker. It evolves the exact layer reduction from separated trains, checking the second port at layer 24 during overlap. No artificial edits are made after initialization.
