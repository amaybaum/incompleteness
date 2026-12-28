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

`Reset.Trial` has arbitrary state including the policy, apparatus state, transcript and random tape. At each step there is one planned address. An address outside the N candidates allows a null step. For every other candidate both the alarm and transition are constrained by `hide`. The transition must equal the common ideal successor and the alarm is false. After a matching query both are arbitrary. There is no assumption that the policy ignores the healthy replies. The formal alarm means a witnessed discrepancy.

`paths` proves a pointwise bound on the number of candidates detected by time T under a fixed seed. `weighted` sums it for arbitrary nonnegative finite weights. `minimaxUpper` supplies a low-probability candidate and `cap` checks the capped upper bound for every normalized finite mixture, N positive. `times x n` is n copies of x added together. `travel`, `starts` and `sharp` give an explicit device and cyclic schedule with a uniformly random initial address for which **every** candidate saturates the cap simultaneously at each deadline. Equal nonnegative weights adding to one are supplied. The physical assignment of selectable histories to the integers 0 through N−1, stochastic coupling to a common seed, arbitrary probability spaces, mean and variable costs and coherent interventions require separate arguments.

## Computational controls

Run `python3 -I -B search_check.py` with CPython 3.12.14. [The program](search_check.py) checks 21,035 schedules, 85 cyclic cases and 357 sets of triggers. It evaluates all 18,699 depth-three deterministic query trees for 2, 3 or 4 possible histories and binary healthy feedback with probability 2/3 of one. The 149,592 tape paths include new draws at each step. It also checks 756 exact rational amplitude states through five coherent iterations and a correlated record control. All assertions passed. These calculations illustrate specified cases and do not certify a physical oracle. Source `3c2ec9f6c0e0268af74547fa01ec14d3491ccc65644e24c40b985caac6ed27d1`, console `3fcbdc5518ea712b82c6a3032f6860e53bf260a1c9303cefcebc053c5f2d2982`.
