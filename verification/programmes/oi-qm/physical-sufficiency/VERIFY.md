# Reproduction and mathematical scope

**#2092 · WP-2 · #1973 M1–M5.** These tests concern retained physical descriptions and the cost of experimental certification. No theorem below assumes finite total reality or derives a physical law of mixing. CI checks the repository separately.

## Standalone kernel checks

Use the official Linux Lean 4.33.0 release (commit `d8b18978322de05a8f3dba51ef03cf5461676c17`). The scoped proofs import Std. In an empty directory copy the listed sources, set `LEAN_PATH=.` and run, for each source name without the extension,

```sh
lean --version
lean -DwarningAsError=true -j1 -M3000 -o "$f.olean" "$f.lean" > "$f.log" 2>&1
cat "$f.log"
sha256sum "$f.lean" "$f.log"
```

| File | SHA-256 of source | SHA-256 of console |
|---|---|---|
| [Replace.lean](Replace.lean) | `fede5ae7a3a464be522184f5afd1313b5812a783f218f479a396d4e6f38c521e` | `e85caaf63d44d1d13e50c2093f0f990eea27ecfcac602657a70d3973e34a6eb1` |
| [Search.lean](Search.lean) | `f0538713bac933d03f6c95fb838fb55105b5694ace0642163e4f13dc8cd1e2c7` | `ec0898f64d56cd7fb482ac3ed82b244907d8b34fd87a9b33454863fb1c4850e3` |

All printed inventories here consist of `propext`, `Classical.choice`, `Quot.sound` only. Arithmetic is generic over a linearly ordered commutative ring with the named additional scalar hypotheses. The reals qualify. No imported construction of the reals.

### A · which equalities survive a new reading?

`Retain.exactSpan` checks both directions for any preparation type P with a mixer at all weights between zero and one. All retained expectations and the candidate expectation respect that mixer. There are finitely many tests. `Agrees` tests exact equalities, `Keeps` quantifies over **all** pairs in P. `span` recursively subtracts multiples of the tests until only a constant remains. Positive elements have positive reciprocals. `sufficient` checks the easy direction even without mixing. For the converse `calibrate` mixes opposite ends of two pairs with the same readings on the remaining tests. Each pair may have a different common reading. Choose a mixing weight that cancels the first-test difference. The candidate differences must have the same slope. Subtract this multiple and induct.

For all microscopic probability measures, apply this to expectations and evaluate the resulting identity at point masses. For a restricted convex family only the identity on the family follows. No implementation of the mixer or simulator, quantitative duality, topology or dynamical closure is formalized by this file.

### D · calibration with one classical history per run

`Reset.Trial` has arbitrary state including the policy, apparatus state, transcript and random tape. At each step there is one planned address. An address outside the N candidates allows a null step. For every other candidate both the alarm and transition are constrained by `hide`. The transition must equal the common ideal successor and the alarm is false. At a matching query both are arbitrary. The constraint on nonmatching states still applies at later steps in the formal model. For the paper upper bound with unrestricted behavior following first exposure, count first exposures as immediate alarms. This dominates the number of witnesses by every deadline. There is no assumption that the policy ignores the healthy replies. The formal alarm means a witnessed discrepancy.

`paths` proves a pointwise bound on the number of candidates detected by time T under a fixed seed. `weighted` sums it for arbitrary nonnegative finite weights. `minimaxUpper` supplies a low-probability candidate and `cap` checks the capped upper bound for every normalized finite mixture, N positive. `times x n` is n copies of x added together. `travel`, `starts` and `sharp` give an explicit device and cyclic schedule with a uniformly random initial address for which **every** candidate saturates the cap simultaneously at each deadline. Equal nonnegative weights adding to one are supplied. The physical assignment of selectable histories to the integers 0 through N−1, stochastic coupling to a common seed, arbitrary probability spaces, mean and variable costs and coherent interventions require separate arguments.

## Computational controls

Run `python3 -I -B search_check.py` with CPython 3.12.14. [The program](search_check.py) checks 21,035 schedules, 85 cyclic cases and 357 sets of triggers. It evaluates all 18,699 depth-three deterministic query trees for 2, 3 or 4 possible histories and binary healthy feedback with probability 2/3 of one. The 149,592 tape paths include new draws at each step. It also checks 756 exact rational amplitude states through five coherent iterations and a correlated record control. All assertions passed. These calculations illustrate specified cases and do not certify a physical oracle. Source `3c2ec9f6c0e0268af74547fa01ec14d3491ccc65644e24c40b985caac6ed27d1`, console `3fcbdc5518ea712b82c6a3032f6860e53bf260a1c9303cefcebc053c5f2d2982`.

### Exact decision and budget controls

Run `python3 -I -B access_check.py` under the same Python version. The [exact program](access_check.py) intersects the difference polygon with a tolerance strip, and independently minimizes the residual formula at its knots. It compares 1,875 specifications. It also checks 544 stopping walks and 544 deadline cases on the stated rational grid, solving the two hitting recurrences by shooting and checking the likelihood identity for every count. All assertions passed. Source `c12343454d7d5464768bd94d6473c6e65ea5af8c764f36f9e8d4f7b8e13cea7c`, console `09bae454c9bba247eef910d4c3bdacae2ecd043ade023b5709e2535917a1d0c3`.

## E · full strength converse

Use the previous [draft](https://github.com/amaybaum/incompleteness/pull/2089) **at its pinned SHA**. This is an explicit cross-revision standalone check. No modification of either repository build. In the research checkout with that object present, from this programme directory:

```sh
set -eu
base=5f4f2856f33b39883ebae7c83616a6425119ca92
src=verification/programmes/oi-qm/quantum-dynamics
wd=$(mktemp -d)
for f in Joint Attain Pullback Circuit Region Strength; do
  git cat-file blob "$base:$src/$f.lean" > "$wd/$f.lean"
done
for f in StrengthBox Planar MatrixSignals Tilted SharpnessIff; do cp "$f.lean" "$wd/"; done
(
  cd "$wd"
  export LEAN_PATH=.
  for f in Joint Attain Pullback Circuit Region Strength StrengthBox Planar MatrixSignals Tilted SharpnessIff; do
    lean -j1 -M3000 -DwarningAsError=true -o "$f.olean" "$f.lean" > "$f.log" 2>&1
    cat "$f.log"
    sha256sum "$f.lean" "$f.log"
  done
)
```

The earlier six digests are in that revision's VERIFY.md. Here are the additional records.

| Source | SHA-256 of source | SHA-256 of console |
|---|---|---|
| [StrengthBox](StrengthBox.lean) | `4da15adedded2ed1215839df7473833375d635cd94be9a3d3b3681dfcfa06f78` | `2898e8ac41d84d33fe87bad51976ed77393b0ba945e9b477ee73617141c2a5de` |
| [Planar](Planar.lean) | `8a15562875b7b9060ebcf380c155d776f90de9d429fb8e25d0b1dba4fe3df83a` | `923b226ae698a976092d6477e6e42d684cf580e00b596722fac85faa343be94c` |
| [MatrixSignals](MatrixSignals.lean) | `419d7dd575ad7b42befce85e1c8bf8dab78c06b4a6326ab24d0fe2cf3d3f79f6` | `84d96b9a930315953c31f410c12178e33fde4a48e1c61d2c9d788dc602582229` |
| [Tilted](Tilted.lean) | `566258c4154cf7ee83463becfa7a01ce8cd4cd11a6f8d41e3fb1b64ad5bba070` | `fafb9918ae73e9268eb49148bff94960813bb9062d684e2f091462470df92f2c` |
| [SharpnessIff](SharpnessIff.lean) | `cc17495685fc51a759e8659172f38d2c02791fba8064162e02f432fca94965de` | `98cbb324856f1433fe1356deb2c05fcf8c288fde257072ae64e5715740bab030` |

`Sequential.sharpnessIff` proves both directions for the prior `Measured` experiment. The variables B, S, X in Lean are **raw** first, matched second and crossed second success. `squared w` means the square of four times excess over chance. Q is the seed average of the sum of the squared first lengths. `Sequential.commonStrength` proves both directions with one square source and a binary mixture tree of depth three. At each leaf both first lengths have square Q/2 for every final meter. The construction uses one Kraus matrix or one row per answer, including endpoint limits with vanishing transferred contrast. The older upper theorem accepts arbitrary finite lists of Kraus matrices and measurement rows. The only scalar existence hypotheses are `Roots` and `Inverses` from Region.lean.

The new proof uses a planar real instrument inside the complex model. A Hadamard exchanges input axes, and an output transformation interchanges the two chosen final directions. This realizes the corners needed by the interval proof. The auxiliary corner hypothesis in StrengthBox is discharged in SharpnessIff. These are explicit finite-matrix theorems. Introducing abstract operator representations, interpreting a shared seed physically and classifying all equality mechanisms require separate work. The previous benchmark, source articles and their claims are not imported as axioms.

## B · finite material and relay checks

Use CPython 3.12.14 as above with `python3 -I -B FILE.py`. No third-party module needed.

| File | SHA-256 of source | SHA-256 of console |
|---|---|---|
| material_check.py | `2816b2cedc0dc11f31a09bb0811f0248b9e5923502c81fb387c3ae114c1cac1c` | `843a8e525bcb3c38628b91ee7cacc22add39c9f2017fa79e5aae5c37ec644698` |
| cones_check.py | `4bf2be0c3f48b5ec81071b1d3e28a0c3a3b9deb12a7ad73f2d583d61bb474dd2` | `38ec82a30a744379d77deddb444b86526ca0f6fba1290bf7f73df4cdddf546f9` |
| observer_check.py | `caaa0f614791935c0b9c0add96de0858a804ef41115f09adbe1fbdaf5a5d0d4f` | `e2f7c5934fdc77bc338ca682494344865ef05dd9406c1438b83d5dfb0eff129b` |

The observer control checks 1,024 pairs and 32,768 triples of endomorphisms, complete drive words through width 9 for Rule 60 and 7 for the reversible variant, and 10,153 conditional predictions against exact seven-type counts. These finite checks supplement the paper proofs. For [the relay study](RELAYS.md) in a **new empty directory** copy enumerate.cpp and REPLAY.sha256. Using GNU g++ 14.2.0 on Linux run

```sh
g++ -std=c++17 -O3 -pipe -Wall -Wextra -pedantic enumerate.cpp -o enumerate
./enumerate > summary.txt
sha256sum -c REPLAY.sha256
```

This writes cases.csv, witnesses.csv and examples.txt as well. The source and all four deterministic outputs matched the checksums in a separate build. In the witness table advance the listed state A by offset ticks to obtain B. The incoming edge columns give a predecessor and cycle entry or −1 if absent. Case flags indicate existence anywhere in that label and size. The paper conclusions about observation and infinite time depend on their respective hypotheses. The relay enumeration and single-square results have no Lean certificate. See below for the deterministic two-square theorems.

## C · positive probe calculations

With SymPy 1.14.0 use `python3 -I -B probe_check.py`. [Exact elimination](probe_check.py) gives generated dimensions 4, 9, 16, 25 for the stated designs and 3, 6, 10, 15 with the imaginary coefficient made real. It checks the parity and one-bit memory controls too. Source `bc32d4360ff1b45e5bae4ca48e95131f7b972eff75cef4a6f528b3e6dc8d7d01`, console `2600132c449d4f118220b8aa9d48f7c120869e55b50b5468b3531bfb624d9092`. [Disturbance](DISTURBANCE.md) and [Probe stability](PROBES.md) are paper proofs, including the arbitrary-dimension claims.

## E · score equality, projection and an independent violating trial

Continue the E build above with [Equality.lean](Equality.lean), the same options and `LEAN_PATH=.`. Source `c8cb28d8158fca7d34d015e4fda2f66576a9f638c77d3895d52cae77a13b16d2`, console `73b2cecae17ef0aa19b4c976bde3b0806b4fe72a934dfa32cbf633908afe49eb`. Same three standard axioms in printed inventories. Independent writer replay succeeded.

In `Sequential.Equality` write $\beta,\sigma,\xi,\gamma$ for four times excess over chance of the first, matched, crossed and averaged second scores B,S,X,C. `pairIff` checks the exact feasible interval at B,Q. Require $\beta^2\le Q\le2$ and $|2\gamma|\le u+v$. If $2\beta^2\le Q$ take $u=v=\sqrt{2-Q/2}$, otherwise $u=\sqrt{2-Q+\beta^2},v=\sqrt{2-\beta^2}$. `endpointIff` fixes the signed components $(\sigma,\xi)$ at the endpoints. `ceilingIff`, `plateauIff` and `bestSecond` treat the Q-only ceiling. `Present` follows positive-weight paths in a seed tree, including subtrees. `presentIff` characterizes the possible component scores there. `twoTrials` and `oneTrial` construct energy equality and simultaneous crossed equality respectively.

`aboveB4` constructs strict violations for $0<\eta\le1$ at every $\beta^2\le\eta^2$ under $Q=2\eta^2$. `counterexample` constructs a single trial at $\eta^2=3/4$ with $\beta^2=5/4,\sigma^2=7/4,\xi^2=3/4$ and both B,C above 3/4. This trial differs from the two prior examples. Neither the interpretation of a published claim nor classification of arbitrary optimal operators is a Lean theorem here.

## A · finite adaptive closure and failure witnesses

In the directory containing Replace.lean rebuilt as above, run the same Lean command with `f=Closure` on [Closure.lean](Closure.lean). Source `4efe5036dfd5fee8fb6cc2445f1273ad2abecc8a332cba0b29a98be6ae68b05b`, console `e720a88eda3d8c225d5f019db66a0c6d384ad568cdd45412fc0f5f36a43b21fa`. Same three standard axioms. Both the author and the writer replayed the final source.

Under `Retain.Adaptive`, `protocolIff` checks both directions of branch-span invariance versus equality of every finite adaptive event probability. All laws on an enumerated finite state space, enumerated reports per action, normalized reusable nonnegative kernels, early stopping, complements and arbitrary independent binary coins. `menusIff` includes further terminals and the necessary extra membership test. `forwardEq` connects the backward evaluation to forward weights, `updateMass`, `forwardBounds` and `nullReport` check masses, probability bounds with bounded terminals and zero reports. `failureIff` reduces global failure to a report and an existing test or 1. For a given pair, `wordsIff` and `wordWitness` isolate word tests, and `boundedWitness` checks existence of a distinguishing word of length at most the state count minus r. Here r counts 1 and a list independent with it selected from the readings. `chooseBasis` supplies a spanning such list. The length lower example, infinite records and approximate results remain paper arguments.

## E · all joint entries for the earlier examples

With CPython 3.12.14 and SymPy 1.14.0, run `python3 -I -B cells_exact.py` and `python3 -I -B cells_exact.py --csv > tables.csv`. The [exact checker](cells_exact.py) compares all 128 probabilities via the two formulas in [the technical note](STRENGTH.md). Source `d9a4a561180148e775b963f9caa263456e3f5bd7caaafa40a71f40463381076c`, console `dca9756bd03fdeaacb65955eb89ec28fab9590b82e7dc136a2577bdde72e01f1`, table `b253128f10a95f1b8d8e0cd99bfe461cf7363014877f4f9bb40dd8bf3a299eef`.

## B · late writes in a square

With the same Python use `python3 -I -B square_check.py`. It checks the exact prefix-phase claim and resulting tail through t=9 and delays L=4 through 40 in the [formation study](FORMATION.md). Source `9635c55667dafa815e6c3adcf4cd76caf0b8afd98c5ad1f19fb89f23390c5acb`, console `06493f85c5f320d23ef2918417c0ba9a10ddbffa396b46978a0d011915d46add`. The all-time argument and conditional information identity are paper proofs.

## B × A · two disjoint squares

Use the same standalone Lean 4.33.0 settings with `f=Twin` for [Twin.lean](Twin.lean). Source `48fe49d27b8c387454cfa37040bcbfbeb030e1ae33bf766ed2f0d6007582e13d`, console `c3c5a4a858c8aa8fe64ca9380ee81c08eb7a37b51f53e60ce57706af6b370c3f`. All 23 printed inventories empty or subsets of the three standard axioms. Checked by author and writer.

In namespace Twin, `homIff` and `uniqueCode` characterize graph maps, `formedIff` and `uniqueCollapse` characterize single-edge images. `keepsEdge`, `inheritsEdge` and `lockedFromCone` give permanence and formation from a formed ancestor. `formationWithoutSeed` demonstrates another route. `siteUpdate` and `transportsR` check local and diagonal transmission. `excludeIndices` proves all-time pointwise exclusion of upstream within-side distinctions at an already formed boundary when the whole right starts matched and the left has the same projected component and side maps. `unformedPassage` demonstrates failure without formation. The [cone theorem](CONE.md) about joint laws, formation probabilities, repeated use and attacks are separate paper arguments.

Run `python3 -I -B twin_check.py`. Source `8cd381731dbe6f241fc6e3735781bb53838e931e810fde95af80e3c9166801d3`, console `b1763c6e56863f69726ced4beb62ce11f7cf33d64e697a1664e3075b2bac1a88`. It reconstructs the full 4,096-symbol table alphabet, checks 550,912 boundary products and 200,704 pairs in the rank-three ensemble. Separately the seeded trajectory control observes 2,973 sender phase differences and 735 isolated enabled uses. These are sampled frequencies. The original assertion of permanent phase matching failed and the paired recurrence replaces it.

Run `python3 -I -B flank_check.py` to check the [second paired preparation and observation experiment](TWO-SIDED.md). Source `bed31150cec5736b48f4966b028dbce840ee2b4f700c698428d1b69f143143fb`, console `7b23d5820fbb58d5d913f2719460235e323a44987942272c94b88865f347c139`. Exact finite laws for both known values of the left component through six updates, omitting the independent last unused phase pair. No formal probability theorem is claimed.

Run `python3 -I -B survival_check.py` under the same CPython. Source `165d6a0292ac27460976d7dd34cb492548a23e23a78ade94959aba4f1126eebd`, console `eb00e89da6e953c7a9e495b1522c4073a86cb342476b99c24a66246ba0d007ce`. Checks all rank-three letter pairs, type independence, word adjacency sets and the independent acceptance-set sum through twelve ticks. The exact tail for all t uses the separate proof in [CONE](CONE.md).
