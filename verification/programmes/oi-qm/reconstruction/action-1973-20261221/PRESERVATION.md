# Conditional proofs for the OI–QM reconstruction

These five standalone Lean modules isolate the mathematical steps behind five research questions. Keeping them together makes it possible to test which conclusions survive a change of physical hypotheses. The statements in each file specify every mathematical input. The accepted scope is conditional throughout.

The accountable Issue is #1973. The [owner decision](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7907642784) identifies the scope, writing authority and separate merge decision. The Issue and that decision provide provenance and responsibility only. All proof support is in the source files in this directory and the pinned standard library.

## Results and limits

| Module | Checked declarations | Exact scope and open obligation |
|---|---:|---|
| [Spectrum](lean/L1.lean) | 15 | Two-sided sign and approximation data force a zero contact coefficient. A mixed contact gives the sum and third-frequency identities. Two doublings suffice for the fourth. A positive dyadic chain with a common coefficient gives a sign constraint and convergence under the stated order assumptions. The availability and work cost of the contacts, a continuum spectrum and a positive action scale need separate evidence. |
| [Free flight](lean/L2.lean) | 10 | The determinant inequality for a sum of positive semidefinite two-by-two blocks covers singular blocks, a free shear and the specified noise covariance. For nonnegative diffusion D and duration T with positive mass m, the added covariance area is DT²/(√3 m). Derive the stochastic law, independence and physical noise before using that interpretation. |
| [Entropy capacity](lean/L3.lean) | 4 | The scalar identities at two cuts give a logarithmic area bound, the multiplicative implication and equality conditions. Finite entropies, a fixed pair and complete complement, the Gaussian comparison and joint entropy preservation have to be established for each application. |
| [System-only trine](lean/L4.lean) | 11 | With the integration, order and slice premises in the file, four entries bound visibility by √3/2. Ranking and mixing supply a common response through that threshold under the comparison identities. Applying it to the sphere requires the geometry, integrability and moment hypotheses. A correlated second direction or a complete instrument poses a different question. |
| [Classical momentum exchange](lean/L5.lean) | 24 | From the ideal map and input monomial moments, the first particle has centered covariance determinant 15446228701/15476491875 below the unit benchmark. The active tangent form, momentum conservation and first exchange condition are checked. Establish the coordinate interpretation, actual input law, controls and readout independently. |

## Replay and trust

The verification status is local kernel checking with separate non-author clean replay, for the 64 declarations including supporting lemmas. Each source imports only Std. Use the version pinned by [the project toolchain](../../../../lean-mathlib/lean-toolchain), Lean 4.33.0. In a clean copy of the five sources, from the directory containing them, use that distribution’s executable with its bundled imports.

```sh
set -eu
unset LEAN_PATH
for file in L1.lean L2.lean L3.lean L4.lean L5.lean
do
  lean -j1 "$file"
done
```

Check each exit and diagnostic, the printed theorem types and the axiom reports against the source. Dependencies reported for the selected proofs are subsets of `propext`, `Classical.choice` and `Quot.sound`. This relies on the kernel and the distributed imports. The replay requires no local modules, Mathlib build, generated table, manuscript claim or private evidence. The ordinary repository CI gates are separate from this standalone replay.

The record preserves the conditional implications. To strengthen a claim, discharge the relevant open hypotheses in a separately reviewed argument before using the stronger version. No change to the manuscript, premises or established evidence level follows from preservation.
