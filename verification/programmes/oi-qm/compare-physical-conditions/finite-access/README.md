# Does a finite laboratory behave like one qubit?

**Decision package · #2177 · #1973 M1–M5** · [Scope and authority](SCOPE.md) · [Draft #2178](https://github.com/amaybaum/incompleteness/pull/2178)

**Recommendation.** Continue with explicit preparation and recording experiments. Revise the interpretation of the earlier table imitation. Reject the claim that limited access by itself selects quantum mechanics. In one layout a physical separation hides exactly the information needed to ask the proposed parity question. In another, supplying that capability also exposes too much information for one qubit. We have no demonstration of a closed nonclassical quantum sector.

## The experiment in ordinary language

One device records a bit, then returns to how it started. A second device does the same nearby. In between, the answers are already moving away. Three ticks after both original devices have returned, a separate piece of the same material uses both records to compute a programmed AND or OR. One initial site sets the choice. No timed intervention is needed. An analyst can also see two distinct records at tick 24. The later comparison demonstrates that the records have a physical use.

[Run and interpretation](COMPARISON.md) · [Dense calculation](Double.py) · [Independent sparse implementation](B/replay.py)

| Question | Result | Evidence boundary |
|---|---|---|
| [A · Sharpness](A/REPORT.md) | The two original bits occupy causally disconnected spacetime colours. A different layout gives selectable P and parity at tick 6. Two parity-certain preparations disagree perfectly on P. | Exact obstruction for a scalar decision in the original law and encoding. Constructive counterexample with supplied correlated programs on the new encoding. No physical shuffling between colours shown. |
| [B · Memory](B/REPORT.md) | Independent moving answers at tick 24, comparison at 27, second same-input read at 36, departure at 43 on an active arm. The delay can be lengthened by four ticks for 24 more sites. | Realized in the mathematical lattice. A finite prepared resource, with no self-loading or repair. The q=3 and q=2 examples are different parameter choices. |
| [C · Complete histories](C/REPORT.md) | For the six signed preparations with joint readout, an exact one-qubit fit requires and suffices that the squared visibilities sum to at most one with private randomness, or that the visibilities sum to at most two with shared classical randomness. | One common simulator for all conditional histories through the specified input. Availability of the read, sampling and retained scoring are physical assumptions. |
| [D · Formal discrimination](D/REPORT.md) | Extend a particular strong recorder and its witness to a square test without a rotation. The proof uses a convex face to connect common-list and convex-hull tests. | Standalone Lean reduction. The native integration candidate is unverified and still has an explicit data obligation. No end-to-end native claim. |

## A finite test of excess capability

Retain the same specimen interface, count every trial, and randomize the requested setting independently of preparation and hidden resources. Allow common classical randomness independent of the choices. Exclude prior entanglement, extra messages, a second specimen, a preparation-dependent clock and label-dependent detector responses. All conditional auxiliary correlations must be counted. A first site can be read in the full field without its value being available as a physical input to the proposed detector. A qualifying test needs actual preparation, setting, read and comparison procedures.

* With the binary relayout, I3 is 5 on the three definite programs and 4 when the third is replaced by the uniform preparation. The score by itself remains strictly above the one-qubit limit for worst-case errors in each of the five probabilities below 11.715728… or 1.715728… percentage points respectively. With the same data the weighted test in A gives exact worst-probability distances about 12.774 and 6.387 points for freely represented inputs. Enforcing the actual uniform mixture branch by branch raises the second to 10.175. Including the sixth cell of the definite example gives 14.511. These are distinct tests.
* A full four-output comparison on the four original source laws has exact minimax maximum-row TV distance 1/16 for the single joint setting with four freely represented source laws and shared randomness (the score gap is 1/4). Without separate component preparation this remains a possible test if both pointers are physically available together. The split layout does not supply that common scalar action.
* The ternary device provides a second one-site I3=5 on three selected **pair** inputs. Its tick-34 trit yields an exact one-third worst-history discrepancy at full visibility for one qubit in place of the entire input, conditional on readout. At visibility at most one half the same cut admits a common one-qubit fit, including all subsequent classical kernels. A bit with shared randomness also suffices there. With the independent draws and scoring described in the [decision experiment](COMPARISON.md), 30 perfect binary answers or 12 perfect trit answers each give a separate test below 1% false-positive probability. This is a controlled coexistence of two simulation regimes, with no quantum-only computational advantage demonstrated.
* [A helper with identical marginal statistics](Leak.py) can change a prediction from 0 to 1/2. A common conditional law of all same-colour resources given its visible bit suffices for the protection proof. A smaller detector family might need less. Shared auxiliary correlations cannot be dismissed by measuring their individual statistics.

None of these tests excludes higher-dimensional quantum theory. A supplied program is a construction resource. The full system still lacks a manufacturer of those programs, a source of independent trials, retained statistical scoring and renewal. A finite distinction exists at the level of the prepared law. Its routine availability to inhabitants is unresolved.

## Dependency graph

```mermaid
flowchart TD
 F[Exact operational framework] --> H[Framework plus R1 R2 R3]
 H --> L[Perfect records and endpoint interpolation]
 L --> K[Independent direct and joint responses imply R4]
 K --> B[Upstream two or three dimensional ball]
 B --> T[Rank three selects three dimensions and R5]
 H --> R[R4 witness and R5 balanced triple]
 R --> W[Four preparations and one square test]
 T --> Q[R4 and R5]
 Q --> X[Add R6 and existing rules]
 X --> Y[Conditional quantum state spaces and Born readings]
```

The square supplies independent responses for the forward direction. The diagram's reverse path starts with R4 and R5 as hypotheses. R1 pins exposed endpoints and a common center. R2 supplies product outputs at sharp marginals. R3 supplies the qualifying preserved measurement with ready input and coherent extensions. R4 rules out a common mixture of products. R5 rules out a plane. R6 concerns separation through operations, including subsequent use. Neither local tomography nor R6 enters the square proof. The native reduction and exact upstream dependencies are itemized in D. The diagram does not assert that every quantum operation is physically attainable.

| Physical obligation | Current assessment |
|---|---|
| R1 | Violated for the aligned preparations with their available refinements. Conditional approximate uniqueness can control side-first comparisons. No law-level derivation. |
| R2 | A tested quadratic exposure modulus bounds the average conditional deviation by √(error/modulus). Extra joint comparisons need separate bounds. |
| R3 | Prepared binary read, return and later use established. All-spectator reversibility, renewal and universal recording unresolved. |
| R4 | Joint tests need shared preparations and calibration. [One device](D/CHANNEL.md) giving mixtures everywhere has distance strictly greater than 65γ/1152 in the specified family. Requiring mixtures on just four tested inputs admits a channel at γ/18. |
| R5 | The ideal determinant and balanced probes remain finite conditional tests. Neither protects the rest of the accessible state space. |
| R6 | Include every available history, timing and comparison. Operational quotient at fixed resources may split with greater resources. |

## Five different physical targets

1. Selected finite probabilities can be matched with the prepared classical codes. The allowed calibration, label agreement and joint readings are part of the claim.
2. For a bounded laboratory require one causal model over all physically possible choices. With horizon H, count sites in the backward cones of all build, intervention, record and scoring events, including external supplies. A q-symbol two-slice alphabet on N relevant positions gives at most q^(2N) possible initial words. Time alone supplies no such count or bound on the precision of source laws. The results here bracket this domain by explicitly stated operations and conditional simulators.
3. Increasing precision needs both dense required capabilities and protection against excess ones. With a fixed target and nested laboratories any *positive* finite discrepancy survives enlargement. A different approximation task in each larger laboratory cannot evade that conclusion for a fixed included experiment. The six-law model gives exact repeated-history distances under fresh conditional trials. At full visibility and shared randomness the distance is 1−(5/6)^n. Reusing one sample does not justify this amplification.
4. A common compact model space and continuous finite observables support the intersection argument in C. Metric completion requires consistent identifications and continuity under composition. A unique microscopic representation is not implied.
5. Literal physical access to every exact continuous operation is stronger. The accepted countability obstruction needs the stated discrete common source, accessible finite witnesses and affine event assumptions. No positive uniform noise floor follows. Neither a continuum nor infinite precision is needed by the finite deterministic counterexamples here. Exact ensemble parameters, arbitrary delays as a family and the idealized comparison geometry have stronger assumptions.

## Recursive substates

[Issue #1010](https://github.com/amaybaum/incompleteness/issues/1010) distinguishes compatible reductions from actual feedback. If every intervention and readout factors through an autonomous finite projection, the projected nonrecursive system with identical initial law and resources produces every same transcript by induction on the visible prefix. The conditional law of the next visible state and output must be identical for all deep representatives. Thus a decoupled depth cannot explain the protection or the record. This is a matched finite control, not an assumption that every nonlinear rule has that property.

[Issue #1014](https://github.com/amaybaum/incompleteness/issues/1014) separates the microscopic carrier from a finite observed boundary. A finite boundary entropy conclusion still needs explicit accessible modes and per-mode bounds. The [preserved NL-DEPTH comparison](../../../substratum/nl-depth-1010-20261201/PRESERVATION.md) found the formal two-slice witness for both nonlinear N3 and the level-preserving P1 low-bit control. The high-bit attribution remains inconclusive. Our colour obstruction makes the assumed ability to compare two slices particularly consequential. No reclassification or deferred test was undertaken. Keep recursion as a candidate only if an independently specified coupling changes a protected accessible prediction relative to a control with the same ports, memory and cost.

## Judgment for the owner

1. **Prioritize construction of the source and scorer.** Build independent choice, loading, sorting and durable scoring within one fixed q, preferably the ternary pair. Test preparation correlations with the helper control. The programme needs the reachable stock of physical instruments.
2. **Challenge the strongest protection under a common interface.** Either derive a restriction suppressing the clean word programs while retaining nonclassical operations or implement the violating program using the proposed stock. A single accessible excess test falsifies that particular single-qubit identification. Changing the boundary after seeing it changes the hypothesis.
3. **Keep finite recording, revise the renewal claim.** Explain the tick-43 disturbance and test a fresh specimen with charged blanks and repair. A stationary archive requires additional evidence.
4. **Close the native bridge and strengthen robust reconstruction.** Check the Data construction, then seek a composition-stable bound for instruments. The exact common all-input channel optimum remains unknown.

A decisive positive result would give one material law, justified access and renewal, an operationally nonclassical capability, and one common composable quantum simulation with independently calibrated error for every physically available continuation. A decisive negative for a proposed sector is a reproducible violation inside that same domain. No evidence forces a new microscopic substrate yet. The present law already supplies delayed comparison and excess capacity. It has not explained how a stable quantum sector arises, nor justified abandoning all classical microscopic approaches.

## Evidence and review

[Review and corrections](review/RESPONSE.md) · [A](review/A.md) · [B](review/B.md) · [C](review/C.md) · [D](review/D.md) · [Synthesis](review/INTEGRATION.md)

The reviewed update contains 42 new standalone theorem declarations including helpers in 11 files, plus 34 previously checked dependencies. The original proofs and the corrected damaged-recorder control are unchanged. The [issue](https://github.com/amaybaum/incompleteness/issues/2177) and [draft](https://github.com/amaybaum/incompleteness/pull/2178) carry the final pushed SHA, CI, rechecks and resource accounting.

## Reproduce

Using Python 3.11 or later and Lean 4.33.0 on PATH, from this directory:

```sh
sha256sum -c research.sha256
python3 -IB replay.py
```

The [replay](replay.py) checks the sealed starts, the manifest, all standalone theorem declarations including private helpers and six numerical programs. It never treats the [native adapter](D/Native.lean) as verified by the standard CI build. See [D](D/REPORT.md) for the optional separate check. All data here are analytical or computational. There are no laboratory measurements.
