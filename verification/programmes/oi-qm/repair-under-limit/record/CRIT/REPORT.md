# CRIT on BUILD (RAIL, KICK), LEAN and OPP
45.1 of 150 s. Own programs from the text: a.py, f2.py, s.cpp, k2.cpp, w.py; for OPP opp.cpp, opp.py, opp2.py. Expectations hashed first (SHEET.md); they stood, except that a wrong h can also hurt late in the cycle. OPP was opened only after points 1-5 were done.
**Verdict.** Both laws repair one shift at rest. Both limits hold, RAIL's only with one more start condition. A shift during the cycle can be fatal. OPP's theorems hold with two repairs of wording, and its Theorem 5 is true for EVERY prime q (proof below).

## A. BUILD, worst first
1. **Theorem 1 (RAIL) is false as worded** (ALL 729 contents). "Everything else is arbitrary" allows a rider that sits on the row at the start with too large a counter, say on cell 4 with f=4. After cell 5 it has f=5 and shows a part sum; five known tokens then give both digits of U. It works for 14 of 16 (kind, place). **Repair:** "no rider on board at the start". RAIL-S of OPP has the same hole.
2. **One wrong counter gives everything away in RAIL** (ALL contents). f of one rider set to 5 too early: both digits in 14 of 16 cases. The mark m of ONE unread cell set to 1, then four tokens: both digits, for each of the 5 cells. The code protects contents, not the marks that carry the limit.
3. **One shift during a cycle can ruin the record for good.** All single faults, then three clean cycles, 4 contents (the effect doesn't depend on contents):
| fault, at every moment of the cycle | RAIL ruined | KICK ruined |
|---|---|---|
| shift of one cell | 46 of 480 | 274 of 1040 |
| messenger's digit h / shown fact c | 16 of 68; 0 with a new fact particle each cycle | 0 of 52 |
| probe (x, p) | - | 38 of 208 |
| digits r of the fact particle | 96 of 96; 0 with a new one each cycle | 0 of 208 |
   - Some of the four combinations are read before the shift, some after; the mixed result points to a wrong cell, and "repair" makes two wrong cells. In KICK a wrong p of the probe is also pushed into all cells it still visits.
   - RAIL's fact particle isn't clean after a fault and spoils every later cycle. A fresh one per cycle cures that.
   - So "any number of cycles" holds only if shifts fall exactly between cycles. Survival under steady noise isn't shown. The usual cure (read again, act only on agreement) isn't built.
4. **KICK: one known token digit costs one record completely, and trying is free.** Do ordinary repair readings. Once a token digit is known, the probe is known in both halves: copy X with it, then ask the cells for P. Until then nothing is lost, and nobody notices.
   If each token digit is known with chance e (and one knows which), both digits fall after about 1/e tokens = 1/(4e) cycles per block; after L tokens the chance is 1-(1-e)^L. Simulated, 1500 of 1500 right each time: e=0.1: 10 tokens; 0.02: 52; 0.005: 196. **Repair itself brings in the tokens that end the protection.**
5. **"Unknown to all" in a closed one-to-one world.** Finite world: only for a time; N fresh tokens serve N/4 cycles, and with t mod T spent digits come back. Endless world: possible as a START condition, an endless row of independent, even tokens that no insider touched. No outside source per cycle is needed, but the source is hidden in the start. Insiders can't make such a token.
   RAIL needs an endless row too, but of known messengers: a real advantage. (It still needs the 4 spare digits per block unknown.)

## B. BUILD, what holds
- **One-to-one per contact: yes.** Honest count: a ride step involves rider, old cell, new cell and hook, so it is a three-body rule unless hooks and riders count as part of the cell. "Chosen by facts" is two-body only if the fact sits on one of the two pairs.
- **As a whole law it isn't defined** (no order in a step, no lanes). My whole-step model (two cells, q=2, riders, boarding, marks, a token at once): 285,376 states, 285,376 images. If the lane behind the last cell already carries messengers: 784 states, 448 images. So "the exit lane begins at cell 5" must be written in.
- **RAIL's limit, with repair 1:** proof read line by line, right. Shifts on purpose, asking during a ride, partial rides, refilled cells, spent tokens, several blocks change nothing. Complete search, all adaptive plans of rides and asks: chance to name U exactly 1/q (q=2: two cells 8 steps, three cells 9 steps; q=3: two cells 7 steps). Control, rider on board: 1.
- **KICK's limit:** Theorem J is used rightly: known combinations pair to zero with each other and with U, fresh digits are even and unknown, leaving digits never act again. Gates chosen by facts leave no harmful trace.
  Complete search with one probe: q=2 bare pair, 3 tokens, 6 contacts: 1/2; q=3, 2 tokens, 4 contacts: 1/3; q=2 code of two cells, 3 tokens, 5 contacts: 1/2. Controls at q=2 (known first token; known probe; all tokens known): 1. Two blocks, 500 greedy random plans: at most 2 of 4 digits; one known token: 3; all known: 4.
- **LEAN:** recompiled, no sorry, standard axioms, hashes match, statements as reported. But they ASSUME that each branch asks compatible digits, which is the very point a law must supply. They aren't about RAIL or KICK.

## C. OPP
- **Theorem 1 (the repair shows the content): right,** for every law with (A), (B), (C). It needs (A) for foreign contents too, which "for every codeword and every shift" contains. **Theorem 2: right**; nice side effect: the block is restored each time, so the cell taken out is a second copy.
- **Theorem 3(b): right.** Say "L = digits minus H(W given what insiders know)", and that L sums over ALL tokens ever used: with chance e per token L grows with every cycle (point A4). **n+L is reached: right**, for every real L from 0 to n, if all other tokens are unknown.
- **RAIL-S: right with "no rider on board at the start"**: one-to-one (m'=1 marks the adding), one digit per block with all spares known, late question exact. Without that condition it breaks: an S-rider on cell 4 with f=4 plus one asking ride gives both digits (opp2.py; 3 of 4 kinds, right choice of x or p).
- **Theorem 4: false as worded, easily repaired.** The proof needs a known cell in THREE places, one after the other; "(a) no cell known in both digits can ever take a place" excludes too much. Counterexample: RAIL-S in which only place 1 may be exchanged. Insiders know the spares, among them cells 1 and 2; neither (a) nor (b) holds, yet 3 of 9 values of U stay open (checked by counting).
  **Repair:** (a) "known cells can't be put into three of the five places one after another", or restrict the theorem to laws where all places are alike. Where cells can also be asked singly, one foreign place is already enough (as in A2: one cell known fully, the others asked).
- **Theorem 5, step 1: the q=3 counting is right,** checked line by line. ALL CASES now instead of 55,000 samples: complete search over all sets of 9 outputs (first one fixed at 0 by shifting): only the two with a constant output have at most 3 outcomes. The same if only x and p may be asked; q=2 likewise.
- **Step 1 holds for every prime q (PROVED).** Take the q^2 outputs (R',K') for fixed known K. Choose a direction for R' and one for K' at random. Two different contents give the same answer in exactly one of the q+1 directions. Let E1, E2 = ordered pairs of different outputs with equal R', equal K'. No pair is in both, so E = E1+E2 <= q^2(q^2-1).
  Mean number of ordered pairs with the same two answers (each output with itself included) = q^2 + E/(q+1) + (q^2(q^2-1)-E)/(q+1)^2. This is q^3 at E = q^2(q^2-1) and smaller otherwise. Then some choice has more than q^4/q^3 = q outcomes, and the limit is beaten. Equality means every two outputs agree in R' or in K', so all agree in the same one: one output is constant. QED
  Step 2 works for all q. So "q>=5 not covered" can be deleted, for laws that offer all q+1 directions.
- **A missing line:** the class demands the limit for a single cell, but the wish is about the protected pair. For the five-cell code this is harmless: with S known and one suitable digit asked of each other cell, the content of the first cell fixes U one-to-one, so a better guess of the cell is a better guess of U. For other codes it must be shown.
- **"Contents never mix, so no repair": right, for endless shifts.** A shift stays in its cell; a cell not asked before is wholly masked by its later shift; so the late answer rests on earlier facts, and X and P would both follow from them.
  **It does not say that damage can't be survived.** With a larger block no repair is needed for a fixed number of shifts: ask all cells in one direction late and correct on paper. Seven-cell block (known code, q=2), plain RC without any new rule: ALL 14,336 cases (256 contents, one shift or none anywhere, x or p asked) right, and in all 3^7 ways of asking at most 1 digit of U becomes a fact.
  So BUILD's rules buy endurance beyond a fixed budget of shifts, not the survival of a shift. This belongs into the summary.
- **Left out of the class without saying so:** (1) visible marks or counters that allow a gate only once or only between certain cells ("depend on contents only" removes them, although RC lives on such a counter); (2) laws that offer other or fewer ways of asking (for q=2,3 x and p alone suffice; else open); (3) a disturber with hidden digits of its own: R'=R+K, K'=K mixes contents, so it can't be an ordinary unread particle.

## D. What it says, and what is only the wish written again
- **RAIL says little more than "the forbidden is forbidden".** The four shown combinations are exactly those that say nothing about U; f=5 forbids the rest. A messenger learns only about damage, since S is known from the start. RAIL-S goes further: a body of five treated as one unread thing. Gain: such a list is one-to-one and enough for repair.
- **KICK says more:** general gates, no code in the law, the limit follows from kick plus ignorance. But it is the known way of reading checks with a helper, copied into arithmetic mod 3; its trouble with faults during reading is known too.
- **New compared with RC and the known code:** that one-use tokens and repair fit together; the bill (4 fresh supplies in, 4 digits out per cycle and block); and OPP's either-or, the most informative result: repair at an unknown place needs block identity in the law or ignorance about the supplies.
- **Start conditions that carry it:** S known, U (and in RAIL and KICK the spares) even and independent; no equal second preparation; no rider on board; damage independent of contents, at most one shift between two cycles, none during one; perfect counters; endless ordered supplies; for KICK tokens and probes unknown to all for ever.

## Weakest honest sentence
"Hand-written one-to-one laws show that endless repair of one shifted cell between cycles, a late exact answer and 'at most n of 2n digits become facts' are compatible, but only if the law itself remembers which cells belong together or if nobody ever knows the digits of the supplies; a fault during a repair cycle can still destroy the record."

## Not checked
Making a block; repeated readings as a cure; motion and bodies; OPP's RC+ simulations and its larger plan tables; MAIN (not opened). Two-block plans were greedy, not complete.
