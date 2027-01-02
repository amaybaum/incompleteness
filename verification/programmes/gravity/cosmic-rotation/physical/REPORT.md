# Can a local signal write a usable measurement?

## Decision

**Two independently chosen signs can leave a common physical record that routes later probes.** One eight-value scalar lattice does the writing, waiting and reading. Changing the readout schedule can also change the measured probability law while leaving the signals, stored state and random input unchanged.

The second result is a warning for reconstruction. We can implement the squared-cosine curve at four settings and also implement a conflicting curve. Agreement with the first by itself cannot establish that OI selects that law.

A separate localized launch sends two spherical responses when precision increases. On a uniform eight-value background of 3 or 4 the signal front is provably too slow along a coordinate axis for the same spherical wave. The preparation and precision matter.

These are three parallel investigations for #2127, independent of Claude, extending the [previous results](../interaction/REPORT.md). The common microscopic law is the rounded rule from papers/SM.md §§4.1–4.2 on integer representatives from 0 to $q-1$,

$$
X_{t+1}=\left(\left\lfloor(\textstyle\sum_{\rm nn} X_t+1)/3\right\rfloor-X_{t-1}\right)\bmod q .
$$

Every run starts with two slices. Subsequent updates use the same law. The examples have different preparations. None unifies a locally emitted Maxwell wave with the joint memory or exhibits accumulated polarization rotation.

## 1. Integrated measurement and memory

The [write and read experiment](record.md) uses a new spatial code. Each sender independently supplies one or two pulses to a stripe. Companion stripes balance the signal strength. Each arriving pulse moves an oscillator four layers. On the selected stripe its position after both arrivals indicates whether the chosen relation holds.

| Inputs on the opposite-sign stripe | Final layer | Raw value at the designated return |
|---|---:|---:|
| Both positive | −16 | 3 |
| Either order of opposite signs | −12 | 5 |
| Both negative | −8 | 3 |
| Either missing | 0, −4 or −8 | 3 |

The raw column uses the flat eight-value background and an even transverse coordinate. A complementary stripe tests equality. The oscillator can wait indefinitely in isolation. A fixed probe reflects from the recorded position. Supplying just the stored position reproduces the outputs. Removing the probe or oscillator erases the designated response. Reading preserves the record for any finite train at the proved spacings. A two-tick probe slip can instead write another count.

This provides a physical action on a joint record. It requires prepared pulses, stripes and timing. The stored count can retain more than the answer. It is not a demonstration that the earlier simultaneous mask stores its result, that a receiver resets or that it generates its own probes.

### What the same device can be made to report

A [generalization using timed echoes](table.md) realizes every finite Boolean table at a single later cell. Each sender's pulses add its part of an index to the memory. Probe timing selects the accepted indices. The cost is linear in the size of the enumerated index range and can grow rapidly with the number of inputs.

The full axial replay first reproduces the previous four-by-four comparison, now with all nine missing-input cases rejected. In a second test the two input angles independently take values 0°, 45°, 90° or 135°. A third input is one fair bit. Both devices below have the same input code, random law, recorded positions and time of observation. They differ only in their prepared probe trains.

| Relative angle | 0° | 45° | 90° | 135° |
|---|---:|---:|---:|---:|
| Projection program | 1 | 1/2 | 0 | 1/2 |
| Equality program | 1 | 0 | 0 | 0 |

These are exact fractions across the two possible bit values for every setting pair. No external decision occurs after launch. The bit is supplied to a common receiver. This is a different architecture from the earlier two private encoders and does not violate their visibility bound.

## 2. Causal electromagnetic emergence

The [front theorem and impulse experiment](causal.md) hold the surroundings fixed as the source changes.

**Fixed alphabet.** For any change confined initially to one side of a plane in the flat eight-value medium at 3 or 4, a fresh outer layer receives at most a one-unit change. It cannot excite the next layer immediately. The front advances at most one axial layer every two ticks, even allowing modular crossings behind it. A plane pulse attains the bound and a wide finite patch attains it over any prescribed time. A spherical front at $1/\sqrt3$ would need about 0.577 layers per tick along the axis. The proof is specific to the stated backgrounds. The patterned binary background below even permits speed one on a ray.

**Increasing precision.** Two independent edits at one site on consecutive initial ticks launch two impulses in separate spacetime parities. With calibrated scaling, a fixed smooth receiver and an external differential map, the measured fields approach a source-free Maxwell response away from emission. Both impulses have the same limiting spherical speed $1/\sqrt3$. At two ranges and three directions, the worst near-shell relative error fell from 30.90% at mesh denominator 16 to 4.38% at 40, with a small reversal between 24 and 32. The largest off-shell absolute error fell from 0.053539 to 0.000536.

The finest sample uses 1,638,400,000 levels per cell. The point impulse and readout gain are singular under refinement. The field map uses an external axis and has a blind direction for plane waves. The limit concerns smoothed responses. There is no proof of microscopic interaction between the two channels, a natural gauge principle or finite-energy electromagnetic matter.

## 3. Physical origin of the probabilities

**Uniform equilibrium cannot provide shared randomness at strictly spacelike separation.** The [history theorem](origin.md#why-uniform-equilibrium-cannot-supply-the-same-references) starts with independent uniform values on the entire initial pair. For any two finite observation regions with every cross-pair outside each other's lattice light cones, their complete histories are independent. Their past cones may overlap. The proof exploits the permutation of the older cell at fixed neighbours on tilted time slices. No assumption of linear response is needed. The theorem concerns passive histories under this particular equilibrium.

For the earlier four-message comparison this implies a worst probability error of at least **3.572 percentage points** across planar settings even when the response can deviate from a cosine, and at least **16⅔ points** on the three orthogonal axes of the three-vector test. These are lower bounds for that architecture. The [proof](origin.md#a-lower-bound-on-the-cost-of-preparation) also quantifies how much initial departure from equilibrium is necessary.

**Prepared references can be delivered.** At two levels per cell, a patterned background distributes a common selector and implements two separately chosen setting masks on the fastest rays. For eight directions, 64 equiprobable reference pairs approximate squared-cosine probabilities within 2.145 points. An externally tuned irrational mixture gives the exact eight-setting values. With independent redraws the response is flat. The two physical outputs require external compression and handoff to the old comparison in this test. The eight-level counter above is a separate end-to-end construction.

**The continuous case has a resource cost.** With fixed finite first messages and a finite shared label, even arbitrary private randomness leaves a positive uniform error under the stated separation assumptions. An [exact mixture of finite devices](table.md#resource-limits-for-a-continuous-curve) is possible with an unbounded random scale. The displayed construction uses a mean of seven setting digits per sender but infinite mean runtime and axial extent. It also works for other smooth probability laws. No optimality of those costs is claimed.

## Next decisive tests

1. **Selection of a measurement law.** Keep the same apparatus through a sequence of settings. Require a physical operation rotating it and a composable calibration test with independently prepared sources. Test the projection and equality programs against the same requirements. Identify which physical condition, if any, excludes the second. This is the highest priority.
2. **Fixed-alphabet causal propagation.** Search prepared backgrounds supporting localized responses in several directions with bounded gain, fixed detector geometry and a common speed. Test stability against nearby preparations and changes in the distant background.
3. **Renewal and common references.** Make the stored result control a subsequent probe without a preloaded timetable. Account for replenishing the reference, disposing of old signals and restoring the receiver over repeated measurements. Separate this cost from the cost of preparing a correlated initial state.

## Verification

From this directory with Python and NumPy run

```sh
python3 -I -B replay.py | diff -u expected.json -
```

The [driver](replay.py) must succeed with an empty difference against [expected.json](expected.json). Tested with Python 3.12.16 and NumPy 2.3.5.

| Check | Coverage |
|---|---|
| [Record](record.py) | 51 direct six-neighbour runs and 1,440 additional axial echo-slot checks |
| [Programmed echo](table.py) | 25 comparison cases and 64 angular histories, using the exact axial reduction |
| [Impulse](causal.py) | 966,680 raw grid comparisons plus flat front checks and numerical field tests |
| [Reference](origin.py) | 2,048 direct binary bank outputs and 384 control outputs, followed by separate table enumeration |

Counts are deterministic checks. The angular enumeration is exact. The field diagnostics use floating point. The mathematical claims rely on the proofs and specified local integer identities. Exploratory results only, with no Lean certification, external replication, new premise, manuscript change or new astronomical inference.
