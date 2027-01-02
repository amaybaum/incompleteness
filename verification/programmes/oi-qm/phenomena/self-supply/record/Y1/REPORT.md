# Y1: attack on S2 (self-knowledge) and extension
Rule, terms and tags as in COMMON.md. d = probability that a newly written value is replaced by a uniformly random one (q = 2: a flip with probability d/2). J = log(number of states) - entropy, natural log. J = 0 means nothing is known.

## 1. Answer
1. S2's proofs hold. I found no false statement. Four claims need tighter wording, and the noise result E1 is stronger than S2 says.
2. **Sharp noise limit.** n noisy cells forget everything after about ln(n)/d ticks. For two values this is exact up to about 1/d ticks: plain repetition reaches it. No voting and no repair inside does better [Lean for the bound].
3. **Clean order coming in does not help by itself.** If the outside is held at prescribed values, the observer forgets just as fast. The outside must be able to react and carry the disorder away.
4. **No limit by kind holds for every observer.** One holds for a class: if one half-world is completely unknown, nothing in it can be copied, whatever is known about the other half [Lean].

## 2. S2's claims
| S2 claim | Verdict | Corrected wording |
|---|---|---|
| A1 only 4 bits (q = 2), 2 bits (q >= 3) | right, narrow | "only renamings of values, cell by cell". Other symmetries hide more, without bound (3.4) |
| A2 "these bits are no secret" | right, scope missing | holds when the whole class is flipped, observer and references included. A flip of a part (A3) shows at its border. For odd q the middle value (q-1)/2 is not moved, so a cell with this value stays readable |
| A3 | right | - (paper proof checked) |
| B1-B3, amount bound | right | B2, B3 and C2 need a finite closed device with the same law at every tick: boxes in quiet surroundings, not stripes |
| C1 | right | Lean covers the infinite lattice, and "nothing outside changes" |
| C3, C4 | right, confirmed in 3-D with my own program | "for ever" = as long as no later fault strikes *beside* the columns. One such fault while a signal passes can make a growing source (3.3) |
| "a quarter of the columns" | not the maximum | **a third** works, and more is impossible under C3's conditions (3.3) |
| C5, C6 | right | times 3, 4, 7, 8, 11 for L = 1..5, all contents; block: 93 of 256, same number |
| D1 | right | Lean has the general lemma; its link to the rule (`flip_run`) is one line on paper. For odd q see A2 |
| D2, D3 | not re-run / statement read, right | - |
| E1 | every step right, light-cone and constants too | three changes: "every cell of the whole world" is not needed (3.2); for q = 2 the loss is (1-d) per *tick*, not per two ticks; time bound log(size) should be stated |
| E2 | right | [Lean] needs only the other columns to follow the rule; so also a third of the columns |
| Answer 2 "incoming order removes ignorance" | misleading | "known order *and an outlet* remove ignorance" |

## 3. Statements and proofs
**3.1 Noise limit** [Lean] `Forget.lean` (Mathlib, standard axioms). n cells, any finite value set A. Law: (older u, newer v) -> (v, w), w = sigma_t(v) applied to u, where sigma_t(v) is *any* permutation and may differ at every tick. Then noise on every written value. From every preparation:
- `forget`: J after 2m ticks <= (1-d)^m * 2n log|A|.
- `forget_two` (two values): J after t = 2m ticks <= (1-d)^t * 2n log 2.
- `one_bit`: if a decoder tells two preparations apart with certainty after 2m ticks, then log 2 <= (1-d)^m * 2n log|A|.
- `rounded_forgets`: the rounded rule on any n cells, every q, with *any prescribed schedule of values outside*, is a case.

One lemma does all the work, `two_steps`: noise on two parts in turn, with any steering in between, loses the full factor. It replaces S2's Shearer step and his two-tick step. For two values the factor is squared because D(x) = (1+x)log(1+x)+(1-x)log(1-x) has a power series starting at x^2, so D((1-d)x) <= (1-d)^2 D(x) (`D2_scale`).

*How long for one bit?* Correct guess with probability s for both preparations needs J >= log 2 - h(s) [proof: only the two outcomes are kept; one of them has uniform weight <= 1/2]. For s = 2/3, q = 2:

**T <= ln(24.5 n)/d', d' = -ln(1-d)**; for n = L^3 about (3/d) ln L.

*Reached* [proof]: law X(t+1) = X(t-1), 2n equal copies, majority read at the end: T = ln(10.8 n)/d'. The gap is 0.8/d ticks at every size. So size buys logarithmic time only, also with an ideal reader. This rests on a second-order rule without interaction. For the rounded rule it is only an upper bound. S2's runs melt after 220 to 700 ticks at 1/d = 2048; the bound there is about 25,000.
For q >= 3 I have the factor (1-d) per two ticks only: T <= about 2 ln(n)/d.

**3.2 Which assumptions carry it**
| Change | Effect |
|---|---|
| Noise only in the observer, quiet outside | limit stays: a box in quiet surroundings never changes its outside [Lean, S2 `box_closed`], so n = L^3 without light-cone |
| Noise only in the observer, outside *prescribed* (clean stripes, timed signals, anything) | limit stays [Lean]. Numerically: noisy stripe column of 8 cells, ends held at the right values: 50 % wrong |
| Same column, ends open, clean world around | limit gone: 11 to 12 % wrong, steady for 512 ticks [numerical]. The only difference is that the outside reacts |
| Noise everywhere, infinite world | bound with n = (L+2T)^3 [proof: replace the world by a torus of that side; nothing arrives round it before T]. For L < 1/d the logarithm is that of 1/d |
| Biased noise (resets to 0) | limit gone for *knowledge*: exact law of a 5-cell box in quiet surroundings tends to the resting state (J 6.92 of 6.93). But the initial bit is lost too. Known state and kept bit are different things |
| Biased noise that allows every value, finite box, prescribed periodic outside | the initial bit is still lost in the end [proof: two ticks reach every state with positive probability], perhaps only after a time exponential in n |
| Fully dependent noise (a whole class flipped at random at every tick) | limit gone: every relation inside a class stays exact, every single value is random [proof from the flip symmetry; checked 60 ticks] |
| Irreversible step (free erasure, majority) | in general enough for times exponential in size [reading: fault-tolerant automata, not looked up]; not shown for this rule |

Reversibility is needed (given v, u -> w is one-to-one). Linearity, locality, dimension and a fixed law are not. As I recall, noisy reversible circuits were known to work only for logarithmic time [reading].

**Against #2143 and #2130-2134: no contradiction.** Their exact statements concern a bounded number of faults, supplies that are themselves exact ("nine fresh signals, six exact"), or one flip at a time with a clean world that carries the pulses away. All have a clean outside that reacts. #2143's remark that voting on supplies prepared at the start does not lengthen life under a constant error rate was an [estimate]. For noise on all cells including the supplies, the logarithmic bound with any voting is now [Lean]; "no longer than plain repetition" holds up to 0.8/d ticks.

**3.3 Columns.** A third: columns with x+y divisible by 3 satisfy both conditions [Lean] `third_ok`. Maximum [proof]: active columns have density a. Each has 4 inactive neighbours, each inactive one at most 2 active: 4a <= 2(1-a), a <= 1/3. Half of the columns (x+y even) fails in the test.
What breaks it: one unknown cell plus ONE later flip in the column beside it (heights 0 to 8, 8 fault times, 4 contents): 26 of 288 cases leave a source, with up to 50 wrong cells at slice 70 and 90 at slice 130 [finite, up to slice 130; that such sources last for ever is #2143's K2]. Same flip two columns away or diagonally: 0 of 288 each. Two adjacent columns with two neighbouring unknown cells each: 112 of 256 contents stay wrong nearby; one cell each at any height up to 8: none. So a gate, which needs adjacent signals, cannot sit beside a self-cleaning column without risk.

**3.4 More hidden symmetries.** The half-worlds never interact. Running one of them k steps ahead commutes with the rule [Lean `clocks`, checked in 3-D]. So their relative clock is hidden with *unboundedly many* values, and likewise a relative shift. In quiet surroundings the same holds for every pair of separate boxes. These are cell- and neighbour-dependent maps, outside A1's list. They hide nothing that anything inside could use, for the same reason: the parts never meet.

**3.5 Limit by kind.** *Every observer:* none. A fully prepared device copies the complete source state (`Corr.copies`), so no function of a source is uncopyable for all.
*Class "one half-world prepared, the other completely unknown":* [Lean] `no_copy`: two disjoint sets of cells that both determine the same quantity of the unknown half force that quantity to be constant, at every tick, with everything about the other half known. At one tick the two slots of a source cell lie in different halves. So the slot in the known half can be copied as usual; the other slot can be determined by one part, never by two. This is a real limit by kind. It never ends by itself, and order in one half cannot be turned into order in the other. It is a statement about preparation: known cells in the second half remove it. S2's symmetry remark says why it has no reason in this rule.

## 4. Controls and negative results
- Exact laws of 5 noisy cells (1,024 states), quiet and held stripes: below the Lean bound at all even ticks to 120. J at tick 120: 0.003 and 0.009, bound 0.015.
- Failing controls: resetting noise, dependent noise, open ends, half of the columns. All behave as they should.
- Not found: a bit held *only* by noisy cells of this rule for longer than the bound, with a clean reacting outside. S2's noisy columns keep their known value, not a bit. Open.
- D2 and the 12 % runs up to tick 1,024 were not repeated.

## 5. Resource account
| Case | Prepared | In | Out | Time for one bit |
|---|---|---|---|---|
| n noisy cells, prescribed outside | 2n slots | any exact signals | none that counts | <= ln(24.5 n)/d' |
| all cells noisy | whole world | order, itself noisy | signals, themselves noisy | same with n = (L+2T)^3 |
| noisy third of the stripe columns | stripes everywhere, noise-free elsewhere | stripe order | about two signals per fault, for ever | state known to about 88 %, for ever [numerical, 1 column]; stores no bit |

Finite operation: up to about ln(n)/d ticks with preparation alone. Indefinite operation: needs clean cells that react, and an outgoing record that grows.

## 6. Dynamics or preparation?
From reversibility: the logarithmic limit once unbiased independent noise is assumed. From this rule: no mixing of half-worlds, confinement in quiet surroundings, columns that clean themselves. From preparation: which half-world is known, the stripes. The noise itself is an assumption.

## 7. Next step
Decide whether a noisy finite region of this rule, inside clean stripes, can hold a bit longer than ln(n)/d. That needs a gate whose own faults leave. By 3.3 its inputs must cross at one point and not run in adjacent columns.

Files: Forget.lean (Mathlib), Kind.lean (core), lean.log, check.py + check.log (6 s), sim.py, sim2.py (3-D programs, each runs alone).
