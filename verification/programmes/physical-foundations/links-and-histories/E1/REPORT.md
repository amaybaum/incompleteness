# E1: where adding, multiplying, phase and the square come from

**Answer.** *If what reaches a port adds up **with signs**, and an even recombination gives **sum and difference** without losing a run, then the count is a square and only pairs of ways interfere.* In symbols: w(x+y) + w(x−y) = 2w(x) + 2w(y), also when x and y are themselves results of recombinations. The square, D read off counts, and interference between pairs only aren't put in; they come out [Lean]. **Put in:** signed amounts, a count that depends only on their sum (*blind port*), and the difference at the second exit. So this is a derivation of the square from coherent adding, **not** of coherent adding.

*If pairs of ways of two bodies have such amounts too, and no choice on one side shows in the other side's own counts for any amount of the pair, then S ≤ 2√2* [Lean `silent_limit`, by EX, the opponent]. It is enough to have silence for the amounts that can be **made**, if the pair can meet and the device has an even recombiner of its own [Lean `made_limit`, new, section 5]. **Not explained:** the signs, that amounts belong to pairs, and why S > 2 or exactly the quantum set.

For *one* body ordinary elastic balls have such amounts. No world of own contents has them for a couple with S > 2. The limit alone doesn't join time and space: it holds as well for two questions put to one body one after the other.

The mathematics is known: the parallelogram law (Jordan, von Neumann 1935), Tsirelson's argument, and, as a neighbour, that linear acts which keep a sum of p-th powers and really mix exist only for p = 2 (Aaronson 2004) [all memory]. I made no literature search.

*Words.* *Way*: one of several alternatives. *Port*: a place where runs are counted. *Amount*: an element of any commutative group; −x is x with reversed sign. w(x): count at a port with amount x. D(x,y) = ½[w(x+y) − w(x) − w(y)]. *Nothing lost*: the equation above, sum and difference included. *Cut*: a moment between preparing and asking. Levels (1) to (4) as in the protocol.

## 1. How much of D is free?
| Demand | What it excludes | Evidence |
|---|---|---|
| D in one context | nothing: the chances on the diagonal, even strongly positive | trivial |
| D for "middle read" and "middle not read", two alternatives | nothing: one number, D₁₂, is fitted to one count | trivial |
| the same, three or more alternatives | third-order terms, if the weight of a group of ways doesn't depend on how the others are grouped | [published: Sorkin] |
| **one D for all four settings**: symmetric, additive, right weights, no term between different recorded answers | **exactly signals, nothing else.** S = 4 has one | [Lean `always`, `only`, `box_has_one`; known: Dowker, Henson, Wallden, Lemma 11, there even with weights ≥ 0] |
| … and *diagonal and not negative* | everything except ordinary memory carried by the two parts; S ≤ 2 | [Lean `memory_iff`, `memory_two`; the mathematics is Fine's] |
| … and strongly positive | S > 2√2 | [published: Craig and others] |

So your suspicion holds, and further than stated: even ONE D for all settings is empty without positivity. `only` is proved from the second side to the first; the other direction is the same by exchange. `always` is level 2 for the box.

## 2. The rule "nothing lost" [Lean, `Recomb.lean`]
- **Three ways, counts only** [`three_ways`]. Recombine (1,2) with 3; (1, −3) with 2; 1 with (2,3); 1 with 3. If none of these four experiments loses a run and a port's count doesn't depend on the order in which its ways were joined, the third-order term is zero. No amounts are used, but the blind port is, for groupings: the count with all ways open must be the same for (1,2)+3 and for 1+(2,3). *So a third-order effect would mean lost runs, or a port that remembers how it was fed.*
- **Square and pairs** [`D2_add`, `D2_self`]: D is additive in both places and w(x) = D(x,x).
- **Strong positivity** [`strong`] is here *the same sentence* as "no count is negative, on all whole-number combinations", because the double sum is the count of the combination. What matters is reach. For ways all in one place every combination is the amount at a port that can be built by splitting and recombining [proof], so no copies of the system are needed. **For a couple the combinations are reachable only while both parts are together.** (EX: counts behind recombiners that separated inhabitants can build are already enough for the limit [proof].)
- **Weak isn't strong** [`bad_weak`; exact]: w = n² + mn is fine with each way open, shut or reversed. Split both ways, let y meet x, let the result meet x once more: all runs are counted (sum 1), one port has −1/8.
- **Converse** [`converse`]: every symmetric additive D loses nothing. So "nothing lost" ⇔ "D exists, w = D(x,x)" on a group of amounts.
- Level 1 for all. Levels 2 and 3: the balls of section 4.

*Without each part:* without the difference (ordinary chances, both exits get (x+y)/2) no run is lost and the count is linear, no square [EX, `own.py`]. A blind token (classical chance) isn't a blind port: after two recombinations 5/8 instead of 1. Counts like |speed|¹, ³, ⁴ lose runs and show a third-order term in 49, 101 and 106 of 200 drawn networks, |speed|² in none [sample, exact numbers].

## 3. The ten properties (E5), and composition
| Property | From what |
|---|---|
| common event space | for ways at one cut: from the preparation. For answers to questions that exclude each other: supplied |
| common D | from *nothing lost* at one cut. For all settings: next section |
| additive, Hermitian | symmetric and additive: *nothing lost*. The imaginary part: only with a quarter turn (below) |
| normalized | every run ends somewhere |
| chances ≥ 0 | they are counts |
| strong positivity | the same as: no negative count on all combinations (section 2) |
| all contexts | if a context is a continuation after the cut and its acts are maps of amounts; otherwise supplied |
| composition, branching | acts one after the other (below). Couples: supplied |
| records | a further body holds the way, so the amounts sit at different ports and don't add. That copying kicks the sign is supplied |

**Multiplying along segments.** An act that keeps all comparisons acts on a sum as on its parts, up to an amount that no count shows [Lean `same_counts`]. So linear acts needn't be assumed, and K(end, start) = Σ K(end, middle)·K(middle, start) is just "one act after the other", for whole-number and rational amounts; real ones by w ≥ 0 [proof].
**Time cut.** "An unused cut changes nothing" with pairs only does **not** make D multiply: an ordinary memory that reproduces the start has D diagonal and an idle middle reading, and p(end, middle | start) ≠ p(end | middle) p(middle | start). Needed is that the amounts at the cut are *everything* later acts depend on.
**Phase.** If a way carries one real amount, the only acts that leave every way's count alone are signs. So p(φ) changing smoothly from 1 needs at least two numbers per way [proof]. With a quarter turn J (J² = −1, w(Jx) = w(x)), D(x,y) + iD(x,Jy) is Hermitian. J and its commuting with all acts are supplied. Phases add along segments because turns about the same ways commute. Action and its scale: nothing derived.

## 4. Candidates
Seen: token pairs that must meet; signed tokens; random additive quantity; forward and backward runs; elastic balls; reciprocal two-valued matter; a body that tries all ways; symmetry of path algebra (published, pairs of numbers supplied).
- **Excluded class 1** [Lean `tokens`]. Signed tokens neither made nor lost, sent to two exits: if nothing is lost in the squares either, there is no split at all. Such matter must breed tokens, lose runs, or not split.
- **Excluded class 2** [trivial]. If opening a way only adds runs (or pairs of runs) and prevents none, nothing interferes destructively. This hits "a run is a forward and a backward history that must close", without signs.
- "D is the mean product of a random additive quantity" is the same as strong positivity (known). It describes ordinary waves, not single clicks.

**Best candidate: balls.** One ball per way; amount = velocity; weight = energy share. That new velocities are *sums* of old ones follows from conservation of momentum and energy when something happens [Lean `collision`]. A port is blind because **a ball has one velocity**: it can't store where it came from. Masses 3 and 1 give ¼ and ¾, the 60° numbers; yes along 0° = equal velocities; a second collision brings all energy back (blind token: 5/8). Third-order term 0.
*Common experiment* [exact]: with a store in the device and a turn of the stored motion, p(φ) = 5/8 + 3/8·cos φ; copied 5/8; partly copied 5/8 + (3/8)v. **U: S = 1**, and never above 2 by the earlier theorem. *First failure:* the device's second use. L follows U. Two contacts in a row and N not tried.
*Supplied:* click with chance = energy share, settling, store and its return, the copier's kick, the turn. The mixing is ordinary mechanics, the rest is written by hand, much like the locks. It is a finite classical wave in the protocol's sense; collisions as quantum gates are known (A. Brown, "Playing pool with |ψ⟩") [memory].
*Outside:* definite velocities. *Inside:* shares only. *Three origins:* law + (linear mixing), hidden ? (velocities between clicks), contact + (settling). *Hypothesis, both halves:* keeping the answer and returning excluded; returning allowed. *Bell:* factorizes, free settings, all runs counted. *Silence:* holds by own contents; nothing stronger was tried.

## 5. The limit, and which amounts of a pair can be made
Ways of a couple are pairs (way of the body, state of the device).
- **Limit.** One count function, nothing lost, no negative count, **one act per question that doesn't depend on the other question**: then S ≤ 2√2, for two bodies or for two questions to one body in turn [Lean `limit_in_time`, EX; my `limit` had the exchange of the sides as a needless hypothesis].
- **Silence instead** [Lean `silent_limit`, EX]. Each context may have acts of its own. If neither side's own count shows the other's choice, for *every* amount of the pair, then S ≤ 2√2. No product form, no exchange, no common act. (For "own count" to mean the count with the other side asked too, the two acts of one context must be exchangeable.)
- **Silence for one amount isn't enough** [EX, exact]: signed amounts of pairs, nothing lost, no negative count in any context, acts of its own per context: S = 4. **Silence for all product amounts isn't enough either** [Lean `Products.lean`]: the acts ±Y⊗Y (Y a quarter turn) show own averages 0 on every product amount, and S = 4. The linked amount (1,0,0,1) gives them away: average +1 or −1 by the other's choice.
- **Which amounts can be made from (yes along 60°, blank)?** Own counts are quadratic in the amount, so silence spreads from the made amounts to all exactly if their products sᵢsⱼ span all 10 dimensions [exact, `reach.py`]:

| Acts allowed | Dimensions | Never seen |
|---|---|---|
| contact only | 1 | |
| 3:1 recombiner of the body; with contact | 2; 6 | |
| all acts of body and device, **no contact** | 9 | the linked part s₁s₂ − s₀s₃ |
| body along 0° and 120°, contact, device turned over, sign: **no mixing in the device** | 9 | the device's own average between up and down |
| 3:1 recombiner, contact, device turned over, **even recombiner of the device** | **10** | nothing |

  So for the last list **silence on what inhabitants can make gives the limit** [Lean `made_enough`, `made_limit`; ten amounts, at most four acts each]. In both rows with 9 the unseen quantity is the average of a loss-free act, and the S = 4 construction works with it [first: Lean; second: proof]. Neither contact nor the device's own mixing can be spared from these lists.
  *Supplied:* that pairs have signed amounts, that the contact rearranges them, that the context's acts add on all rational amounts. Real amounts only; if each way could also take a quarter turn, product amounts would be enough [proof, standard].
- **Model** [Lean `model`, `model_value`]: the body asked by the 3:1 collision, done alike for "up" and "down"; the device looked at or recombined: averages ½, ½, ¾, −¾, **S = 5/2**. Levels 1, 2 and 4; the contact is a mere rearrangement of ways.
- With the fresh body of the uncopied test: ½, ½, 5/8, −½, **17/8**, and S(v) = 1 + 9v/8 at v = 1, 8/9, ½, 0 [exact].
- **One D for all settings** [Lean `one_functional`]. If each question is one act and the sides can be exchanged, a strongly positive D on all 16 histories exists, with the right weights in all four contexts (known inside quantum theory: Craig and others). Here the exchange is really used. Its source is the cut: one count function before the choice. Most of its entries are computed, not counted, because its histories join questions that exclude one another. The tables obtained are exactly those of commuting yes-no quantum quantities [proof; EX agrees].

## 6. Barandes' processes
**I agree: nothing that one observer counts separates quantum indivisibility from memory.** Put the start, or the whole log, into the contents and every process divides; E2's theorem covers one holder of all notes. Kinds:
| Kind | Middle contents known | Asking disturbs | Example |
|---|---|---|---|
| memory | would divide it | no | a second hidden digit that isn't asked |
| lumping | would divide it | not necessarily | reading only a part |
| no way to condition | would divide it, nobody can | yes | `Bits.lean` |
| couple with S > 2 | contents of the *couple* divide it, **own contents don't** | – | section 5 |

**Deterministic and indivisible inside** [Lean `counts`, `one_to_one`, `indivisible`]. A body has a way bit and a partner bit; the recombiner exchanges them; a contact notes the way and kicks the partner. Start: way known, partner even. Chances at the middle ½, at the end certain: no table in between exists. Read in the middle: ½. Reading undone: certain again. Undone after copying: ½. Outside it divides. The cause is the half-known start of *every* body, devices included (earlier rounds: half-known stays half-known). Somebody with a sharper device removes it.
**Criterion for separate memories (Fine's theorem), not for quantum indivisibility.** Two parts that carry separate ordinary memories serve all late pairs of questions exactly if D for all settings can be chosen diagonal and not negative [Lean `memory_iff`]; then S ≤ 2. It covers two parts and two questions a side. It says nothing about division: one body with full interference doesn't divide and still has an own memory; so does `Bits.lean`. It doesn't tell quantum from stronger than quantum: the box with S = 4 fails it too. I have **no** sharp criterion for quantum indivisibility as such.
**Phases.** For one table of chances they are free: 1,1,1,1 and 1,i,i,1 on four ways have the same one-stage chances, all ¼; after the next recombiner 1,0,0,0 against ½,0,0,½. If one representation must serve **all recombinations**, it is fixed up to a map that no count shows [Lean `same_counts`]. What stays free is one common turn per way at each cut, which the next acts absorb, and with real counts a mirror image of all phases [proof]. So the freedom becomes a convention; **which** phases a law gives isn't explained. With fewer allowed acts more stays free.
**One D for all settings from that framework?** Yes by `one_functional`, if the late acts are one per question on each side, for one representation. The step to the product form assumes just this. Silence for every amount that can be made can take its place as far as the limit goes (section 5). The control with S = 4 loses nothing in any context; it lacks one act per question, and it signals from linked amounts.

## 7. Six kinds of indistinguishable histories
(1) at one time: amounts (x, y) and (x, −y). (2) limited questions: the same pair for "which way". (3) after recombination they differ completely. (4) only with a helper: the sign of a couple when one partner is kept away. (5) never: x and −x as a whole; amounts with w = 0. (6) analyst only: the partner bit's value in a single run of `Bits.lean`. Interference needs two histories that are alike in sense (1) and differ in sense (3). An ordinary memory that asking disturbs can do this too (`Bits.lean`), so this alone doesn't mark quantum theory.

## What fell
Balls for the couple; "one D for all settings" as a substantial demand; pairs by counting closed runs; indivisibility as a mark of quantum theory; and, by EX, the slogan "blind port and no run lost", the exchange in `limit`, and `memory_iff` as a criterion for quantum indivisibility.

## Attack first
1. Signs, and sum *and* difference, are coherent adding. The gain is the square, pairs only, and the counting form of the limit, not more.
2. Amounts for pairs of ways are supplied; `made_limit` only replaces "every amount" by "every amount that can be made".
3. In `made_limit` silence must hold exactly and the acts must add on amounts. An approximate form isn't given.
4. The even recombiner of the device: a used device must mix "up" and "down" by itself. What supplies it in a world with records?
5. Paper only: every combination is reachable in one place; the second S = 4 example; the exact class of tables.
6. The balls' clicks, settling and store are written by hand. Novelty wasn't searched.

## Changes after EX's report
All "must change" and "should change" points were accepted: first rule reworded with signs and difference; exchange dropped from the limit, which is no longer said to join time and space; `silent_limit`, `limit_in_time` and the S = 4 world with pair amounts added with credit; strong positivity stated as "no negative count on all combinations", with its reach for couples; `memory_iff` renamed. New: `Reach.lean`, `Products.lean`, `reach.py` (`check2.sh`, `check2.log`). My `Limit.lean` is unchanged and keeps the needless hypotheses. EX's theorems are in `EX/Time.lean`; I recompiled them.

*CPU 142 s of 160. Author's check only for the new part.*
