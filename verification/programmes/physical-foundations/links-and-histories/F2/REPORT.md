# F2: does composition force strong positivity and the limit 2√2?

*Line F2. All participants are instances of one AI system; FX, another AI participant, attacked this report and rebuilt its main numbers; results marked **FX** are FX's (`../FX/`). No human has checked it. Published statements are quoted from `LIT/HISTORIES.md` and `LIT/BARANDES.md` [source, read by LIT]; I didn't open the papers myself.*

**Words.** *History*: one complete course. D(A,B): a number for two events; *weight* = D(A,A). *Weakly positive*: no event has negative weight. *Strongly positive*: no weighted combination of histories has. *Joint functional*: one D on the 16 histories (a₀,a₁,b₀,b₁), an answer to each of the four questions, which gives the observed chances for each pair of settings and no interference between the answers of that pair. *Dark pair*: two exclusive ways of some other body, each with weight w > 0, with weight 0 together. *Plan*: ask one question first and choose the next by its answer. *Copies* stand side by side: D₁₂ = D₁·D₂.

## Answer first
1. **Two copies and one dark pair are enough, exactly.** If a joint functional exists, and two named events of "dark pair + two copies of the body–device pair" don't have negative weight, then S ≤ 2√2 [Lean `quantum_limit`; for any two ways with weight 0 together, unequal or with an imaginary part: **FX**, Lean `limit_any`]. No quantum partner, no unlimited number of copies. Exactness needs *perfect* darkness.
2. **How much less would do depends on what D must fit.** If D is only asked to fit the four fixed contexts, nothing less is enough [proof]. If it must also fit plans that choose the second question by the first answer, one copy beside any finite number of dark pairs still isn't enough [proof, **FX**]; S = 4 already falls with two copies and no dark pair [published argument by Henson, checked by **FX**]; whether finitely many copies alone can reach 2√2 is open.
3. **With unlimited composition, one case of destructive interference makes every functional strongly positive** [Lean `strong`; **FX**'s `ClosureFull.strong` needs no second condition on the witness]. **A joint functional in such a class gives S ≤ 2√2 even without any foreign body** [**FX**, Lean `no_partner`]. The theorem is published (Dowker and Wilkes 2022); this is a complete elementary proof for finite sets of histories.
4. **But these events can't be counted in runs with one setting each.** They refer to answers to all four questions. If only events of one setting pair at a time count, every silent table passes every composition in which each pair is used once, S = 4 included [proof]. So mathematics of positivity isn't the gap. The gap is **one D for questions that exclude one another**, and the right to ask that its uncountable events have no negative weight. A *quantum* marker would make E a count (section 3).
5. **The S = 4 control of the supplement falls much earlier:** use its own setting act twice, without reading in between, and it signals [finite]. Read and copied in between, side b flips with ½ for both x [finite, **FX**].

## 1. The copies theorem
Let CHSH(h,k) = a₀(h)b₀(k) + a₁(h)b₀(k) + a₀(h)b₁(k) − a₁(h)b₁(k): the CHSH sum with the left answers of copy h and the right answers of copy k. T = CHSH(h,k) − CHSH(k,h) is only ever 0, 4 or −4. **Event E:** "way 1 and T = 4, or way 2 and T = −4". E′: the same with b₁ → −b₁. With p = E₀₀+E₁₀ and p′ = E₀₁−E₁₁ (so S = p+p′):

**weight(E) + weight(E′) = w(4 − p² − p′²)/4 ≤ w(8 − S²)/8** [Lean `two_weights`, exact; any finite set of histories, complex D].

- *Why it works.* The dark pair turns an event into a combination with signs +1, 0, −1. Two copies make x⊗y − y⊗x such a combination, and its weight is D(x,x)D(y,y) − |D(x,y)|². All numbers no experiment fixes, such as D(a₀,a₁), cancel in the sum.
- *For S = 4* the sum is at most −w: no joint functional with S = 4 passes.
- *The product rule is needed less than it seems* [proof]. It is enough that (i) tables of two independent pairs multiply, (ii) in copy 2 the number D(b₀,b₁) doesn't depend on the question asked in copy 1, and the same with the sides or the copies exchanged, (iii) the dark pair is independent of both. The entries with both settings different cancel between E and E′.
- *Levels:* (1) reached. (2) reached: an explicit strongly positive functional with S = 14/5 meets the context conditions [Lean `ctx16`, `met`]. That E and E′ aren't negative there is on paper only: 0.01w each. (3), (4) not reached: see section 3.

**How sharp?** n = copies of D, m = perfectly dark pairs. *Scope of this table and its two proofs: D fits the four fixed contexts, not plans. My examples with room above 2√2 violate plans.*

| | largest S compatible with no negative weight |
|---|---|
| n ≥ 2, m ≥ 1 | **2√2 exactly** (reached by quantum theory) |
| n = 1, m ≥ 1 (four fixed contexts) | above 2√2 for every m; excess between 2^(−4m−3) and 150·16^(1−m) for m ≥ 2. Examples: m = 2: between 17/6 and 3; m = 5: between 2.8284314 and 2.8285715. For m = 1 between 3 and 4 |
| any n, no perfect pair (four fixed contexts) | above 2√2 for every n, also beside any finite number of pairs that are only nearly dark |

*Proof for n = 1.* m dark pairs turn events into all whole-number combinations up to 2^(m−1), no more. (a₀+a₁)P/2 − b₀q and its partner give S ≤ P/q + 2q/P for P+q ≤ 2^(m−1). √2 is irrational, so this never reaches 2√2. Conversely, give the combinations no context fixes a large weight; then only functions linear in the four answers can be negative. They aren't if S ≤ P/q + 2q/P for all P+q ≤ 2^(m+1). The case m = 1, S = 3 was counted completely: 43,046,721 combinations, none negative [finite].
*Proof for the last row.* Take a quantum functional D₀ with S = 2√2 that is zero only on the 2-dimensional space K of (a₀+a₁)/√2 − b₀, (a₀−a₁)/√2 − b₁. Its entries are in ℚ(√2). If a 0/1 combination of n-tuples had weight 0, it would also have weight 0 for the partner functional with −√2. So it would lie in products that contain both K and its mirror space, each odd under reversal of all answers, and its entries would add up to 0. A non-empty event can't do that. So all finitely many events have strictly positive weight, and a small increase of S keeps them positive. Nearly dark pairs, having no zero combination, change nothing.
*If D must fit plans too* [**FX**]. Then D(a₀b₀,a₀b₁) must equal D(b₀,b₁), and so on.
- One copy, one dark pair: largest S is exactly 3 [proof; an example with S = 3 counted completely].
- One copy, any m: still room above 2√2 [proof]; the two constants aren't shown there.
- Two copies, no dark pair: S = 4 falls. Five exclusive answers weigh ¼ each, so "none of the five" weighs 1 − 5/2 + 5/4 = −¼ [finite]. Henson gets S ≤ 2.883 from two copies [published].
- Many copies, no perfect pair: open. My proof doesn't carry over, because the zero space then contains 1 − (a₀b₀+a₀b₁)/√2, whose entries don't add up to 0.

*Nearly dark pairs help approximately* [proof, exact check]: with t pairs of darkness ratio q = (weight together)/(2·weight 1 + 2·weight 2 − weight together), S² ≤ 8(1 + qᵗM), M = sum of the weights of the events T ≠ 0 and T′ ≠ 0. M isn't fixed by observed numbers, so measured, nearly dark pairs give no number for S until M is bounded.

*Relation to published work.* Boës and Navascués: for every n some functional passes n copies and fails n+1; one quantum partner, made to measure for D, suffices. Not found in LIT's extracts: the exact S for given n and m, and that a partner defined by three weights is enough. I made no wider search for it.
*Which partner?* **An interference experiment on one body is such a partner.** Three weights suffice: w₁, w₂, not both 0, and together 0; an imaginary part cancels [Lean `limit_any`, **FX**]. For a *given* failing D, one copy and finitely many dark pairs suffice; for all D at once, take two copies. Nothing else about the partner need be quantum; a classical wave also has such mean intensities. One copy and one body with up to six ways also suffice, but then its D must be a product of chosen amplitudes uⱼuₖ: the amplitude rule put in by hand.

## 2. From one negative entry to strong positivity
[Lean `Closure.strong`, level 1, no published theorem used.] *Hypotheses:* a class of Hermitian functionals on finite sets; any two members, equal ones included, may be put side by side by the product rule and the result is again in the class; no event of any member has negative weight; one member has exclusive events A, A′ with Re D(A,A′) < 0. (My `Closure.strong` also asks |D(A,A′)|² ≤ weight(A)·weight(A′); **FX** removed this in `ClosureFull.strong`: if the imaginary part is too large, two copies of the witness serve.) *Conclusion:* every member is strongly positive, complex combinations included. *Idea:* many dark pairs turn allowed numbers into all their differences: {0,1}, then −1…1, −2…2, and so on, then fractions, then all real numbers; two copies give the complex case. *Hypotheses can be met together:* the class of all strongly positive functionals [published].

## 3. The ten steps of the conditional route

| Step | Verdict | What physical thing is missing |
|---|---|---|
| 1 one common D | **not given**; assumed in all four papers | why an answer is "the same event" whichever partner question is asked, and why a₀ and a₁ have a joint D at all |
| 2 product rule | supplied; for S ≤ 2√2 (i) to (iii) of section 1 suffice | (i) is countable independence; (ii) concerns an uncountable number |
| 3 closure | not needed for the limit: three systems suffice. Needed for full strong positivity | the right to call E an event |
| 4 witness in the class | inside a joint D with S > 2 a *negative entry* comes free [published, Boës–Navascués III]. So with unlimited composition no foreign body is needed: closed class, no negative event, joint functional in it ⇒ S ≤ 2√2 [Lean `no_partner`, **FX**; known consequence of published theorems]. The limit from *two* copies does need a perfectly dark pair of another body, with its three weights in one D | weights with a way blocked are another context. "Way 1 alone" must be counted without changing the apparatus |
| 5 Bell functional in the class | follows only from 1 | as 1 |
| 6 strong positivity | [Lean], given 1 to 5 and unlimited composition | – |
| 7 context conditions | four contexts: answers of one context don't interfere | records make this plausible; also the imaginary part must vanish |
| 8 S ≤ 2√2 | [published]; from two copies [Lean] | – |
| 9 more than 2 | **not explained.** D = diagonal (S ≤ 2) meets every demand | a source of negative entries between *answers to excluded questions* |
| 10 the rest | open from here; see section 4 | – |

**Witness and Bell functional in one algebra?** By composition yes: the witness is a different body, and E lives on the product. This moves the difficulty, it doesn't remove it: the three weights of the dark pair must still belong to one D, and E still joins all four answers.

**Unlimited or available?** [proof] For fixed settings the functional is diagonal. Beside any strongly positive functional of helper bodies it gives a strongly positive one, also if later settings depend on recorded earlier answers. So no series of countable events **with each pair used once** rules out S = 4. (Plans change which D is allowed; the negative event they bring out is uncountable too.) **"Counts are never negative" imposes nothing; "uncountable events are never negative" imposes 2√2.** 

**A marker makes E a count, if it is quantum** [proof and example, **FX**]. Let the series a₀, a₁, b₀, b₁ write itself into a marker that nobody copies. Then ask the marker "are you evenly spread over the histories in E?". The chance is weight(E)/|E|, whether or not E and not-E interfere. With weights z on the histories the same test gives D(z,z)/|z|², and S ≤ 2√2 follows from one pair, without copies or dark pair. The price: the marker itself obeys the sum over ways. So the open physical question is why the chance of this test should be proportional to the double sum of D.

## 4. One representation for all series of sharp questions (F4 and the supplement)
**Series of sharp questions** [Lean `Words.adjoint`, `idem`, `orth`, `commute`; level 1]. Let one D cover series of sharp questions of any length, repeats included, with
(a) a question whose answers are added up again counts as not asked. Unread answers add as amplitudes: the sum over ways is put in here;
(b) two answers to one and the same *last* question never interfere, whatever came before on either branch. Only the case of equal pasts is countable;
(c) the order of the last two questions on opposite sides doesn't matter.
Then every answer acts as a projection and the two sides commute. (a) and (b) together *are* the projection rule: the theorem translates it, it doesn't derive it. With strong positivity (from section 2, or assumed) D is an inner product, so **the table is one of commuting quantum measurements; if the space is finite-dimensional, an ordinary quantum table** [proof; commuting to product form published]. Every quantum model with sharp questions obeys (a) to (c) [proof]. Turns, contacts and half steps aren't covered and must be added separately: an act with one sure answer does nothing under (a) [Lean `one_answer`, **FX**], and blunt readings violate (a). The demands weren't applied to the acts U_xy. In this representation the phases are common, unique up to one change of basis of the whole space. What remains for states and instruments isn't covered. *This is the known hierarchy of Navascués, Pironio and Acín [memory] in the language of histories, not a new characterization.*

| Demand | What it leaves |
|---|---|
| silence | S up to 4 |
| joint D, two copies, one dark pair | S ≤ 2√2; other inequalities not tested |
| joint D, strongly positive | between almost quantum and Q¹ [published] |
| the same, with plans that decide as they go | exactly almost quantum [published] |
| strongly positive D for all series of sharp questions with repeats, (a) to (c) | quantum tables (commuting sense) |
| complete theory | not reached |

So **sharp questions repeated without limit, not more copies, close the gap above almost quantum**, at the price of (a) and (b). More copies can't: strong positivity is kept under composition [published], almost quantum too [memory].

**When are "one family U_xy" and "no signal for superposed preparations" unavoidable?**
- *Repeats.* If a configuration, the device's own acts, and a repeat are allowed, preparations arise that no list of configurations describes. The S = 4 control is silent from all four configurations. **Start at 00, apply U₀₀, don't read, then U_x1: the right answer is x for certain** [finite]. Two uses of its own parts suffice. Likewise a late change of x from 0 to 1 at y = 1 is the act 1⊗X: it turns the *other* side's bit.
- *Repeats alone don't always suffice* [proof]. No signal after every available series gives ⟨Ψ|X|Ψ⟩ = 0 for reached preparations Ψ only, X being the change of the far side's question. X vanishes on their span if the projectors |Ψ⟩⟨Ψ| of reached preparations span all operators there.
- *The composition that forces this:* **an uncopied two-way body decides which of two series is done, with quarter-turn phases, and is recombined.** Then superposed preparations are available, and silence for them gives commuting questions and S ≤ 2√2 (the theorem is D2's). The same steered body makes demand (b) countable. This is the switch of the last round.
- This uses one linear representation for all series, which I don't derive. Doukas' example [source] shows that separate representations don't give a common one.

**Weakest demand found that excludes each counter-world** (weakest among those tried):

| Counter-world | Falls with |
|---|---|
| S = 4 control of the supplement | silence after one unread repeat of its own act, or after one late change |
| S = 4 as a mere table with a joint D | two copies, one dark pair, events E and E′; or, with plans, two copies alone |
| a world whose law supplies no joint D (every silent table *has* a weakly positive one [published]) | not by any positivity; only by demanding that the law supplies a joint D |
| own contents | not by composition: they have a diagonal joint D. Only S > 2 excludes them |

## 5. Required items
- *Outside:* an analyst can compute E. *Inside:* inhabitants count single contexts, the interference of one body, the uncopied test and repeats. *Connection:* open (step 1).
- *Three origins* of the limit: enforced by the law unresolved; out of reach inapplicable; made by the contact unresolved.
- *Both halves:* impossible are joint answers to a₀, a₁. Possible must stay: an uncopied repeat and a steered choice of series.
- *Bell:* a joint D with S > 2 gives up a non-negative joint distribution. Settings are free, all runs counted, one answer per run; silence follows from the context conditions.
- *Silence* was tested for one-shot use and for series of up to one act before the last, not against full inhabitants.
- *Supplied by hand:* the joint D, the product rule, the dark pair, the events.

## What to attack first
1. E is uncountable without a quantum marker. Is there a physical reason to demand that its weight isn't negative?
2. Condition (ii) and the cancellation between E and E′ without the full product rule (paper; FX confirmed it exactly on 50 random cases).
3. The two paper proofs in section 1, and their scope: finitely many copies with plans are open.
4. Demand (b): it compares different pasts and may hide the quantum rule.
5. Novelty of the table in section 1: only four papers were compared.

## Changes after criticism
*FX's report, first half. All "must change" points on F2 were accepted; none needed a counter-argument.*
- "Nothing less is enough" now holds only for the four fixed contexts; FX's results with plans were added (S ≤ 3 exactly for one copy and one dark pair; S = 4 falls with two copies).
- A joint D supplies a negative entry, not a dark pair. `no_partner` added.
- Section 4 speaks of sharp questions, no longer of acts; (a) and (b) are named as the projection rule.
- S = 4 passes countable events only if each pair is used once. The control signals after an *unread* repeat.
- Stronger Lean results taken over from FX: `limit_any`, `ClosureFull.strong`, `no_partner`. I read these statements and FX's log; I didn't recompile them. My `check.sh` covers only my own files.
- The quantum marker makes E countable; my condition that E and not-E don't interfere was unnecessary for that.
