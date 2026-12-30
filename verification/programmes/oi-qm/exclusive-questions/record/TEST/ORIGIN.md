# ORIGIN: can the half-known start come from the additive law? No as a whole; for one step, near a record, yes - but not usefully
u = now, v = before; [f,g] = sum f_u g_v - f_v g_u; K = all linear quantities whose value is known; q prime where ranks are used. Patch P: all cells within R steps of the centre fully known, everything else uniform (visible known, hidden uniform). Lattice cubic and large against R and the times.

**(1) Whole world. PROVED**
- The law only moves K by a bracket-keeping invertible map. So dim K and rank of [ , ] on K never change; one start can be turned into another by *some* bracket-keeping map exactly if both numbers agree (Witt).
- Half-known means rank 0. So it can come only from rank 0. One fully known cell gives rank >= 2 for ever. Patch: dim = rank = 2|P| for ever. Uniform world: K = 0 for ever, and no question can be asked at all.
- *Fresh record* (one cell, both digits unknown, independent, at time T): what is still known of the rest is K with two linear conditions. Each lowers the rank by at most 2, so rank >= 2|P|-4. For |P| >= 3 the surroundings of a record are never half-known as a whole.

**(1b) Looking at a region: the front**
- PROVED (T <= R+1, every q): after T steps a cell at distance <= R-T has both digits known; at distance R-T+1 exactly one, always "before"; further out neither. Reason: v(T) = u(T-1) depends only on cells within T-1 steps; u(T) contains the unknown digit T steps straight outwards with factor 1. After T = R+1 no single cell shows anything known.
- So every cell on its way from known to unknown is half-known for exactly one step, and nobody put that in.
- PROVED: at T=R the six neighbours of the centre together have exactly six known quantities, their "before" digits, rank 0: exactly half-known instruments, window **one step**.
- But: only among these six cells. At T=R the quantities u_e - (sum of v over the five outer neighbours of e) are known too; with v_e they have rank 12. The second digit is not lost, only spread over the next shell. CALCULATED: within radius 2 [dim,rank] = [12,12] at T=R; [6,0] at T=R+1; nothing at R+2 (cubic, side 9, R=2, q=2,3; R=3, q=2; q=3 up to T=R).

**(2) The two families**
- Family A: digits with (place + time) even; B: odd. Both digits of a cell belong to different families; inside one family all brackets are 0. "Only one family known" is therefore a half-known start.
- PROVED: a shift by one site commutes with the law and exchanges A and B: the law treats them alike. The numbers of known A-digits and known B-digits are each constant. A fully known patch has equally many (|P| each), so it never becomes a one-family world.
- Different radii a, b for the two families stay different, but must be put in. The one-step window above is a one-family window (all six v_e belong to the family of x). It comes from the place of the record at the front; one site further the other family has it.

**(3) Is T5 met in the window? No.** Fresh record at the centre at time T:
| Time | What can become a fact | Status |
|---|---|---|
| T <= R-2 | the pair, two steps later | PROVED, every q |
| T = R-1 | x at step 1, p at step 2 | PROVED. Pair: never on the cubic lattice (q=2, side 7, up to 3 steps) and the square one (q=2 up to 5 steps, q=3 up to 3), ALL splits, R=1. On a line: pair at step 2 |
| T = R | x at step 1; p never in the steps tested | x PROVED; p ALL splits, R=1, same sizes |
| T = R+1 | nothing (q=2, R=1; square lattice q=3, side 9: x through the closed edges) | ALL splits, same sizes |

Proof: let e be a neighbour, B_e = e and its five outer neighbours n; B_e and B_-e have no common cell. Step 1: u_e - sum v_n = x - v_e(T). Step 2: u_e - sum v_n = [sum of the six u(T)] - p - u_e(T), and v_e = x + sum u_n(T) - v_e(T). At distance 1, v is known for T <= R and u for T <= R-1; u_n(T), at distance 2, for T <= R-2.
This also improves result 2 of the report: known starts within distance 2 are enough.
- At T=R p is not a question (no procedure), so T5 is not even defined. At T=R-1 the same start makes first x a fact, then p, never both in the steps tested, without anybody choosing. This is the nearest thing to exclusion that arises by itself. But it is scarcity: one more known shell, or the record one step earlier, gives the pair. Class: **temporary exclusion**. Longer times and larger R at T=R-1: unresolved.

**Theorem (obstacle).** Premises: additive rule, cubic lattice, q prime; start = patch of radius R >= 2 fully known, the rest uniform; fresh record independent of both; the record may come at any time. Then (a) the rest of the world is never half-known; (b) for a record that comes at T <= R-2 the pair (x,p) is a fact two steps later. So T5 fails for this class of starts. It can return only if the class forbids such records or patches, and that prohibition is again put in by hand.

**(4) Extensions**
- *Longer range:* no change to (1), since it stays linear and keeps the bracket if links are equal both ways; the front only gets thicker, and links to sites of the same colour join the two families.
- *Own-value term or link matrices* (opposite links transposed): no change to (1), for the same reason; the own-value term joins the families, so it helps reciprocity, not the origin of the half-knowledge.
- *State-dependent links / nonlinear rule (also the rounded one):* the only one that can change (1): only the number of possible states is preserved, not the bracket rank, so the proof fails. Whether half-knowledge then arises is unresolved.

**Expectations:** E1, E2, E4 held. E3 held; the pair at T=R-1 (left open) is absent in 2 and 3 dimensions and present on a line. Controls: line computed by two separate methods with equal results; half-world split agrees. Processor time for this task 23.7 s.
