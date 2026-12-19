# Verification of the support and grid arguments

**Goal link (§A.47).** #914 F1 · #1958 · #1723 · #1973 M1–M3. [Physical law](LAW.md) · [Findings](RESULT.md) · [Formal source](Supply.lean). The certificate isolates a finite-support obstruction and the matching grid count. No verdict from external numerical code enters a proof.

## Reproduction and trust

Use the Linux release of Lean 4.33.0, pinned as `leanprover/lean4:v4.33.0`, with its bundled Std. Place only this source in an empty working directory. With that release first on PATH, run

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Supply.olean Supply.lean
```

| Input or output | SHA-256 |
|---|---|
| Supply.lean | `2375ade8c91c3a52db9c64d148c462afd401439fd0494e786b2068759016eb7d` |
| lean executable | `e8baaa71855a616dc351028f3ad2200051b0671f423a1696a100e809302d5550` |
| Std.olean | `bd7dd991679db475b373dde6a810bec0c216fa058b4401bf206ca3fdfefad077` |
| Combined output of the final author check | `c2234f47ccc089714231613798e465371581bc2cff7198d960a91f51bbd74931` |

The final author process exited 0 with warnings as errors. Six author processes used 11.083 seconds rounded up including three development failures. The failures involved filter simplification, a section-variable warning and tactic availability, then a missing nonnegativity condition in the developing distance definition. The formal fold now explicitly requires a nonnegative distance.

The sole import is Std. There are no additional declared axioms, admissions, native decision procedures or cached candidate imports. In namespace `Supply`, the thirteen printed reports list `propext`, `Classical.choice` and `Quot.sound`, except `grid` which lists just `propext` and `Quot.sound`. These are proof dependencies, separate from the explicit hypotheses. The pinned release, kernel, imported environment and binary provenance remain trust dependencies. Review the declaration types as well as replaying. Require fresh independent replay from the sealed commit before crediting the certification. Ordinary draft CI does not stand in for this check.

## Correspondence and limits

The scalar lemmas use ordered commutative ring arithmetic and apply to the real weights in the paper argument. Read the cardinalities `countK` as sums of ones. A list can count repetitions. Use distinct effective advances in the application. All continuous and physical reductions below are analytical.

* **Forward transport, RESULT §2.** `from_arc` uses unwrapped numbers in rail units, periods twice the integers, the actual and nominal nearest-period distances, the signed first representative and an additive motion error. This derives the displacement inequalities used in `hit`, where the remaining error is a comparator offset. The physical common enable and one selected advance provide `pair` on good trials. `equal_hits` projects left to right via its forward implication and right to left via its reverse implication. `one_band` charges one removed interval per center. `coverage` supplies a clear interval for any finite center list shorter than the spaced window list. `all_support` integrates the row implication and gives signed discrepancy alternatives against the actual comparison-arm growth. Instantiate `Mass.val` by integration of the indicated measurable functions on the common sample space. Its additive and monotone rules require no uniform posterior. The comparison-arm growth must be proved separately. `readable` gives the two signed alternatives at the specified cuts after an actual label partition. The partition, arm budgets and summing disjoint labels are external.
* **Reverse necessity, RESULT §3.** Index a period by integers 0 through 4N−1. Use all odd offsets from −(N−1) to N−1 for `moves`, so both signed unit steps occur. Use the periodic symmetrized reflected bin masses for f. Periodicity supplies `cover`. First-branch independence, the complementary strobe cuts and the endpoint tiling in §3 supply the equal-weight balance equation. `walk` propagates the maximum in both directions along the integer lift. `full_bin` places a full unit subinterval in a length-two arc given its lower lattice neighbor. Uniform arc density followed by symmetrization gives the factor-four mass premise. `required` proves the cardinality bound from the balance, mass and positive-service assumptions. The list of weights contains all enabled shifts after the public grouping. `robust` proves the separate relaxed weight bound using the two endpoint cumulative errors and the cell cap, with cap M/N. It does not infer the exact sharp obstruction from the noisy bound.
* **Attainment, RESULT §§3–4.** In the reverse component `mirrors` maps each physical index into the reflected half, while `mirror_back` covers that half in reverse. `slide` and `arc0` underpin `grid`, which gives the count for every rotation, including wrap. For a circle of n spacings and a half-open window of integer length k, translate the window to start at zero. Taking the floor of the rotated origin modulo n supplies the starting residue d. The successive floors modulo n are exactly the residues in `sweep`. Null ties, the reflection of the first posterior and the assignment of actual absolute pickoffs to this count are analytical. The general support theorem and the construction have different hypotheses. No converse for arbitrary hardware is certified.

No previously preserved declaration is assumed. The earlier two-center results at #1997 concern a particular scaled fold, spacing and interpolation. This proof needs arbitrary lists, a different reverse arm and a new exact count. The original evidence is off main and is not imported. The precommitted [scope](SCOPE.md) and law supply the controls, without a scientific dependency on another pending draft.

Physical reach, the charge and field laws, the observer's menu, exact probabilities of the source and commands, visibility, calibration, ties and error envelope, extrema, invariance of moving-window laws, Fourier analysis, all repeated-use claims and all resource costs remain outside the kernel. These limitations apply independently of a successful replay.
