# Build record: EnergyInvCore.lean (Module 1, ENERGY-INV algebraic core, #873)

## Toolchain

- Lean `leanprover/lean4:v4.33.0` (`lean --version`: 4.33.0, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, Release).
- Pin on `main` at the source commit `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`:
  - `verification/lean-mathlib/lean-toolchain`: `leanprover/lean4:v4.33.0`;
  - `verification/lean-mathlib/lakefile.toml`: `mathlib`, `rev = "v4.33.0"`.
- The tag `v4.33.0` resolved to Mathlib commit `db584cd6d46c92f209a44c0f1c829460d327499d`.
- The nine packages used, at these revisions (read from each package's git head; the package set's manifest gives the same revisions):

  | Package | Revision |
  |---|---|
  | mathlib | `db584cd6d46c92f209a44c0f1c829460d327499d` |
  | batteries | `4488d40d070b9700d4d5a6aa342f0d40c31b2a2d` |
  | Qq | `92c15be17b7caf78c2ad767ec40f89052d908d81` |
  | aesop | `3448c0bcc5ce01b2d1546e483ec3620e32df3d0e` |
  | proofwidgets | `4be2e3d5087eeb272cf5a8853b8f9dd025ef5957` |
  | importGraph | `16f02aa7642864af59f1ff0e384a015994db9118` |
  | LeanSearchClient | `5f4d51b81cbd3f6b32b156bfad9056621a040404` |
  | plausible | `b7eb3304aeae834b12dda98993a37f6a41f6f0bb` |
  | Cli | `6130a47896ce867c6a4a55373441e59e565bad0f` |

- The packages were prebuilt and used read-only: no `lake update`, no download, no Mathlib rebuild.
- Mathlib only. Imports: `Mathlib.Algebra.Field.ZMod`, `Mathlib.Algebra.MonoidAlgebra.{Basic, MapDomain, NoZeroDivisors}`, `Mathlib.Data.ZMod.Basic`, `Mathlib.GroupTheory.OrderOfElement`, `Mathlib.LinearAlgebra.Matrix.{Adjugate, Trace}`, `Mathlib.Tactic.{FinCases, LinearCombination, Linarith}`. No OI import.

## Compile recipe (repository-relative)

From the repository root, with the pinned `verification/lean-mathlib` packages present and built:

```sh
PATH=<elan>/toolchains/leanprover--lean4---v4.33.0/bin:$PATH
P=verification/lean-mathlib/.lake/packages
LP=""; for d in $P/*/.lake/build/lib/lean; do LP="$LP:$d"; done
LEAN_PATH="${LP#:}" lean verification/programmes/gravity/energy-inv-lean-873-20261212/EnergyInvCore.lean
```

The command was run in this form against the prebuilt packages listed above. An equivalent invocation from `verification/lean-mathlib` is `lake env lean ../programmes/gravity/energy-inv-lean-873-20261212/EnergyInvCore.lean`; that form was not run.

## File

- Path: `verification/programmes/gravity/energy-inv-lean-873-20261212/EnergyInvCore.lean`
- SHA-256: `d0fd5972d00eb64c840071dc49685dda91247efcdefc37922fd97b017abe72d0`
- Lines: 595
- Final compile: exit status 0, no errors, no warnings.
- Source scan: no `sorry`, `admit`, `axiom` declaration or `native_decide`. `decide` is used only on closed `ZMod 6` propositions in `control_C3` and on `Fin 2` index inequalities.

## Compile time

Seven `lean` invocations, 443.8 s in total (limit: 30 minutes):

| Run | File | Exit | Seconds |
|---|---|---|---|
| 1 | API probe (`import Mathlib`), stopped while loading imports | 143 | 409.5 |
| 2 | EnergyInvCore.lean | 1 | 17.0 |
| 3 | EnergyInvCore.lean | 1 | 2.7 |
| 4 | EnergyInvCore.lean | 1 | 2.9 |
| 5 | EnergyInvCore.lean | 1 | 3.5 |
| 6 | EnergyInvCore.lean | 0 | 4.0 |
| 7 | EnergyInvCore.lean (final) | 0 | 4.1 |

Run 1 was a name probe importing all of Mathlib. It was I/O-bound on first page-in of the olean files and was stopped. All later runs use the targeted imports above.

## `#print axioms` (final compile, verbatim)

```
'EnergyInvCore.Fhat_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.Fhat_mulVec_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.coeff_trace_pow_axis' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.trace_eq_of_eigenpattern' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.no_eigenpattern_domain' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.no_eigenpattern_prime' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.no_eigenpattern_zmod' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.no_finite_orbit_zmod' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.control_C1' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.control_C2' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyInvCore.control_C3' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Compiler warnings

None in the final compile.
