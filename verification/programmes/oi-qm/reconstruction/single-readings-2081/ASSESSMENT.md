# Round 4: why should readings of single cells reveal everything about a group?

## The answer
Round 3 assumed: if two states of a group of cells differ, the difference shows when each cell is read separately and the answers are compared. We call this *single-cell readings are enough*.

**There is still no physical reason for it. But it can be replaced by a statement about recorders, together with two general rules (result I below):**

> No recorder works perfectly from every fully known starting state.

The observer knows the start and may choose the final question accordingly. A recorder that shows the answer from each such start, for example by staying as it was or being reversed, would break the statement. In quantum bits no such recorder exists. In the two known *rivals*, real quantum bits and world T, one does. A rival is a world that meets the other conditions but breaks the assumption.

Given the other conditions, the statement and the two rules give single-cell readings that are enough for groups of any size. They also give the blank recorder, an odd count of numbers for a cell, and principles 4 and 6 of Round 2 (paper, checked by both critics separately; critic K2 found a proof before reading the investigator's).

**What this is worth.** It isn't an explanation. Being an observer inside doesn't imply the statement: observers in both rivals work well and break it. For a cell that isn't a classical bit, the statement and the old assumption are equivalent once everything else is granted. The gain is that the main statement concerns one cell and its recorder, and that one perfect counterexample would refute it. The price: it covers every recorder that can be built, however complicated, so it is as strong as a law of nature, and one of the two rules still concerns groups.

**Two facts that experiments can show may take its place** (result V, paper, both critics): contacts can make links stronger than chance, and a cell has three questions that each leave the other two at 50:50.

No statement in this round passed all six tests for an explanation. Both critics agree.

## Words
- A *cell* is the smallest system. All cells are alike. Its state is described by a *count of numbers*: three for a quantum bit, two for a real quantum bit, one for a classical bit.
- A *mixture* is a state in which chance decides between two different states. A state that isn't a mixture is *fully known*. A *sharp* state is a fully known state of a cell.
- A *sharp question* is an exact yes/no question of a cell. The state with a certain "yes" and the state with a certain "no" are *opposites*.
- A cell is *free* if it is linked to nothing else. A *law* is anything that can be done to cells. A *helper* is a further cell that takes part in a contact.
- *Statistics* are the chances of all answers, also compared between cells.
- A *contact* lets a cell and a second cell, the *recorder*, act on each other. It makes a *perfect record* if the recorder afterwards shows the answer with certainty. A *blank* start of the recorder is one from which it records nothing.
- Two cells are *linked* if their joint state isn't just one state for each.
- Two sharp questions are *balanced*, and their states at *right angles*, if a certain answer to one leaves the other at 50:50.
- A *half turn* about a sharp question keeps its two certain states and reverses everything at right angles to them.
- The *Bell value* measures the strength of links: at most 2 for separate cells and mixtures of them, at most 2.83 in quantum theory.
- Cells can be *regrouped* if brackets and order in a group don't matter.
- *Real quantum bits* are quantum bits described with real instead of complex numbers.
- *World T* consists of bits in which the sign plus or minus is replaced by a direction. Its count of numbers is the number of dimensions of the space for that direction, 2 or more. Its pairs carry a hidden direction that single-cell readings miss.
- *Lean* marks a proof checked by a computer program; *paper* marks a written proof.

**The six principles of Round 2.** 1: every sharp state has an exact yes/no question of its own, with one opposite state. 2: each such question can be recorded, from one start perfectly and from another not at all, and the contact can be undone. 3: a sharp cell is linked to nothing. 4: a sequence of half turns that does nothing to a free cell does nothing to a linked one. 5: a contact acts on a linked pair as on a pair alone. 6: some half turn of a cell is one step done twice.

**Common ground of the results below.** Principles 1, 3 and 5; and for every sharp question a contact that keeps its statistics, records it perfectly from at least one start and can be undone, also when the cells are linked. No blank start is assumed. Quantum theory and complex numbers aren't assumed.

## What can replace the assumption

| | Added to the common ground | What follows | Status |
|---|---|---|---|
| **I** | *No recorder works from every fully known start.* Two rules about the world: everything that happens is made of contacts and changes of single cells, and every contact can be undone, also when the cells are linked; two states that no single-cell reading ever tells apart, after any contacts and with any further cells, count as the same | single-cell readings are enough, for groups of any size; blank starts; an odd count of numbers; principles 4 and 6 | paper; both critics |
| **II** | *No recorder works from every fully known start*, and principle 4 | the same | paper; critic K1 |
| **III** | *Fully known states of a group differ in single-cell readings*, and a halving condition: reversing everything at right angles to one question is one step done twice | the same | paper; critic K2 |
| **IV** | A blank start for every question, *fully known states of a group differ in single-cell readings*, and *no sequence of half turns turns every state into its opposite* | the same | **Lean** |
| **V** | *Two facts that experiments can show*, see below, and the two rules of I | the same, and three numbers | paper; both critics; one found the main step independently |

For I to V, n quantum bits then follow by the theorems of Rounds 2 and 3, if the world is made only of these cells and they can be regrouped.

**Conditions that must not be left out.**
- In I and II "no recorder" includes recorders built from several contacts, contacts used in either direction, limits of long sequences, and helper cells that come back unlinked. For the simplest contacts alone the statement is too weak: real quantum bits can meet it.
- The second rule in I has content. It says that a group has no special joint reading: whatever can be learned about it is learned through contacts and single cells. Real quantum bits and world T meet both rules, so the rules aren't the old assumption in other words. But the second rule is a mild form of what is to be shown, and a group with an extra joint reading would break the theorem.
- In III and IV the statement about fully known states is asked for groups of every size. Pairs are enough if the second rule of I is added (paper).

**Result IV in Lean.** In a world made only of cells that can be regrouped, the three conditions in IV give principle 4 and an odd count of numbers, then single-cell readings that are enough, then exactly the states of n quantum bits and the probabilities of all readings made cell by cell. In such a world IV and the three conditions of Round 3 are equivalent, so neither list is stronger.

IV puts three conditions in place of the old assumption. The blank start already excludes world T. It isn't known whether the statement about fully known states is needed beside it. In III, which has no blank start, each part is needed: one excludes world T, the other real quantum bits.

**The six principles and the three conditions are also equivalent** in such a world (Lean). Round 3 had shown one direction. Single-cell readings that are enough are therefore no extra price compared with Round 2.

## Which statement excludes which rival

| Statement | Quantum bits | Real quantum bits | World T | Classical bits |
|---|---|---|---|---|
| Single-cell readings are enough | true | **false** | **false** | true |
| No recorder works from every fully known start | true | **false** | **false** | false |
| Fully known states differ in single-cell readings | true | true | **false** | true |
| Reversing everything at right angles is one step done twice | true | **false** | true if the count of numbers is odd | true (nothing to reverse) |
| Nothing covert | true | true (for laws that can be undone) | **depends**: can be met with 2 or 4 numbers | true |
| Contacts can make links stronger than chance | true | true | **false** | false |
| Three questions, each leaving the other two at 50:50 | true | **false** | true from 3 numbers on | false |

*Nothing covert* means: a law, or a limit of laws, that leaves every set of separately prepared cells unchanged does nothing at all.

## Two facts that experiments can show (result V)
1. **Strong links.** One recording contact, applied to a fresh, fully known cell and a fresh recorder in a start from which it records perfectly, leaves statistics that no pair of separate cells and no mixture of such pairs gives. Links of this strength are what Bell experiments test. World T can't do this: its Bell value is at most 2 (paper).
2. **Three balanced questions.** A cell has three sharp questions, and a certain answer to one leaves the other two at 50:50. Real quantum bits have only two such questions.

With the common ground and the two rules of result I, these two facts give single-cell readings that are enough. Neither "no recorder works from every fully known start" nor "nothing covert" is needed then; both become conclusions. Fact 1 alone already gives blank starts and shows that a cell has two or three numbers, never more. Fact 2 only decides between two numbers and three. Real quantum bits are the known example with two.

- Fact 2 needn't hold exactly. It is enough that each of the 50:50 values differs from one half by less than one quarter. At exactly one quarter it fails: a real quantum bit has three questions that reach exactly this value (paper).
- Experiments with pairs from one source don't show fact 1. The link must be made by a contact that starts from two unlinked cells, keeps the statistics of the question, records it perfectly and can be undone. Controlled gates between quantum bits (one bit decides what happens to the other) do this, up to errors.
- To read fact 1 off an experiment one must grant that both cells were fresh and unlinked, that reading one cell doesn't influence the other and that no cases were selected. "Perfect" and "can be undone" are idealisations.
- To read fact 2 off an experiment one must grant that the system is a single smallest cell and that the questions are sharp. Two real quantum bits taken together do have three balanced questions.
- Fact 2 puts "at least three numbers" in by hand. Only "at most three" is derived.
- In place of the two rules one can also use principle 4, or the statement about fully known states. Some premise about hidden numbers is still needed; the two facts alone don't replace it.
- Neither fact follows from being an observer inside. They support the assumption; they don't explain it.

## What didn't work
- **The first conjecture is false.** "Nothing covert" and "a half turn is one step done twice" don't give the assumption. Real quantum bits meet both if the halving is asked only of what the answer does to the recorder: there a recorder is turned right round, which is a quarter turn done twice. So does world T with two numbers and a restricted set of turns. The halving in result III, reversing only what is at right angles to one question, is a different condition, and real quantum bits break it.
- **Hidden parts give no reason.** Suppose the hidden world is a list of local parts, one for each cell. World T is exactly such a world, in which no part influences another at a distance, and single-cell readings aren't enough there. Quantum bits can't be such a world. A hidden list without such influences is therefore neither sufficient nor necessary; with them it says nothing. The main point was published before (Centeno and others).
- **"A group is reached only through its cells, one contact at a time"** and **"every state can be made from separate cells by contacts, turns and mixing"** hold in both rivals, so they explain nothing.
- **"Observers who are far apart and compare notes do as well as joint ones"** is false in ordinary quantum theory.
- **"No perfect secret can be hidden from separate observers"**, asked of all states, is the old assumption in other words, if every reading that the states allow is available.
- **A reason for the recorder statement** was sought once ("a recorder must be made ready; an unknown start hides the answer"). It fails: the second half is true in both rivals too, and the first half is the statement itself.

## How it could be tested
- One recorder that works perfectly from every fully known start would refute the statement. No finite number of tests confirms it.
- For quantum bits there is a number. The cell gives "yes" or "no" with equal chance. Choose one of six starts at random, plus and minus for three balanced questions, unknown to the device. Afterwards ask the recorder the question of its start: "unchanged" counts as one answer, "reversed" as the other. Any procedure on quantum bits is right in at most 5 of 6 cases (paper; quantum theory is used). World T with three or more numbers reaches 6 of 6.
- No such inequality can catch real quantum bits, because everything they do can also be done with quantum bits. They fail differently: they lack three balanced questions.
- Network experiments since 2022 are often said to exclude real quantum theory. That holds only if two sources that were never in contact are described by states without any link; two preprints of 2026 dispute that this can be tested. We don't rely on these experiments.

## Labels
| Result | Label |
|---|---|
| I | sufficient condition. Given the rest it is equivalent to the assumption, so critic K1 calls it a reformulation; critic K2 calls it a weaker assumption |
| II | the same |
| III | the assumption split into two parts, each weaker by itself and each needed |
| IV | three conditions in place of the assumption; equivalent to it given the rest |
| V | sufficient conditions (K1); weaker assumptions that experiments can support (K2). Given the rest they too are equivalent to the assumption. The common ground and the two rules aren't observed facts |
| Six principles and three conditions equivalent | theorem about the two lists |
| World T with 2 or 4 numbers and a restricted set of turns | counterexamples to the first conjecture |
| World T as a world of local parts | counterexample |
| Reason why an observer inside must find single-cell readings enough | **open** |

## What is new, as far as a short search shows
Seventeen web searches, not a systematic review (`reports/B/LITERATURE.md`).
- Published before: the condition on fully known states and its truth in real quantum bits (Chiribella, D'Ariano and Perinotti, 2010); the argument that the count of numbers must be odd, with single-cell readings assumed to be enough (Dakic and Brukner, 2009); the quantum limit 2/3 for reversing an unknown quantum bit (Buzek, Hillery and Werner, 1999); worlds without strong links in which single-cell readings aren't enough (Centeno and others; Soltani and others).
- Close: Das Bhowmik and others (2021) connect the impossible reversal of a quantum bit with single-cell readings; there the impossibility is a conclusion, not the premise. That real quantum bits can be reversed and complex ones can't is in substance known (Chattopadhyay and others, 2005).
- Not found: the impossible reversal, or a statement about recorders like ours, used as a condition from which it follows that single-cell readings are enough.

## What stays open
1. Why should no recorder work from every fully known start? This is now the sharpest form of the question.
2. The conditions are exact. Nothing shows how far single-cell readings could fall short if records or undoing are only nearly perfect, as in every real device.
3. Is the rule "every contact can be undone" needed in result I? A pair of cells shows the danger; a complete world wasn't found.
4. Results I, II, III and V are on paper. The shortest part of I, about contacts with a blank start, could be checked in Lean.

Nothing here is adopted as a premise. Nothing shows that hidden information or being an observer inside implies quantum theory. Nothing from #2061, #2064, #2067 or #2076 was used.
