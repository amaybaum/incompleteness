# What does a sustained observer have to give up?

## Decision

**Changing when the reader samples can turn 62.5% success into certainty without changing the cell or its click threshold.** In the [previous experiment](../selection/REPORT.md), two ways of preparing a signal gave identical single-setting probabilities. A reader taking one click at the same unknown slot in every frame can guess the preparation correctly in at most 5/8 of equally likely runs. Four clicks spaced differently suffice to get every case right.

Start in the first frame. Record clicks at tick offsets **0, 3, 13 and 16**. If the first two answers repeat in the last two positions, choose B. Otherwise choose A. This rule works for all eight starting slots. No three clicks suffice, even allowing adaptive timing in the periodic overlap. [Proof, controls and assumptions](inference.md#four-clicks)

A second receiver can also extract the distinction physically from the transmitted beam. Separately, a small active region can read an arbitrary incoming stream and return to its initial state while exporting the entire history. The results expose missing assumptions in an argument from limited memory to quantum restrictions. **We do not yet have one autonomous, reusable lattice device that performs the four-click experiment.**

This exploratory checkpoint on #2128 for #2127 is independent of Claude. No result here identifies the waves with light, derives quantum selection from OI, or establishes accumulated polarization rotation.

## Nine parallel searches

Three groups launched nine concurrent computational searches. We counted an advance only when it tightened a bound, supplied a stronger construction, narrowed a proposed test or exposed a missing assumption. The tests use the six-neighbour rule with raw representatives from zero to $q-1$,

$$
X_{t+1}=(\lfloor(1+\textstyle\sum_{\rm nn}X_t)/3\rfloor-X_{t-1})\bmod q.
$$

| Direction | Finding | Limitation exposed by the controls |
|---|---|---|
| [M1. Embedded recovery](measurement.md) | A fixed layer yields raw 47 for A, 18 for B. Forcing the flag changes the next cell's threshold outcome. | Removing the first analyzer preserves this result. It uses the outgoing beam. |
| [M2. Preserve the original service](measurement.md) | All 276,480 original raw comparisons match across the two detectors. | Changing just the original point sample dies out on the tested ray. The receiver uses a wavefront and a schedule. |
| [M3. Necessity of mixture equality](inference.md) | Four timed clicks decide the mixture. Twelve consecutive clicks recover all 48 source and slot pairs. | Uniform uncertainty over a full period defeats this decoder. A shared first-frame window matters. |
| [E1. Extended sources](propagation.md) | Smooth compact velocities admit an isotropic scalar wave limit with polynomial precision. | Alphabet size grows. Exact compact scalar lifts from zero displacement cost a factor of three per update. |
| [E2. Perturbations](propagation.md) | With extra spacing, one-level errors on a specified one-sixth packing are removed exactly. | On an unprotected pulse, one extra level changes 743 cells after 23 updates. |
| [E3. Transversality and gauge](propagation.md) | A staggered readout obeys Maxwell's equations and has two transverse columns at each simple frequency. | Orientation, filtering and parity registration are supplied. The gauge freedom belongs to auxiliary potentials. |
| [R1. Fresh inputs](renewal.md) | The same local apparatus reads a new bit every 1,628 ticks. | Each round needs an incident data pulse and a fixed balancing pulse. |
| [R2. Disposal](renewal.md) | The outgoing right-hand packets retain all input bits. | Local clearing leaves external records. |
| [R3. Bounded memory](renewal.md) | Two complete local slices return after each round. | An open axis carries away the record. A shorter one-round candidate fails the next round. |

## Depth first

1. **Timing and physical use.** The clock restriction proved decisive, so we relaxed it before increasing the detector alphabet. Three adaptive clicks still incur at least 3 errors per 64 weighted cases. Four fixed clicks give zero. A stream control checks all 216 three-source words. The separate physical flag survives all original analyzer settings and has a downstream causal effect. The one-point replacement control rules out interpreting it as a decoder of the original local sample.
2. **Measurement cost.** We challenged the previous assumption that the first response is exact. If all six rotated source mixtures have to agree on both recorded bits, the least possible worst error across both readings is **8⅓ percentage points**. Keeping the first exact instead costs 25 points on the second. The [full trade-off](inference.md#if-either-reading-can-change) is sharp for abstract probability laws. The [continuum argument](inference.md#two-tests-for-a-later-record) gives a 50-point cost with an exact first reading and the stated stronger tests. None is a universal minimum physical disturbance.
3. **Cost of a field interpretation.** Centered differences fail the dispersion test for most modes. Staggering fixes the equation mismatch. Finite-support divisibility, deliberately corrupted launches, frequency aliases and the supplied reference frame bound what this construction explains. The polynomial-precision limit concerns smooth fixed profiles and finite physical times.
4. **Sustainable reuse.** The receiver moves an oscillator, distinguishing the bit at tick 660. An isolated reset proved misleading. The stronger proof checks all crossings of incoming and outgoing trains, keeps incoming lags unchanged, and makes the old bits recoverable outside. This is compatible with a loss or export cost for sustained observation. It cannot justify assuming that an observer loses access to every external copy.

## What Lean checks

Each file uses Lean's standard initialization, with no project imports. Run with Lean 4.37.1. The printed axiom lists use only the standard kernel basis of propositional extensionality, choice and quotient soundness or subsets of these. Ordinary repository CI does not execute these six files.

| File | Checked implication | Remaining paper or computational step |
|---|---|---|
| [Timing.lean](Timing.lean) | Four-click classification and the 11 versus 12 consecutive-click boundary | Reduction from the lattice and the adaptive search |
| [Six.lean](Six.lean) | Four rational lower bounds, common budget, and all eight integer witness tables | Mapping mixture events to inequalities, convex interpolation and the real extension |
| [Access.lean](Access.lean) | A robust contrast inequality, half bound and conditional exhaustion by the first bit | Circle coordinates, event interpretation and physical origin of the tests |
| [Calibration.lean](Calibration.lean) | Uniqueness of the angular recurrence with first-quadrant nonnegativity | [Calibration assumptions and trigonometric substitution](inference.md#a-weaker-calibration-hypothesis) |
| [Signals.lean](Signals.lean) | [Broadcast](../selection/medium.md) from the shell supply conditions, binary toggle obstruction, crossing arithmetic and distinct output lags | Preparing the shell data, collision and reset identities and spacetime composition |
| [Memory.lean](Memory.lean) | Local reset forces exterior distinguishability under the two-slice update. Exact-lift divisibility follows given reflection of divisibility. | Extreme-face argument for finite support, Maxwell map and continuum estimates |

The six files are **partial formalization** of the scientific argument. Neither the old 5,152-tick cycle nor the new 1,628-tick lattice trajectory was checked step by step in Lean. There is no claim of independent scientific replication.

## Reproduction

Run from this directory with NumPy and Python 3.12. The [driver](replay.py) includes exact query optimization, a determinant check, the [scanner](measurement.py), [field tests](propagation.py) and [stream tests](renewal.py). All commands should succeed and the difference should be empty.

```sh
set -e
for f in Access Calibration Memory Signals Six Timing
do
    lean "$f.lean"
done
python3 -I -B replay.py > replay-output.json
diff -u expected.json replay-output.json
```

## Next tests

1. **Highest priority.** Give a finite local receiver the ordinary detector port only. Supply neither a second beam nor a synchronized external clock. Test whether it can establish its own frame, compare four clicks, act on the result and clear itself on arbitrary successive blocks while preserving the original service. Separate the costs of timing and memory by adding each resource back alone.
2. **Electromagnetic coupling.** Hold the alphabet and receiver fixed as resolution increases. Test smooth launches against matter-like local probes in several orientations. Distinguish a dynamical constraint from the freedom to choose a field readout.
3. **Old information.** Place a second finite receiver on the outgoing channel. Check if it can reuse the earlier bits without changing the primary record, timing or next-cycle readiness. Account for the supply of balancing pulses and all exit paths.
