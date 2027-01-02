# TEST: definitions, controls, what the papers say
**Result in short**
1. The definitions sort all controls rightly only after three repairs (R1-R3).
2. Additive rule, surroundings fully known: after two steps each of the six neighbours holds both digits. No T5. PROVED, every q >= 2.
3. Additive rule, surroundings half-known (below): T5 holds for x = value now, p = value before of one cell. PROVED for every q, size, time. T6 too, for prime q. This is **conditional exclusion**: the premise about the starts is put in by hand, and the papers do not contain it.
4. That x and p never influence each other: on a lattice with two colours they sit in two families that never meet. So 3 gives no reciprocity by itself.

**Definitions**
- World: cells, a bijection F. Record R = one cell (or several). Model = law + allowed starts. A start is a distribution P on (record, distant cells E) times a separate distribution N of the other cells ("surroundings"). Allowed surroundings must be closed under "two on separate places"; otherwise one only shows that one had one instrument.
- *Region B gives o* at time t: o is a function of B's content at t (quantum control: a measurement on B). No reader is named, so "who may read both digits" cannot smuggle in exclusion. That belongs to T4.
- *Fact*: at one moment t two regions without common cells give the same o with certainty. *Procedure*: allowed N, moment t, fact o.
- *Correct for x*: (o, every allowed fact about E) has the law of (x, that fact), for all allowed P. A *question* must have a correct procedure.
- T1: some allowed P with x not certain. T2: a correct x-procedure after which the later law of p differs from the law without it. T3: a second x-procedure afterwards gives the same o. T4: a listed observer has x-procedures and p-procedures but no joint one, while the full class has one.
- **T5**: x and p both are questions, and no procedure has as its ONE outcome a pair (o,o') with both parts correct for all P.
- **T6**: for every procedure with outcome pair (o,g), o correct for x, the law of g given the record depends on x only.
- *No cheating with random answers* (PROVED): if every record state r lies in an allowed start for which x is certain, a correct o equals x(r) always. (On that start o must be the certain value; it has weight on r.) Without such starts (e.g. only fully random records) a coin can count as correct: then T5 is not usable. Questions with no procedure, or with a certain answer, are excluded.

**Repairs to the plan**
- R1: two regions are needed. With one region the record itself gives (x,p) at time 0, so every classical world is compatible for a trivial reason.
- R2: the pair must be one fact on the same two regions. "x is a fact and p is a fact" is too weak: put a qubit into four cells, 0 -> 0000+1111, 1 -> 0011+1100. Then X is given by cells 12 and by 34, Z by 13 and by 24 (CALCULATED, exact integers; control: X is not given by 13). The unrepaired tests call X and Z compatible, and T6 fails too.
- R3: both parts at one moment. A copy of X can be undone exactly; then Z can be asked rightly. Facts that were erased do not count.

**Controls** (all pass after the repairs)
| Control | Verdict |
|---|---|
| two ordinary digits, blanks known | compatible (3456 of all 20160 linear two-cell laws mod 2 make the pair a fact) |
| one digit seen | T4 only: the class without the restriction has the joint procedure |
| qubit X, Z | T5, T6: outcome o sharp for X forces the other part to commute with X; its effect is a+bX, so it is the same for both Z states |
| blurred X, Z, sharpness s | joint exactly if 2s^2 <= 1. Table (1+asX+bsZ)/4 is positive then; conversely 4s <= 2*sqrt2. 7/10 compatible, 5/7 not |
| toy cell, one digit per cell known | T5, T6 by the proof below. ALL CASES with two cells mod 2: of 720 area-preserving laws 144 make x a fact, 144 p, 0 the pair |

Failed expectation: I expected some of the 720 to copy the pair when both blank digits are known. It is 0: the "areas" of (x,p) in all cells add up to 1, and 1+1 is not 1 mod 2. With more cells it works (next proof). So small searches mislead here.

**Proof of 2.** Record u=x, v=p at site 0; all other cells known. Step 1: u_0 = known-p, u_e = x+known at each neighbour e. Step 2: u_e = u_0(1)+known = known-p (its other neighbours lie at distance 2 and are not reached at step 1), v_e = u_e(1) = x+known. So each of six cells gives (x,p). Needs the starts within distance 3. Checked for q=2,3,5,6,12.
Rounded rule, same place and time: CALCULATED, 3 starts per q: the neighbours hold only part (q=12: 20 to 25 of 144 cases). Other times, places, starts: unresolved.

**Proof of 3.** *Half-known*: the surroundings are uniform apart from the known values of linear quantities k with [k,k']=0 for every two of them, where [f,g] = sum over cells of f_u g_v - f_v g_u. Example: one digit of each cell known. Records: any, also linked ones.
(a) F(u,v)=(Au-v,u) keeps [ , ], since A is symmetric: (Au-v)u'-u(Au'-v') = uv'-vu'.
(b) If B1 gives x, then a linear quantity of B1 equals x+k+constant, k known: x is a linear function on what B1 shows of the possible states and extends linearly to B1 (true mod every q). What vanishes on all possible directions is a combination of the known k.
(c) If the pair is a fact, B1 gives x and B2 gives p. Quantities of separate regions have bracket 0, so 0 = [x+k, p+k'] = [x,p]+[k,k'] = 1. Contradiction.
(d) Both are questions (cubic lattice, colours by parity, record colour "even"). x: even sites "now" known, odd "before" known; at step 1 all six neighbours give x. p: odd "now" known, even "before" known; at step 2 all six give -p. CALCULATED for q=2,3,6 (120 starts, side 8); crossed controls fail as they should.
T6, prime q: what B1 and B2 share is a function of common linear quantities l = ax+bp+c. A combination says something not blurred by uniform noise only if its c is known; then [x+k,l]=b=0. So only x is told.
Without the premise: compatible by 2. F keeps the half-known class but does not create it. The record itself still has both digits: only their becoming a joint fact is excluded.

**OI's papers**
- (a) Starts. Uniform counting is the default, chosen by greatest entropy: Main 56, 62; structured starts are allowed as extra data: Main 60, 502. Visible fixed / hidden uniform: Main 284, 312. A visible site shows **both** values: Main 288-292 (s = 2|R|). So a visible patch of radius 3 around the record falls under result 2. Half-known starts: not found.
- (b) Observer: a proper subsystem with finitely many states, coupled to the rest: Main 44-50; C1-C4 on the partition. What it can choose or prepare, or that one digit is closed to it: not found. Physical preparation, noncommuting interventions and instruments are listed as open: Main 210, 348. The controlled operations enter as added principles: Main 564-568. Hidden incompleteness is explicitly not the uncertainty relation: Main 572.
- (c) Extensions of the additive rule:
| Extension | Papers | Price |
|---|---|---|
| state-dependent links | allowed, SM 102-110, explicit example on a ring | locality, no use of own value, average isotropy; "graph evolves with state" is a separate principle; the rule is no longer linear in the state |
| several components, link matrices | SM 305-331, Substratum 102 (A6) | component count and identification with links are named bridges (SM 70, 359); written at observer level, not for the finite alphabet |
| own-value term | drops A4: Substratum 98, SM 221, 299-301 | loses center independence (and the massless reading) |
| longer range | SM 223: families exist | nearest neighbour is an assumption of its own |
| nonlinear rule | drops A5: Substratum 100, 219 | loses amplitude-scale gauge; the rounding is nevertheless used for mixing: SM 291-293 |
| odd loops, odd side lengths | as permitted change of the law: not found; any bounded-degree graph for part of the results: SM 46, Substratum 96 | loses the simple-cubic form used for the gauge part |
- (d) Two families that never interact: **not found** as such. Near it: two colours of sites, Main 212, SM 530, 536; six independent components at equal links, SM 331; modes that evolve alone, SM 66. The families (even now + odd before; odd now + even before) are nowhere named in the filtered copies.
Limits: line search by keywords plus reading of the cited places, not of the whole papers. Processor time 0.8 s.
