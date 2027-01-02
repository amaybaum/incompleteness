# Four successor investigations · #2177

[Combined scientific assessment](ACCOUNT.md) · [Exact criterion](I/REPORT.md) · [Robustness](II/REPORT.md) · [Physical recording](III/REPORT.md) · [Coexistence](IV/REPORT.md)

**Assessment for owner review.** We found a shorter conditional test and two independent limits on its physical interpretation. First, a classical device can give exactly the same numbers when endpoint uniqueness is missing. Second, a physical device that implements every one of the exact questions faces a countability obstruction under finite access to a common discrete source. These results address #1973 M1–M5. They do not confer scientific acceptance.

## What the numbers tell an experimenter

The preceding [two-table result](../ASSESSMENT.md) used four scalar responses on four preparations. Three responses suffice under the same exact assumptions. Use two direct questions and one joint event after recording the first question. Subtract a common reference preparation. For the illustrative controls the resulting matrix is

$$
D=\begin{pmatrix}1/2&0&0\\0&1/2&0\\0&0&1/4\end{pmatrix}.
$$

| Same numbers | State space and interpretation |
|---|---|
| Supplied qubit example | A controlled flip produces an output whose joint table cannot be matched by a mixture of products for some sharp input. |
| Prepared binary lattice | All output states are mixtures of word products. Both sides use the same logical questions. Several distinct classical words give the same definite answer to the recorded question. |
| Single incoming classical bit | No invertible table can occur with fixed preparation-independent continuations. Regrouping multiple input bits changes this result. |

Thus the discriminating experiment should include **a test of the preparations**. In the lattice example the parity-one preparation decomposes into two accessible preparations that have opposite certain first answers. Each component keeps parity certain. This is impossible at a unique maximizing endpoint. The availability of the component preparations must be tested separately.

**Cost of dropping a row.** For an independent entry error δ around D, the shorter matrix remains invertible for δ < 1/8. Indeed if (D+E)x=0 and every |Eᵢⱼ| ≤ δ, then |xᵢ| ≤ δ‖x‖₁/Dᵢᵢ. Summing gives ‖x‖₁ ≤ 8δ‖x‖₁. At equality subtract 1/8 from every entry to kill (2,2,4). These are worst-case entry intervals without a realizability restriction. The earlier pair of tables at the specified ideal values tolerates δ < 1/6. Raw errors including a noisy reference can double on subtraction. Use the extra row when the greater margin matters. This elementary calculation is analytical. Neither margin replaces exact R3.

For imperfect records, [II](II/REPORT.md) requires independent local calibration and joint tests on the same population. The two directions of recording error can distinguish channels that have identical rank tables. The distance γ/18 applies to the proposed channel family for 0 < γ ≤ 3/4, using maximum TV over all nine setting pairs and four preparations. One common mixture must work across settings for each preparation. A single physical channel across inputs is only bounded below. The projected sufficiency proof uses filled local fibers. No approximation theorem for arbitrary instruments follows.

## Where universal physical recording fails

The nine-site square in III uses any interior background for q ≥ 3. It has an exact **transient** answer after 12 ticks. Both slices are fully restored after 24 ticks. With one reference removed, a numeric mismatch need not change the decoded bit. The corrected negative control records zero pointer-bit errors, one control-bit error, four failures to reproduce the whole code state and three leaks among four inputs. The same object is repeatedly available only under the specified undisturbed evolution.

For a continuum of sharp directions, a different issue arises. The partial rejection of an exact question, whenever nonzero and affine, can vanish at only one sharp point. On a countable finite-alphabet lattice, fixed finite readout patches have only countably many ways to select zero sets from the same preparation laws. This rules out a physically readable universal family under the common-source, affine-event and finite-footprint assumptions, even if the times differ from one question to another. Inaccessible timing, setting-dependent sources, a purely limiting test or a failure of finite dependence can break the argument. The result places no positive lower bound on the error of all approximations.

## Verification boundary

- [I](review/I.md) checked both directions and the new construction. The Lean theorem Four.certificate is conditional on Model, Center and Charts. Its native World translation, described in I, is a remaining formal task. The constructed probes include the center, although the Together conclusion states existence without requiring a named reference.
- [II](review/II.md) checked the bound, attaining examples and sampling assumptions.
- [III](review/III.md) identified the decoded-bit correction. The report and test now distinguish threshold answers from site values.
- [IV](review/IV.md) checked the classical imitation, access conditions and finite observations. [Integration](review/INTEGRATION.md) checked dependencies and both combined arguments.

These are nonauthor AI reviews of the published author checkpoint dbd84a61880cb0ba85bbe5575222be76479e5d8d. Historical review counts refer to that snapshot. The consolidated controls below reproduce the main challenges independently of the reviewers' local calculations. No claims about physical realization follow from the code alone. No use of Claude or #2176.

In this directory, with Lean 4.33.0 on PATH and Python 3.11 or later, run

```sh
sha256sum -c research.sha256
python3 replay.py --lean lean
python3 controls.py
```

Expect 67 new named theorems including helpers in 11 Lean files, plus 14 declarations in two prior imports. The axiom checks allow only propext, Classical.choice and Quot.sound. The standard replay includes four Python scripts, four noise levels, 3,071 periodic words, 1,152 ticks, 16 spectator cases, four binary-line cases and the binary-lattice tables. The additional controls check 969 positive record distributions on a denominator-20 grid, 120 periodic histories, a spacing failure, 64 matched input pairs and the square determinant 1/16. These are mathematical and computational results, with no new empirical measurements.

## Recommended decisions

1. Prioritize an approximate physical theory of preparation and readout. Give a resource-dependent bound or construction for a dense set of directions and test the role of timing and preparation independence.
2. Implement a retained read from the 12-tick device, with an internal trigger, explicit fresh storage, fresh inputs and a checked return cycle including all auxiliary systems.
3. Test whether endpoint uniqueness or a controlled approximation to it survives all physically available decompositions, including the parity experiment. Require closure under accessible exchanges and repeated histories.
4. Connect Four.certificate to native Common, StrongLink and ThreeEven in the Mathlib project, including the finite convex-list conversion and rotated coordinate basis. Keep downstream tomography and quantum representation out of the proof.

These recommendations do not start another round.
