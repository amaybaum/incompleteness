# Second critic: the shared-axis worlds
28 December 2026. A proof, plus an exact program (`k2c.py`).

**Verdict: the worlds exist as claimed, for m = 5, 7, 9, … The quiet start other than a, a′ can't simply be dropped. Section 3 is right about faces but doesn't give (1b) for the cell that is recorded.**

## The world, from scratch
For v in C^k with ‖v‖=1 let J_v send 1, Z, X, Y to the unit, the axis, v, iv. States of n cells: the convex hull, over all v₁…v_n, of J_{v₁}⊗…⊗J_{v_n} applied to all states of n quantum bits.

| Question | Answer |
|---|---|
| Well defined | Yes. A phase of v only turns the bit about its axis. The lines form a compact set, so the hull is closed |
| One linear map | Yes. It uses only the axis and "times i", never v. Exact on 40 random pairs, 6 triples; the control ("times −i" on one coordinate) never agrees |
| Closed, undoable when linked | Yes: on each choice of lines a unitary law on two of n bits; −θ undoes it |
| Readings | On each choice, a reading becomes an ordinary quantum one. So joint chances are ≥ 0 |
| Rest after a result | A quantum state on the same lines |
| Products, relabelling, local tomography, two rules | Yes, by construction |
| Strictly convex | Yes, if ‖·‖ is. The fourth-power norm gives no ellipsoid |
| Boundary states unlinked | Yes, in every group. If the marginal is a boundary state z, strict convexity gives z in every part of the mixture. There it is a pure quantum bit, hence a factor |
| Record | Gradual from θ=0. At θ=π/2 a start r on the equator goes to ir or −ir; the supporting question at ir separates them with certainty |
| Quiet from a | Yes, for all θ |

The author's numerical control shows no defect: with a forbidden law, conditional states reach size 11.2 instead of 1, as they should. Write "the control breaks the limit, as it must".

## They satisfy more than claimed
- *Exact questions for every boundary state*: the supporting question at z is certain only at z and −z.
- *Three balanced questions*: a, v, iv.
- *A strong link*: two correlations of size 1, where separate cells give a sum of at most 1.

So the main theorem's conditions all hold except a record for **every** sharp question: one undoable record isn't enough there.

## Is the condition needed?
**Yes, in this sense:** without it the theorem of section 1 is false, even with these extras. It isn't the only cure: records for every sharp question, or undoable laws that connect all sharp states, also exclude these worlds. Not checked: section 1's proof; the sketch "in general for w=a".

## Section 3
**Right** as a statement about faces; so is (1) = (1a)+(1b).

**Missing:**
1. *The record can get lost.* It survives only if a **and** a′ lie in the kept face. In the toy cell (octahedron) no proper face contains two opposite corners. So (1b) is obtained for *some* sub-cell, not for the recorded one. Three-level systems work because a and a′ share a quantum-bit face.
2. The supporting questions must be allowed readings.
3. The result depends on the chosen faces, and all cells must be cut alike.

**Shared-axis cells have no faces to cut**, so "smallest cell" in this sense doesn't exclude them. The quantum bits inside are *sections*: no certain answer selects one.
