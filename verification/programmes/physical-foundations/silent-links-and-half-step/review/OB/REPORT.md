# OB: opponent's review of investigation B (origin of the half-step)
*Research record by one AI participant; I wrote none of the work under review. Nothing adopted.* Tags: [Lean] [proof] [finite] = complete check; U universal, C construction, O open.

**Fixed before computing.** *Proposition attacked:* capacity, repeatable, order-free, open, plus a half-step on one carrier, exclude every sign-free world. *Counterexample sought:* a classical world that meets every hypothesis as the prose states it. *Stop:* such a world, or the exact clause that each trick breaks.

## 1. Answer
1. **The theorems stand as Lean states them.** All seven files replay: no error, no `sorry`, standard axioms.
2. **The hypotheses can hold together** (new, `Together.lean`). A world with 60 preparations and the Pauli product rule meets them all, with capacity 4 for tests of *every* length and a half-step. Its toy-rule twin has capacity 4 and an exchange, and every exchange in it turns none or both answers. HD had no kernel check of this. For three carriers it rests on standard quantum theory [proof].
3. **One prose claim is false** (HD section 3, kinds). Count capacity inside each kind, and let the half-step change the kind. Then a classical world meets everything and shows no quantum sign, for any number of carriers [finite for two; proof for all n: inside a kind it is T with renamed answers]. This world is E, with the hand as the kind.
4. **Three clauses carry more than the prose says:** openness of Y; "the other carrier is left alone *during* the act"; "every question is answered". For each there is a sign-free classical world that breaks only that clause.
5. **Given the rest, the half-step is the sign itself**, read on one carrier. Under either rule exactly two exchanges exist, and their type *is* the sign. The theorem is a translation, not an origin.
6. **"One act done twice" is not a light condition.** Together with "three frequencies describe the carrier" it already excludes definite answers on ONE carrier, without capacity, partner or sign.

## 2. Classical alternatives: which clause does each trick break?
All use the local contact of T or E: read a sum of stored digits, turn the excluded digits by an unknown digit. "Meets the rest" = repeatable, open, order-free, capacity 4, exact half-step on carrier 1, no quantum sign. [finite, two carriers, `check.py`; capacity tests: all of 1 or 2 questions, a seventh of those of 3]

| Trick | World | Clause broken | Three parted carriers [proof] |
|---|---|---|---|
| **kinds** | E, hand = kind; capacity counted inside kinds | **none, if kinds are counted as HD writes it.** Six constants add up to 0 in each pair of kinds, though sX+sZ = 1. With the literal N (no kinds): capacity 8 | same, own answers |
| **dead question** | T, but every question containing Y answers 0 | **only O, only for questions with Y**. X and Z are fully alive; XX+ZZ+YY has no constant | same, own answers |
| **clock** | y = x+z+t; the half-step takes one tick | meets the rest at *every* moment. Broken: `apart`. The Y answer of the *other*, unasked carrier turns during the tick | same, own answers |
| **refusal** | E; joint questions refuse when the hands differ | only `ans`. After a half-step every joint question refuses; on answered runs both lines give 0 | O |
| **context memory** | toy rule; the act reads the past | right on all 36 unlinked preparations. For all 24 linked ones, whatever the act does, "act first or partner first" matters: `apart` | same clause |
| history, varying constants | a sum that differs from pair to pair | N. If acts and questions keep the sum, each pair has the quantum sum anyway | – |
| selection not counted | the same | see below | – |
| noise | E, each answer wrong with chance 1/100 | R, exactness. No two preparations are told apart with *certainty*, so N holds emptily; 8 messages still get through with chance > 0.97 | – |
| unequal carriers | carrier 1 as E, carrier 2 as T | N (hand of carrier 1). If carrier 2 lacks X, Z or Y, the theorem does not speak | – |
| helpers | a linked helper | counts as a carrier; N then concerns more carriers | – |

*Selection* [proof, from `exchange_reads_square`]. That theorem needs only the six constants, not capacity. Take one pair with everything that questions and the half-step can make of it. Either the six sums never change there, and they add up to 1. Or some act changes a sum; then a sender can try until the wished value comes, and has more than 4 messages (with certainty in the limit). So dropping selection opens no clear escape. This is better than HD's "in general O".

**So no classical world meets the Lean hypotheses without the sign. Some meet the prose hypotheses.**

## 3. What is assumed of quantum theory's structure
| Hypothesis in plain words | Contains the sign? | Motive outside quantum theory |
|---|---|---|
| Three questions per carrier, and joint ones. Two exclude each other if they differ on an odd number of carriers | no (T, E share it) | yes in a contact picture: one unknown push digit serves all carriers, two turns cancel. Still, it is the commutation table of the Pauli tests, put in |
| XX, ZZ, YY go together without harm (C), and either order leaves the *same* preparation | no | partly: the same cancelling |
| Every excluded question is opened completely (O), **Y included** | no | from the unknown push. That no reader knows the push is supplied |
| Repeatable, exact, always answered | no | an idealisation; the theorem says nothing at finite error |
| Capacity 2^n, "one test", selection counted (N) | alone no (T). Given R, C, O and one further condition (HD section 4) equivalent to "two answers fix the third" | weak. Matter with kinds breaks it. "One digit of room per contact" does not give it |
| An act on one carrier that respects links and leaves the partner alone (`apart`) | no | yes, locality. But it also says "nothing turns by itself meanwhile" and "the act breaks no link" |
| The act turns exactly one of X, Z and keeps Y (H) | alone no (E). **Given R, C, O, N: equivalent to the sign** | a quarter turn of a small body |

- *Equivalence* [Lean + finite]: six constants = sX+sZ, so the type of an exchange is the sign. Toy rule: only (0,0) and (1,1) exist; Pauli rule: only (0,1) and (1,0); each is unique.
- *(iv) is strong* [proof, finite]. Let every state of a carrier be a mixture of definite answers to X, Z, Y, so its frequencies fill a body spanned by corners of a cube. If the exchange is N done twice and N maps this body into itself, N permutes these corners. The mirror is excluded by the determinant. A root of the half-step has order 8, so it needs all 8 corners; the 48 symmetries of the cube have orders 1, 2, 3, 4, 6 only. So (i)+(ii) also excludes world E and the token world, *before* any second carrier. Its content is Hardy-like continuity plus a three-number state. That is no origin in a classical law.
- HD's Lean has linear N; frequencies also allow a shift. The determinant argument carries over [proof].

## 4. Token world: honest?
- **Yes as a law** [finite, H1's check replayed]: local, finite, same rule for all movers. Push digit, test list and speed never change; two alike fast movers make the kick. No secret controller.
- **Supplied by hand:** movers with a *known* push digit; a list with one test per block, so "finitely many values" means a fixed number of blocks; at most one mover near a block; the sense of rotation.
- **The half-step also reads.** One tick adds y to the dial. With known push and *known* dial start, X certain before gives Z *and* Y certain after [finite]: openness fails. So the half-step is "available" together with O only while the dial of a known pusher stays unknown. H1 says this in section 5; the headlines and HD's table must say it too. In E, HD's half-step is a map of the contents, not an act by a mover.
- **T is similar.** `toy_capacity` gives each question a fresh push that nobody knows. If the *same* unknown push serves X, Z, X on one carrier with fresh dials, 4 preparations are told apart, not 2 [finite]. The law alone does not give capacity; law plus fresh unknown pushes does.

## 5. Lean against prose
- `Cap` quantifies over fixed lists of questions, without acts, helpers or choices on the way. The hypothesis is weaker than the prose, so the theorem is stronger. Good.
- `rep` is *immediate* repetition. "Lasting answers are part of R" (HD section 3) is not what Lean says: lasting enters through `apart` and `y`.
- `comm` demands *equal* preparations, so a preparation is a class with equal further behaviour, not literally its history.
- `toy_capacity` is not linked to `World`. `together_toy` supplies the link for two carriers.
- `no_own_answers` also uses: answers for all 8 settings in one hidden course (settings independent of it), always answered, a preparation made together that survives parting, literal N. HD's "it demands an influence" needs these words.
- `three_carriers_pauli`: helpers exist by complete kernel check. For general n only the abstract `third_fixed` is in Lean.

## 6. Verdicts and wording
| Claim | Verdict | Proposed wording |
|---|---|---|
| (i) | **stands** | "A half-step on one carrier does not give the quantum sign: in the token world the sign is stored in the pair and the half-step turns it. The act needs a pusher with known push and unknown dial." |
| (ii) | **stands** in Lean; kinds sentence **false** | "If no single test tells apart more than 2^n preparations of n carriers (n = 2, 3; selection counted, kinds not set apart), answers repeat at once, compatible questions can be exchanged, and *every* excluded question is fully reopened, then on each line of three questions two answers fix the third by one constant." Kinds: "Counting inside kinds is allowed only if no available act, the half-step included, changes the kind; world E escapes otherwise." |
| (iii) | **stands, narrowed** | "If in addition one carrier can be turned by a half-step that breaks no link while the partner's answers stay, the constants are those of the Pauli rule, up to names. Given the first conditions, the half-step and the sign are the same fact." |
| (iv) | **stands as mathematics, narrowed in weight** | "Instead of the turned answer one may ask that the exchange be one act done twice on a carrier described by three frequencies. This alone excludes definite answers to X, Z, Y on a single carrier, so it is a strong, non-classical premise." |
| (v) | **narrowed** | "For three parted carriers these conditions exclude laws in which each carrier always answers from its own question, with settings independent of the hidden course and a preparation that survives parting." |
| (vi) | **narrowed** | "In the toy world capacity 2^n holds for all n and all contents, by its contact *and* by a fresh unknown push for every question; a returning push breaks it." |

**Three outcomes.** *Programmed:* half-step and quantum sign together, in one room, with the sign table written in. *Available:* the half-step under a local classical law (token world, dial unknown), without the sign; the capacity under another (toy, fresh pushes), without the half-step. No law found gives both. *Required:* not shown. Given repeatability, order, openness and capacity, "a half-step exists" and "the sign is quantum" say the same thing. No independent reason for capacity in a world with half-steps was found.

**Credit.** Coecke, Edwards and Spekkens (2010) separate the two theories by Z4 against Z2×Z2 and derive non-locality of GHZ states from Z4. This is close to (iii) and (v); H1 and H2 should name it as HD does.

**Strongest objection to this review.** The kinds and clock worlds fail the literal hypotheses. They refute sentences, not theorems. The refusal world was not built for three carriers.

**Evidence.** `check.py` (28 checks, about 5 s, `check.log`); `Together.lean` with its generator `gen.py`; replayed: HalfWay, Root, Opponent, Toy, Selection, Capacity, Three, Together. The checks of HD, H1, H2 were rerun: all as expected.
