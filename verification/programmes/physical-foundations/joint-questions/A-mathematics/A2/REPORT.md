# A2: how much geometry three comparisons give

**Words.** (x, y, z): averages of X, Y, Z of one carrier, its *profile*. *Full agreement*: XX, YY and ZZ all say "agree" in one run. *Sum rule*, *odd*, *even*: as in the protocol. *Ball*: x² + y² + z² ≤ 1. *Octahedron*: |x| + |y| + |z| ≤ 1, the mixtures of the six certain states. *Sharp pair*: a pair whose three comparisons are certain. *Opposite* of a preparation: all three averages reversed. *Word*: one letter (none, X, Y, Z) per carrier. Files: `Ball.lean`, `Sign.lean`, `Comp.lean`, `words.py`, `tables.py`, `chain.py`.

## Answer
1. **Two equal independent copies, the sum rule and "never full agreement" put every profile in the ball** [Lean `ball`]. Neither local tomography nor the signs of the other outcomes are needed.
2. **But on product preparations this says the same as the ball.** For any set of profiles: odd comparisons with the sum rule exist for all pairs of preparations if and only if the set lies in the ball [Lean `odd_iff_ball`]. So the theorem moves the question into the comparison. It explains the ball only if the comparison has a reason of its own.
3. **Exclusion of certainties needn't be supplied.** In the ball, one certain question makes the other two fair coins [Lean `exclusion`].
4. **The sign isn't needed for the ball if every preparation has an opposite.** Then even works as well as odd [Lean `either_sign_iff_ball`].
5. **The comparisons fill nothing and turn nothing.** Everything beyond containment needs more (table 2).

## 1. Containment
Proof: if the three never all agree, their sum in a run is at most 1. Its average is x² + y² + z².

| Removed or changed | What is left | Status |
|---|---|---|
| odd sign → only "no full agreement" | ball | Lean |
| full agreement with chance π | x² + y² + z² ≤ 1 + 2π, reached for every π | Lean `average_sharp` |
| even sign | no ball: (1,1,1) fits itself; so does (.9,.9,.9), where nothing is certain | Lean |
| even sign, half-steps about all axes | no ball: the 24 turned versions of (1,6,8)/10, sum of squares 1.01, all fit one another | Lean |
| either sign, every preparation has an opposite | ball | Lean |
| no sign | whole cube (ordinary carriers) | Lean `no_sign` |
| only XX and ZZ | whole square | Lean `two_only` |
| independence | only \|x\| + \|y\| + \|z\| ≤ 2; (⅔,⅔,⅔) fits with odd sign | Lean `dependent` |
| equal copies, only different ones | no ball: (1,1,0) fits (0,0,0). With mixing allowed: ball | Lean |
| sum rule | no relation left | trivial |

*Errors* [Lean `robust`]: for two copies s and t, |s|² + |t|² ≤ 2(1 + 2π + δ) + η. Here δ is the total shortfall of the averages and η = |s − t|². Comparisons of strength v give |s|² ≤ 1/v.

*Any number of bodies* [Lean `copies_any_number`]: compare two copies of an n-body preparation carrier by carrier, with the sum rule for words. Then the squares of all 4ⁿ word averages add up to at most 2ⁿ. This is the quantum purity bound, without a Hilbert space.

*Hidden content:* the run space in Lean is any finite set, so further joint content is allowed. The theorem speaks of the profile only, not of the whole state.

## 2. Six statements kept apart

| Statement | What gives it | What is missing |
|---|---|---|
| states in the ball | section 1 | nothing |
| every point preparable | the comparisons don't: six certain states, half-steps, mixing and sign reversals stay in the octahedron [Lean `octahedron_closed`]; (3/5, 0, 4/5) is missing. With half-steps about two axes, any one further turn gives all turns as closely as wished, so the ball [proof, from the known list of closed rotation groups] | that one turn |
| questions of the ball | if the sphere is preparable, every affine question has the quantum form [Lean]. In the octahedron (1+x+y+z)/2 is also allowed, and isn't quantum. Each preparable state t gives a question through the comparison, where with odd sign full disagreement has chance (1 − s·t)/4 | sharp questions in every direction |
| turns | comparing after an act on half of a sharp pair allows exactly the acts that meet the quantum condition of complete positivity, for acts that scale the three axes [Lean `acts_tested`; that this is complete positivity: memory]. The mirror Y → −Y is excluded | availability of turns |
| pairs | bounds only. Table W (Z averages ½, E XX = ½, E YY = −½, rest 0) passes all products [Lean], all comparisons after any turns [Lean for the inequality, proof for the trace form], comparison with its own copy [finite], rings of up to four copies [sample]. It isn't quantum (value −1/10) | next row |
| n bodies | bounds above. W is excluded beside the partly linked quantum pair (2\|00⟩ − \|11⟩)/√5: a chance of −1/40 [Lean `W_beside_V`]. With all quantum pairs preparable and the sum rule for words, only quantum tables of two bodies remain [proof] | why these pairs exist |

**Third body** [Lean `third_body`]. Carrier 1 is compared with half 2 of a fair pair (2,3). Assumed: the sum rule holds against the answers of 3, the sign is constant, and the cross terms E Y₂X₃, E Z₂X₃ vanish (likewise for the other letters). Then each pattern has chance ¼. Body 3 gets the profile of 1, each average multiplied by ±1 and the strength of the pair. So for sharp pairs a comparison passes a state on, up to half-turns. It makes no quarter-turn and no new point.

**Two kinds of exclusion.** "X certain makes Z fair" follows. "No reading gives X and Z of one carrier together" doesn't: in the octahedron the table of such a reading has no negative chance [Lean `octahedron_reads_all`]. It needs a preparation with |x| + |z| > 1, for instance with y = 0 [Lean `joint_reading`].

## 3. Where the sign comes from
1. **Capacity gives a constant sign** [Lean `capacity_gives_sign`]. Suppose at most four patterns occur, and each comparison can be made certain, either way, with the others fair. Then the product of the three is one constant. #2150 had this from other premises. Capacity 4 gives "at most four patterns" if answers repeat and selected runs count as preparations.
2. **The half-step makes the constant −1 only for three alike carriers** [Lean `alike_odd`]. With two, naming Y oppositely on one of them turns odd into even, and nothing contradicts [finite, 0 of 736]. With three alike, even and half-step contradict each other in one single run (XX·, X·X, ZZZ). Of four sign rules exactly two survive: even without half-step, odd with it [finite, 36,352 triples].
3. **Weaker reasons fail.** "Nothing is certain three times" doesn't force odd (.9,.9,.9). Exclusion doesn't: the even rule is consistent for three carriers and compatible with fair coins. S > 2 doesn't for two carriers: a quantum pair with one Y renamed has S up to 2√2. For three alike carriers and S > 2 the question is open.

**The chain.** *Capacity 4 (with point 1's conditions) + half-step + three alike carriers whose joint questions fit in one run + two equal independent copies + sum rule ⇒ ball.* Each step is in Lean, except that the signs of lines beside a third carrier are assumed to be those of two carriers. Shorter: *capacity 4 + opposites + sum rule for independent carriers ⇒ ball*, without half-step and without a choice of sign.

## 4. R1 to R6

| | Verdict | Exactly |
|---|---|---|
| R1 exact questions | untouched | the octahedron world has comparisons of any number of carriers, odd sign, half-steps, and fails R1: its faces have no point of their own |
| R2 unlinked sharp cells | derived for local answers only, and only for profiles on the sphere | such a profile isn't a mixture of others [Lean `sphere_sharp`]. Extra: given any far answer, the rest is in an allowed state. Hidden joint content stays open |
| R3 reversible records | untouched | comparing with a carrier of known Z makes a record of Z and leaves Z. That gives the record, not the reversibility, and only for X, Y, Z |
| R4 strong links | replaced in content | if XX and ZZ repeat, the pair left behind has \|E XX\| + \|E ZZ\| = 2; mixtures of products reach 1 [Lean `products_weak`]. R4's literal form also needs an R3 contact |
| R5 three balanced questions | derived, if X, Y, Z can each be made certain | values exactly ½. But "three" is put in with the three comparisons: relocated |
| R6 no undetected differences | untouched | not used; a joint label that nothing shows leaves every theorem here true |

**Strict balance.** Inside the setting of R1–R6, "a repeatable comparison of three questions that never fully agrees" can stand for R4's content and R5, and for the local part of R2. By point 2 of the answer, the shape of the state space is moved, not explained. The one real gain is the route through capacity: it names no ball and no sign. Local tomography and the turns aren't obtained.

## 5. Two perspectives
- *Outside:* nothing is assumed about hidden contents. *Inside:* all premises are averages and single runs that an inhabitant can count. Whether an inhabitant can make the comparison isn't shown here.
- *Model:* quantum carriers meet all premises [proof; XX·YY = −ZZ finite]. That says nothing about a classical law.
- *Supplied:* three questions, comparisons that fit, equal independent copies, alike carriers, the sum rule for words where n > 1.
- *Better equipment:* extra readings can't remove the bound. An apparatus that ever shows full agreement ends it, or breaks the sum rule.
- *Repeated use:* `third_body` allows chains. W shows that composition isn't settled by it.

**Literature.** I compare with the 2018 paper only as it was reported to me: it assumes local tomography, equal state spaces and all products. Here one forbidden outcome and equal copies are enough for containment. Novelty isn't claimed; the n-body bounds resemble known purity and shadow inequalities [memory].

**First account.** The eight expectations held. Not foreseen: exclusion follows from the comparisons, capacity gives a constant sign without naming one, and the bound holds for any number of bodies.
**CPU:** about 290 s. `chain.py` is a small search, not a proof.
