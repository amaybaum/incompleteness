# Corrections after independent challenge

**WP-2 · #2096 · MD-WP2-20261228-01.** These corrections govern use of the first returns. The private evidence set preserves the first versions, proposed tests, input digests, failed attempts and the criticisms against the indicated pushed versions. The branch versions incorporate explicit corrections. No prior investigation is amended.

## 1. A proposed negative control that actually works

At 0fa2abf8a, [C §1](C/FIRST.md) used an all-multiplier test. Equal slopes in the seed law $k_i=a_{i-1},\ r_i=k_i$ do defeat it. At a left multiplier with selector one the next selector is always zero. The D investigator showed independently why this does **not** obstruct the actual calibrated process.

In order of multiplication, appending letter i changes the accumulated selector s to $k_i(1\oplus s)$. Zero resets, one toggles. Expanding $S_0(m)$ into initial factors gives positions $-\operatorname{popcount}(j)$ for $j=0,\ldots,2^m-1$ by concatenation with a shifted copy. The prefix before the last letter has a reset whenever the previous boundary was formed. The latter has constant component, so the product of the previous slopes is zero. Let $a<m$ be the greatest distance of such a zero. Its last occurrence in the prefix is the largest m-bit integer of weight a, namely $2^m-2^{m-a}$. There are exactly $2^{m-a}-2$ further toggles. The prefix selector is **zero**, always.

Consequently the two new left bits use the fresh $z_{-m}$ and $a_{-m-1}$, even exposing the old seed interval. The four right innovations have different sources. This works at the advancing left boundary since the concatenation uses only sites at or left of zero. Previous formation persists. Disjoint local seed triples give repeated positive chances of formation. The hypothetical failure state cannot be reached at the point of use.

A genuine negative control takes $r_i=1-k_i$. A zero sets the selector to one and each one leaves it unchanged. The next left pair loses one bit. [C/reachable.py](C/reachable.py), an independent table implementation, gives the following counts out of 1,024 equally weighted seed cases with 256 continuations apiece.

| Law | Formed after one tick | Distinct next rows at each formed case | Multiplicity |
|---|---:|---:|---:|
| Original | 320 | 64 | 4 |
| Equal slopes | 384 | 64 | 4 |
| Opposite slopes | 256 | 32 | 8 |

**The 448-letter qualification.** Full rank-three support is a sufficient reachability hypothesis for [C §2](C/FIRST.md). It is unnecessary as a literal support size. Keep only maps compressing at least one input component to an edge. This keeps 10 of 14 nonconstant doubled-side arrays. Uniform weight on the 320 remaining letters satisfies the same tests by symmetry within components. [C/support.py](C/support.py) checks the *same sets* of two left and six right multipliers for each of 32 formed maps. This does not classify all smaller supports.

## 2. What was erased, and when

At 0fa2abf8a the independent computation reviewer found a malformed code that collided with a fixed blank. In [B/check.py](B/check.py) the saved token must be nonempty before the inverse test. Otherwise a waste triple of three empties on an off token can reverse to a fixed blank. The current code rejects it and includes the regression. The prepared runs used only valid triples. The proof uses component padding, with collisions fixing unused patterns, and the permutation of every channel code in transport. The corrected code is a simulator for the indicated token states, not a machine proof of the whole padded alphabet.

In the independent-carrier version, at the first guard after writing, the original gas is six z steps above R. A separate copy of the old state and command four steps above M also determines c. At the clearing guard the exported command remains. The reference deliberately adds a path around the original device. [JOINT](JOINT.md) introduces additional previews through the wave preparation. Neither case supports physical destruction of the record.

In [BINDING](BINDING.md), after a finite stopping time means strictly after. An observed color used to stop can be biased. The conditional entropy rate given the encounter clock differs from the joint rate and the marginal memory rate. The tick-three return cancels the earlier memory difference by tick four. The first-capture bit loss at tick zero with unknown handedness cannot be added across arbitrary later captures. A previous output may already carry a copy. In the independent seven-site periodic test with exactly one new capture at tick one, 4,424 masks cost zero additional rank and 2,296 cost one. The corresponding independent controls are preserved privately in `independent/code`.

## 3. Scope of exclusions and balances

* **Waves.** At 7a557d397 the reviewer found an ambiguity in the rounded no-wrap statement. Test the *unrestricted* update. A deviation of 18 reduces to 2 at q equal to 16. The arithmetic certificate used unrestricted values throughout. The remote prediction theorem uses coordinate-generated information modulo null sets. See [PROCESS](PROCESS.md) on the earlier aperture qualifications and duplicate heading.
* **Motion.** D's readiness inequality on a torus uses the shorter distance, which can be less than $t+2k$ and still exceed t. Decoders may use tick parity. D's binary exclusion needs isotropy or the separately stated response assumptions. In two dimensions the XOR of both axial x neighbors and the product of the y neighbors allows a singleton moving along x. The transverse product vanishes and the lag cancels the trailing contribution.
* **Point collisions.** The sharper deadline $t^2\le K_0$ in [Kinetic.lean](Kinetic.lean) assumes squared velocity separation at least two. Under free flight, a resting particle at $+e$ and one starting at $-e$ with velocity e meet at tick two with $K_0=2$ for a unit e. Identical velocities may share a position indefinitely. This leaves the distinct cubic signed unit directions covered.
* **Meter.** The independent reader at 0fa2abf8a required the label test to be explicit on both routes to [METER](METER.md) condition 1. Constant labels and no system operation preserve every equilibrium input and can leave the private state unchanged. Without reread agreement this is a counterexample. The physical test needs the full product start, accounted resources, causality and the same device across substitutions. Error bounds are for unconditional predictions.
