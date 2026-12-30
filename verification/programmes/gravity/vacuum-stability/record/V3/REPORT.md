# V3. Autonomous repair and renewal

Rule: X' = (R(sum of six neighbours) − X_old) mod q, R(m) = floor((m+1)/3), on Z^3. Nothing is changed or added, except
where the first word of a row says "Noise": errors that arrive during the run are an extra assumption, because the rule itself makes none.
d = X − c is the displacement from a flat level c. A "resting cell" is one cell that goes +1, 0, −1, 0.

## 1. Answer in five lines
1. The rule does realise repair. One finite device in an empty, flat 3-D vacuum (q ≥ 5) is proved to remove one kind of one-cell error by itself.
2. What made this possible: finite patterns that move through flat vacuum exist. Two were found. Earlier notes thought signals needed sheets or wires.
3. Budget: noise in the device alone gives a rate limit, not an obstruction. A cube of side L can be kept only if L ≤ 3/(δp).
4. Budget: noise on every cell, vacuum included, is a true obstruction. Every preparation is lost after a time of order log(size)/p.
5. The device is fragile. It repairs 13 of 9,936 tested one-cell errors and is destroyed by 8,359. It is an existence proof, not a robust observer.

## 2. Results
| # | Result | Tag | Weakest point |
|---|---|---|---|
| B1 | Exact repair of a family E of errors in region V within T ticks needs \|E\| ≤ q^(T·\|boundary\|) | [Lean] Budget.lean | counts states, not probabilities |
| B2 | After n repairs the outside still holds the whole list of errors: \|Er\|^n ≤ number of outside states | [Lean] Budget.lean | device must return to one fixed content |
| B3 | Noise on every cell of a finite closed system: departure from uniform ≤ η^t · n log\|Q\|, any reversible update | [Lean] Noise.lean | Lean noise replaces the cell's pair of values; see section 3 |
| B4 | Noise in V only: total loss is bounded by the clean supply in the backward cone, which grows as T^3 | [proof] | says "not forbidden", builds nothing |
| B5 | Noise in V only: (1−η)·mean departure of V ≤ \|boundary\|·log q, so L ≤ 3/(δp) for a cube | [proof] | not shown to be reached by this rule |
| G1 | Glider A: 5 ticks, shift (1,1,1), sign flips, 3×3×3 box, q ≥ 5, 2 ≤ c ≤ q−3 | [Lean] Repair.lean, Glider.lean | needs a flat vacuum |
| G2 | Glider B: 5 ticks, shift (0,0,1), same sign, 3×3×3 box | [finite] 100 ticks; exact by periodicity | not used in a device yet |
| P1 | Passive healing: 3 resting cells + one wrong cell → the 3 cells on their orbit + one glider A | [finite] | 26 of 182,476 one-cell errors |
| P2 | Catalyst: a passing glider removes a wrong cell beside a resting pair and flies on unchanged | [finite] | one geometry only |
| P3 | Read backwards, P2 is a finite write: two gliders in; pair + one written cell + one glider out | [finite] | needs two timed gliders |
| D1 | Device: glider between two one-cell mirrors + a resting pair; period 96, for ever | [Lean] `G3.device` | all parts put in by hand |
| D2 | D1 with one wrong cell: device + one leaving glider from slice 50 on, for ever, on all of Z^3 | [Lean] `G3.self_repair` | one cell, one sign, one phase in Lean |
| D3 | Repeated errors: 3 rounds, error patterns 111 and 101, all resets exact; gliders list the rounds | [finite] q = 5, 8 | 3 rounds only |
| N1 | Noise near the device: mean life 105 ticks at p = 1e-4 and 208 at 3e-5 (24 runs each) | [numerical] | small sample |
| N2 | Noise on a flat 72^3 vacuum with no device: it melts | [numerical] | 3 runs per rate |
| W1 | Sheets: two fixed pulses bring a displaced oscillator home, and leave a correct one in place | [finite] | sheet-wide error only |
| W2 | q = 2 wire: 4 of 8 kinds of one-cell error split into two signals and leave; 4 do not | [finite] 100 ticks | no wire of period ≤ 8 heals all |

## 3. Statements and proofs
Setting: x_new(i) = F_i(x) − x_old(i) mod q, any graph with nearest-neighbour F_i, finite V. State of V = its two slices.
∂in = cells of V with a neighbour outside; ∂out = outside cells with a neighbour in V; m = min of the two sizes.
Departure D(V) = 2|V| log q − H(V), where H is entropy. D = 0 is uniform; the maximum is a fully known V.

**B1 [Lean].** Let the states in E agree outside V at time 0 and agree on V at time T. Then |E| ≤ q^(T·m).
Proof. Suppose two members show the same history on ∂in for T ticks. Then the outside evolves alike, so they agree everywhere at T.
The map is injective, so they were equal at 0. For ∂out run V backwards from its common end state with the same boundary history. ∎
It is empty once T·m ≥ 2|V|, since then the bound exceeds the number of states of V.

**B2 [Lean].** If the device always returns to one content, the outside after one round is an injective function of (error, outside before).
Iterate: n rounds give |Er|^n different outsides. By the cone, only cells within distance T of V can hold the record, so n log|Er| ≤ 2 log q · (|B_T(V)| − |V|). ∎

**B3 [Lean] `Noise.noise_wins`.** Let a one-cell noise K satisfy D(vK) ≤ η D(v) for every law v. Then K on each of n cells has the same factor.
Proof. For two parts, D(X',Y') = D(X') + D(Y'|X') ≤ ηD(X) + ηD(Y|X') and D(Y|X') ≤ D(Y|X) by convexity. Induct on cells.
A reversible update leaves D unchanged. So D_t ≤ η^t D_0. ∎ Replacement by a uniform value with probability p has η = 1 − p [Lean] `erase_contracts`.
*Noise on the newer slice only [proof].* Write a state as (A,B) with A the older slice. Then D(A,B') ≤ ηD(A,B) + (1−η)D(A).
A is the previous noisy newer slice, so D(A) ≤ ηD_(t−1). Hence D_(t+1) ≤ ηD_t + η(1−η)D_(t−1), and D_t ≤ ρ^floor(t/2) D_0 with ρ = 1 − (1−η)^2 < 1. ∎
*Infinite lattice [proof].* V at time T depends only on the ball B_T(V). Give the ball a fixed outside; this is a closed reversible system that agrees with the true one on V.
So D(V_T) ≤ η^T · 2 log q · |B_T(V)| → 0, whatever was prepared. A device needing D(V) ≥ δ·2|V| log q lives at most until η^T |B_T(V)| = δ|V|.

**B4 [proof].** Noise acts in V only. In the ball the update keeps D. By the chain rule the noise lowers D by at least (1−η)D(V | rest) ≥ (1−η)D(V).
Sum over ticks: (1−η) Σ_(t<T) D(V_t) ≤ D_0(B_T(V)). ∎ An environment of independent cells with entropy s per cell pair supplies 2 log q − s per pair.
The supply grows as T^3 and the demand as T. So a clean, noise-free infinite vacuum never runs out. If s = 2 log q there is no supply at all.

**B5 [proof].** One noiseless tick raises D(V) by at most m log q. For ∂out: given its values, the new V is a bijection of the old V.
So H(V_new) ≥ H(V_old | ∂out) ≥ H(V_old) − |∂out| log q. For ∂in: drop the new values there; the other new values and the old slice are a bijective image of the rest. ∎
Combine with the loss: mean D(V) ≤ m log q/(1−η) + D_0/((1−η)T). Hold a cube at D ≥ δ·2L^3 log q with replacement noise p, and use m ≤ 6L^2: **L ≤ 3/(δp)**.
This holds for every environment, even one prepared to help. It is empty for L < 3/(δp).

**Two short facts [proof].** (i) An error whose difference stays for ever in one finite region is never healed there: finitely many states, an injective map, so the difference recurs.
Exact healing therefore means something leaves. (ii) If every error on V heals, V keeps no record. The same cell cannot be healed from all states and also remember.

**G1, D1, D2 [Lean].** Patterns are finite lists. A checker `okStep` is proved sound for all of Z^3, then run by the kernel on 5, 96 and 50 steps.
After slice 50 the device and the leaving glider are proved never to touch. The statements are for the displacement form.
All values stay within ±2, so they are the raw rule for every q ≥ 5 with 2 ≤ c ≤ q−3 (`raw`; for the device this bound was checked on its lists, and raw runs agree at q = 5 and 8).

**The device.** All cells lie within |coordinate| ≤ 5. At most 7 cells differ from the vacuum on a slice.
Mirrors: (−5,−5,−5) and (5,5,5). Resting pair: (−1,2,3) and (0,0,3). One glider A on the main diagonal. Repaired error: cell (0,1,2), +1.
The error leaves as a glider in direction (−1,1,−1). The bouncer alone works for D = 10, 12, …, 20 with period 10D − 4.

## 4. Controls and negative results
- Remove the glider: the wrong cell stays. Remove the pair: everything melts. Reverse one mirror's sign: melts. Glider on the wrong cell alone: melts.
- One-cell errors near the device, 24 times in a period: 13 healed, 1,302 harmless leftovers, 262 changed, 8,359 fatal. The healed 13 are one cell and one sign.
- Three pairs in one device raise the healed count to 41 of 11,280. The fatal share does not fall.
- Resting clusters in a 3^3 box: 1 or 2 cells heal nothing; 3 cells 26 of 182,476; 4 cells 638 of 1,484,504, with 132,052 fatal.
- 953,154 cases of "glider + wrong cell + resting pair near the track": only one removing geometry, up to symmetry. With one resting cell: none in 113,000 (p1.txt).
- **No full finite observation cycle.** P3 writes and P2 clears, but they need pairs of opposite relative sign. Both pairs around one record cell: none of the 48 placements works (cycle.py).
- 20,000 random gliders per device: 60–70 % destroy it. No single-device write-then-clear was found.
- Glider search by SAT, |d| ≤ 2: none with period ≤ 4 in a 6^3 box; in a 4^3 box with period 5 or 6 only speeds (0,0,1)/5 and (1,1,1)/5. Larger or slower ones are not excluded.
- q = 2, 3, 4: no moving finite pattern in 12,000–36,000 random seeds each. That is a sample, not a proof.
- Sheets: a one-cell error on a pulse line is carried 4 layers towards the source in the right phase; in the wrong phase it melts.
- Second programs: numpy step against the sparse C++ and Lean lists; two programs for the sheet case.
- Three checks failed in drafting. A pulse train was mistyped; one control used a cell of the other colour, which cannot act; one inflow threshold (0.9) was a guess.
  That inflow is 0.85, against the bound of 2.20. The check now asks for more than 0.5.

## 5. Resources and assumptions
| Item | Status | Finite? |
|---|---|---|
| Flat vacuum around the device | prepared | no: must be flat wherever the device's cone and the leaving gliders go |
| Two mirrors, resting pair, one glider, their relative timing | prepared | yes |
| Clock motion, orbits of the resting cells | maintained by the rule while no error comes | – |
| Removal of the one repaired error | done by the rule, no outside timing or signal | one glider out per repair |
| Discarded information | in the leaving gliders: which rounds had an error (D3) | grows with each repair, never erased |
| Noise | extra assumption | – |

Lifetime against budget. About 174 one-cell errors per tick are fatal, so one expects a life of 1/(174p): 57 and 192 ticks. Measured: 105 and 208.
The budget would allow a side-11 device up to p of about 0.27. The limit in practice is dynamical, not informational.
The vacuum itself: with errors everywhere at p = 1e-4 a flat 72^3 block melts after about 150 ticks, at 1e-6 after about 900–2,000.

## 6. Meaning for the other parts and for OI
- Error growth: these repairs do not make the flat vacuum stable. Two stray errors near each other can still start growth.
- Transmitting backgrounds: for q ≥ 5 the flat vacuum itself carries finite signals in 3-D, in all eight diagonal directions, and one resting cell can reflect them.
- OI [reading]: "observers can renew themselves" has a proved but tiny example. The renewal is paid for by the outside, as the readiness budget says.
- OI [reading]: a permanent observer needs a vacuum that is noise-free or that repairs itself. By B3 the second is impossible if independent noise truly acts on every cell.
  With errors only in the initial state, B3 does not apply and counting gives no obstruction.
- Not shown: a device that observes, stores, clears and repairs; repair of a useful class of errors; any device that arises unprepared.

## 7. Best next step
Look for a device in which one resting pair, or two, serve both write and clear, now also using glider B. A guided SAT search over a 7^3 box is the natural tool.
Second: find surroundings in which most one-cell errors are harmless. The fatal share, not the budget, is what limits life.

## Files
check.py (about 30 s, "all as expected"), check.log; Lean: Budget.lean, Noise.lean, Repair.lean, Glider.lean (axioms propext, Classical.choice, Quot.sound only).
Device: dev.py, gen.py, gen_lean.py, cover.cpp, words.py, life.py, melt.py, cycle.py. Searches: glide.py, gl_run.py, seeds.cpp, structs.cpp, hit.cpp, evt.cpp, pass.cpp, signal.cpp.
Sheets and wires: line.py, line1.cpp, loc.py, loc3.cpp, wire2.py, dom.py, scan1d.cpp.
