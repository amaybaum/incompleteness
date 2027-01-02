# Can a single physical event compare the two inputs?

## Decision

**Yes, for a prepared spatial code.** Two signs travel together and determine a single cell's value at a fixed time. With eight possible values per cell, a receiver distinguishes equal from opposite signs perfectly at fixed input strength. A second cell gives the complementary result a tick later. Both outcomes arise in one run.

The [previous obstruction](../limits/sectors.md) survives. The earlier carriers put the inputs on opposite spacetime parities, like two interleaved lattices that never exchange information. The new detector uses a different preparation that puts both on the same parity. This is a change of physical encoding under the same microscopic law.

Three investigations for #2127 ran in parallel independently of Claude, starting at the [previous checkpoint](../limits/REPORT.md). They give distinct examples. **No single example yet combines arbitrary-direction continuum propagation, joint detection and a reusable record.** The exact response of the examples supplies no evidence for rotation accumulating with distance.

All use the scalar rule from papers/SM.md §§4.1–4.2 on representatives $0,\ldots,q-1$,

$$
X_{t+1}=\left(\left\lfloor(\textstyle\sum_{\rm nn}X_t+1)/3\right\rfloor-X_{t-1}\right)\bmod q .
$$

The initial pair includes the apparatus. Programmed choices and external readouts are identified below.

## Interacting polarization

The [spatial analyzer](interact.md) uses a compact axial launch repeated over a transverse plane. Its two patterns transform into each other under a quarter turn. Both move one layer every three ticks. Three prepared sites per transverse period suffice to bring them into contact.

| First output | Equal signs | Opposite signs | Blank | Four-corner contrast |
|---|---:|---:|---:|---:|
| Equal-sign setting | 1 | 0 | 0 | 2 |
| Opposite-sign setting | 0 | 1 | 0 | −2 |
| Mask absent | 0 | 0 | 0 | 0 |

The contrast adds both equal-sign outcomes and subtracts both opposite-sign outcomes. The interaction already appears in the raw values. The detector setting is independent of the inputs. The two signs can be varied at constant squared displacement. Single-arm responses depend on a separate part of the mask. The complementary outputs are too far apart for the first event to cause the second in one tick.

The exact construction works at arbitrary common distances $D\ge12$ with the prescribed arrival time. Moving just one input two layers closer can reverse or erase the response. The two patterns have distinct microscopic spatial content. This comparison occurs at the receiver and leaves open the existence of two independent modes at one wavevector.

### A continuous curve can be supplied by the preparation

Mixing the masks with known weights gives the squared projection probabilities on four input directions. A [second device and sharp bound](comparison.md) clarify the role of preparation over a continuous range. Two four-valued messages travel in nearby layers. A single raw threshold implements a fixed comparison table at $q=48$. Let visibility mean $V$ in a click probability $(1+V\cos(2\alpha-2\beta))/2$ for every pair of planar directions.

| How the two messages are prepared | Visibility |
|---|---|
| Arbitrary independent private randomization, same comparison table | At most $1/\sqrt2$, attained |
| Shared independent pair of uniform random directions, with the specified selection rule | 1 exactly |
| Same selection rule but independently redrawn references for the two senders | 0 |

The shared references are independent of the angle choices. Each message alone is uniformly distributed. The correlation between them carries the angular information. A finite shared list can approximate the ideal response, but no fixed finite list with finite messages and conditionally independent private randomness gives that exact continuous law. These are classical joint comparisons with externally prepared inputs. Neither the visibility bound nor the choice of statistical law is universal to OI.

## Finite-alphabet emergence

The [eight-value construction](finite.md) transports four independent diagonal streams within a single parity. Averaging with bounded gain recovers two independent smooth profiles on each of the four directions. The readout covers more cells under refinement while shrinking in physical size. Values and first derivatives converge. The frame, registration and correspondence with electric and magnetic components enter the readout.

A different decoder multiplies factors from those streams. It represents every smooth, zero-mean periodic free Maxwell field, including non-diagonal waves. The same decoder can display a wave at speed two, faster than any axial signal the rule can send. At the finest sampled mesh, field errors were below 0.0003 in both cases. The sampled Maxwell evolution residual was 0.00885 for the Maxwell target and 14.88086 for the speed-two control. The latter is an apparent motion programmed across many initial sites. It cannot transmit a new local choice that quickly.

The diagonal streams have a physical transport law. The wider synthesis shows how the observed dispersion can come entirely from the code. Neither the transverse constraints nor the speed of light has been selected by the microscopic dynamics here.

### Why a second ordinary carrier is difficult

There is a narrower analytic restriction for the **linear unrounded lift**. Consider a fixed finite collection of plane carriers with small sidebands $k+hK$, at equal spatial and temporal step $h$. Allow linear separation, demodulation and superposition of the envelopes, with no extra coordinate-dependent drive. Substitution gives $\cos\omega=(\cos k_x+\cos k_y+\cos k_z)/3$. On either regular branch,

$$
|\nabla\omega|^2=\frac{\sum_i(1-\cos^2 k_i)}{9(1-\cos^2\omega)}\le\frac13 .
$$

Equality requires all three cosines equal by the variance inequality. In that case the group velocity lies on a body diagonal. The limiting envelope frequency at fixed $K$ is $\nabla\omega\cdot K$ by Taylor expansion. It cannot equal $\pm |K|/\sqrt3$ at any non-diagonal $K$. A finite sum of other frequencies cannot produce this exponential for a time interval, by linear independence.

The singular points have all cosines $+1$ or all $-1$. The quadratic expansion there gives both branches of the isotropic cone. But the second point is just the first shifted by $\pi$ in all three coordinates and in frequency. Its additional factor $(-1)^{x+y+z+t}$ is constant on one parity. Hence there is only one distinct ordinary scalar amplitude per non-diagonal $K$ and frequency sign on that parity within this ansatz. This restriction does not cover nonlinear backgrounds, additional bands of a periodic medium, products, or general rounded-rule codes. The [two-parity limit](../limits/limit.md) uses precisely the other available sector.

## Autonomous distributed measurement

In the [echo experiment](decision.md), the arriving signal leaves an oscillator in one of two places four layers apart. An identical later probe reflects from that position and returns **24 ticks earlier** for one stored value. Installing the record alone reproduces the echoes. Removing either the probe or oscillator removes them. The act of routing occurs without a program reading the record and choosing a response.

The record survives any finite preloaded train at the proved spacings. Different sites can act on both signs in one run. These signs occupy opposite parities in this device, so a single event cannot combine them. Absolute sign labels require a registered carrier. Using the same labels on the unregistered control gives 512 wrong positions out of 1,024. A two-tick probe error can move the oscillator itself. The probes, common frame and timing are resources, and there is no autonomous renewal claim.

## Next decisive test

**First, make the common comparison leave a reusable record.** Use the eight-value sign analyzer, hold the later probe fixed and require its return to distinguish equal from opposite signs after the original inputs have left. Demand a blank control, a record-only reconstruction, removal of the probe, changed common distances and shifts of one arm. This would join two currently separate capabilities.

For the continuum question, require a local change in one bounded source region with identical preparations elsewhere and a fixed decoder. Follow the change at multiple angles, distances and mesh sizes. The extended-plane product synthesis fails this intervention criterion at the outset. For measurement, remove the shared registration or supply a physical calibration signal and measure the cost of repeated use. In all three tests keep the decoder fixed before comparing mirrors and distances.

## Verification

From this directory, with Python and NumPy, run

```sh
python3 -I -B replay.py | diff -u expected.json -
```

The [driver](replay.py) must succeed and produce an empty difference against [expected.json](expected.json). Tested with Python 3.12.16 and NumPy 2.3.5.

| Replay | Scope |
|---|---|
| [Spatial analyzer](interact.py) | 4,320 raw configurations plus normalized collisions, shifted launches and probability identities |
| [Comparison](comparison.py) | 900 raw events including missing senders, mirror, path, distance and device controls |
| [Fixed alphabet](finite.py) | 8,388,608 bit comparisons on the raw grid, followed by separate numerical tests on recovered streams |
| [Echo routing](decision.py) | 82 raw runs and 48 additional train slot checks, plus finite scattering identities |

The counts are deterministic checks, including repeated controls. They are not independent statistical samples. The general claims rely on the mathematical arguments and identified finite computations. The fine-grid field tests use floating point. The probability and dispersion arguments are analytic. These exploratory results have no Lean certification or external replication. They change no premise or manuscript and make no astronomical inference.
