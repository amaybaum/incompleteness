# REUSE, card WAY OUT: can used cells leave the observers' reach for good by ordinary motion?

**Verdict: only with extra premises.** There is a simple local one-to-one law in which a used cell that has got out is gone for good (PROVED). The law does not force it to get out. Whoever stands on the exit line reads it, and then both digits of a record are facts. Four premises stay and must be said:
1. Nobody who can touch a used cell stands on its line ahead, or gets there in time. The deadline is in 2.
2. Outside a bounded region there are no bodies at the start. Clean cells must still come in from there.
3. The observers stay in a bounded region. Otherwise their memory grows and the long life is lost.
4. The world is not finite, or only times shorter than its size are meant.

## 1. The law FLY (written in by hand)
- Sites of Z^3. **Light cells** (visible g, hidden h) move one site per tick in one of 6 directions and never rest. **Bodies** (records and all equipment: fact c, pair x,p) move at most one site every second tick.
- Contact only if exactly one light cell and one body share a site. Three kinds: K: c += x, p and h change places. T: the same, then (x,p) becomes (p,-x). M, a mirror: the cell turns back. Two light cells on a site: nothing happens.
- One-to-one: PROVED (each part has an inverse); 300 random crowds with 1,039 contacts, forward and back, 0 faults.
- Clean cells come up from below, used ones go on upwards. In and out never meet. If beams do cross, they pass through each other.
- Start: h of the supplies unknown to all, evenly spread. Who sends the supplies is not explained here.

## 2. Who can still reach a used cell
**Theorem (gone), PROVED.** All bodies are within distance r0 (steps along the axes) at time 0. A light cell that was once within r0+(t+1)/2 and is later outside never meets a body again. Reason: it left moving outwards. Its distance grows by 1 per tick, that of the bodies by at most 1 in 2 ticks. Only bodies can turn it, and it meets none.
- Samples: 4,997 cells that left, 0 met a body of the ball again. CONTROL with mirrors outside: 447 did.
- **Deadline, PROVED:** a cell leaves a point upwards. A body at height a above it and r to the side can catch it exactly if a >= 0 and r <= (a+f)/2, rounded down (f = 1 if the body moves on the first tick, otherwise 0). Behind: never. ALL CASES of a box: 414 starts, all walks, 0 off.
- Sending something ahead helps only if it is a body. Light does not touch light. So a catcher must have started early enough at half speed.
- One record, all contents. Nobody ahead: p fully open. A T-body on the line at height 1, 2, 7 or 20: p named. Mirror ahead at 5 or 15 with a reader behind: p named.

**No mark helps instead of motion, PROVED.** Suppose a site rule is one-to-one and turns some fresh cell into a used one. Then it cannot leave every used cell used: the used states would already fill all their places. So some contact always opens a used cell again. ALL CASES for up to 4 cell-body states: 39,764 marking rules, 0 with a lasting mark. This is for finitely many states per site; an unlimited counter escapes it.

## 3. What observers gain
- **Catchers on the line:** everything. The limit "n of 2n digits" is a statement about cells that were let go, not a barrier against any contact.
- **Mirrors at distance D:** the cell is back after 2D ticks. A mirror must be a body on the line, so the same deadline holds.
- **Helpers far away:** a body outside at the start breaks the theorem. Premise 2 must cover all bodies.
- **Memory in a bounded region of V sites:** bounded, by about 3 digits per body plus 12 V for light (at most one light cell per direction and site).
- **Memory when they spread:** two mirrors D apart keep 2D cells going round (checked for 5 and 20). So a fixed number of bodies can hold ever more digits, up to the number of cells received, at most about t^3.

| lifetime by Theorem C (q=2, R0=40, error 1 %) | N=200 | N=300 | N=400 | N=800 |
|---|---|---|---|---|
| bounded memory | 1.0e3 | 1.1e9 | 1.2e15 | 1.4e39 |
| +0.001 digit per step | 760 | 2.5e4 | 5.6e4 | 1.9e5 |
| +1 digit per step | 11 | 41 | 72 | 202 |

CALCULATED. With growth alpha the life is at most about (N-3R0)/(3 alpha): linear in N, no longer exponential. This is not only a weak proof: observers who keep every fact really do break a store after at most N+n unpredictable facts (earlier record).
Theorem C assumes KICK's contacts and suitable, changing stirring. That FLY can supply the stirring is NOT shown.

## 4. Finite total world
- Everything comes back (PROVED, one-to-one on a finite set).
- Ring of length L, waste sent straight out: back after about L-r0 ticks at resting observers, about 2L/3 at spreading ones (L=100: 96 and 64). With a reader on the ring, p was open before the return and named after one round (L=16 and 24).
- **Best possible, PROVED:** w unknown digits per tick are to stay outside. The outside must have room for them. So the way out lasts at most (digits outside)/w ticks: linear in the volume, whatever the law. Clean cells run out in the same way.
- An exponential time is possible for a well-stirred *store* (Theorem A), not for the way out.
- So for OI's finite world: "for good" is wrong. "For times much shorter than the size" is right.

## 5. Expanding space (MODEL only, put in by hand)
Distances grow by the factor 1+H per tick.
- A used cell reaches only what is now closer than 1/H; a mirror returns it only from closer than 1/(2H) (CALCULATED: 1.001 and 0.500 for H=.001).
- So premise 2 shrinks to a finite one: empty up to the horizon. Memory in reach stays bounded too (argued, not checked).
- Price: only a finite number of clean cells ever arrives, unless new ones are created. New sites need an unlimited state. So it cures premises 2 and 3 but not the supply. A horizon does not remove a catcher who already stands nearby.

## 6. Checks and faults
- fly.py, out.txt; sheet written first (SHEET.md, SHEET.sha). 10.1 of 110 s.
- **The first run missed the sheet twice:** E2 7 starts off, E3 160 returns. Both were faults of my program. E2 cut off walks too early. E3 also counted cells that began outside and flew in; the theorem does not cover those. The sheet's wording of E3 was too wide in the same way. First version kept: fly_first.py.
- E4, body walking in from the side: one contact only brings p into the body; a second cell is needed to name it. Added after the first run. E6 to E9 were added after the sheet.
- Not done: repair and store inside FLY; noise on light cells; a law that produces its own supplies.
