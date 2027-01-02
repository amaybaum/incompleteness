# Which measurements survive calibration and reuse?

## Decision

**The same microscopic rule admits competing angular laws, even in a device that cycles through its settings without intervention.** One additional calibration test selects the squared cosine under explicit assumptions. Extending the test to the entire record of two readings has a measurable cost. The rule does not automatically enforce either calibration.

There are two other advances. A carefully prepared binary background carries two independent messages from one site to every lattice location at the earliest possible ticks. The front is anisotropic and fragile. Separately, a finite eight-value apparatus can write, read, clear and restore its full initial state every 5,152 ticks, without a tape of future probes. It repeats the original inputs.

Three investigations for #2127 ran in parallel independently of Claude, extending the [previous checkpoint](../physical/REPORT.md). They use the rounded nearest-neighbour rule on representatives zero through $q-1$,

$$
X_{t+1}=\left(\left\lfloor(\textstyle\sum_{\rm nn}X_t+1)/3\right\rfloor-X_{t-1}\right)\bmod q.
$$

The devices are separate examples. None establishes intrinsic electromagnetic polarization, a natural selection principle for quantum measurements, or polarization rotation accumulated in transit.

## 1. What selects the angular law?

### What rotation and calibration can establish

In the [phase scanner](choice.md), two waves pass through each other. A fixed cell scans their relative phase, a second cell gives the complementary outcome, and the sequence repeats. An angle step is a translation of a prepared waveform. Rotating a material object has not been derived. The reported click uses a threshold.

The [earlier equality-only alternative](../physical/table.md#three-complete-runs) fails the requirement that rotating one setting by 90° exchange hits and misses. At four settings, adding symmetry under interchange of the angles and perfect alignment fixes the projection table. A finer test gives a different verdict.

| Relative angle | 0° | 22.5° | 45° | 67.5° | 90° |
|---|---:|---:|---:|---:|---:|
| Scanner A | 100% | 75% | 50% | 25% | 0% |
| Scanner B | 100% | 87.5% | 50% | 12.5% | 0% |
| Squared cosine | 100% | 85.36% | 50% | 14.64% | 0% |

Both scanners pass the four-angle checks. Their geometry, timing, source and individual arm histograms coincide. Even monotonicity, reversal symmetry, complementary outputs and repeated cycling leave a choice of law.

### One extra test

Start at a chosen relative angle. Offset the analyzer one step clockwise or counterclockwise with equal probability. Compare the hit frequency with the frequency of agreement of two independent readings, one at the starting angle and one at a single step from alignment. Require equality at every starting angle.

With matched response, complementary outcomes and a monotone first half-turn on an even grid, this forces $p_j=\cos^2(\pi j/N)$ for $N$ settings. The [proof and stability estimate](choice.md#a-test-with-no-trigonometric-weights) use a recurrence for $2p_j-1$. The check does not insert cosine weights, but its required equality is a new assumption. Testing the two scanners rejects both. The six-angle device passes exactly.

### One click can hide a distinction that two reveal

Use six orientations 30° apart. Source A chooses 0° or 60° equally. Source B chooses 30° with probability 75% or 120° with probability 25%. Each single-angle click rate is the same for A and B. Now sample twice on the same run, at 0° and 60°, retaining the same starting slot.

| Access | Source A | Source B |
|---|---:|---:|
| First hit | 62.5% | 62.5% |
| Second hit | 62.5% | 62.5% |
| The two answers disagree | **75%** | **50%** |

A reader who chooses A on disagreement and B otherwise succeeds in 62.5% of equally likely trials. There is more information in this device. Three consecutive **raw** readings at the same site determine all 48 possibilities for source orientation and starting offset. This is an external decoding test. No embedded reader is assumed to have performed it.

The [sharp two-reading bound](bounds.md) covers every joint binary law with the exact first response. Define the second error as the largest change in second-hit probability from its single-use value. Define the mixture gap as the largest probability difference for any event on the two bits between the two source mixtures above, including all cyclic shifts of their center.

| Allowed second error | Smallest possible mixture gap |
|---:|---:|
| 0 points | 25 points |
| 10 points | 5 points |
| 11.11 points (exactly 1/9) | 4.17 points (exactly 1/24) |
| 25 points | 0 points |

The curve is linear between the listed vertices. [Two probe programs](bounds.md#two-echoes-at-the-endpoints) attain the two endpoints in the eight-level lattice with identical data and first probes. This measures a change in observed probabilities. A deliberate readout change can produce it without physically destroying any information. In particular the oscillator position in these examples still encodes the source.

### What stronger equivalence would imply

Require exact agreement of the mixtures for every reported pair at every setting, with the first reading calibrated. The [sharp minimum worst change](grid.md) in second probability rises from 25 percentage points at six angles to 29.29 at eight, 36.60 at twelve and **50 on the full circle**. Different assumptions on the available records or on the first measurement need separate bounds.

If the continuum equivalence extends to **all accessible later records**, the first bit exhausts the accessible information about the original angle. Additionally require that a measurement certain to yield its result leaves each later single-setting response unchanged on the corresponding aligned input. The ordinary two-step polarization transition then follows. The [continuum proof](grid.md#the-continuum-and-what-is-lost) also bounds the effect of imperfect equivalence. The lattice counterexamples make the missing step concrete. A physical explanation must show why a reader cannot use the extra records, or why accessing them changes the experiment.

## 2. How far can two levels carry a signal?

A [structured background](medium.md) allows two changes at the same site on successive starting ticks to send two independent bits to every site. At lattice distance $r=|x|+|y|+|z|$, the two raw values at ticks $r$ and $r+1$ equal the messages. The initial background is independent of the messages and tailored to the launch site and time. Finite constructions and a subsequence argument establish the infinite result. It works for every $q\ge2$, including the eight levels where the earlier flat background has an axial speed ceiling of one half.

The speed is 1 on an axis, $1/\sqrt2$ on a face diagonal and $1/\sqrt3$ on a body diagonal. No spatially periodic binary background can achieve this complete first-arrival broadcast forever. One stray initial flip can block two entire axial rays at their appointed ticks. The two bits occupy separate causal sectors. They are not interacting vector components.

A different [bounded-density result](medium.md#a-bounded-density-obstruction) excludes matching the previous singular point impulse with uniformly bounded scalar preprocessing and that same translated electromagnetic receiver, even over a thin region around the outer wavefront. It leaves extended smooth sources, growing gain and different sensors open.

## 3. Can the apparatus run again by itself?

The [closed cycle](renew.md#a-closed-write-query-and-reset-cycle) uses three oscillators and five pulses on each active stripe. After a write, an identical probe yields raw 5 or 4 at tick 529 on the flat even-coordinate stripe. The query changes the counter. Later pulses and reflections restore it. After **5,152 ticks both complete starting slices recur**, including the original inputs and probe. This proves indefinite repetition. All 16 write patterns have this common period. The apparatus can fit on a periodic grid with $4\times4\times1024$ sites.

A [separate design](renew.md#keeping-the-count-during-repeated-queries) keeps the count and bounces a single probe indefinitely. Its readout works on one common schedule for all five possible counts. Old data escape along an open axis. Both devices require calibrated initial conditions and external interpretation of the sample. Neither provides an ongoing supply of fresh independent events, free memory for a growing log, or autonomous preparation of the first probe.

## Next tests

1. **Physical access to the extra record.** Give the scanner an embedded receiver and test whether it can act on the three-tick distinction while preserving the original measurement services. Compare with the same apparatus restricted to a single threshold. This is the highest priority.
2. **Extended electromagnetic sources.** Replace the singular point impulse by a fixed-size smooth source. Keep the detector and background fixed across source positions, test several directions, and quantify the sensitivity to a one-cell error.
3. **Fresh inputs and renewal.** Replace the replayed data during an operating cycle, account for the outgoing old record and require readiness for another independent input. Separate the work of replacing the data from the physical recycling of the probe.

## Verification

Run the [driver](replay.py) from this directory with Python and NumPy.

```sh
python3 -I -B replay.py | diff -u expected.json -
```

The driver must succeed and give an empty difference against [expected.json](expected.json).

| Replay | Scope |
|---|---|
| [Scanner](choice.py) | 73,472 raw sample values and 524,288 full-grid comparisons |
| [Bounds](bounds.py) | Exact rational certificates for the six-direction trade-off and numerical checks on ten grids |
| [Echoes](echo.py) | 48 two-read histories using the exact axial reduction through tick 40,500 |
| [Broadcast](medium.py) | 1,157,184 raw readings, all 64 binary neighbourhoods, perturbations and rational edge tests |
| [Renewal](renew.py) | 16 full axial return identities, control experiments, five readout phase orbits and four three-dimensional replays |

These are deterministic checks, not independent trials. General conclusions rely on the stated proofs and finite identities. Tested with Python 3.12 and NumPy 2.3.5. These are exploratory results without Lean certification or external replication. No new premise or manuscript change is made.
