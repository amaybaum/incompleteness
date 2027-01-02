# DX: opponent's report on "gentle comparisons, turning and the sign" (C1, `joint/`)

*Own account first (`REBUILD.md`), then C1's files. `check.py`: exact, one marked sample. Lean file re-run: four theorems, standard axioms. CPU 4.4 s.*

**Verdict.** The core holds, and is even a little stronger than claimed. Three sentences are too wide, one is refuted. It is a compact derivation of quantum tables from kinematic premises, not a common *physical* origin.

## Confirmed
1. **Sign −1 for three like bodies**, from one quarter turn and gentle reading. My rebuild gives the same inequality. *Stronger:* sharp bodies aren't needed. Any X-average x > 0 will do: after half turns the sum is 2x³ + 3 > 3.
2. **The after-state is forced**, not assumed. Each step checks, far answers included.
3. **Pairs are quantum**, by positivity of every P(a×b)P. "Constant product in all turned axes" adds nothing: turning first and then comparing *is* the turned comparison. It must be allowed on linked bodies.
4. **Any number of bodies.** I rebuilt the step that rested on memory. Helper X+, gentle ZZ, gentle XX, then Z on the helper, and half turns: exactly the controlled flip on all 16 words, by the word rule alone, for any table [finite]. The standard gate theorem [memory] does the rest. De la Torre and others 2012 isn't needed for tables. *Stronger:* sharp bodies arise (read ZZ, then Z₂) and all gates exist. So every quantum table can also be *prepared*.
5. **Kicks.** `kicks` is right, and sharp for the six runs listed.
6. Even, T and the ledger sit in the right rows. `finite_contents` and the spinning-body step are right in their scope.

## Corrected
| C1 says | Problem | Replacement |
|---|---|---|
| "yes, yes, +1: **impossible** [Lean]"; assumption (3) "sum rule" | Lean has only the inequality; the averages are hypotheses, and `alike` takes the bound as a hypothesis. With the sum rule on *independent* preparations only, it is false. **World Labels:** singles are never linked; each comparison is drawn from the allowed table and kept in a label of the couple, which turns with the bodies. Ball, free turning, gentle, repeatable, sign + [finite; proof] | "Impossible [inequality: Lean; reaching 5: proof], if the sum rule holds for **every** preparation, linked and sorted ones included, beside all far answers." |
| "one common origin … force the odd sign, the ball, 2√2, and quantum tables" | Ball and 2√2 need no gentleness, as C1's own proof shows. Turning as a vector and silence give them | "Free turning gives the ball and, with silence, 2√2 for single questions on a pair. Gentle reading, with the sum rule on linked bodies, adds the sign and the full quantum tables." |
| "No local tomography is used" against `C1/REPORT.md` §5 ("used for 'pairs are quantum'") and §6 | They contradict each other | "Not needed for tables of single answers. Needed to say that the *whole* joint state is quantum." |
| "Add a joint label that nobody sees" | What nobody sees is no part of a state | "Add a joint label that only a further joint contact can read." |
| "it doesn't say that each can be prepared" (`C1/REPORT.md` point 4, `PROOFS.md`) | Too weak under assumptions (1) to (5) | "Under (1) to (5), with gentle contacts available on any two bodies, exactly the quantum tables can be prepared." |
| "Spinning bodies with ordinary reciprocity don't do it" | Shown only for smooth f(x₁,x₂), g(z₁,z₂) | add: "for comparisons that depend only on the two compared quantities" |

## Refuted
"*Reciprocity answers it for kick-free matter, and exactly that matter can't have a quarter turn*" and "*No law can have definite contents, exact fitting comparisons, a quarter turn and kicks that cancel in every run.*"
**Counterexample** [finite]: three-valued reciprocal bodies, contents (q, p) in {0,1,2}². The comparisons q₁−q₂, p₁+p₂ and minus their sum fit together, have constant sum 0, and never kick one another in any run. Single q and p do exclude each other. The quarter turn q→p→−q of one body is an allowed act and keeps all kicks. Ordinary linear mechanics is the same with endless contents.
**Replacement:** "No law can have definite contents, **two-valued** questions X, Y, Z whose comparisons obey the sum rule with constant product **±1**, a quarter turn, and kicks that cancel in every run." "Two-valued reciprocal matter is even, for three like bodies; three-valued reciprocal matter has the quarter turn and no such sign."
So what stops a quarter turn is two-valuedness *and* kick-free reading, not reciprocity.

## Smaller premises that must be named
- **Turning half a linked pair** must be allowed, and must move only that body's place in the table. So "free turning" is a statement about all groups. Reflections aren't allowed acts; on half a pair they'd give a chance of −1/2.
- **Averages linear in direction** ("like a vector") carries 2√2. Without it: answer ±1 within 45° of the axis and 0 elsewhere has the ball in every frame, yet S = 3 (settings 0°, 88° against ±44°) [proof]. I don't know whether gentleness alone excludes this world.
- **Gentle at every contact,** not just the first. (½ − GHZ)/3 passes every single test with one comparison and one single question, yet gives the GHZ event −1/6.
- **Three** directions. Real quantum theory (YY only as a pair property) fails just here. In a ball of dimension 4 or more, a turn reverses one axis of a triple, against the constant product.

## Is claim K only Peres–Mermin?
Yes, in content. C1's nine comparisons are such a square. So is a shorter version with **two** bodies and a quarter turn: {X₁,X₂,XX}, {Y₁,Y₂,YY}, {X₁,Y₂,XY}, {Y₁,X₂,YX}, {XX,YY,ZZ}, {XY,YX,ZZ}. Each content fails at least one of six [finite]. "K + W ≥ 1" is the known bound (at most 4 against 6) with disturbance counted [memory]. What is useful is the reading: the price of definite contents is an average-only cancelling. "Invisible" is shown for these six runs and one preparation.

## How strong is gentleness?
It is the published postulate (repeatable, disturbs nothing compatible, finer data remain readable; Chiribella and Yuan, Cabello [source: C2]) for **one** kind of question only. So it is narrower in scope, but not weaker in kind: with repeatability, the sum rule on linked bodies and the sign it *is* the quantum projection rule for a parity. Alone it is harmless: bits, Labels and three-valued bodies have it. Free turning supplies the qubit; the constant product supplies the multiplication of X, Y, Z up to a sign, and gentleness fixes that sign.
Does it "simply state" quantum kinematics? Not simply: sign, after-state, gates and positivity are derived, without local tomography and without a reversible pair contact as a premise. But every premise is kinematic and supplied. None says why matter has such contacts or turns.

## One fair sentence for the assessment
> If single two-valued questions turn freely like directions in space, comparisons of any two bodies multiply to a constant and agree with single answers for linked bodies too, and one comparison can always be read without disturbing what fits with it, then exactly the quantum tables of single answers arise for any number of bodies [inequality: Lean; rest: proof with a standard gate theorem]; this is a short reconstruction close to published ones, which locates the quantum content in the *combination* of these premises but gives none of them a physical cause.

## The link claim
*(Added later: attack on the final reader's N1, `FR/REPORT.md`, and the places in the assessment that use it. `check.py`, part 8.)*

**Verdict.** The contradiction is right, and stronger than stated. The step to "at a distance" needs one more premise, which isn't named.

**What is really used**
| Premise | Needed? |
|---|---|
| Results of the two ZZ readings match | **No.** For results t, r: XXX = 1, XYY = −r, YXY = −tr, YYX = −t. In each of the four cases 0 of 64 lists fit [finite]. No run is left out |
| Each pair sign −1, like bodies | **No.** Only the product of the three signs. If it is −1, no list ever fits; if it is +1, lists always fit [finite] |
| Quarter turn, on a body of a linked group | Only to force that product to be −1. If the odd product is given, no turn is needed |
| Comparisons with constant product | Yes |
| Gentleness towards XXX | Yes, on the second contact: reading ZZ on 2 and 3 mustn't change X₁ times XX₂₃, with body 1 already linked |
| Sum rule for linked bodies, beside the third answer | Yes. World Labels has everything else, free turning included, and is local: its single answers are never linked |
| A preparation with X certain | For certainty. A weak start gives 4x³ against the local limit 2, so x³ > ½ is enough |

**Does "carried apart" add anything?** Nothing to the contradiction: already for near bodies, no answers that depend only on a body's own contents will do. But it is a **further premise** for "acts at a distance": *parting the bodies must leave the table as it was.* None of the gentle premises says so. A law whose bodies influence each other only when near could meet all of them and lose the link on parting. Such a law isn't excluded.

**What is left for a local law?**
- *Chances instead of certainties:* no. Each list errs in at least one of the four tests, so the wrong chances add up to at least 1 (on average ¼ each), for any mixture and any fresh local digits [finite, proof].
- *Contact history:* no. The list is whatever the bodies hold after the contacts, history included. Each is then asked only once.
- *Left:* influence only between near bodies; the link lost on parting; one rule missing (the sum rule for linked bodies, gentleness on the second contact, or the odd product); questions tied to the contents; lost runs; no definite contents.

**Replacement sentences for the assessment**
- *Short answer, fourth point:* "The same rules already contain a link. Three bodies compared gently give answers that can't be settled in each body by itself. So in a world with definite contents that obeys all these rules, the question put to one body must influence the answer of another. If the bodies can be carried apart without losing these agreements, the influence acts at a distance."
- *Established 4, "The link is in it":* replace "in every run, for the matching results. Of the 64 lists of settled answers none fits" by "in every run, if the two results match; for the other results some signs change. In no case does one of the 64 lists of settled answers fit, and local chances must err in at least a quarter of the tests on average".
- *How this changes the picture:* "with definite contents, all the rules together already need an influence between bodies, and one at a distance if linked bodies can be parted without loss."
- *Question 11, last sentence:* "New: for yes-or-no bodies with quarter turns, comparisons with constant product that are gentle and also fit linked bodies already need an influence of one body's question on another's answer, if contents are definite. That it reaches far is the further premise that parting keeps the link."
- *Question 16, last words:* "… and let the question put to one body influence another, even far away if parting keeps the link."
- *Section F:* "If bodies answer yes or no, allow quarter turns and have gentle comparisons with constant product that fit the single answers for linked bodies too, then three compared bodies give answers that no settled contents of the single bodies can give [finite, proof]. So a law with definite contents that meets all these rules must let bodies influence one another, and at a distance if they can be parted without losing the link." Rank 1 stands, if "purely local" means: each answer depends only on that body's own contents.
