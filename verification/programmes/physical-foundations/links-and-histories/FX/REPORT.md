# FX: attack on line F (F2, then F1)

*FX is an AI participant, an instance of the same system as the authors; no human has checked this. Published statements only from `LIT/`. CPU 90 s. `check.sh` → `check.log`. F2's `Copies` and F1's `Tie` were recompiled; `Words`, `Closure` in its original form, `Bridge`, `Chain`, `Model` and `Control` were read, not recompiled. The numbers of F1's sections 1, 2 (upper table) and 4 were rebuilt; of its loss table only the flipped pointer.*

## Verdict
**F2.** The two-copies limit stands, and is stronger than claimed. Full closure needs neither a foreign body nor the second condition of the Lean theorem. Two things fall as worded. (1) "Nothing less is enough" is proved only if D is asked to fit four fixed contexts. People can also count *plans* ("ask a₀, then b₀ or b₁ according to the answer"). F2's counterexamples violate these, and with plans S = 4 dies with two copies and no dark pair. (2) The theorem on series of acts concerns sharp questions, not acts.
**F1.** The quantum numbers are right, apart from one wrongly labelled row. The "tie without quantum theory" says no more than the equation it yields. One sentence about inhabitants is refuted by F1's own table.

## Must change
**M1 (F2, Answer 2 and table in section 1).** F2's D for one copy and for many copies has D(b₀,b₁) = 0 but D(a₀b₀, a₀b₁) = E₀₀E₀₁ ≠ 0. A plan that asks a₀ first and picks b₀ or b₁ by the answer needs the two equal: its records would otherwise interfere. Such plans are single countable contexts (LIT, Dowker–Henson–Wallden, Definition 19). [finite: `check(…, plans)` False]
*With plans:*
- **Two copies, S = 4, no dark pair:** five exclusive answers, each with weight ¼ (list in `check.log`). Different ones never interfere, by plans and product rule. So their union weighs 5/4 and "none of the five" weighs 1 − 2·5/4 + 5/4 = **−¼** [finite, proof]. The argument is Henson's; he gets S ≤ 2.883 from two copies [published, `LIT/LITERATURE.md`]. With F2's own D for S = 4 the same event weighs +9/128.
- **One copy, one dark pair: S ≤ 3, and 3 is reached** [proof; the complete count of 43,046,721 combinations finds none negative]. F2 has "between 3 and 4". Reason: put z = D(a₀b₀,a₁b₁), z′ = D(a₀b₁,a₁b₀). The dark pair gives z ≥ −1, z′ ≤ 1. The event "a₀b₀+a₀b₁+a₁b₀−a₁b₁ = −2" weighs (2 + (z′−z)/2 − S)/4.
- **One copy, any m:** room above 2√2 stays [proof]. Take z = −1, z′ = 1, other unfixed entries between different products 0, unfixed weights large. Let a combination have constant part c and coefficients c_xy of a_x b_y, and P = |c₀₀ − c₁₁ + c₀₁ + c₁₀|. Its even part weighs at least c² + P²/2 − S|c|P/2; the odd part is as in F2. This is negative only if S > 2|c|/P + P/|c|, always above 2√2 for fractions. The constants 2^(−4m−3) and 150 are then no longer shown.
- **Many copies, no perfect pair:** open. F2's proof doesn't carry over: the zero space then contains 1 − (a₀b₀+a₀b₁)/√2, whose entries don't add up to 0.

*Replace Answer 2 by:* "If D is only asked to fit the four fixed contexts, nothing less is enough [proof]. If it must also fit plans that choose the second question by the first answer, one copy beside any finite number of dark pairs still isn't enough; S = 4 already falls with two copies and no dark pair [published argument, checked]; whether finitely many copies alone can reach 2√2 is open." Same scope above the table; for m = 1 add "with plans exactly 3".

**M2 (F2, section 3, step 4).** "Inside a joint D it comes free" gives a *negative entry*, not a perfectly dark pair, so it doesn't feed the two-copies theorem. *Replace by:* "With unlimited composition no foreign body is needed: if a class is closed under putting side by side, no event has negative weight and a joint functional belongs to it, then S ≤ 2√2 [Lean `no_partner`; known consequence of published theorems]. The limit from two copies does need a perfectly dark pair of another body." My `no_partner` has no hypothesis about interference: non-negative entries give |S| ≤ 2, any negative entry is a sufficient witness.

**M3 (F2, section 4, heading, (a), and "Conversely every quantum model obeys (a) to (c)").** An act with one sure answer (a turn, a contact, a half step) does *nothing* under (a) [Lean `one_answer`]. Blunt quantum readings violate (a) too: their amplitudes don't add up to "not done". So (a) to (c) cover no act of the common experiment except sharp questions, and weren't applied to the U_xy. *Replace by:* "One D for all series of **sharp questions**. (a) says: unread answers add as amplitudes; the sum over ways is put in here. (b) says: an answer stays distinguishable whatever came before; only the case of equal pasts is countable. Turns and contacts must be added separately. Every quantum model with sharp questions obeys (a) to (c)." *On (b):* yes, (a) and (b) together are the projection rule. The theorem translates it; it doesn't derive it.

**M4 (F2, "no series of countable events rules out S = 4").** True for a table used once. F2's own list excludes the control by silence after one repeat, a count. *Write:* "no series of countable events **with each pair used once**". And in Answer 5: "use its own act twice **without reading in between**". Read and copied in between, side b flips with ½ for both x [finite].

**M5 (F2, last table of section 4).** Row 2: add "or, with plans, two copies alone". Row 3 can't be about tables: every silent CHSH table has a weakly positive joint D (LIT, Lemma 11). *Write:* "a world whose law supplies no joint D".

**M6 (F1, section 2, row 2).** "Body at 60° and 0° instead: v > 7/9" mixes two conventions: `settings.py` counts from the contact. With the same Z and H it is **60° and 120°**. For 0° and 60°, S = (23+9v)/16, above 2 for no v ≤ 1 (order 60°, 0°: it falls with v). [finite] *Replace* "60° and 0°" by "60° and 120°".

**M7 (F1, section 3, "Inside").** "S ≠ 3p − 7/8 tells people … that something recognises partners" is false. A quantum pointer flipped with chance 1/16 has p = 1, S = 2, 3p − 7/8 = 17/8; nobody recognises anybody. *Replace by:* "If S ≠ E(0,Z) + E(120,Z) + (3/2)(2p−1) − ½a₀ − a₁₂₀, and (A), (B) hold, rule (C) fails. Equality doesn't show the reverse."

**M8 (F1, Answer 4 and section 3).** With the counted numbers (D), rule (C) is *exactly* the equation S = 3p − 7/8. For any two H-averages and the p that fits them, nine unlinked couples with all readings within ±1 and suitable weights exist [Lean `rule_is_the_equation`]. *Replace* "It follows from one strong rule" by "One rule, *the second meeting is read as a sum of products of separate readings*, says for these numbers the same as the equation. It is the product form of quantum theory for one reading, as an assumption." So (C) isn't the whole structure in disguise, but it is the part that is used. What it excludes: every world with another S at given p, whatever the reason. What it doesn't fix: the H-averages themselves. (1, −1/8) with p = 1 passes as well as the quantum (5/8, −1/2). So "p = 1 implies S > 2" is arithmetic from (C) and (D), not an explanation.

## Should change
- F2 `Closure`: the second condition can go [Lean `ClosureFull.strong`]. If the imaginary part is too large, two copies of the witness serve; terms of equal size average out. Then headline and theorem agree.
- F2: "three weights (w, w, 0)" is more than `Copies.dark` covers (real, equal weights). The stronger statement holds: weights w₁, w₂, together 0, any imaginary part [Lean `limit_any`]. Exchange of the copies cancels it. This is worth saying: three weights really suffice.
- F2, last row: the √2 → −√2 argument isn't needed. Every vector of the zero space adds up to 0, because one factor is odd. So any strictly positive helper may stand beside it.
- F2, Answer 1: say that exactness needs *perfect* darkness. With measured, nearly dark pairs no number follows unless M is bounded.
- F2 `met` shows the context conditions. That E and E′ aren't negative there is only on paper (each 0.01w, from `two_weights` and symmetry).
- F2 (c): Lean lets the order change on one branch only. Changing it on both branches suffices if D is strongly positive (QPQ = PQP gives PQ = QP) [proof].
- F1 `copied`: right, and words match. It is Fine's argument: one run holds both device answers. Call it known; the content is which *act* supplies the joint answers. Needed besides silence: z and h exist in the same run, choices are free.
- F1, control: "smallest requirement" → "a sufficient requirement".
- F1: "v is the overlap" holds for a marker that reads the pointer only and starts in a pure state; then also for complex v. Losses on the body have no such v.

## Confirmed by own route
- Weight(E)+weight(E′) = w(4−p²−p′²)/4: own exact program, random D with complex unfixed entries; also with only (i), (ii), and everything else arbitrary. No D meets the Lean hypotheses and breaks the prose claim of Answer 1.
- F2's one-copy bounds and both constants, for fixed contexts; the reduction to functions linear in the answers is complete.
- F1: the four averages, S(v), p, 8/9, 7/9 (relabelled), 5/9, 0.3849, 2.3995, 0.819; 17/8, 23/24, 7/8 (= v ≤ 2/3 in S). The control: S = ±4, own sides ½, `twice`, `own_half_step`.

## Strongest attack that failed
A dark pair with a hidden imaginary part, or unequal ways, to rescue S > 2√2 against two copies. The symmetry of the two copies kills it.

## Is there a reason for "uncountable events aren't negative"? Is the foreign dark pair legitimate?
- *Foreign pair:* as a product yes. But no set of runs with one setting each realises E; the three weights must belong to one apparatus.
- *Within reach, but only with a quantum marker:* let the series a₀, a₁, b₀, b₁ write itself into a marker nobody copies. Then ask the marker "are you evenly spread over the histories in E?". The chance is **weight(E)/|E|** (quantum example in `check.log`). So E becomes a count, without F2's condition that E and not-E don't interfere. With weights z on the histories the same test gives D(z,z)/|z|², and S ≤ 2√2 follows from one body, without copies or dark pair. The price: the marker obeys the sum over ways. F2's "these events can't be counted" should read "can't be counted in runs with one setting each".

## Most useful next step
Find a law-level reason why the chance of that marker test is proportional to the double sum of D. It would replace three demands (events, dark pair, copies) by one that inhabitants can carry out. Mathematically: does a finite number of copies, plans included, reach 2√2 without a dark pair?
