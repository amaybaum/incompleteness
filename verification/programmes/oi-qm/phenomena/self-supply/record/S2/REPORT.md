# S2: what can an observer know about itself?
Rule, terms and tags as in COMMON.md. "Unknown" = every value equally possible. "Raw known" = the value of a cell is the same in all possible cases. Half-world = one of the two parity worlds.

## 1. Answer
1. **No limit by kind was found.** The limits that hold are limits of *amount*. A closed device cannot increase the amount that is known about it. It can learn unknown parts only by using up known ones.
2. **Incoming known order removes ignorance.** On stripes any number of completely unknown cells, spread over a quarter of the columns, becomes exactly known by itself. The unknown content leaves as signals.
3. **One loss is unavoidable, but it needs an assumption.** If every cell of the whole world is hit by steady unbiased noise, every finite observer ends up knowing nothing: cells, relations, records, both slots alike. No preparation made at the start helps.
4. **The half-knowledge that COPY-1 needs has no reason in this rule.** Both slots of a cell play the same role one tick apart.

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| A1 | The only ways to rename cell values, freely chosen for each cell and tick, that respect the rule: leave alone, or reflect x to q-1-x. q >= 3: one choice per half-world (2 bits). q = 2: one per class (4 bits) | [Lean] local `Sym.classification`, `reflect`; [proof] step to the whole world | only renamings cell by cell |
| A2 | These bits are no secret: no comparison inside the world depends on them | [Lean] `Self.gauge` | says nothing against copying |
| A3 | Layers of different vacuum, each at least two cells thick, stand side by side at rest for ever. A finite region of another vacuum is never at rest | [Lean] `World.layers`; [proof] | infinite flat walls |
| B1 | A part that determines the whole device: at most as many possible states as the part has. Reached | [Lean] `part_knows_whole`, `reached` | – |
| B2 | Closed device: the same bound holds for the states possible *at launch*. Measuring oneself does not lower it | [Lean] `closed_device` | exact knowledge |
| B3 | A closed device that is completely unknown never learns anything about itself, at any tick, by any split into reader and rest | [Lean] `never_learns` | – |
| C1 | Quiet surroundings, q = 2: every box is a closed device; no difference is ever lost | [Lean] `box_closed`, `nothing_lost` | – |
| C2 | In a closed device a cell can be reset for a while, never permanently | [Lean] `no_permanent_reset`; [finite] resets of up to 47 ticks in a box 4x3x1 | recurrence time can be huge |
| C3 | Stripes: unknown columns run by a rule of their own (Rule 54), independently; all other cells stay exactly right for ever | [Lean] `World.columns` | columns not adjacent, at most two beside any other column |
| C4 | One unknown cell (both slots) per such column, any number of columns: both slots known from tick 3 on, for ever | [Lean] `World.self_reset` | stripes must be prepared everywhere |
| C5 | Any finite unknown content of such columns leaves every window. L neighbouring cells: known again after 2L ticks (L even), 2L+1 (L odd) | [proof] below; [finite] exact time for L <= 12 | time formula beyond 12 |
| C6 | It fails for compact blocks: of 2^8 contents of a 2x2x2 block (one half-world) 93 clean up by tick 40, 163 do not | [finite] | window of 40 ticks |
| D1 | All relations within a class known, no cell raw known: then no cell becomes raw known at any tick | [Lean] `never_raw` with `Corr.flip_run` | harmless: copying still works |
| D2 | Box completely unknown except for one parity of two or more slots: 1 bit available, 0 usable. No such parity ever appears as the value of a cell | [finite] boxes up to 12 cells per half-world, 60 ticks (up to 8 cells: 2,000) | small boxes |
| D3 | The relation "older slot = newer slot of a neighbour" becomes a raw known cell in one tick if the five other neighbours are known. With one of the five unknown it does not | [Lean] `use_relation`, `five_needed` | one tick only |
| E1 | Steady noise on every cell: knowledge about any finite region goes to zero, from any start | [proof] below; [finite] control on exact distributions; [numerical] | the noise is an assumption, not the rule |
| E2 | Noise only on a quarter of the columns of stripes: the other three quarters stay exact for ever, whatever happens in that quarter | [Lean] `World.others_exact` | which columns are hit is prescribed |
| E3 | The noisy columns then reach a steady state: with 1.6 % noise in 8 layers about 12 % of their cells are wrong at any tick, up to tick 1,024 | [numerical] | one size |

A1 to D3 come from the rule or from counting. E1 needs independent, unbiased noise everywhere. As far as I recall the literature, E1 is a known type of theorem (reversible cellular automata with noise forget everything), and Rule 54 is a known solvable system [reading, not looked up].

## 3. Proofs that are not in Lean
**C5.** Write one half-world of a column as a row of bits b_i. Even and odd places are updated in turn: b_i changes iff b_(i-1) or b_(i+1) is 1. N = (number of neighbouring pairs 11) + 2 x (number of single 1s) is conserved (checked on all rings of 12, which contain every local case). N = 0 only for the empty row. Look at the leftmost 1, place l.
- If l-1 is updated next, it was 0 and becomes 1, so l-1, l hold 11. In the step after, l-2 becomes 1 and l becomes 0. From then on a pair 11 followed by a 0 moves left by one place per tick for ever. What remains to its right never feels it again, because the gap cannot close. The remainder has N-1.
- If l is updated next and b_(l+1) = 0, then l stays 1 and the first case follows.
- If l is updated next and b_(l+1) = 1, then l becomes 0 and the leftmost 1 is l+1, again due for update.
So either a signal leaves to the left after finite time and N drops, or the left end moves right at one place per tick for ever and everything leaves to the right. Induction on N. ∎

**A3, finite region.** Only one class is flipped, on a finite set A. At rest means that no cell has 2, 3 or 4 neighbours in A. Suppose a cell c has 5 or 6. Take the last such c in lexicographic order. At least two of the three forward neighbours c+e_i, c+e_j are in A. Then c+e_i+e_j has two neighbours in A, hence at least 5, and comes later. Contradiction. So only isolated flipped slots rest. A flipped cube of side 6 to 16 loses its order from the edges inwards [numerical]. ∎

**B, amount.** H0 = bits of ignorance at launch, N0 = bits the device can hold. For every split into reader M and rest K at every tick, information of M about K <= N0 - H0. Reason: H(M) + H(K) - H(M,K), and H(M,K) = H0 in a closed device. ∎

**E1.** Each newly written value is replaced with probability d by a random one (q = 2: a flip with probability d/2). D(region) = 2·|region|·log2 q minus the entropy of its two slices. D = 0 means complete ignorance.
1. One tick of the rule maps complete ignorance to complete ignorance and is invertible. So with u, v the older and newer slice and w the new slice before noise: D(v,w on R) <= D(u,v on R with its neighbours).
2. Noise: given v, the entropy of the noisy w' is at least sum over kept sets K of P(K)·(|R|-|K| fresh cells + entropy of w on K). Each cell is kept with probability 1-d, so Shearer's inequality gives D(w'|v) <= (1-d)·D(w|v).
3. Let a = D(v), b = D(w|v). Convexity gives D(w) <= b, so D(w') <= (1-d)b. The next tick leaves at most d·D(w') + (1-d)·D(v,w') <= d(1-d)b + (1-d)(a + (1-d)b) = (1-d)(a+b).
So **after 2m ticks D <= (1-d)^m · 2(L+4m)^3 · log2 q** for a cube of side L. The supply grows like m^3, the loss is exponential, D goes to 0. Everything readable, by any decoder, goes with it. ∎
The bound is generous. In the runs, noise 2^-12 per cell and tick melts quiet surroundings after about 220 ticks, stripes after 400, 8x8 after 700 (torus 16x16x32, 64 runs, more than 45 % wrong).

**Half-knowledge.** The newer slot of a cell at tick t is its older slot at tick t+1. If knowledge is stationary, both are known equally well. At one tick the two slots of a cell lie in different half-worlds. So "one slot known, the other not" can last only as "one half-world known, the other not". This lasts for ever, because they never mix, but it has to be prepared. An initial state that treats neighbouring cells alike (shift by one cell exchanges the half-worlds) never produces it. ∎

## 4. Controls and negative results
- Shifting all values by 1 (q = 3) breaks the rule, as it should. Brute force over all permutations of six neighbours (q = 2, 3) and over two neighbours (q = 4, 5) agrees with A1.
- Forcing the ends of a column to the known values does *not* remove signals. They are reflected, and the column melts. Known walls are not an outlet. The export runs therefore use a world long enough that nothing returns.
- Stripes with noise in *all* cells of a slab melt although order keeps arriving (0.2 %: 49 % wrong at tick 1,024). At 0.02 % they had not melted at tick 1,024. Outflow helps only while groups of errors do not hold each other.
- 8x8 is stable against starting errors, not against steady noise. Both statements are compatible.
- Relations are lost faster than single cells under noise, about twice as fast at first. Knowing relations is no refuge.

## 5. Resource account
| | Quiet box | Stripes, unknown columns |
|---|---|---|
| Prepared | the box's known cells | stripes in all of space, both slices |
| Unknown cells | any | up to L cells in each of a quarter of the columns |
| Signals in | none possible | none as errors; the arriving stripe order is the supply |
| Signals out | none possible | a lone unknown slot becomes two signals; column of L cells: about 2L wrong cells per half-world far away |
| Ticks | reset temporary | about 2L, permanent |
| Ignorance afterwards | same amount, elsewhere in the box | same amount, in the outgoing signals (`nothing_lost`) |
| One more error | stays for ever | leaves if alone in its column; a neighbouring group may stay |
| Finite operation, T ticks | until the known cells are used up | yes; stripes are needed only within T cells of the observer |
| Indefinite operation | no permanent gain | yes for sparse noise; the outgoing record grows without bound |
General price: to bring a part with U possible states into one state, everything else must hold U·A states, A = its own initial uncertainty [Lean] `reset_price`.

## 6. Dynamics or preparation?
From the rule: reversibility, confinement in quiet surroundings, columns that clean themselves, equal role of both slots, no mixing of half-worlds. From preparation: stripes everywhere, which columns are unknown. Assumed: steady noise. In a strictly deterministic world there is only ignorance at the start. Its total amount never changes; it can become unusable by spreading into relations between many cells.

**Absolute or payable?** A2, B1, B3 and E1 cannot be paid off within their class. B2 and C2 are paid off by known incoming order plus an outlet. None of them distinguishes one kind of question from another.

## 7. Next step
Find an observer that *computes* inside the self-cleaning quarter of the stripes: columns do not influence each other, so gates must sit at crossings, where error groups can stick. The question is whether reading, acting and cleaning fit into one such layout.

Files: Sym.lean, Self.lean (Mathlib), World.lean (core), lean.log, check.py + check.log (4 s), runs.log; programs reset.py, reset2.py, col.py, quiet.cpp, domain.py, noise.cpp, export.cpp.
