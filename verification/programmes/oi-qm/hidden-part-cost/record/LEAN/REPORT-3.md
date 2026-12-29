# LEAN, N12 card 3: undoing after copying
**All three items are proved.** `CopyUndo.lean` (part 1: LimitFromSignals.lean word for word, part 2 new), output `CopyUndo.out`: rc 0, no `sorry`, no `native_decide`, standard axioms only. 13.0 s for this card. Expectations first (`SHEET-3.md`, `.sha`): all held.
## Checked by the kernel (LEAN)
Right side: world X (everything its questions can act on, links and hidden part included), result cell, note. Asking b is a reversible step on (X, result cell); undoing is its exact reverse. The copy is any step on all three.
1. `undone`, any world, finite or not: if the copy leaves X and the result cell as they are, then after "ask b, copy, undo" both are exactly as before, and asking b' gives what it would have given alone. `holds_both`: if the copy is also right, the observer holds both answers.
2. `gentle_copies_local`: with a right and gentle copy, and no signal from the left to what the right side holds after "ask 0, copy, undo, ask 1", the normal Bell test gives |S| <= 2.
   `copying_must_act`, turned round: **|S| > 2, reversible questions, exact undoing and no signals for this plan => there is a state in which copying the result changes the world or the result cell.**
   Neither the source nor the left side is assumed deterministic: the premise is any law over (left result, state the right side finds), one for each left setting.
3. Controls.
   - `control_kick` (bits, pairing contacts, all cases): with the kick the observer ends with x and p + m, m = the note's unknown partner digit. The second answer is right for exactly one of the two values of m. Without the kick he ends with x and p.
   - `control_link`: the linked world with S = 4 and gentle copies. The normal test shows no signal, but this plan does. So the premise "no signals for this plan too" can't be dropped: gentle copies don't lower S, they turn it into signals.
## By hand
- Questions of the right side are reversible steps with all chance in the starting state; undoing is exact and available; the note stays outside while the question is undone.
- The left side has finished before the right side begins. Other orders aren't covered.
- X and the result cell are finite in 2 (sums), not in 1.
## Not covered
- How strong the kick must be: the theorem says only that the copy isn't gentle in at least one state. Nor whether it hits the hidden part or the result cell.
- Worlds where undoing is impossible or forbidden: there nothing follows.
- That a kick is ENOUGH for |S| > 2 without signals. The example in 3 has no Bell pair.
Nothing here says that OI or quantum mechanics is derived or refuted.
