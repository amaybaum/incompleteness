# PROOFS, exact numbers, runs (I2)
Status words as on the common sheet. All logs base 2. "Law x'=G(l,r)-x_before" = second-order nearest-neighbour rule on a line, values 0..3, G symmetric.
A state is (previous slice p, current slice c). Sites n with n+t even form a closed sublattice class; everything below lives in one class.
D(p) = log|Omega| - H(p) is the departure from the uniform law (SM 4.1.3).

## 1. Released rule: no cue-gated use of a record (paper)
**Statement.** Let the update be additive over an abelian group (released rule, any d, any q, any torus or Z^d). Let e be a change of the initial state (event), c another (cue).
For every background s, time t, site n: x_t(s+e+c) - x_t(s+c) = x_t(s+e) - x_t(s) = x_t(e).
**Proof.** The t-step map is additive. QED
**Meaning.** The effect of the event does not depend on whether a cue is sent, nor on whether any object is present. "Release the record when asked" and "it matters that an observer formed" are both impossible.
**Escape.** One non-additive table entry. Non-linear read-outs that are only a description do not help: they have to be dynamics.
Calc (control): 0 second differences in all 4096 + 256 clouds.

## 2. Uniform surroundings: dynamics never helps formation (paper)
**Statement.** phi a bijection of a finite Omega (or reversible local rule, with finite backward cone), u the uniform law, A any set of configurations of a region ("a working observer is here, in clean surroundings").
(a) Started from u, P(A at time t) = u(A) for all t. Between any two times the probability of formation (outside A -> A) equals the probability of loss (A -> outside A).
(b) Started from p on the cone: P_t(A) <= (D(p)+1)/log(1/u(A)).
**Proof.** (a) u is preserved; P(X_0 not in A, X_t in A) = P(X_t in A) - P(both) = P(X_0 in A) - P(both). (b) D is preserved by phi and does not grow under restriction, so D(p) >= D(law of the indicator of A)
 = a log(a/u(A)) + (1-a) log((1-a)/(1-u(A))) >= a log(1/u(A)) - h(a) >= a log(1/u(A)) - 1. QED
Checked: density of "22 with two blank class sites on the right and one on the left" in uniform rings: 1934 at t=0, 1927 at t=50, exact mean 1953.1, sigma 44.
**Escape.** Any other start; that is what "blank surroundings" pays for.

## 3. Budget law for cumulative service (paper)
**Setting.** Finite Omega or finite cone, start law p. At times s_1<...<s_n a source part S_i splits off: the state of the rest R_{i-1}, evolved bijectively, is the pair (S_i, R_i) at s_i; afterwards S_i never interacts with the rest again.
**Theorem.** Sum_i I(S_i ; R_i) <= D(p), with I taken at time s_i. This holds however often the memory is overwritten, reset or uncomputed between the services.
**Proof.** H(S_i)+H(R_i)-H(R_{i-1}) = I(S_i;R_i), because entropy is preserved by the bijection R_{i-1} -> (S_i,R_i). Summing: Sum_i H(S_i) + H(R_n) - H(p) = Sum_i I(S_i;R_i).
 The left side is <= log|Omega| - H(p), since the alphabets of S_1,...,S_n,R_n multiply to |Omega|. QED
**Corollaries.**
 (a) *Checked record:* if at s_i the departing source still determines a fair bit e_i and the rest determines it too, each such service costs at least one bit of initial order. n services: n <= D(p).
 (b) If the e_i are independent fair bits, also n <= H(p). Hence n <= (1/2) log|Omega| in a finite world: service must end. Rate r ends by time log|Omega|/(2r).
 (c) Uniform surroundings plus a prepared region of V sites with alphabet Q (pairs): at most V log|Q| checked services ever.
 (d) *Moved record:* if the source leaves without the value, I(S_i;R_i) may be 0 and the law asks for nothing. Theorem 5 is an example. So "every record needs blank capacity" is false; every record that coexists with its original does.
 (e) Infinite world: positive rate for ever is not excluded if order arrives at least at that rate.
**Tight.** Half of the cells random, half blank, one controlled-not per pair: n = D = H = (1/2) log|Omega|.
**Relation to the released text.** SM 4.1.3(iii) prices copies held at one time. New here: the sum over services with resets in between, and the free case (d).
**Assumption that carries it:** no return of the source. If the source stays, a copy can be uncomputed and the blank reused.

## 4. Which small laws can have resting matter and clean carriers (paper)
A lone rest cell of value v in vacuum evolves as v -> -v if G(0,+-v)=0. A clean carrier of value w needs G(0,w)=w. Resting needs both v and -v in {G(0,.)=0}; for q=2,3 these are all nonzero values, so no clean carrier is left. q=4 with v=2, w=1,3 is the first case.
Family F: G(0,0)=0, G(0,1)=1, G(0,2)=0, G(0,3)=3; the six other entries free: 4096 laws. If G depends on l+r alone, F has exactly one member, L4 (G=s for odd s, 0 for even s). The released table lies outside F by one entry, G(0,2)=2.

## 5. Service theorem for law 354 (and 362) (Lean + paper + calc)
Law 354 = released Z4 table with two entries changed: G(0,2): 2 -> 0, G(1,2): 3 -> 1. Law 362 also has G(1,3): 0 -> 2.
Bodies: two rest cells of value 2: "22" (state 1) or "2.2" (state 3), at either alignment.
**One pass (Lean, `one_pass`, `rest`; Swap354.lean, Swap.lean; axioms: propext).** In a window of 40 sites, with the action staying more than 8 sites from the edge: a carrier of value v placed 4 or 5 sites (by parity) to the left of the body is after 12 steps
 12 sites further right, with value = old state of the body, and the body is at rest with state v. The body's left end has moved left by 1 (v=1) or 2 (v=3). A body at rest is unchanged after 2 steps.
**Theorem.** On the infinite line, vacuum elsewhere, one body and N carriers (N finite or infinite) from the left with spacing >= 14 (even) and arbitrary values v_1,v_2,...: the leaving values are b_0, v_1, v_2, ..., in the original spacing. The value v_i is kept as long as no carrier comes and is given out when the next one comes, whatever its value.
**Proof.** Pieces with two or more empty sites between them evolve independently (no site sees both). When carrier i has passed (12 steps), carrier i+1 is at least 4 sites left of the new left end, because the left end moved by at most 2 and 14-12=2. During the pass it never comes closer than 4 sites to anything (gap.py, exact). Induct. QED
Calc: also for spacing 4,...,24, all 8 three-value strings, all 12 bodies found: 96/96 each; spacing 2 fails in 72 of 96. "Exact finite check of three carriers", not a proof for all N below spacing 14.
**Order used.** Event values may be uniformly random. The leaving stream has the same spacing and the same value law, one step later. So the needed order (empty gaps, isolated carriers) is not consumed; it has to be there. At spacing 4 this is 2*4-1 = 7 bits per carrier, at spacing 14 it is 27.
**Finite world.** Ring with k carriers and one body: a register of k+1 values read cyclically. Reads repeat after k+1. Calc: ring of 60, k=3, all 8 strings, period 4 (or a divisor).

## 6. What such a record cannot steer (paper)
In laws 354, 362, 482 and L4, G(l,r) is even exactly when l+r is even. So x mod 2 follows the released rule with q=2 on its own.
Hence no rest matter and no stored value can decide whether a carrier exists or where it goes; it can change only its value (1 or 3).
Parity sum: Sum(p+c) over the class is conserved mod 2 (sum of neighbour sums is even). Clean carriers contribute 0. So a cloud with odd sum never leaves clean surroundings: at most 1/2 of all clouds can form anything clean, and a single odd-valued defect is never healed (paper). Seen (law 362): 16 of 16 odd defects fill space.
**A flying memory (calc, gap.py).** Law 354, no body, one left-moving carrier w meets a stream v_1,v_2,...: the leaving values are 4-w, v_1, v_2, ... So a single receding carrier is also a one-step memory.

## 7. Repair costs debris (paper)
k different defects that all end in the same repaired state of the region leave k different states of the outside (injectivity). So a repair of an unknown defect among k equally likely ones exports log k bits into the surroundings. The same count holds for formation: many clouds, one body -> the differences leave as debris. That debris is what later disturbs the service.

## 8. Cloud counts (calc, exact enumeration of all 4^6 = 4096 clouds)
SWAP bodies: 12 per law with cap 40 (solid strings of m twos, or two twos m cells apart; m = 2,3,4 seen).
| law | formed | formed and long service | long service without body |
|---|---|---|---|
| released Z4 | 0 | 0 | 0 with delay (1024 plain relays, delay 0) |
| L4 | 0 | 0 | 560 with delay >=1 |
| 482 (one entry) | 0 | 0 | 576 with delay >=1 |
| 354 (two entries), mirror 994 | 487 | 351 | 266 with delay >=1 |
| 362 | 607 | 373 | 241 with delay >=1 |
| 366 | 698 | 117 | 154 with delay >=1 |
| 355 | 555 | 86 | 16 with delay >=1 |
21 of the 4096 clouds are SWAP bodies at rest from the start. Long service = 20 random carriers, two strings, last 12 outputs exact with one fixed delay. The delay is 1 + number of debris carriers crossed.
Search over F: SERVE with a prebuilt body 411 laws, with a body from 36 test collisions 66, sign-symmetric 1 and 0. Copy kept by source and body 92 (18 from collisions), but one-way (usable in a stream) 0.

## 9. Runs
161 metered program calls, 174 of 360 s. One non-zero exit (output pipe closed by `head`). Sheets sealed before running: 11.
Void or failed: P5 test (my formula was wrong); first run of `fam` (injectivity control failed, output window too short; corrected and rerun); S6 on SHEET-4 (chance floor); first ring read-out (detector missed "2.2"); first compile of `copy1`.
Debug prints (dbg, dbg2, look, tab, coll, body, auto, pic) were exploratory and without sealed predictions.
