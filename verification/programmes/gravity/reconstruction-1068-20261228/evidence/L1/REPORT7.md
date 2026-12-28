# L1, task 1g: `GravityWhiteResidues.lean`

All three steps are proved. rc 0, no warnings, no `sorry`, standard axioms. Used: 419.6 of 540 processor-seconds, two compilations. D14's first claim is right.

**A shorter way than digits.** Add 3^t u to x(0). Then x(s) changes by 3^(t−s) w, w ≡ S^s u mod 3 (`perturb`). So residues before tick t stay, and those of tick t shift by S^(t+1) u.
- `every_pattern`: multiplication by any non-zero Laurent polynomial over ZMod 3 takes every pattern on finitely many cells.
- `white_residues`: any d ≥ 1, finite cell set C, T ticks. For every large enough finite B and *any* given X and x(−1): among all starts X + f, f: B → {0,…,3^T−1}, each pattern of Sx(t) mod 3 on C × {0,…,T−1} has the fraction 3^(−|C|T).
- `rounding_error`: Sx mod 3 fixes ε.

**Stronger than D14 here:** x(−1) needn't be random; only x(0) is spread.

**Not in Lean:** D14's second claim (E[εx] = 0, one or two cells given); random starts as a probability measure (follows by averaging over X and x(−1)). Nothing is said after T ticks, on a finite torus, or for starts not spread over 3^T.
