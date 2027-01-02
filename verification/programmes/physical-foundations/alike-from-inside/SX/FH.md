# Opponent's report on FH: why are chances linear in the arrow?

**Verdict.** *Nothing central falls.* Theorem B is right, for a *sequence* of tilts going to 0. The counterexamples pass the named test. The cube is right. Two readings need repair: what "nothing but an arrow" may mean, and what conservation adds.

## Must change
1. **Answer 2, "helper at a small angle φ".** The proof needs the rule for φ → 0, not for one small φ. And "rising" is used at the end (it removes cos 5ψ), but isn't in the list (i)–(iv). *Write:* "helpers **at angles as small as we like**" and "**(v) h is rising**". *Replace* "Without any one of them, a non-linear profile passes" *by* "**Without (i), (ii), (iii), (iv) or (v) a non-linear profile passes this one test; I don't show that it belongs to a consistent world.**"
2. **Answer 4, "nothing but an arrow".** This has two readings, and only one isn't circular.
   - *"The contents are an arrow"*: an honest premise. For the cube such a body shows **ten** independent numbers in single answers, not three [numerical].
   - *"Three letters fix the state, mixtures included"*: then linearity follows at once. The averages would obey h(cos(ψ−φ)) = h(cos ψ)h(cos φ) + h(sin ψ)h(sin φ), and the only rising smooth solution is h(c) = c [proof]. That is circular as an explanation.

   *Write:* "**Nothing but an arrow means: the contents are an arrow. It must not mean that three averages fix the state; that already is linearity.**" *And replace* "Linear chances can hold only for bodies that have nothing but an arrow" *by* "**A rule for linear chances must use a premise that composite bodies break.**" (Composites may have linear questions too, for instance one that asks a single part.)
3. **Point 5 and set A: linear is put in with "component".** Lean's `fair` knows no arrow, angle, chance or h. It says: each body brings the amount a and leaves with ±j; if the stock lies within ±B before and after, the sum of the answers is N·a up to 2B. Linearity in the angle enters when a is called *the component a·n of a vector*. An amount h(a·n) would give the chances h just as well. *Write:* "**Conservation gives: average answer = amount brought. Linear in the arrow follows only because the amount is assumed to be a component of a vector.**" So "takes nothing on average" is the same as "average answer = a·n". What isn't a restatement is the step *stock bounded ⇒ nothing on average*, and that is what Lean proves.

## Should change
4. **Is (i) in turned letters already quantum structure?** Partly, and not the linearity: the cube obeys it. It contains the sum rule (average of a comparison = product of the single averages beforehand), the constant product −1 and gentleness. Its "turned" part can be had more cheaply: **one comparison rule in three letters, plus "turning one body about Z changes nothing in ZZ"** [proof]. Say that, and name the other three as supplied.
5. **The test sees one body only.** In the *same* experiment without tilt, ask both bodies at 45° after ZZ (one of them at −45° if ZZ = +). By rule (i) the product averages 1 for the linear profile, **¼ for the cube, ½ for the angle law** [exact values]. So a further natural premise ends both: "a couple sure in XX and ZZ stays sure when both are turned about Z (in opposite senses where the sign asks for it)". It gives h(cos ψ)² + h(sin ψ)² = 1. This is strong, and it may be nearly linearity; but it needs neither small angles nor smoothness at c = 1. Worth one line.
6. **Contact search.** "Undecided" is right. Two phrases go too far:
   - "Second order … doesn't single out the first harmonic here" → "**at the accuracy of one search per weight I see no clear exclusion at second order** (0.0002 at weight 0.1 isn't zero)".
   - "nearly pass … when they last, chances fall to −0.07" → add "**by then t = 10; at t = 1 none is negative to three places. Whether a neighbouring contact lasts is open.**"
7. **"Exclude nothing" (Answer 1)** refers to one body and to agreement couples with average h(n·m), which *are* built from h. Add this.
8. **"Likeness in every plan" against the cube.** The two numbers differ for a question at 45° *between X and Y*; between X and Z both mixtures give 0.35. Name the plane.

## Confirmed
- *First-order step.* Since h(1) = 1 is the strict maximum and h has a power series there, the share of arrows farther than any fixed distance from X is of the order of 1 − h(cos φ), so at most φ². It drops out at first order. Then k·h(sin ψ) = τ sin ψ·h′(cos ψ), τ = 1, and k = 1, 5, 9, …: recalculated, right.
- *Cube, fifth power, angle law pass at the angles named:* weights h(cos φ) on X, h(sin φ) on Y and an even rest meet every question in the plane exactly; the weights add up to 0.707, 0.354 and 1.000 at φ = 0.8. cos 5ψ passes with the single arrow at φ [own recount, `fh.py`].
- *The cube in quantum theory:* average (a·n)³, letters exclude each other, product −1, rule in the plane kept after ZZ and the helper's answer; 0.354 against −0.707 [own recount].
- The three uneven arrows; that C is linearity in other words; the sign from a conserved vector total (XX = YY = ZZ = −1).

*Not checked:* the S values, the misses 0.01 to 0.6 in the table, the search itself.
