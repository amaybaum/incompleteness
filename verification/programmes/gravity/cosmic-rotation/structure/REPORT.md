# Can the lattice carry and compare an internal polarization?

## Decision

**The rounded rule can compare the signs of two pulses using its own moving fields and stationary oscillators. It can also carry a direction in correlations without a shared clock. Neither construction establishes intrinsic photon polarization or accumulated optical rotation.**

The strongest restriction concerns a specific proposed electromagnetic limit. If the readings have finitely many values and obey the exact normalized lattice wave equation, a signal initially confined between parallel planes can travel out of that region only along a body diagonal of the cube, in the sense specified below. The restriction applies regardless of how cleverly a local receiver combines scalar cells. It leaves approximate continuum behaviour open.

These are three parallel investigations for #2127, continued from the [propagation study](../propagation/REPORT.md), independent of Claude. The question is whether the displayed microscopic rules in papers/SM.md §§4.1–4.2 supply enough physical structure to turn a mirror-sensitive interaction into a prediction for light. We use the selected additive rule and the rounded rule on six cubic neighbours, with representatives from zero to $q-1$. The latter updates the present slice $x_t$ by

$$
x_{t+1}=\left\lfloor(\sum_{\rm nn}x_t+1)/3\right\rfloor-x_{t-1}\pmod q .
$$

For the selected additive control the force is the neighbour sum itself, modulo $q$. The normalized real wave in the electromagnetic test divides the sum by three without rounding or modular reduction. These are three distinct equations. No change to the physical premises is proposed.

## 1. Intrinsic polarization

The earlier pulse used disjoint transverse supports. Two stronger constructions separate three meanings of internal state.

| Test | Result | Remaining dependence |
|---|---|---|
| Can two input components occupy the same site? | [Yes.](intrinsic.md) On a common plateau any one calibrated scalar sample recovers two independently chosen values from $-1,0,1$. No fixed linear basis separates their supports. | The two profiles together use six off-axis transverse wavevectors. |
| Can a local calculation give the same direction everywhere across the wavefront? | [Yes.](correlation.md) Correlations between successive slices recover two signs even with an aperiodic carrier. Any one plane at one tick can have exactly the same distribution for all four messages. | The calculation uses a spatial neighbourhood and the two-slice state. The microscopic carrier has transverse structure. |
| Do two independent microscopic amplitudes survive at one full wavevector and frequency? | A single scalar harmonic has only one free coefficient. Neither code meets this test. | Composite excitations, several physical degrees of freedom per cell and nontrivial backgrounds require separate arguments. |

The distinction survives changes of resolution. For the parity-supported lifted pulses the plane mean cannot exceed one quarter of a lattice unit in magnitude, and this constant is attained. More generally a fixed-range, bounded-gain detector that transforms as a transverse vector has a response suppressed by transverse bandwidth for scalar input near the axis, including any reference supplied to it. The [proofs](intrinsic.md#what-fails-at-the-same-wavevector) give the different hypotheses. Neither bound excludes every nonlinear excitation.

## 2. Electromagnetic structure

A [four-symbol diagonal wave](em.md) at $q=8$ carries two arbitrary binary sequences. A local lookup yields electric and magnetic vectors satisfying both first-order source-free lattice Maxwell equations and both divergence constraints exactly. The potentials have a gauge freedom. Changing the table changes the electric vectors, and a different decoder gives a longitudinal wave on the same scalar history. The construction supplies a representation. Physical selection of the table, the Gauss constraints and a microscopic gauge redundancy remain open.

**Direction test.** Compare two histories whose difference on two initial slices is confined between planes normal to a specified direction. Suppose each component difference has a fixed finite set of possible values and obeys the normalized real wave equation exactly on the infinite lattice. Sort the absolute normal components from largest to smallest.

| Normal components | Possible difference |
|---|---|
| Unique largest | Zero |
| Two tied largest, third positive | Zero |
| Two tied largest, third zero | Confined to the original layers, with cancellation in the two tied directions |
| Three equal | The moving part is uniform within each plane. A separate period-four pattern can stay in place. |

See the [proof for all orientations](directions.md) and [diagonal classification](diagonal.md). The conclusion concerns crossing the boundary of the initial slab. The diagonal example occupies infinite planes. A compact three-dimensional disturbance also fits an axial slab and therefore cannot be a nonzero exact wave of this kind.

**How accurate could it be?** For an axial slab, let $\delta$ be a positive lower bound on nonzero absolute component differences. With bounded amplitudes the [difference equation must incur a residual of at least $\delta/3$](accuracy.md) at a finite deadline. An earlier rounded pulse attains that bound. This provides a numerical test in lattice units. The obstruction weakens if the smallest physical signal tends to zero. A [separate arithmetic argument](em.md#a-restriction-even-after-averaging) excludes exact propagation of localized mean differences for finite preparations in independent uniform surroundings when three does not divide the alphabet size, including eight.

## 3. Physical phase

In the [source and receiver construction](phase.md), two prepared layers emit a signed pulse and a companion travelling in the opposite direction. A waiting oscillator transmits or reflects the arriving pulse depending on its relative phase. The source and receiver need no externally synchronized clocks. The two receiver references must agree with each other.

- With just the first detector, two records persist indefinitely under the stated isolation conditions. Their agreement reports whether the signs match. Reversing only one reference reverses the verdict at every distance.
- Adding a second detector makes the two paths interact. A single site's two consecutive raw values then encode the answer for 34 ticks. In 256 complete trials all 8,704 checks in that window succeeded. On the following tick all 128 unequal-sign trials failed. This arrangement has no established indefinite record.

This is a binary sign test for prepared nonzero inputs. The valid window still has to be recognized. The enduring and temporary records belong to different devices. The first device uses the original disjoint templates. Combining it with the new correlation carrier, the overlapping code or the diagonal Maxwell decoding has not been demonstrated.

## Next discriminating experiment

Prioritize a **single integrated experiment**. Launch the correlation carrier from bounded axial source data and require a receiver built from the same rule to route its relative sign into a persistent record, without knowing the transverse registration or the arrival tick. Blind the inference to distance and compare mirror, reversed path, missing pulse and single-reference inversion controls. A positive result would join two capabilities now shown separately. A rotation claim would additionally need a calibrated multi-angle response and a reproducible distance-dependent change surviving the endpoint controls. Neither a sign switch nor agreement with one wave equation measures such a change.

For electromagnetic reconstruction, test convergence of localized finite-width packets over multiple directions as lattice spacing and readout resolution change. State the norm, travel time and physical amplitude scale before fitting. An exact finite-level test over all directions is already decided for the stencil above.

## Reproduction and status

From this directory run

```sh
python3 -I -B replay.py | diff -u expected.json -
```

Python 3.12 and NumPy 2.3.5 were used. The driver runs [overlap](intrinsic.py), [correlations](correlation.py), [Maxwell](em.py) and [receiver](phase.py) in separate processes. The expected difference is empty. Counts are exact checks of deterministic fixtures, including exhaustive finite identities, and have no statistical interpretation. Candidate designs were exploratory. A search for a compact transverse variant with additional symmetry constraints gave no witness in the attempts made. Some optimization attempts timed out. No exclusion relies on that search.

The general results are mathematical arguments in the linked notes. The scripts check constructions and finite controls. This research draft has no Lean certification, independent external replication or adoption as an established claim. The astronomical fit and vacuum assumptions from the earlier study are unchanged. No cosmic rotation rate follows.
