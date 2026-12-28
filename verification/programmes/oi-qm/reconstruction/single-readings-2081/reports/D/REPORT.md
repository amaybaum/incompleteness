# D: report
Proofs in PROOFS.md (section numbers in brackets). Paper proofs by one author, no critic yet. One exact program (t4.py, fractions, 2.4 s); no Lean.

## Results
1. **"Nothing covert" does not exclude T. UNEXPECTED [2, 8].** T2 (2 numbers) and T4 (4 numbers, turns = unit quaternions) are T with fewer turns. They meet 1, 3, 5, b, c, e, f for every question, P, NC for any number of cells (linked ones and fresh partners included), and all states are made from products. LT, blank start d and 2L fail. *Label: counterexample.*
   - **Remark R3 must be corrected:** T breaks NC only if a law can turn a hidden direction about z.
   - "1, 3, 5, contacts, NC => LT" is false, and real bits are not the only rival. "Reversing a cell is one step done twice" doesn't help: T2 and T4 meet it.
2. **Among T-type worlds NC allows only 1, 2 or 4 numbers per cell [3].** No odd rival of this type. *Label: theorem about this type only* (uses known topology of Lie groups).
3. **A replacement for LT [7]. UNEXPECTED.** 1, 3, 5, NC, an odd count m, and **"the recording contact is one step done twice"** (HC) give the six principles, so n quantum bits, so LT.
   - HC is false in all T-type worlds and classical bits, true in real bits. "m odd" is false in real bits. Together they exclude both rivals.
   - The heart (halving gives d for odd m) was already in B1; new are the use for LT and the failure of HC in T.
   - *Proposed label: weaker assumption, not an explanation.* "m odd" is put in by hand. HC has a plain reason (a contact takes time), but that is an assumption about time, not a consequence of being inside.
4. **Links stronger than chance give a blank recorder [4].** 1, 3, 5, b, c, e, f for all questions, "reversing twice does nothing", and: a contact that records from every start leaves two fresh sharp cells with statistics no mixture of products gives. Then every question has a blank recorder with at most one returned helper. *Label: weaker assumption, half an explanation* (excludes T, not real bits). Rests on Theorem C, T1, T2 of Round 3. It gives d, not LT.
5. **T: Bell value at most 2 [1].** For labs that hold any number of cells and make any contacts inside, all statistics are those of mixtures of products.

## Which experiment excludes which world
| World | Simplest experiment | Numbers | Assumptions |
|---|---|---|---|
| T, T2, T4 | Bell test, two labs | at most 2; quantum 2.83 | free choice, no signals between labs, all runs counted. No independent sources |
| Real bits, one cell | three sharp questions, each leaving the others 50:50 | quantum: all 1/2; real: some pair at least 3/4 or at most 1/4 | it really is one unlinked cell |
| Real bits, one lab with unknown cells, or labs sharing any state | none | identical statistics with one extra cell per lab | [5b] |
| Real bits, independent sources | two sources, three labs, Bob 4 results, Alice 3 and Charlie 6 readings: three Bell values 2.83 for each result, sum 8.49 | impossible in real bits of any size [5c] | sources share at most classical chance; usual product rule. Short exact proof here covers only the perfect value |
| R | as real bits | same | tags show only in a special joint reading |
| H | none for what observers build | ordinary quantum statistics | flags must be there from the start; then undoing fails |
| Y | the one-cell test; an isolated pair has Bell value at most 2 [6] | | more cells not examined |

The network experiment excludes **both** rivals at once, since T allows only 2 there too. That is a confirmation by nature, not a reason.

## Search for new rivals: what kills each
- **T-type, odd m:** NC [3], HC [7], Bell [1]. **T2, T4:** HC, Bell, and even m. They survive NC.
- **Cells with a hidden phase** (so that any sphere could be used): the cell would have more sharp states than its body shows, so 1 fails, or the contact loses the phase, so e fails. Sketch only.
- **Mixtures of T and real bits, several species of links:** one contact with a blank start leads back to Round 2/3's list (real or complex), if those results hold for contacts with a helper (unchecked). No example found, no general proof.
- **Open:** a world with odd m >= 3, all recorders universal, NC, but not T-type. I have neither an example nor a proof against it. With HC it can't exist [7].

## Weak points
- [7] quotes the whole Round 2 theorem. NC is used for procedures with fresh partners, the reading principle 4 needs.
- NC in T2/T4 concerns the laws available there. If every symmetry of the bodies counts as a law, NC fails there as in T.
- [4]: if only an odd power of a contact records from every start, the strong link must be shown for that power.
- [5b], [5c] use real and complex matrices openly.

## From memory only, not checked
- Real imitation of complex quantum theory: Stueckelberg 1960; several labs: McKague, Mosca, Gisin 2009.
- Network result: Renou and others, Nature 2021, real bound about 7.66 against 8.49; experiments 2022 (Chen and others; Li and others). My setting is theirs; the short proof of the perfect case may be known.
- Later papers (about 2025) argue that real-number theories with another rule for combining systems give all quantum predictions. The product rule is therefore a real assumption.
- Bell tests without the main loopholes: 2015 (Hensen; Giustina; Shalm, each with others).
- Spheres that are groups: 1, 2 and 4 numbers, standard. T, T2, T4: I don't know them from the literature.

## Next step
Have a critic attack [2] and [7]. If [7] stands, its heart is short enough for Lean: HC and odd m give `Record`; then `Full.six` can be used. Then ask whether "m odd" can be replaced by something an inside observer can test.

**Later correction (second task):** the strong-link hypothesis of section 4 (result 4) was asked of a contact that records from every start; no quantum contact does. The right version is F1 in PROOFS2.md, section 2.
