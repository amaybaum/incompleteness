# K1, eighth round: the quiet path, and connection for any m
**Verdict.** The bare claim is false. A's repair is right, because step 1 supplies the missing fact; one sentence about company must be added. F1's steps 1 to 6 are right. Paper only.

## The bare claim
**Counterexample in pure group theory** (I know no world for it). Let the relative turns form one circle: angle 2t in a plane P, angle t in a plane Q. At t=π it is V: 1 on P, −1 on Q. Every w in P is quiet at the end, none is on the way, and there is no other way.
**What suffices:** V fixes exactly *one line*. Then the torus proof works.

## A's repair, line by line
- **Correcting by U_t⁻¹: right.** A helper in a makes U_t and returns unlinked. In company the path's contacts must act beside linked cells as alone: assumption 4 of the final theorem should say so (in Lean, a `Coherent` path).
- **Compact group: right.** The corrected path lies in it, so g is in its connected part.
- **g lies in a torus: right** for pair laws, which form a compact Lie group. *Company:* laws together with their action on all larger groups form an infinite product, where a path along a torus isn't automatic. *Remedy:* treat groups of up to N cells at a time. This is a Lie group for each N. The connected groups of one-cell laws shrink with N, so they stop changing; by compactness their elements are laws in every company.
- **Torus to torus: right.** With the control in a', g↦X is a homomorphism on this group. The image of a torus is a torus in G₀ that contains V, so all X_t commute with V.
- **Parity: right, but say it more simply.** V lies in G₀, so its determinant is 1, and m minus its fixed dimension is even. One line gives m odd. So the torus fixes a line; V fixes it too, so it is ww'.
- **One line is really used.** Step 1 gives it from the end of the path alone: no circle.
- **H in G₀: right.**

## F1's steps
1. **Right.** Four sharp quiet states give one B for all quiet states. The mean of r, Vr, V²r, … is quiet, and there the cell must lose n. (Vr is again a perfect start: undo V, then read.)
2. **Right with the repair.** The mean lies strictly between w and w', so 0<λ<1.
3. **Right.** A maximal torus through H fixes exactly H's line; one through V exactly V's. Every block of odd dimension holds a fixed line, so there is one such block, and it holds both lines. They differ, so its dimension is at least 3.
4. **Right.** Products of H and its copies turn only the plane of a and ga. Limits give the turn from a towards every tangent of the orbit of a. So the orbit contains a great sphere of its own dimension, hence is one. It spans W₁, so all turns of W₁ follow, with the other blocks at rest.
5. **Right.** Relative turns form a group that one-cell laws carry to itself. V keeps W₁ and is neither 1 nor −1 on it, so some commutator with a turn of W₁ isn't 1. SO(k), k odd, has no normal subgroup but 1 and itself.
6. **Right.** Use A's plane through aa'. *Add:* a'=−a, because a half turn in W₁ puts −a on the boundary of K. The new contact is undoable, keeps e, and is read perfectly by e. Step 1 gives m−2≤1.

**So the theorem stands.**

**Consistency.** For w=a my round-6 exchange argument gives a circular profile of height against radius, as in F1's shared-axis world. I didn't check that world itself.

## Objections
Everything needs exact undoing and quietness.
