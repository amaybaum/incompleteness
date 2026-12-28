# Why single-cell readings may be enough: a theorem about records
Research record, 28 December 2026.

[LEAN STATUS]

## 1. The question
In quantum theory the state of several systems is fixed by readings of the single systems, made side by side and compared. This is called *local tomography*. Most reconstructions of quantum theory assume it. It is what excludes quantum theory with real numbers.

It isn't obvious: a pair could have a property that no comparison of single readings ever shows. We don't answer from first principles why there is none. We show that it follows from a list of assumptions, mainly about *records*. Two of them are facts that experiments can show. The others are idealisations or conventions, or still need a physical reason.

## 2. What is assumed

**Words.** A *cell* is the smallest system. K is its set of states, V the real vector space spanned by K, and m the count of numbers that fix a state: three for a quantum bit, two for a real quantum bit, one for a classical bit. A *direction* is a vector in V with total probability zero. A *sharp* state is a boundary state of K.

### The frame
*Plain:* finitely many numbers fix a state; chance may mix states; cells can be prepared separately and read together; reading one part doesn't disturb the other; all cells are alike, and names, order and brackets don't matter.

*Precise:* the states of each group of cells form a compact convex set in a finite-dimensional real space; readings are linear with values in [0,1]; separate preparation is a bilinear product x⊗y; after a result on one part, the rest is in one of its possible states; the marginal of one part doesn't depend on what is read on the other. Relabelling the cells acts linearly, keeps the states and fits products and readings.

One assumption is easily overlooked: since the product depends only on the states, two preparations that look alike for one cell are alike beside any other cell.

### Exact questions
*Plain:* every sharp state has a yes/no question of its own, with one opposite state, and a cell isn't a classical bit.

*Precise:* for every sharp a there is a reading e_a and a sharp a′ such that e_a(x) = 1 only for x = a and e_a(x) = 0 only for x = a′. The midpoint of a and a′ is the same state c for all a. K is not a segment.

So "at least two numbers" is part of this assumption. It isn't derived from the facts below in the computer proof. (On paper, fact 2 implies it.)

### Unlinked
*Plain:* a sharp cell is linked to nothing.

*Precise:* if the first part of a joint state z is a sharp a, then z = a⊗y for some y.

### Undoable records
*Plain:* for every sharp question some contact of the cell with a second cell, the *recorder*, keeps the chances of the question, writes the answer perfectly from at least one start, and can be undone. The contact affects only its two cells.

*Precise:* for every sharp a there is a linear one-to-one map g of the pair, which carries the set of pair states onto itself, such that
- e_a on the cell has the same chance before and after, for every state of the pair;
- for some sharp r, some reading of the recorder is 1 after g(a⊗r) and 0 after g(a′⊗r);
- g extends to a pair linked with anything else, again one-to-one;
- given any result of single-cell readings on other cells, and also with other linked cells left unread, it acts as it does on the pair alone.

It isn't assumed that some start of the recorder records nothing. We call such a start *blank*. In quantum bits it exists; here it must be proved.

### Fact 1: strong links
*Plain:* one such contact makes a link that no mixture of separate cells can imitate.

*Precise:* for one sharp a, one contact g as above with its perfect start r, and one sharp x, no element of the convex hull of {p⊗q : p, q in K} has the same chances as g(x⊗r) for all pairs of single-cell readings.

### Fact 2: three balanced questions
*Plain:* a cell has three sharp questions, and a certain answer to one leaves the other two near 50:50.

*Precise:* there are sharp a₁, a₂, a₃ with |e_{a_i}(a_j) − 1/2| < 1/4 for all i ≠ j.

### Two rules about hidden differences
*Plain, rule 1:* everything that can be done to a group is made of contacts that can be undone, changes of single cells and fresh cells. *Plain, rule 2:* two states that single-cell readings never tell apart, whatever is done first, count as the same.

*Precise:* let F run through all finite sequences of relabelling, undoable contacts, changes of one cell and adding fresh cells. If F(x) and F(y) agree in all joint single-cell readings for every F, then x = y.

So rule 1 is part of the wording of rule 2.

**An alternative to the two rules: nothing covert.** *Plain:* a sequence of half turns (step 6) that does nothing to a free cell does nothing to a linked one. *Precise:* if a product of these maps is the identity on V, its extension is the identity on every larger system.

## 3. The theorem
> Assume the frame, exact questions, unlinked sharp cells, undoable records, facts 1 and 2, and either the two rules or "nothing covert". Then
> 1. every sharp question has an undoable record with a blank start;
> 2. a cell has exactly three numbers;
> 3. joint readings of single cells fix the state of every group of cells;
> 4. for every n, the states of n cells correspond one to one to the density matrices of n quantum bits, and all readings made cell by cell have the probabilities of the trace rule.

Without fact 2 and the rules, "two or three numbers" still follows.

The theorem speaks of states and readings. That undoable laws are unitary or antiunitary is on paper only (Wigner's theorem).

## 4. The proof in eleven steps
**1. The contact on sharp cells.** If the cell is in a, the answer stays certain, so the cell ends in a, unlinked. So g(a⊗y) = a⊗Uy, and likewise g(a′⊗y) = a′⊗U′y. U and U′ are symmetries of K. The record depends only on V₀ = U⁻¹U′, and V₀ exchanges r and its opposite. After a correction with a fresh cell, U = 1.

**2. Repeating the contact.** The powers of V₀ stay bounded. *Idea:* halve the number of repetitions as often as possible. Then either some limit of repetitions keeps one direction and reverses another, or some limit reverses everything. In the first case there is a blank start: a sharp state along the kept direction. In the second case we call the contact *universal*: if the cell is in a′, it reverses every recorder.

**3. If no blank start exists, much is hidden.** Suppose no question has a record with a blank start. Then every question has a universal contact. Let a third cell help, and combine five contacts into a word that does nothing if cell 1 is in a. If cell 1 is in a′, the word applies some symmetry B to cell 2, and cell 3 comes back. If B reversed a direction, the word would be a record with a blank start. So B = 1 (after suitable repetition). It follows that an undone universal contact for b carries n⊗y, for every direction n with e_b(n) = 0, into numbers that no pair of single-cell readings shows.

**4. Fact 1 then fails.** Take the contact g of fact 1 and a universal contact u for the same question. In the sequence "g, then u" the recorder ends in the same sharp state for a and for a′. So u g(x⊗r) = B(x)⊗r, a product. Undo u. By step 3 everything in B(x) at right angles to the question becomes hidden. What single-cell readings show is e_a(x) a⊗r + (1−e_a(x)) a′⊗r′, a mixture of separate cells. This contradicts fact 1. So some question has a record with a blank start.

**5. One blank start serves all questions.** A word of four contacts carries it from one question to every other, again with a helper. The helper always returns. *Idea:* the chance that it doesn't is never negative, and for the state and its counterpart from the opposite start these chances add up to that of a mixture in which cell 1 is in a or a′. There it is zero.

**6. Half turns; the cell is a ball.** Let the recorder start in the blank state w, or in its opposite w′. The cell undergoes symmetries B and B′. Starts r and r′ have the same midpoint as w and w′, so B + B′ = 2D, where D leaves the cell in a or a′ with its old chances. Hence B′B⁻¹ = 2D − 1. This is the *half turn* about a: it keeps a and a′ and reverses everything at right angles. Half turns about all sharp states connect all directions, so K is a round ball.

**7. At most three numbers.** Let w be a blank start and n a direction with e_a(n) = 0. Since B′ = −B on n, g(n⊗c) = Bn⊗(w−c). A second, independent blank direction would give the same vector with another second factor. Then it would be zero, but g is one-to-one. So a contact has at most one blank axis. If m were 4 or more, two contacts one after the other, the second with the recorder turned, would have m − 2 ≥ 2 of them. So m ≤ 3.

**8. Exactly three.** In a plane, two of any three lines through the centre are at most 60° apart. For them the deviation from 50:50 is at least 1/4. Fact 2 excludes that, so m = 3.

**9. Undoable laws keep hidden things hidden.** Split the numbers of a pair into the visible part T, spanned by products, and the hidden part H, where all joint single-cell readings are zero. A half turn of one cell reverses H, because D gives zero there. Three perpendicular half turns do nothing to a free cell but reverse H. If "nothing covert" is assumed, H = 0 at once for pairs, and by induction for groups.

With the two rules we need more: every undoable law h of the pair maps T to T and H to H. The proof uses one scalar product N that all symmetries of the set of pair states keep. Half turns and one record fix it on products: T and H are perpendicular, and for a product of sharp states N(a⊗b, Y) = N₀ + 4l·P(yes, yes | Y) ≥ N₀ for every state Y, with constants N₀ and l > 0.

Now let X = h(a⊗b). Let η be its hidden part, and S the sum of the squares of its visible numbers (two arrows of length at most one, and a 3×3 table of correlations). Three suitable pairs of half turns, each together with a reversal of the hidden part, give states Y₁, Y₂, Y₃. Since h⁻¹(Y_k) is a state, N(X, Y_k) ≥ N₀. Adding the three inequalities gives l(3 − S) ≥ 3|η|². Since h keeps lengths, l(3 − S) = |η|². Together η = 0. So h sends products into T, and therefore keeps T and H.

**10. The rules remove H.** By rule 1 everything that can be done consists of steps that keep hidden differences hidden, in groups of any size. So two states with the same single-cell readings are never told apart. By rule 2 they are the same. This is local tomography.

**11. Quantum bits.** With three numbers and local tomography, the action of the contact is known on all products of the directions x, y, z, up to a choice of handedness that can be made cell by cell. It is the controlled half turn. Together with the turns of single cells it generates all unitary laws on n cells. These carry product states to all pure quantum states, so every density matrix is a state. They carry product questions to all questions about pure states. Such a chance can't be negative, so every state is a density matrix.

## 5. The two facts in the laboratory
**Fact 1.** Take a quantum bit whose x-question is certain, a recorder in z, and a controlled flip that records z. The result shows two perfect correlations: x with x and z with z. For separate cells and mixtures of them, the sizes of these two correlations add up to at most 1; here they add up to 2. Real gates come close enough. (This count describes the single cells as quantum bits. A Bell value above 2 needs no such description; it is enough, but not required.)

One must grant that both cells were fresh and unlinked, that one contact made the link, that reading one cell doesn't influence the other, and that no cases were selected. That this contact also records perfectly and can be undone is an idealisation.

**Fact 2.** Three directions of a spin, or three pairs of polarisations of light, show it. The error may be anything below 1/4. This bound is exact: three lines at 60° in a real quantum bit reach 1/4. If the states are only nearly sharp, with length 1 − d, the bound becomes (1 − d)/4. One must grant that the system is one smallest cell. Two real quantum bits together do have three balanced questions with more than two answers.

Finitely many runs can confirm both facts, up to chance. Neither follows from being an observer inside the world.

## 6. Rival worlds
| World | What it is | Fails | Checked |
|---|---|---|---|
| Real quantum bits | quantum bits with real numbers | **only fact 2** | paper, critics |
| World T, three numbers | bits whose sign plus/minus is replaced by a direction in space; pairs carry a hidden direction | **only fact 1** | paper, critic; exact for three cells |
| World T, two numbers | the same in a plane | both facts | paper, critic |
| Classical bits | two sharp states | exact questions, both facts | known |
| Partly readable bits | quantum bits of which only two directions can be read | "a contact acts on a linked pair as on a pair alone", both facts | exact in part; paper |
| Flagged pairs | quantum bits; pairs may carry a flag that contacts erase | undoing, rule 2 | paper, critic |
| Hidden triples | quantum bits; three cells share a hidden number | undoing when linked, rule 2 | paper, critic |
| Idle sign | quantum bits; a pair may carry a sign that no law touches | unlinked, rule 2 | paper, one author |
| Real three-state systems | real matrices, three distinguishable states | exact questions | paper, second reader |

In world T every recording contact works from every sharp start of the recorder. Its links look like mixtures of separate cells, with Bell value at most 2, although the pair hides something.

**What this shows.** Only facts 1 and 2 are known to be needed: each is the only failure of one world. (Exact questions, as a whole, probably are; for the three-state example rule 2 wasn't checked.) For most other assumptions no world is known that breaks only that one, so we don't know whether they are needed. No rival world has been checked in Lean.

## 7. Small errors
No robust version with explicit numbers is proved. This section is on paper; a critic has read it.

*What holds with errors.* Fact 1 is a gap, so it tolerates errors below that gap. The limits in step 2 can be replaced by finitely many repetitions; for up to three numbers, an error ε in each contact then costs roughly √ε.

*What breaks.* "Never told apart" speaks of unlimited later contacts, so small differences may add up. "Nearly sharp, so nearly unlinked" holds in quantum theory with an error of order √ε; for general sets of states there is no common rate.

*Open.* The statement to aim for: if records, blank starts and undoing are right up to ε, two states of a pair with equal single-cell readings still have nearly equal ones after any nearly undoable contact. That the difference vanishes with ε seems to follow from a limit argument (critic's sketch, no second reader). An explicit bound is missing.

## 8. All assumptions, with labels
**Experiment** = supported up to errors. **Idealisation** = exact form of something approached in practice. **Convention** = a choice of description. **Reason needed** = a claim about the world for which we know no reason.

| Assumption | Label |
|---|---|
| Fact 1 (its statistics); fact 2; not a classical bit | experiment |
| Reading one part doesn't disturb the other | experiment |
| Finitely many numbers | idealisation |
| Exact questions; one opposite state; one common centre | idealisation |
| Statistics kept; perfect record; for every sharp question | idealisation |
| Mixtures, limits, joint readings, names and brackets, only groups of like cells | convention |
| Preparations that look alike for one cell are alike beside any other cell | reason needed |
| A sharp cell is linked to nothing | reason needed |
| A record can be undone without any loss | reason needed |
| The same for linked cells | reason needed |
| A contact acts on a linked pair as on a pair alone, also with other cells unread | reason needed |
| Rule 1: everything is made of undoable contacts and changes of single cells | reason needed |
| Rule 2: what never shows in single cells doesn't exist | reason needed |
| "Nothing covert" (in place of the rules) | reason needed |

Rule 2 is more than a convention. It says that no *joint* reading of a group shows more than contacts and single cells do.

The question behind this work comes from a programme that starts from observers inside a world with a one-to-one law on hidden states. **That hidden world doesn't give these assumptions here.** A one-to-one law lets the whole be undone, but not the part that observers see. It allows hidden links and hidden differences. With finitely many hidden states, cells can't be exact balls either.

## 9. What is not shown
- **No explanation of local tomography.** It follows here from strong assumptions. World T and real quantum bits contain working observers without it.
- **No derivation of undoing.** Most steps rely on it; no experiment can show it exactly.
- **The facts alone aren't enough.** Some premise about hidden numbers is still needed: the two rules, or "nothing covert".
- "At least three numbers" is put in by fact 2. Only "at most three" is derived.
- Given the other assumptions, the facts together with the rules are equivalent to local tomography for cells that aren't classical bits. The gain is that the two facts can be tested directly.
- The theorem doesn't cover laws, states after a reading, readings that aren't made cell by cell, or systems other than groups of cells.

## 10. Published work
From a search with general terms, not a systematic review (`LITERATURE.md`):
- **Local tomography assumed:** Hardy (2001), Dakić and Brukner (2009), Masanes and Müller (2011), Chiribella, D'Ariano and Perinotti (2011), de la Torre and others (2012), Krumm and Müller (2019).
- **Links single out three numbers:** Masanes, Müller, Pérez-García and Augusiak (2014), for round cells with local tomography and continuous dynamics.
- **"Two or three" without local tomography:** Höhn (2017), from rules on an observer's information. Höhn and Wever then add local tomography to exclude real quantum bits. Fact 2 does that work here.
- **Reversible copying contacts without local tomography:** Baldijão, Krumm, Garner and Müller (2022). Non-classical theories with such contacts have entangled states. This is the closest to our contacts.
- **A warning:** Erba and Perinotti (2024) build theories with the Bell-type correlations of quantum theory but without local tomography. So link strength alone can't be enough.
- **Direct test:** Lismer and others (2025) looked for a failure of local tomography with light and found none.

We didn't find a derivation of local tomography from strong links, balanced questions and undoable records, nor the argument of step 9.

## 11. How it was checked
| Part | Status |
|---|---|
| Quantum bits meet all assumptions at once, so the list isn't contradictory | Lean |
| Step 4: no strong link if everything at right angles is hidden | Lean |
| Steps 2, 3, 5: repetition, words of contacts, returning helper | [LEAN STATUS]; also paper, two critics |
| Steps 6 to 8: half turns, two or three numbers, exactly three | Lean |
| Steps 9 and 10: hidden stays hidden; the rules give local tomography | Lean; critic on paper |
| Step 11: from local tomography, or from "nothing covert", to n quantum bits | Lean |
| Theorem as a whole | [LEAN STATUS] |
| Unitary or antiunitary laws | paper; quotes Wigner's theorem |
| World T | paper with critic; exact computation for three cells |
| Real quantum bits as a rival; the bound 1/4 | paper with critics |
| Other worlds | see section 6 |
| Section 7 | paper, critic; the limit argument has one author |

"Lean" means that a computer has checked every step from the stated definitions, not that the definitions say the right thing. A critic who hadn't written them compared them with the paper version; they were then amended.

In Lean, every map that fits the definition counts as a contact, whether or not anybody can build it. This makes fact 1 and the two rules easier to satisfy.
