# LEAN, N16, first return: what stands now
Labels: LEAN = checked by the proof checker; ALL CASES = complete search by my program, not by Lean.

## 1. Question to question (two cells, separate questions fix the state)
**Picture.** Each question after the act is written by a question before it, up to a sign. Written by hand: x1 stays, x2 -> x1x2 and back; with Z1 also p2 stays, p1 -> p1p2 and back. The turn exchanges x and p; it may reverse y or not. Starts: one definite question per cell. Demand: no negative chance after any word of acts.
**Rule used.** Two questions and their product, asked together, are fine exactly if at every start none, one or all three are fixed, in the last case with sign product +1. (Paper, short.)
**With Z1** (ALL CASES; the search visits every map that isn't excluded by a word):

| Turn | copy in one direction | copies in both directions | three alike cells |
|---|---|---|---|
| reverses y | 4 laws | the same 4 | **1: quantum** |
| leaves y | 20 laws | 4 laws | **1: ordinary digits** |

- The four laws differ in signs only: y1 -> ± y1p2 together with y2 -> ± x1y2 (same sign), and p1x2 -> ± y1y2.
- Of the 20, sixteen send y1 or y2 to other questions, for example y1 -> p1x2. They fail as soon as the copy may also be used the other way round.
- Three cells: for each of the six excluded laws the program found three copies in a row that lead to a negative chance. The two survivors showed no fault in about 1,500 tables; that they never do is known on paper (definite digits; Pauli rule).
- **Without Z1** there are many more laws for two cells (search not finished: at least 112 with a reversing turn and both directions). For three cells not tested.

**Lean:** not finished. The search certificates exist (3,000 short tests), but the proof checker hasn't got through them in the time given. So this section is a program result.

## 2. General linear contacts
**The claim is wrong for one contact.** "x1 and p2 stay, so x1p2 stays" is only forced for starts in which x1 or p2 is definite. Example: the quantum contact, changed only by x1p2 -> x1p2 + 2e(p1x2 + y1y2). It gives no negative chance at the 36 starts, for |2e| <= 1. It is reversible and even undoes itself, so repeating it does no harm either.
**So "reversible" and "bounded when repeated" don't repair it.** The turns have to be used between the contacts. PROVED (paper, short; not in Lean). Whether all words with turns force it: open here.

## 3. In-between cells and ordinary digits
Definite digits x, p, y = xp: x + p <= 1 + y, so r <= 1/2 for y even. This was in effect already in Lean last round (table of three answers with product +1), as was the table for two quantum cells with r = 0.707. No new file.

## 4. Give and take limits links (`Mutual.lean`, card 2; LEAN)
See REPORT-2.md. It compiles without gaps.

## What is put in
That separate questions fix the state; which questions go together; one definite question per cell as start; the prescribed rows; alike cells, so that the contact acts between any two and in both directions.
