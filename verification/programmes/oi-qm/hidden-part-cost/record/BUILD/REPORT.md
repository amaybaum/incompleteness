# BUILD, task 1: a world with links. First return
Files: w.py (world), c.py (reference table for chains), c2.py (local law for chains), SHEET.md, SHEET-2.md (hashed before the runs). 23 of 150 processor seconds.

## Results
1. A finite reversible world with a link gives **S = 280/99 = 2.828283** (quantum limit 2.828427), with another table 4, and without the link 2. ALL CASES of the hidden digits, four settings, three time orders (first A, first B, same tick). No signal in any of them.
2. **Per pair: one two-valued digit travels, over one link, in one tick**, whatever the grid distance. On average 12/29 = 0.414 digit is enough for S = 82/29 = 2.8276 (CALCULATED exactly; the bound itself is Pironio's).
3. **Observers who decide can't signal, if one shared digit u per pair is uniform, fresh and never readable.** PROVED below; ALL CASES for two pairs (8 x 8 plans).
4. **Chain:** never-met ends get the same S. The law must join the two links at the joint measurement *if neither end has been measured yet*. In all other orders a digit handed on along the old links does it.
5. **Contact:** laying links and sharing digits needs only sums. The result needs one product, setting times travelled digit. Without it S <= 2.

## The world (w.py)
Ring of 41 places, two pair cells and one resting observer cell per side. A pair cell carries place, velocity, hidden: link name l, u (2 values), n (0..N-1), arrived digit m, flag e, role; visible: setting s, result y (each with a blank value). One tick is a fixed sequence of layers, each one-to-one:
move; two pair cells at one place write each other's name into l, and u, n of the first are added into the second; observer at the cell: flag e notes whether a digit has already arrived; setting s added; s added into the register m of the linked cell; result y added; y added into the observer's memory.
Result: first measured y = u; second y = u + a b + [n < k]. Then S = 4(1 - 2k/N); N = 198, k = 29 gives 280/99; k = 0 gives 4.
Distance when measured 14 places; in the case (5,9) four ticks lie between the measurements, so nothing could run along the grid.
Reversible: every run was run backwards to exactly its start, also 3000 random nonsense states (samples; each layer is one-to-one by construction as it adds functions of registers it doesn't change).
**Written in by hand:** the table (k, N, the product), the roles, the jump over the link in one tick, blank registers at the start, u and n uniform and fresh, the paths and the observers' places, the ban on reading u, n, m. The value 2.83 is an input here, not a result: k = 0 is just as lawful.

## Counting (question 2)
- Travel 1 digit, 1 link. Zero is impossible for S > 2 with free settings (Bell; Main lines 368-385).
- Supply per pair: 1 bit (u) for "no signal", log2 N for the precision: 7.6 bits at N = 198. S moves in steps of 8/N, so for error d about log2(4/d) bits are enough. N = 34, k = 5 gives 48/17 = 2.8235.
- Links: 1 per unmeasured pair cell, gone in use. As a register it is a name, log2(number of cells) bits per cell; as an edge of a state-dependent graph (option a of Main 3.3) it is degree 1.
- u is used up: the first result shows it. Using the pair again would mean u is known. CONTROL: u known gives a signal of 70/99. With P(u=0) = 1/2 + h/2 the signal is h times 70/99 (PROVED: linear in the law of u). n doesn't need to be uniform for "no signal", only for the value of S and for independent runs.
- Order: the joint chances of all visible facts are equal in all orders (PROVED: u uniform, sum of results fixed; ALL CASES). In the hidden part it does show: at a = b = 1 for 338 of 396 hidden states the results themselves change when the order is swapped. So the law needs a real "first", though nobody can see it.

## No signal for observers who decide (question 3)
**Claim (PROVED).** m pairs, each measured once per side. A's settings and times may depend on A's earlier results, B's on B's, in any way; also private chances. If u_1..u_m are uniform and independent of n and the rest, A's results are m fair independent digits whatever B's plan is.
Proof. Fix n, the private chances and B's plan. Take any string y of A's results. It fixes all A's settings and times. Go through the pairs in B's order: B's setting and time for pair j follow from B's earlier results, and these from u of the pairs already treated. So it is known who is first, and u_j = y_j (A first) or y_j + a_j b_j + [n_j < k] (B first). Exactly one u for each y; hence each y has chance 2^-m. Same for B. []
Works for any table with u added, also S = 4. So "no signal" doesn't pick out 2.83.
ALL CASES: N = 7, two pairs, 8 plans per side, 3 time orders: each side sees one table only, and the joint tables agree between the orders.
**It rests on:** u uniform; u and m never readable. If anything in the world can copy m, it reads the distant setting directly. Fits Valentini's result and `admixture_sig`. It is an assumption about the start and about which contacts exist, not a consequence of the law.

## Chain (question 4; c2.py)
Reference (put in by hand, quantum rule): joint measurement j shows two digits K_j; for every value of K, y1 + y_end + sum of K_j[a] = a b + [n < k], everything else uniform.
Local law: a pair shares w0, w1, n.
- Left end first: y = w_a, sends a. Right end first: y = x_0, sends the one digit z = x0 + x1 + b.
- Right end second: y = x_a + a b + [n<k]. Left end second: y = w_a + a z + [n<k].
- Joint measurement: K = w + x. If z has come: K = w + x + (0,z) + [n<k](1,1). If a has come: hands a on. If neither: tells each partner the other's name (new link).
ALL CASES: 2 pairs (6 orders), 3 pairs (24 orders) with S = 280/99, 4 pairs (120 orders) with S = 4: every order gives exactly the reference table. No signals (2, 3 pairs), also from the ends to the joint result. Without looking at K the ends show no correlation at all.
CONTROL without joining: S = 2 exactly in the two orders with the joint measurement first, 4 in the other four.
- **Joint measurement last or in between:** no influence needs to run from end to end. If the right end is measured before the joint measurements, one digit over *one* old link is enough for a chain of any length (the proof is the sum above: all w, x cancel).
- **Joint measurements all first, settings chosen later:** for fixed K, S > 2 needs influence between the ends (PROVED, Bell). Along old links that is m links (plus m-1 joints), at least m ticks at one link per tick; with a joined link 1 tick.
- Cost of joining: 1 tick per joint measurement, one name per side. If all happen at once, passing names on takes about log2 m rounds (GUESS, not programmed).
- The joined link connects cells that never were neighbours. PLAN allows links to be laid only between neighbours, so this needs an extra permission, "two links meeting in one place may be joined". Otherwise the path of old links must remain, with the used cells in it, and time grows with m.
- c2.py is an event list, not a world on a grid; its reversibility is not run.

## Kind of contact (question 5) and ../BELL
- With results linear in a and b, S <= 2 for all 8 tables (ALL CASES); agrees with `a5_cell_bound` in the additive class.
- One product (a times arrived digit) gives 4; the fine value needs a second non-linear piece, [n < k].
- NPREP names the ways out of its bound. This world uses two: a non-additive result, and hidden digits that aren't available as records. NLREACH's triangle also gets 3 and 4 with a switching contact, but inside the reach of the graph; here the link supplies that reach.
- `rob_iff_local`: a law whose signals are absent for *every* start is local. So here "no signal" must depend on the start, and it does (u).

## Limits
Two settings per side, one kind of question; not all questions on a pair (known: one bit is enough, Toner-Bacon), no large joint questions. Nothing is said about whether OI's law contains such a contact: the pair law of SM line 110 bends a neighbour by at most two places and lays no long link. Corrected on the way: contact loops had to be undone in reverse order; one two-pair run had an observer in the way of an incoming cell (distance 4) and was replaced by distances 5 and 12.
