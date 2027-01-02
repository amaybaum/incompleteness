# BUILD 2: the environment as supply
## Results first
1. **An endless stream with SOME order is enough; cleanliness isn't needed.** One five-cell block, a register of fixed size and one stream cell per tick keep a record about 0.007/e^2 ticks (clean stream), 0.002/e^2 (10% spoilt cells), 0.001/e^2 (30%), against 1/e for a bare cell (CALCULATED). e = chance of damage per cell and tick.
2. **Without any order nothing works (PROVED):** if the stream is fully random, the record is lost after about ln(size)/e ticks, whatever the law and the device.
3. **The limit "at most n of 2n digits" holds for ever in this stream, for every degree of spoiling, also against full diaries (PROVED),** as long as the stream's p are unknown and spent cells stay closed. So there are two separate conditions: *unknown p* gives protection, *cool x* gives repair.
4. **"Without end" is not reached.** A finite device in steady noise always fails in the end (PROVED: mean life at most eps^(-K), K its number of pairs). Five cells give only 1/e^2.
5. What stays special: the stream must be cooler than full disorder, its cells independent, their p unknown to all, and it must have somewhere to go. None of this is made by the law.

## 1. Model and law
A stream cell (x,p) comes each tick: p uniform and unknown; x=0 with chance 1-d, else random. Its order is k(d) = 1-h(d) digits, h = entropy of x (d=0: 1; .1: .735; .3: .418; .6: .135; 1: 0). Every block cell is shifted with chance e per tick (8 shifts alike).
**Contacts:** the stream cell is itself the probe. It passes the five cells (KICK's gates), collects one check S_k in x and kicks the block with its unknown p, along S_k only. Then it is *closed*: its x becomes a fact, no rule touches its p again. The fact changes places with a register digit; the old fact flies away with the cell.
**Repair:** checks 1-4 in turn, m rounds = one cycle, majority per check; the block is shifted back only if two cycles in a row show the same non-zero result. The register holds two cycles (8m digits), never more.
**By hand:** the code, the turn of the four checks (a clock of period 8m), the majority and look-up inside the register, "closed" (a mark or count on the cell).

## 2. How much order is needed (PROVED, any one-to-one law)
Order O = capacity minus entropy, given the record. All parts of the device suffer noise: a pair is replaced by a random one with chance eps = 9e/8 per tick. j stream cells per tick.
- One-to-one steps keep the order of device plus stream; what flies away can't add any; noise on every pair shrinks it on average by 1-eps (Han's inequality). So **O(t+1) <= (1-eps)(O(t) + j k(d))**.
- A device from which either digit of n records can still be had contains O >= 2n. **Hence in steady work j k(d) >= 2n eps/(1-eps).** With approximate repair put the information still held in place of 2n.
- **Full disorder, k=0:** information left <= capacity * (1-eps)^t, so life <= ln(capacity/wanted)/eps. A bigger device gains only a logarithm.
- **Sharper for this code:** if the four signs are to be zero (up to rho digits) after each repair, every period needs at least the entropy of the signs made by the damage, less rho. For e=.001, one repair per 4 ticks: .039 digits per tick; the general bound gives .002. The construction takes in 1 (d=0). So about 25 times too much; mostly unused quiet rounds.
- **Near full disorder** k falls like (1-d)^2, and the readings needed for one sure fact grow like 1/(1-d)^2 (standard majority estimate): the order spent per sure fact stays about the same.

## 3. Simulation (stream.py; sheet hashed first)
Real digits with unknown kicks against pure error bookkeeping: 24,000 readings, 0 disagreements; so the rest follows errors only. Each entry: 240 or more losses, except * (102). Bare cell: 1/e.
| stream, m | e=.003 | .001 | .0003 | .0001 | life * e^2 at small e |
|---|---|---|---|---|---|
| d=0, m=1 | 859 | 6,952 | 66,390 | 705,882* | .007, steady |
| d=.1, m=3 | 386 | 2,768 | 26,420 | 211,144 | .002 |
| d=.3, m=7 (m=5 for .003 to .0003) | 268 | 1,516 | 12,039 | 90,699 | .001 |
| d=.6, m=15 | 216 | 793 | 4,909 | - | not steady yet: .0008, .0004 |
| CONTROL d=1, m=5 | - | 498 | - | - | same as no repair (534) |
| CONTROL no agreement of two cycles, d=0 | 223 | 688 | 2,351 | 7,048 | only about 0.7/e: worse than a bare cell |
*Why:* one damage is always repaired; two within about two cycles kill. Life ~ 1/(e^2 m). m must be large enough for d: with d=.1, m=1 the noisy facts alone end the record after about 100,000 ticks without any damage; with m=3 no loss in 12 million (all runs together). Repair beats a bare cell below e of about .007 (d=0, extrapolated), .0015 (d=.3), .0006 (d=.6).
**Growth with size.** With one block and any m: no better than 1/e^2. With blocks inside blocks and parallel repair one expects exp(size^c) below a threshold in e and d, as known for fault-tolerant machines with fresh supplies: GUESS for this law, not built. Never "without end".

## 4. The limit in the stream
- **For ever, full diary, any number of observers (PROVED):** fix all noisy x of the stream. Then only x's are known, which pair to zero, and all p are fresh; N6 Theorem J applies for every such choice. Spoilt x cost function, not protection. No bound on time or memory: here renewal is real, one new hidden digit per tick.
- **Slow observers:** if waste flies faster than they can follow, no mark on spent cells is needed for *them*.
- **Observers downstream:** the waste comes to them. With closed cells it is harmless for ever (the partner is never shown). With speed as the only protection the limit falls: they show p there, others have x. If they send waste back: every partner digit that becomes a fact costs at most one digit of the limit (n+m, Theorem J). With a count mod T: after T meetings.
- **They know p of a share f of the cells.** If they choose which cells they use: one or two known cells give digit n+1 (bound n+L, L known digits used). If the machine alone takes cells as they come and observers only swap block cells, they need two gaps between repairs with all kicks known; tries succeed with chance about f^(8m) (estimate): life about f^(-8m) cycles, finite for every f>0.

## 5. Cost per tick in one line
1 unknown digit, order k(d) in (at least 2n eps, at e=.001 the construction takes 3 to 26 times the sharper bound), 2 digits of waste out, 5+8m cells of space, one clock of period 8m, an outlet without return.

## Said plainly
- The device doesn't renew itself: it lives on a flow from a cooler outside to an emptier outside. Coolness must come from the world's start (or an outside that is itself still being cooled by growing space): not derived here. Independence of the cells and p unknown to everybody are assumptions on the whole upstream past; one common source would break them.
- **Not covered:** noise in the register, clock and look-up; wrong kicks: a stream cell whose p is changed *inside* the block (N7: sometimes fatal) would bring back a loss rate ~e; preparation of the block; questions; motion on a lattice (the order of contacts is the program's). Theorems by one AI participant, unchecked. 59 of 131 s used in both cards.
