# QX on line Q's second stage
Bridge, Parted and their imports recompiled, `check.py` rerun: no error, standard axioms (`check2.log`). Own addition: `Messengers.lean`. Numbers below are corrections to `REPORT2.md`.

**(a) Bridge: stands.** S ≤ 2 does follow. Capacity isn't hidden: the part of it that is used, one constant each for XX and ZZ, is premise 3 in the open. Unstated premises:
- each of the *four* questions X₁, Z₁, X₂, Z₂ must lead back;
- every push value can meet every occurring hidden state (`Hid.ok`);
- the far acts come first, and the far answer doesn't depend on what the near side asks later;
- the hidden state holds everything a near contact reads or changes, links included. In the ledger that is the shared ledger, not "near contents". Export can therefore also go *to the far half*.

*Settings:* Lean lets the chances of the courses depend on the far setting, so only independence of the near setting and of the other pair is used. *Openness* isn't used in the proof, but it is a field of `World`, so the Lean statement carries it. Fresh cells of *unknown* content don't help here either: by the count in `no_reversible_without_blanks`, premise 4 then holds.

1. Old: "4. every occurring hidden state of the near halves can be reached again by asking X or Z on one half;" → New: "4. every occurring hidden state (all that the near contacts read or change, links included) can be reached again by asking X₁, by asking Z₁, by asking X₂ and by asking Z₂; every push can meet every such state; the far acts come first and the far answers don't depend on later near questions;"
2. Old: "⇒ with finitely many near contents, a contact on one half is not one-to-one: **asking overwrites or exports.**" → New: "⇒ with finitely many such states, a contact on one half is not one-to-one at any push that every state can meet: **asking overwrites, or exports into blank matter or to a far part that wasn't counted.**"
3. Old: "No capacity, no half-step, no openness." → New: "No half-step. Of capacity only the constant of this one line. Openness isn't used in the proof."
4. Old: "So everything between 2 and 2√2 must be paid for by overwriting or export, and everything above by giving up harmless joint questions." → New: "So, given silence, equal independent pairs and finitely many states, everything between 2 and 2√2 …, and everything above …" (rest unchanged).

**(b) Parted ledger: true as an explicit rule, not as a mechanism.** It is #2150's answer-sheet room without the walls, that is, stabiliser bookkeeping. Place doesn't occur in the law. "Parted" only says which joint questions nobody asks. Supplied by hand: one shared memory updated at once at any distance, the fair pushes, and that nobody reads the memory. The GHZ correlation is the sign table read out.
*Silence is sound*, adaptive choices included; waiting far sides are covered as acts that do nothing. **Messengers can now be covered for two places.** `Messengers.lean` [Lean]: silence holds even if the far side knows all near results so far. So restart the theorem at the moment of a far act: messages already on the way are fixed data, and the later near record has the same law whatever the far side does from then on. A carrier that changes sides counts as the receiver's from its departure [proof]. *Still missing:* three or more places with messages between them. Exchange is then needed only for a far act and a *later* near question, but `Law.ex` asks it for all pairs under one fixed division.

5. Old: "Messengers in between aren't covered by the theorem." → New: "Messengers and carriers changing sides between two places are covered by restarting at each far act [Lean `messengers`, proof, review]. Three or more places with messages aren't."
6. After "**Law:** linked carriers share one ledger, and a question updates it at once everywhere." add: "Place doesn't occur in this law. It is #2150's room without walls, not a mechanism."

**(c) The clauses: not complete, and not minimal.** Missing is the supply: fair pushes, unrelated to anything held, chosen by nobody. Three rows of the attack table break only that. Taken as contacts, the three clauses are separate: a kept copy, a returned push and a letter reader each break one. Taken by what a person learns, they are one. A kept copy or a surviving push shows *whether the question was open* (answer and push differ). So the one condition is: *nothing held near afterwards tells more than the answer.* The row "catching the overwritten note" is computed in `check.py` with the open/settled flag, so it isn't independent evidence.

7. Old: "With these clauses the theorem applies; without any one of them there is a message. All three are supplied, not derived." → New: "With these three clauses, a fresh fair supply unrelated to anything held, and the immediate update, the theorem applies. Each clause dropped alone gives a message. All are one demand: nothing held near tells more than the answer. All are supplied, not derived."

**(d) World Z** fails **three** of five rows: the two-use test (4 of 4 is outside the quantum value just as a miss is), 1,1,1,½, and joint questions. "Side by side" isn't a pass but the reason S = 4 remains. GHZ passes by wiring three S = 4 pairs. The 1,1,1,½ line in `check.py` compares typed-in numbers; the value is right (¾ − ¼), but it isn't a count.

8. Old: "| two-use test | wins 4 of 4; quantum 79 % | overshoots |" → New: "| two-use test | wins 4 of 4; quantum 79 % | **fails:** overshoots |"
9. Old: "So in Z silence itself forbids them." → New: "So in Z, at S = 4, adding them breaks silence." (The one-bit condition is sufficient for silence, not shown necessary.)
