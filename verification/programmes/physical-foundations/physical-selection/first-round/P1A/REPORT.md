# P1A: what the strongest reconstruction assumes, and one mechanism for three of its conditions

*First stage: baseline and breadth-first search. Research draft, nothing adopted. One AI investigator, no second reader yet.* Tags: [Lean] [proof] [finite] [numerical] [reading]. U universal, C construction, O open. "Memory" = cited from memory.

## 0. Findings
1. **One mechanism can replace three conditions** [proof, U in the stated frame; not yet checked by anyone else]. Reciprocity says: *two cells can be coupled so that each is turned about its own question, at a rate set by the other's answer.* With "a fully known cell has no memory" and one exact question it gives n quantum bits. The record, its undoing, its gradual growth, the quiet start and the connection of states all follow.
2. **Classical mechanics obeys reciprocity too** [proof: product rule; checked on exact polynomials]. What separates it from quantum bits is only that a cell has finitely many numbers. So reciprocity isn't quantum structure in disguise, and by itself it selects nothing.
3. **The present list is fragile at "gradual"** [Lean for the recorder part, C]. If a record may grow with the help of one further cell that comes back unchanged, *real* quantum theory passes all five conditions. Real contacts usually have such go-betweens.
4. **Demands on what an observer achieves can't select quantum physics** [proof, U]. A classical world meets every demand about finite sequences of choices and answers in one place. This follows from OI's own result (Main 3.4).

## 1. Baseline
**Strongest chain:** #2087, folder `reconstruction/combined-origin-2086` (`PROOF.md`, `LEAN.md`; Lean `n_bits_of_five` in `CellsFive`). The older six-principle form is superseded.
- *Frame:* like cells; finitely many numbers; parts prepared and read separately; no influence between parts; a law acts the same whatever else is present (F3).
- *Five conditions:* (1) a fully known cell is linked to nothing; (2) one exact question; (3) one perfect record that can be undone; (4) it grows gradually; (5) one start records nothing.
- *Conclusion:* states of n cells = density matrices of n quantum bits, with the trace rule for cell-by-cell readings. Lean for at most three numbers per cell, paper beyond.
- *Not in the conclusion:* which joint readings and which laws exist, time evolution, measurement as an event, three-level systems.

**Later work doesn't remove a condition.** #2089 and #2093 study updates and errors *inside* quantum theory; they need extra survival tests for the state after a measurement. #2117 forces one qubit from two exact tilted turns, which are assumed. #2122: four rows of a contact leave two contact rules, but local tomography is in its frame. #2135: the ceiling 2.83 needs a joint comparison, whose reason is open.

**Exhausted, not to be repeated:** hidden local parts (Lean: impossible); additive laws (Bell value at most 2 or at least 3); size of the apparatus as a reason for undoing; persistent resolution; "capacity n bits" as a full reason for (1); hidden stores under OI's linear law (#2111); two exclusive questions from OI's two laws (#2123).

## 2. Every essential assumption
Classes: **D** derived from OI, **K** consequence of others, **M** independently motivated, **S** needed for sustained observation, **X** experimental input, **E** extra, **Q** imports quantum structure. File names are those of `combined-origin-2086` unless marked.

| Assumption | Class | Weakest sufficient form known | What survives one step weaker |
|---|---|---|---|
| Mixtures, linear chances | D, if chance = ignorance (`MAP` B) | – | – |
| Like cells | E, M | cell and recorder alike | word (5) loses its meaning |
| Finitely many numbers | E (**not** a finite list of states) | see section 5 | classical mechanics |
| No usable influence between parts | X, E (H-Bell clause) | on average only | signalling tables |
| F3, laws act alike in company | E; holds for local laws | needed in steps 2, 9, 11 | none known that breaks only this |
| (1) no memory | E | all *boundary* states, hidden links too | three-level cells (only complete states); hidden hand (visible links only) |
| (2) sharp question | E, idealised; S only approximately | one | noisy quantum bits: the question is never certain |
| (3) perfect record | S (approx.) | one contact, one start | boxworld: no undoable contact joins its cells (memory) |
| (3) undoing of the visible pair | E. OI undoes only the whole | the rest ends in one state, or wear-free use | balls with m ≥ 4 numbers [Lean, #2087] |
| (4) gradual | E, M | small steps **of the bare pair** | bare jumps: real bits. With a helper: real bits again (section 4) |
| (5) quiet start | E; K under reciprocity | quiet at the end, differs from the two answers | real bits; shared-axis cells with 5, 7, … numbers |
| Blank material | S, E | one ready state per record; (1) says all blanks are equal for ever | classical bits satisfy it as well |
| Independent preparation | E (F1) | products exist | with independent hidden states the whole contains the amplitudes (`WHOLE`) |
| Local tomography, nonclassical links | K [Lean] | follow from (1), (3) to (5), F3 | real quantum theory |

**Toy theories against the five** [reading and small checks]. "–" = not asked.

| World | (1) | (2) | (3) | (4) | (5) | Reciprocity, motion not zero |
|---|---|---|---|---|---|---|
| Classical bits | yes | yes | yes | **no** | – | **no** |
| Real quantum bits | yes | yes | yes | yes, for a half turn that isn't the flip | **no** if the pair is bare; **yes with a helper** | **no** (two numbers) |
| Quantum bits | yes | yes | yes | yes | yes | yes |
| Three-level quantum cells | **no** | yes | yes | yes | yes | yes |
| Spekkens' toy cells | complete states only | yes | yes | **no** | yes | **no** (jumps only) |
| Boxworld | complete states only | yes | **no** | **no** | – | **no** |
| Fermion modes, one per cell | yes | yes | **no**: the flip changes the parity | – | – | **no** |
| Ball cells, m ≠ 3 (m = 5: quaternionic bit) | with products | yes | **no** | – | – | **no** (theorem) |
| Classical point mechanics (infinitely many numbers) | yes | yes | yes | yes | yes | yes |

## 3. Reciprocity
**Statement (R).** Let A be the span of the readings of a cell, u the constant. There is a linear map f → M_f with M_f f = 0 and M_f u = 0, not identically zero. For readings f of a cell and h of a recorder there is a continuous one-parameter group of undoable laws of the pair (beside every group) whose rates satisfy
> recorder: (u⊗k)' = f⊗M_h k  cell: (f'⊗u)' = M_f f'⊗h.

In words: the recorder turns about h at the rate f; the cell turns about f at the rate h. What is read acts back.

**Theorem.** *Frame + (1) + (2) + (R) ⇒ cells have three numbers and form a ball, (3), (4) and (5) hold, and so n cells are n quantum bits.*

*Proof.* As in `PROOF.md` step 1, (1) makes every boundary state extreme; so each non-constant f is largest at one state only.
- **a. Antisymmetry.** M_f g = −M_g f, since M_{f+g}(f+g) = 0 [Lean `polar`].
- **b. Fixed centre.** With the recorder at rest in the maximum of h (add a constant if its value is 0) the cell moves by e^{tM_f}; so these motions keep K. Their closure is compact. Take its fixed centre o and scalar product; on A₀ (readings with value 0 at o) every M_f is skew.
- **c. Only f stays fixed under M_f.** Suppose M_f g = 0 with f, g, u independent. For p in the plane of f and g, (p⊗u)' = M_f p⊗h = 0. Let b_p be the one state where p is largest. In the contact its p-value stays largest, so the cell stays in b_p, and by (1) the pair stays b_p⊗y(t), where y turns by e^{t f(b_p) M_h}. Going from f to −f the value f(b_p) takes a whole interval. Choose m+2 states with different values f(b_i). Finitely many numbers force a relation Σcᵢbᵢ = 0. The contact turns it into Σcᵢbᵢ⊗yᵢ(t) = 0. Read an eigenreading of M_h (h with M_h ≠ 0): Σcᵢe^{iμf(bᵢ)t}bᵢ = 0 for all t. Different rates force every cᵢbᵢ = 0 [Lean `rates`]. Contradiction. The same argument with M_f = 0 shows M_f ≠ 0 for every non-constant f.
- **d. More than two numbers.** m = 1 and m = 2 leave no room for such a motion [Lean `two_numbers`].
- **e. A ball.** The directions in which a boundary state v can be moved are M_f v = −M_v f. By c they fill everything at right angles to v. So the orbit of v is open and closed in its sphere, hence the whole sphere.
- **f. The record.** Turn the units so that e = ½(1+z) is the question; a, a' are opposite. Use f = z and any h not along z. The recorder turns oppositely for a and a'. Start at right angles to h, in a plane that M_h turns: a quarter turn each way gives opposite states, a perfect record. It keeps e (M_z z = 0), grows from nothing, can be undone, and the end of the h-axis stays quiet.
- **g.** Now (1) to (5) hold; the known theorem gives m = 3 (its steps 1 to 7, paper only) and n quantum bits. (Without it, seven numbers would pass a to e: octonions.) ∎

Quantum bits meet (R) with the generator f⊗h [numerical check, simple algebra].
**What changed.** Three conditions about one apparatus become one statement about contacts between equal bodies. It isn't logically weaker: it asks for a contact for every question, the five ask for one contact. Local tomography, entanglement, roundness and three numbers remain conclusions.

**Two worlds for (R).** Quantum bits and classical point mechanics (energy f·h). Smallest physical difference: *in classical mechanics different mixtures of complete states can always be told apart*. In step c exactly this is used. A classical spin read only through x, y, z has the same three numbers at first, but one contact tells its mixtures apart [numerical]. So "I can read only three numbers directly" isn't enough. It must stay true after all contacts.

**OI's place.** OI's linear law has the contact in jumps (p shifts by v, u by x) for sums of digits only, on cells with a finite list of states. So it lacks gradual motion, and it lacks (R) for questions that aren't sums. The records already show why this is hard with definite digits: keeping "half-known" forces additive laws (#2087 result 6; #2111). Three worlds share reciprocity: jumps and finite lists (toy theories), gradual and infinitely many numbers (classical mechanics), gradual and finitely many (quantum).

**Strongest objections.** (i) (R) puts questions and motions in linear correspondence. That is close to known principles: energy as an observable (Barnum, Müller, Ududec), dynamical correspondence (Alfsen, Shultz), Grgin and Petersen, Kapustin (memory). #1217 already listed the first as a candidate, unscored. Novelty is doubtful. (ii) Condition (1) and F3 stay. (iii) Nothing in OI supplies gradual time. (iv) (R) is exact; no error version. (v) Known theorems may give more with less.

## 4. Breadth-first search
| # | Question | Decisive test, done now | Result |
|---|---|---|---|
| A | Does **reciprocity** replace (3) to (5)? | proof above | yes, conditional [proof] |
| B | May a record grow with a **helper**? | explicit path: recorder even → nothing; odd → helper turns by t; at t = π the recorder is flipped, the helper is back | real quantum bits pass (1) to (5) [Lean `B_undo`, `B_end`, `B_quiet`; finite]. Without helper the flip has determinant −1 [Lean `bare`]. The case for complex numbers rests on the word "bare" |
| C | Do **reversible recording and reusable blanks** suffice? | classical bits with controlled flips | **killed.** They record, undo and reuse for ever. "The blank works again" is weaker than "nobody can ever tell it from a new one", and only the second is (1) |
| D | **Common symmetry** of all material | symmetric starts and laws | keeps a restriction, can't create it (#2087 result 2). Real quantum theory is itself the complex one under such a symmetry, so a symmetry may *remove* features |
| E | Agents from the **same matter** | is the reaction forced? | for definite digits copying without reaction exists, so no. As a premise it *is* (R) |
| F | **Small couplings** give continuity | finite cells | fails for finite lists of states: undoable laws are permutations and move some state fully. Any two of {finite cell, gradual, undoable} have classical examples (noise; controlled flip; a pointer on a line). All three exclude classical cells (Hardy, memory) |
| G | **Agreement between observers** and schedules | classical bits | killed as a selector: classical records always agree |
| H | **Histories** (Goyal, Knuth, Skilling) | give numbers ≥ 0 | ordinary chances already obey the series and parallel rules. Quantum in disguise: alternatives can *cancel*; exactly two real numbers per history; no record between = add before squaring. Independent systems ask for commuting products, which removes quaternions [proof sketch] |
| I | Can any **achievement** of observers select? | Main 3.4, finite realization and gluing | **no** [proof]: let the hidden part keep the whole history and fair numbers. Then all chances of a finite adaptive experiment in one place are matched. Selection needs separated parts, limited resources, or a "nobody ever" |
| J | Can reciprocity also give **(1)**? | hidden hand, the known counterexample to weaker forms of (1) | the two reactions get opposite signs when hands differ, so that world *fails* (R) [finite]. Three-level cells meet (R). Suggests: (R) for groups ⇒ quantum cells of some size, with (1) for complete states as a conclusion. **O** |

For J: (i) If group readings are products and there is no symmetric triple form, the pair algebra closes only for su(2); so(4), so(5), so(6) fail [proof for the condition, numerical]. (ii) Cells whose best states are noisy can't be closed under all undoable laws of three cells: 3/4 grows to 27/32 [exact]. This would force complete states.

## 5. Beyond finitely many numbers: what breaks
- **"Boundary" becomes empty.** With infinitely many numbers every state lies on the boundary. (1) must speak of complete states.
- **Compactness fails.** Steps with limits, tori and scalar product need finite cells. Motions may have no bounded rate, perfect records may need endless time.
- **The relation Σcᵢbᵢ = 0 is no longer free.** Classical mechanics escapes exactly here. A size-free substitute for step c: *some finite set of complete states with different values of f has two mixtures that nobody can ever tell apart.*
- **Exact complete states may not exist.** In relativistic quantum field theory local regions have none (type III algebras, memory). So (1) can at best be approximate for real regions; cells are then chosen degrees of freedom.
- **Any number of cells is no problem** as long as each question touches finitely many.

## 6. Ranking and depth proposals
Order by importance and power: J, B, A (write out and attack), I, then the rest. C, D, G and H can stop.

**Depth 1. Does reciprocity explain why a fully known cell has no memory?**
- *Proposition:* frame without (1), finitely many numbers, (R) for every group size, for all its readings, with equal motions acting alike. Then cells are n-level complex quantum systems, and complete states are linked to nothing.
- *Smallest example:* three-level cells, pair algebra with 80 dimensions. *Smallest counterexample looked for:* a pair of bits with one extra number that no single reading shows, or a cell with su(3) motions but another body of states.
- *First* with local tomography assumed, *then* without. If it is needed, the gain is only a trade.
- *Stop* at an explicit world with (R) that breaks (1), or after the case of one hidden pair number is decided. A "yes" removes the one condition about the world that has no reason so far.

**Depth 2. Which worlds allow gradual records with helpers?**
- *Proposition:* (1), (2), (3), (5) and gradual growth with a returned helper leave exactly real and complex quantum bits.
- *Smallest example:* section 4 B. *Counterexample looked for:* cells with four or more numbers, or toy cells with a helper.
- *Stop* when m ≥ 4 is excluded or a world is found. *Why:* it says which physical fact decides real against complex: whether two bodies can do it alone.

**Before either:** an independent reader should attack section 3, step c first.

## 7. Questions for the literature
1. Is the theorem of section 3 contained in Barnum, Müller, Ududec (1403.4147), Alfsen and Shultz (dynamical correspondence), or later work on "energy observability" without their third postulate?
2. Kapustin (1303.6917) and Grgin and Petersen (1976): do they assume local tomography, and do they obtain purity or no-memory statements?
3. Is it known that real quantum theory gets gradual controlled flips from one returned real helper? (Related: simulation of complex by real quantum theory with one extra bit.)
4. Has "different preparations nobody can tell apart" been named as the exact divide between classical and quantum Hamiltonian contacts?
5. Reversible contacts in boxworld (Gross, Müller, Colbeck, Dahlsten 2010) and in ball theories: exact statements.
6. Reconstructions for type III algebras or without exact complete states?

## 8. Files
`check.py` (20 checks, about 1 s, numpy). `Reciprocal.lean` (Mathlib, standard axioms): steps a, d and the algebra of c; the helper's action on recorder and helper. On paper: the passage from contacts to these statements, steps b, e, f, and the use of #2087's theorem, which is in Lean only for at most three numbers.
