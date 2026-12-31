# How to check the standalone proofs

**F1-A3 · #914 · Author build of the accompanying source**

**Goal link (§A.47).** For #1973 M1, check the claimed exclusion over the full stock domain. The separate scientific check compares the formal statement to the [physical specification](../archive-second-write-914/SCOPE.md).

## Replay from this directory

Use Lean 4.33.0 and its bundled Std, with no Mathlib, Lake build, external decision procedures or pre-existing project outputs. The repository [toolchain pin](../../../../lean-mathlib/lean-toolchain) and the [official release](https://github.com/leanprover/lean4/releases/tag/v4.33.0) give the version. The author used the official x86-64 Linux binary. In Bash set `LEAN` to the absolute pathname of that distribution's `bin/lean`, start in a clean checkout of this directory and use an empty output directory. The path must point at the binary within the distribution so that its default library path resolves only the pinned libraries.

~~~bash
set -euo pipefail
: "${LEAN:?Set LEAN to the absolute path of the pinned binary}"
out="$(mktemp -d)"
export LC_ALL=C.UTF-8
for m in Installation Views Witnesses Ports Exchange Feedback Release Normalize Repair Delay Projection Clearing Joint Contrast
do
  env -i PATH=/usr/bin:/bin LEAN_PATH="$out" HOME="$out" TMPDIR="$out" \
    LANG=C.UTF-8 LC_ALL=C.UTF-8 "$LEAN" -j1 -M3000 -o "$out/$m.olean" "$m.lean"
done
~~~

Require every exit to be zero, no errors or warnings, and the dependency reports below. The source emits its reports directly. The sole non-local import is Std. Each module imports earlier files or Std, and each output is produced before use. The shipped Lean kernel checks the proof terms, including `decide +kernel` in [Clearing](Clearing.lean). No prior calibration table, trial output, axiom of physics, asserted oracle or native decision procedure is used. The [analysis](ANALYSIS.md) is an explanation of the proof and its limits. CI on the draft is separate from this check.

## What to compare

* [Installation](Installation.lean) lists the paths, reciprocal contacts, colour sectors, current and lag positions, update and observational cuts. Check the bijection of the 28 initial positions with the two labels and 26 fixed positions, the independent adjacency and degree comparisons, lag shift and uniqueness. The local output order is current then lag.
* [Views](Views.lean) tests all starts for a common decoder at each cut. Check the equality of targets on pooled collisions, the point-mass independence calculation for the entire conditional prefix, the constant opposite slot and the slot permutation at each relevant cut. The pooled-key, lag-only and earlier-leak tests must all hold. [Witnesses](Witnesses.lean) checks both witnesses on this interface, including the two opposite failures and archive service through 6 on the release witness.
* [Ports](Ports.lean) derives the operand identities, the second-label permutation, the inverse relabeling between lifts and the service invariance. [Exchange](Exchange.lean) and [Feedback](Feedback.lean) supply reciprocal equalities and T7 without using T6. [Release](Release.lean) proves both directions of T5, uniqueness of the eligible label and the contrasting unconstrained response.
* [Normalize](Normalize.lean), [Repair](Repair.lean), [Delay](Delay.lean) and [Projection](Projection.lean) prove the one-way implication from a physical deviation to a testable key. Check that no archive success or nonzero difference of fixed ports is assumed. An identity arm has no determined offset and is conservatively retained if the repair passes. Any false negative in this projection would invalidate the proof. [Clearing](Clearing.lean) closes the two domains and T6. These are the only residual cases.
* [Joint](Joint.lean) prints the principal types, including the stronger final-read exclusion. [Contrast](Contrast.lean) separately checks the symbolic first contact and the effect of freeing the return value in §7. Its `single`, `shortcut_fails` and `contrast` theorems do not require any new physical starts. The longer sign-by-sign polynomial explanation of the return obstruction in §7 is analytical. It is unnecessary for the coverage proof.

## Axiom reports

All names below are in namespace `A3`. The short codes in the manifest describe exact dependency lists printed by the kernel query `#print axioms`. A dash denotes no axioms, P denotes `[propext]`, Q denotes `[propext, Quot.sound]` and C denotes `[propext, Classical.choice, Quot.sound]`. No other set was reported.

| Principal declarations | Report |
|---|---|
| `t1` | Q |
| `t2`, `t3`, `t4`, `t5` | C |
| `Exclusion.projection`, `Exclusion.coverage` | C |
| `Exclusion.aligned`, `Exclusion.unaligned` | P |
| `t6`, `clearing` | C |
| `Nine.feedback`, `feedback` | P |
| `t7`, `no_final_read`, `t8`, `t9` | C |
| `Contrast.single`, `Contrast.actual_value` | P |
| `Contrast.shortcut_fails` | – |
| `Contrast.contrast` | C |

## Author verification manifest

These SHA-256 values identify the accompanying Lean source. The reports column lists the **number** of declarations with each dependency set in each module. Source checks and reports are reproducible. The wall times are provenance only.

| Module in replay order | SHA-256 | Reports | Author seconds |
|---|---|---|---:|
| [Installation](Installation.lean) | `bc7a546d330aadddc51b7675f151217a284ad0f3ef3f27de4db96a2d1c0815c7` | – × 15, P × 12, Q × 2 | 2.758 |
| [Views](Views.lean) | `fbe7da50becb365b6a3cabe43ca9c8a482484a560428c5f13100934f79cb3373` | P × 8, C × 22, Q × 6, – × 2 | 5.614 |
| [Witnesses](Witnesses.lean) | `bc50d1defb3804126b212a3043c43c22fd233c115819f5564cfa73dd959ba34e` | P × 5, C × 7, Q × 4 | 0.912 |
| [Ports](Ports.lean) | `1b5335171ce2562b58f61a33188eddc902caeceb102ce6f7d3398c77dc2002a7` | P × 23, C × 6 | 2.212 |
| [Exchange](Exchange.lean) | `a6b14dbd9f3cebc5cfc6a2510edb2afc520fc1014f25e317b3c7be20264024f4` | P × 5 | 0.425 |
| [Feedback](Feedback.lean) | `0164d08a283da868cdf24a6a53ca6e3e16573bf3b3785f16745aa3cc293e177e` | P × 2, C × 1 | 0.408 |
| [Release](Release.lean) | `25d8e43d8a59ca4e4fc93802cb86489a5b3c5d13a303215916de0776b964875a` | – × 2, P × 4, C × 6 | 0.839 |
| [Normalize](Normalize.lean) | `2e8487a792b9d916e0417dff255cccd7b3543c493a2170fc066efc3fef3450a3` | P × 5 | 1.419 |
| [Repair](Repair.lean) | `aabc8a2027fa51f0a555dea3a75ab250c091824f77e1b7b82e0216a1e7c29094` | P × 4, C × 3, Q × 2 | 2.641 |
| [Delay](Delay.lean) | `d97383fec3422fed82c5efbcb7131356bc906e96ffc21333ae58d9dcf7b08c9f` | P × 1, – × 2, C × 5 | 1.356 |
| [Projection](Projection.lean) | `f13b16d12dbac3c3039391d730acfcb52ce589287272f631642d00a17062e1c1` | P × 1, C × 5 | 0.824 |
| [Clearing](Clearing.lean) | `3b7cef3cbb56183537dc63e264c02bccc110d23f0d25578428ecc67dd45ce170` | P × 2, C × 2 | 6.281 |
| [Joint](Joint.lean) | `7c3cdb88cd313e404647e55eed2628e5ade8b2c00eeb13df06c1c8acf6686fa4` | C × 3 | 0.352 |
| [Contrast](Contrast.lean) | `b88b55bccbceeca2965e9e1d9c0bc21415e82ab7207a50c2c7688902d2950d30` | P × 4, – × 1, C × 1 | 1.167 |

All 14 modules passed from clean source with 173 axiom reports and no warnings. The clean build took 27.208 wall-seconds. Author time including admission, unsuccessful development invocations and the clean build was 128.685 Lean wall-seconds. Each command was timed through process exit. A machine-specific time or memory reading is not a replay condition. A failed early attempt to limit total virtual address space prevented thread creation. The subsequent controls enforced the resident-memory budget with a Lean allocation limit and peak-memory monitoring.

Use the same reviewed source in a separate, empty build for independent replay. The author build cannot stand in for the independent check or establish that the physical model is appropriate.
