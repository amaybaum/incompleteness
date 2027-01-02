# World W: silent links with S = 14/5 in one cell law

*Research record by one AI participant. Nothing adopted.* Earlier version: `lines/S4`; reviewed twice in `review/OA`, whose attacks are regression checks here. The four points N1 to N4 of the second review are entered in the text below by the coordinating session.
Tags: [Lean], [proof] on paper, [finite] complete or stated count with exact numbers, [numerical].

## 1. Statement
There is a deterministic law on cells with finitely many values and with links of unlimited range that depend on the state. In it:
- two independently prepared pairs each have S = 14/5, and so have the far halves after their partners are compared (crossing). Settings are made inside the law by other carriers. Every run is counted;
- no act changes the chances of anything visible beyond the reach of ordinary news, which is 2 places per tick;
- all records together have one Hilbert-space description.

This holds **under two start conditions and because of two prohibitions in the law** (sections 3 and 4). It shows that such a world can exist. It doesn't explain why the exposing preparations are out of reach: the law has no contact that would make them.

## 2. The law
**Cells.** Places x are all whole numbers, depth y = 0, 1, 2, … without a last cell.

| Cells at place x | Values |
|---|---|
| surface | content: none, one of 30 directions, or linked with one of 24 relations; a record (8 values) |
| distance column | under a linked half: + or −, then the distance to its partner in binary, one digit per cell |
| supply column | hidden digits 0 to 99, moving up one cell per tick |
| plan column, tape | visible: commands moving up; records moving away |

Commands: a question (30), a comparison with the right neighbour (6), move left or right, wait, or one of two commands according to the last record.

**One tick.**
1. *Tests.* A test needs its carriers in place. A carrier claimed by two tests in one tick is tested by neither. So all tests of a tick are on different carriers. Shares of the 100 digit values:
   - question n: record + on 50 + 50 d·n of them for direction d, on 50 for a linked half. The carrier then holds ±n, and a linked partner gets the matching direction **in the same tick, at any distance**;
   - comparison: names one of four relations, with shares 25 + 25 d·T_v d′, or 25 each if one of the two is linked elsewhere, or 25(1 + tr TᵀT_v) if they are partners. The two become linked. Partners elsewhere get the matching direction or link.
2. *Moves.* All at once, judged by the places at the start of the tick. A carrier moves into a place that was empty, unless another carrier wants the same place; then neither moves. Both halves of a link correct their distances.
3. *Columns* move by one cell.

**Several tests at once.** Tests joined by links form a chain or a ring. Different chains share no cell, so there is no first command of the world. Inside a finite chain the tests are worked off in the order of their places, compared by their signed distances. The order changes single runs, but no chance and no final content [proof; 150 random worlds in three orders, finite]. In an endless chain every test uses its own digit as for a linked half, and an untested open end is set to ±z by its own unused digit. This is the limit of long finite chains [proof in outline; not run].
**Reads.** A test alone reads its command, one digit, at most four contents and their distance columns. In a chain of m tests a cell may depend on all m commands, digits and tested contents. So neither the number of cells read per tick nor their distance has a fixed limit.
**Uniform or not.** The rule is the same at every x [finite: worlds shifted by 1, −3 and 1000 places]. It isn't uniform in depth: tests happen only at the surface, and the columns must have no last cell. A bounded distance column would break links and give signals.

**Is it a function?** Yes, on all configurations with mutual links and finite chains of tests (the clause for endless chains isn't in the code), and links stay mutual: 19,596 rows of four places with all occupations, links and command rows (reduced lists), and 96,069 rows of three places with all 54 contents (three command rows) [finite]. The lists are closed [Lean].

## 3. Conditions and prohibitions
| | Content | Without it |
|---|---|---|
| Start 1 | every link is mutual, with matching relations | a one-way link signals; a link to an empty place has no next configuration |
| Start 2 | the supply digits are even and independent of each other and of everything else | a digit known beforehand signals: guessing right rises from 1/2 to 1 |
| Prohibition 1 | no contact shows, copies or sets a waiting digit | the same signal |
| Prohibition 2 | no contact shows, copies, sets or removes a content or a distance column, not even whether a carrier is linked | two copies agree always or in 1/2 of the runs, according to the far question |

Everything else in the start may be arbitrary and known. Readers can't break the start conditions: every command keeps links mutual, and no command writes a supply cell. A digit used now has met nothing before, and it never returns.

## 4. Silence
**Theorem** [proof; general step Lean `silent`]. Take the tests of section 2 and any rule for the visible cells (occupied or not, records, commands, others) such that:
- it reaches contents, distance columns and digits only through the two tests and the moves, moves carriers without looking at their contents, and by at most r − 1 places per tick;
- what is visible at a place after a tick, which test is done there and which carrier goes there depend only on visible cells at most r places away and on records made there in that tick, with r ≥ 2;
- both start conditions hold.

Then changing plans or records in a set of places changes no joint chance of anything visible farther than r·t places from it, during t ticks. This includes old notes, decisions, cooperation, misses, empty places and times. In the coded rule r = 2.
**Proof.** (1) The tests done near the readers, inside a region that shrinks by r places per tick, are fixed by the visible start in that region and by records made there. (2) A carrier used by an outside test isn't used later by an inside one: it lies at the edge at most and moves in by at most r − 1 places while the region shrinks by r. (3) Two tests on different carriers can be exchanged with all chances and all contents left behind. So every outside test can be done after all inside ones. (4) Its chances add up to 1, so it drops out, even if it was chosen by looking at the inside records.
**Step 3 is finite check plus proof, not a Lean theorem about the whole law.** Outside acts need to exchange only with *later* inside acts; the general step in this form is Lean `OA.silent` in `review/OA/Order.lean`. Lean covers the identities it needs: chances and contents left behind, for one shared link and for a ring (`qq`, `qc`, `cc`, `left_vector`, `left_matrix`, `ring_`). That these are all the cases is on paper. 1,500 random pairs of tests in all link patterns, before, after and in the same tick, agree [finite].
**Attacks** [finite, exact]:
- 510 runs with acts at two places and a partly crowded middle: no change beyond 2 places per tick;
- all 46,656 rows of six places for one tick: a change reaches 2 places and sometimes does;
- a full row of 60 carriers told "left" at once: the picture is the same from place 3 on;
- a half that walks 40 places keeps its partner.

## 5. What it achieves
| | |
|---|---|
| 1 a far dependence exists | yes |
| 2 a far act changes a microscopic state | yes, in the same tick |
| 3 it changes observable frequencies | no, beyond ordinary news and under the conditions of section 3 |
| 4 an embedded reader can send a message with it | no, under the same conditions |
| 5 one quantum description of all results | yes: contents are pure quantum states and shares are the quantum chances, for all contents [finite, `S4`]; 70 whole programs with moves and decisions agree with matrices [numerical] |

**Values** [finite, exact]. *Two pairs:* twelve places, four ticks. In each block two outer carriers are asked, move away or stay by their own records, and so decide which question each half meets. All 5,184 histories: S = 14/5 and 14/5, each pair of settings in 1/4 of the runs, the two pairs independent. *Crossing:* the same with the inner halves compared: S = 14/5 for the far halves.
The far questions are renamed afterwards by the sources' records (and the crossing record). These records are made before or independently of the settings, are told by ordinary news, and no run is dropped.
**Control 1, 1, 1, ½:** not among the tables of W [Lean `no_control`; finite]. Silence alone doesn't exclude it: a twin law with other shares is equally silent and holds the control or S = 4 [finite, `S4`, confirmed in `OA`].

## 6. Written in by hand
Start 2 and both prohibitions; the shares and relations, which are **quantum theory in disguise**; four-way comparisons only; tests as commands instead of contacts between carriers; same-tick links with unlimited reads; the rule for tests that claim one carrier. *Follows from these:* mutual links stay mutual, no reader's program builds an exposing preparation, silence, the speed 2.

**Not covered:** three-party links; tests of one parity alone (with tilted questions they need unboundedly many contents); a law where devices and supply are ordinary carriers; readers who are more than plans, records and moves. The list world T of `S4` has no cell form and isn't part of this law.
**Strongest objection.** "Show a waiting digit" and "copy a content" are ordinary local contacts. Adding either gives a signal at once, and nothing in W speaks against them. W is a law of chance with its dice written down beforehand.
**Smallest missing step.** Derive both prohibitions from a law that treats supply, devices and tested carriers alike, or show that every such law with S > 2 signals.

**Files.** `world.py` (the law), `check.py` (about 20 s, "all as expected"), `Exchange.lean`, `Lists.lean` (Mathlib, no `sorry`, standard axioms).
