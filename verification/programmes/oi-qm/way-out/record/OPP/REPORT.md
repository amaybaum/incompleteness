# OPP N9: can observers fetch used cells back?
B = region the observers control, radius r. c = greatest speed. "Opens" = both digits of one record become facts at one place. Contacts: KICK's (a used cell holds the record's partner digit; any pair that meets it and may exchange with it takes that digit over).
## Verdict: the claim is false as stated; it becomes true with a premise about what lies AHEAD
| Observers | Can they get a used cell? | Label |
|---|---|---|
| chase it from behind, start after it left | **never**, if it flies freely at speed c | PROVED |
| stay in B for ever and send nothing that stays ahead; outlet lane free | **never**, once the cell is out of B; while it crosses B: yes | PROVED |
| stay in B, but the incoming stream crosses the waste on the same sites | **yes, at once, without an outpost: the stream brings the digit home** (tick 4 in the test) | PROVED by example |
| sent something ahead earlier (outpost, slow messenger, mirror) at distance D | **yes, after about D/c.** No return trip needed: the known digit x can fly along with the waste | PROVED by example, D=5..40 |
| spread in all directions (closed shell) | yes, every cell | PROVED |
| finite world, free flight, whole-number speeds | everything is back after at most L ticks (L = side), in every dimension | PROVED; ALL 3,420 cases L=3..12 |
So greatest speed gives a head start, not a lock. **It protects from pursuers, never from what is already ahead.**

## 1. What can't be fetched (PROVED)
**Theorem 1.** A cell leaves x0 at speed c in direction e and nothing disturbs it. Something at y at that moment can ever influence or meet it iff (y-x0).e > 0 (round light cone). *Proof:* |x0+cte-y|^2 <= c^2t^2 means |x0-y|^2 <= 2ct (y-x0).e, which some t satisfies iff the product is positive.
- So: if all that observers control lies level or behind at departure, that cell is lost to them for ever, whatever they do later.
- On a lattice whose cells may move one step along every axis at once, the cone is a cube: things level with the cell along an axis can still reach it sideways. Condition: no coordinate of y is behind where e moves. ALL CASES, 8 directions, 168 places, both cones: 0 disagreements.
- Slower than c: a faster pursuer always gets it. **Waste must move at the very top speed**; slower waste is safe only from slower observers.
**Theorem 2 (no protection from the law alone).** If a law can run backwards by turning speeds round, some state of the outside brings every cell home: the turned-round one. The claim can't hold for all starts of the outside.

## 2. The attacks
- **Head-on stream.** Stream cells are pairs with x known. One that meets a used cell takes its digit and carries it into B; there it is turned and asked. The supply is the mirror. *Remedies:* separate lanes (test: never opened in 60 ticks), or a rule by which used cells don't react with the stream (that is again a lock). On a line both can't use the same sites; from two dimensions on, separate lanes are possible.
- **Exit guards.** From the contact to the edge of B the cell passes at most r/c+1 sites. A closed device rim or a lock is needed there. **But a small lock is enough:** a counter with more values than possible meetings on the way, about r/c+2 with one contact per site and tick, so log(r) digits. Speed then replaces only the UNLIMITED part of the counter.
- **Running backwards.** Turning round everything within rho at time tau restores B at 2 tau iff rho >= r+tau (speed 1). Reversible gas with collisions, 100 runs each, tau=5, 10: 0% at r+tau-1, 100% at r+tau. So from inside B alone reversal is useless once something has left; it needs hands on everything as far as the first cell has flown.
- **Uncontrolled matter outside.** Used cells scattered at random (mean free path 5, r=3) are back in B within 20,000 ticks: 98% on a line, 60% in a plane, still rising in both; 20% in space, levelling off (CALCULATED, 8,000 each). The positions return; a digit exchanged or damaged on the way may not. An outlet through a medium leaks.
- **One caught cell is enough** for digit n+1. If waste leaves in a random direction, K outposts of unit size at distance D catch a share of about K/D^(d-1) (estimate): life about D^(d-1)/K departures.
- **Upstream the same in mirror image:** an outpost ahead in the supply can learn the stream's p. "Unknown to all" needs the same premise on the other side.

## 3. Many observers, shared notes
- **Within a region only the sum counts, and it is bounded by space:** R <= s*V(r) with s digits per site (PROVED).
- **Flight is memory exactly if it comes back.** Between two mirrors D apart a lane holds up to 2D cells' worth of digits; this counts in R. What flies away with nothing ahead counts as erased (CRIT's Theorem C allows erasing).
- **Travel time doesn't weaken a full diary (PROVED):** N digits taken from one window need at least N/b ticks (b per tick); a note taken t ticks ago can fly out and back within that time. Even one lane with a mirror holds a digit per tick. The final sum costs no extra order of time. It weakens only plans that must react at once to notes at distance D: delay D/c.
- **Growing observers end the store's guarantee early:** a front moving at v has R up to s*V(r+vt), so Theorems A and C say nothing after about (N/3s)^(1/d)/v ticks: a root of N, not exponential. This ends the guarantee; an attack isn't shown.
- **Against N8's store (PROVED):** its theorems need the whole store stirred between two contacts. In a local law that takes at least (size of the store)/c ticks, about N^(1/d). So contacts must be that rare, or the theorems don't apply. And N > 3R means: if observers may fill all of B with notes, the store needs more than three times B's space, so it can't lie inside B.

## 4. The finite world of OI
- One-to-one on finitely many states: every state comes back (PROVED). "Out of reach for good" is impossible; only "for long enough" can be true.
- **How soon:** free flight: L/c, whatever the volume. Any motion: with f used cells out per tick and s places per site, after s*V/f ticks a used cell must be back or the outflow stops (PROVED, counting). With strong stirring outside the exact return of a digit can take exponentially long, but then clean supplies are used up after at most the clean stock/f ticks.
- **Usable before the store has protected long enough? Yes in free flight.** The guard stands where the cell comes back at a known tick; ring test: opened at tick L for L=5..40. The store's time q^((N-3R)/3) would need L of that size. A finite world therefore needs waste that is stirred in, not waste that flies.
- If the partner digits go back into the store and only repair signs leave, returning waste no longer opens records directly. It counts as memory R and as dirt.

## 5. Weakest extra premise
**"Open ahead":** whenever a used cell leaves, everything on its later path that could exchange with it lies outside the causal future of all observers, and carries nothing back to them.
- Sufficient (PROVED: then nothing at the observers' places ever depends on the digit). Necessary within KICK if observers may arrange what they reach: one meeting ahead with an open cell is the attack in section 2.
- It splits into: (a) top speed, (b) lanes free of the incoming stream, (c) a small lock inside B, (d) **observers never get ahead: confined for ever**, (e) no walls or matter that turn cells round.
- (a)-(c) can be parts of a law. **(d) and (e) can't: they are statements about the start and the outside,** a kind of one-way condition at infinity. Expansion that carries matter off faster than c would give (d) and (e); that is a further premise, not in these laws.

## 6. Limits
- fetch.py: the attacks are written in (which cell is asked when); it checks that they open the record and that controls don't. The pursuer rows only repeat Theorem 1. The controls are single plans; "never" rests on the proofs.
- Not covered: used cells hidden again by store digits before leaving; random motion that carries exchanges along; bent space. Theorems by one AI participant, unchecked. Sheet hashed first; P1-P6 held (P5 in the plane is still far from 1). 15.2 of 130 s.
