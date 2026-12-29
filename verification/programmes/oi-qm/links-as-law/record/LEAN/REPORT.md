# LEAN, N14: two signs only, no reversal for odd numbers, and what "no signals" needs
First return. Four files, no errors, no sorry, no native_decide, only propext, Classical.choice, Quot.sound. 87 of 270 processor seconds. Everything under "Result" is LEAN; everything under "By hand" is not.

## C1. A finite reversible world with free notes is classical (`Reversible.lean`)
**Result.** Finite number of hidden states, any starting chances. B's acts are one-to-one; A's act may be any change, also far away. B may repeat acts, and remembers results outside the world at no cost. If B's chances never depend on A's act, for any list of acts of B, then *every* game has at most its classical score (`classical_score`). So S <= 2 (`bell_two`) and at most 8 of 9 in the game of nine questions (`nine_questions`).
**Why.** B repeats an act until it is undone, then asks the next question (`all_answers`). So B can read all answers of one state. If their chances don't depend on A, they are fixed answers.
**Controls.** With a signal the same class reaches 4 (`control_signal`); without a signal it reaches 2 (`control_two`).
**Three ways out, each a premise:** results cost something (notes are cells that get undone too), or fresh hidden digits never run out, or "no signals" is only demanded for a limited time or number of acts.
**By hand.** That B's undoing is an act observers really have; that the time needed (possibly enormous) is allowed. For a law in space, a signal after light has arrived is no violation. C1 asks for no signal ever, so it doesn't exclude such laws. It also doesn't cover worlds where all notes are cells.

## C2. No signals for every adaptive plan, from the law alone (`Absorb.lean`)
**Result** (`no_signals`). Each act uses one fresh hidden digit. Four conditions on single steps:
1. acts of both sides keep the secret digits evenly spread, whatever the result;
2. B's results depend only on B's own part;
3. on B's part, an act of A is one of a list of changes;
4. *absorption*: at B's next act, each such change looks like a mere relabelling of secret digits, up to another change from the list.

Then B's chances are exactly those with A doing nothing: any number of rounds, both sides deciding by all their earlier results, waiting allowed.
**Example** (`lawAB`, `lawBA`, `value_four`). 32 states: is the link present, two answer digits per side. Asking q reads digit q, replaces the other by a fresh digit, and, if the link is present, adds q to the far digit 1 and cuts the link. No signals in either direction, for every plan. **S = 4, whoever asks first.**
**Control** (`control`, `control_no_law`). The same law without replacing the other digit: B, asking 0 then 1, sees A's choice with chance 0 against 1/2. So no choice of relabellings meets the four conditions.
**Meaning.** The conditions explain secrecy, not the value: S = 4 passes. They are sufficient, not shown necessary. The far kick is written into the example; this is influence at a distance that can't be seen, not a law in space.
**By hand.** Fresh digits: an endless supply is assumed. By C1 a finite reversible world with free notes can't supply S > 2.

## A. Exactly two laws for two-valued cells (`Two.lean`)
**Setting.** 15 questions of two cells, 15 triples that can be asked jointly (`table_complete`, all cases). A law gives each triple a sign. "Contact rule": a contact keeps the products, up to renaming yes and no of single questions.
**Result.**
- If both turns and the pairing contact obey the rule, all ten squares of nine questions have the same sign (`one_sign`).
- The law is then the ordinary or the quantum one, up to names (`two_classes`). Both occur and differ (`both_occur`).
- Definite results for all questions exist exactly without reversal (`definite_iff_no_reversal`).
- **Any number of cells** (`all_pairs_alike`): if all turns and all pairing contacts obey the rule, either every pair is ordinary or every pair is quantum. No mixture. (Three contacts exchange two cells: `three_contacts`.)

**Control** (`control_third`). A law with a sign on the triple x1, x2, xx only is neither. So the contact rule is needed.
**By hand**
- Results of jointly askable questions multiply up to a sign that doesn't depend on the state, and asking twice gives the same. A state-dependent link law must first be shown to have this.
- Which questions are jointly askable is the usual pattern, put in from the start.
- "Copy, add, undo equals direct" as "products are kept up to names" is a translation.
- The quantum law is given by the rule i^(xp) X^x Z^p, not by matrices.
- Questions about three or more cells at once aren't classified, only all pairs.

**Meaning.** The reversal is ONE bit for the whole world. The contact rule doesn't say which value; nothing here picks quantum.

## B. Odd number of values: no reversal (`Odd.lean`)
**Result.** For every odd d and any number of cells (`odd_definite`): choose any digits x, p for each cell. Then all questions have definite results that fit the Heisenberg products of all jointly askable questions. For one cell the result of (a, b) is a·x + b·p - a·b/2, so y = x + p is shifted by one half. The phase is half the "spoiling" plus a renaming (`phase`, for any ring where 2 can be divided by).
**Control** (`two_values_impossible`). For d = 2 and two cells no such results exist.
**By hand.** Only the Heisenberg kind is treated; other sign laws for odd d aren't classified. Definite results for products don't mean definite worlds for all states.
**Meaning.** The reversal is tied to an even number of values here. A cell with an odd number of values can't deliver it with simple contacts.

## Expectations (SHEET.md, hashed before)
All came out. Better than expected: in A the same sign for all pairs needs no extra assumption about exchanging cells. The number 32 of laws without a contact rule comes from a small count outside Lean (unmetered, seconds).

## For the plan
C1 marks a class with a proof: finite, one-to-one, free notes, no signals ever. BUILD's law must say which way out it takes. The stop rule isn't met: three ways out are open.
