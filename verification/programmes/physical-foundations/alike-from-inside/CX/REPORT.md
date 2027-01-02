# CX: criticism of C2 and C1

**Verdict.** Nothing computed fell: every number and every Lean file I rebuilt came out the same. What falls are sentences. C2's theorem is right, known and nearly empty; its slogan "likeness isn't one of the conditions" contradicts its own third condition. C1's sign theorem is sound and the sign isn't fed in, but its place for the sign ("beside a third body") is wrong: it is the closed triangle. C1's P3 and C2's "nothing beyond single answers" are the same condition.
Tags as in the common brief. All programs here are my own; `check.sh` also rebuilds their Lean files. *Disclosure:* while searching for a citation I saw a few lines of the literature report before this was written (that theorem 1 is known since Holevo 1982). I read no further.

## Target 1: C2
### Must change
**1. Answer 1, 4 and "An explanation must come from a restriction of the law".** Two of C2's three conditions *are* statements about likeness. "No act sees more than single answers" says: alike in single answers means alike in everything (`Closed`, τ = table). "Gentle" says: an unused comparison leads to an alike spread (`hidden_iff`). What selects nothing is only that likeness is *kept* by T's own acts. → *"That likeness is kept by acts, answers, mixing and helpers selects nothing, because every theory of chances has this for its own list of acts. What does select is which differences are alike, and which acts keep them so. Two of the three conditions are of this kind."*

**2. A demand on likeness that leaves quantum theory and removes rivals exists.** C2 found none in its list. Mine, *condition P*: **whenever two spreads of a body look alike, they are two ways of sorting one and the same linked couple, by what a partner of the same kind is asked.** So likeness is never brute: behind it stands an unread partner.
- Quantum theory has it, and so has an ordinary bit [proof: the parts of a spread ρ are √ρ·E·√ρ, one for each yes/no question E].
- The square body doesn't, whatever the link [finite + proof]. P makes the parts of a spread a one-to-one linear image of the partner's questions. These have 6 corners, the parts of an uneven spread 8 or 10. The fair spread (6) passes, so a test on fair bodies misses it.
- The octahedral body (reciprocal matter, ledger) fails too: 10 against 12 or 26, for mixtures in any proportion.
- Balls pass in every dimension, so P doesn't select quantum theory. P is known as steering by a like partner (Barnum, Gaebler and Wilce [memory]). It is supplied here; whether any law has it for a reason is open.

**3. Lean doesn't cover quantum theory as claimed.** Chances in `Own` are rational. At 45° and at S = 2√2 they aren't. `no_selection` is also weaker than its sentence: an act that looks at the whole spread at once meets its three clauses too [Lean `clauses_too_weak`]. Both are repaired in `Own2.lean`: chances in any kind of number, real ones included, a law acting on the contents one by one, contents of any kind, which may split [Lean `counts_are_T`, `complete`, `no_selection`]. → cite `Own2` for these sentences.

**4. "Genuine likeness" in T's own world.** In the Lean world *all* states are contents, also mixed ones. Then one ordinary bit already has different alike spreads: {fair} and {½·0, ½·1} [Lean `bit_has_it`]. The paragraph "Genuine?" takes only pure preparations as contents; that is another world, in which contents must split after an act. → *"For this paragraph the contents are the pure preparations (`Own2`). In the larger world of `Own` even bits have alike spreads, so genuine likeness isn't a property of T but of T and the chosen contents."*

**5. "Likeness and consistency: 15 of 16 rivals, all but ordinary bits"** contradicts C2's own section 2 and the protocol's amendment. Column L asks for "no simplex", not for likeness. Reciprocal matter has no simplex and no alike spreads (4 counts for 4 contents). Also, "fresh links" *is* the Even world (last round, C1), so there are 15 rivals. → *"13 of 15; ordinary bits and reciprocal matter have no genuine likeness"*, and in Answer 2: *"if every spread of contents can be prepared"*.

**6. Table entries.**
| Entry | Given | Should be | Why |
|---|---|---|---|
| world Z, ball | y | **n** | its own contacts make a carrier sure in X and Z: four carriers, three contacts and a turn, from all 256 unknown starts [finite] |
| world O, turning | n | **?** | it has no single questions; an undefined entry mustn't exclude |
| real quantum theory, gentle with sum rule | y | **?** | it contains column C, which is "?" |
| world T, S ≤ 2√2 | y | **?** | proved only for one body on one side |
| real theory / other balls, turning | n / y | one rule for both | a disc turns freely too |

With these entries **no set excludes all rivals**, because only "turning" removed world O. Without world O, {turning, gentle, nothing beyond} is again the only smallest set.

**7. "The only smallest set" is fragile** [finite, all single changes]. It rests on three places: only turning removes the ledger, only "gentle" removes world T, only "nothing beyond" removes quantum labels and the hidden partner. Any further "n" for world T gives a second smallest set. So does a further *column*: with P, {gentle, odd, nothing beyond, P} also excludes everybody (world O left out). → *"On this list and among these nine conditions it is the only smallest set. Another condition changes that."*

**8. "Consistent under every composition excludes none"** is true by construction: each rival was written as a consistent world, and column K asks only for its own acts. It is no finding. The strong reading, "whatever is consistent alone is allowed beside everything", would exclude quantum theory itself (reversing Y of one body). → *"Each rival is consistent with its own list of acts, since it was built so. Nothing is said here about joining one world to another or adding acts."*

**9. "Two couples and one run of XX and ZZ" is too weak a statement.** One couple is enough in the square world: compare the near body with *one* ordinary helper that is sure in X and Z. XX and ZZ then agree exactly if the far question was X [finite]. So C2's added comparison destroys the very likeness of {x = z} and {x ≠ z} that hides the link. In general: helpers sure in both letters + fitting comparisons + sum rule + silence give S ≤ 2, since both near answers are readable in one run [proof]. The limit 2√2 belongs to worlds without such helpers.

### Should change
10. *"Every difference in contents can be read → a simplex"* is false for single contents: the square world's four are all told apart. → "every difference between *spreads* can be read, and every spread can be prepared".
11. *"Moves half of the spread, unseen"*: from balanced starts only. From a sharp (0,0) the unused reading of X is seen.
12. *Hidden partner.* The world is sound (below), but it needs a wiping rule by which **an undone contact isn't nothing**: J's answer is sure; a contact with a third body and its reverse, and it is ½ [numerical]. "A contact and its reverse do nothing" holds in quantum theory and removes this world. So "I found nothing weaker that works" should add: *"this example falls to that; quantum labels don't."*
13. Section 5: testing basic contacts is a finite list of *acts*, but each must be tested on *all* preparations, with any number of linked bystanders. Say so.
14. `telephone` is an identity of six bits. That S = 4 and the sum rule give its two premises is [proof], not [Lean].
15. `kept_beside`: its premise `cons` is the conclusion for single contents; Lean adds only the mixing. → "kept beside helpers, if T says so for each state".
16. Name the source: one-body form Holevo 1982; quantum case Beltrametti and Bugajski [memory].

### Confirmed
Square world: 3 counts, one unseen difference (1,−1,−1,1), no two single contents alike, so genuine. Link: S = 4 in both orders, 49 preparations, 196 unused far acts in both directions, none noticed; only the first far Z really moves the near spread. Departures e give messages e. **Hidden partner beside third bodies:** no chance is negative [proof: what remains after wiping is the ordinary part, which stays positive, and J's answer leaves a product; numerical: 1,647 uses of J on 3 and 4 bodies]; the bound 2ⁿ holds; J separates four preparations with two tables. `share`, `departure`, `robust`, `Closed`: words and Lean agree.

*Do the assumptions contain the conclusion?* Theorem 1: yes, openly; T is the law. Dropping "respects mixing" ends the theorem, dropping anything else changes nothing. Its honest use is as a warning.

## Target 2: C1 (your six points)
**(1) `odd_from_alike` is sound; the sign isn't fed in.**
- *Is P3 no more than local tomography?* It is less. Lean uses it for three listed acts only: full comparison, reading of ZZ, turn. Local tomography implies it. It equals C2's "nothing beyond single answers", and the report should say so.
- *Thinned links* add nothing: 1 part of **any** table with 62 parts fair bodies is an even mixture of 63 settled unlinked ones, for links of both signs alike [proof, numerical]. So dilution follows from "each letter can be made sure, and mixtures are allowed". The fair pairs carry no sign.
- *Jointly satisfiable:* yes, quantum theory with its mixtures [proof: all rules are linear, and last round's 16 quantum preparations obey them in Lean].
- *Where the content sits:* in the rules for unlinked bodies, above all a gentle comparison and a turn for the same bodies. In Lean `Ind` is any property whatever; with "every preparation" the theorem is `triangle_odd`. What remains is the standard fact that an act seeing only tables is fixed by independent bodies. → **Must change**, Answer 1: "only the last one carries quantum content". Ordinary bits and the even world obey P3. → *"only the last one goes beyond what every consistent theory has; classical bits obey it too"*. Answer 2 should name two more premises: acts respect mixing, each letter can be made sure.

**(2) The two-faced contact is the quantum gate in words.** Within quantum theory the two faces leave exactly one contact, the controlled-NOT [proof: for a helper settled in X the contact must be "nothing" or "half turn about Z"; the first face fixes the remaining phase]. Two heaps show that the words also have an ordinary model, so the gate alone brings no quantum content; *together with free turning* it does. Say this in the answer.
- *Hidden strength:* `law1` and `law2` are asked for **every** helper sure in Z, also one just used and otherwise still linked. In `both_parts` the second contact meets such a helper. "One body and one settled helper, nothing about links" hides this.
- *Weaker forms that do:* for the sum rule the first face alone, as the report says. For gentleness not "nothing or a half turn", only: *for each value of the helper's other letter, the two kicks together change no count of the product* [proof, read off `gentle_to_fitting`].

**(3) The paper chain holds, with one understatement.** Full comparison = three helper comparisons, fresh helper each.
- *Sum rule* for the first letter is `sum_rule`; for the second and third, `gentle_to_fitting` for the earlier ones, then `sum_rule`.
- *Gentle to the pair*: the same for XX and YY; ZZ by `both_parts`.
- *Gentle beside others*: `gentle_part` with `alone_to_beside`.
- *Repeatable*: sort by the note; XX and YY keep the ZZ count; the third helper shows it.
- *Third answer and notes*: sort by them first, which P1 allows. *Silent* and *turn beside others*: P1.

I found no missing step. **Must change:** "one contact law" is **three** laws, for X, Y and Z, each with its half turn reversing *both* other letters, or one law and turns that carry Z into X and Y. `Three.lean` has only the turn about Z, which doesn't. Lean covers one pair and two letters; the rest is [proof].

**(4) Two heaps: confirmed** [finite, 3 bodies]. Every rule holds for each of the 512 contents, in all six orders of the full comparison, quarter turn included. Since it holds for each content, it holds for every spread and every sequence. Only the product fails, and both signs occur with X sure.

**(5) "Zero total motivates an opposite pair": right as a motive, no explanation of the sign.** It needs (i) answers that are signs of one conserved, additive quantity, (ii) the same size along each letter, (iii) a source with exactly zero in all three letters, (iv) the constant product. By `even_of_agreeing_pair` an agreeing pair gives the even sign, so choosing the pair *is* choosing the sign. Zero total does exclude the agreeing pair if (i) to (iii) hold; that is the whole physical content. Two heaps contain exactly opposite pairs and have no sign. → keep "a reason would be", add (i) to (iii).

**(6) "Careful links breaks P1": confirmed with my own single question.** ZZ of bodies 1 and 2 is 1 if body 1 is asked before the comparison of 2 and 3, and 0 if after [finite]. No single count changes (Z₂ is 0 both times), so it isn't a message; it is an order seen in joined notes. *Does it correct last round?* The statement "careful links obeys the other seven rules" stands. The *reading* "gentle beside others is the decisive demand" falls: with P1 it follows from gentleness to the pair's own Z answers. → *"interpretation corrected, theorem untouched"*.

**Further, must change: "Exactly where the even sign breaks".** The −1/4 isn't due to a third body. After ZZ₁₂ and ZZ₂₃ with the even rule, full comparisons of 12 and of 23 beside the third answer have least chance 0. So has 13 if read with the *odd* sign. Only 13 read with the *even* sign gives −1/4 [numerical]. Reason: 12 and 23 even is quantum theory with Y of body 2 renamed. → *"Any pairs without a closed loop can be even by renaming. The sign is the demand that three comparisons round a triangle are all allowed; an act allowed on a pair doesn't by itself fail beside a third body."* The comparison with partial transposition then goes.

## Attack me first
1. P's corner count supposes mixtures in any proportion, and a partner asked at most all yes/no questions of its own kind.
2. World Z's ball entry uses the contact rule as stated in the earlier round.
3. Positivity of the hidden partner supposes that J's answer leaves the couple as a product with the rest; C2 doesn't say so.
4. "I found no missing step" in (3) is a reading, not a Lean proof.

Files: `own1.py` (square world, link, one couple, world Z), `own2.py` (condition P, table), `own3.py` (hidden partner, triangle, two heaps, dilution), `careful_order.py`, `Own2.lean`, `check.sh`, `check.log`. CPU 35 of 320 s.
