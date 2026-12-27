# C: statistics, preparation, counting, separation
**Answer.** Energy readability doesn't give S for microscopic states: they grow with volume. For matter alone it gives area × log, exactly in order. S and K exclude each other when K is meant against the whole rest. No statistical principle produces a restriction. Preparation fails for E where the law keeps the Gauss numbers, costs a volume of ready cells for S, and endangers K.

Proofs: PROOFS.md. Lean: C.lean (3 theorems, standard axioms). Checks: count.py, ident.py, no error. Everything is mine and unreviewed unless marked "recorded".

## Findings
**1. Maximum entropy forbids nothing itself** *(proved, P1)*. Finite set of possibilities, convex constraints: the maximal law gives probability 0 only to states that every allowed law excludes. Records, averages, conserved quantities, invariance: all covered. It can't fix its own set. *Drop convexity* (e.g. "entropy ≤ area"): theorem silent. [P] (iv).

**2. Posit (iv), read literally** *(proved, P2)*. An invariant law certain of a record exists only if some full cycle always agrees with that record. The principle can trim a given restriction to its kept core. It never supplies it. *Not said:* that Main is inconsistent; ordinary conditioning works but isn't invariant. [P]

**3. Count under readable energy** *(proved, P4; flux bound K, box side L, d ≥ 2)* [M/X]

| Counted | Growth of log(number) |
|---|---|
| Microscopic | L^d (loops of flux) |
| Matter contents | L^(d−1)·log L, bounds both ways |
| One-tick view from outside | ≤ surface, in *every* finite local law: no restriction |
| T-tick view | ≤ surface × T |
| Flux without circulation | ≤ L^(d−1)·log L |

Hypotheses for matter: whole energy ≥ 0, one zero-energy content, no background. *Drop any:* volume (dimers with background). By-product: mean energy density ≤ 2dK/L, so calm on average. E, calm on average and S-up-to-log then share one source. But E is put in; this is partial only.
"Loops are unobservable" needs a law in which nothing reads the flux. In the recorded law P1 full links stop matter *(argued)*.

**4. Readable centre** *(proved; upper energy bound recorded)*. Matter: L^(d−2)·log L, below area. Microscopic: volume. Recorded law 1 (plane) satisfies E, centre and microscopic S together: no spare registers.

**5. Flux can't count its own energy** *(proved; growth step in Lean, P6)*. Whole-number bounded flux, each non-zero link costing ≥ 1 unit: only the empty state remains. So the readable quantity here is matter's energy, not all energy. *Drop whole numbers, or allow negative field energy:* no contradiction.

**6. K excludes S** *(proved; count in Lean, P7)*. If every cell keeps ≥ p ≥ 2 values given all else, a region has ≥ p^volume states. *Nearest escape:* K only against holders smaller than about area/log V is compatible with S (existence from coding theory, published; no local law shown). Another: hidden values not counted as physical.

**7. Opposite kinds** *(proved, P8)*. E, S, calm and light's charge condition survive removal of states; K doesn't. Doubling any kept world gives E, S, L without K. So no combination of E, S, L yields K.

**8. Preparation** *(proved, P9)*. In law P1 [M] each cell's Gauss number is frozen on all states: outcome (4). No device enters the class at any cost. Reading works after one calibration, which is only energy conservation. One-to-one laws: emptying a region into a class costs log(all/allowed) of ready surroundings; with unrestricted surroundings impossible. Irreversible laws escape this price, not the time limit (recorded). K holds trivially without records; known surroundings can break it (recorded).

## Separation (row holds, column fails)
| | E | S (microscopic) | L | K |
|---|---|---|---|---|
| **E** | – | example: loops. Matter: S-log implied under finding 3 | example: P1, no waves | example: doubling |
| **S** | example: one free body | – | same | **always** (large regions) |
| **L field law** | example: closed loop, same shell | example: many loops | calm fails: many loops | example: doubling |
| **L calm** | example: one body | exact dilute form: S-log implied; small but dense: example | field law fails: matter only | example: doubling |
| **K** | example: all states | **always** | example: matter only | – |

Light's *energy* isn't readable in the free field; its charge is. {E, light's field law, K} is consistent (P10, X8). If E holds for single cells, energy is always the *known* partner.

## Origins
N = needs named addition, X = counterexample/excluded, O = open. "Follows from OI": nowhere shown.

| | A not existing | B kept | C preparation | D typicality | E start |
|---|---|---|---|---|---|
| E | N: Gauss relation [X] | N: kept once given (recorded) | X in P1; O generally | X (allowed share ≤ (2K+1)^(−V/2)) | N |
| S | N | N: law 1 | N: volume of ready cells | X | N |
| L field law | N: charge zero | N: joint symmetry (recorded) | X where Gauss numbers are frozen | X for charge zero | N |
| L calm | N | O for interacting matter | N: calm outside, or ready cells | X (uniform law is hot) | N |
| K, with records | N: excludes devices | O (recorded) | X: known devices | holds only trivially, without records | N: half-known start (recorded, early times) |

## Doesn't say
Nothing about quantum entropy, gravity, or energy as generator. The frozen Gauss numbers belong to P1, not to every law. In law 1 violations leave a region instead (recorded).
**Level of failure:** the inference "E gives S" for microstates; one common principle for all four in the form "remove states", if K is asked against everything else.

## Most worth a Lean check
1. `many_states` (done; needs a critic): non-empty C ⊆ αⁿ, each coordinate keeps ≥ p values given the others ⇒ |C| ≥ pⁿ.
2. `flux_grows` (done): E(r) ≤ K·b(r), E(r)+b(r+1) ≤ E(r+2), E monotone ⇒ (K+1)^j·E(r₀) ≤ K^j·E(r₀+2j).
3. Not done: E ≤ N in V cells ⇒ contents ≤ g^N·binom(V+N,N).
