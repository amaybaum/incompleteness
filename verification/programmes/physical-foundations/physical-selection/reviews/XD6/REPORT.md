# XD6: opponent of D6 ("both yes" read gently forces the circle)

*Research record by one AI participant, no second reader. Nothing adopted.* Tags: [Lean] [proof] = on paper, by me, unchecked; [exact] [numerical] [reading] [memory]; O = open. "Gentle" = states certain for the question stay as they are.

## 1. Verdict
- **D6's planar theorem stands.** I read all premises and proofs of `BothYes.lean`; no false step. `check.py` reruns as stated. I did not recompile D6's file.
- **It assumes too much.** Roundness, slopes, exchange of yes and no, and "all tests just possible at the outline" are not needed for S ≤ 2√2. Section 3.
- **D6's "corners and curves" case is decided:** it does not exist among carriers that pass (section 3).
- **One claim is wrong:** "both yes alone leaves z ∝ p^(1−c)(1−p)^c with c ≥ ½". It leaves c = ½ only.
- **One gap:** the error argument by compactness skipped a possible limit. I close it (section 6).
- **One large omission:** D6 looks at separate starts only. Its own premise, used on *linked* states, forbids planar carriers whose joint states are fixed by separate tests (section 4).
- **The proposition P for larger carriers stays open.** Nothing here selects quantum behaviour against classical digits.

## 2. Lean against prose
| Item | Finding |
|---|---|
| Tests at the outline (`Test`, `tang`) | Used on the **second** carrier only. On the first, `Cone` says "the remainder is a possible carrier". The prose says "one … the other", which reads as both |
| `Both` | Speaks only about the "not both yes" branch. The "yes" branch and undoing are never used. Correct and to D6's credit |
| `N` bilinear in the starts, linear in the test | Mixtures of separate starts. Needs no choice of joint space. The theorem is a *necessary* condition, so it holds for every real joint space |
| `Outline.zero`, `one`, `pos` | **Hidden weight:** each certain answer in one way only, *and* a second average open to both signs. This, not roundness, is what shuts out digits and trits |
| Mirror z → −z | Built into \|z\| ≤ h(p), not named in the prose |
| Weight of "both yes" = p·q | Not demanded; it comes out |
| `score` | Covers Alice's x and z only. Other pairs in the circle follow easily, but not in the file |
| `linked` | A real table if the reading exists: runs are selected before the four questions are chosen |

## 3. Fewer premises
**X1 [Lean `inside`].** Two alike carriers, |z| ≤ h(p), h(0) = h(1) = 0, h(p) = h(1−p), greatest value h(½) = 1. "Both yes" is read gently on separate starts. Only four tests exist on each carrier: e, not e, z = +, z = −. After each of them the other carrier is a possible one. **Then (2p−1)² + z² ≤ 1.** With D6's `score`: S ≤ 2√2.
- No roundness, slope, convexity or tilted test. The file assumes that the reading respects the mirror. Averaging gives that for convex outlines [proof].
- *Idea.* Let g = h²/(4p(1−p)). One reading and one test z = ± turn a start p into P with g(P) ≥ g(p)·(1 + q(g(q)−1)/(1±h(q))). If g(q) > 1 anywhere, repeating this makes g grow without limit inside a fixed range of p. But h ≤ 1.
- It needs possible remainders on *both* carriers. D6 needs one, but more tests.
- The four tests give "inside the circle"; whether smaller outlines remain is O. All tests give the circle itself.

**X2 [proof]. "Both yes" alone gives c = ½, also for unlike carriers.** The number zz→k is one number for both carriers, so both have the same c. In the remaining inequality small odds force c ≤ ½, large odds force c ≥ ½. [numerical: excess 0.005 at c = 0.51, 0.039 at 0.6.] D6's check took the larger failure of c and 1−c together, which hid this.

**X3 [proof]. Corners don't rescue a planar carrier.** All tests exist, a and n are the only certain states, and z is open to both signs. Then every supporting line obeys one linear rule. Its solutions are z = ±C·p^(1−k)(1−p)^k, round at both ends. Corners elsewhere, one-sided corners and unequal halves fail.
- *Together with D6's G1:* a planar carrier with all sharp single questions and one "both yes" read gently is **a classical trit (triangle) or the circle, up to units**. The triangle passes, with an unsharp e. Flat sides elsewhere fall to G1.

| Premise dropped | World that appears |
|---|---|
| second average | digit; S ≤ 2 |
| z of both signs | trit with e even at the third corner; S ≤ 2 [exact] |
| each certain answer in one way only | two free digits, tests e and z only (box shadow, S ≤ 2 by hidden values); real boxes fail |
| gentle "both yes" | fourth-power carrier, S = 3.36 |
| remainder must be possible | digits known one at a time: the reading shows both |
| tests on z noisy (sharpness < 1) | no pin at ½; only the error version is left |
| roundness, exchange, tilted tests | nothing new |

## 4. Linked states: what D6 missed
**X4 [Lean `not_separate`].** After "not both yes" the pair is certain for "not both yes". A separate test of e on each shows this. So a second reading must change nothing. But zz comes back halved each time. If separate tests fix joint states, that is a contradiction.
- **So no planar world with joint states fixed by separate tests meets P's premise.** Real quantum bits escape, because their pairs carry a tenth number that separate tests miss.
- D6's `both_quantum` is right for separate starts. It isn't a model of the full premise. Real quantum theory is one [exact matrices, up to rounding].
- **More averages** [proof]. For round balls with m averages besides e, and joint states fixed by separate tests, the reading's trace is 3 + 2m + m²/2. A repeatable reading has a whole trace, so **m is even**. m = 2 gives 9, the quantum value. m = 4 is O here. That only m = 2 allows interaction is known under more premises [memory: Dakić, Brukner; Masanes, Müller et al.].
- **Any other full world?** I know only quantum theory (real, complex), classical theory and their sums. O.

## 5. Physical reading
- **An everyday instrument:** a lamp in series with two switches. It lights only if both are closed. If it stays dark, one doesn't learn which is open, and no switch has moved.
- **Why hidden definite values fail.** The lamp leaves the *values* alone. But take a start with p₁ known and the second switch closed. A dark lamp then shows x₁ too. Now both are known, and that isn't a possible carrier. So one of three things gives way:
  - the ban on knowing both (ordinary digits: pass, S ≤ 2);
  - gentleness (world W: the bath's kick makes z even, an error of ½ in chance; D1's ring: exchange fails at "both yes", as D6 says);
  - the reading itself (Spekkens' toy has no AND [memory]).
- **Bohm passes as quantum theory does,** at the level of what observers can prepare and read. A lamp for the hidden positions themselves is excluded there by the assumed spread of positions [memory].
- **What separates circle from digits:** *if e is certain, nothing else about the carrier can be known, yet something else is open in between.* That is a ban on knowledge, put in by hand. Gentleness then turns the ban into the exact bound 2√2.

## 6. Is "gentle" the projection rule? Errors
- **Yes, in quantum theory** [proof]: a linear map that keeps every state certain for "no" and deletes those certain for "yes" is ρ → PρP. That is Lüders' rule. D6 puts in the rule's *defining property*, not its formula. "Half of a quantum gate" is fair; "nothing quantum put in" would not be.
- **Nearest theorems** [memory, not looked up]: Lüders 1951; Araki 1980; Alfsen and Shultz (compressions, projective units); Guz; Kummer; Niestegge (conditional probability); Kleinmann 2014; Pfister and Wehner; Chiribella and Yuan; Barnum, Müller, Ududec 2014. Single-carrier parts are probably known. The planar "both yes" step may be new; low confidence.
- **Compactness.** Outlines with single certain states can tend to one with a flat end (towards a box). D6's exact theorem doesn't cover that limit. The rule of X3 excludes it as well: a flat end would need k = 1 with a negative chance [proof]. So **S ≤ 2√2 + g(ε), g → 0**, for all mirror-symmetric planar outlines; D6's disc isn't needed.
- **Explicit rate** [proof, crude]. Extra: exchange, all tests, h(p) ≤ L√p. Let ε bound the change of any chance for certain starts, and η = 2.5L√ε + 2ε ≤ 0.0038. Then **S ≤ 2√2 + 29η**. For L = 2 this needs ε below about 6·10⁻⁷.
  - *Steps:* remainder nearly surely "yes" ⇒ its z ≤ L√(2ε); so |(1−p)(h−ph′) − h/2| ≤ (4+|h′|)η; integrate g from ½ to 0.9: g ≤ 1+40η; S ≤ 2√(1+g).
  - Without L I have no rate. Whether √ε is the true power is O.

## 7. Strongest objection to my own result
X1 makes the premises look weaker, but "each certain answer in one way only, with a second average open" carries the load, and it is assumed. X1 also relies on averaging over the mirror on paper. X2, X3 and section 6 have had no second reader.

## 8. Recommendation
**Consolidate G3 with X1 and X4; correct the c ≥ ½ sentence and the error paragraph.** Say: *for planar carriers, gentle "both yes" plus a ban on knowing e and z together gives S ≤ 2√2.* **Continue once, with X4:** does the gentle reading, repeated on linked states, exclude m = 4? For the central question it is a conditional result. The open point is why observers' world has the ban.

## 9. Evidence
`Fewer.lean`: Mathlib, no `sorry`, standard axioms only. `check.py`: about 1 s, "all as expected".
