# AX on A2: three knots, attacked

*Opponent and author are instances of one AI system. Words as in A2's report. Programs: `attack.py` (parts A–G), `Gradual.lean`, `check.sh`, log `check.log`.*

**Verdict.** All 18 Lean theorems compile and all numbers come back. The mathematics is right; five sentences say more than it does. Knot 1 isn't a knot between "cancelling in every run" and "free turning": I have a world with both. Theorem 3 is false with its assumptions as worded, right with those in Lean. With the changes below I'd accept the report.

## Must change
**1. High. Cancelling in every run and free turning do live together** [finite, A].
*World:* a body is an arrow; its carried answers are the signs of the three components; all turns are allowed. Reading XX shows the product, and one shared coin in the device decides whether *both* bodies get a half turn about X. XX, YY and ZZ then keep their value in every run (a half turn just reverses two signs; 48 × 48 contents counted). Y₁ is reversed in half of the runs, so singles exclude each other. The true quarter turn exists, linked bodies obey the sum rule. Only the constant product is missing. The contact is written by hand; I claim no mechanism for it.
`half_kick` isn't contradicted. This kick has halves, but a quarter turn of both bodies changes YY (1152 of 2304 runs). So the cause isn't "a kick can be halved" but "the half is harmless too".
*The mechanical sentence fails at one fixed strength* (B): read q₁ − q₂, label p by a square wave, kick by half its period. YY is kept in every run, Y₁ always reversed. "Either never kicks the label, or changes YY in some runs" holds for a range of strengths only.
> *Answer 2:* "Of the losses studied, only one comes from the reduction itself: a contact that leaves YY alone **at every strength from zero up** can't change a yes/no answer. With real-number answers it can. Contacts that work at counted strengths only, such as a half turn of both bodies, escape."
> *Section 4, row 1:* "harmless at every strength ↔ single answer disturbed", without "free turning". *Threshold* drops "constant product; cancelling only for contacts of continuous strength".

**2. High. Knot 3: hypotheses missing in the text** [finite, E]. (a) excludes only influence *from* 1 and 3 *on* the partners. In Lean `c`, `t`, `p`, `q` depend on nothing but ω and their own question. Two worlds obey (a) and (b) as worded, with the odd sign, and pass all six tests: in one, what the *comparison* shows depends on the questions put to 2 and 4 (it is silent: four equally likely patterns); in the other, the answer of 4 depends on the question put to 2.
> "(a) **No influence in any direction between three places:** what 2 would answer, what 4 would answer and what the contact on 1 and 3 shows don't depend on questions or acts chosen at the other places. Questions and turn are chosen freely; every run counts."
> *Section 6:* "A mechanism must let **some influence pass between these three places, in whichever direction**, or drop a named rule."

**3. Medium to high. "Partners" as defined don't exist in quantum theory and beg the question of the sign.** Agreement in X, Y *and* Z means XX + YY + ZZ = 3; quantum theory reaches 1 (F). And a full comparison of such a pair shows +,+,+: the even sign already. A2's own control uses a pair with Y opposite, renamed.
> "*Partners*: two bodies whose answers to X, to Y and to Z are each tied with certainty, always equal **or always opposite**. Renaming the partner's answer turns 'opposite' into 'equal'." Add to `odd_partners`: both pairs are alike, so they are renamed alike.

**4. Medium. Answer 3 is right for the turn, half right for the sign.** *Turn:* q → p → −q keeps αq + βp only if α = β = 0, and last round's glossary says "Z stays". The correction is fair. *Sign:* two like bodies with carried answers can have the constant sum k exactly if k is twice some answer (D). Real numbers and Z₃ allow every k, and moving the zero removes it. So mechanics doesn't *lack* the odd sign: it knows no difference, and the ban appears with answers that have no half. Last round's "needs two-valued answers" keeps a true core here.
> "The true quarter turn isn't lost in the reduction: linear mechanics never had it. The ban on the odd sign does come with yes/no answers: a constant must be the sum of two like shares, and −1 has no half. With real numbers every constant can be shared and renamed away."

**5. Medium. Answer 1 is easily misread.** It adds up different worlds (protocol, rule 3), while theorem 3 *is* a general obstruction for own contents. That there are just three knots isn't proved.
> "No single rule is excluded by yes-or-no answers as such. **The whole list is excluded** in every world with own contents. We found three knots; there may be more."

## Should change
**6. Medium. What makes the six tests certain.** Rebuilt, each follows from tied partners, turning half of a pair, the sum rule beside both partners' answers, *and* XX having the same average inside a full comparison as alone. The last item is missing: "gentleness not assumed" holds for the theorem, not for "the rules make all six zero". Quantum theory passes all six (F, own matrices). A strength worth adding: partners needn't be perfect, since failures are counted; an average failure below 1/6 already excludes own contents.
**7. Low to medium.** Straight and turned comparison need the *same* sign. If a turned body counts as another kind, with opposite sign, nothing fails (E). Replace "of either sign" by "with the same sign both times, whichever it is".
**8. Low to medium.** Theorem 2 can't tell a wrong comparison from a failed turn: write "wrong, kicked, **or the turn itself failed**". Otherwise clean: no hidden cancelling, faithful reading or independence; only the "½" needs like independent bodies.
**9. Low.** For three answers halves aren't enough: contents a/2ᵏ carry a three-valued label that adds up and isn't constant (C). Write "divided into equal parts". And whole-number answers are endless but obstructed too: the contrast is separate against continuous answers.
**10. Novelty** [memory]. Knot 3 is nothing stronger than known: two lines of the Peres–Mermin square, {XX, YY, ZZ} and {XY, YX, ZZ}, with singles made definite by far partners (Einstein–Podolsky–Rosen; Cabello 2001). "Failures ≥ 1" is the known 4 against 6 for six averages. "Carried or made locally is the same for tied pairs" is the first step of Bell's argument. Possibly ours is the use: repeatable comparisons themselves make the partners.

## A better first theorem
**`gradual`** [Lean, standard axioms]. The contents of two bodies change together by a continuous family T(P) of maps, each continuous with continuous inverse, T(0) being no change. Each change may depend on *both* contents; places and momenta may all move; device contents can be counted with body 2. Answers are of any separate kind; comparison and partner's answer fix one's own. **If the comparison is left alone at every strength P, no single answer changes,** for contents not exactly on a border between answers. *Reason:* such a contact can't carry an inner point onto a border, where the comparison would jump nearby.
This covers what `half_kick` leaves out (q moving during contact, A2's open point 2; kicks depending on the partner) and needs no halves. Escapes: comparisons restored only at the end or at counted strengths (finding 1), jumps, answers not carried. "Harmless at every strength" is a demand on the contact, not a law; nothing says an inhabitant can set the strength.

## Direct answers
- *Doing it twice* is legitimate if the half-strength contact exists and is harmless too. Mechanics gives the first for impulsive readings of F(q₁,q₂), never the second by itself.
- *Counterworlds* rebuilt with own code (G): reciprocal bits, arrows (300 random pairs), marked bodies (36 pairs, wrong share exactly ½) do what is claimed.
- *Unchanged:* `carried_chance`, `own_opposite`, `even_reversals`, the mirrored turn on half-integer steps, and "disturbance confined to the touched bodies is the root".

**Against myself.** My arrow world supplies coin and half turn. If every mechanical *reading* of XX needs a continuous range of strengths, all harmless, `gradual` makes knot 1 a real exclusion for mechanics. That question is open.

---
# Part 2: AX on A1 (from endless contents to yes or no; stage 2: who gets the remainder)

*Programs: `attack1.py` (A–G), `attack2.py` (A–C). A1's two Lean files compile; its stage 2 program gives the same numbers again.*

**Verdict.** The ideal map does what the tables say, and ½ is right. But "first rule lost" describes this one map, not the reduction. In A1's own equations other rules go earlier, and the protection of single questions falls to an ordinary contact between two bodies. In stage 2 the exact count is right; the odd sign is chosen, not forced.

## Must change (A1)
**11. High. Exclusion falls without any device** [numerical, attack1 F1; reason exact]. Pull body 1 towards X without reading: it stands at ±X, its leaning still points to the old Z pole. A helper body, prepared along +Y, then precesses in its field: H = g·x₁·z₂, fixed known g, quarter turn. The helper copies X₁. The kick on body 1 is g·z₂ ≈ 0, since the helper lies level. Z₁ then still has its old value in all 20,000 runs; exclusion demands ½. So inhabitants can make a "known P" out of a body. B1's conditional contact isn't an extra: in H = gP·z₁z₂ the pointer gains a product of two contents. And P is conserved, so whoever reads it later can undo the twist.
> *Table, both stages:* "exclusive singles: only if every pull comes with an unknown kick that is never read later, **and bodies don't act on each other otherwise**. Both bans are supplied. One pull without reading and one precession between two bodies give X and Z of one body together."

**12. High. Repeating a comparison ends the link, without noise** [proof; attack1 D]. With strong friction z/√(1−z²) grows by eᵀ per contact and the leaning shrinks by e⁻ᵀ. An answer forms only if ε·eᵀ ≫ 1 (ε: first leaning). After ZZ twice, the next X contact of the same length reaches only |x| ≈ e⁻ᵀ/ε ≪ 1: no yes or no (median 0.0014 for T = 11, ε = 0.01; after one ZZ 0.9999). This holds for every fixed contact time.
> "**In the equations with a fixed contact time, two equal comparisons in a row already end the link.** The ideal map hides this: it lets an infinitesimal leaning survive any number of contacts."

**13. Medium to high. "Pull, then read" is supplied and not listed** [numerical, attack1 E]. If both act together, the twists of the two bodies differ by gP·ln(u₁/u₂), since the tops start from different leanings u. XX after the *first* ZZ is then 0.66 (T = 11) or 0.84 (T = 20), not 1. Add to "Supplied", and to the answer: "if the pull is over before the reading starts".

**14. Medium to high. "First rule lost".** *Earlier failure in the ideal map?* None for two bodies: all 480 plans of one and two contacts agree with the table; 64 of 6,750 plans of three contacts fail, all with turned comparisons [sample]. XXX needs five contacts, if final answers count as they do for two bodies. So the headline example isn't the first. *Is the order meaningful?* Only a little. Bodies out of line by g lose XX in proportion to g already at the *first* contact: 1 − 2g/180° (5°: 0.944). With counted half turns (finding 1) gentleness is *never* lost; the constant product goes at the first full comparison.
> "**In the ideal map, for exactly aligned bodies and quarter turns only,** gentleness fails first, when a linked body is compared again: two bodies, ZZ, XZ, then YY. Another mechanism drops another rule first. What is general is the knot, not the order."

**15. High (stage 2). Exchange doesn't force the odd sign** [proof; attack2 A]. `like_weights` says: if w·k + w·k′ = 0, then k′ = −k. True, but the sign sits in *what* is exchanged.
- Twist round each body's *own* pole: odd in every run. My derivation: yᵢ = −zᵢxᵢ·sign(sin φᵢ), so the product of the three comparisons is the sign of sin φ₁ · sin φ₂.
- A turn about a *fixed* axis is what the symmetry of space conserves and what ordinary gears pass on. Then the product is −x₁x₂: odd in half of the runs, no constant sign. A1 says this at the end of the paragraph, but it undoes "an ordinary reason".
- The contact must also *read* z₁z₂, and that reading recoils with *equal* twists. If both are there and unknown, XX of a fresh pair falls from 1 to **0**. So the odd sign needs a reading without recoil, which is just what finding 11 uses against exclusion.
>"If a contact exchanges twist counted round each body's own pole **and its reading has no recoil of its own**, the sign is odd. Both are put in. Ordinary recoil gives the even sign, exchange about a fixed axis gives none."

*Three bodies:* consistent. Every pair is odd, the triangle product is −1, and no settled answers do this; the joint does, because asking one body changes another.

**16. Medium to high (stage 2). "Half is enough" isn't the condition for A1's own law** [proof; attack2 B]. Own derivation: body 3 misses its exact place by (1−λ₃)d₁ + (1−λ₂)d₂, each remainder d at most a quarter turn. So the two *lost* shares must add up to at most 1. In the joint law the share is smaller with one partner (x/(1+x)) than with two (2x/(1+2x)); x is joint over bath friction. At a share of ½ with two partners XXX is 0.96, not 1. Needed: x ≥ 1/√2, shares 0.586 and 0.414.
**The same joint can't be right for pairs.** S = 2/(1−λ₂) is correct for these settings (rebuilt; flat at 4 from λ₂ = ½). S ≤ 2√2 needs x ≤ 0.414, exact XXX needs x ≥ 0.707. No joint of this kind gives both.
> "Exact if the lost shares of the two steps add up to at most one; for the joint law: joint friction at least 0.71 of bath friction. Any such joint gives joined pairs S ≥ 3.41, more than quantum theory."

## Should change (A1)
**17. Medium. Section 3 and `gradual` are one statement.** "Bodies must sit on a lattice, free turning is gone" follows only for smooth comparisons with kicks of freely variable strength; the arrow world has no lattice, and its kicks are counted. World P's kicks are continuous, so ZZ can be harmless to XX only for contents lined up exactly, where both bodies cross the border together. The first ZZ uses this up: body 2 is spread, and a third body is no longer in line. *That* is why the second link fails.
> "A contact of freely variable strength either leaves the single answers alone or is gentle only for contents lined up exactly [Lean `gradual`]. Kicks in counted steps escape; then the constant product is lost [finite]."

**18. Medium. Silence under hand-over rests on the same ban as exclusion.** S = 4 (whole), 2√2 (scatter) and the three-body count, in all six orders, are right; here 2√2 *is* the inserted cosine. With listed contacts 40 far plans with a helper showed nothing [sample]. But a strong helper contact as in 11 magnifies the far leaning: near question at 0° or 60° gives "−" or "+" in every run (attack1 G).
> "Silence for all far plans isn't proved, **and fails as soon as one body can precess in another's leaning.**"

**19. Medium, partly in A1's favour. Is the joint ordinary?** It is a legitimate friction law (symmetric, never gives energy back). The partner's own friction is that of a tiny leaning l, so of size l². I ran pull and hand-over together: a joint of 0.01 of bath friction already passes on all but 1% for l = 0.01 (attack2 C). The equal frictions in A1's table are an unfavourable choice. Supplied remain: a joint that grips a vanishing leaning and its angle, knows each body's own pole, and covers the whole group. If the joint needs a time τ, a partner asked earlier than τ·ln 2 after the first spoils the count.

**20. Which rules does world J fail?** Against the accepted list (I haven't opened C1): *gentleness* (8 of 225 and 8 of 729 plans, confirmed), the *arrow rule*, and *exclusion and silence* without a supplied ban. So no world with all rules, as A1 says.

**21. Low to medium. The value ½.** Own derivation: each angle is a whole number of quarter turns plus a rest; the rests add to one or two quarter turns; both cases give signed sum 2√2·cos 45° = 2. A quarter turn of body 1 exchanges the four terms, so each is ½. The chain is E₍ₙ₋₁₎/(n−1)! with the zigzag numbers 1, 1, 2, 5, 16: 1, ½, ⅓, 5/24, 2/15.

**22. Low.** *Lock:* true and elementary, signs multiply along a chain, unless 1 and 3 are locked afresh. Not "topological"; write "the sign of a rigid relation". *Even sign:* more general than claimed: any reading F(z₁,z₂) that is unchanged when the bodies are exchanged, or both turned over, twists both equally [proof]. But (z₁+z₂)² reads the same and doesn't twist at all when the answers differ.

**23. Known relatives** [memory; to be looked up]. Aerts's joined vessels of water: one body of water, pipes, S = 4 while joined, 2 after; and his two spheres on a rod, 2√2. This is very near to "twist flows in closed pipes". Tessier, Caves and others: local lists plus n − 2 passed bits give the many-laboratory answers for axis questions. The limit 2 against 4 is Mermin's. I know no earlier version with a remainder of rounding.

## What stands
The ideal two-body table, ½ and its chain, "no own-contents mechanism does better on this sum", `chain_*`, the cosine wall for single bodies, the exact three-body count by influence, and `must_change`. **Next question:** can any law forbid the helper contact of finding 11 and keep turns and comparisons? Without that, neither exclusion nor silence has a cause here.
