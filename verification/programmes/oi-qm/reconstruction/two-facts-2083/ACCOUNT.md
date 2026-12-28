# When single-cell readings are enough: a theorem about records
28 December 2026.

**Summary.** Checked by computer: take a world made only of like cells, with exact yes/no questions, no hidden links of a sharp cell, and for every sharp question a perfect record that can be undone, also when linked. Suppose one such contact gives links that no mixture of separate cells gives, and a cell has three roughly balanced questions. Suppose everything done to a group is made of undoable contacts, changes of single cells and fresh cells, and that states which single-cell readings never tell apart, whatever is done first, are the same. Then the states of n cells are exactly those of n quantum bits, and single-cell readings follow the quantum rule. These assumptions are strong; several have no known physical reason. Being an observer inside the world doesn't explain them.

The theorem and every step below are checked by computer, except where section 11 says otherwise.

## 1. The question
In quantum theory, readings of single systems, made side by side and compared, fix the state of a group. This is called *local tomography*. Most reconstructions of quantum theory assume it, and so exclude quantum theory with real numbers.

It isn't obvious: a pair could have a property that no comparison of single readings ever shows. We show that there is none under certain assumptions, mainly about *records*. Two of these rest on statistics that experiments can show.

## 2. What is assumed

**Words.** A *cell* is the smallest system. K is its set of states, V the real vector space spanned by K, and m the count of numbers that fix a state: three for a quantum bit, two for a real quantum bit, one for a classical bit. A *direction* is a vector in V with total probability zero. A *sharp* state is a boundary state of K, that is, a fully known state of a cell.

### The frame
*Plain:* finitely many numbers fix a state; chance may mix states; cells can be prepared separately and read together; reading one part doesn't disturb the other; all cells are alike.

*Precise:* the states of each group of cells form a compact convex set in a finite-dimensional real space; readings are linear with values in [0,1]; separate preparation is a bilinear product x⊗y; joint readings don't depend on the order of the parts; after a result on one part, the rest is in one of its possible states, and for a product in the state in which it was prepared; the marginal of one part doesn't depend on what is read on the other. Relabelling the cells is linear, keeps states and fits products and readings.

Easily overlooked: the product depends only on the states, so preparations that look alike for one cell are alike beside any other cell.

### Exact questions
*Plain:* every sharp state has a yes/no question of its own, with one opposite state, and a cell isn't a classical bit.

*Precise:* for every sharp a there is a reading e_a and a sharp a′ such that e_a(x) = 1 only for x = a and e_a(x) = 0 only for x = a′. The midpoint of a and a′ is the same state c for all a. K is not a segment.

So "at least two numbers" is part of this assumption, not derived. (On paper, fact 2 implies it.)

### Unlinked
*Plain:* a sharp cell is linked to nothing.

*Precise:* if the first part of a joint state z is a sharp a, then z = a⊗y for some y.

### Undoable records
*Plain:* for every sharp question some contact of the cell with a second cell, the *recorder*, keeps its chances, records it perfectly from at least one start, and can be undone. It affects only its two cells.

*Precise:* for every sharp a there is a linear one-to-one map g of the pair, which carries the set of pair states onto itself, such that
- e_a on the cell has the same chance before and after, for every state of the pair;
- for some sharp r, some reading of the recorder is 1 after g(a⊗r) and 0 after g(a′⊗r);
- g extends to a pair linked with anything else, again one-to-one;
- given any result of single-cell readings on other cells, and also with other linked cells left unread, it acts as it does on the pair alone.

A *blank* start of the recorder is one that records nothing. Quantum bits have it; here it isn't assumed but proved.

### Fact 1: strong links
*Plain:* one such contact makes a link that no mixture of separate cells can imitate.

*Precise:* for one sharp a, one contact g as above with its perfect start r, and one sharp x, no element of the convex hull of {p⊗q : p, q in K} has the same chances as g(x⊗r) for all pairs of single-cell readings.

### Fact 2: three balanced questions
*Plain:* a cell has three sharp questions; a certain answer to one leaves the others near 50:50.

*Precise:* there are sharp a₁, a₂, a₃ with |e_{a_i}(a_j) − 1/2| < 1/4 for all i ≠ j.

### Two rules about hidden differences
*Plain, rule 1:* everything done to a group is made of undoable contacts, changes of single cells and fresh cells. *Plain, rule 2:* two states that single-cell readings never tell apart, whatever is done first, count as the same.

*Precise:* let F run through all finite sequences of relabelling, undoable contacts, changes of one cell and adding fresh cells. A change of one cell is a linear map that carries states to states, also when the cell is linked, and acts on the cell alone. If F(x) and F(y) agree in all joint single-cell readings for every F, then x = y. So rule 1 is part of rule 2.

**An alternative to the two rules: nothing covert.** *Plain:* a sequence of half turns (step 6) that does nothing to a free cell does nothing to a linked one. *Precise:* if their product is the identity on V, so is its extension to every larger system.

## 3. The theorem
> Assume the frame, exact questions, unlinked sharp cells, undoable records, facts 1 and 2, and either the two rules or "nothing covert". Then
> 1. every sharp question has an undoable record with a blank start;
> 2. a cell has exactly three numbers;
> 3. joint readings of single cells fix the state of every group of cells;
> 4. for every n, the states of n cells correspond one to one to the density matrices of n quantum bits, and all readings made cell by cell have the probabilities of the trace rule.

Even without fact 2 and the rules, a cell has two or three numbers. The theorem speaks of states and of readings made cell by cell. That undoable laws are unitary or antiunitary is on paper only (Wigner's theorem).

## 4. The proof in eleven steps
**1. The contact on sharp cells.** If the cell is in a, the answer stays certain, so the cell ends in a, unlinked: g(a⊗y) = a⊗Uy, likewise g(a′⊗y) = a′⊗U′y. U and U′ are symmetries of K. The record depends only on V₀ = U⁻¹U′, and V₀ exchanges r and its opposite. After a correction with a fresh cell, U = 1.

**2. Repeating the contact.** The powers of V₀ stay bounded. *Idea:* halve the number of repetitions as often as possible. Either some limit of repetitions keeps one direction and reverses another, or some limit reverses everything. In the first case the sharp state along the kept direction is a blank start. In the second we call the contact *universal*: if the cell is in a′, it reverses every recorder.

**3. If no blank start exists, much is hidden.** Suppose no question has a record with a blank start. Then every question has a universal contact. Take three cells. Contacts with cell 1 reverse cell 2 or 3 if cell 1 is in a′. In this order: reverse cell 2, contact 2–3 for some question b, reverse cell 2 back, undo contact 2–3, reverse cell 3. If cell 1 is in a, nothing happens. If it is in a′, cell 3 comes back and cell 2 undergoes a symmetry B that keeps b and b′. If B reversed a direction, this sequence would be a record with a blank start b. So B = 1 (after suitable repetition). It follows that a universal contact for b, and its inverse, carry n⊗y, for every direction n with e_b(n) = 0, into numbers that no pair of single-cell readings shows.

**4. Fact 1 then fails.** Take the contact g of fact 1 and a universal contact u for the same question a. After "g, then u" the recorder is in the same sharp state for a and a′. So u g(x⊗r) = B(x)⊗r, a product. Undo u. By step 3 the part of B(x) along directions n with e_a(n) = 0 becomes hidden. Single-cell readings show e_a(x) a⊗r + (1−e_a(x)) a′⊗r′, a mixture of separate cells. This contradicts fact 1. So some question b has a record with a blank start.

**5. One blank start serves all questions.** Let cell 3 be a helper: undo contact 2–3 for b, universal contact 1–3 for a, contact 2–3, contact 1–3 again. If cell 1 is in a′, cell 2 makes a half turn about b (step 6); if in a, nothing happens. So this records a, and b is a blank start. The helper always returns: take the results from the starts b and b′. Their average has cell 1 in a or a′, and there the helper returns.

**6. Half turns; the cell is a ball.** Let the recorder start in the blank state w, or in its opposite w′. The cell undergoes symmetries B and B′. Starts r and r′ have the same midpoint as w and w′, so B + B′ = 2D, where D leaves the cell in a or a′ with its old chances. Hence B′B⁻¹ = 2D − 1. This is the *half turn* about a: it keeps a and a′ and reverses everything at right angles. Half turns connect all directions, so K is a round ball.

**7. At most three numbers.** Let w be a blank start and n a direction with e_a(n) = 0. Since B′ = −B on n, g(n⊗c) = Bn⊗(w−c). A second blank axis would give the same vector with another second factor, so zero, but g is one-to-one. There is at most one blank axis. So, with V₀V₀ = 1 as in step 2, V₀ reverses everything except this axis. Two such contacts with perpendicular axes, one after the other, keep m − 2 directions. So m ≤ 3.

**8. Exactly three.** In a plane, two of any three lines through the centre are at most 60° apart. Their deviation from 50:50 is at least 1/4. Fact 2 excludes that, so m = 3.

**9. Undoable laws keep hidden things hidden.** Split the numbers of a pair into the visible part T, spanned by products, and the hidden part H, where all joint single-cell readings are zero. A half turn of one cell reverses H, because D gives zero there. Three perpendicular half turns do nothing to a free cell but reverse H. So "nothing covert" gives H = 0 for pairs, and by induction for groups.

For the two rules we show that every undoable law h of the pair maps T to T and H to H. Take a scalar product N that all symmetries of the set of pair states keep. Half turns and one record fix it on products: T and H are perpendicular, and for a product of sharp states N(a⊗b, Y) = N₀ + 4l·P(yes, yes | Y) ≥ N₀ for every state Y, with constants N₀ and l > 0.

Let X = h(a⊗b), η its hidden part, and S the sum of the squares of its visible numbers (two arrows of length at most one, and a 3×3 table of correlations). Choose the axes x, y, z of both cells so that this table is diagonal. Half turns about x on cell 1 and y on cell 2, with a reversal of the hidden part, turn X into a state Y₁; the pairs (y, z) and (z, x) give Y₂ and Y₃. Since h⁻¹(Y_k) is a state, N(X, Y_k) ≥ N₀. Adding the three inequalities gives l(3 − S) ≥ 3|η|². Since h keeps lengths, l(3 − S) = |η|². Together η = 0. So h keeps T, and therefore H.

**10. The rules remove H.** By rule 1 everything that can be done keeps hidden differences hidden, in groups of any size. So states with the same single-cell readings are never told apart. By rule 2 they are the same: local tomography.

**11. Quantum bits.** Now the contact is known on all products of the directions x, y, z, up to handedness. Contacts of cell 1 with each other cell are enough, so each cell can be fitted to cell 1. The contact is the controlled half turn. With the turns of single cells it generates all unitary laws on n cells. These carry product states to all pure quantum states, so every density matrix is a state. They carry product questions to all questions about pure states; no chance is negative, so every state is a density matrix.

## 5. The two facts in the laboratory
**Fact 1.** Take a quantum bit whose x-question is certain, a recorder in z, and a controlled flip that records z. The result has two perfect correlations: x with x and z with z. For separate quantum bits and mixtures of them, the sizes of these two correlations add up to at most 1; here they add up to 2. Real gates come close. The limit 1 must be measured on single cells too, or a Bell test used (a value above 2 is enough, but not required).

One must grant fresh cells, a single contact, no influence of one reading on the other, and no selection of cases.

**Fact 2.** Three directions of a spin show it. The error may be anything below 1/4. This bound is exact: three lines at 60° in a real quantum bit reach 1/4. If the questions stay exact and the states are only shorter, with length 1 − d along the same lines, the bound becomes (1 − d)/4. The system must be one smallest cell: two real quantum bits together do have three balanced questions, with more than two answers.

Finitely many runs can confirm the statistics in both facts, up to chance, but not that the contact is perfect and can be undone.

## 6. Rival worlds
All on paper, most with a critic; for world T also exact computation. Details: `RIVALS.md`.

|World|What it is|Fails|
|---|---|---|
|Real quantum bits|quantum bits with real numbers|**only fact 2**|
|World T, three or four numbers|bits whose sign is replaced by a direction in space; pairs hide a direction|**only fact 1**|
|World T, two numbers|the same in a plane|both facts|
|Classical bits|two sharp states|exact questions, both facts|
|Partly readable bits|quantum bits; only two of three directions can be read|contact acts on a linked pair as on a pair alone; both facts|
|Flagged pairs|quantum bits; linked pairs may carry a flag that contacts clear|undoing, rule 2|
|Hidden triples|quantum bits; three cells share a hidden number|undoing when linked, rule 2|
|Idle sign|quantum bits; a pair may carry a sign that no law touches|unlinked, rule 2|
|Real three-state systems|three distinguishable states|exact questions; rule 2 not checked|

Where undoing fails, fact 1 fails formally too. Flagged pairs, hidden triples and the idle sign break rule 2 only if some joint reading shows the hidden number. In world T every recording contact, apart from a fixed turn of the recorder, reverses it from every start if the answer is no.

**What this shows.** Only the two facts are known to be needed, each by one world, and exact questions as a whole with a reservation. For most others no world is known that breaks only that one. No rival world is checked in Lean, the program behind the computer proof.

## 7. Small errors
On paper, by one author, with a critic. Details: `ROBUSTNESS.md`.

*What survives.* Fact 1 should tolerate errors below its gap; this isn't worked out. In step 2 finitely many repetitions are enough. For up to three numbers, an error ε in each contact then costs roughly √ε. Nearly undoable laws nearly keep the scalar product of step 9.

*What breaks.* Step 10 allows any number of steps, so small differences may add up. "Nearly sharp, so nearly unlinked" holds in quantum theory with an error of order √ε, but there are sets of pair states for which no fixed rate holds.

*What to aim for.* If records, blank starts and undoing are right up to ε, two states of a pair with equal single-cell readings should still have nearly equal ones after any nearly undoable law. That the difference vanishes with ε, for fixed counts of numbers and a given rule for "nearly sharp, so nearly unlinked", follows from a limit argument (paper; a second reader found no gap). Open: an explicit bound.

## 8. All assumptions, with labels
**Experiment:** supported up to errors. **Idealisation:** exact form of something approached in practice. **Convention:** choice of description. **Reason needed:** claim about the world without a known reason.

|Assumption|Label|
|---|---|
|Fact 1, its statistics only; fact 2; not a classical bit; reading one part doesn't disturb the other|experiment|
|Finitely many numbers; exact questions; one opposite state; one common centre|idealisation|
|Chances kept; perfect record; for every sharp question|idealisation|
|Mixtures, limits, joint readings, names and brackets, only groups of like cells; after a result the rest is in a possible state|convention|
|Preparations alike for one cell are alike beside any other cell|reason needed|
|A sharp cell is linked to nothing|reason needed|
|A record can be undone without any loss, also for linked cells|reason needed|
|A contact acts on a linked pair as on a pair alone, also with other cells unread|reason needed|
|Rules 1 and 2, or "nothing covert"|reason needed|

Rule 2 is no mere convention: it says that no *joint* reading shows more than contacts and single cells do.

This work belongs to a programme about observers inside a world with a one-to-one law on hidden states. **That hidden world doesn't give these assumptions here.** It lets the whole be undone, but not the part that observers see, and it allows hidden links and differences. If the hidden states are finitely many and all mixtures of them can be prepared, cells can't be exact balls either.

## 9. What is not shown
- **No explanation of local tomography:** the assumptions are strong.
- **No derivation of undoing.** Most steps use it; no experiment can show it exactly.
- **It isn't known whether the two rules can be dropped.** The known worlds with hidden numbers break something else too.
- "At least three numbers" is put in by fact 2. Only "at most three" is derived.
- Given the other assumptions, the facts with the rules are equivalent to local tomography, like any conditions that hold for quantum bits and lead to them.
- Not covered: laws; states after a reading; readings of a group not made cell by cell; contacts that can't be undone; systems other than groups of cells.

## 10. Published work
Our search isn't a systematic review. Details: `LITERATURE.md`.
- **Local tomography assumed:** Hardy (2001), Dakić and Brukner (2009), Masanes and Müller (2011), Chiribella, D'Ariano and Perinotti (2011), Krumm and Müller (2019), and others.
- **Links single out three numbers:** Masanes and others (2014), with local tomography.
- **"Two or three" without local tomography:** Höhn (2017), from rules on an observer's information.
- **Reversible copying contacts without local tomography:** Baldijão and others (2022). This is the closest to our contacts that we found.
- **A warning:** Erba and Perinotti (2024) build theories with quantum Bell-type correlations but without local tomography.

We didn't find a derivation of local tomography from strong links, balanced questions and undoable records, nor the argument of step 9. That doesn't mean there is none.

## 11. How it was checked
|Part|Status|
|---|---|
|Quantum bits meet all assumptions at once|Lean|
|Step 2: repetition|Lean; the short halving argument had one critic on paper|
|Steps 3 and 5: contacts on three cells; theorem as a whole|Lean; on paper two critics|
|Step 4: no strong link if everything at right angles is hidden|Lean|
|Steps 6 to 8|Lean|
|Steps 9 and 10|Lean; the scalar-product proof had one critic on paper|
|Step 11|Lean|
|Unitary or antiunitary laws|paper; quotes Wigner's theorem|
|The bound 1/4|paper, critics|
|Rival worlds; small errors|see sections 6 and 7|

"Lean" means that a computer has checked every step from the definitions, not that these say the right thing. A critic compared them with the paper version; they were then amended.

In Lean, every map that fits the definition counts as a contact, whether or not it can be built. This makes fact 1 and the two rules easier to satisfy, and "nothing covert" harder.
