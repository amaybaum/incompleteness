# E, fourth stage: the six principles seen from observational incompleteness
Setting: one-to-one hidden law, cells = readings of parts, limited and partly random knowledge. Toy cell: hidden (x,z), 4 states; questions X=x, Z=z, Y=x+z; an observer knows at most one. Contact x2+=x1, z1+=z2 and its turned versions.

## a. Toy bits against the list (computation, exact, check4.py; all 60 pure pairs, 1080 pure triples)
| principle | toy bits | follows from the setting alone? |
|---|---|---|
| 1 exact questions | for the 6 sharp states and 3 axes: yes. **For every boundary state: no.** Body = octahedron; a question certain at an edge's middle is certain on the whole edge (proof) | no; possible for a single cell in an infinite world (Kochen-Specker sphere: hidden direction, reading b.l>0, chance (1+a.b)/2; known) |
| 2 undoable record, perfect / none | yes, for all three questions; off leaves the cell alone; reversed start gives the half turn | undoing yes, if the inverse law can be run; the rest no |
| 3 sharp cell linked to nothing | yes, 0 exceptions | no: x2+=z1 without the kick back on x1 is one-to-one and links a cell with known x1 |
| 4 nothing covert | yes: only the identity does nothing | no: cell (x,z,w), S_X: z+1, w+x; S_Z: x+1. S_X S_Z S_X S_Z does nothing visible but always flips w, and a contact x2+=w, made before and after, shows it |
| 5 a pair stays a pair | yes, given any result on the third cell: 0 exceptions | no (it's a premise about laws and knowledge) |
| 6 halving | yes: 2 one-to-one square roots for each half turn | no: allow only half turns as one-cell laws |
**So the toy world meets 2-6 exactly and fails only 1, in the words "every boundary state".** Reading 1 as "every sharp state" makes the list true in a local, classical, one-to-one world with S <= 2. That word carries the non-classical content.
A finer difference (computation; Lean E5 for the first axis): every toy root of a half turn swaps the two answers of its own question; none keeps them. Quantum quarter turns keep them. Reason: Y=XZ holds hidden state by hidden state. The linked pair has <XX><ZZ><YY> = +1, quantum bits -1. Quantum bits restricted to three axes also meet the finite version of 1-6, so this version has at least two models and doesn't fix that sign.

## b. What separates them
**Theorem (proof).** A cell has n hidden states. Each half turn S_a acts on them as a fixed table of chances (one-to-one laws, also with fresh random partners, are included), and the visible state is a linear function of the hidden distribution. If S_a S_b turns by 2pi k/N (lowest terms), then n >= N. No irrational angle is possible for any finite n.
Proof. T = T_a T_b is a stochastic n x n matrix. The visible turn is T on an invariant subspace, divided by an invariant subspace (what looks alike stays alike). So exp(2pi i k/N) is an eigenvalue of T. Eigenvalues of size 1 of a stochastic matrix are roots of unity whose order divides the period of a recurrent class, at most n. QED (matrix fact standard)
Corollary (proof, uses Burnside and the list of finite rotation groups). For three parameters and finite n the half turns generate a finite group. So the recordable axes lie among the twofold axes of a dihedral group, of the cube (9) or of the icosahedron (15). A finite world can't meet principle 1 for a ball. It can imitate it: with N <= n the angle error per step can be of order 1/n^2, so about n^2 steps are needed to notice (argument).
Fixed table, fresh partners and finite n are used. An infinite world with conserved measure escapes: the sphere above turns by any angle.
**Is the irrational angle the only step?** For the wording of the list, yes. For a hidden explanation, no: the full list gives three complex quantum bits, hence S=2sqrt2. A world whose cells carry their own hidden states, with contacts acting only on the cells touched and free settings, has S<=2, finite or infinite (Bell). **So no such local hidden world, however large, meets all six.** (Proof, given the list's theorem.) The infinite sphere cell must fail as soon as contacts are added; which principle fails first: open.

## c. Shortest honest list of what OI would still have to supply
1. **Unlimited sharp questions**: two recordable questions at an irrational angle, so no finite number of hidden states per cell.
2. **Kick back**: every record disturbs just enough that a sharp cell stays unlinked, also given results elsewhere (3 and 5). One-to-one laws alone don't do this; in toy bits it's the rule that laws preserve the knowledge limit.
3. **No unread carrier** that contacts can feel (4).
4. **A half turn has a root** (6), or another reason for an odd number of parameters.
5. **Giving up cell-by-cell hidden states with purely local contacts**, or free settings. This is forced by Bell, not optional. It must also explain why no signal results.
6. The frame: affine chances, fresh like partners, pure start states, finite accessible dimension.
In toy bits, limited knowledge together with laws that preserve the limit gives principles 2-6. That rule is put in by hand; being inside doesn't enforce it here. Neither it nor being inside gives items 1 and 5 of this list.
Known from memory: toy bits (Spekkens), sphere model (Kochen, Specker), Bell. The bound n >= N in this form: don't know; related results on hidden-state counts exist.
