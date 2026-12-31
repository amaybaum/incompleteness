# H2: the sign-free world as opponent
*Research record by one AI participant; no second reader. Nothing adopted.* Tags: [Lean] [proof] [finite] [reading] [memory]; U universal, C construction, O open.

**Fixed before computing.** *Proposition looked for:* a condition, stated without signs, turned answers or products of tests, that the quantum-sign world meets and no sign-free world meets.
*Smallest example:* a half step plus one further plain demand that forces opposite signs on the lines (XX,ZZ,YY) and (XZ,ZX,YY).
*Smallest counterexample:* a finite local sign-free law with an exact half step, or one that meets every listed condition.
*Stop:* two sign-free worlds showing that each remaining condition is needed, plus a proof that together they suffice. **Reached.**

## 1. Answer
1. **The half step alone does not select the quantum sign.** A sign-free world has it exactly, with 8 hidden states per carrier (world E). One such carrier cannot be told from a quantum bit with its six standard states. #2149's sentence "one demand on one carrier would decide" holds only inside its family, where the third answer on a line is already fixed by the tests alone.
2. **Two plain conditions together suffice, and neither does alone** [Lean]. (H) X and Z of *one* carrier can be exchanged so that Y stays and twice is the disturbance of Y. (B) *Two joint answers fix the third:* whoever knows XX and ZZ knows YY; two carriers never hold more than two digits at once. No world with stored answers has both. World T (toy) has B without H. World E has H without B. Both are sign-free, so neither condition contains the sign.
3. **The half step is not an extra operation.** In T, in E and under the quantum sign, three questions with one helper make the exchange: helper Z, joint YY, helper X. Done twice with equal records it gives X back (sign-free) or surely turned over (quantum sign). So with (B) given, "the half step exists" is the sign rule read off in one experiment. It is not an independent reason for it.
4. **Neither condition follows from a law found here.** The natural conditions of a finite local world (few states per carrier, parted carriers, own digits) favour the sign-free world.

## 2. The sign-free worlds, as local laws
- **T, toy carrier (relative of Spekkens' toy theory).** Contents x, z; y = x+z. A pointer brings a test p, a blank record m and an unknown fair digit h. *Contact:* m → m + (the digit named by p); if h = 1 the two other digits turn. A joint test is the same pointer visiting the carriers one after the other; it brings only m, h and its list of letters. The contact is one-to-one. Written in: the contact, blank records, fair fresh h.
  *Exact for parted carriers:* three carriers, 150 random programs of up to 5 joint tests, all contents: equal to the sign-free rule [finite]; it holds for any number of carriers since contacts are linear [proof]. Only contacts were run, not a full lattice.
- **E: three independent digits x, y, z, same contact.** The *hand* c = x+y+z is a hidden mark. E is T in two kinds, left and right. The half step (x,y,z) → (z, y, not x) is an exact one-to-one act on the 8 states and changes the kind [Lean `E_has_half_step`]. One carrier: 4300 programs of tests and cube turns give exactly the statistics of a quantum bit [finite]. (I recall an eight-state model of this kind by Wallman and Bartlett [memory].) *It fails only with two carriers:* XX, YY, ZZ show whether two carriers have the same hand. Three digits are then known, not two.
- **E′: like E, but a question on one carrier turns the two excluded digits separately.** Now questions change the hand, and compatible tests still never disturb each other [finite]. So "every readable digit can be changed by some question" does *not* replace (B).

## 3. Turns of the cube and handedness [finite; group facts also Lean]
| Acts on ±X, ±Y, ±Z | Toy | Quantum sign |
|---|---|---|
| 12 proper turns (kicks and turns X→Y→Z) | yes | yes |
| other 12 proper turns (quarter turns, and exchanges that turn Y) | **no** | yes |
| 12 improper acts, among them M | yes | **no** |
| roots of the kick of Y | two, both turn Y | two, both keep Y |

- M is an improper turn (a reflection). The half step is a quarter turn about Y.
- *"No mirrors" is not enough:* the toy world with its 12 proper turns alone meets it. "Proper turns only, and X and Z can be exchanged with Y kept" is the half step again.
- **One carrier: composition is blind** [Lean `one_carrier_blind`]. Turning all three answers over in every odd exchange carries the 24 toy acts onto the 24 cube turns. It respects composition, every kick and every exchange. So no condition that speaks only of doing acts one after another, of kicks and of which questions are exchanged can separate the worlds on one carrier. It must say whether an *answer* is kept.
- **Two carriers: composition sees the sign, but the natural wording favours the toy** [finite]. "Three exchanges, about XX, YY and ZZ, each undone by repetition, in any order": toy yes, quantum sign no (0 of 512 choices). Acts of each order are equally many in both worlds.
- *A choice of (B):* with all six exchanges, (B) leaves exactly two groups of acts, the toy's 24 and the cube's 24 [finite]. M and H together would also generate the turning-over of all three answers.

## 4. How many hidden states?
- With definite answers to X, Y, Z in every state and a half step that acts on them, all 8 triples occur: **at least 8 states, and E has 8** [Lean `eight_states`, U]. On the 4 toy states both roots of "turn both" turn Y in every state [finite]; none exists for any set of states with y = x+z [Lean `toy_no_half_step`].
- **Against the quantum side:** the room of #2149 with one carrier (12 contents) has no exact half step either. Y is certain in 4 contents; the kick exchanges the two with the same answer; two exchanged points have no root [finite; assumes the half step keeps the stored context Y]. There the half step holds in the statistics of the uninformed observer only. Eight contents with Y certain would allow it.

## 5. Conditions, one by one
| Condition | Toy T | E | Quantum sign | Contains the sign? |
|---|---|---|---|---|
| finitely many values, local contact, fresh unknown digits, repeatable tests | yes | yes | yes, one place | no |
| symmetry of the three questions; all exchanges of questions realised | yes | yes | yes | no |
| records copied onto fresh pointers, links; as many preparations | yes | yes | yes | no |
| disturbance cut into m equal steps that keep Y | yes, with a clock digit | yes | yes | no |
| √NOT: twice turns the answer to X | yes, Y turns | yes | yes | no |
| Y kept during the contact | yes | yes | yes | no |
| acts reachable by small steps of a finite list, or by random mixing | yes | yes | yes | no |
| *continuous* one-to-one path through admissible acts | no | no | no, with finitely many sure tests | excludes M, but not met |
| no act that is a mirror | if M is dropped | if dropped | yes | no |
| the law keeps its form when *all* carriers are turned together | yes (hands: relative only) | yes | yes | no |
| *one* carrier turned a quarter, the others left (H) | **no** | yes | yes | no: E has it |
| two joint answers fix the third (B); n of 2n digits | yes | **no** | yes | no: T has it |
| own fixed number of digits per carrier | 2 bits | 3 bits | no: about n²/2 bits for n carriers [reading, #2149] | no; favours sign-free |
| carriers parted, any number, finite reach | yes | yes | **no** for three (GHZ) | favours sign-free |
| exchanges undone by repetition, in any order | yes | – | **no** | favours sign-free |
| each two of three carriers can be opposite in X, Y and Z | **no** | yes | yes | yes, see below |
| each two of three carriers can be equal in X, Y and Z | yes | yes | **no** | yes |

*Step 4 in detail:* a clock t = 0…m−1 that kicks on its last tick makes the kick of Y equal to m equal steps, and Y is kept at each (m = 2 to 9 [finite]). So "divisible in time" is empty unless the step may use nothing but the answers of the carrier.
**So a sign-free world meets this natural list** [finite, proof]: finite, local, one-to-one, fresh ignorance, repeatable, symmetric, linked, divisible in time, n of 2n digits, 2 bits per carrier, parted carriers. It is T.

## 6. The theorem that remains
- **`stored_no_half_step`** [Lean, U, no axioms]. *Hypotheses:* any set of hidden states, finite or not; each of nine questions (X, Y, Z on two carriers; XX, YY, ZZ) has one stored answer in each state; on four lines the sum of the three answers is the same in all states (joint = its two single ones; YY from XX and ZZ); an act exchanges X and Z of carrier 1, keeps Y, leaves the answers of carrier 2. *Conclusion:* it turns none or both of X, Z. Done twice it is nothing. Nothing is assumed about joint questions under the act.
- *The four sums need not be assumed as sums:* if two answers fix the third in any way, and asking turns exactly the excluded answers, the way is a sum [Lean `determined_lines`].
- *From there to Pauli:* with three carriers and #2149's `two_sign_rules` and `half_kick_pauli`. Its extra premise, a sign that depends on the tests alone, is where (B) enters.
- **`three_questions`** [Lean, three-carrier rule]: the number of answers turned by the helper protocol is the sign rule e. Under the Pauli rule one or two questions with a helper of unknown content never make the exchange [finite].
- **`asking_gives_mirror`** [Lean, U]: with the contact of T or E, any number of helpers and any choice of questions keep each carrier's hand. So questions alone never make a half step on one and the same carrier. (Not for E′: there the double protocol gives X back or turned, at random [finite].)
- **`opposite_pairs`** [Lean]: if each two of three carriers can be opposite in all three questions, the rule is Pauli's; if each two can be equal, there is no sign. *Motive:* pairs from a neutral source under a conserved signed quantity. *But* XX, YY, ZZ all "opposite" shows the sign of this line directly. The toy answers with two kinds of carrier: opposite pairs always join unlike kinds, at most 2 of 3 pairs [finite].

## 7. Mechanisms tried
| Mechanism | What is hidden | Who exposes it, and how | Verdict |
|---|---|---|---|
| T | one of two digits | a reader with pointers whose h is known | sign-free, meets the natural list |
| T without mirrors | same | same | "no mirror" selects nothing |
| T with a clock | the clock digit | nobody needs to | "divisible in time" selects nothing |
| E | the hand | anyone with two carriers and XX, YY, ZZ | exact half step, no sign |
| E′ | the hand, scrambled by questions | the same, once per preparation | "no immune digit" selects nothing |
| T in two kinds | which kind | the same | copies opposite pairs, but not for three alike |
| apparatus relabelled after M | a frame digit in the device | comparison with a second device | this is E with the hand in the device |

## 8. Strongest objections to this result
- *It is close to known ground.* "No stored answers" for these questions is the nine-question square. (H) and (B) are true in quantum theory because it has the sign. In a family with two members every separating condition is equivalent to the sign. What is gained is only that neither part alone contains it.
- (B) is a strong demand: no second, compatible kind-mark on a carrier. Matter with kinds is common, so (B) is **extra**, not derived.
- The table of which questions exclude each other is supplied throughout.
- The theorem excludes stored answers. A sign-free rule produced by a law with context memory is covered by #2149's rule theorem, not by mine.

**Grades of the half step.** *Programmed:* yes, in E and in the quantum-sign rule. *Available under the common law:* yes, by three questions, wherever the sign already holds. *Required under independent conditions:* **not shown.**
**Smallest missing assumption:** a single body can be turned a quarter while the others stay, *and* two joint answers fix the third. The first has a motive in space: the questions are arrows along three axes and bodies can be turned one at a time. The second has none from a law.
## 9. Recommendation
Stop looking for one-carrier conditions; section 3 closes the ones about composition, and E the rest. If depth is wanted, one proposition: *in a local law with finitely many values, where bodies carry three arrows and can be turned singly, some dynamical reason forbids a readable relative hand.* Smallest case: E or E′ with any added contact that keeps compatible tests compatible. By section 6 success requires answers that depend on what else was asked. *Stopping rule:* a contact that does this without a stored context table, or a proof that such a table of about n²/2 bits is needed. For any candidate law, run the three questions twice first.

**Evidence.** `Opponent.lean` (core Lean, no `sorry`, at most the standard axioms; `lean.log`). `check.py` with `work/split.py`, about 10 s, ends "all as expected" (`check.log`).
