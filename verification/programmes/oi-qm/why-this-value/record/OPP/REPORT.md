# OPP: does OI's reversibility reach what observers can do?
## Results first
**No, not as the papers stand.** The whole world can be run backwards; nothing in the four papers I found gives an observer a contact he can switch on and run backwards. By the plan's stop rule: a premise must be added (section 3).
1. **In OI's fixed additive lattice law no act can be undone from inside** as long as the lattice is larger than the wave. The effect of a digit is the same whatever all other cells hold, and its foremost tip always carries the digit on at top speed. So no arrangement of cells catches it. PROVED.
2. **What turning back costs:** exchange "now" and "before" in a ball of radius r; that undoes acts at the centre that are at most r steps old. The law doesn't supply this turn at will. PROVED + CALCULATED.
3. **A copy can't survive exact undoing** in any world of pairing contacts, if no cell besides the record is known in both digits. PROVED (short, below). No use of S or of "no signals". It fails if other cells are known in both digits, and OI does not exclude such a start.
4. **S = 2** for all pairs this law makes, and for all pairs of definite digits from a source without a link.
5. **The added premise "observers can switch pairing contacts" buys kick, undoing, limit and linked pairs, but only S = 2.** It contains no reason for 2.83. The papers' own stronger additions are already equivalent to quantum mechanics: they count as putting it in.
## 1. What the papers say (QUOTED; M = Main, S = Substratum, G = GR; read by search and in parts)
| Subject | Place | What it says |
|---|---|---|
| Reversible | S 94 (A2); M 66 | the WHOLE map is one-to-one. Motivated by observed quantum behaviour ("imported here rather than invented"), so visible reversibility must not then be booked as a result |
| Undoing a visible act | M 560 | "undo the controlled step": only to show that the map is one-to-one. Not an act of an observer. I found no passage on undoing a question |
| Observer undone | M 670-676 | Wigner and friend get three descriptions; undoing isn't discussed |
| Questions and copies | M 570 | "creating a genuinely new record changes the joint system": near our demand. It is a statement inside the finite matrix setting, not derived from the lattice law |
| Acts from outside | M 460, 560 | one map per label a, or a program in the start state. Law made to order (response table, stack), not the lattice law |
| Kind of law | S 100, 263-267 | additive (A5) is an assumption ("Tier-3 definitional stipulation"); state-dependent graph SM 100-110 |
| Visible unitary steps | M 304, 312-320 | the visible block alone is a reversible step, but the true visible step is that step plus noise at the edge. "Supplies neither ... preparations and interventions, nor tensor composition" |
| | M 336 | needs a slow bath AND weak coupling; size of the second for the cosmos is open |
| Two visible parts | M 630 | causal separation yes; product statistics and common instruments not from it |
| Independent equal pairs | M 60, 568; G 216, 236 | a structured start is allowed as extra data; joining an untouched system and a fresh uniform helper are separate conditions. No source of equal pairs from the lattice |
| Reversible control | G 260, 264 | "not entailed by A1-A6"; finite one-to-one read-write dynamics "does not itself generate quantum state mixing" |
**Trap in the wording:** G 260 calls one-to-one interventions and their inverses "supplied" by the substratum class. That is a class of allowed operations written down by the author. It doesn't show that cells under the fixed law carry them out.
## 2. The fixed law: x_i(n+1) = sum of neighbours - x_i(n-1) mod q; cell = (u, v) = (now, before)
**No undoing from inside (PROVED).** The law is additive, so the difference between "act done" and "not done" evolves by itself, whatever the rest holds. The tip at distance t after t steps gets exactly one contribution, with coefficient 1. It is never cleared before the wave meets itself round the lattice. Checked: 0 exceptions (ALL CASES rings of 5, q=2 and 4, q=3; samples in 1, 2, 3 dimensions). CONTROL: in SM 110's state-dependent ring the effect does depend on the background (768, 5,346 cases).
- That ring is no way out either: its left coupling is fixed, so the right-hand tip runs on in every background (PROVED; 0 of 131,072 and 0 of 531,441).
- An observer can cancel his own KNOWN kick only by acting on every cell of the wave at one moment; a copied unknown digit not even so.
- There is no choice in this law either (N11). So "questions" are only a way of describing the start.
**Turning back.** Exchange (u,v) -> (v,u) in a ball of radius r. Centre returns after t <= r steps, fails at t = r+1 (CALCULATED, q=2,3,5).
- I expected odd q to forbid this for pairing contacts, since the exchange flips the sign of the pairing. **Half wrong, in OI's favour:** on a chessboard-coloured lattice (the cubic one) the quarter turn (u,v) -> (v,-u) on black, (-v,u) on white keeps the pairing and does the same, up to a known sign (PROVED; ring of 6: 2,187 of 2,187. CONTROL ring of 5: 0 of 729).
- So nothing in the pairing forbids turning back. What is missing is somebody who can do it. The price grows like r^3 cells, acted on at one moment, and it turns everything in the ball, notes included.
**Undoing and copy (PROVED, any q).** Contacts keep the bracket {u,v}=1 of a cell; digits of different cells have bracket 0. At the start the digits known besides the record have bracket 0 with each other and with the record. Suppose at the end a note cell holds n = c*u0 + known, and the record's second digit is back, v = v0 + known. Then 0 = {n, v} = c. So the note holds nothing. (Fixed lists of contacts; exact undoing only.)
- Tested in the lattice by catching the wave at the 2d points at distance t and storing it. With all other cells known in BOTH digits the note is right and both digits are back (all cases, 1 to 3 dimensions): **a copy without a mark.** With one digit known per cell: never (20 set-ups).
- So the kick isn't a gift of OI's law alone. It needs the start premise of N10, which OI doesn't state.
**Values of S.** *Made:* additive law, coset start, settings as kicks: at most 2, or the complete visible record gives a signal (QUOTED, BELL: nprep T-NB, postqm `a5_cell_bound`). *From a source, no link:* each side's result is a function of its own digits, setting and earlier acts, so S <= 2, with asking, noting and undoing included (PROVED, Fine's argument; also M 371). *Source plus additive long link:* 4 is reached, but B's complete record shows A's setting (QUOTED, nprep control C2). I know of no additive example strictly between without a signal.
- *Start:* with uniform counting of everything, all cells stay independent for ever: no linked pairs at all (PROVED, a one-to-one map keeps the uniform measure). Every pair costs known digits at the start.
## 3. The premise that would have to be added
**K:** "Some cells hold facts that switch a mutual pairing contact between two other cells on, off, or into its reverse. Each use covers the switching digit with a new cell that never returns."
- *Why the second sentence:* without it free switching opens every record (N11). ALL CASES, q=2,3: with it, contact plus reverse contact restores both cells exactly; only the switch's own second digit is lost. **What was done can be undone, the choice can't.** Each act and each undoing uses up one unreturning cell per switch.
- *With a note kept:* first digits return, second digits don't (asked cell .75 and .56, result cell 1/2 and 1/3 of the cases). CONTROL uncovered, no note: everything returns.
- *What K contains of quantum mechanics:* kick, "one of two questions" (with the N10 start), undoing, linked pairs, a mark for every note. *What it doesn't:* S > 2, interference, overlapping states, gradual contacts. K's world has definite digits and no link, so it is **a counterexample to the hope that kick + undoing + limit + no signals select 2.83**: here S = 2.
- *For S > 2* one needs besides K a link (M 392, H-Bell: open) or no definite digits. Nothing in K prefers 2.83 to 4.
**Compatible with OI?**
| OI premise | Verdict |
|---|---|
| two axioms, finite, one-to-one | yes |
| A5, additive | **no**, if the switch is a cell of the world: s*x_S isn't additive (N10, Lean) |
| mutual law between nearest neighbours on the cubic lattice | **no**: such a law must be additive (N10, Lean, prime q). K needs longer range or shared neighbours |
| state-dependent graph (SM 100) | allowed in form; the worked example isn't mutual |
| "never returns" | only for a limited time, since the world is finite |
| switch outside the world | then compatible with A5, but the observer is no longer part of the world: against OI's own idea |
**Weaker still:** contacts on a fixed timetable need no switch and no cover, but then nobody chooses. I haven't proved that K is the weakest.
**The papers' own additions are far stronger:** OI+ (G 230-240) and "one driven transition" (G 260) are proved there to be equivalent to finite quantum mechanics. Whoever takes these to explain undoing has put in the quantum rule. "Undoing" alone is much less.
## 4. Limits
Tasks 1 to 3 are for definite digits, exact undoing, one law with one digit pair per site, no link cells. Passages on undoing: word search, not a full reading; "not found" isn't "not there". SM hardly read. Not Lean. By hand: the turn, the catching, the switch, the start.
**Misses:** my first catching test used an all-zero lattice (known in both digits) and seemed to break the limit; my first odd-ring test had the colour seam at the centre. Both redone (SHEET-2, hashed before run 2; I added a paragraph before run 3 and hashed it again, so its first checksum fits only the version without that paragraph). E1, E4, E5, E6 held; E2 half; E3's stated reason (helper) was wrong, the start of the whole surroundings decides.
Programs w.py, w1.py, w2.py, tip.py; 2.9 of 150 s.
