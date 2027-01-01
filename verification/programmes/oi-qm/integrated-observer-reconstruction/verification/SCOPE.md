# What the verification covers

The [driver](replay.py) copies the sources to an empty temporary directory, appends inspection commands after the last declaration, invokes Lean 4.33.0 in dependency order with one thread, reads its structured diagnostics, and fails on any unaccounted axiom, missing answer or source mismatch. [formal.json](formal.json) records SHA-256, direct module dependencies, fully qualified theorem names, exact source locations and axioms. It supplies a lookup for the literal theorem statements in the adjacent source tree. Counting by declaration, not by uses of the print command, the revised tree contains

| Scope | Modules | Named theorems | Of which private helpers |
|---|---:|---:|---:|
| A | 2 | 107 | 0 |
| B | 7 | 47 | 16 |
| C | 3 | 80 | 2 |
| D | 1 | 63 | 0 |
| Common | 8 | 26 | 0 |
| Opposition A, supplementary | 1 | 5 | 0 |
| Total | 22 | 328 | 18 |

30 statements report no axioms, 20 only propext, 101 propext and Quot.sound, and 177 those two plus Classical.choice. No other axiom and no compiler warnings in this replay. The modules supply 248 explicit inspection commands with overlap, including a separate A module that inspects A's declarations. They do not add 248 new proofs. The opposition checkpoint had 321 named theorems in 20 modules. The two additional count lemmas in Measured.lean check a correction from B and C. Five supplemental lemmas from opposition A are also covered in the revised audit. An earlier optional inventory experiment tried to import the Lean server on a partial installation. That auxiliary import failed. The inventory instead asks the same compiler that elaborates the files to report dependencies by name, without any server dependency. The mathematical modules require only the standard library and each other.

| Formal boundary | Supplied hypotheses or residual paper argument |
|---|---|
| Renewal.* and Renewal.Train.* | Solves a driven update or preloaded stream for arbitrary finite lists. The infinite-stream transfer, physical supplies and actuator construction are separate. |
| Integrated.fresh_scores, fresh_balanced, Joint.repeated_joint | Finite weighted product bounds with explicit counting assumptions. Logarithms, real continuity, ensemble interpretation and open-system balance are analytical. |
| RegimeBound and RegimeGeometry | Concrete raw calculations and finite-dimensional inequalities over stated scalar and entry hypotheses. The matrix interpretation, mixture arguments and optimal simulator constructions remain separate. |
| Serial.* | Finite raw histories, response constraints, count arithmetic, recovery and sharpness under the formal types. Optical amplitudes, empirical setting independence and actual experimental identity of records are outside those types. |
| Junction.*, Integrated.Replacement.* | Links selected launch, readout, dimension and win-count statements. Conditional TV translation, sharp couplings, asymptotic rates, controller feasibility and physical meaning still require the written arguments. |

Executable controls report deterministic exact cases and reject mismatches. The [reproduction instructions](../REPRODUCE.md) specify the environment. Comparisons in decimals and extrapolations to apparatus outside a declared class have no formal standing. This is a local research replay, separate from GitHub Actions and any downstream main-library certification.
