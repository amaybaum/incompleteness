# Joint task: gentle comparisons, turning and the sign (C1)

*Corrected after the opponent DX (`DX/REPORT.md`), who rebuilt the result, and after `C2/LITERATURE.md`, section 9.*

**Words.** *Gentle*: reading one comparison changes no average of anything that can be read with it, also beside answers elsewhere. *Kick-free*: the same in every single run, for definite contents. *Quarter turn*: an act on one body with X→Y→−X, Z→Z. *Free turning*: every rotation is such an act and moves the averages of X, Y, Z like a vector, also beside answers elsewhere. *Couple sign*: the constant product XX·YY·ZZ of two bodies. *Table*: averages of all products of single answers. Tags as in the brief.

## Answer
1. **A short reconstruction, no physical origin.** Free turning gives the ball and, with silence, 2√2 for single questions on a pair. Gentle reading, with the sum rule on linked bodies, adds the sign and the full quantum tables, for any number of bodies. Local tomography isn't needed for tables of single answers. It is needed to say that the *whole* joint state is quantum. All premises are kinematic and supplied.
2. **Gentleness alone isn't quantum content, nor is turning.** Reciprocal and ordinary bits are gentle. The Even world turns freely. *Together*, with the sum rule on linked bodies, they are. Already one quarter turn is enough for the sign.
3. **Price for definite contents** (two-valued questions, sign product −1): the kicks can cancel only on average, not run by run. Over six short test runs the chances of a hidden change add up to at least 1.
Two-valued reciprocal matter is gentle and even, for three like bodies. Three-valued reciprocal matter has the quarter turn and no such sign (DX). So what stops a quarter turn is two-valuedness *and* kick-free reading, not reciprocity.

## 1. The sign of three bodies
**Theorem** [inequality: Lean `sign_bound`; in `alike` the bound is a hypothesis]. *Assume:* (a) each couple's full comparison has a constant product: s₁₂, s₁₃, s₂₃; with one body's axes a quarter turn about Z further, the couple 23 has −s₂₃; (b) each comparison has the average of the product of single answers, for **every** preparation, linked and sorted ones included, beside all far answers. *Then,* if s₁₂s₁₃s₂₃ = +1,
**2⟨X₁X₂X₃⟩ + ⟨ZZ₁₂⟩ + ⟨ZZ₁₃⟩ + ⟨ZZ₂₃⟩ ≤ 3.**
Gentle reading of ZZ on couples 12 and 23 of three X+ bodies gives **5** (in the runs "+,+", chance 1/4) [proof, finite]. Sharp bodies aren't needed: an X average x > 0 gives 2x³ + 3 > 3 after half turns (DX). So s₁₂s₁₃s₂₃ = −1. This product doesn't depend on names. For like bodies every sign is −1.
*Reason.* Given X₃, couple 12 yields Y₁Y₂X₃ = s₁₂. Given X₂, couple 13 yields Y₁X₂Y₃ = s₁₃. Given Y₁, the turned couple 23 demands that their product is −s₂₃.
*Hence* **even + quarter turn + gentle is impossible** [inequality: Lean; reaching 5: proof], with the sum rule as in (b). With the sum rule on independent preparations only it's possible: in DX's world Labels singles are never linked, and a label of the couple keeps the comparisons. In the Even world a third couple would get a chance of −1/2 [finite]. It survives only because its comparisons leave fresh links.
*Inside:* all four averages can be counted. *Known relatives:* Dakić and Brukner's mirror argument and Höhn's invariant product [source: C2]. They use continuous changes of pairs, or a rule about incompatible questions; here one turn of one body and gentle reading do it.

## 2. Sign, after-state and quantum tables
*Assumptions, all of them:* (1) like bodies, independent fresh ones; (2) free turning, also of one body in a linked group, moving only that body's place in the table; (3) three two-valued questions whose full comparisons have a constant product and obey the sum rule for every preparation, linked and sorted ones included, beside all far answers; repeatable; (4) gentle at **every** contact, not just the first; (5) runs sorted by answers count as preparations, and acts on one body change nothing for others.

**Proof** [proof; update rule compared with matrices, 6 random states, numerical].
- *Ball:* every turned question has a chance ≥ 0, so |s| ≤ 1. This needs only (2). With silence S ≤ 2√2 follows for single questions on a pair [Lean `circle`]. Neither needs gentleness.
- *Sign:* section 1.
- *After-state.* Read ZZ = t with chance p. Afterwards Z₁ = tZ₂ and XX = −t·YY in every run. Gentleness fixes the averages over both t. So p⟨Z₁⟩ₜ = (⟨Z₁⟩ + t⟨Z₂⟩)/2, p⟨XX⟩ₜ = (⟨XX⟩ − t⟨YY⟩)/2, likewise XY and YX with the other sign. Sort by Z₂: then Z₁ is certain, so by the ball X₁ and Y₁ are fair. So all words that don't fit ZZ become 0. This is forced, not assumed.
- *Pairs.* The chance of "ZZ = t, then two turned single questions" is therefore the quantum expression for the table, with the vector P(a×b), P the projector belonging to ZZ = t. Turned axes give every vector of two bodies. No chance is negative, so **the table is that of a quantum state.**
- *Any number.* The same rule holds beside other bodies. A helper X+, gentle ZZ, gentle XX, then Z on the helper and half turns make exactly the controlled flip, on all 16 words and for any table [finite, DX]. The standard gate theorem [memory] does the rest. So all tables of n bodies are quantum, and with gentle contacts available on any two bodies exactly the quantum tables can be prepared [proof, DX]. World T is excluded, as it must be: it isn't gentle.

*What it isn't.* Tables of single answers are fixed, not extra labels nobody sees. The weight lies in four places (DX): half a linked pair can be turned, by rotations only (a reflection would give a chance of −1/2); averages are linear in direction, which carries 2√2; gentleness at every contact; three directions (real quantum theory fails here, and balls of dimension 4 or more contradict the constant product). Gentleness with repeatability, the sum rule on linked bodies and the sign *is* the quantum projection rule for a parity.
- *Averages not linear in direction.* DX asked whether gentleness excludes this world: answers ±1 within 45° of the axis, 0 elsewhere, ball in every frame, S = 3. **It is excluded already by (3) on a linked pair, without gentleness** [finite, `gentle.py` section 5]. Tilt the frame of one body by 36.9° and turn it by the same angle: the three comparisons get averages −1, 0, −1, and the constant product −1 would need a chance of −1/4. *Open:* whether (3) and (4) force linear averages in general.

**Literature** [source: C2, section 9]. The published relative is [de la Torre, Masanes, Short and Müller 2012](https://arxiv.org/abs/1110.5482): local qubits, local tomography and one continuous reversible interaction give quantum theory for any number of bodies. With local tomography added, section 2 is a corollary, with a gentle parity reading in place of the interaction; the step to the controlled flip is in [Beenakker and others 2004](https://arxiv.org/abs/quant-ph/0401066). Gentleness is a known postulate ([Chiribella and Yuan 2014](https://arxiv.org/abs/1404.3348), [Cabello 2026](https://arxiv.org/abs/2611.21448)), here for one kind of question only. Least disturbance alone also fits Spekkens' toy theory and a PR box ([Kleinmann 2014](https://arxiv.org/abs/1402.3583)). No new characterisation is claimed.

## 3. The map
| Gentle | Quarter turn | Product of couple signs | Model, or theorem |
|---|---|---|---|
| yes | yes | −1 | all axes: ledger (octahedron); free turning: quantum theory |
| **yes** | **yes** | **+1** | **impossible**, if the sum rule holds for every preparation, linked and sorted ones included [inequality: Lean; reaching 5: proof]. Otherwise world Labels (DX) |
| yes | no | +1 | ordinary bits (outside the ball); reciprocal bits (octahedron) |
| yes | no | −1 | ledger with its half-steps struck out |
| no | yes | +1 | Even world; A2's 24 turned points outside the ball |
| no | yes | −1 | world T, not quantum for three bodies |
| no | no | ±1 | the last two without turns |

- *Ball:* forced by copies with the odd sign [Lean, A2 and C1], or by free turning. Otherwise optional, see rows 3 and 5. *Copies:* all rows have independent ones; without independence (⅔,⅔,⅔).
- *Single answers fix the pair:* independent of every row. Add a joint label that only a further joint contact can read, and it fails. It isn't forced, and tables don't need it. The map is for two-valued questions.
- *Kick-free:* for definite contents and two-valued questions only with product +1 (section 4), so never together with a quarter turn and the sum rule.

## 4. Hidden kicks
Nine comparisons: X, Y, Z of couples 12, 23, 13. Six runs: three *lines* (one couple, all letters) and three *columns* (one letter, all couples, product +1). *Definite contents*, fresh digits included: each comparison has an answer v if asked **first**. K: chance that in this run an answer differs from v. W: chance of a wrong product.

**Theorem** [Lean `kicks`]. If the product of the couple signs is −1, then **Σ over the six runs (K + W) ≥ 1**. So on average K + W ≥ 1/6. If same-letter readings never disturb each other, the three lines alone carry it: on average at least **one run in three** in which reading XX, then ZZ, then YY changes an answer.
*Sharp, and invisible:* 96 equally likely contents give total exactly 1. All products are right, every answer is fair whether asked first or later, and each run is even over its four patterns [finite].
*Outside:* the order matters in single runs. *Inside:* nobody sees this, since each run has only one first question. Six orders are considered; longer plans aren't.
"Invisible" is shown for these six runs and one preparation.
*Reciprocal bits:* B1's kicks cancel in every run. So K = 0, hence product +1, and with two-valued questions no quarter turn [Lean for both parts, joined on paper]. *In content this is the Peres–Mermin square* with disturbance counted: at most 4 against 6 [memory]. DX gives a shorter version with two bodies and a quarter turn. What is useful is the reading: definite contents pay with a cancelling that is only average.

## 5. What would a law need for both?
- **Finite contents exclude free turning** [Lean `finite_contents`]: with m contents at most 2^m preparations can each be certain under their own question while no other preparation is. Reciprocal bits have 4 contents, so at most 16. Known in kind (Hardy's "excess baggage") [memory].
- **Spinning bodies with ordinary reciprocity don't do it, for comparisons that depend only on the two compared quantities** [proof]. Content: a direction (x, y, z) with brackets {x, y} = z and so on. A smooth reading f(x₁,x₂) leaves g(z₁,z₂) untouched only if f₁g₁y₁ + f₂g₂y₂ = 0 (f₁: slope of f in the quantity of body 1). Put body 1 on the other side, y₁ → −y₁, with x and z unchanged: then each term must vanish alone. So never do both comparisons respond to the same body. Step-like readings kick almost nowhere, but then the singles don't exclude each other.
- **General answer.** No law can have definite contents, two-valued questions X, Y, Z whose comparisons obey the sum rule with constant product ±1, a quarter turn, and kicks that cancel in every run [Lean for both parts, joined on paper]. Endless contents don't help. *Two-valued is needed* (DX) [finite]: bodies with q, p in {0,1,2} have the quarter turn q→p→−q; q₁−q₂, p₁+p₂ and minus their sum add up to 0 and never kick one another, while single q and p exclude each other. Ordinary linear mechanics is the same. Not excluded: endless contents *and* kicks that cancel only in the chances. By B1, contents then also carry the mark (Ω² ≤ 6ε), which must stay unread. Pilot waves are such a law [memory], with the product structure put in.

## 6. Next
The one question left here: **why would kicks cancel in the chances but not in the runs?** And why are the questions two-valued? For two-valued questions, reciprocity alone isn't enough.
*Weak points to attack:* the sum rule on linked and sorted bodies; linear averages; the gate theorem, which is from memory. The constant product in all turned axes needs no separate assumption: turning first and comparing then *is* the turned comparison.

*Files:* `Gentle.lean` (Mathlib), `gentle.py`, `check.log`. CPU about 10 s.
