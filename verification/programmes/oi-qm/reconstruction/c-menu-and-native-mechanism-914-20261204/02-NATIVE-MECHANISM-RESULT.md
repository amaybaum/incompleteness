# Native receiver access in arm N: no outcome class is reached

Execution of the frozen plan [02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md](02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md) (blob `a022d093`, frozen commit `32d3b32d`) under #914, as authorized by owner `amaybaum` (recorded at #914 comment 7423251178): "Authorize freezing and executing both independently accepted #1755 plans ... Run the native-mechanism investigation in parallel where independent execution is possible. Obtain one independent result review per investigation." Goal link: §A.29's research target, through C-MENU deliverable 3; the run decides whether the natively derived readout restriction makes the receiver's statistics preparation contextual. Physical measurement sourcing remains **NOT PASSED**.

## Outcome

**No outcome class (Negative, Partial or Positive) is reached** for the model class (arm N, rounded rule, $q=4$, $n\in\{5,6,7\}$, $|R|=2$, cone deadline). Recorded outcome: none: step 3 not executable under the frozen step-3 code at n=7, Sigma=4. Negative needs, at every layout where $V$ is not a subalgebra, an exact T3 embedding; Partial and Positive need a T3 non-embeddability certificate. Neither exists where step 3 did not run.

- n=5, Sigma=2: subalgebra.
- n=5, Sigma=3: subalgebra.
- n=5, Sigma=4: subalgebra.
- n=6, Sigma=2: subalgebra.
- n=6, Sigma=3: subalgebra.
- n=6, Sigma=4: subalgebra.
- n=6, Sigma=5: subalgebra.
- n=7, Sigma=2: subalgebra.
- n=7, Sigma=3: subalgebra.
- n=7, Sigma=4: step 3 not executable under the frozen step-3 code at n=7, Sigma=4.
- n=7, Sigma=5: subalgebra.
- n=7, Sigma=6: subalgebra.

## Execution

`python3 check_native_mechanism.py`, run from this directory, recomputes every value in exact integer and rational arithmetic (numpy integer arrays only, dtype checked), writes `results/native-mechanism.json` and renders this note from it. Exit 0: every control green and an outcome class reached; 3: controls green, step 3 incomplete; 2: a control red; 1: an internal check failed. The run is deterministic; runtime is printed and not recorded.

**K7.** The layout class, $X$, the row rule and the step-3 code (function sources hashed) are digested before any test or score: `319827f9d169471e3955b04df0f638ec98d100670c08499b93bc56a511997fc6`.

**Rank and subalgebra test.** $V$ lies in $\mathrm{Fun}(J)$, $J$ the join of all record partitions, and contains every row; it is a unital subalgebra exactly when $\dim V=|J|$. The rank is exact: a lower bound from elimination modulo a prime (a nonzero minor mod $p$ is nonzero over $\mathbb Z$), an upper bound from $|J|-\dim V$ integer vectors orthogonal to every row, verified exactly. For $|J|\le64$ an exact rational RREF gives the same rank. Where $\dim V<|J|$ the checker exhibits two record classes whose product lies outside $V$.

## Controls

| Checkpoint | Status |
|---|---|
| Exactness import scan | green |
| Exactness type check | green |
| K1 bijectivity | green |
| K2 menu covers C_tR | green |
| K3 prediction reproduced | green |
| K4 classical positive control | green |
| K6 test not vacuous | green |
| K7 digest before any test or score | green |
| K9 symmetry and sign | green |

K4 checked 65 arm L layouts ($n=6,\dots,10$, $|R|\in\{1,2\}$); the native reference scores 3/4 (E holds) at n=5,Sigma=3, 3/4 (E holds) at n=6,Sigma=3, 3/4 (E holds) at n=6,Sigma=4. K6: the four-point toy has $\dim V=3$, $|J|=4$, T3 not embeddable (Farkas dual verified in $\mathbb Q$), POM optimum 1 with E over 36 ordered test pairs; qubit reference 1/2+1/4*sqrt2 = cos^2(pi/8); Z/X reads 3/4+0*sqrt2. K8 is not exercised: no verdict in this note depends on Lemma J or Lemma T.

## Step 2: $V$ at $t_R$

| $n$ | $\Sigma$ | $t_R$ | $|X|$ | $|J|$ | $\dim V$ | subalgebra |
|---|---|---|---|---|---|---|
| 5 | 2 | 0 | 1 | 1 | 1 | yes |
| 5 | 3 | 1 | 256 | 16 | 16 | yes |
| 5 | 4 | 0 | 1 | 1 | 1 | yes |
| 6 | 2 | 0 | 1 | 1 | 1 | yes |
| 6 | 3 | 1 | 256 | 16 | 16 | yes |
| 6 | 4 | 1 | 256 | 16 | 16 | yes |
| 6 | 5 | 0 | 1 | 1 | 1 | yes |
| 7 | 2 | 0 | 1 | 1 | 1 | yes |
| 7 | 3 | 1 | 256 | 16 | 16 | yes |
| 7 | 4 | 2 | 65536 | 1024 | 361 | no |
| 7 | 5 | 1 | 256 | 16 | 16 | yes |
| 7 | 6 | 0 | 1 | 1 | 1 | yes |

At $t_R=0$ the only record is the tick-0 read, independent of $X$. Parent class A alone at $n=7$, $\Sigma=4$ (256 tick-0 settings of the whole $R$ configuration, no later write, record $R$'s configuration at $t=2$): $|J|=1024$, $\dim V=361$, not a subalgebra. Reported only, as the plan specifies. With the 16 settings whose previous values are 0: $|J|=576$, $\dim V=196$, not a subalgebra (reported only).

At $n=7$, $\Sigma=4$ the product of the record classes word (0,0) with reads (0,0),(0,0) and word (1,0) with reads (1,0),(0,0) lies outside $V$ (letter = 4·(write at site 0) + (write at site 1), one letter per tick; reads are the currents at sites 0 and 1 at ticks 1, 2), so $V$ is not closed under pointwise product.

## Step 3

$n=7$, $\Sigma=4$: $d=\dim V=361$, 1024 distinct point masses, 1225 distinct effects; T3 not run locally. The exact T3 enumerates $(d-1)$-subsets of constraints for the cone extreme rays; here about 10^320 subsets against the digested limit 200000. The frozen step-3 code cannot complete on any host: its T3 size guard is part of the digested code, and its POM stage enumerates every deterministic binary test (about 9.6×10^24, with up to 81 classes per procedure) before the pair cap applies. Completing step 3 needs an owner-approved amendment of the step-3 method. No POM pair was examined.

## Deviations from the plan

- Run 1 (same K7 digest) exited 2 and its verdict is void: the exactness import scan, whose predicate flagged every name float, flagged its own type test isinstance(node.value, float). The scan now flags every name float or double except the type argument of isinstance, float literals, forbidden solver imports, numpy.linalg in import and import-from, and the attributes linalg, float64, float32, double and lstsq; a mutation self-test confirms it flags float(1), 1.0, .astype(float), dtype=float and from numpy.linalg import solve. No layout, readout, rule, preparation, cap or K7-digested source changed; run 1's step-2 values equal this run's.
- Class A at n=7, Sigma=4 takes the whole R configuration (previous and current values) as the tick-0 setting, per plan 01's class-A definition, and is reported only (step 2).
- dim V is computed by a certified exact rank (modular lower bound, exactly verified integer orthogonal basis) for |J| > 64; the rational RREF is computed for |J| <= 64.

## Advance expectation (reported, not evidence)

At $t_R=1$ the expectation (V = all functions of $(c_A,c_B)$, dimension 16) held. At $n=7$, $\Sigma=4$, which the argument did not cover: step 3 not executable under the frozen step-3 code at n=7, Sigma=4.

## Scope

The result covers arm N's rounded rule, $q=4$, $n\in\{5,6,7\}$, $|R|=2$, the cone deadline and the open-loop menu (adaptive and randomized policies through choice probabilities). Parity mixtures assume weight-$1/2$ mixing (C-MIX). It does not exclude a classical substratum, derive the Born rule or source a measurement; memory advantage is not tested; no premise or manuscript change is introduced.

This note awaits independent result review.
