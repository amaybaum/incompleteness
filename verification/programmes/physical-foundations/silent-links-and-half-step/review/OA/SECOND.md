# Opponent OA, second reading: the corrected world W (folder S4c)

*One AI participant, not the author. Nothing adopted.* Sought: one far act that changes a chance beyond 2 places per tick; one program where the prose and the code differ; one item written in but not listed.

**Verdict.** I found no signal. The law, S = 14/5 and the speed 2 stand. The silence theorem is right once one word is made precise (N1). The list of what is written in isn't complete yet (N1, N2). E8 and E9 are still open in S2.

## 1. E1 to E9
| | State |
|---|---|
| E1 order of moves | repaired; the full row and all crowded cases are silent |
| E2 start | repaired: start condition 1, kept by the law |
| E3 argument | repaired; the theorem states finite ordinary speed and blind rules |
| E4 copying | listed; but the list needs N1 and N2 |
| E5 addresses | repaired: signed distances; both halves may move in one tick (1,600 crowded ticks, right partners each time) |
| E6 Lean | repaired: claims match the statements; but see N3 |
| E7 | repaired: list world removed, renaming of questions stated, columns without a last cell |
| E8, E9 (spread law, S2) | **not done.** S2's report is unchanged: "isn't nearly the whole world" and T1 without "at different places" |

## 2. New points, with corrections
**N1. The distance column is missing from prohibition 2.** *Places:* section 3 table, section 4 first condition. The law keeps "content" and "distance column" as separate cells. A contact that shows the column would signal in one tick: it changes if the far partner moves, and it vanishes if he is asked [finite]. *Correction:* "no contact shows or copies a content or a distance column", and in the theorem "reaches contents, distance columns and digits only through the two tests and the moves".
**N2. Writing is missing too.** If B may ask at any distance and A may overwrite his own half with +z, leaving the far half as it is, A's next answer is + always or in 1/2 of the runs, according to whether B asked [finite]. Such a contact also breaks start condition 1. *Correction:* "shows, copies, **sets or removes**". My first review proposed the shorter wording; that was my omission.
**N3. The Lean step doesn't quite fit the proof.** `W.silent` asks that every act of A exchanges with every act of B. In W a carrier may be tested by B first, walk to A's side and be tested there. Then some pairs don't exchange, and the theorem can't be applied as it stands. The paper proof needs only that an outside act exchanges with *later* inside acts, and this is true. *Correction:* use the stronger form with numbered turns; it is proved in `Order.lean` [Lean, standard axioms]. The link from the cell law to its hypotheses stays on paper.
**N4. "Is it a function? Yes" is shown for finite chains only.** The endless chain has a sensible extra clause, and it agrees with long chains (five tests: open end and first records even and independent). But it isn't in the code, and one tick must then know that a chain never ends. *Correction:* claim the function for finite chains, or for finitely many carriers.

## 3. Attacks on the new clauses, all without a signal (exact)
- *Near/far search:* acts at one end or at both ends, readers anywhere else; sparse and full rows, chains, decisions, changed start records; the view shrinks by 2 places per tick. 21,096 runs in three searches: no change. My own model, written from the prose with carriers by name and tests in random order, agrees in 7,032 programs.
- *Controls:* the same search finds changes if 1 place per tick is allowed instead of 2 (9 of 2,769 runs), and signals if a far "linked or not" is visible (162 of 2,352).
- *A carrier claimed twice:* claims depend on places and commands only. A test, comparison or move of its far partner changes no chance near it.
- *Chains:* six tests joined by five links in one tick; changing or removing the first changes no record from place 4 on.
- *Judgement of moves:* a carrier's move depends on places at most 2 away.
- *Speed:* r = 2 is exact, also for long times: 20 places in 10 ticks with ordinary visible carriers.
- *Settings made inside:* own model gives S = 14/5 for each source record; settings are even and independent of it.
- *Proof steps 1, 2 and 4* checked by hand at both edges, also for general r: correct.

## 4. Is that all that is written in?
With N1 and N2: two start conditions, two prohibitions, and the list in section 6. The author says openly that both prohibitions come without a reason and that the shares are quantum theory in disguise. My main objection stays as it was, and the report now states it itself: **W shows that such a world can exist, not why the exposing preparations are out of reach.**
**Files.** `second.py` (engine, own model), `check2.py` (27 s, "all as expected"), `Order.lean`.
