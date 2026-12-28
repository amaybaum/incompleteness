# What survives errors and larger apparatus?

ε is the largest error in any one statistic. All rows marked "2" were checked by a second author.

## The main theorem survives small errors

(paper, 2.) *Fix a number n of cells, a bound M on the numbers per cell, and a wanted accuracy η. Then there is an ε > 0 such that every world that meets the five conditions up to ε shows tables of n cells within η of those of n quantum bits.* "Up to ε" is measured by what procedures of up to 1/ε steps can show. Two things have to be fixed beforehand:
- a common rate at which "a fully known cell has no memory" becomes better as the cell is better known;
- a smallest visible difference θ between the quiet start and the two recorded states.

A chain of small steps, each of which can be undone, is enough for "gradual"; no true continuum is needed.

**Not known:** how small ε must be, how it depends on the other numbers, and whether the bound M is needed. The proof uses a limit of worlds, so it gives no numbers.

**Finite worlds.** For each number S there is an ε below which no world whose cells have at most S corners meets the conditions. Finite worlds with very many states aren't excluded at a given ε.

## Single statements with numbers

| Claim | With errors | Mark |
|---|---|---|
| Cells with two numbers are excluded by a gradual record with a quiet start | yes, for exactly round cells, if 10δ(ε)+12ε < 2; with the quantum value δ = 2√ε+ε that is **ε < 0.8 %**. No true continuum is needed, only small steps. The conditions are: exact disc, small steps from nothing, quiet start, every step undoable | paper, 2 |
| A cell can't be half known | if exchanging a cell in a boundary state for a fresh one shows at most ε, and the question is certain up to ε, then on any flat piece of the cell's body all chances agree up to **4ε/(1−2ε)** | paper, 2; core Lean `flat_bound` |
| A visible difference at equal chances proves a strong link | yes, above **4ε** in one correlation; best possible | paper, 2 |
| One start may be recovered without undoing | for every number of numbers except three, some error of at least **4.8 %** is unavoidable for four given inputs (4.6 % if the chances may drift by ε too), given single-cell readings that find everything, half turns and perfect inputs | paper, 2 |
| Three choices on one cell, then one joint reading | mean success above **8/9** excludes every number except three; an ideal pair with visibility above **5/6** passes. If the second cell's state drifts by ρ, multiply 8/9 by 1+ρ | paper, 2 |
| Undoing | exact undoing isn't needed: if the rest ends in one fixed state up to ε, undoing holds up to ε, whatever its size | paper, 2 |
| "Single-cell readings find everything" for pairs | a bound exists, 14(D+1)^{5/2}√δ(4ε), but it says something only for δ(4ε) below 3.6·10⁻⁹. It shows that the conclusion doesn't jump; it is no practical test | paper, 2 as far as checked; for more than two cells' numbers (growing D) the constant is only sampled |
| No local whole can do it | with record w and link γ on round cells, a Bell value of at least 2√(w²+γ²) follows; so excluded while w²+γ² > 1 | paper, 2 |
| Decisions rule out finite worlds | if every cell has only N hidden states and answers depend only on the hidden states of the cells read, some final chance is wrong by at least **¾·16^(−N)**, however preparation is restricted. A cell with three numbers and S corners, with all directions tested: at least **1/(12S)**. The first bound shows that nothing jumps; it is no practical test | paper, 2 |
| The smallest test with a decision about a record | three cells, one decision: chances 5/6, 5/6 and 2/3, together 7/3. The six-state toy cell reaches at most 2 (all 1,080 toy starts and 60 joint readings), so one chance is wrong by at least 1/9. Quantum bits need a visibility above 3/5, or 1/2 for equal noise on all three cells. One must check that the three questions are the toy cell's own axes; other cells with six corners aren't excluded | paper and exact program, 2 |
| Late flip readable from the surroundings | **no**: needs a noiseless reading of the whole field; noise ruins it | paper, 2 |
| Machines | one missing pulse breaks the run. Neither machine corrects errors | computed |

## Larger apparatus

- **Survive:** a proved strong link; protection of a balanced start (any number of cells, any wiring); the impossibility for local wholes, also in the limit.
- **Don't survive by themselves:** "alike alone, alike in company" and "single-cell readings find everything" speak of *all* readings. One new joint reading could show a hidden number. So these can be refuted, never confirmed, by finitely many tests.
- **Can change with better apparatus:** which cell counts as the smallest, and which questions are exact.

## Incomplete closure and correlated noise

- If the pair leaks into the rest, undoing fails. The states may still be those of quantum bits; the theorem then doesn't say so.
- Independent noise counts as part of ε.
- An environment that carries a tag along with the cells breaks "acts on a linked pair as on a free one". No bound here covers it.
- For many cells and many contacts errors add up; no useful bound was found.
