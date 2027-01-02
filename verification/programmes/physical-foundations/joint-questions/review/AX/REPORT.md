# AX: attack on line A2

My own account (`REBUILD.md`, `t.py`, `T2.lean`) was written before A2's folder was opened. Attack: `Attack.lean` (core Lean, no axioms), `attack.py`. I re-ran `Ball.lean` and `Comp.lean`: both pass, standard axioms.

## Answer
The mathematics stands. No Lean theorem is wrong. **One headline chain is false as written** (the short capacity chain). Three readings need correcting: what capacity explains, what the third carrier costs, and what the table W is.

## Confirmed
- Ball from two equal copies; 1 + 2π, reached for every π; converse for two states; robustness; opposites make either sign work; n-body bound 2ⁿ. Rebuilt or checked line by line; statements match the report.
- Even sign with quarter turns leaves the ball: own example (9, 4, 2)/10, sum of squares 1.01, all 24 tests ≤ 0.97 [finite].
- Three alike carriers force odd, two don't.
- R1 (the octahedron fails it, because Main calls every boundary point sharp), R2, R3, R6.
- W: positive on products and on turned comparisons (only the two entries ½, −½ enter); value −1/10; −1/40 beside V, by my own count.

## Refuted: "capacity 4 + opposites + sum rule ⇒ ball"
*Counterexample* [proof; its comparison patterns in Lean, `one_bit`]. An ordinary one-bit carrier answers X = Y = Z = b. Its profiles are ±(1,1,1). Opposites exist, the sum rule holds, and a pair has exactly four distinguishable preparations. The comparison shows two patterns. It is outside the ball.
What is missing is point 1's condition "the others stay fair". That condition is *exclusion put in by hand*. So in the capacity route, answer 3 ("exclusion needn't be supplied") doesn't apply.
*Weaker repair* [Lean `cap4_iff`]. Fairness can be replaced by **pair-full**: any two of the three comparisons can show all four joint answers, with any chance. For a list of possible patterns, "at most four, and pair-full" holds **if and only if** the list is one of the two parity lists.
Each part is needed:

| Dropped | World left |
|---|---|
| pair-full | the one-bit carrier |
| opposites | ordinary bits with XYZ = +1 |
| at most four | three free bits |
| one fixed list for all preparations | three free bits: each certain preparation shows one pattern |
| "occur at all", weakened to "occur for certain" | full agreement with chance π < 1, so 1 + 2π |

**Replace by:** "One list of at most four patterns for all preparations, any two comparisons able to show all four joint answers, opposites, and the sum rule for independent carriers ⇒ ball."

## Corrected
1. **Capacity is the ball's content in other words, plus the number three.** By A2's own `either_sign_iff_ball`, a constant sign with opposites says the same about profiles as the ball. Capacity 4 with pair-full says the same as a constant sign. So no logical content is gained. #2150 already judged: "the same demand in plainer words … not a cause". Four patterns allow at most three pair-full questions. Eight patterns allow seven, with the odd sign on seven lines; the sum is then −7 or +1, which gives a *seven*-dimensional ball [finite]. So the number 4 puts the three in. What is gained: a premise with a meaning of its own, if "a pair holds twice what one carrier holds" has a reason.
   **Replace** "The one real gain is the route through capacity: it names no ball and no sign" **by** "The capacity route names no ball and no sign, but it is equivalent to them given the other premises. It shifts the question to why a pair holds only two bits while single questions exclude each other. The number 4 also fixes the number of questions at three."
2. **"Says the same as the ball"** is fair for *product preparations and the existence of a table*. It doesn't say that a ball world has the operation, and comparisons say more about linked bodies (`third_body`, `W_beside_V`, S ≤ 2√2).
   **Replace** the sentence **by** "For product preparations, odd comparisons restrict the profiles to the ball and no further. Whether the comparison can be made is a separate fact."
3. **The third-carrier assumption isn't harmless, but can be made smaller.** If the third carrier has a certain answer, it multiplies two words of a line by the same sign, so the line keeps the two-carrier sign [Lean `spectator`]. So it is enough that (i) three-carrier words can be asked in one run, (ii) each such line has *some* sign that is the same for all preparations, (iii) these certain preparations exist and obey the sum rule. (ii) is a real premise about linked states.
   Alikeness and half-steps are used more sparingly than reported: **one** quarter turn on **one** carrier gives s₁₂s₁₃s₂₃ = −1 [Lean `three_signs`]. Alikeness then makes all three −1. Without it, a mirrored carrier (+,+,−) is consistent [Lean `mirror_ok`].
4. **W is a mirrored quantum pair.** Renaming Y as −Y on one carrier turns W into an allowed quantum table [finite, exact]. By a known theorem (Størmer 1963, Woronowicz 1976 [memory]), every pair table that passes all products is a mixture of quantum tables and such mirrored ones. So in the pairs row, what is missing is *handedness*, the same freedom as the sign.
   **Add:** "W alone is a quantum pair with Y renamed on one carrier; it is excluded only beside unmirrored pairs."
5. **Even sign:** if all turns are available, each preparation can be turned into its opposite, so the even sign gives the ball too. With half-steps about two axes and one further turn, no sign and no separate "opposites" premise is needed [proof]. Only the quarter-turn world escapes.
6. **R4.** The repeatable comparison gives a linked pair only if it can be repeated and the sum rule also holds for the *linked* state left behind. Neither is a premise of the ball theorem. It isn't a contact in Main's sense. **Write** "a related fact supplied under two further premises; R4 itself not derived", not "replaced in content". Likewise, "can stand for R4's content and R5" is no theorem: nobody has shown the theorem of Main §3.2 with R4 exchanged.
7. **R5.** Needs each of X, Y, Z certain *both* ways (R1's opposite), and single-cell states fixed by their profile. Otherwise "1 only at a" fails. Then the values ½ are right.
8. **Joint reading of X and Z.** `joint_reading` covers y = 0 only. With y ≠ 0 it can fail: at (.6, .5, .6), added to the six certain states, a joint reading exists [finite]. **Write** "a preparation with y = 0 and |x| + |z| > 1 suffices".

## Known already
- Ball: Czekaj, Horodecki, Tylec 2018, same two-copy argument and sign. A2's "it assumes local tomography" should be dropped: C2 read it as a consequence that is not used for the ball.
- Even sign: Spekkens' toy theory. Two carriers leave a mirror solution, three exclude it: Dakić and Brukner 2011, Höhn 2017 [C2].
- Limited information with complementary questions giving the parity rule and the number three: close to Höhn [memory].
- I know no earlier statement of `cap4_iff` in these words, but it is the elementary fact that a 2×2 Latin square is a parity. No novelty should be claimed.

## Outside / inside
Everything here is about averages and lists of patterns an inhabitant could count. That an inhabitant can make the comparison, or know that a fifth pattern never occurs for *any* preparation, isn't shown. Supplied: three questions, fitting comparisons, independent equal copies.

CPU: 46 s.
