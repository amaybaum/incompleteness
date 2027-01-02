# Opponent of line O and of the Bell limit (OX)

**Answer.** Nothing falls completely. The selection, the record and the later act are right, also in my own program, which computes the raw rule in space. Two sentences are false as worded (1, 2), one central supply is not stated (3), and the "hand" result does not include the record (4). With the hand further away it does (5). The Bell theorem stands; one sentence about better instruments needs a condition (8).

Tags as in the common brief. "Raw" = rule computed from its definition at every cell (`raw.c`, `sim.py`; no code of line O used). Everything printed is in `check.log`.

## Verdicts
| Claim | Verdict | Evidence |
|---|---|---|
| Selection, one device, all endless streams | **stands** | Lean rerun, hypotheses read, no sorry, standard axioms. Raw: all 512 histories of 3 cycles at the smallest slot (4 ticks), also with random surroundings: 0 wrong |
| Question and answer leave together in one lane | **stands for signals in lanes** | Lean `readable`; raw at heights 1, 2, 17, 40. Fails for the hand as tested, see 4 |
| Second device acts for every plan | **stands, changed wording** (3, 6) | raw: all 128 cycles, all 16,384 pairs, 512 random runs of 4 cycles, 512 pairs with random surroundings: 0 bad |
| Endless chain: certificate + paper proof | **stands as [finite + proof]** | I found no gap that breaks it. Own lane program: 512 random runs of 120 cycles, 0 bad, shield conditions never broken. The widths 45 and 105 in step (ii) are printed by no program |
| Late choice, same world before | **stands** | `common_past` is about one device. Two devices, raw, by hand: the worlds first differ at the very slice of the flip (259) |
| Choice between two facts | **stands, with a limit** (7) | the fact signals are the same in both worlds; the question selects which carrier is met |
| "Reading disturbs" theorem | **theorem stands, sentence falls** (1) | hypotheses read |
| Equal number of answers is what makes reuse work | **falls as "must"** (2) | `and_all_words` |
| Additive laws, 6 of 8 | **stands** | for one cell and inputs loaded by superposition, as stated |
| Bell limit, rounded rule | **stands** | Lean rerun (Bell, Rounded, Needed). Actual rule, all of Z³, every q ≥ 1, any start law. Hypotheses not empty: `NotEmpty.lean` [Lean, new] fulfils all of them in the rule itself and reaches S = 2 |
| S = 4 counterexamples | **stand** | `locality_needed` keeps fair settings, A's distance and `SameRest`; `independence_needed` keeps both distances and fair settings. `counting_needed` is a table, not a world of the rule |

## Corrections to O/REPORT.md
**1.** Section 1. *Old:* "a signal whose presence makes any difference anywhere outside its column can't have run on undisturbed [Lean]. So reading always delays, stops, doubles or echoes the signal."
*New:* "take one signal alone in its column. If its presence ever makes a difference outside the column, the column can't show just this signal running on for ever [Lean]. The signal itself may run on without delay: in the AND device it does, and the trace is an echo sent back along its lane."
Section 4.2, *old:* "a signal runs up column (x0,y0) for ever, one cell per tick;" *new:* "column (x0,y0) holds one signal, which runs up for ever, one cell per tick, and never any other wrong cell;". *Add:* "So the theorem doesn't apply as it stands to a lane with several signals. It holds for stripes and for running signals. It doesn't contradict #2144: there a resting cell in quiet surroundings is copied twice and the original is kept."
Also, "The common reason for the earlier failures is proved" → "A disturbance by every reading is proved. That it caused the earlier failures is an explanation [proof, 4.3]."

**2.** Section 1. *Old:* "What makes reuse work is the code. Every cycle must produce the same number of answers, whatever the data." and "If the number of such disturbances depends on the data, a fixed timetable fails."
*New:* "If both partners come in lanes, one device works for all data, even if the number of answers varies (`and_all_words`, #2147). The code is needed for something else: a timetable fixed in advance, for a hand, a later reader or a second device. An equal number of answers per cycle is enough for that. That it is necessary isn't shown."

**3.** Section 6. *Old:* "after the start the lanes do. Each answer delays both partners alike. This was the only source of synchrony found; the first arrival in step is prepared."
*New:* "With one device the lanes keep the time after the start. In the chain they do not: the three streams are supplied at different spacings, 238 ticks for questions, 240 for facts, 242 for plans, so that all delays are made up in advance and every cycle lasts 244. This timetable for all cycles is part of the prepared start. With equal spacings no history gets an answer after the first cycle (0 of 512)." *Add to section 1, "By hand":* "the whole timetable of the three streams".

**4.** Row 10. *Old:* "Choice made by a hand near the device …: 0 errors in all 512 histories of three cycles."
*New:* "…: the right fact is selected in all 512 histories. But at the height used (5 cells below) the second signal is put in only after the echo has passed. It isn't delayed, so the lane does **not** record the answer in 448 of 512 histories. With a second device 297 of 512 runs go wrong."

**5.** *Add as a new row* [finite, raw]: "With the question hand 6 to 12 cells below the device, selection **and** record are right in all 512 histories (6 to 16 of the tested distances in the chain). Question by hand 10 cells below device 1 and plan by hand 50 cells above device 2, at clock times fixed in advance: 0 bad in all 16,384 pairs of cycles, and 0 of 512 with random surroundings. A plan hand within 20 cells gives a **false** act whenever the plan says yes only to answer 1 and the answer is 1 (1 cycle in 8): the first act delays the questions of the second half, not the plan." This is the strongest version of line O: late question, record, later plan, act, repeated. The hands aren't made of matter, so such a run isn't one free trajectory. In the lanes-only version it is, but there the "choice" already stands in the start state.

**6.** Section 5. *Old:* "An act at the first signal delays the second one once more, so a third reader must know the plan." *New:* "… delays the second one once more. One half alone can then be ambiguous. Both halves together still give question and answer without the plan: the smaller of the two distances is 12 for answer 1 and 14 for answer 0 (all 128 cycles; 16 patterns, none ambiguous)."
*Add to section 2:* "So question and facts are each supplied twice per cycle. A 'no' of the plan is carried out on the second copy."

**7.** Section 7 or 8, *add:* "The two questions don't exclude each other. If all four slots are asked, the same device gives both facts in every cycle (512 of 512). The unread fact runs on. So this is a selection between two carriers by time of arrival, not a choice between incompatible measurements." "Names question and answer" needs a timetable too: the same signals one slot later mean something else.

## Corrections to LC/REPORT.md, part A
**8.** *Old:* "so better instruments or larger finite composite devices within the distances don't help. This step is proved, because devices are part of the start." *New:* "… don't help, as long as setting independence holds for all cells that matter for the larger instrument. `SameRest` depends on the reading regions. Holding for a small instrument doesn't make it hold for a larger one. With independent start cells it always holds."

**9.** *Old:* "positivity only makes S meaningful". *New:* "without it the formula would give a missing pair the value 0, and constant answers would then reach 3 [proof]; S has no meaning there."
Header of `Needed.lean`: "three small worlds of the actual rounded rule" → "two small worlds of the actual rounded rule and one table".

## Two perspectives, and what stays unproved
Proved for the outside analyst: selection, endless record, common past. Shown physically inside: device 2 reads the lane and acts. The act itself lasts one tick at the contact cell; what remains is a travelling echo and a travelling pair in an endless ordered rod. No record at rest, and no device that reads it without a supplied timetable, is shown.
Unproved: the endless chain and its shield conditions in Lean; a hand or a plan source made of matter; a later question that depends on an earlier answer; return into step after a fault; the disturbance theorem for lanes with several signals, and whether its clause about four wrong side neighbours can be dropped. In the Bell part: that the rule *produces* setting independence from any but independent starts.

Reproduce: `check.sh` (about 50 s CPU) for the programs. Lean: line O's files in its own order (`lean.log`); then Bell, Rounded, Needed, Axioms, and `NotEmpty.lean` after Needed (`bell.log`, there called Extra). CPU used: 245 s. My first record check had too small a box (edge effects at height 40); repaired, the count is 0.
