# Why single-cell readings may be enough: a theorem about records
Research record, 28 December 2026.

**Summary.** Take a world made only of like cells, with exact yes/no questions, no hidden links of a sharp cell, and for every sharp question a perfect record that can be undone, also when linked. Suppose one such contact gives links that no mixture of separate cells gives, a cell has three roughly balanced questions, and states that no single-cell reading ever tells apart count as the same. Then the states of n cells are exactly those of n quantum bits, and single-cell readings follow the quantum rule.

[LEAN STATUS]

## 1. The question
In quantum theory, readings of single systems, made side by side and compared, fix the state of a group. This is called *local tomography*. Most reconstructions of quantum theory assume it, and so exclude quantum theory with real numbers.

It isn't obvious: a pair could have a property that no comparison of single readings ever shows. We show that there is none under certain assumptions, mainly about *records*. Two of these rest on statistics that experiments can show. The others are idealisations or conventions, or still need a physical reason.

## 2. What is assumed

**Words.** A *cell* is the smallest system. K is its set of states, V the real vector space spanned by K, and m the count of numbers that fix a state: three for a quantum bit, two for a real quantum bit, one for a classical bit. A *direction* is a vector in V with total probability zero. A *sharp* state is a boundary state of K.

### The frame
*Plain:* finitely many numbers fix a state; chance may mix states; cells can be prepared separately and read together; reading one part doesn't disturb the other; all cells are alike.

*Precise:* the states of each group of cells form a compact convex set in a finite-dimensional real space; readings are linear with values in [0,1]; separate preparation is a bilinear product x⊗y; after a result on one part, the rest is in one of its possible states; the marginal of one part doesn't depend on what is read on the other. Relabelling the cells is linear, keeps states and fits products and readings.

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

*Precise:* let F run through all finite sequences of relabelling, undoable contacts, changes of one cell and adding fresh cells. If F(x) and F(y) agree in all joint single-cell readings for every F, then x = y.

So rule 1 is part of rule 2.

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

**3. If no blank start exists, much is hidden.** Suppose no question has a record with a blank start. Then every question has a universal contact. With a third cell as a helper, combine five contacts into a word that does nothing if cell 1 is in a. If cell 1 is in a′, the word applies some symmetry B to cell 2, and cell 3 comes back. If B reversed a direction, the word would be a record with a blank start. So B = 1 (after suitable repetition). It follows, for any question b, that a universal contact for b, undone, carries n⊗y, for every direction n with e_b(n) = 0, into numbers that no pair of single-cell readings shows.

**4. Fact 1 then fails.** Take the contact g of fact 1 and a universal contact u for the same question. After "g, then u" the recorder is in the same sharp state for a and a′. So u g(x⊗r) = B(x)⊗r, a product. Undo u. By step 3 the part of B(x) at right angles to the question becomes hidden. Single-cell readings show e_a(x) a⊗r + (1−e_a(x)) a′⊗r′, a mixture of separate cells. This contradicts fact 1. So some question has a record with a blank start.

**5. One blank start serves all questions.** A word of four contacts carries it from one question to every other, again with a helper. The helper always returns. To see this, run the word from the blank start and from its opposite. The two results add up to a mixture with cell 1 in a or a′, where the chance of no return is zero.

**6. Half turns; the cell is a ball.** Let the recorder start in the blank state w, or in its opposite w′. The cell undergoes symmetries B and B′. Starts r and r′ have the same midpoint as w and w′, so B + B′ = 2D, where D leaves the cell in a or a′ with its old chances. Hence B′B⁻¹ = 2D − 1. This is the *half turn* about a: it keeps a and a′ and reverses everything at right angles. Half turns about all sharp states connect all directions, so K is a round ball.

**7. At most three numbers.** Let w be a blank start and n a direction with e_a(n) = 0. Since B′ = −B on n, g(n⊗c) = Bn⊗(w−c). A second, independent blank direction would give the same vector with another second factor. It would be zero, but g is one-to-one. So there is at most one blank axis. For m ≥ 4, two contacts one after the other, the second with the recorder turned, would have m − 2 ≥ 2 of them. So m ≤ 3.

**8. Exactly three.** In a plane, two of any three lines through the centre are at most 60° apart. For them the deviation from 50:50 is at least 1/4. Fact 2 excludes that, so m = 3.

**9. Undoable laws keep hidden things hidden.** Split the numbers of a pair into the visible part T, spanned by products, and the hidden part H, where all joint single-cell readings are zero. A half turn of one cell reverses H, because D gives zero there. Three perpendicular half turns do nothing to a free cell but reverse H. So "nothing covert" gives H = 0 for pairs, and by induction for groups.

With the two rules we need more: every undoable law h of the pair maps T to T and H to H. Take a scalar product N that all symmetries of the set of pair states keep. Half turns and one record fix it on products: T and H are perpendicular, and for a product of sharp states N(a⊗b, Y) = N₀ + 4l·P(yes, yes | Y) ≥ N₀ for every state Y, with constants N₀ and l > 0.

Let X = h(a⊗b), η its hidden part, and S the sum of the squares of its visible numbers (two arrows of length at most one, and a 3×3 table of correlations). Three suitable pairs of half turns, each with a reversal of the hidden part, turn X into states Y₁, Y₂, Y₃. Since h⁻¹(Y_k) is a state, N(X, Y_k) ≥ N₀. Adding the three inequalities gives l(3 − S) ≥ 3|η|². Since h keeps lengths, l(3 − S) = |η|². Together η = 0. So h sends products into T, and therefore keeps T and H.

**10. The rules remove H.** By rule 1 everything that can be done keeps hidden differences hidden, in groups of any size. So states with the same single-cell readings are never told apart. By rule 2 they are the same: local tomography.

**11. Quantum bits.** Now the contact is known on all products of the directions x, y, z, up to a handedness that can be chosen cell by cell. It is the controlled half turn. With the turns of single cells it generates all unitary laws on n cells. These carry product states to all pure quantum states, so every density matrix is a state. They carry product questions to all questions about pure states, whose chances can't be negative. So every state is a density matrix.

## 5. The two facts in the laboratory
**Fact 1.** Take a quantum bit whose x-question is certain, a recorder in z, and a controlled flip that records z. The result shows two perfect correlations: x with x and z with z. For separate quantum bits and mixtures of them, the sizes of these two correlations add up to at most 1; here they add up to 2. Real gates come close enough. A Bell value above 2 is enough too, but not required.

One must grant fresh, unlinked cells, a single contact, no influence of one reading on the other, and no selection of cases.

**Fact 2.** Three directions of a spin, or three pairs of polarisations of light, show it. The error may be anything below 1/4. This bound is exact: three lines at 60° in a real quantum bit reach 1/4. If the questions stay exact and the states are only shorter, with length 1 − d along the same lines, the bound becomes (1 − d)/4. One must grant that the system is one smallest cell: two real quantum bits together do have three balanced questions, with more than two answers.

Finitely many runs can confirm the statistics in both facts, up to chance, but not that the contact is perfect and can be undone. Neither fact follows from being an inside observer.

## 6. Rival worlds
|World|What it is|Fails|Checked|
|---|---|---|---|
|Real quantum bits|quantum bits with real numbers|**only fact 2**|paper, critics|
|World T, three or four numbers|bits whose sign is replaced by a direction in space; pairs hide a direction|**only fact 1**|paper, critics; exact for three cells (three numbers), pairs (four)|
|World T, two numbers|the same in a plane|both facts|paper, critics|
|Classical bits|two sharp states|exact questions, both facts|known|
|Partly readable bits|quantum bits; only two of three directions can be read|contact acts on a linked pair as on a pair alone; both facts|paper; first failure exact|
|Flagged pairs|quantum bits; linked pairs may carry a flag that contacts clear|undoing, rule 2|paper, critic; exact in part|
|Hidden triples|quantum bits; three cells share a hidden number|undoing when linked, rule 2|paper, critic|
|Idle sign|quantum bits; a pair may carry a sign that no law touches|unlinked, rule 2|paper, one author|
|Real three-state systems|three distinguishable states, real numbers|exact questions; rule 2 not checked|paper, second reader|

Where undoing fails, fact 1 fails formally too. Flagged pairs, hidden triples and the idle sign break rule 2 only if some joint reading shows the hidden number.

In world T every recording contact, apart from a fixed turn of the recorder, reverses it from every start if the answer is no. Its links look like mixtures of separate cells.

**What this shows.** Only the two facts are known to be needed, each by one world, and exact questions as a whole with a reservation. For most others no world is known that breaks only that one, so we don't know whether they are needed. No rival world has been checked in Lean.

## 7. Small errors
On paper, by one author; a critic checked the single estimates.

*What survives.* Fact 1 should tolerate errors below its gap; this isn't worked out. The limits in step 2 can be replaced by finitely many repetitions. For up to three numbers, an error ε in each contact then costs roughly √ε (a count, not a bound). Nearly undoable laws nearly keep the scalar product of step 9 (critic's argument, confirmed by a second reader).

*What breaks.* "Never told apart" has a version with an error for a limited number of steps. Step 10 has no such limit, and small differences may add up. "Nearly sharp, so nearly unlinked" holds in quantum theory with an error of order √ε, but there are sets of pair states for which no fixed rate holds.

*What to aim for.* If records, blank starts and undoing are right up to ε, two states of a pair with equal single-cell readings should still have nearly equal ones after any nearly undoable law. That the difference vanishes with ε, for fixed counts of numbers and a given rule for "nearly sharp, so nearly unlinked", follows from a limit argument (paper; a second reader found no gap). Open: an explicit bound.

## 8. All assumptions, with labels
**Experiment:** supported up to errors. **Idealisation:** exact form of something approached in practice. **Convention:** choice of description. **Reason needed:** claim about the world without a known reason.

|Assumption|Label|
|---|---|
|Fact 1, its statistics only; fact 2; not a classical bit|experiment|
|Reading one part doesn't disturb the other|experiment|
|Finitely many numbers|idealisation|
|Exact questions; one opposite state; one common centre|idealisation|
|Chances kept; perfect record; for every sharp question|idealisation|
|Mixtures, limits, possible joint readings, names and brackets, only groups of like cells|convention|
|Preparations alike for one cell are alike beside any other cell|reason needed|
|A sharp cell is linked to nothing|reason needed|
|A record can be undone without any loss|reason needed|
|The same for linked cells|reason needed|
|A contact acts on a linked pair as on a pair alone, also with other cells unread|reason needed|
|Rules 1 and 2|reason needed|
|"Nothing covert" (in place of the rules)|reason needed|

Rule 2 is more than a convention: it says that no *joint* reading of a group shows more than contacts and single cells do.

This work belongs to a programme about observers inside a world with a one-to-one law on hidden states. **That hidden world doesn't give these assumptions here.** Its law lets the whole be undone, but not the part that observers see, and it allows hidden links and differences. If the hidden states are finitely many and all mixtures of them can be prepared, cells can't be exact balls either.

## 9. What is not shown
- **No explanation of local tomography.** It follows here from strong assumptions.
- **No derivation of undoing.** Most steps rely on it; no experiment can show it exactly.
- **The facts alone aren't enough:** some premise about hidden numbers is needed.
- "At least three numbers" is put in by fact 2. Only "at most three" is derived.
- Given the other assumptions, the facts with the rules are equivalent to local tomography for cells that aren't classical bits. So is any list of conditions that hold for quantum bits and lead to them.
- Not covered: laws; states after a reading; readings of a group not made cell by cell; contacts that can't be undone; systems other than groups of cells.

## 10. Published work
Our search isn't a systematic review (`LITERATURE.md`).
- **Local tomography assumed:** Hardy (2001), Dakić and Brukner (2009), Masanes and Müller (2011), Chiribella, D'Ariano and Perinotti (2011), de la Torre and others (2012), Krumm and Müller (2019).
- **Links single out three numbers:** Masanes and others (2014), for round cells with local tomography and continuous dynamics.
- **"Two or three" without local tomography:** Höhn (2017), from rules on an observer's information. There local tomography is added to exclude real quantum bits; here fact 2 does that.
- **Reversible copying contacts without local tomography:** Baldijão and others (2022): non-classical theories with them have entangled states. This is the closest to our contacts that we found.
- **A warning:** Erba and Perinotti (2024) build theories with quantum Bell-type correlations but without local tomography. So such correlations alone can't be enough.
- **Direct test with light:** Lismer and others (2025) found no failure of local tomography.

We didn't find a derivation of local tomography from strong links, balanced questions and undoable records, nor the argument of step 9. That doesn't mean there is none.

## 11. How it was checked
|Part|Status|
|---|---|
|Quantum bits meet all assumptions at once|Lean|
|Step 2: repetition|Lean; the short halving argument had one critic on paper|
|Steps 3 and 5: words with a helper cell; theorem as a whole|[LEAN STATUS] On paper: two critics|
|Step 4: no strong link if everything at right angles is hidden|Lean|
|Steps 6 to 8|Lean|
|Steps 9 and 10|Lean; the scalar-product proof had one critic on paper|
|Step 11|Lean|
|Unitary or antiunitary laws|paper; quotes Wigner's theorem|
|The bound 1/4|paper, critics|
|Rival worlds; small errors|see sections 6 and 7|

"Lean" means that a computer has checked every step from the stated definitions, not that the definitions say the right thing. An independent critic compared them with the paper version; they were then amended.

In Lean, every map that fits the definition counts as a contact, whether or not anybody can build it. This makes fact 1 and the two rules easier to satisfy, and "nothing covert" harder.
