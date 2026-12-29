# K2, second task: do the central Lean files say what is claimed?
## Answers first
- Protect, Scarce, RuleQ recompile; hashes match; only the three standard axioms, no `sorry`. No theorem is vacuous. The class theorems (`one_digit_per_field`, `beforehand_all`, `beforehand_late`) are strong and say what is claimed.
- One serious gap: **the limit in `local_law` is true for a trivial reason and says nothing about protection.** In that law the dial of a place can never change. I proved in Lean (`Frozen.lean`) that the same count holds
  if the exchange is replaced by the GENTLE contact, and in standing wind too. I also have a compiled repair (`Repair.lean`).
- In both `one_law` and `local_law` the "late" question stands in the memory from the start. And "one law" in `one_law` is a law whose state contains a whole law of the class.

## Findings, worst first
**L1. NEEDS REPAIR (blocks quoting `local_law` as "a uniform local law that protects").** `tokenLaw`: dial `s : Z -> Fin(q+1)` is returned unchanged by the rule, `carry = 1`, no writes. So each field meets one fixed question for ever, and at most one digit per field is known whatever the contact is.
 PROVED, `gentle_same_bound`: for `tokenLaw e` with `.peek` in place of `.read`, EVERY start, EVERY wind speed (also 0): at most d^n records named. So the report's "drop the first, or let the wind stand still, and it is gone" is true of the class (`universal`), and false for this law. `control_gentle` and
 `control_token_returns` use another law (`clocked`, one place, clock in the memory). "They steer" also fails here in the needed sense: an answer can change A, never a question.
 *Repair, compiled:* `dialLaw e`: the same token law, but `e` acts on (answer, DIAL, A). `dial_law`: both halves hold as before (the limit comes free from the class theorem). `dial_gentle`: the SAME law with the gentle contact, e = "turn the dial", names every record of one two-digit field after two steps.
 So there the limit really comes from the contact. Still to redo for it: the two short theorems "uniform" and "local" (its rule uses only places i and i-1, but I didn't prove them), and a standing-wind control.
**L2. NEEDS REPAIR (wording): the late question isn't late.** In part 2 of both theorems the string s is in the start state; the memory merely doesn't use it before T. The limit half is honest: there s is independent of the history. `machine_answers` is the honest late statement (any state with clock 0, "however the dials came there"),
 but only for `machine`, and nothing in the closed world sets them. REPORT says this for `one_law`, not for `local_law`. Also program and clock (or token places) depend on T and on the places of the record: the delay is prepared.
**L3. NEEDS REPAIR (wording): `one_law` is one law only by definition.** `Program` = the set of all laws of the class; the state holds one of them, once for the whole row, and "the rule" applies it to the whole row in one step. Any family of laws becomes "one law" this way. It isn't local, not the same at every place (`cmd m i` may depend on i),
 and a program isn't stored in cells. The one-to-one part and the limit are real. REPORT admits "not local", but the bold sentence on top ("the centre of the round is proved ... one one-to-one law") reads otherwise. No theorem has local + universal insiders + limit in one law.
**L4. NEEDS REPAIR (wording): "everything the memory ever held"** is exact and must stay in every quotation. `history` = the memory (answer digits + rest) of all matter places. It excludes the record fields and the wind token now at row 0, which insiders also have at hand; with these the record is wholly there before the contact.
**L5. WORDING: "the same at every place".** Uniform and range 1 are proved ALONG THE ROW only. Contact is written as "if y = 0": the law itself singles out row 0. In S1's text the rule is the same everywhere and "matter only in row 0" is a condition on the start; here it is part of law and state space (said in REPORT, but "same at every place" should become "at every place of the row").
 `tokenLaw_local` compares whole wind columns; "finitely many states per place" is a remark, not a theorem (true for finite D and A).
**L6. Scarce: closed and "returned" is asked for too much and too little.** (a) `hret` demands return for ALL starts, also impossible ones. Not needed: `Support.lean` proves the same bound with "one-to-one and returned" only on starts of positive chance (P >= 0). Use it. (b) R x X is the whole world: no waste may leave; a guess is made only from the FINAL state, when the
 record is back. Nothing is said about a transcript used while the record is still out (kept transcripts are in X, so they count). (c) It is a bound for the chance to name one function of the record, not information in bits (said).
**L7. RuleQ, small.** `Slots` is an abstract finite list; that W1's rule Q (all ordered pairs, two axes, box w) is an instance is read, not proved; the example is one pair on a line. No statement about distance: slots act at any range. The weaker form of W1's 5(c) is reported correctly.
**L8. Asks, Capture.** Statements agree with REPORT. `all_answers_and_back`: the list of operations is carried out by a hand outside the law, on a notebook outside the region; S-SETTING forbids such a hand, so it is a limit for sealed regions, not a built insider. Listed under "put in by hand", missing in the statement line.
 Capture's example starts inside C, as it must by its own theorem. Matter: definitions and statements read, no mismatch seen; not recompiled.

## Meaning from the code
| theorem | plain words | "every plan" etc. real? |
|---|---|---|
| `step_bijective` | contact, any memory permutation, any exchange of fields, wind shift: one-to-one and onto on all states, any wind speed, gentle contact included | yes |
| `one_digit_per_field` | fix memory, wind, other fields; without gentle contact, wind speed 1: each record has a list of at most one digit per field that fixes the memory at all times <= T | yes: all rules, infinite memory, adaptive |
| `beforehand_all` | any function of that history names at most d^n records, for each fixed start | yes. For starts correlated with the record: d^n times the largest conditional chance, not d^n/d^(nk) |
| `beforehand_late` | record and question string both counted evenly and independently; the guess sees history and s; all n right: <= (1/k+(1-1/k)/d)^n | yes; reached (`best_possible`) |
| `one_law` | see below | insiders yes; locality, uniformity no |
| `local_law` | see below | insiders no: only dials, tokens, digits and A at the start |
| controls | same `step`, `history`, `memAt` as the theorems: good. n=1, k=2, one place | real for the class, not for `tokenLaw` |
| `scarce` | closed finite world, record back for every start: chance to name <= |X| p/M | "all insiders, any order" = one one-to-one map: fair |
| `Q_exact`, `inertia`, `weak_hit` | as REPORT says; finite set of particles | yes |

## The strongest quotable sentences
**`one_law`:** "For the wind world with matter in one row there is one one-to-one rule whose memory can hold any program of the class without gentle contact; for each delay T some program answers exactly, at time T+1, whatever question string stood unused in its memory, while for every program, start and time at most d^n of the d^(nk) records can be named
 from all that the memory ever held, and an independent, evenly drawn question string is answered beforehand with chance at most (1/k+(1-1/k)/d)^n. The rule acts on the whole row at once; it isn't local."
**`local_law` as it stands:** "One explicit one-to-one rule, the same at every place of the row and of range 1 along it, reads at time T+1 exactly the digit named by a dial fixed at the start; since its dials never change, its memory never learns more than one digit per field." Do NOT add that the wind or the missing gentle contact is the reason.
**With my repair (`dial_law`, `dial_gentle`):** "... whose answers can change later questions; its memory never fixes more than d^n records, and the same rule with a gentle contact gives a whole record away in two steps."

## Mutations (copies in this folder)
| change | what happened |
|---|---|
| read without exchange (`MutExchange`) | proof of the one-digit theorem breaks exactly in the case `read` |
| wind speed 0 in the induction (`MutWind`) | breaks exactly at "the wind arriving at row 0 is alike" |
| the same two changes in `tokenLaw` (`Frozen`) | **limit still proved: nothing notices** (L1) |
| energy e.e instead of e.e+ (`MutQ`) | energy proof of M breaks |
| Scarce: return only for possible starts (`Support`) | theorem survives with a new proof: hypothesis was too strong |
A broken proof alone doesn't show a false statement; for the first two the falsity is shown by LEAN's own controls. An earlier RuleQ mutation of mine failed for form only and was thrown away.
Used now: 69 s (131 of 170). Sheets 3 and 4 hashed before the programs they concern. Files: Frozen.lean, Repair.lean, Support.lean, Mut*.lean.
