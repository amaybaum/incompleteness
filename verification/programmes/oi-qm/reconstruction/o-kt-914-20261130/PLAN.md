# O-KT under #914: K∞-Trans as a dimension seam (T-DRIVE3), brief plan

**Standing.** Paper-only bounded unit for the first ready Supporting item, started under owner decision THREADS (#914 comment 7270338427). Writer: Claude. An independent plan review at this plan's exact commit precedes the argument, and a separate independent review covers the result. No Lean, computation, manuscript or registry change. Drafting base: `main` at `f076f4c2`.

**Goal link (§A.47).** Item served: F2(b) Sufficiency, through the K∞ seams (O-KT, row 6). What the unit decides: whether K∞-Trans is a separate premise, or is fixed by K∞-Drive together with the carrier dimension, and whether that exchange is circular with K1's premises.

**Step 0, the statement.**
- T-DRIVE3's source statement is held only in the off-repo plan PL-KINF (ASSESSMENT R-c). The writer first quotes it, if the owner supplies it.
- Otherwise the unit fixes the statement below and records it as the unit's own statement, with no claim that it equals PL-KINF's.

**Objects (kernel, on `main`).**
- `ElementaryDrivability Ω` (`KInfFoundations.lean:264`): a continuous body-preserving affine flow, an involutive moving NOT `N = flow t₀`, and `J` with `J_off_axis`.
- `BoundaryTransitive Ω G` for `G = words(range flow ∪ {J})`, the form of `boundaryTransitive_ball3Drive`.
- The invariant inner product and centroid (`TransitiveBody`, `InvariantInnerProduct`).

`Ω` is a compact convex body with nonempty interior in `Fin d → ℝ`.

**Statements to decide.**
- **D1.** `d ≤ 2` ⇒ no `ElementaryDrivability Ω`.
- **D2.** `d = 3` and `ElementaryDrivability Ω` ⇒ `Ω` is a `Q`-ball and `G` is boundary transitive.
- **D3.** For `d ≥ 4`, drivability does not imply transitivity. The candidate countermodel is `Ω = conv(D₁ ∪ D₂)` for two unit disks in orthogonal planes, with the flow a rotation in the first plane and `J` the swap of the two planes. Non-transitivity follows from `not_boundaryTransitive_of_nonextreme_boundary` at `|a| = |b| = ½`.
- **D4 (control, O-NG1 core).** A polytope admits no drive.
- **D5 (circularity audit).** Map D2 against `K1Bridge`'s premise list (C-5: `K∞-Trans` is among the premises of `d ∈ {1,3}`). State whether any route derives `d = 3` without K∞-Trans.

**Writer's disclosed sketch (unreviewed).**
- D1. For `d = 1` the flow is the identity. For `d = 2` every automorphism normalizes SO(2), so `J_off_axis` fails.
- D2. Once `Jℓ ≠ ℓ`, two distinct rotation circles generate SO(3). Monoid words then reach every polar angle in finitely many `J` steps.
- D4. A connected flow fixes each vertex, so the flow is the identity.

These are hypotheses for the unit to prove or refute. They are not results.

**Decision rule.** Each of D1–D4 is VERIFIED (complete paper proof in scope), REFUTED (an explicit instance meeting every hypothesis) or GAP (a named step), with its direction stated (§A.34). The overall outcome is generated as follows:
- **SEAM**: D1–D3 verified. K∞-Trans is then equivalent, given Drive, to a dimension premise at `d = 3`.
- **SEAM-CIRCULAR**: SEAM, plus D5 finds no route to `d = 3` free of Trans.
- **NO-SEAM**: D2 refuted.
- **GAP**: otherwise.

**Controls.**
- `ball3` with `ball3Drive` must satisfy D2, reproducing `boundaryTransitive_ball3Drive`.
- The flow alone must stay non-transitive (`not_boundaryTransitive_flow`).
- The square and the octahedron must fall under D4 (`TransitiveBody` polytope controls).
- The D3 countermodel must verify every field of `ElementaryDrivability`, `J_off_axis` included.

**Establishes / does not.**
- It may establish the dimension seam at paper level for the kernel's predicates.
- It sources nothing physically: Drive stays unsourced (O-DRV).
- It does not touch Kₙ, K2 or the geometric branch.
- A kernel formalization would be a separate, separately authorized unit.

**Stop.** One report, at the first of: D1–D5 decided; a GAP; or a need for a premise outside the kernel objects above.
