# OPP, tasks 2 and 3: faking the copies, and exceptions

**In short.** (A) Requiring r agreeing copies costs an attacker nothing worth the name: two contacts open any record with certainty for q=2, for r=1, 2, 3 (and by the same algebra every r). One copy out of reach doesn't help. (B) The non-empty exceptions I found all use one mechanism: every digit that steers a decision is covered, in the same act, by a new unknown digit that never comes back. That keeps the limit AND allows decisions (proof on paper below). The covering cells needn't be clean. Price: one new cell per steering digit; when the cells come round again, the record opens.

Definitions used. Contact T: H = A(controls)·x_a·x_b; p_a += A x_b, p_b += A x_a, each control gets p_c += (dA/dx_c) x_a x_b; no x changes. "AND": A=1 if all controls carry one given value. "EQ": A=1 if all are equal. "Copy a to b": x_b += x_a, p_a -= p_b. "Turn" swaps x and p. A digit is seen only as x of a helper. Written in by hand: this T, these starts. Start: record unknown in both digits, all else unknown in one digit.

## A. Opening a record
**A1. q=2, certain (ALL CASES of the start, r=1,2,3).** a = record R; b = any helper; control 1 = c, a turned helper (p_c known, x_c unknown); the other controls carry the agreeing digit.
Plan: T, copy R to b, T, copy R to b; turn c and show it; turn R and show it.
Why: together the four steps say p_c += x_R with **no kick on R** (x·x = x for bits, but the kick 2·x·x_c is zero). It is a free copy. The controls 2..r only get rubbish.

| | r=1 | r=2 | r=3 |
|---|---|---|---|
| AND: both digits certain | 1 | 1 | 1 |
| EQ | 0 (T is then an ordinary contact) | 1 | 1 |
| same plan without T | 0 | 0 | 0 |
| same plan, all controls known in x | 0 | 0 | 0 |

Cost: 2 T, 2 copies, r helpers as controls plus 1, and 2 for showing. Contacts don't grow with r; helpers grow as r+3. The attack never touches controls 2..r.

**A2. q=3 (ALL CASES, r=1,2,3).** R itself is one control, the others carry the agreeing digit 0, a = helper with p known, b has x=1. One T. If p_a has jumped (chance 1/3), x_R = 0 is known and R got no kick: open. Without T: 0. By the same algebra chance 1/q for odd prime q.
**Certainty is cheap here too:** do it to helpers first, about q tries. A success is announced and leaves a cell known in BOTH digits. With one such cell ordinary contacts open any record, chance 1 (ALL CASES q=3; half-known helper: 0). So the record itself is never risked.

**A3. A copy that is always out of reach.** Its content agrees, but only one other control has to be mine: then A1 is unchanged (A1 for r=2,3 is exactly this case, controls 2..r are never touched). I found two cases in which it does protect (others not excluded):
- ALL controls are out of reach and their digits stay fixed. Then for each value the contact is an ordinary one and Theorem J (N6) holds. PROVED (one line). But then my facts can't steer anything.
- or the outside copy is made afresh FROM MY control in the same act (see B1).

**A4. Copies I can reach only later.** Test r=1 (ALL CASES): covers fresh and out of reach: 0. Covers reachable afterwards: 1 (copy c back onto them, no need to read them). The same cover used for both T: 1.
So "later" is as bad as "now", unless a cover has meanwhile been destroyed or mixed beyond the attacker's means. That last part is an assumption about effort, not a limit.

**Conclusion for task 2 in this class:** the number of copies isn't what protects. An attacker doesn't fake r copies; he uses ONE control whose digit nobody knows. Stop rule 2 of the plan is met for contacts that can be used freely.

## B. Exceptions: leave out one demand at a time
| Left out | Simplest example with a decision | Limit? | Value for OI |
|---|---|---|---|
| **B1 free use** | T only in the form "first copy each control onto a new cell E, then T"; E never within reach | **yes, PROVED below** | **interesting** |
| **B2 reversibility** | "control's p is redrawn at random at each T" | yes, same proof | B1 with E forgotten; OI is reversible as a whole, so it must be B1 |
| **B3 finitely many cells** | B1 with a belt of new cells without end | yes, for ever | interesting; OI's world is finite |
| **B4 state = only digits** | each cell carries its own list of hidden cover digits | yes, while the list lasts | B1 with E inside the cell; a finite list ends. A wave function as extra state is the other known way; not examined |
| B5 both questions | no turns: any logic on x, p never seen | yes, trivially | empty: half of each cell is just invisible |
| B6 any two cells | non-linear machine that steers records but never gets anything back from them | yes (paper): for each history of the machine the records are linear | almost empty: no decision on what was read |
| B6' the same, machine may read records but isn't turned | x_w += x_m·x_b with kicks | **no: opens with chance 1, q=2** (free copy of x_m, then undo the reading; ALL CASES; ordinary copy: 0) | a warning: "machine cells are only facts" isn't enough |
| B7 equal likelihood | start in states where the controls never vary | yes | empty: the contact is linear on all allowed states |
Leaving out "group" alone gives nothing in a finite world: repeating a contact often enough is its inverse, if it can be repeated alone.

**Proof for B1 (paper).** Give each record a partner outside with x' = x, p' = -p; knowing both start digits of the record means knowing x' and p'. Claim: what is known always pairs to zero and the rest is uniform, even if we are told every digit x_E' = x_c copied out. One steering act = (i) learn x_c: everything known that doesn't pair to zero with it is lost, because (ii) p_c is shifted by p_E, uniform, used nowhere else; this also swallows the kick (dA/dx_c) x_a x_b, the only non-linear term; (iii) with x_c given, what is left is an ordinary contact. All three keep the claim; so do ordinary contacts, turns, shifts and choices made on facts. x' and p' don't pair to zero, so they are never both known. End.
Needed: p_E uniform, unknown, used once; **every** control covered. Not needed: x_E known. A totally unknown cell is good enough.

**Tests.**
- 3,000 random plans, r=2, record and 4 helpers (each plan over all starts; the plans are a sample, so CALCULATED). Plans with best guess of both digits above 1/2: bare T 62; one of two controls covered 8; both covered **0**; no T 0.
- Decisions really work: with a covered contact "x_a AND x_c" becomes a readable digit and both inputs stay readable (256 of 256 starts, cover totally unknown).
- Belt of M unknown cells, one cover per tick, coming round (ALL CASES, M=1,2,3): this attack opens the record with certainty at exactly 2M ticks and at none of the other tick counts tried (M+1 to 2M+1).

## What this means, and what it doesn't
1. In class C itself I found no exception; every T I tried opens a record. That isn't a proof (critic's task).
2. B1 is one fixed law with observers inside and a hidden part. It isn't one of OI's: "the hidden cell arrives, takes a copy, never returns" is put in by hand, and so is that nobody can use the bare T.
3. **It uses up something, but less than feared: unknown cells, not clean ones.** Equal likelihood supplies those at the start. A finite world has only so many: at most (unused cells)/(controls per decision) decisions with the guarantee.
4. **Tension to check:** OI's hidden part must also bring visible history back (C2, C4). Covers must not come back. The two jobs need different hidden cells, or a return later than the promised time.
5. B1 is known physics in other words (measurement and forward control by an environment that keeps the record); I claim no novelty. (From memory.)

Not examined: attacks on the cover's motion under a real lattice law, noise, covers with only partly unknown p_E, larger q than 3 by program.
Files: SHEET.md (hashed before each run), fake.py, rnd.py, belt.py. Processor time 2.8 s. No deviation from the expectations.
