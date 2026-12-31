# K1, first verdict: the three remarks of the plan
| | Verdict | Layer | Label |
|---|---|---|---|
| R1 | CONFIRMED, stronger than stated, with a scope sentence | **Lean** (Trees.lean, no sorry, standard axioms) | relation of two lists; no explanation of LT |
| R2 | CONFIRMED WITH CHANGE | paper | reformulation of LT; known |
| R3 | CONFIRMED WITH CHANGE | paper + exact check (nct.py) | counterexamples |

## R1
**Corrected wording.** "In every world with the six principles, joint readings of single cells fix the state of a row of any number of cells. This was already proved inside Round 2 (`local_fixed`, `joint_ext`) and needs no `Regroup`. With `Regroup` it holds for every bracketing. If moreover every system of the world is a group of cells, `Notes` follows. In such a world with `Regroup` the six principles and the three conditions are therefore equivalent."
- Lean, new: `sep_chain` (Principles only), `sep_all` (Principles + Regroup, every bracketing), `notes_of_principles` (adds: every system is a bracketing of cells). The other direction is `Full.six` with `Notes.unlinked`, `Plain.record`, for all worlds. I didn't state the equivalence as one Lean theorem; it is these two put together (a `Record` is a `Plain` record with extra entries).
- Proof: `nothing_hidden` holds for a cell beside ANY R whose own states are fixed by readings of its cells. (a b) p is moved to a (b p); induction on the bracketing.
- **For all systems it is false.** Counterexample: quantum bits and three-level quantum systems, all bracketings, usual product. The cell is the quantum bit. All six principles and `Regroup` hold (contacts extend by "identity on R"). A three-level system has only the trivial reading of single cells, so `Notes` fails. `Notes` contains the clause "the world is made of cells"; the principles don't.
- To change: ASSESSMENT3, "Labels" ("isn't shown") and the sentence "stronger than the one it replaces". LT is stronger than the blank start alone, but the three conditions together aren't stronger than the six principles in worlds of cells.
- Where it comes from: principles 4 and 6. 6 makes the count m odd; then half turns about m axes do nothing to the free cell but reverse every hidden number; 4 forbids that. All of principle 2, d included, is used. So this isn't a reason for LT free of the blank recorder.

## R2
Frame `World`, one pair (s,t). S = "readings of s alone separate the states of s, and those of t the states of t".
- LT(s,t) => S, products span, dim E(st) = dim E(s) dim E(t). Nothing else needed. (If no reading sees x, none sees x*y, so x*y = 0; ignoring t gives x = 0.)
- Products span => LT: needs S. Numbers multiply => products span: needs S for one of the two parts. Numbers multiply => LT: needs S. Without S false: two systems with only the trivial reading, E(st) = E(s) x E(t).
- Proof: with S, E(s) x E(t) -> E(st) -> (readings x readings)* is one-to-one and onto, so E(st) = products + hidden part H. All three say H = 0.
- For cells S follows from principle 1.
- **Groups.** With `Regroup` for brackets: for a given n, "single-cell readings fix n cells" <=> "products of n cells span" <=> "dimension (m+1)^n". It passes from n to fewer cells (multiply by a fixed state), not from pairs to three cells in the frame alone (world F of Round 3, a number shared by three cells; not rechecked by me).
- **Count correctly:** the numbers INCLUDING total probability multiply. m itself doesn't: m = 3 gives 15 for a pair, not 9.
**Corrected wording.** "For cells that meet principle 1, and for each n, these say the same: single-cell readings fix the state of n cells; products span; the numbers, total probability counted, multiply."

## R3
**Real quantum bits.**
- NC holds for all reversible laws, any number of cells (real orthogonal matrix that keeps all product vectors up to sign = +-1), and for all laws with real Kraus matrices (each has all product vectors as eigenvectors, so is a number).
- *Stronger, for the pair:* NC holds for EVERY linear map of the pair body into itself. Proof: products span all but YY, so L(rho) = rho + <YY> D with D traceless. For v in the eigenspace YY = -1 and u at right angles to v: u.D u <= 0. That eigenspace has dimension 2, so every u is at right angles to such a v. Hence D <= 0, trace 0, D = 0.
- Principle 6 fails: the half turn of a disc is a reflection, determinant -1, no square of a linear map. 1 to 5 hold.

**World T (hidden vector n11 of the pair; D = dimension).**
- With free turns, D >= 3: contact, turn of cell 1 about a, contact: returns all products, turns n11 about z. NC fails (own derivation; agrees with K2).
- **Without any free turn, D >= 3: NC still fails** if contacts run in both directions between the two cells. Even runs of contacts one way turn (n10, n11), the other way (n01, n11); a commutator turns n11 alone, by any turn. Exact example: 20 contacts, returns all products, n11 = (1,0,0) goes to (-7/25, -24/25, 0). With one direction only it depends on which contacts are allowed: all R with Rz = a: fails; one shortest turn R for each a: the pair law found this way is trivial.
- **UNEXPECTED: D = 2 with proper turns only (no reflections): NC HOLDS**, for any number of cells, limits included. Proof: a law is n_v -> R_v n_p(v). Returning all products forces p = 1, R_v = +-1 with signs that no number sees (a proper turn of the plane that keeps the line of z is +-1). Contacts with a, b, c, e, f exist there (R = the turn with Rz = a). LT and d fail. With reflections allowed, D = 2 violates NC.
- Principle 6 in the Lean form can't be stated in T (no d). The map "half turn" of the free cell is a square for odd D only.

**Corrected wording.** "Real quantum bits meet NC (for all reversible laws; for a pair, for all laws) and violate principle 6. World T with vectors in 3 or more dimensions violates NC, even by contacts alone if these run both ways, and has no blank start. World T with vectors in a plane and proper turns only meets NC; there only the halving condition fails, as in real quantum bits."

**Consequence for conjecture A.** NC alone doesn't exclude world T. NC and halving together do exclude every T of this family (D even: halving; D odd: NC), but halving must be stated for the free half turn "2D - 1" without the blank start.

## Most serious objection to the plan
Remark 1 doesn't bring a reason nearer: LT follows from principles 4 and 6, and principle 4 is nearly "nothing is hidden". It shows the two lists are the same assumption in two forms.
## Known? (from memory)
R2: standard (local tomography). Real quantum theory not locally tomographic, reflection without square root: known. T and its D = 2 case: not known to me.
Not checked: world F; NC for non-reversible laws of 3 or more real quantum bits without Kraus form.
