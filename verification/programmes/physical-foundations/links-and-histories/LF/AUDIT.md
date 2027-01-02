# LF: independent audit of `FH/First.lean` and `CX/Starts.lean` (round #2187)

*I wrote neither file. Both are another instance's work of the same AI system. Files unchanged, recompiled by `check.sh`; hashes, axioms and output in `check.log`. My own checks: `AuditFair.lean`, `AuditStarts.lean`, `audit.py`.*

**Verdict.** Both files compile. `fair`, `starts_enough` and `no_quantum_starts` rest on the three standard axioms only, without gaps, and are true as stated. **Starts:** statement and prose agree, after one missing line that I added; the theorem can be made stronger. **First:** the theorem is right, but the physical reading built on it has a serious flaw: its hypothesis can't hold together with *independent* answers, which quantum theory gives for independent bodies. One sentence of the assessment needs a correction.

## 1. `First.fair`
*Exactly what it says.* Whole numbers a, j, B; a row of answers yes/no; a stock that gains a and loses ±j per body. If the stock lies within ±B at the beginning and at the end, then the sum of the ±j-answers differs from N·a by at most 2B.

| Question | Result |
|---|---|
| Are the hypotheses needed? | Yes, both [Lean `end_needed`, `start_needed`: three yes, a = 0, B = 1] |
| Can they be met? Is 2B sharp? | Yes, yes [Lean `met`: stock 1, two yes, stock −1] |
| Can they be weakened? | Equal bodies aren't needed; each may bring its own amount. The change of the stock simply is Σ amounts − Σ answers [Lean `fair_any`]. Nor must the stock stay bounded in between, as the words "stays" suggest |
| Is it more than bookkeeping? | No. It is one line of addition. FH and the assessment say so |

**The flaw [Lean `no_long_row`].** If the stock is bounded by B *in every run*, a device can't say yes n times in a row once n·(j − a) > 2B. Independent answers with chance (1 + a/j)/2 < 1 and > 0 do allow every such row. So with |a| < j:
- *bounded stock in every run* and *independent answers of many bodies at one device* exclude each other. Independent answers let the sum wander by about √N [standard], not by at most 2B.
- In quantum theory N independently prepared bodies, asked one after the other, answer independently. So FH's explanation A, as worded, predicts something else: answers that balance one another.
- What one may assume instead is "the stock doesn't drift *on average*". But then "average answer = amount brought" is the assumption itself. FH, section 3, says that the step from *bounded stock* to *nothing on average* "isn't a restatement". That step is bought with a hypothesis that quantum counts violate.
- With a fresh device for each body the theorem holds, but says nothing (2B is at least as large as what it limits).

**Sentences against the theorem**

| Place | Sentence | Verdict |
|---|---|---|
| `First.lean`, comment | "Used for ever without supply ⇒ linear" | too strong; no arrow or angle occurs. FH's report corrects it itself |
| FH report, 3 | "over N equal bodies the sum … differs from N·a·n by at most 2B, in every run" | right, for answers ±1 |
| FH report, 3 | "So the average is a·n" | right for the *frequency* in a long row at one device; says nothing about the chance for one body |
| Assessment, A, "Why are chances linear?" (1) | "the device's stock along the asked axis stays bounded. Then the averages are linear [Lean `fair` …]" | right only for frequencies. **Add:** *"A stock bounded in every run also makes the answers of successive bodies depend on one another, which quantum theory denies. 'No drift on average' avoids this, but that is linearity itself."* |
| Assessment, H, rank 3 | "conservation is the best lead" | weaker than it sounds, for the same reason |

## 2. `CX.starts_enough`
*Exactly:* finitely many contents; `L` any set of tests. Two spreads that are both linear combinations of tests, and that no test in L tells apart, are equal. Negative coefficients are allowed, so the theorem is stronger than "mixtures of looks".

- *Needed:* yes. Without it eight places (the answers to the three directions) give changes ¼, ¼, ¾ exactly, m sure after a start along m, the two even mixtures agree in all looks and are different spreads; their difference isn't a combination of looks [finite, `audit.py`]. All the other hypotheses hold there.
- *Too strong:* it isn't needed that each start is checkable. **Only the difference of the two has to be**, and any reference spread will do, not only the even one [Lean `starts_weighted`]. This closes a small gap between theorem and prose: the prose speaks of "an evenly spread body", which for contents of unequal weight isn't the plain count used in Lean.
- *Not covered:* endless contents (on paper, square-summable, as said).

## 3. `CX.no_quantum_starts`
*Exactly:* share of changes q→k ≤ (q→m) + (m→k), for starts that are checkable, two alike even mixtures, and m sure after a start along m.

- *Missing line:* "¼, ¼, ¾ is impossible" isn't in the file, only the inequality. Added [Lean `no_quarter`]. It needs only that the two even mixtures are *the same spread*; single starts needn't be checkable.
- *`sure` is needed:* f = ½ everywhere, two contents, starts along m exchanged against starts along q, g telling the contents apart: change q→k always, q→m in half, m→k never [by hand]. So an error in "m sure" must enter the bound.
- *Can the hypotheses be met together?* Yes, by ordinary bits (every spread is checkable). The quantum numbers are then out of reach, which is the theorem.
- *Hidden assumption:* f and g are fixed chances for each content, the same for all preparations. This is what "contents fix the later chances" means; it should be named once.

| Place | Sentence | Verdict |
|---|---|---|
| CX/JOINT, 1 | "If the spreads of two starts are combinations of looks and all looks agree, the spreads are equal … ¼, ¼, ¾ is then impossible" | right; second half now in Lean |
| CX/JOINT, 2 | "no account of quantum chances with definite contents has it (finitely many [Lean]; endless … [proof])" | right |
| Assessment, A 4 | "If every start were only as ordered as looks can show …, two alike starts would be the same spread" | right; Lean assumed less ("combinations") and even weights, which `starts_weighted` removes |
| Assessment, C, last table | "Supplied: nothing beyond the quantum chances" | right, if "the two even mixtures look alike" is counted among the quantum chances |
| Assessment, D | "starts no more ordered than looks show ⇒ alike starts are equal" | right |

*Separate records:* the authors' checks are in `FH/check.log` and `CX/joint.log`; this is the independent one.
