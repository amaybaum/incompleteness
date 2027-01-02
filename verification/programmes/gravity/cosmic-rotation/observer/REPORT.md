# Can a reader acquire its own clock and recover an old answer?

## Decision

**An old bit can be used again after the first receiver has cleared, without changing its next reading.** Adding one oscillator to the outgoing channel gives a local copy 152 ticks after the primary reset. A different placement corrupts the next primary reading. The existence result relies on a prepared, open channel.

**Timing is an independent resource.** For the original unmarked, isolated polarization signal, a single port and the two separate spacetime parities limit a positive B command to 75% guaranteed accuracy under the specified distribution. A marker or a changed analyzer removes the ambiguity for a finite-state decoder. The lattice implementation of that decoder remains open.

**At fixed precision, the medium matters.** On all constant backgrounds with two through ten levels, an arbitrary launch confined behind a plane cannot generate the isotropic front at the proposed speed. A spatially uniform background that varies with time can violate that bound. An eight-level physical probe can select between two diagonal streams by their timing.

Three parallel investigations under #2127 and #2128, independent of Claude, extend the [prior checkpoint](../search/REPORT.md). These are different preparations of the same family of rounded rules, with different alphabets. They are not a single integrated apparatus. No physical premise is proposed for adoption.

## Breadth and depth

Each line tested several ways a favorable interpretation could fail. The depth test required a stronger construction, a new restriction, or an exposed assumption with a concrete control.

| Line | Breadth checks | Decisive finding |
|---|---|---|
| [Original polarization port](clock.md) | Pool both parities, restrict to one command, change the start time, add a marker, vary the stream | Identical raw histories in separate parities obstruct an isolated command. Some transitions in a continuing stream supply an internal timing clue. |
| [Timing control](framing.md) | Reorder analyzer slots, check the calibration again, include idle transitions | An alternate analyzer retains the entire six-click fixed-slot distribution but permits boundary detection in one parity. |
| [Fixed-precision fields](precision.md) | Three propagation directions, phase-selective oscillator, arbitrary launches, varying background | Half-speed axial bound for constant backgrounds in range. Nine levels allow a unit-speed leading ray on a time-dependent background. |
| [Exported information](export.md) | Delete either input to the interaction, displace the oscillator, repeat, add more receivers, stop the train | A moving oscillator position records earlier data, returns to readiness and leaves the outgoing pulse available to further stations. |

## Why the 75% ceiling and four-click result agree

In the [four-click experiment](../search/inference.md#four-clicks), an outside reader knows the first eight-tick frame and can combine every tick. Here a single-site port supplies no timestamp. Every influence in the lattice has the same value of $t+x+y+z$ modulo two as its consequence. No single cell event can pool the two parities at that port. Each parity of a particular B run can be reproduced separately by an A run shifted by one tick. This is true even of the unfiltered samples.

- The 75% statement concerns an unmarked single block, equal mixture priors, the stated source weights, and an answer B defined by at least one positive event. It is a uniform guarantee over arbitrarily late launches. The upper bound holds for the channel restriction. Abstract separated readers attain it. A native implementation of those readers has not been shown.
- With a continuing independent stream, a finite-state reader can lock on a group change. The mean index of its first decoded block is $22/7$ for the specified distribution. It may wait forever on some streams.
- A single extra missed click before launch gives a guaranteed answer from block one. Alternatively the revised analyzer carries a timing pattern in its regular frames. Both solutions pay for timing in their preparation. Neither requires feeding a time label to the decoder.

## What was physically recovered?

| Tick relative to the input round | Event in the eight-level construction |
|---:|---|
| 660 | The primary receiver holds the answer. |
| 1,627 and 1,628 | Its two complete local slices match the initial pair. |
| 1,665 | An arriving pulse and the second oscillator jointly change a neighbouring cell. |
| 1,780 | The old answer is readable from the second oscillator's position. |
| 2,288 | The primary receiver reads the next input. |

Six nearby stations can hold the same classical bit at once. There is no fixed bound on the number of suitably spaced stations if larger distances, preparations and delays are allowed. The [timing proof](export.md) uses an ongoing supply of incoming pulses. A finite unpadded last bit has a different receiver position. The first observer cannot reconstruct the former input from its restored state alone. The second reads the exported trace.

## Limits of the propagation result

For a unit normal with absolute components sorted $A\ge B\ge C$, the advance at tick $t$ from the initial plane is at most

$$
(A-B)+t(A+B)/2.
$$

The axial limit is $1/2$, below $1/\sqrt 3$, even allowing arbitrary codes behind the plane. The [precise condition](precision.md) is a constant background $b$ on both initial slices and $\max(b,q-1-b)\le9$. The bound concerns propagation into this medium. The test for an active detector additionally assumes a specific pinned source. The oscillator selects time slots at first contact. It gives no general vector coupling, free spatial rotation, repeated detector cycle, or evidence of accumulated cosmic birefringence.

## Verification

The [driver](replay.py) replays the four calculations against [expected.json](expected.json). Use Python 3.12 with NumPy and Lean 4.37.1 in this directory.

```sh
set -e
for f in Port Framing Front Scatter
do
    lean "$f.lean"
done
python3 -I -B replay.py > replay-output.json
diff -u expected.json replay-output.json
```

| Lean file | Checked scope | Additional evidence |
|---|---|---|
| [Port.lean](Port.lean) | Raw alias identity, induction on bipartite local updates, event coverage, rational aggregate bound | [Clock replay](clock.py), coupling and launch averaging in prose. |
| [Framing.lean](Framing.lean) | Sorted six-click laws, code words, comparison, no false alignment in all 1,078 windows including idle | [Analyzer replay](framing.py), layer reduction and reader composition. |
| [Front.lean](Front.lean) | Signed rounding bounds, no modular crossing in the relevant region, spatial and temporal induction for integer projections, local pinning and hit arithmetic | [Field replay](precision.py), continuum scaling, detector timing and the varying-background control. For integer normals use twice the projection as the height. Real normals follow by continuity of the finite-time plane bound for finite launches, or by the direct geometric proof. |
| [Scatter.lean](Scatter.lean) | Free profile identity, every update at local times −12 through −6 and layers −8 through 4, repeated timing inequalities and an infinite arithmetic progression of eligible sites | [Reader replay](export.py), exterior matching, incoming and outgoing crossings and multi-station composition in prose. |

The files print their axiom dependencies. Ordinary CI is separate from these local kernel checks. Full three-dimensional composition, controller realizability and physical identification with light are outside the formal certificates. The computations are deterministic checks without external replication.

## Next tests

1. **Native decision and reset first.** Build the marker-assisted reader inside the actual rounded lattice. Require a downstream event, unchanged original samples and a reset across arbitrary fresh labels. Compare an isolated threshold port with a port that also carries the raw level.
2. **Structured media.** Seek a fixed-alphabet background and a local coupling that deliver the same speed in axial, face and body directions for localized edits. Require a nonzero macroscopic response, beyond one surviving leading ray.
3. **Return access.** Feed the recovered bit into a later choice at the primary receiver. Test whether a return path can preserve future readings, account for every auxiliary pulse and bound any signal to earlier stages by locality.
