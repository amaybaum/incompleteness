# D6: can every question be read gently? What that forces

*Research record by one AI participant, no second reader. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]; U universal, T typical, C construction, O open. "[proof]" means on paper, by me, unchecked.

**Fixed before computing.** *Proposition P:* if every yes/no question of every accessible carrier, joint questions included, can be asked so that states certain for it stay as they are, then S ≤ 2√2. *Smallest example:* two carriers with two averages each ("planar") and the joint question "both yes". *Counterexample sought:* such carriers with S > 2√2. *Stop:* proof or counterexample for planar carriers, then an honest status for larger ones. The rule has fired.

## 1. Answer
1. **For planar carriers P is true, and more follows** [Lean, U in its class]. Let the outline be round where a question is certain (no corner). If "are both answers yes?" can be read gently, the outline is a circle. Then S ≤ 2√2 with *any* partner.
2. **The reading also makes links.** From separate starts it gives S as close to 2√2 as one likes. So here the ceiling isn't only an upper limit: *the largest value is 2√2, approached and never exceeded* [Lean].
3. **All known offenders fail the premise,** each at a named question (section 4).
4. **For larger carriers P is open.** I found no counterexample. Finitely many sharp states can't give one: they are classical (section 2).
5. **"Undoable" does no work.** Only "states certain for the question stay as they are" is used.
6. **The premise is strong.** For round carriers it *is* half of a quantum gate: seen through separate tests, only one such reading exists, the quantum one. Definite digits meet the premise too. So it still doesn't select quantum behaviour against classical.

## 2. One carrier: no flat sides
A *gentle reading* of a question splits each state linearly into a "yes" part and a "no" part. A state in which the answer is certain is returned unchanged.

**G1 [Lean `split`; consequence proof, U].** If the states certain for x (yes and no together) span all states, a gentle reading of x changes nothing at all. Then x can be read first and any z afterwards, with its old average. So S ≤ 2 whenever Alice asks this x and any z.
- *So S > 2 needs a question whose certain states don't span.*

**G2 [proof, U; polygons with 3 to 9 corners finite, exact].** Let a carrier have finitely many sharp states, and let every mathematically possible question have a gentle reading. Then the carrier is classical (a simplex).
- *Proof.* Take the question that is surely "no" on one full side. By G1 everything is a mixture of that side and the "yes" states. So each side misses exactly one corner, and only a simplex is like that.
- **Known:** Pfister and Wehner, arXiv 1210.0194: "no gain, no disturbance" makes every such theory classical.
- *Consequence:* no search over polygons is needed, whatever the joint space.

## 3. Two carriers: "both yes"
**Setting.** A planar carrier has a question e (chance p of "yes") and a second average z with |z| ≤ h(p). *Round* means that h rises steeply at p = 0 and p = 1. The joint question "e yes on both" is surely "no" as soon as one carrier says "no". So all starts "(no) with anything" and "(anything) with (no)" must stay as they are.

**G3 [Lean `ellipse`, `circle`, `score`, U].** *If "both yes" of two alike round planar carriers has a gentle reading, then h(p)² = 4h(½)²·p(1−p). In units with |z| ≤ 1 this is x² + z² ≤ 1, and S ≤ 2√2.*
- *Used:* mixtures go to mixtures; whatever a separate test finds on one carrier, the other is a possible carrier; every test that is just possible at the outline exists.
- *Not used:* undoing, joint space, a scalar product, "z certain leaves x open" (it comes out), or two alike links.
- *In Lean also:* h has a slope inside (0,1), yes and no can be exchanged. On paper both can be dropped, and the carriers may differ, if "yes on A and no on B" is read gently as well: "both yes" alone leaves z ∝ p^(1−c)(1−p)^c with c ≥ ½, the second question gives c ≤ ½ [proof; numerical check].

*Idea.* If A is surely "yes", nothing of B's z may be left, else a round carrier would show a negative chance. Now let a test on B exclude B's start. A's weight for "no" is then zero, so its z must vanish too. This fixes how much of the product zz survives, exactly half. The equation holds at every point of the outline and gives (1−p)(h − p·h′) = ½h.

**G4 [Lean `only_one`, U].** Seen through separate tests, there is exactly one gentle reading of "both yes": the one of quantum bits.

**G5 [Lean `linked`, `approached`, U].** Start both carriers alike and separate, with p near 1. In the runs with "not both yes", four fixed tests give **S = √2(5p−1)/(1+p)**. The best tests give 2√(1 + (2p/(1+p))²) [numerical]:

| p | 0.5 | 0.7 | 0.9 | 0.99 | 1 |
|---|---|---|---|---|---|
| share of runs | 0.75 | 0.51 | 0.19 | 0.02 | 0 |
| best S | 2.404 | 2.591 | 2.755 | 2.821 | limit 2√2 |

**The premises can be met** [Lean `both_quantum`, `outline_quantum`]: by real quantum bits, seen through separate tests.
**More than two averages.** The proof works in any plane through "yes" and "no" whose shadow equals its cut. The full quantum ball is covered [proof].

## 4. Where the known worlds fail
| World | Single questions | "Both yes" | S |
|---|---|---|---|
| Box | **x fails**: once x is read, z says the same for both z starts, so one is wrong completely | – | 4 |
| Stadium (0 < c < 1) | x passes, **z fails**: its flat sides span everything | – | up to 4 |
| Quantum bit beside a box | **the box's x fails**. This answers D2's open question for this world | – | 4 |
| Fourth-power carrier | all pass, by exchange for a prepared carrier (I didn't show that this can be undone) | **fails** (k runs from 0.25 to 0.75, not ½) | 3.36 |
| Twin bits (q, d) | pass | **fails for q with d**: links would appear, but the world has none | ≤ 2√2 |
| Real three-level cells, real and complex quantum theory | pass | passes | ≤ 2√2 |
| Definite digits | pass | passes; corners instead of round ends | ≤ 2 |

In quantum theory even unsharp questions pass (Lüders' rule; checked for one example). So the word "sharp" can be dropped from P.

## 5. Strength, larger carriers, errors
- **Tables.** If Alice's carrier is the circle, all two-party tables with any partner are quantum, not only S ≤ 2√2 [memory: known result on steering a quantum bit].
- **Three parties:** O. Locally quantum tables of three parties can be beyond quantum [memory]; P restricts them further, by an unknown amount.
- **Larger carriers (many sharp states, several levels):** O. Two honest ways to close P with one named extra premise:
  - *J of #2122:* "do the X agree?" and "do the P agree?" can be learned together. Then S ≤ 2√2 for all carriers. Gentle readings alone don't give J: "do the X agree?" can be read gently by two separate readings if no linked state is certain for it.
  - *Closed under parallel use and coarse-graining* (Chiribella and Yuan). As I remember, this gives the exclusivity bounds for product questions; with two copies about 2.88 and not 2√2. Cabello's exact 2√2 uses further assumptions. **Check first.**
- **Conjecture (O):** gentle readings of all joint questions, with roundness, make each set of states homogeneous. With a self-duality this would lead to Jordan algebras, thus nearly to quantum theory.
- **Errors** [proof sketch]. Let all certain starts change by at most ε, and let the outlines contain a disc of fixed radius that touches each certain state. Then S ≤ 2√2 + g(ε) with g → 0. *Reason:* bodies and maps form a compact set, and a limit would be exact. The first step loses about √ε. I have no explicit constant for g. For the box the error can't be small: one corner must be wrong completely.

## 6. Assumptions
| Assumption | Standing |
|---|---|
| Mixtures; separate tests give no negative chance | derived if chance is ignorance / basic |
| Every test just possible at the outline exists | extra |
| Gentle reading of each single question | motivated: "learn nothing, change nothing"; extra |
| **Gentle reading of "both yes"** | extra; **for round carriers half of a quantum gate in disguise** (G4) |
| Round ends (one question per certain state) | extra; excludes digits; not an observer condition |
| Undoable | not needed |

**What observers need.** They must decide, so they need "both yes". But they can read each carrier and then combine the notes. That is enough for deciding, and it isn't gentle: it learns *which* one said "no". P asks for more: *learn the joint answer and nothing else.* No observer need for this was found. It is a condition on all carriers.

**Does an undoable substrate suggest it?** Only for questions about its own definite values: a one-to-one law can copy such a value and leave the state alone. That is the classical branch. For coarse questions that can't be asked together, OI gives no reason why the reaction should spare exactly the certain states. Readings in OI that aren't of this kind:
- exchange for a prepared carrier (D1's ring). It passes single questions and fails "both yes";
- detection that uses up the carrier; readings whose note also keeps details;
- two separate readings, combined afterwards; readings undone only by the whole.

## 7. Strongest objections
1. The reading of "both yes" is a doubly controlled quantum gate in words. That a circle and links come out is then no great surprise. The gain is that no shape, joint space or link is put in, and that classical matter passes.
2. The theorem is about two-level carriers. P speaks of all carriers.
3. Roundness decides between classical and quantum, and it is assumed.
4. **Novelty risk high for section 2, medium for section 3.** Gentle readings are close to "neutral" maps and projective faces (Alfsen, Shultz; Araki; Mielnik) and to Kleinmann's work on repeated measurements [memory]. Nothing was looked up here.

## 8. For the central question, and recommendation
- D1 needed a contact that gives z back, XB a fresh note and all tilted tests. Here one everyday question, "both?", replaces both. The physical content is: **a joint answer can be learned without learning the parts.**
- For planar carriers with this property there are two known branches: corners (digits, S ≤ 2) and round ends (circle, S up to 2√2). Nothing beyond quantum was found. Planar carriers with corners at some certain states and curved elsewhere are open.
- **Recommendation: continue, once.** One question: does a gentle reading of all joint questions give S ≤ 2√2 for one carrier with three levels, without J? Stop at a proof or one counterexample. Before that a literature check and a second reader for G3. **Stop** the polygon searches and further work on "undoable" as the selecting word.

## 9. Evidence
`BothYes.lean`: Mathlib, no `sorry`, standard axioms only. `check.py`: about 1 s, "all as expected". On paper only: G2 beyond polygons, unlike carriers and no exchange of yes and no, more than two averages, twin bits, errors.
