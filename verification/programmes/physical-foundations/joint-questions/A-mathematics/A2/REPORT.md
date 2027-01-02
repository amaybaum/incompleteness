# A2: how much geometry three comparisons give

*Revised after an opponent (AX) had rebuilt the work. All corrections are entered; section 7 lists them. AX, C1, C2, DX and LX are AI participants.*

**Words.** (x, y, z): averages of X, Y, Z of one carrier, its *profile*. *Full agreement*: XX, YY and ZZ all say "agree" in one run. *Sum rule*, *odd*, *even*: as in the protocol. *Pattern*: the three answers of one comparison run. *Ball*: x² + y² + z² ≤ 1. *Octahedron*: |x| + |y| + |z| ≤ 1, the mixtures of the six certain states. *Sharp pair*: a pair whose three comparisons are certain. *Opposite* of a preparation: all three averages reversed. *Line*: three comparisons whose product has a constant sign. *Word*: one letter (none, X, Y, Z) per carrier. Lean: `Ball`, `Sign`, `Comp`, `Repair`. Programs: `words.py`, `tables.py`, `chain.py`.

## Answer
1. **Two equal independent copies, the sum rule and "never full agreement" put every profile in the ball** [Lean `ball`]. Local tomography isn't used. The argument and the odd sign are those of Czekaj, Horodecki and Tylec (2018); ours is a rediscovery.
2. **For product preparations, odd comparisons restrict the profiles to the ball and no further** [Lean `odd_iff_ball`]. So as a premise about products they carry exactly the ball's content. Whether the comparison can be made is a separate fact. About linked bodies it says more (section 2).
3. **In the ball, one certain question makes the other two fair coins** [Lean `exclusion`]. This exclusion needn't be supplied beside the comparisons.
4. **Either sign gives the ball if every preparation has an opposite** [Lean `either_sign_iff_ball`]. With every turn available, opposites come free, so the even sign gives the ball too [proof].
5. **What pairs miss is handedness.** Product tests and full comparisons also allow some pairs that are quantum with Y renamed on one carrier; sharply linked ones are excluded.

## 1. Containment
Proof: if the three never all agree, their sum in a run is at most 1. Its average is x² + y² + z².

| Removed or changed | What is left | Status |
|---|---|---|
| odd sign → only "no full agreement" | ball | Lean |
| full agreement with chance π | x² + y² + z² ≤ 1 + 2π, reached for every π | Lean `average_sharp` |
| even sign | no ball: (1,1,1) fits itself; so does (.9,.9,.9), where nothing is certain | Lean |
| even sign, quarter turns about all axes | no ball: the 24 turned versions of (1,6,8)/10, sum of squares 1.01, all fit one another | Lean |
| no sign | whole cube (ordinary carriers) | Lean `no_sign` |
| only XX and ZZ | whole square | Lean `two_only` |
| independence | only \|x\| + \|y\| + \|z\| ≤ 2; (⅔,⅔,⅔) fits with odd sign | Lean `dependent` |
| equal copies, only different ones | no ball: (1,1,0) fits (0,0,0). With mixing: ball | Lean |

*Errors* [Lean `robust`]: for two copies s and t, |s|² + |t|² ≤ 2(1 + 2π + δ) + η. δ is the total shortfall of the averages, η = |s − t|².
*Any number of bodies* [Lean `copies_any_number`]: compare two copies of an n-body preparation carrier by carrier, with the sum rule for words. Then the squares of all 4ⁿ word averages add up to at most 2ⁿ, the quantum purity bound.
*Scope:* the theorem speaks of the profile, not of the whole state. Further joint content is allowed.

## 2. Six statements kept apart

| Statement | What the comparisons do | What is missing |
|---|---|---|
| states in the ball | section 1 | nothing |
| every point preparable | six certain states, half-steps, mixing and sign reversals stay in the octahedron [Lean `octahedron_closed`] | quarter turns about two axes and any one further turn: then all turns as closely as wished [proof, known list of rotation groups] |
| questions of the ball | if the sphere is preparable, every affine question has the quantum form [Lean]. The octahedron also allows (1+x+y+z)/2 | sharp questions in every direction |
| turns | comparing after an act on half of a sharp pair excludes the mirror Y → −Y [Lean `acts_tested`] | that turns can be made |
| pairs | table W (Z averages ½, E XX = ½, E YY = −½, rest 0) passes all products, all turned comparisons and its own copy. It is ½\|00⟩ + ½(\|01⟩+\|10⟩)/√2 with Y renamed on one carrier [finite]. Beside the unmirrored quantum pair (2\|00⟩ − \|11⟩)/√5 a chance becomes −1/40 [Lean `W_beside_V`] | one handedness for all pairs. By a known theorem (Størmer 1963, Woronowicz 1976 [memory]) every pair table that passes all products is a mixture of quantum tables and mirrored ones |
| n bodies | the bound 2ⁿ | see the map: comparisons that use up the link aren't enough |

**Third body** [Lean `third_body`]. Compare carrier 1 with half 2 of a fair pair (2,3). If the sum rule holds against the answers of 3 and the cross terms vanish, body 3 gets the profile of 1, up to signs and the strength of the pair. No quarter turn and no new point arise.

**Joint reading.** The octahedron allows a table that reads X and Z of one carrier together [Lean]. A preparation with y = 0 and |x| + |z| > 1 suffices to exclude it [Lean `joint_reading`]. With y ≠ 0 it can fail: (.6, .5, .6) beside the six certain states still allows a joint reading [finite, AX].

## 3. Capacity and sign
**Capacity, repaired** [Lean `capacity_sign`, `capacity_ball`]. *One list of at most four patterns for all preparations; any two of the comparisons can show all four joint answers; then the product of the three is constant. With equal independent copies, opposites and the sum rule: ball.* Fairness isn't needed. AX also has the converse: such a list is a parity list and nothing else.
*My first version left out the middle condition and was false.* An ordinary one-bit carrier with X = Y = Z has opposites, four distinguishable pair preparations and the profile (1,1,1) [Lean `one_bit_escapes`].
**This isn't an explanatory gain.** The route names no ball and no sign, but given the other premises it is equivalent to them. It shifts the question to why a pair holds only two bits while single questions exclude each other. The number 4 also fixes the number of questions at three; eight patterns allow seven questions and a seven-dimensional ball [finite, AX and C1].

**Three carriers** [Lean `pair_signs`]. Assume: (i) the three-carrier words XX·, X·X, ·XX, ZZZ, YZY, ZYY can be asked in one run; (ii) **each line has one sign, the same for all preparations**, also beside the third carrier; (iii) there is one quarter turn on one carrier of couple 12; (iv) the line XX·, X·X, ·XX, in which each carrier's X occurs twice, has the product +1. Given (ii), this follows if some preparation makes X certain on all three carriers and the sum rule holds for it. Then **s₁₂·s₁₃·s₂₃ = −1**. Nothing need be alike. Renaming an answer doesn't change this product, so it is the physical sign. If the couples are alike, all three are odd. Otherwise one list of answers meets these four lines with (+, +, −) [Lean]; that a whole world does, by renaming one carrier's answer [proof].
- (iv) carries the result: with the sign r on that line, the product of the pair signs is −r [Lean, `same_letter_line` of the independent Lean audit LX].
- (ii) is a real premise about linked states. If some preparation gives the third carrier a certain answer, its line has the two-carrier sign [Lean, AX `spectator`].
- C1 gets the same product from averages and *gentle* readings, without (ii) for words [inequality: Lean; that gentle reading exceeds it: proof]. It needs the sum rule for every preparation, linked and sorted ones included.
- Without a quarter turn the even rule is consistent for three carriers [finite; Spekkens' toy theory]. So neither exclusion nor three carriers alone force odd.

## 4. R1 to R6

| | Verdict | Exactly |
|---|---|---|
| R1 exact questions | untouched | the octahedron world has comparisons, odd sign and half-steps, and fails it |
| R2 unlinked sharp cells | derived for local answers only, for profiles on the sphere | such a profile isn't a mixture of others [Lean `sphere_sharp`]. Also used: given any far answer, the rest is in an allowed state |
| R3 reversible records | untouched | comparing with a carrier of known Z records Z. That isn't reversibility |
| R4 strong links | **not derived** | a related fact holds under two further premises: the comparison repeats, and the sum rule also holds for the linked pair left behind. Then \|E XX\| + \|E ZZ\| = 2, against 1 for mixtures of products [Lean `products_weak`]. The comparison isn't a contact in the sense of Main |
| R5 three balanced questions | follows under further premises | X, Y, Z can each be made certain *both ways*, and single-cell states are fixed by their profile. Then the values are ½. "Three" is put in |
| R6 no undetected differences | untouched | not used |

No theorem shows that the result of Main §3.2 survives if any of R1–R6 is exchanged for comparisons. So the number of independent assumptions isn't shown to fall.

## 5. Two perspectives
*Outside:* nothing is assumed about hidden contents. *Inside:* averages and lists of patterns can be counted. Not shown: that an inhabitant can make the comparison, or can know that a fifth pattern never occurs for *any* preparation. *Supplied:* three questions, fitting comparisons, independent equal copies. *Better equipment:* an apparatus that ever shows full agreement ends the bound, or breaks the sum rule.

## 6. Dependency map
"Silent, sum rule" means: also beside the far answers. C1 and A1 are this round's reports; I haven't rebuilt their proofs.

| Consequence | Premise set | Status | Still missing |
|---|---|---|---|
| **S ≤ 2** | (a) each answer from own contents and own question, settings free, every run counts; or (b) both single answers exist in each run and their combined comparison can be read, with equal independent pairs, silent | (a) Bell [published; Lean for the rounded rule], (b) Lean, last round | nothing; it is the limit to be passed |
| **S ≤ 2√2** | (a) two equal independent pairs, XX and ZZ in one run, silent, sum rule; or (b) every state steered from afar has x² + z² ≤ 1, one pair | (a) Lean; close to Cabello 2014 and Andersson and others 2005. (b) Lean, C1 | why both comparisons are possible, or why the circle. **Independence** (not equality) can be replaced by 2g equally treated pairs with any dependence: S² ≤ 8 + 4/g, if the far question is drawn at random pair by pair and the comparison matches the joint averages of singly asked pairs [Lean, A1 `Dependent.lean`] |
| **two-setting quantum tables** | as (a), with strings of X or Z (even number of Z) on n copies, for every n | vectors: Lean, A1. Quantum: Tsirelson [published theorem] | two copies aren't enough: a table with S = 2.8 passes [Lean, A1]. Right-angled questions only. Averages only; single-answer biases not covered. More near questions: open |
| **ball contained** | (a) two equal independent copies, sum rule, no full agreement; or (b) the same copies, a constant sign of either kind, opposites, and the sum rule, also for a preparation beside its opposite; or (c) the same copies, at most four patterns, pairs of comparisons full, opposites, and the sum rule, also for a preparation beside its opposite; or (d) every turned question has a chance ≥ 0 | (a)–(c) Lean; (a) published 2018. (d) proof, C1 | a reason for any of them; each carries the ball's content |
| **ball filled** | contained, one sharp state, mixing, quarter turns about two axes and one further turn | proof, up to any accuracy | the quarter turns and the further turn; comparisons give half-turns only |
| **questions** | ball filled, answers affine in the profile: no others than quantum ones | Lean | that all of them can be asked |
| **turns** | for the exclusion of mirrors: sharp pairs compared after the act, constant sign, sum rule for the linked pair | Lean for acts along the axes | that turns exist at all; comparisons give half-turns only |
| **pairs** | (a) ball, all local questions, silent: averages between two places are quantum; (b) also full turned comparisons of the two halves: fair pairs exactly quantum; (c) like bodies, independent fresh ones; free turning of each body separately, also in a linked group; three two-valued questions whose full comparisons have a constant product, repeat, and obey the sum rule for every preparation, linked and sorted ones included, beside all far answers; *gentle* at every contact; sorted runs count as preparations, and acts on one body change nothing for others: the table of single answers is quantum | (a) Barnum and others 2010 [published theorem]; (b) proof, C1; (c) proof, C1, rebuilt by DX; if single answers fix the joint state, a corollary of de la Torre and others 2012 | in (a), (b): handedness, unfair pairs. In (c): why comparisons are gentle, why free turning, why two-valued. That the *whole* joint state is quantum needs local tomography |
| **many bodies** | (c) also beside other bodies, with a helper carrier: all tables of single answers are quantum. With gentle contacts available on any two bodies, exactly the quantum tables can be prepared | proof, C1 and DX; controlled flip from gentle readings: finite, DX (known: Beenakker and others 2004); the standard gate theorem [memory] | the same reasons as for pairs. Comparisons that use up the link are **not** enough: world T has the ball, all turns and isn't quantum (S ≤ 2√2 shown there when one side asks single questions of one carrier). It lacks unequally linked pairs. World W_t allows all quantum pairs and still isn't quantum [Lean induction and proof, C1 and CX] |
| **sign** | constant: four patterns, pairs full. Product of three pair signs −1: one quarter turn, **and either** one sign per three-body line in one run, **and agreement in X being transitive** (XX·, X·X, ·XX multiply to +1); **or** gentle readings, with a constant product for each couple and the sum rule for every preparation, linked and sorted ones included, beside all far answers. Odd for each pair: couples alike | first route Lean. Gentle route: inequality Lean; that gentle reading exceeds it: proof, finite, C1. Compare Dakić and Brukner 2011, Höhn 2017 | why a quarter turn exists; a mechanism. With the sum rule on independent preparations only, even + quarter turn + gentle is possible (world Labels, DX) |
| **half-step** | an act that swaps X and Z, signs left open, and keeps Y, can be done in two equal linear halves, states fixed by three averages: **then exactly one answer is turned over**. (The plain mirror has no such half.) | Lean, #2150 | everything physical: contents whose kicks cancel in *every* run exclude it if the questions are two-valued and three bodies have exact full comparisons with constant product and sum rule [`kicks`: Lean; its link with the sign theorem: proof, C1]. Three-valued contents do have a quarter turn [finite, DX] |

**Reading the map.** Free turning occurs in four rows, and gentle comparison together with it closes two more. Full comparisons close only "ball contained" and the number 2√2, and there they carry the same content as the result. So the open premises are: full comparisons at all, a quarter turn, a turn finer than that, and gentleness in the averages.

## 7. Record
**Literature** [read by C2]. *Ball:* Czekaj, Horodecki, Tylec 2018, same two-copy argument, same sign. Local tomography is a consequence of their definitions and isn't used for the ball, so leaving it out is no gain. Forbidding only one pattern is a small weakening. *Sign:* Spekkens 2007 (even against odd); Dakić and Brukner 2011 and Höhn 2017 (two carriers leave a mirror, three exclude it, under their axioms). *Joint parity readings as a starting point:* Selby and others. No novelty is claimed; the n-body bounds resemble known purity inequalities [memory].
**Corrected after criticism:** the capacity chain and what it explains; the scope of "says the same as the ball"; the premises about lines of three carriers; what W is; R4 and R5; the joint reading; the 2018 paper's assumptions.
**First account.** Its eight expectations held. Not foreseen: exclusion follows from the comparisons, and the pair-sign product needs no alikeness.
**CPU:** about 296 s, 5 of them for the revision. `chain.py` is a small search, not a proof.
