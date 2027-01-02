# Joint task: gentle comparisons, turning and the sign (C1)

**Words.** *Gentle*: reading one comparison changes no average of anything that can be read with it, also beside answers elsewhere. *Kick-free*: the same in every single run, for definite contents. *Quarter turn*: an act on one body with X→Y→−X, Z→Z. *Free turning*: every rotation is such an act and moves the averages of X, Y, Z like a vector, also beside answers elsewhere. *Couple sign*: the constant product XX·YY·ZZ of two bodies. *Table*: averages of all products of single answers. Tags as in the brief.

## Answer
1. **Gentle + free turning gives one common origin.** With the listed assumptions they force the odd sign, the ball, 2√2, and quantum tables for every pair; for any number of bodies too, with one known theorem. No local tomography is used.
2. **Gentleness alone isn't quantum content, nor is turning.** Reciprocal and ordinary bits are gentle. The Even world turns freely. *Together* they are. Already one quarter turn is enough for the sign.
3. **Price for definite contents:** the kicks can cancel only on average, not run by run. Over six short test runs the chances of a hidden change add up to at least 1.
So the question "why gentle?" splits. Reciprocity answers it for kick-free matter, and exactly that matter can't have a quarter turn.

## 1. The sign of three bodies
**Theorem** [Lean `sign_bound`, `alike`]. *Assume:* (a) each couple's full comparison has a constant product: s₁₂, s₁₃, s₂₃; with one body's axes a quarter turn about Z further, the couple 23 has −s₂₃; (b) each comparison has the average of the product of single answers, also among runs sorted by the third body's answer. *Then,* if s₁₂s₁₃s₂₃ = +1,
**2⟨X₁X₂X₃⟩ + ⟨ZZ₁₂⟩ + ⟨ZZ₁₃⟩ + ⟨ZZ₂₃⟩ ≤ 3.**
Gentle reading of ZZ on couples 12 and 23 of three X+ bodies gives **5** (in the runs "+,+", chance 1/4) [finite]. So s₁₂s₁₃s₂₃ = −1. This product doesn't depend on names. For like bodies every sign is −1.
*Reason.* Given X₃, couple 12 yields Y₁Y₂X₃ = s₁₂. Given X₂, couple 13 yields Y₁X₂Y₃ = s₁₃. Given Y₁, the turned couple 23 demands that their product is −s₂₃.
*Hence* **even + quarter turn + gentle is impossible.** In the Even world a third couple would get a chance of −1/2 [finite]. It survives only because its comparisons leave fresh links.
*Inside:* all four averages can be counted. *Known relatives:* Dakić and Brukner's mirror argument and Höhn's invariant product [source: C2]. They use continuous changes of pairs, or a rule about incompatible questions; here one turn of one body and gentle reading do it.

## 2. One origin for sign, ball and limit
*Assumptions, all of them:* (1) like bodies, independent fresh ones; (2) free turning; (3) full comparisons with a constant product, sum rule, repeatable; (4) gentle; (5) runs sorted by answers count as preparations, and acts on one body change nothing for others.

**Proof** [proof; update rule compared with matrices, 6 random states, numerical].
- *Ball:* every turned question has a chance ≥ 0, so |s| ≤ 1. This needs only (2). S ≤ 2√2 follows [Lean `circle`].
- *Sign:* section 1.
- *After-state.* Read ZZ = t with chance p. Afterwards Z₁ = tZ₂ and XX = −t·YY in every run. Gentleness fixes the averages over both t. So p⟨Z₁⟩ₜ = (⟨Z₁⟩ + t⟨Z₂⟩)/2, p⟨XX⟩ₜ = (⟨XX⟩ − t⟨YY⟩)/2, likewise XY and YX with the other sign. Sort by Z₂: then Z₁ is certain, so by the ball X₁ and Y₁ are fair. So all words that don't fit ZZ become 0. This is forced, not assumed.
- *Pairs.* The chance of "ZZ = t, then two turned single questions" is therefore the quantum expression for the table, with the vector P(a×b), P the projector belonging to ZZ = t. Turned axes give every vector of two bodies. No chance is negative, so **the table is that of a quantum state.**
- *Any number.* The same rule holds beside other bodies. Parity readings, turns and fresh bodies generate all joint acts [memory: Beenakker and others 2004; standard gate theorem]. So all tables of n bodies are quantum. World T is excluded, as it must be: it isn't gentle.

*What it isn't.* Tables of single answers are fixed, not extra labels nobody sees. (2) and (3) carry weight: three questions that turn like a direction in space, and comparisons at all. No reason for (2) with (4) is given.

## 3. The map
| Gentle | Quarter turn | Product of couple signs | Model, or theorem |
|---|---|---|---|
| yes | yes | −1 | all axes: ledger (octahedron); free turning: quantum theory |
| **yes** | **yes** | **+1** | **impossible** [Lean] |
| yes | no | +1 | ordinary bits (outside the ball); reciprocal bits (octahedron) |
| yes | no | −1 | ledger with its half-steps struck out |
| no | yes | +1 | Even world; A2's 24 turned points outside the ball |
| no | yes | −1 | world T, not quantum for three bodies |
| no | no | ±1 | the last two without turns |

- *Ball:* forced by copies with the odd sign [Lean, A2 and C1], or by free turning. Otherwise optional, see rows 3 and 5. *Copies:* all rows have independent ones; without independence (⅔,⅔,⅔).
- *Single answers fix the pair:* independent of every row. Add a joint label that nobody sees, and it fails. It is never forced, and section 2 doesn't need it.
- *Kick-free:* only with product +1 (section 4), so never together with a quarter turn under gentle reading.

## 4. Hidden kicks
Nine comparisons: X, Y, Z of couples 12, 23, 13. Six runs: three *lines* (one couple, all letters) and three *columns* (one letter, all couples, product +1). *Definite contents*, fresh digits included: each comparison has an answer v if asked **first**. K: chance that in this run an answer differs from v. W: chance of a wrong product.

**Theorem** [Lean `kicks`]. If the product of the couple signs is −1, then **Σ over the six runs (K + W) ≥ 1**. So on average K + W ≥ 1/6. If same-letter readings never disturb each other, the three lines alone carry it: on average at least **one run in three** in which reading XX, then ZZ, then YY changes an answer.
*Sharp, and invisible:* 96 equally likely contents give total exactly 1. All products are right, every answer is fair whether asked first or later, and each run is even over its four patterns [finite].
*Outside:* the order matters in single runs. *Inside:* nobody sees this, since each run has only one first question. Six orders are considered; longer plans aren't.
*Against reciprocity:* B1's kicks cancel in every run. So K = 0, hence product +1, hence no quarter turn. This explains its even sign and missing half-step. It is the Peres–Mermin square with disturbance counted; such bounds are known in kind [memory].

## 5. What would a law need for both?
- **Finite contents exclude free turning** [Lean `finite_contents`]: with m contents at most 2^m preparations can each be certain under their own question while no other preparation is. Reciprocal bits have 4 contents, so at most 16. Known in kind (Hardy's "excess baggage") [memory].
- **Spinning bodies with ordinary reciprocity don't do it** [proof]. Content: a direction (x, y, z) with brackets {x, y} = z and so on. A smooth reading f(x₁,x₂) leaves g(z₁,z₂) untouched only if f₁g₁y₁ + f₂g₂y₂ = 0 (f₁: slope of f in the quantity of body 1). Put body 1 on the other side, y₁ → −y₁, with x and z unchanged: then each term must vanish alone. So never do both comparisons respond to the same body. Step-like readings kick almost nowhere, but then the singles don't exclude each other.
- **General answer.** No law can have definite contents, exact fitting comparisons, a quarter turn and kicks that cancel in every run. Endless contents don't help. Not excluded: endless contents *and* kicks that cancel only in the chances. By B1, contents then also carry the mark (Ω² ≤ 6ε), which must stay unread. Pilot waves are such a law [memory], with the product structure put in.

## 6. Next
The one question left here: **why would kicks cancel in the chances but not in the runs?** That needs an equilibrium or an unknown that refills itself, not reciprocity alone.
*Weak points to attack:* assumption (5) for runs sorted by comparisons; constant product in all turned axes; the n-body step, which rests on a theorem from memory.

*Files:* `Gentle.lean` (Mathlib), `gentle.py`, `check.log`. CPU about 10 s.
