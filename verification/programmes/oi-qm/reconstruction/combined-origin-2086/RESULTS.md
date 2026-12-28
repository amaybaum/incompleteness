# What was found

Marks: **Lean** = proved in Lean, in the stated frame; **paper, 2** = proved on paper and checked by a second author; **paper, 1** = no second reader yet; **computed** = checked by programs. In sections 4 to 10 "the conditions" are those of the earlier theorem `two_facts_rules` (road 1 in `MAP.md`), unless said otherwise. None is adopted as a premise of the programme.

Words. A *cell* is the smallest thing that is recorded. A *record* is a contact after which a second cell, the *recorder*, answers a question about the first with certainty, while the chances of that question stay the same. A state is *sharp*, or *fully known*, if it lies on the boundary of the body of states. It is *complete* (extreme) if it isn't a mixture of others. For quantum bits the two agree; for three-level systems they don't. A *quiet start* of a recorder is a sharp start from which it ends the same whatever the cell says, so nothing is recorded. "Can be undone" means: there is a law that takes every state back, also when the cells are linked to others.

## 1. One question, one record

**Theorem.** Cells are alike and can be listed in any order; chances behave as in the frame (written out in `PROOF.md`). The frame contains one real premise: *the actions of a law beside different groups fit together*. Reading or ignoring further cells, before or after, makes no difference to what a law does to its own cells and to the rest. Suppose:

1. **Unlinked.** A cell in a state on the boundary of its body of states is linked to nothing, not even by a number that no single reading shows.
2. **One question** is certainly "yes" in some state a and certainly "no" in some state a′.
3. **One contact records it.** It keeps the chances of the question, records it perfectly from some complete start of the recorder, acts on linked cells as on free ones, and **can be undone**.
4. **Gradual.** A continuous path of such contacts joins it to "nothing happens".
5. **Quiet start.** From some complete start other than a and a′ the recorder ends the same for both answers: it records nothing.

**Then n cells have exactly the states of n quantum bits, for every n, with the trace rule for cell-by-cell readings.** (paper, 2 for every part; a complete proof in one piece is in `PROOF.md`.)

**Lean.** For cells with **at most three numbers** the whole theorem is proved: `n_bits_of_five` in `CellsFive`, with the control `five_holds` that quantum bits satisfy all hypotheses. There the quiet start is quiet along the whole path; on paper it is enough that it is quiet at the end. Further statements:
- **`bits_of_record`**, for any number of numbers: the theorem with one more hypothesis, *connection*: laws of one cell that can be undone take a to every extreme state.
- **`notes_of_records`**: local tomography is a conclusion, from exact questions, unlinked sharp cells, records with quiet starts and three numbers.
- `bits_of_two_facts'`: the earlier theorem without its two general rules.

**What may be said about the Lean proof** (wording by the reviewer of the statement):

> Machine-checked: suppose a cell has at most three numbers, and cells in boundary states are linked to nothing. Suppose one question with a certain yes and a certain no is recorded perfectly by a contact that can be undone, arises gradually and acts on its two cells only, and one further sharp start of the recorder stays quiet all the way. Then the states of n cells, with their cell-by-cell readings, are exactly those of n quantum bits, for every n. That a cell can't have more than three numbers is proved on paper, not in Lean.

Which joint readings and which laws of n cells exist isn't part of the theorem.

**What became a conclusion** compared with the earlier theorem: exact questions for all other states; records for all of them; one strong link; three balanced questions; the two general rules; that single-cell readings fix the state of a group (local tomography). The strong link and the balanced questions were taken from experiment before.

### Why, in words

- **Links must appear.** After a quiet start the recorder carries nothing away. On the way from "records nothing" to "records all" it must be turned without a jump. Two numbers don't allow that, three do, and the turn shows as a link.
- **Complete states are connected.** Use the contact at one moment and undo it at another, with a helper as the recorded cell. That turns the recorder by laws that can be undone. These turns force exactly three numbers and reach every complete state.
- **Nothing stays hidden in company.** Half turns about three perpendicular axes in a row do nothing to a free cell. Let a second cell decide whether they are done. To the outside the deciding cell only turns by itself, by a quarter, and ends in a complete state. By condition 1 it is then linked to nothing, so nothing can have happened to the first cell's links either. But the three half turns would reverse every number that single-cell readings don't show. So there are none.

A general form of the last point: *what a cell can decide about, and what does nothing to a free cell, does nothing to a linked one.*

### Is each condition needed?

| Without | A world that survives |
|---|---|
| Unlinked, for all boundary states | three-level quantum systems (only complete states unlinked) |
| Unlinked, hidden part | cells with a hidden hand (meets conditions 2 to 5 and both general rules) |
| Question | cells without any exact question |
| Can be undone | cells with 4 or more numbers (**Lean**, for the older list of conditions) |
| Gradual, or quiet start | real quantum bits, with two numbers |
| Quiet start *other than a, a′* | 5, 7, 9, … numbers per cell: many quantum bits that share one axis. They have exact questions for all states, strong links, balanced questions and local tomography, but only one question has a record. Their cells needn't be balls |

### Condition 1 in plain words: a fully known cell has no memory

(paper, 2.) Condition 1 speaks of numbers nobody may ever see. It can be replaced by a statement about outcomes only:

> *A cell that is in a boundary state can be exchanged for a fresh one in that state, and no later procedure ever shows it.*

Then everything that contacts, laws of one cell, fresh cells and single-cell readings can show about n cells is exactly what n quantum bits show. (States of a cell that no reading of it tells apart count as one.) Joint devices of another kind aren't covered. It is enough to ask this for states that observers can prepare. Each instance can be tested; no finite number of tests confirms it for all procedures.

**It can't be had for less, as far as was tried.** The following don't give it: every boundary state is extreme, together with the two general rules; a question whose answer is certain can be asked without changing anything. One world meets all of that and conditions 2 to 5, and fails only here: cells carry a hidden hand, left or right, which a single cell never shows, and separately prepared cells are an even mixture of both. There a fully known cell still remembers its hand relative to others.

**OI doesn't give it.** In a one-to-one whole a hidden state may well remember. This is where the reconstruction and OI touch most directly: *the whole forgets nothing, and yet a fully known cell must not show that it remembers.*

### What the conditions hide

- Condition 1 contains *one bit per cell*: a cell can't be half known. It isn't local tomography in disguise, since real quantum bits meet it and lack local tomography. But its hidden part carries that result.
- Conditions 3 to 5 are exact and speak about the visible cells. OI gives neither.
- A quiet start other than a, a′ gives the recorder a second preferred question.

**With errors.** If all conditions hold up to ε, exactly round cells with two numbers are impossible for ε below about 0.8 % (`ROBUSTNESS.md`). The whole theorem survives small errors in this sense: for every number of cells and every wanted accuracy there is a size of error below which only quantum tables remain (paper, 2; no numbers).

**Not explained.** Why the conditions hold. None is on the framework's list of assumptions (Main §4.5), and none has been derived from it.

**Known relatives.** A full turn becomes visible once something decides whether it happens (Aharonov and Susskind); phase kick-back and its general form (Lee and Selby). Local tomography is assumed in most reconstructions: Müller's lecture notes (arXiv 2011.01286), Krumm and Müller on circuits whose bits are balls (arXiv 1804.05736); Niestegge (arXiv 2001.11421) discusses a weaker form. A short search found no derivation of this kind. Novelty isn't claimed.

## 2. What an embedded observer can't come to know

Take cells of two bits (q, p). Two questions of one cell are *complementary* when each asks for one of them. For linear functions of all bits there is a form that says which pairs are complementary. Knowledge is *balanced* if no complementary pair is known.

**Statement.** If each step of a one-to-one law keeps the form, and may depend on programme bits and on memory cells that were consulted and whose partner bits are never used again, then a balanced start stays balanced, for every apparatus of every size. (paper, 2; core without memory: **Lean**, `Conserves.balanced`, `protected_rest`; the XOR lattice step satisfies the hypothesis: `lattice_conserves`. The step that copies a value without back-action breaks it: `copy_breaks`.)

**So the same physics yields both kinds of observer.** One uniform law, one experiment (computed exactly):
- A recorder whose partner bit starts fair: learns one answer, and the other becomes a coin. All 14 readings of the machine agree with a quantum calculation.
- A recorder that starts with both bits known: learns both complementary answers.

The difference is the start, not the size of the apparatus. The number of cells with both bits known can't grow under the law, so from a balanced start the forbidden observer never forms.

**Limits.** This is an exact statement about certain knowledge in worlds of bits. It protects a restriction that the start already contains. Why the start is balanced isn't explained; a one-to-one law keeps balance but can't create it.

## 3. Hidden local parts with free choices can't do it

**Statement.** Suppose each run has a hidden state, chance is ignorance of it, each answer depends only on that state, the cell's own question and local chance, and the choice of question doesn't depend on that state. Then no world meets the conditions of result 1, nor those of the earlier theorem. **Lean**, with finitely many hidden states: `five_not_local` for the five conditions (cells with at most three numbers), `gradual_not_local` and `facts_not_local` for the older lists.

**Stronger form (paper, 2).** Three things can't stand together: exact questions for every boundary state; a perfect record; one visible link between complementary questions, however weak. Undoing isn't needed for this. Limits of ever larger wholes don't help.

**With additive laws the gap is wide (Lean, `additive_gap`).** From a balanced start, additive laws and additive readings give correlations 0 or ±1 only, so a Bell value is at most 2 or at least 3. The quantum value 2√2 never occurs, whatever the wiring.

**Consequence for the programme.** The manuscripts already give up one of these assumptions: the answers may depend on the distant choice, without a usable signal (Main §3.3, hypothesis H-Bell there: a hidden influence at a distance without a usable signal). Result 3 shows that this isn't only needed for Bell experiments. It is needed for the reconstruction conditions themselves.

**How much influence (paper, 2).** For a Bell value S the share of hidden states with a dependence on the distant choice is at least (S−2)/2, about 41 % for the quantum value; this bound is best possible.

## 4. Decisions without a trace need endlessly many states

**Statement (Theorem D).** Take one question with a single certain "yes" state a and a single certain "no" state a′. Suppose:
1. a second question, with certain states n and n′, has the same even mixture: ½(a+a′) = ½(n+n′), and the first question is even on n and n′;
2. a contact records the first question on a ready recorder;
3. a further cell can *decide* whether that contact happens;
4. where nothing is recorded either way, the deciding cell keeps no trace: n and n′ can still be told apart with certainty.

Then the states of the cell in the plane of these four points fill exactly an elliptical disc. So there are infinitely many sharp states, and no finite list of complete states is possible. (paper, 2: a second author built the same filters from the bare statement, needed the text for two steps, and confirmed every line.) **Lean**, in the frame, without exact questions for other states and without single-cell readings that find everything: no finite list (`Decision.not_finite`). A decision that can be undone satisfies condition 4 (`not_finite_of_undoing`). Quantum bits with the doubly controlled flip satisfy every hypothesis (`decision_holds`). The disc itself is on paper.

**A second proof.** Another author, working independently, reached "infinitely many sharp states" by a different road, without the word "even" in hypothesis 1. It needs one more assumption: every function that is affine and between 0 and 1 is a possible reading.

**Every hypothesis works.** Dropping one admits a finite world: a classical cell with three states (1), toy cells without decisions (3), toy cells whose decision leaves a trace (4).

**Not used:** single-cell readings that find everything, strong links, roundness, continuity of laws. **Real quantum bits also satisfy it**, so it explains the continuum, not the number three.

**Meaning.** A world whose cells have finitely many hidden states can have such decisions only approximately (`ROBUSTNESS.md` gives the bound). Hardy showed in 2004 that one quantum bit needs infinitely many hidden states; here the reason is a decision about a record, without quantum theory as an input.

### What it may replace

**Theorem T** (paper, 2). Assume the frame and
1. readings of single cells find everything;
2. one exact question with answers a, a′, and a cell that isn't a classical bit;
3. laws of one cell that can be undone take a to every extreme state;
4. one bit: these laws leave ½(a+a′) unchanged;
5. one record contact for this question and one decision about it that can be undone.

Then n cells are n quantum bits. Exact questions for all other states, their records, unlinked cells, strong links and balanced questions are conclusions, and no continuity is assumed. Each hypothesis is needed: without the first, real quantum bits survive; without connection, a quantum bit with an extra idle state; without one bit, three-level quantum systems; without the decision or its undoing, toy cells with six states.

Compared with result 1: a decision instead of a gradual record with a quiet start, and single-cell readings that find everything instead of unlinked cells.

**Known before.** The doubly controlled flip with one change of basis is universal for real quantum circuits (Shi; Aharonov); Theorem D is a version without Hilbert space. Controlled laws in general theories were studied by Lee and Selby ("Generalised phase kick-back", New J. Phys. 18, 033023, 2016). Reconstructions that assume continuous reversible laws: Masanes, Müller, Pérez-García and Augusiak (arXiv 1111.4060) and others. A short search found no source that derives the continuum from one controlled record; that isn't proof of novelty.

## 5. Undoing carries real weight

- **Needed.** For every m ≥ 4 there is a world of cells with m numbers that meets exact questions, unlinked sharp cells, single-cell readings that find everything, "alike alone, alike in company", three balanced questions, and perfect records for every sharp question which link strongly and after which the cell can be fully given back. It isn't made of quantum bits. What fails is a way back from *every* state of the pair; from the known ready start there is one. **Lean** (`undoing_is_needed`); on paper (2) for m ≥ 3.
- **Getting the cell back isn't undoing.** In that world the cell returns, but which start the recorder had is lost.
- **How little is enough (paper, 2).** With exact questions, single-cell readings that find everything, half turns, and *one* question whose record can be reversed from two opposite recorder starts by the same law: m = 3 and n quantum bits. The last step, from pairs to n cells, is the least checked.
- **Where could undoing come from? (paper, 2)** (i) If one finite apparatus serves every number of uses and its visible law never changes, that law can be undone. (ii) If after the contact the apparatus always ends in one and the same state, too. (iii) Size alone gives nothing: there are apparatuses with any number D of hidden states in which a record looks lost for D−1 uses and then returns.

So undoing means: *the rest of the world has learnt nothing*. OI gives undoing of the whole, not of the visible part.

## 6. Protection and decision pull against each other

In worlds of bit cells a one-to-one law on at least two cells that keeps every balanced state balanced is additive (paper, 2; all maps on two cells computed), and an additive law can't let one bit decide what another does (**Lean**, `LinearGate.no_choice`). So in this class a law that lets a record decide does not protect against every later use. Something must stay out of reach. **A uniform rule that does both was built** (computed; confirmed by a second author's program): records decide, the apparatus renews itself, nobody within reach knows both bits, and the readings agree with a quantum calculation. Balance and safe decisions there have one source: an unknown outside that doesn't come back. Both the supplies and the consulted records must meet it. The rule only brings balance in; it can't create it. Details in `AUTONOMY.md`.

Results 4 and 6 fit together. Worlds of bits can't have full protection and decisions. Quantum bits have both, and pay with endlessly many sharp states.

## 7. "Alike alone, alike in company"

Local tomography, that readings of single cells fix the state of a group, is equivalent to a statement about procedures: two random mixtures of procedures that agree for a free cell agree for a cell in any company. **Lean** (`alike_iff`). With exact questions and records seen of a whole that reaches all its states, it leaves n quantum bits (**Lean**, `bits_of_company`). By itself this is a rewording. Result 1 gives the reason: two cells can't share a tag that single cells never show, because a third cell could decide about steps that only the tag would feel.

### Can hidden tags fade?

A *hidden tag* is a difference between two states of a group that no reading of single cells shows. (paper, 2.) Under exact questions, records, unlinked sharp cells and one strong link, **a hidden tag can fade without a visible trace exactly when a cell has three numbers**. With two, the tag carries the link: any process that can't be seen on single cells leaves a fully linked state exactly as it is. With three, one coin that decides between "nothing" and "a half turn about each of three axes in a row" removes every tag. This is a second reason for three numbers. With records that have quiet starts, result 1 says more: there are no hidden tags to begin with.

## 8. Signals and complementary knowledge: related, not the same

(paper, 2.) Take a pair with a hidden influence at a distance and no signal on average.
- **For a pair that is linked as strongly as its size allows, balance forbids signals:** a record that keeps the link and is balanced can teach nothing about the hidden state.
- **For weaker links, or after a reading that disturbs the link, it doesn't.** There is an exact example with bits: only the sum of the two answers is known, everybody's knowledge is balanced, yet someone who learns one answer beforehand makes a perfect signal possible.
- **The other direction holds:** if no record that is independent of the choices ever permits a signal, then nobody foresees the answers of a fully linked quantum pair better than a coin. With errors the bound weakens gently.
- **Price of a signal:** at the quantum value, 4.3 bits of the *right* knowledge would be enough for a certain signal. Other knowledge gives none.

So H-Bell needs a further clause: no record inside learns which way the hidden influence points. As it stands this clause restates "no signals"; it is not an explanation.

## 9. Surroundings

See `FORMATION.md`. The reconstructed claim about the threshold 1/2 is not right as it stands: its first half is false, its second only in the strong reading "the surroundings fix the past". A corrected statement holds: a late flip can be read from the whole noiseless field exactly when the sum of squared biases over the sites to which it spreads diverges; for the rule studied this gives 1/2. Selection among observers never rewards keeping the past for its own sake, but may favour the same surroundings for another reason.

## 10. A test that singles out three numbers

(paper, 2 for the bounds, except as noted.) Given single-cell readings that find everything and half turns, let someone make one of three choices on cell 1 of a linked pair, then read both cells together. A mean success above **8/9** excludes every number of numbers per cell except three; quantum bits reach 1. A contact with visibility above 5/6 is enough. The bound excludes also all even m, and every odd m from 5 on. It is not new physics: quantum theory passes. It is a sharp way to see which number nature uses.

## What didn't work

- No derivation of any of the five conditions from the framework's assumptions (Main §4.5).
- No law was found that does everything at once without amplitudes put in. Decision, renewal and restricted knowledge were joined in a machine, but without Bell values above 2. A whole with all statistics exists, with the amplitudes and chances written in (`WHOLE.md`).
- Persistent resolution, the earlier separate line of work, doesn't give any of the conditions. Its unbounded range even conflicts with "finitely many numbers per cell" (`MAP.md`, part C).
