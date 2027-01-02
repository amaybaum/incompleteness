# Can the same lattice propagate and measure polarization?

## Decision

**One rounded scalar lattice can approximate both polarizations of free Maxwell waves in every direction under a chosen preparation and readout. The two waves in that construction never interact microscopically.** No later single cell at one tick can compare their independent phases. This gives a precise gap between representing light and detecting it.

There are two constructive measurement results. A pulse can leave a lasting directional record without synchronizing the source to the receiver. A different apparatus can resolve an arbitrary relative phase to a specified angular accuracy. Neither measures an accumulated cosmic polarization rotation.

Three investigations for #2127 ran in parallel, independently of Claude, starting from the [previous results](../structure/REPORT.md). The question is whether the microscopic rules in papers/SM.md §§4.1–4.2 support a physical polarization prediction. The constructions use the rounded update on representatives from zero to $q-1$,

$$
x_{t+1}=\left\lfloor(\sum_{\rm nn}x_t+1)/3\right\rfloor-x_{t-1}\pmod q .
$$

The scalar and Maxwell limits below refer to a sequence of increasingly precise models. No premise identifies that sequence or these detectors with nature.

## 1. Integrated measurement

A [source and receiver](native.md) now capture the earlier correlation signal under the same microscopic law. Four axial source layers on the initial pair suffice. They extend across the transverse plane. One prepared layer of oscillators physically transmits or reflects portions of the pulse. After the encounter, the contrast between two layers repeats the two transverse patterns and their negatives. A local calculation on any two successive late slices recovers both signs even if the transverse sequences are aperiodic and their registration, arrival phase and travel distance are unknown.

The construction gives 131,072 correct paired site readings in the finite replay. A blank source or absent receiver gives zero direction. A proof extends the record indefinitely on an isolated infinite axis. A second oscillator layer at spacing $L\ge16$ can change that outcome. With the prescribed phase, even spacings restore both layers after at least $6L-39$ readable ticks. Odd spacings leave a record. The signal carries information away in the reset case. The detector does not certify when the transient has ended.

## 2. The electromagnetic continuum limit

Each update takes all its inputs from the same spacetime parity $x+y+z+t\bmod2$ as its output. Put a separate smooth scalar wave on each parity and distinguish them by two prepared reference levels. A [fixed local differential readout](limit.md) produces two divergence-free vector fields. Its continuum limit satisfies the source-free Maxwell equations at speed $1/\sqrt3$. At each nonzero continuum wavevector, on either frequency branch, the two electric amplitudes span the full transverse plane. On a periodic cube this represents every smooth free solution with zero spatial means up to normalization. A frame and length scale enter the readout. The two physical carriers have different microscopic structure.

For four localized periodic packets, relative field errors at fixed physical time fell from 30.54–53.76% at 24 sites per side to 4.08–8.41% at 72. The finest test used about $1.11\times10^{12}$ levels. These trials test convergence. They neither measure anisotropy at fixed frequency nor establish a low-cost route to light. The [finite-level direction obstruction](../structure/directions.md) still applies to its exact stencil.

### How much precision?

Let $h$ be the spatial and temporal step and $a$ the physical field value of one code step. All limits concern fixed physical time intervals, smooth inputs and controlled representative range. The error norm is spatial RMS or its equivalent volume-weighted norm on a fixed box.

| Task | Resolution statement |
|---|---|
| [Reliable scalar evolution](threshold.md) for every preparation within one step of the two target slices | $a/h^2\to0$ is necessary and sufficient under the lift conditions. |
| [Fixed number of cells](limit.md#error-proof) in the Maxwell readout | $a=o(h^4)$ suffices for field convergence and $a=o(h^5)$ also suffices for the first-order residuals. Optimal powers remain open. |
| [Growing number of cells in a shrinking physical region](resolution.md) | $a=o(h^2)$ suffices even for the first-order residuals, with enough range. At the critical scale a slab gives a nonvanishing magnetic error. |

**Why the precision matters.** Start both slices with the repeating eight-site pattern $00100101$ in integer displacements. After 40 updates it has returned with an offset and a changed velocity. At $a=h^2$ it tends to $t^2/40$ despite zero limiting initial position and velocity. The zero pattern stays zero. A separate smoothly curved wave stays pinned in a region even when initialized at the nearest levels. Rounding errors need not cancel.

## 3. Continuous phase

A [clocked array](angle.md) responds to two counterpropagating scalar trains. For $N\ge4$ the array resolves $N$ equally spaced relative phases exactly along matched paths and estimates any real relative phase with circular error at most $\pi/N$. The common carrier phase is unknown. A threshold crossing changes a local output by one third of the alphabet. The external readout combines $2N$ locations over two ticks. At the specified flight time the alphabet cost grows as $N^3$. The proof concerns a family of devices.

There were 86,016 comparisons on the phase grids, 256 full lattice trials and 144 paired frequency checks. Changing the phase keeps the arrival windows fixed. An eight-layer differential delay can imitate one angular step. Two frequencies cancel a common delay if the phase offset is frequency independent. Removing the reference can give a false reading. The effect is scalar interference with a prepared reference. Neither propagation direction nor either mirror supplies an accumulating rotation in the construction.

## What the receiver can physically use

The [causal separation proof](sectors.md) applies even to nonlinear hardware and modular crossings. The integrated carrier puts its two signs in opposite spacetime parities. The Maxwell construction does the same for its two independent potentials. In either case the state of a single event cannot depend on both independent inputs. Randomized tests of one event have worst-case probability error at least **50 percentage points** for an equal-weight phase analyzer over all four input corners. A fair random output attains that bound.

The integrated record is distributed. Its interpretation uses several values. The phase array succeeds because the two incident trains reach common ancestors of the same output. This is why the devices cannot simply be connected by identifying their abstract vector or phase labels. No general exclusion of other encodings, distributed decisions or effective electromagnetism follows.

## Next decisive test

Prioritize a common physical interaction. Seek two independently controllable polarization amplitudes **within one causal sector** that retain the continuum propagation check and can interfere in a single detector output. Change one input at a time at fixed total intensity, with an analyzer selected independently. Measure the four-corner probability contrast before attempting to fit any rotation law. The separated construction gives zero. A balanced ideal analyzer has contrast two. Also check whether an autonomous observer can perform a comparable task using a distributed record, specifying its downstream physical action.

For the limit itself, bound the precision cost for a fixed detector and test stability without selecting the reference offsets by hand. For the phase array, require a missing-reference flag and independent endpoint calibration. A phase estimate alone cannot distinguish an endpoint rotation from a propagation effect.

## Verification

From this directory run

```sh
python3 -I -B replay.py | diff -u expected.json -
```

The expected difference is empty. The [driver](replay.py) runs the [capture](native.py), [critical-scale](threshold.py), [continuum](limit.py) and [phase](angle.py) controls. Tested with Python 3.12 and NumPy 2.3.5. Structured outputs are in [expected.json](expected.json). The lattice updates use integers. The continuum comparison, trigonometric input tables and some controls use floating point as specified in the notes. Counts are deterministic checks and need not be statistically independent.

The constructions were exploratory. The general claims rest on the proofs, including finite identities where identified. No Lean certification, outside replication, premise adoption, manuscript change or new astronomical inference is claimed.
