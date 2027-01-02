# B3: can a hidden finite law make the gentle joint answer?

*Research record by one AI participant, corrected after opponent review X5. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] [finite] [memory]; U universal, C construction, O open. "[proof]" means on paper, by me, unchecked. "[finite]" is a search with a SAT program unless "complete list" is written.

**Fixed before computing.** *Proposition:* some finite local law has a carrier that isn't a plain digit and allows the gentle joint question ("first yes and second yes?", recorded and nothing more). *Smallest example looked for:* two carriers with hidden digits x, p and one recorder. *Counterexample looked for:* a proof that adding this contact always leads to digits, or to more hidden states than a region has. *Stop:* explicit carrier, or an exclusion for a stated class.

## 1. Answer
1. **For separately prepared carriers: yes, and it is cheap.** Two carriers with hidden digits x and p, and a recorder with one unknown digit, do it exactly. But this is a restricted digit: S stays at 2.
2. **For linked carriers: no for restricted ordinary digits.** If a start is nothing more than the full set of hidden states allowed by its known digits, gentleness on linked starts lets an observer know both digits [Lean, U]. Hidden states that remember how they were prepared escape [Lean `names_escape`, `reviews/X5`]. So the theorem doesn't exclude definite digits as such.
3. **With a memory in the contact the "reversed answer" is possible, in one place.** The memory must grow with the number of carriers.
4. **Exclusion (main result).** A region with finitely many hidden states can't show quantum behaviour for all sizes of carrier groups, neither exactly nor with a small constant share of errors. N carriers with all phase starts need at least about 2^(2^((N−1)/2)) hidden states within reach of the question [Lean, U]. It needs no separated wings. So it also covers carriers in one place, with any contact memory.
5. **This doesn't exclude small groups in one place.** For parts carried out of reach Bell's theorem applies, unchanged.

## 2. What the joint question demands of the hidden dynamics
Hidden state h; the act is a map T on carriers, recorder and surroundings. "Gentle": a start that surely answers "not both" gives the same statistics afterwards as before, in every test.

- **Retraction only on averages.** T may move h. It must keep the *distribution* of every such start, as far as tests can see.
- **The decision needs a reaction.** Start: x₁ = yes certain, p₂ known. The record shows x₂. If knowing x₂ and p₂ together is excluded, p₂ must be changed by a digit nobody knows.
- **The reaction must be conditional.** With x₁ = no certain, p₂ must stay. So p₂ is hit exactly when x₁ = yes, and p₁ exactly when x₂ = yes.
- **The unknown digit must be fresh.** Used twice it can cancel. A finite carrier with |Λ| states gives at most log₂|Λ| free answers in a row [Lean `answers_bounded`, U]. So fresh digits must flow in from the surroundings for ever.

**Explicit carrier [Lean `react`, C].** (x₁,p₁,x₂,p₂,a) → (x₁, p₁+a·x₂, x₂, p₂+a·x₁, a), with record x₁·x₂. It is its own inverse, so one reversible step between neighbours suffices. *Put in by hand:* the starting restriction on p, and an unknown digit a. A lattice law in which such starts are typical wasn't built.

**Complete list [finite].** All 65,536 reactions p_i → p_i + f_i(x₁,x₂,a), a = 0/1 equally likely:

| Demand | Reactions left |
|---|---|
| gentle on separate starts | 256 |
| hides p when x is known | 4,096 |
| both | 16 |
| both, and gentle on linked starts | **0** |
| gentle on separate and linked starts, without hiding | 16 |

**Why T, E, R, G don't force this carrier to be quantum:** it lacks T. Not every conceivable test exists, only three questions. So "the joint question is available" doesn't select anything without T.

## 3. Theorem 1: linked starts [Lean `linked_gentle_breaks_exclusion`, U]
*Hypotheses.* (a) Each run has definite digits x₂, p₁, p₂. (b) Starts are sets of hidden states. (c) The act keeps p₁ if "x₂ = no, p₁ known" was prepared. (d) It keeps p₁+p₂ if "exactly one yes, p₁+p₂ known" was prepared. (e) Hidden states with x₁ = yes, x₂ = no and p₂ known also occur in those two starts.
*Conclusion.* Start with x₁ = yes and p₂ known. After the record "not both", x₂ and p₂ are both known.
*Meaning.* In quantum theory (c) and (d) hold and the conclusion is false. So restricted ordinary digits are out: (e) must fail. This is the reversed sign of the nine-question square in another form. *Escape:* hidden states that carry the name of their start; then all else can hold, true comparisons included [Lean `names_escape`].
*Standing.* (a) and true comparisons are motivated by ordinary digits; (c), (d) are the gentle premise; (e) is extra. No quantum rule is used.

## 4. Memory in the contact
- **Nine questions of the square, any order, one place [finite].** A deterministic memory that never gives an answer impossible in quantum theory, from a pure start: none with up to 6 hidden states; one with 10 found and replayed with matrices. X5 found by its own search that 7 and 8 also fail, so the minimum is 9 or 10. The published values 3 and 4 ([Kleinmann et al.](https://arxiv.org/abs/1007.3650)) belong to shorter lists of demands and were found again.
- **All 15 questions, all 60 stabiliser states of two carriers.** 60 hidden states plus a coin suffice: the hidden state is the quantum state itself [finite, C]. That is a table of the wanted result, not an explanation. If all sign flips are a symmetry, one family of up to 16 states or two families of 16 don't suffice. The minimum is O.
- **As a lattice rule.** Any such table can be the rule of *one* cell. But if carriers also serve as equipment, each contact enlarges the group, and the table must grow. A bounded cell can't hold it.
- **Carried apart.** No fixed local answers exist for three carriers (GHZ), nor for two pairs with joint questions in each wing [finite, complete lists; known]. So a memory that travels with the carriers fails there. The settings must be communicated. If a law reaches r cells per tick, carriers a distance d apart must be asked at least d/r ticks apart. Asked sooner, the results are not quantum.
- For one pair with the questions x, p, x+p alone, travelling digits suffice; but S ≤ 2.

**So, for the stabiliser part:** for a fixed number of carriers in one place, as a table: yes. For any number, with bounded memory per carrier: no, according to a published bound that grows like half the square of the number ([Karanjai, Wallman and Bartlett](https://arxiv.org/abs/1802.07744); exact possibilities, repeated questions with a changing memory). I couldn't prove this with my one-question method. Four carriers already allow a compatible family of dimension 5, more than the pattern n²/4. For carriers apart: no. *Equipment that breaks it:* the joint question itself. It isn't in the stabiliser part. With fresh carriers it makes pure states with chances 1/5, 1/17, 1/65, … without end [proof, exact numbers].

## 5. Theorem 2: hidden states needed [Lean `hidden_states_needed`, `region_bound`, U]
*Start.* N = n+1 two-level carriers. For any function f from strings to bits, bring in the signs (−1)^f(y) by phase contacts. ("Both yes" with reaction on a third carrier is such a contact.)
*Question s.* A string s ≠ 0. The answer is a pair {y, y+s} and a bit. In quantum theory the bit is surely f(y)+f(y+s).
*Hypotheses.* (1) Λ is finite and contains everything that can affect the answer: carriers, traces of earlier contacts, surroundings, equipment. (2) All starts f can be prepared. (3) s is chosen freely, independent of the hidden state. (4) No answer occurs that quantum theory forbids.
*Conclusion.* |Λ| ≥ 2^k whenever k² ≤ 2^n. For V cells with q values: V·log₂ q ≥ k.
*Not assumed.* Determinism of the answer, locality inside the region, no signals, anything about repeated questions, a joint quantum state for hidden parts. (4) is the only quantum input.

*Proof idea.* A hidden state fixes one bit f(y)+f(y+s) for every s. The 2^n questions with first digit 1 need 2^n different pairs of end points. So at least 2^(n/2) different points occur on one side, and f is fixed there by the rest.

**With errors** [Lean `one_percent`, `reviews/X5`]. With a mean share of 1 % wrong bits, |Λ| ≥ 1.8^k whenever 2k² ≤ 2ⁿ. The bound for exact and for bounded error is the published one for the hidden-matching task (Bar-Yossef, Jayram, Kerenidis, quoted in [quant-ph/0607173](https://arxiv.org/abs/quant-ph/0607173)). Ours are the explicit constants, the Lean proofs and the reading as the state of a region.

**Local law.** A question that takes T ticks on a region of width L sees at most (L+2rT)³ cells. A parallel question takes T of order L/r. So N carriers at fixed density see only about N cells. With b bits of hidden memory within reach per carrier, exact quantum statistics for all phase starts end at the latest at:

| b | 1 | 100 | 10⁶ |
|---|---|---|---|
| N | 7 | 24 | 53 |

With 1 % wrong bits the three entries become 9, 25 and 54 [proof].

**Cheap starts** [proof, also in `reviews/X5` with any constant mean error below ½]. Allow only f of degree ≤ 3: at most one contact for each carrier, pair and triple. Then at least 1+m+m(m−1)/2 bits are needed, m = ⌊(N−1)/2⌋. That is about N²/8, still more than a fixed memory per carrier. *Reason:* restrict f to (first digit)×(quadratic) and count quadratics on 2^m points.

**Consequence for T, E, R, G** [Lean `finite_contents_give_a_digit`, `reviews/X5`, U]. If a carrier has finitely many contents and T, E, R, G hold exactly, it has at most that many pure states, and they form a simplex: it is an ordinary digit. Not covered: equipment that shares a past with the carrier, and small errors. (The core is Hardy's known argument.) Only an approximate version can come from a law of this kind.

## 6. Mechanisms
"Bell assumptions" are numbered as in the brief: (2) free settings, (3) no far influence.

| Mechanism | Assumption avoided | Follows from the dynamics? | Verdict | Killer |
|---|---|---|---|---|
| Digits with an unknown reaction | none | reaction yes; starting restriction no | separate starts only; S ≤ 2 | Theorem 1 |
| Unconditional reaction | none | yes | not gentle | start "first surely no, p₂ known" |
| Contact memory, one place | none needed there | table by hand | works for a fixed small group | Theorem 2 for growing groups |
| Memory travelling with the carriers | none | – | fails when apart | GHZ; two pairs |
| Memory shared at a distance | (3) | not with a fixed reach | only if asked slowly | three carriers asked at once |
| Trace left in the surroundings | none | yes, if each contact leaves a trace | escapes Theorem 2 while traces are within reach | fixed density of values |
| Equipment correlated with the past | (2) | not examined | escapes both theorems | – |

## 7. Strongest objections to Theorem 2
1. It says nothing against a few carriers. The owner asks for *one* kind of matter, so the class excluded is "exact for all group sizes at fixed density", not "any quantum matter".
2. A test never excludes more memory than the instructions put into its preparation. Memory left in the surroundings within reach stays possible. A test of this kind exists: [Kretschmer et al.](https://arxiv.org/abs/2509.07255) report a task solved with 12 ions for which any classical memory needs at least 62 bits.
3. Most phase starts take exponentially many contacts. For cheap starts the bound is only N²/8. A region that stores a list of all contacts escapes. So the message is: *the hidden trace must grow with the number of contacts; no fixed store per carrier is enough.*
4. That classical descriptions of quantum states are large is well known. New for this project are only the short proof in Lean, the use for a region of a finite law, and the independence from Bell's theorem.
5. In nature b may be enormous. This is no practical limit unless the cell size is known.

## 8. Recommendation
**Consolidate** Theorems 1 and 2 as exclusions with the class stated. **Stop** the search for tables with memory; they only copy the wanted result.
The proposition first proposed for depth (cheap starts, constant error) is proved on paper in `reviews/X5`. Still open: constant mean error with stabiliser starts.
For carriers apart, no way was found here that avoids both a far influence and settings tied to the past.

## 9. Evidence
`Gentle.lean`, `Memory.lean`: Mathlib, no `sorry`, standard axioms or none. `check.py`: about 8 s, "all as expected"; it includes the round's negative control (rejected). The case of 6 hidden states took 51 s and isn't part of it; `reviews/X5` holds the logs for 6 to 8. Unfinished searches: 9 hidden states; 48 or fewer for all 15 questions; a compatible quadratic family of dimension 7 for five carriers.
