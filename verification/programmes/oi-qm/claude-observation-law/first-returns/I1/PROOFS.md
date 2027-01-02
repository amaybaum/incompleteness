# PROOFS (I1)
Notation: cells n in Z^d, 2d neighbours. "Released form": x_{t+1}(n) = g(neighbours at t) - x_{t-1}(n). "Finite object": finitely many cells differ from vacuum 0.
Width: largest extent of the non-zero cells of (x_t,x_{t+1}) along an axis.

## T1 Two-way law for the released form (paper)
Values in Z/q, any q>=2, d>=2, g(all 0)=0, and a single non-zero neighbour a gives g = c(a), the same for all 2d directions.
(i) If c(a)=0 for all a: the bounding box of the initial pair contains the object for ever. Proof: a cell just outside a box has at most one neighbour in it, so its
 new value is c(a)-0=0. Hence nothing leaves, nothing moves, and no signal crosses the vacuum.
(ii) If c(a)!=0 for all a!=0: no non-zero finite object has bounded width for all later times.
 Proof. For an axis and side let R_t be the outermost level of supp x_t (-infinity if empty). If R_t>=R_{t-1}, the cell one step outside an outermost cell sees exactly one non-zero
 neighbour and was 0 before, so it becomes c(a)!=0: R_{t+1}=R_t+1, and so on for ever. Otherwise the side recedes at every step by at least 1. Suppose the width stays bounded.
 On every axis one side then advances by 1 per step and the opposite side follows. So after time t every cell of the object has |n_i|>=t-C on all d axes, |n|_1>=d(t-C).
 But influence travels one edge per step: |n|_1<=t+C'. Contradiction for d>=2 and large t. QED
Consequences. The released rule has c(a)=a: case (ii) for EVERY q>=2, d>=2. Because the rule is linear, the difference of two solutions is a solution. So no deviation from any background stays compact, two
 objects never influence each other, and nothing is repaired. In d=1 compact packets f(n-t) exist: translation without interaction. For q=2 one of (i),(ii) always holds.
Escapes: a law with c(a)=0 for some a and not for others (needs q>=3; the rounded rule is of this kind), or a law outside the released form (W and K below).
Real normalised rule, d>=2, finite data v=x_1,u=x_0: x_t(n)=integral of e^{ikn}[sin(t w)v^ - sin((t-1)w)u^]/sin w. 1/sin w is integrable for d>=2 (singular ~1/|k| at two points),
 level sets of w have measure 0, so x_t(n)->0 at each cell (Riemann-Lebesgue): no bound object.

## T2 No eternal capture; the bill for recovery (paper; abstract core in Lean: `no_capture`)
Law: injective, commutes with translations, finitely many cell values reachable at bounded width. If a finite configuration has bounded width for all t>=0, it is periodic up to a translation; so
 it had bounded width for all t<0. Proof: configurations modulo translation of bounded width form a finite set; the induced map is injective; an orbit staying in a finite set repeats, and injectivity
 carries the repetition back to the start. QED
 (a) A thing that arrives from far away can never be absorbed for ever by an isolated object: something leaves, or the object grows without bound. (b) At any fixed time after N distinguishable
 impacts, the N end states are distinct. If the object is in one of m states (phase, place), the debris carries at least log2(N/m) bits. Recovery needs empty surroundings to take them.

## T3 Law W: x' = S/d - before if d | S, else x' = before (S = neighbour sum, integers) (paper; one-site identity in Lean)
 The two parity classes of space-time never interact. For one class let w(n) be the latest value at n.
 (i) E = 1/2 * sum over edges (w_n-w_m)^2 is exactly conserved. Proof: as a function of one value y with fixed neighbours, E = d y^2 - S y + const, and
   d(S/d-y)^2 - S(S/d-y) = d y^2 - S y. Simultaneously updated cells are not neighbours. (ii) The step is an involution in "before", so the law is reversible. It is symmetric under x->x+c, x->-x.
 (iii) Finite objects: a set A has at least 2d|A|^((d-1)/d) boundary edges, each with |difference|>=1. So the number of non-zero cells is at most (E/d)^(d/(d-1)) for ever, d>=2.
   Every separated piece has E>=d (one cell: exactly d). So there are never more than E/d pieces. An object with E<2d cannot split. |w|<=E/d. So matter never thins out to nothing.
 (iv) The bounding box grows only next to a face cell whose value is a non-zero multiple of d. If all |w|<d for ever, the object is confined to its box. A mover needs |w|>=d, so E>=d^2.
 (v) Finite alphabet: with D = sum of centred differences (x_m-before) mod q, set x'=before+D/d if d|D and the step undoes itself, else hold. It is a bijection for every q and every state (each site map
   is an involution). It equals W as long as |x_m-before| and |x_m-x'| are <q/2; since |difference|<=sqrt(2E), q>2 sqrt(2E) suffices. Calc: q=5 suffices for glider + single.

## T4 The carrier (Lean, `Glider.lean`, axioms propext, Classical.choice, Quot.sound)
 d=2. State: value 2 at (0,0); next layer value 1 at (0,1),(1,0). `glider_forever`: for all n, after 4n ticks the state is the same, translated by (n,n), times (-1)^n.
 Layers: {2} ; {1,1} ; {-1 at (0,0), +1 at (1,1)} ; {-1,-1} ; {-2 at (1,1)}. E=8, 3-4 cells, speed 1/4 per axis, max |w|=2, and T3(iv) gives d^2=4 <= 8.
## T5 Two targets that survive every single impact of this carrier (calc, exhaustive, exact integers)
 Targets: "single" (one cell +1, period 4, E=2) and "bar" (two neighbours +1, static, E=3). One incoming smallest glider, vacuum otherwise.
 By translation symmetry the cases are finite: offsets, phases, signs, directions. Single: 224 contact cases of 928 (contact only for |offset|<=3; window 14). Bar: 256 contact cases of 480
 (|offset|<=4; window 7). In ALL contact cases: one glider leaves, the target is back in its own cycle; it moved by 2 cells in 64 of 224 and 16 of 256. Bar: checked again 200 ticks later.
 Induction: any number of such impacts, one after the other with the previous glider gone, is survived. NOT covered: overlapping impacts, other projectiles, other backgrounds.
## T6 Law K (paper + calc): cell x holds a bit n(x,v) per velocity v in Z/m; kick v->v+F(x), F(x)=sum_{1<=|y-x|<=R} sgn(y-x) rho(y); drift x->x+v
 Both steps are bijections of configurations (kick: cyclic shift of the bits in a cell, F depends only on rho, which the kick keeps; drift: a permutation of bits). Momentum mod m and number
 are exact (sgn odd). Galilei boosts by integers are exact. So bound pairs move at any speed. Shown for d=1; componentwise sgn gives any d.
 Pair w->w-2sgn(r), r->r+w. States with |r|<=R for ever, R=1..8: 9,15,27,43,59,69,89,109, all exactly periodic (periods 4,6,8,10 and the trivial 1, which the cell law excludes).
 A kick on one member is survived iff the new (r,w) is in this list: 459 kicks tested, 127 held, 0 mismatches. Force off: the pair separates.

## Numbers
 K, third body u=1..8, all phases: survives 63-83 % per impact (R=1..8), same orbit 25-43 %; no trend with R. No undecided case.
 K, three bodies, 48180 states: past three free -> pair + one: 2424 of 28840 (8.4 %, weighted by residence in the window); escaping past with bounded future: 0 (required by T2).
 K, N bodies: escape median 6 ticks at N=5, 3 at N=8; with force to nearest cells only 11 at N=5..8.
 W d=2 exhaustive 3x3, |x|<=2, one class: 5 glider kinds, E=8,11,20,22,24. Periods 8 (4 with sign flip),9,18,8,14; axis and diagonal.
 W restoration per altering contact (wait <=2400): bar 130/130, sq2 10/35, sq3 69/94, sq4 26/51. Without waiting (176 ticks): single 912/912, bar 369/421, sq2 38/98, sq3 59/119, sq4 18/78.
 W absorbed gliders (none out at 176): 26 of 26 re-emitted within 2376 ticks; target restored in 18.
 W two gliders, contact cases: head-on 68: 48 two out, 8 one out + standing object, 12 nothing out by tick 400. Right angle 108: 72 / 8 / 28.
 W double impact on single: 437 of 819 two gliders out + single (preparations include a few where the two cancel). E=11 glider on single: 135 contacts, 91 as before, 18 give E=5 standing + E=8 glider, 26 one lump E=13.
 W one-cell defect +-1 within 2 cells: glider survives 176/400, single 0/200, bar 0/200, sq4 6/200.
 W litter (+-1 density p), glider still present after 1000 ticks: p=0:40/40, .002:36, .005:29, .01:27, .02:22. Disorder p=0.2 without launch: 5 of 12 fields show a glider within 400 ticks.
 W smooth pulse (width 6, A=50..5000), t=100: mean radius 8.8-11 against 66.8 linear, correlation -0.03 to -0.02. Floor rule: 0.47 at A=5000.
 W d=3: no mover in 2x2x2 one class |x|<=3 (2.9 million up to sign), 59048 + 44000 axis-symmetric 3x3x3 seeds; diamond lattice 40000 seeds: none.
 Rounded rule d=3: 2x2x2 seeds: 1 of 160 stays compact; width 40-50 at t=100, sum|u| grows from tens to 1e3-1e5.
## Runs: 46 attempted, 43 succeeded, 3 failed (Lean: timeout, bad script edit, rewrite error; fixed). Two verdicts void and repeated: 2c (classifier), 9c (classifier).
 9d was first run with shorter times than sealed; repeated with 40000 seeds at 200 ticks, not the sealed 200000. The A=6 part of 11a was not run. All controls of energy, reversal, momentum passed.
