# A timing reference inside the analyzer

Can two detectors pass identical calibration tests, even tests of a whole set of readings, yet differ on whether an isolated receiver can tell A from B? **Yes.** Rearranging the slots can carry timing information. This changes the analyzer and its temporal correlations. It is a control for the [original device](clock.md), not a way to evade its bound with the same inputs.

## What stays fixed

Keep the 48-level rule, source profiles, train lengths, original point, threshold below 24, and 48-tick data blocks. At layer $l$ put $u=t-l$ and $v=t+l$ relative to a common launch. Keep the source term $-u-8s_{\lfloor u/48\rfloor}$ and use the following analyzer term during its window, adding the two modulo 48. The setting offset $b$ is constant.

$$
F(v)=2v-(v\bmod4)+8(C_{v\bmod24}+b).
$$

| Within the 24-tick pattern | Entries in order |
|---|---|
| 0 through 7 | 2, 0, 1, 1, 0, 1, 1, 2 |
| 8 through 15 | 1, 2, 0, 1, 1, 0, 2, 1 |
| 16 through 23 | 0, 1, 2, 1, 0, 1, 1, 2 |

The two trains can be initialized before meeting, just as in the original scanner. A uniform layer has three neighbours on each adjacent layer. Their sum divided by three is exact, giving the sum of traveling profiles. The added reference is part of the initial analyzer pattern, with no changes after launch.

At the original point $l=0$ in a block of relative source $s-b$ the raw value is

$$
[8(\lfloor t/8\rfloor+C_{t\bmod24}+b-s)+4\lfloor(t\bmod8)/4\rfloor]\bmod48.
$$

Each half of every eight-tick frame permutes $2,1,1,0$. Thus even the **raw single-frame histogram** at a uniform slot is unchanged. There is a stronger check. Select one unknown uniform slot and keep it through all six frames. The distribution of the whole six-click word is identical to the original for each relative source. [Framing.lean](Framing.lean) checks equality by sorting all eight six-bit words including multiplicity. The raw six-sample words do change, as does the ordering of clicks within frames. No exact point-by-point preservation or equivalence under arbitrary interventions is claimed.

## A finite reader with no launch time

Fix $b=0$. Give each spacetime parity its own identical reader, updating on its own ticks. A half-block of 24 physical ticks supplies 12 bits to each. For a first half with label $s$, the even and odd offsets produce the following words, shown as unsigned integers with earliest bit first and most significant.

| Relative offset | 0° | 30° | 60° | 90° | 120° | 150° |
|---|---:|---:|---:|---:|---:|---:|
| Even | 4074 | 3579 | 2239 | 21 | 516 | 1856 |
| Odd | 3952 | 2046 | 479 | 143 | 2049 | 3616 |

The second half is the same table with source index increased by three modulo six, because every click is complemented. The label B means index 1 or 4 and is invariant under this shift. Idle is all ones, code 4095.

1. In each reader initialize a 12-bit register to all ones. Shift in a bit and discard the oldest at each update.
2. Only emit when the register is an entry in the even row. Compare positions 9 and 11, numbered from zero. Unequal means B, equal means A on the four specified inputs.
3. No offset, launch parity or edge is supplied. Each reader runs the same logic indefinitely. A 24-tick gap of idle restores both registers.

**Why it works.** All 12 words are different. No nonaligned 12-bit window in two consecutive words from the same row, including idle, is any valid word in either row. Lean checks all $2\cdot7^2\cdot11=1078$ windows using shift and remainder, plus the table and comparison. The same-row restriction follows from blocks of even duration. Thus the launch-color copy alone emits, at offsets 22 and 46 of each block, with the same correct label twice. The first answer is available before the second half begins. The rule also locks in midstream once one full half-block has arrived, allowing for the initial register fill. There is no inferred distinction between the two halves from a constant periodic stream. If exactly one output per block is needed, the reader must know which half comes first, for example by observing startup from idle and toggling on each match.

**Scope.** This is a sufficient finite-state computation. It samples every other tick in each channel, including all bits used to acquire framing. It is not a two-query solution with unknown timing. The decoder uses a supplied comparator and memory, and its operation has not been realized inside the scalar lattice. The [replay](framing.py) also checks 216 raw histogram comparisons and evolves the two trains for all 216 three-label words on the six-source alphabet. Both parity traces, including their idle transitions, agree with the expected outputs. The full alphabet test uses index modulo three to label the two extra sources as well. The result depends on the known analyzer setting. Unknown cyclic shifts or switching the analyzer independently within the block require a new test.
