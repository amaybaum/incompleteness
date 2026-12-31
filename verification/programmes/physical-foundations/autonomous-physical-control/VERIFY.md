# Verification boundaries

#2153, #1973 M1 and M4. Use a clean copy of this directory from the indicated research commit. No project build, dependencies beyond Python and standalone Lean, special workflow or network access is needed. Tested with CPython 3.12.14, Linux x86_64, Lean 4.33.0 release d8b18978322de05a8f3dba51ef03cf5461676c17 with bundled Std. With this Lean first on PATH, from this directory run

```sh
python3 -I -B reproduce.py > replay.json
cmp CHECKS.json replay.json
(cd exploration && sha256sum -c DISPLAY.sha256)
```

Or supply --lean with the absolute path to the same Lean binary. Use --only python or --only lean for partial checks (the combined JSON then differs). Run individual Python programs from their own directories with python3 -I -B. The one exception requiring arguments is opposition/math/instances.py, which takes this package root and the Lean executable as two additional arguments. The driver includes it in the Lean subset and compares all program outputs byte for byte with the matching .txt files. It adds six concrete Lean witnesses in memory on digest-checked sources. All inputs are in the programs. The original exploration file and checks for that revision are described [separately](exploration/README.md).

Each Lean file runs separately with lean -j1 and no compiled local dependencies. CHECKS.json gives file digests, stdout digests, requests and the transitive axiom outputs for the listed declarations. Check against propext, Classical.choice and Quot.sound or no axioms. Selected declarations cover principal kernels, not every helper. No temporary native proof attempt is used as evidence.

## Reading the results

| Location under depth | Checked in Lean | Further argument or test |
|---|---|---|
| A / Occupied | Occupied layers, transfer, timing, read, repeat and erasure identities | Actual embedding, search domain, layout, scheduling and stock are detailed in A's two reports |
| B / Kernel, Calibration, Transport, Fibres | Reversible row cases, branch count bound, storage recurrence, propagation and return, subspace test components | General affine conditioning, physical table classification, installation, assembly, clock and infinite limits require the paper arguments |
| C / Collision, Arrival, Return | Short and cleaned copy, finite timing bounds and examples, delayed surface attack identities | Assignment of physical hits, causal boundaries and allowed device actions are additional steps |
| writer / Observation, Parity | Invariance under movement and selective reads, point ceiling, adaptive one-contact bound, finite coefficient comparison | Physical representability, exact crossing criterion and reduction to the formal game use PORT and ELASTIC |
| writer / Elastic | Normalisation and concrete one- and two-call transfers | 128-table classification on paper and exact enumeration |
| writer / Delivery | Both anonymous group constructions, visible ambiguity and address ceilings for the first circuit | Subsequent formalisation by the writer. Applicability to the 24 specific laws follows by choosing a supported velocity pair in the table |
| writer / Loop, Square | Chain cancellation, readout, recoverable path differences, four-edge circuit and timing identities | Infinite-medium extension, contact graph and locality argument use GEOMETRY |

**Scope refinements from review.** The 14 standalone files report 105 selected declarations. The six extra witness inventories appear in opposition/math/instances.txt. The 24 Python programs include this harness. Observation uses homogeneous motions. Fixed offsets also preserve shifts and can be carried into later tests. Game payouts concern complete-current predictions at designated addresses. A true joint win implies such a prediction. Parity tests determine laws in the concrete binary cube because the coordinate cuts separate points. No analogous separation property follows just from the abstract type. See [review decisions](opposition/DECISIONS.md).

Finite enumerations are exact within stated ranges. A closed classification also needs an argument that the tested alternatives cover the specified family. Search failures alone establish no exclusion. The current programs supersede failed trial assertions in development. The reports state the material failures, resource hypotheses and remaining gaps. None of the physical conclusions is a proof about every embedded observer under OI.
