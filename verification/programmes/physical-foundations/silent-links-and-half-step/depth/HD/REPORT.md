# HD: does additive capacity give the second demand?
*Research record by one AI participant; reviewed in [`review/OB`](../../review/OB/REPORT.md), whose corrections of wording are entered in the text by the coordinating session. Nothing adopted.* Tags: [Lean] [proof] [finite] = complete check, [sample], [reading], [memory]; U universal, C construction, O open.

**Fixed before computing.** *Proposition:* if at most four preparations of two carriers can be told apart by one test, then XX, ZZ, YY add up to one constant; with a half-step on one carrier the quantum sign follows. *Smallest example:* a quantum pair. *Counterexamples looked for:* one world per dropped hypothesis; a sign-free world that meets both demands. *Stop:* proof plus these worlds. **Reached.**

## 1. Answer
1. **Yes. Additive capacity gives the second demand** [Lean, U]. It mentions no sign, no product and no constant. Products appear in the conclusion only.
2. **Capacity plus a half-step on one carrier gives the quantum sign**: for two carriers as the odd square, for three as the Pauli rule for all questions [Lean]. The half-step must break no link, and the partner's answers must stay put during it. Given the first conditions, the half-step and the sign are the same fact. The conditions can be met together for two carriers [Lean, `review/OB/Together.lean`].
3. **Neither condition alone contains the sign.** World T has the capacity for every number of carriers and no half-step [Lean]. World E has the half-step and lacks the capacity [finite].
4. **Capacity alone can come from a local law**: in T it is a consequence of the contact *and of a fresh unknown push for every question*, for every n and all contents [Lean]; a returning push breaks it. The half-step alone can too (token world, H1). **Both together come from no law found here.** The one world that has both is programmed.
5. **For three parted carriers, both together exclude every law in which each carrier answers from its own question only** [Lean]. This supposes settings independent of the hidden course of events, questions that are always answered, and a preparation that survives parting. A deterministic law then needs an influence on parted carriers. So capacity plus half-step does not remove the nonlocal influence; it demands one.
6. Capacity is **not an independent explanation** of "two answers fix the third". Under the other hypotheses each implies the other (section 4). It is the same demand in plainer words.

## 2. Hypotheses and theorems
A *preparation* is a carrier system with everything done and recorded before, chance records and selection by record included. Only "can this answer come?" is used. No stored answers, no chances, no list of hidden states.
- **R** repeatable: the same question again gives the same answer.
- **C** order-free: compatible questions can be exchanged; same possible records, same preparation afterwards.
- **O** open: after a question, every excluded question can give both answers. (This is all that is used of the disturbance.)
- **N** capacity: no test, that is one fixed list of questions, tells apart with certainty more than 2^n preparations of n carriers (n = 2 or 3 below).
- **H** an act on one carrier. It takes X to Z and Z to X, turned by sX and sZ, and keeps Y; it is described by questions on this carrier *alone*. Whether another carrier is asked before or after it makes no difference. *Half-step:* sX + sZ = 1. *Silent mirror:* sX + sZ = 0.

| Theorem | Content |
|---|---|
| `third_fixed` | R, C, O, N for n carriers: three compatible questions p, q, r, with r excluded by questions that exclude only p or only q: the answers add up to **one constant for all preparations and all pasts** |
| `capacity_lines`, `joint` | N = 4: all six lines of the square have constants. The effect of H on joint questions is derived, not assumed |
| `exchange_reads_square` | the six constants add up to sX + sZ; they are unchanged by renaming answers |
| `capacity_and_half_step`, `no_list` | N = 4 and a half-step: the six constants add up to 1; no list of nine answers obeys them. With joint answers named by the single ones, XX,ZZ,YY and ZX,XZ,YY have opposite signs |
| `three_carriers_pauli` | N = 8, H on carrier 1: all constants = renaming + (sX+sZ)·(Pauli sign). Uses `two_sign_rules` of #2149 |
| `no_own_answers` | N = 8, a half-step, and hidden courses of events in which each of three parted carriers answers from its own question: impossible |
| `toy_capacity` | the law of T: at most 2^n told apart, any n, any start, any list of questions |
| `halved_exchange` | see section 5 |

*Idea of the first proof.* All four answer pairs of XX and ZZ occur, because an excluded question opens each of them singly. If YY were not a function of them, five preparations could be told apart by asking XX, ZZ, YY. Opening one of the two also opens YY, so the function changes with each argument. Only a sum with a constant does that.

*Worlds against hypotheses.* **Quantum theory** meets all of them [finite for the 15 questions and the quarter turn; proof in general: excluded questions anticommute, so an opened answer is fair; told apart by one test means at most the dimension, 2^n (standard)]. **T** meets R, C, O, N and fails only H. **E** meets R, C, O, H and fails only N: 8 instead of 4 [finite, every content].

## 3. Hidden gaps, and a counterexample for each dropped hypothesis
| Dropped or weakened | World that then escapes |
|---|---|
| N | E; also E′, where single questions scramble the hand (x+y+z of a carrier) [finite] |
| O | two preparations, nothing disturbs anything, XX = ZZ = 0, YY free: capacity 2, no constant |
| R | T with YY a new coin at each asking |
| C | E with joint questions that spoil their compatible ones: capacity 4 [finite for 2 questions, sample for 3] |
| H | T |
| **told apart by one test** → by some test for each pair | worthless: the exact contents of E count 8 for one carrier, 64 = 8·8 for two, so E passes. The wording "one test" carries the weight |
| **preparations by selection** not counted, only what a sender can set at will | then a hand that varies and that nobody controls would escape. In E this does not help: the half-step itself turns the hand, so a sender can send 8 messages with two carriers. In general O |
| **answers last** while nobody acts | a constant that changes at some date. It must then turn a certain answer without a cause. The theorem speaks of preparations tested by the same test, so lasting answers are part of R |

- *Does the constant depend on preparation, history or a hidden hand?* No: it is one number for all preparations of this pair of carriers.
- *Kinds of matter.* A readable, unchangeable label gives one carrier more than two preparations. It must count as a kind, with capacity counted inside each kind. This is allowed only if no available act, the half-step included, changes the kind. World E escapes otherwise: its hand is a kind, the half-step changes it, and the six constants add up to 0 in each pair of kinds.
- *Marks readable only in comparison* are exactly what N forbids. In E each carrier alone shows 2 preparations, two together 8. With a standard carrier in the laboratory the mark of a single carrier is readable and survives its single questions. In E′ it does not survive (chance 1/2), and carriers prepared apart show nothing. So "a carrier has no property that shows only against a standard" excludes E but not E′. N is needed for *linked* pairs too.
- *A third system as a helper* is allowed as part of the test if it is the same for all preparations. A helper linked with the carrier counts as a carrier.
- *Label of the apparatus:* two devices with opposite YY only rename an answer. The sum over the six lines does not change.

## 4. Is additive capacity justified on its own?
- **It is equivalent to the second demand, given the rest.** One direction is `third_fixed` [Lean]. The other [proof], with one more condition, that a question whose answer already follows from the record changes nothing: let the rule fix every sum. In a test each question is either decided by the record, or open, or new and compatible. The last happens at most n times, since at most n independent questions go together. Choose 0 for every open answer. Then each preparation has a possible record given by at most n answers, so at most 2^n are told apart.
- **Can a local law provide it?** *Yes in T:* two digits per carrier; reading one sum turns its partner digits by an unknown push. For every test at least 2^n shifts of the contents stay invisible among 4^n contents, whatever is prepared [Lean]. The unknown fair pushes are supplied by the start.
- *"A contact has room for one digit only" is not enough:* E obeys it. What counts is that gentle joint questions leave a third digit standing. In a world of stored digits, capacity means that the relative hand of two carriers is constant. Then no half-step exists (H2, `stored_no_half_step`).
- **Forgetting cannot do it without the sign.** Suppose the law lets the relative hand settle whenever a joint question completes a line. In stored digits both lines, XX,ZZ,YY and ZX,XZ,YY, read the *same* hand [finite]. With a half-step they need opposite values (`exchange_reads_square`). So a rule that settles to one value fails, and every working rule must know which of the two lines it is in. This is the refutation that H1 asked for: the two entries have to be there, by hand or by a mechanism that is equivalent to them.
- **Is it a disguise of the quantum sign?** Alone, no: T has it for all n. Together with H, yes in effect: the pair holds exactly when the sign is quantum.
- *Known relatives* [memory]: Hardy's N(AB) = N(A)·N(B) (2001), Zeilinger's one bit per elementary system (1999), "no hypersignalling" by Dall'Arno and others (2017). E is a hypersignalling world in this sense. The nine-question square is due to Mermin and Peres, the three-carrier argument to Greenberger, Horne, Zeilinger and Mermin, T to Spekkens. That a phase group Z4 instead of Z2×Z2 separates the two theories is due to Coecke, Edwards and Spekkens [reading]. I claim no novelty; no search was made.

## 5. A weaker condition than the half-step
**`halved_exchange`** [Lean]. *Hypotheses:* (i) a carrier is described by its three frequencies for X, Z, Y, and acts respect mixing; (ii) some exchange of X and Z that keeps Y is *one act on the carrier done twice*. The act may be noisy and may move Y. *Conclusion:* sX + sZ = 1. The reason is short: an act done twice has a determinant that is not negative, the silent mirror has −1.
- So the turned answer need not be demanded. But (i) and (ii) together already exclude definite answers to X, Z, Y on a single carrier, so this is a strong premise that isn't classical (`review/OB`). "The exchange can be done in two equal halves" is enough. The same follows if the exchange is reached by a continuous chain of acts that never becomes singular (determinant stays positive) [proof].
- T meets (i) with any mixture of its four contents, has the exchange, and cannot halve it, not even with noise. *Without (i)* the condition is empty: T with a clock digit on the carrier halves its silent mirror [finite], and the clock does not show in the three frequencies.
- *Price:* the half act turns X into a question outside X, Y, Z (no turn of the cube, done twice, is a quarter turn). A demand of continuity of this kind is known from Hardy's axioms [memory].
- With R, C, O, N, and the exchange leaving other carriers alone, this reads: *capacity adds up, and an exchange can be done by halves* ⇒ the Pauli rule. No sign, no turned answer and no product is mentioned.

## 6. Classical worlds that meet both
- **In one place: possible, and the quantum sign shows.** H1's answer-sheet room, rebuilt here. From *any* starting sheet, with half-steps mixed in, every answer is forced by the quantum rule, or open and fair, or one of at most n new ones [500 programs with two carriers, 60 with three, all pushes]. So capacity 2^n [proof as in section 4, all n]. XX,ZZ,YY always add up to 1, ZX,XZ,YY to 0; XZZ, ZXZ, ZZX, XXX to 1. It has context memory: the list of set questions and overwritten answers. The sign table is written in by me.
- **In parted places: impossible with own answers** (`no_own_answers`). The preparation with XZZ, ZXZ, ZZX certain is made while the carriers are together. *Exact reading:* for every deterministic law with these properties, some carrier's answer depends on what is asked at another place, or the questions are not independent of the start. A law of fixed reach is excluded when the three questions are asked outside each other's reach. The condition C keeps such an influence silent in the possible records; that this can be done by a law is investigation A.
- With only two parted carriers and only the questions X, Y, Z no contradiction arises. Finer acts would be needed (O here).

## 7. Programmed, available, required
| | capacity | half-step | both |
|---|---|---|---|
| programmed | yes | yes | yes (room, one place) |
| available under a law not made for it | yes (T, with fresh pushes) | yes (token world, while the dial of a known pusher is unknown; E) | **none found**; impossible with stored answers; impossible for three parted carriers without far influence |
| required by independent conditions | no | from (i) and (ii) of section 5 | the *sign* is required once both are granted |

**What remains unexplained:** why capacity adds up *in a world that has the half-step*. Capacity is explained in T by digits that leave no room for a half-step. The half-step is explained in the token world by a third digit that breaks the capacity.

## 8. Strongest objections, recommendation
- *Equivalence.* Capacity is the second demand in other words. The gain is plain wording, a proof from possible records, and a test: count preparations. It is not a cause.
- *Given throughout:* which questions exclude each other; that XX, ZZ, YY go together gently (C). Much of quantum theory's pattern sits there. E, E′ and T share it, so it does not contain the sign.
- *Selection counts as preparation.* Without it the theorem is not proved.

**Recommendation.** Stop looking for a sign-free cause inside one place: section 4 shows that every settling rule must carry both entries. The open point is the coexistence, and `no_own_answers` ties it to investigation A. *Proposition for depth, if any:* a law with silent links realises XZZ, ZXZ, ZZX, XXX with sum 1 for three parted carriers with capacity 8 for every attainable preparation. *Smallest counterexample looked for:* a comparison that tells nine preparations apart or shows a signal. *Stopping rule:* one such law with a finite check, or that comparison.

**Evidence.** `Capacity.lean`, `Toy.lean`, `Three.lean` (Mathlib; the last also needs `Selection.lean` of #2149): no `sorry`, standard axioms, `lean.log`. `check.py`: about 25 s, 25 checks, `check.log`.
