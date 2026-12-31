# VERDICT7, critic K1 (K1.40 to K1.43; folder C5)
OWN7.md was fixed before C5 was opened. Checks: chk7.py (own matrices). C5.lean compiles, no sorry, no added axioms; it covers only "a certain mixture has certain parts". Everything else is paper.

| | Verdict | Reason / corrected wording |
|---|---|---|
| K1.40 | CONFIRMED | Two different proofs. Mine: three-dimensional section plus Baire. C5's: covering dimension. Infinite dimension and surface-filling curves are really excluded |
| K1.41 | CONFIRMED | Two closed orbits cover a connected sphere, so they are one orbit; averaged inner product. Reversibility of the group is assumed here. Say: "C1, C2 and lasting sharpness, read for all turned versions of x" |
| K1.42 | CONFIRMED | 4-ball hand: recomputed with other matrices and one fixed H. Surface state in the second plane has \|x_t\|<=1/2. "K" there means states as told apart by the x_t alone; with all quantum records K would be larger. Bicone: every surface state has a certain x_t, C1 fails |
| K1.43 | CONFIRMED WITH CHANGE | See below |

## K1.40 line by line
1. Correct.
2. Continuity of the curve comes from s -> U_s e_T: correct and better than mine. Omitted case: if e_t=e_t' then the orbit repeats only FROM that point on, so the image may also be an arc running into a closed curve, not just "point, arc or closed curve". Dimension stays <=1; one sentence repairs it.
   Why no Peano curve: a repetition forces periodicity from then on; a surface-filling curve must repeat at every scale without being constant. This uses the semigroup, not mere continuity.
3. Correct. Needs K closed and bounded on finite-dimensional sections; the premises give both. No compactness of K needed.
4. Correct. Reversibility isn't smuggled in as a premise, but T3 with C1 gives U_s e_{s+t}=e_t: no certain state is ever lost as an outcome. With C2 (all surface states are certain) this IS reversibility on the surface. As in K1.30: write "follows from lasting sharpness".
5. Correct.

## K1.43
- The "also given records elsewhere" bracket is covered by the definition of K, provided "some record" includes records through T and every other device. Keep these words: with K defined by the x_t alone, T could depend on further numbers and step 1 of the record theorem would fail.
- Sharpness and mixtures: covered. L, R, U and the fresh-carrier and three-member premises of VERDICT5 stay necessary.
- **An ordinary qubit under one clock violates C2**: the state along the turning axis has all x_t fair, yet excludes its opposite. Theorem 1 therefore describes a real-type cell only. For the ordinary qubit one needs K1.41 with all turns, hence the BALL version of the record theorem: 2sqrt(1+V^2/4), not 2sqrt(1+V^2). C5's REPORT ("Consequence for C4") omits this.
- And real-type pairs violate L (YY), as noted in VERDICT5. K1.43 doesn't cure that.

## How much of "disc" is put in through C2?
The dimension, essentially; not the roundness. C1+C2 say that every surface state is an answer of ONE question asked at ONE of a one-parameter family of times. The surface is then at most a curve, so K is at most two-dimensional; the law only has to exclude pathological curves. Roundness, the single frequency and the cosine come from T2+T3 and are real output.
Known relatives (memory): C2 is the perfect-distinguishability axiom (a state that isn't completely mixed excludes something; Chiribella, D'Ariano, Perinotti) made much stronger, because the excluding reading must belong to one clock. C1: maximal knowledge fixes the state (Hardy; Dakic-Brukner; atomic readings). The covering argument: don't know.
Natural for an inside observer? C1 states a limit on knowledge and fits the programme. C2 doesn't: it isn't a limit on what insiders can know but a claim that the carrier has no other question. It means "elementary", as C5 says, and it is false for a qubit with one clock and for every larger carrier. Neither follows from observational incompleteness.

## Most honest one-sentence wording
"If a carrier has a single yes/no question, asked now or later, whose certain answers exhaust everything that can be known for certain about it and each fix its state, and if waiting never destroys the possibility of a certain answer, then the carrier is either a frozen bit or a uniformly turning disc."
Not: "two numbers are derived from the observer's limits".

## Label
K1.40, K1.41: sufficiency; uniqueness of the cell under the premises. K1.42: independence (C1 and C2 each needed). K1.43: reformulation of a premise. Enforcement: none. No robust version.
