# C5 - report. Why two numbers?
**Answer.** "Two numbers" can be derived. For a carrier with one reading, under one unchanging law with lasting sharpness, two conditions on certainty suffice:
- **C1** when x_t is certain, nothing else is left to know (one state for each certain answer);
- **C2** there are no other certainties: if no x_t is certain, nothing is excluded.

## Theorem 1 (SUFFICIENCY; proved on paper, unchecked by others)
T2 (one law), T3 (lasting sharpness), C1, C2 imply: the accessible states are **either a frozen classical bit or a disc turning at one frequency**. No finite number of parameters, dimension, reversibility or alternatives is assumed; all come out. States include those conditioned on records elsewhere, so the bracket in C4's W is covered.
Idea: C1 and C2 make every boundary state sharp; the law strings the sharp states on a curve; only a two-dimensional body has a curve as boundary. R1 does the rest.
**Theorem 2 (proved).** With a compact connected group of motions instead of waiting (finite dimension), the same conditions give a ball. All turns in space: the ordinary qubit's 3-ball, for which "two numbers" is false.

## Candidates
| | Verdict | World with more numbers |
|---|---|---|
| (i) sharp record wipes the rest | not enough | 4-ball hand; also a classical hand re-drawn by reading |
| (ii) bets on all pairs, one bit | not enough | 4-ball hand; for one quarter-turn pair cos(t+e sin 4t) |
| (iii) what no x_t shows never shows | not enough | 4-ball hand |
| (iv) undoable records for all x_t | not enough | 4-ball hand |

**UNEXPECTED: 4-ball hand (COUNTEREXAMPLE, exact).** x_t = s.v(t), v(t)=(sqrt3/2 e^{it}, 1/2 e^{3it}), harmonics 1 and 3; from the sharp state x_t=cos^3 t. It is a quantum system (four anticommuting matrices, one unchanging law) and meets (i) to (iv). So no record limit that quantum theory obeys for carriers of every size can force two numbers. The condition has to express that the carrier is ELEMENTARY. C2 does exactly this: its only certainties are answers to its one question at some time.

## Independence
C1 dropped: bicone, three numbers. C2 dropped: 4-ball hand, or the hull of translates of 1.1cos t-0.1cos 3t. T3 dropped: damped hand. The clock hand violates both C1 and C2.

## Consequence for C4
W may be replaced by T2, T3, C1, C2 (plus T4 to exclude the frozen bit). With L, the record and the undoing: 2sqrt(1+V^2)<=max CHSH<=2sqrt2, with no number, disc or cosine put in.

## Attack
- C2 does most of the work. It says accessible states have no flat or hidden edges. It is stated without geometry, and is close to known axioms: every state that is not completely mixed excludes something (perfect distinguishability), plus "one question".
- C1 is maximality of knowledge: a true limit on insiders. A classical hand with a readable angle violates it; an insider's inability to know more than one answer is ASSUMED, not derived from a hidden law. ENFORCEMENT open.
- Exactness: small violations of C1/C2 were not treated; a robust version is needed, especially as finite worlds can't meet T3 exactly.
- T2's continuity excludes polygons (bit cells); a truly discrete time is not covered.
- "Limits of states are states" is idealised closure.

## Literature (from memory)
Ball from transitivity on all boundary states: known (reconstructions by Hardy, Dakic-Brukner, Masanes-Mueller). Deriving dimension two by a covering argument from one time law: don't know. Clifford hands: matrices known, this use don't know.

## Standing
Theorem 1, 2: paper; uses the sum theorem of dimension theory. Lean: only step (1) (a certain mixture has certain parts, integer weights). check.py: exact checks of the counterexamples.

## Most valuable next step
A robust Theorem 1: if x_t certain leaves at most spread eps, and any other certainty is within eps of an x_t, how close is K to a disc, and what is the ceiling above 2sqrt2? Then ask for a hidden law enforcing C1.
