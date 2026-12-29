# LEAN, round N8
All three parts are done. Every file: rc=0, no `sorry`, no `native_decide`, only propext, Classical.choice, Quot.sound.

## Checked by the kernel (LEAN)
**Join.lean** (digits mod 3; on top of KickBase = N7/LEAN/Kick.lean, byte for byte, and CycleBase = N7/MAIN/Cycle.lean with the law imported; both rebuilt by me).
`Cycle.repairs_and_protects m`: one law, one start, both strengths.
Start: five cells, one probe, 4m+5 tokens. The block's four combined digits and the probe's x are 0 and known. Open: the protected pair (x, p), four spare digits, the probe's p, all token digits.
- (a) After ANY m single shifts, one before each cycle, and any question Q, the plan ends with five facts whose sum is exactly P or X - 2sP of the start (X = x, P = -p). All facts before tell only the shifts. The cycles aren't told the shifts.
- (b) For EVERY plan with these contacts, any history h, any guess g of (x, p): right in at most 1/3 of the starts that fit. So at most one of the two digits becomes a fact.
- `start_good`, `code_keeps`: the code start is a good block, and the code keeps the form.

**Drain.lean** (any finite set of M states, any rule for answer and next state, any strategy; answers of any kind).
- `runs_dry`: if along a history each of the first m answers that came had share at most θ of the states still fitting, then M·θ^m ≥ 1. `runs_dry_log`: m ≤ log M / log(1/θ).
- `some_answer_expected`: if M·θ^m < 1, then in EVERY history (not only in some) one of the first m answers had share above θ beforehand.
- `digits`, `digits_expected`: M = q^N, θ = 1/q: at most N evenly uncertain readings; among any N+1 one answer was likelier than 1/q.
- `any_doubt`: if any doubt at all counts, the bound is only M-1 readings. For N digits that is q^N - 1, not N.
- Reached: two bits give two even answers (`reached`); four states give three doubtful answers in a row (`reached_slowly`).
- Control: an endless row of digits never runs dry (`control_endless`).

**Undo.lean**
- `undone_by_repeating`: finitely many states, one-to-one contact c: some k ≥ 1 with c^k = 1 and c^(k-1) = undoing.
- `reading_without_trace`: with free copying of the fact, contact + copy + k-1 contacts writes the fact down and leaves all else as it was. No undoing is offered, only repeating.
- `one_round`, `two_rounds`: count mod T, any start count: T showings make exactly one exchange, 2T bring p and the token digit back (the fact c has then grown by 2x).
- `both_digits`: 3T showings of ONE token and one turn make x and p both facts. So the limit (b) fails for a count that comes round.
- `both_digits_without_trace`: finite digits, count mod T, two notebooks: x and p both written down; pair, token and count exactly as before.
- `never_returns`: whole-number count: any succession of contacts that never lower the count, with at least one showing, never returns to its start state. `shows_never_undone`: no number of further showings undoes one.

## What follows, and what doesn't
- θ matters for "constant, linear, exponential": even uncertainty lasts at most N readings for N digits; doubts as small as 1/M may last up to M-1 readings. So exponential life is excluded in the even sense, not in the weak sense.
- "Share" means: all starts equally likely. "Known" in Drain means share above θ, not certain.
- Drain says nothing on stores that grow or are fed from outside, nor that the digits read are the protected ones.
- `never_returns` says that the STATE doesn't return; it does not prove by itself that p can't be had. That is (b) in Join.

## Modelled, written in by hand
- The contacts of KICK, tokens that act once, one shift at most before each cycle, no fault inside a cycle, clean combined digits, perfect gates; the code table (found by a program, checked here by the kernel).
- Undo: `Pair` is one pair and one token with an explicit count; Kick.lean has "used token does nothing" instead. That the two agree for an unlimited count is by hand. The copying contact is assumed free and exact.
- That "uncertain answer" is the right reading of observational incompleteness is an interpretation, not a theorem.
