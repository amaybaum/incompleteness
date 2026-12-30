# OPP card 2: verification of LIMIT, BUILD and FIT
| Claim | Verdict |
|---|---|
| LIMIT 1: S <= 2 + 2e + 2(d0+d1) | **holds.** Found independently by me with the same proof |
| LIMIT 2: T <= h / ((S-2)/2 - e) | **holds with added words** (below) |
| LIMIT 4: every finite world gives a wrong chance if decisions may be undone | **holds for this plan, not as a general sentence** |
| BUILD: right for ever without decisions; decisions right while the decider is left alone | **holds** |
| BUILD: kept "at cells and links" | **holds with added words** |
| BUILD 3: no exact renewal | **holds with added words** |
| FIT 1b: period divides q(q^(2m)-1) | **holds** |
| FIT 2: "unknown to both sides during storage" | **holds with added words** |

## LIMIT
**Result 2, the missing step.** Let q0, q1 be the rest chances when A chose 0 or 1. If the likely answer is the same for both choices, S <= 2 + 4·mean(q) + 2e. If it differs, the signal is at least 1 - q0 - q1, and the bound becomes 4, so it holds anyway. A rest chance q means at least 2q digits; adding up the runs gives the bound. [] Words needed:
- *Kept* = all T answers can be read together at the end. The note needn't be clean; it may be a cell.
- A's choices are even and independent of the hidden start; h is the unknown part of the **start** (not of the memory, which section 4 also calls h); e is measured on B's **whole record**, A's earlier choices known.
- S is the average over runs. "Tight" is right for such averages (mixture of S = 4 and S = 2 runs), **not** for exact quantum chances: there every even answer costs a whole digit, T <= h.
- **No contradiction with endless worlds.** Those keep no unlimited record. In my world and BUILD's, *n* cells carry *n* unknown digits and hold at most *n* kept answers. Dropped or undone notes don't count.

**Result 4.** Trace, start chances (1, 0.5, 0.021, 0.005, 0.082, 0.698) and the N+3 count are right. Say: "with the usual turn as the decided act". My two-cell world with turns of order 3 has undoable decisions, touches its deciders and is finite and exact. LIMIT's table row 4 and 3(c) are too general.

## BUILD (its program, my tests; 4 cells, 150 plans per entry)
| Test | Result |
|---|---|
| T1 one-to-one, 2 cells | 240 states, yes (ALL CASES) |
| T2, T4 far acts left out; up to 60 acts; decider left alone | 0 signals, 0 wrong |
| T3 decider touched | 6 and 12 wrong, 1 and 1 signal (0.25) |
| T5 outside notes, undoing, game | signal 0.5, 1, 0.5 (paper: at least 0.5) |
| T6 game after 2,000 acts | 9/9 |
| T8 even start | all agreements 0 |
| T9 turn, decide, turn | 1 instead of 0.854 |
| Two groups that never met | no disturbance (0 of 400), order doesn't matter (0 of 300); CONTROL two cells of all pictures: order matters in 72 of 240 |

- **Is it my label again?** In its chances yes: picture = quantum state, 2^n points each. New is an explicit rule, and that unlinked groups are really separate. Within a linked group the picture is common property. So: "kept at linked groups of cells, not at single cells".
- **BUILD 3** compares with a trace that is lost *for ever*. A finite world, quantum ones included, brings traces back. The proof shows this and no more. T9 is sharper: there an evenly counted world is wrong at once, after 3 acts.

## FIT
**Period.** Proof right: each wave block has determinant 1, eigenvalues lie in the field with q^(2m) values, a double eigenvalue costs one factor q. Own program, exact period of the *whole* law from single-site starts: (q, L, D) = (2,5,3): 30; (3,4,3): 12; (5,4,2) with factor 2: 60; (3,10,2): 120; (2,11,2): 2,046. All divide; CONTROL without the factor q: none does. For q dividing L the theorem doesn't apply; periods stay short there too (4, 8, 12, 54, 36 in five cases).
**Two clocks.** What must be unknown is not "the digit since the link was laid" but **the answers, at the moment of asking, given everything each side has or could be told in time.** A third party who knows the digit is as dangerous as a side. Knowledge from before does no harm if the law has stirred the digit since. Reading may also be allowed if it spoils the link. So storage time counts only for laws that neither stir nor mark. After asking: until light from the other *choice* arrives. That part is right.
**Limits:** the rows with plans are samples; "holds" means proof read and tested by me, not Lean. Forecasts (hashed): all right.
