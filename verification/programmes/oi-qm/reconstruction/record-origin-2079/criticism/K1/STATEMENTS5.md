# K1, fifth assignment (at most 10 minutes; end before 05:46 UTC; no new files in Lean needed)
A theorem was formalised after K2 confirmed its paper proof (K2/VERDICT4.md, 5.1-5.2). The compiler accepts it.
Files: CO/lib/R3/Clean.lean, Undo.lean, NoDice.lean (Recur.lean = general facts). Statement: structure `Clean`
(Undo.lean) and `no_dice`, `Plain.clean` (end of NoDice.lean).
Check, reading the statements line by line:
1. Does `Clean` say what its docstring says? Is anything about undoing, principle 3, 4, 6 or d hidden in a field
   (in particular in `known`, `known_beside`, `natural`, `ext`)? Is `known` an acceptable reading of
   "a contact adds no uncertainty, also in the limit of repetitions"?
2. `Plain.clean`: under exact questions etc. the two lists are then equivalent. Say how this must be reported (does "undoing is a
   conclusion" mislead?). What is the honest label?
3. Write the wording for the report (at most 120 words, plain language) and one sentence "what isn't explained".
Write K1/VERDICT5.md. Verdicts: CONFIRMED / CONFIRMED WITH CHANGE / WRONG / UNCLEAR, with the layer (Lean, paper).
Hand back at most 150 words.
