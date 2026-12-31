# D2: Theorem X read a second time, and what composition alone can select

*Research draft, nothing adopted. One AI reader. Theorem X is by XR; the shorter proof, section 3 and section 4 are mine and have no second reader except Lean where marked.* Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]. U universal, T typical, C construction, O open.

## 1. Answer
1. **Theorem X and Lemma Q are correct** [Lean for the finite-dimensional core, U]. I found no false step. I found a shorter proof without tori or the circle/SU(2) case, and a stronger Lemma Q.
2. **Composition alone replaces nothing** [C, refuted]. Two ordinary worlds meet every composition demand I could state, fail condition (1), and aren't complex n-level cells: *real three-level cells* and *twin bits* (section 3).
3. **What composition does add** [proof, U]. If there are several kinds of quantum bit, one gradual undoable contact between two kinds is enough to join them into one quantum theory.
4. **Alternatives must cancel** once a certain "yes" can be led gradually and undoably to a certain "no" [Lean, U]. So cancelling needn't be a separate quantum input. It is paid for with "gradual", "undoable" and "one state for each certain answer".
5. **OI:** a definite state for every part neither implies nor contradicts (1). XR's corollary on classical worlds needs one more assumption (section 5).

**Stated before computing.** *Smallest example:* three-level cells. *Smallest counterexample looked for:* cells with more than one kind of inner bit, real cells, hidden pair numbers. *Stopping rule:* verdict on X, then one decided variant. The rule has fired.

## 2. Verdict on Theorem X
**Lemma Q⁺** [Lean `no_quiet_plane`, U]. *Let an undoable contact keep the recorder beside a sharp cell state b, and turn it by X beside another sharp state b′. If X ≠ 1, the states fixed by X form at most a line.* XR had this for half turns only.
- XR's second half works for every X: write the centre as a mixture of any sharp r and the opposite end of its line. Four sharp points are the ends of two lines through the centre, so their existence isn't an open step.

**Short proof of three numbers** [Lean `three_numbers`, U]. X_t: the turns made by the contact, X_t w = w.
- *At least three:* X_t is reached from 1, isn't 1 for some t, and fixes w.
- *Half turn:* let the smallest turning angle grow from 0. At angle π/2^k a power of X_t has a fixed plane, so it is 1. Half that power is a half turn J about the axis of w.
- *The axis moves:* read the other way, w and its opposite w′ turn the cell by B_t and B′_t, which keep b and b′. If B_t = B′_t, the centre leaves the cell only turned, and then X_t = 1. So Y_t = B′_t⁻¹B_t ≠ 1 at some t, and it can't fix w, by Q⁺ with the roles exchanged. This is the only place where w ≠ b, b′ is used.
- *At most three:* J and Y J Y⁻¹ are both turns made by contacts. Their product isn't 1 and fixes m−2 directions. By Q⁺, m−2 ≤ 1. ∎

**A ball, and all turns** [Lean `ball`, U]. K is a ball; one-cell laws take every sharp state to every other; for every sharp s, contacts that leave b and b′ alone keep s and take any direction at right angles to s into any other. So every turn is made by such a contact (last step on paper: the turns come from a path, so none is a mirror).

| Point attacked | Finding |
|---|---|
| N compact and normal | right; compactness isn't needed any more |
| turns are laws beside every group | right, but this is F3: a contact with a fresh sharp cell acts as a one-cell law. It is a named input |
| torus count, SO(3), circle and SU(2) | right. "Turns near 1" must be read as "near 1 but not 1", which the path provides |
| quiet state w′ | right: X_t fixes the whole line |
| exchange of roles | right; needs like cells, because w and b must lie in the same body |
| four sharp points | right |
| #2087 steps 8 to 11 | they apply. b and b′ are opposite, by Q⁺ for Y. "Keeps the chance of e" is known at first only for separately prepared pairs; step 9 needs only that. (2) is used there |

**Quiet can mean less:** w only has to end in the same state beside b and b′. It needn't stay at rest.
**Named inputs of the Lean theorem:** convex compact K with inner centre; a set P of pair states in finitely many numbers, hidden pair numbers allowed; products faithful in both factors; (1) for both cells; laws of a cell are rigid turns about the centre (on paper: limits of undoable laws are bounded, so an average scalar product exists); F3 as above. Boundary states being extreme is proved, not assumed. On paper only: that these inputs hold in the frame, b′ = −b, steps 8 to 11 for groups.
The hypotheses aren't empty: quantum bits have such a contact [numerical control, not in Lean].

## 3. Does composition replace condition (1)?
**What (1) consists of** [proof, U]. In the frame, (1) is the same as two statements together:
- **(E)** the cell is elementary: *every boundary state is complete* (no mixture);
- **(H)** a cell in a complete state has no hidden link.

*Reason.* (1) gives (E) by step 1 of #2087, and (H) is a part of it. The reverse is immediate.
**The information wording is empty.** "If a part's own state can't be refined, no outside record improves predictions about it" holds in *every* world of the frame: after any outside answer the part is in a possible state, these average to the complete state, so all are equal to it. It gives neither (E) nor (H).

**Composition demands tested:** many like cells; any grouping; two cells may be treated as one; laws act alike in company; undoable gradual contacts with a quiet third state, for *every* two complete states with opposite certain answers; records agree and their order doesn't matter; one-cell laws connect all complete states; (H).

| World | Demands | (E) | Outcome |
|---|---|---|---|
| **Real three-level cells** | all met | no | real, with hidden pair numbers (45 against 36); not complex [numerical, exact count] |
| **Twin bits**: a cell is a pair (q, d) of quantum bits; states are mixtures of (state of all q) × (state of all d) | all met | no | separate readings find everything; a cell has 6 motions instead of 15; not an n-level cell [proof, numerical] |
| Complex three-level cells | all met | no | quantum, but not bits |
| Fermion cells, two modes each | contacts exist, since even operators of different cells commute; cells with even and odd parity aren't connected | no | quantum with a selection rule [proof sketch] |
| Quantum bit with an inert box | one gradual contact only | no | S = 4 without signals, though every observer may read the box [exact] |
| Hidden hand | all but (H) | yes | not quantum bits; from #2087 [reading] |
| Quaternionic bits (five numbers) | – | yes | excluded by Theorem X |
| Quaternionic larger cells | not decided | no | O |

**Verdict:** *refuted.* Undoable gradual composition doesn't give (1), complex numbers, or n-level cells. The same reason blocks every other derivation of (1): complex three-level cells obey no-influence, undoing, agreement and records, so nothing that holds for them can imply (E). (E) is a statement about *which* carriers exist: smallest ones, never half known.
**Real against complex.** Real two-level cells can't make the quiet gradual contact by themselves; real three-level cells can. So the difference shows only for *elementary* carriers acting without help. This agrees with P1A's result on helpers.
**Contact for one question or for all.** With one question an inert box survives and S = 4 is open to every observer. With every pair of opposite complete states the box should fall: its four corners obey s₀₀+s₁₁ = s₀₁+s₁₀, so if all four stay put, x can't steer a recorder [proof]. That they must stay put is P1B's corner argument, given for finite carriers; for a box beside a bit I haven't checked it.

**One contact joins kinds** [proof, uses #2087]. *Let each kind of cell be quantum bits by Theorem X, with (1) and F3 in mixed groups. If one gradual undoable contact leaves two sharp states of kind q alone and turns a recorder of kind d differently, the mixed groups are quantum bits too.*
*Proof.* The recorder's turns form a connected normal part of SO(3), not trivial, so all of SO(3). A quiet start isn't needed. Steps 9 to 11 of #2087 then apply. If the contact has the mirrored sign, mirror all cells of kind d. ∎ Check: two q and one d have 18 motions without such a contact and all 63 with it.
Twin bits lack exactly this. Seen as *two* kinds, they even satisfy (1). So "like cells" in #2087 carries a physical claim: one kind of matter, or contact between all kinds.

## 4. Histories
**Lemma** [Lean `cancel`, U]. *Let a be a state, let a′ be the only state with a certain "no", let undoable laws lead to a certain "no", and let the answer be open half-way. If a record half-way leaves the cell in a or a′, the chance at the end with the record differs from the chance without it.*
*Reason.* If chances simply added, both a and a′ would have to end in a′. Then the law couldn't be undone.
- Not used: amplitudes, two numbers per history, a scalar product, local tomography. The lemma holds for balls with any number m ≥ 2 as well, so it gives cancelling but not complex numbers.
- Classical mechanics escapes: the chance of a sharp answer jumps there, so no half-way state has an open answer. A classical bit that changes gradually by noise escapes because noise can't be undone.
- "Exactly two numbers per history" and the square rule remain results of Theorem X with #2087, not of consistency. Products for independent parts are F1. I found no reason from histories alone.

## 5. Consequence for OI
- Main says that friend, Wigner and the system "all have definite configurations" which nobody can reach. That concerns the total state. (1) concerns what observers can prepare. A definite part is trivially linked to nothing as a point of the total state; this says nothing about (E) or (H).
- **(H) is demanding for OI.** A one-to-one law never loses a cell's past. (H) says that no procedure inside ever meets it again. OI gives no reason for this.
- **Correction to XR, section 4.** "No classical world with finitely many accessible numbers" needs that the complete states can be *prepared*. Counterexample to the wording without it [numerical, C]: a cell with a direction and a hidden number λ, evenly spread (after Bell, memory). Every answer is definite and drives the recorder, means change gradually, and the cell shows three numbers. Each single answer jumps, only the mean is gradual. In OI hidden digits are just what nobody can prepare. So XR's argument doesn't refute OI.
- **What does bite is Bell.** The conclusion of Theorem X includes S = 2√2. If each part's own state fixes its answers, questions are free and nothing far away matters, then S ≤ 2. So in an OI world with these contacts a part's own state can't fix its answers alone. Main and Substratum already accept this: they adopt dependence on the distant setting, without usable signals.
- With finitely many total states, undoable steps are permutations; exact gradual contacts don't exist, only approximate ones. Main 3.4 also shows that no fixed finite whole gives a quantum bit exactly.

## 6. Assumptions
| Assumption | Standing |
|---|---|
| mixtures; no usable influence between parts | derived from ignorance / motivated by experiment |
| finitely many accessible numbers; gradual; undoable for the bare pair | extra; OI undoes only the whole |
| F3; like cells or contact between kinds | extra; motivated by "one kind of matter" |
| (E) elementary carriers exist | extra; motivated as "smallest carriers"; not derivable from anything three-level cells obey |
| (H) no hidden memory | extra |
| quiet third state | extra; excludes real bits |
| quantum in disguise | none alone; together equivalent to the conclusion (XR) |

**Strongest objection.** My two main counterexamples live inside quantum theory: real three-level cells and twin bits are quantum mechanics with fewer laws. They refute "composition selects complex n-level cells", not "composition selects *quantum-compatible* physics". For the weaker aim I have only the box world, and that has a contact for one question. **Open:** a world with contacts for *every* question that breaks quantum bounds.

## 7. What changes for the central question
- Composition works as a *spreading* principle: once elementary carriers are quantum bits, one contact per kind makes everything it reaches quantum. It doesn't start the process.
- An added sector can remain readable and non-quantum, but only if no gradual undoable contact turns a recorder by its questions. So the box world defeats operational selection, not just uniqueness of the underlying law, unless every question must have such a contact.
- Selection needs a statement about *all* carriers or *all* questions. This agrees with the first stage.

## 8. Recommendation
**Consolidate** Theorem X: second reading done, core in Lean; next a Lean model for quantum bits and an outside literature check. **Stop** deriving (1) from composition, agreement or no-influence. **Redirect** to one question: *do gradual undoable contacts for every question of every carrier force quantum-compatible statistics when (E) is dropped?* Stop at one world above 2√2, or at a proof for one non-elementary cell.

**Files.** `TheoremX.lean`, `Cancel.lean` (Mathlib, no `sorry`, standard axioms). `check.py`: 18 checks, about 1 s, all as expected.
