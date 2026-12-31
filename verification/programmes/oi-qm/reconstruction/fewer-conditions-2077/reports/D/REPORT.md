# D: three and more systems (27 December 2026)
All proofs are my own work of this round, on paper, not criticised by anyone. Exact programs: check.py, check2.py, check3.py (+ .out). Lean: D.lean. IC = independent composition: r×c exists, linear in both, laws of the pair act on r only.

| No. | Result, exact hypotheses | Label | Standing |
|---|---|---|---|
| D1 **UNEXPECTED** | A, B, E balls of any dimension, B and E jointly readable, A in its ball given both results, no influence: **S_AB²+S_AE² <= 8**, any settings, sharp readings. No law, no quantum pair, no triple state. Also: sum of squares of all correlations AB plus AE <= d | Necessity | Proof; final inequalities in Lean |
| D2 | n>=2 balls, d>=3, connected compact group containing the turns, products, **C\*_n**: no further number, also with contacts of three or more | Necessity | Proof |
| D3 **UNEXPECTED** | IC + **C\*_3 ⇒ pairs are fixed by joint local statistics**. Real bits violate C\*_3 (number y1y2x3). So T18 with C\*_3 in place of C\*_2 leaves only d=3, without the energy premise | Necessity; selection | Three-line proof; exact example |
| D4 | Connected graph of complex pairs with all their laws + IC + product readings stay >=0 ⇒ **exactly n quantum bits**. No local tomography for more than two cells is assumed | Uniqueness, conditional | Proof |
| D4a | Orientation signs around a loop must multiply to +1. A mirrored contact in a loop gives **probability -1/2** after three pair laws. One common orientation (one common i) is forced, not chosen | Necessity | Proof; explicit case in Lean |
| D6 | Three real bits from exact real pairs + IC + positivity + CU (a cell in a sharp state is independent of the rest). Two premises of row 16 drop out ("36 numbers suffice", "laws act locally on links"), and the 64 signs aren't needed | Uniqueness, conditional | Proof; algebra checked exactly |

## Counterexamples
- **GHZ witness** (1/2-|GHZ><GHZ|)/3: every pair, also given any reading on the third cell, is an exact quantum pair. Two overlapping pair laws give P=-1/6. The one further condition that removes everything between the smallest and the largest three-cell body: laws of overlapping pairs may be used one after the other on the same states.
- **Three-label world**: contact exp(-it YYY z1z2z3), private unread bits z. All pair conditions hold exactly, no pair has a further number, all probabilities are positive, yet the triple has 63 further numbers. C\*_2 doesn't imply C\*_3. Only a genuine contact of three can do this: with pair laws and IC it can't happen (D4).
- **Round 1's world with 2.165 twice** has a round A but partners with two readings only. Letting a partner be turned breaks it (needs 2l²<=1; it has 4-2√2). The open point "more is needed about pairs or triples" is answered: the partners must be balls too, no more.
- Without joint results of B and E: 2√2 twice is possible, nothing forbids it.

## Against my own results
- D3 cuts both ways. **C\* looked weaker than local tomography only because round 1 stopped at pairs.** With IC, C\*_{n+1} contains local tomography for n cells. Whoever wants C\* for all sizes assumes local tomography in other words. Real bits survive only if C\* is restricted to pairs. There is no physical reason in our material for such a restriction, nor for C\* itself.
- D4: entanglement enters through the pair laws, i.e. through T18's H1 and H3. IC and "pair laws may be combined freely" are premises. They are mild, but not enforced by any dynamics here. Connectedness of the pair groups stays needed: the mirrored exchange is a law only because the group is connected.
- D1 needs that B's and E's correlations are linear in direction, i.e. that every turned reading of the partner exists. That is the whole content. Constant "readings" are excluded (they break the bound in quantum theory too).
- D6: I don't know whether CU follows from the other premises.

## Failed
- A counterexample to "36 numbers suffice" with pair laws only (hidden sign per pair) fails: the sign shows in the pair's own local statistics.
- My attempt to prove monogamy first through three-cell positivity was unnecessary; D1 is simpler and stronger.

## Known (memory only)
Quantum case of D1: Toner and Verstraete. Generation of all laws by pair laws, GHZ witness: standard. That real theory fails local tomography and that three cells show it: Wootters, Hardy. Locally tomographic n-cell theories with d=3 giving quantum theory: de la Torre, Masanes, Short, Müller ("Deriving quantum theory from its local structure and reversibility"; premises: qubit cells, local tomography, continuous reversible interaction). D4 needs less locally tomographic input but starts from exact pairs. D1 for balls, D3 as a remark on C\*, D4a as a loop condition: I know no source; to be searched.

## Lean covers
Two-term averaging step, S² <= 4(q1²+q2²), basis independence, final sum <= 8 (rational numbers); triangle signs: reflections can remove them iff the product is +; probability -1/2 (mirrored) and 0 (ordinary) for the explicit three-law word. Not covered: principal bases, the averaging over states, D2, D3, D6, the step to n cells. Axioms: none for the sign and word statements, the three standard ones for the inequalities.

## Premises now, for n quantum bits
Balls with all turns; products with IC; connected compact pair laws, one of them non-local; C\*_3 (or: pairs fixed by local statistics); overlapping pair laws combinable. Dropped: d=3, energy, local tomography beyond pairs, common orientation, monogamy.

## Most valuable next step
Find a physical reason for D3's core sentence, "a turn that no joint local reading notices changes nothing", for a cell beside a pair. It alone now carries the choice of complex over real numbers and the absence of hidden relations. Otherwise search for the weakest version that real bits violate and that isn't local tomography.
