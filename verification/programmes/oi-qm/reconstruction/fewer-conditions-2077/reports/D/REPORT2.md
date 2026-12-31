# D, second stage
Own work on paper, not criticised yet; exact programs check4.py, check5.py; Lean D2.lean (clean).

| No. | Result | Label | Standing |
|---|---|---|---|
| E1 **UNEXPECTED** | **The quaternionic pair at d=3 can't have a third cell.** Its law e^{jt} turns over both balls (y -> -y) at t=90 degrees. On (Bell state of 1,3)×(cell 2), the singlet reading on 1,3 then has **probability -1/2**. Premises: IC, C1p for the pair, overlapping pair laws, readings >=0. One quaternionic pair among three is enough | Necessity | Proof, exact check |
| E1' | General form, d=3: no pair law may act on products as (improper map of ball 1)×(any orthogonal map of ball 2). This also excludes antiunitary pair laws, with no continuity premise | Necessity | Proof |
| E1'' | B's Theorem J premises + d=3 + third cell: pairs are complex. **Local tomography becomes a result**; with D4: exactly n quantum bits, without C*, C*half or Scr | Uniqueness, conditional | Proof, resting on Theorem J |
| E2 **UNEXPECTED** | **At d=2 the aim is false.** Real, complex and quaternionic pairs all have consistent worlds with any number of cells. Each pair can even own its private imaginary unit; then a cell also looks complete to every new partner | Counterexample | Construction; key traces checked |
| E3 | One mild premise removes the last two. **LL**: a pair law that leaves cell 2 alone, whatever its state, acts on cell 1 as a map of the ball onto itself. Then only real (d=2) or complex (d=3) pairs remain | Selection, conditional | Proof |
| E4 | CU doesn't follow from C1p+IC: three real bits plus one triple contact with a hidden unit; all pairs are exactly real, C1p holds even for three cells | Counterexample | Construction, exact check |

## Answer to the aim
"With a third cell only real or complex pairs remain": **true for d=3 (complex only), false for d=2, true for both with LL.** Local tomography is then needed for nothing but the choice between real and complex. At d=3 it isn't needed at all.

## Attack
- E1 needs that pair 13 can prepare and read a Bell state and that laws of 12 may act while 1 is linked to 3. Drop the last and the quaternionic pair survives. That is the real content: the law must stay harmless on a linked cell (what quantum theory calls complete positivity).
- E1'' inherits strong symmetry and C2p from Theorem J, and its citation of Barnum-Hilgert. It isn't a proof from fewer principles. Without strong symmetry, private-label worlds at d=3 (first stage, three-label world) still show that numbers can be hidden; C2p removes those with uncorrelated labels (B).
- d is put in by hand: 3 needs a reason (T19's readable energy, or C*_3).
- LL is violated by the worlds of E2 only through laws like exp(t X J). Its physical sense is good (nothing leaves a cell without a partner taking part), but it isn't derived.
- E4 uses a genuine contact of three. With pair laws only, CU is open.

## Lean (D2.lean; propext, Classical.choice, Quot.sound)
(a) `unnoticed`, `noticed`, `cstar3`: for any sets of pair states, pair readings and cell directions. Assumed: product rule for readings on r×c, even mixtures, reading of the opposite state, some reading x separating the directions c and c'. Conclusion: if unnoticed turns change nothing, pair readings on which two pair states agree locally agree always. Not in Lean: that such states come from a law.
(b) `bessel`, `average`, `step1`: any dimension, any finite list of results, any rational weights: (u.Tb)²+(v.T'e)² <= 1 from "A in the ball given both results". `finish`: S²+S'² <= 8 from these, with the two Cauchy bounds as inputs (`cauchy`, `basis` in D.lean). So D1 isn't one closed Lean theorem: existence of principal bases, the best partner directions and real (not rational) numbers stay on paper.

## Known (memory)
Quaternionic theory's trouble with composites and transposition not being completely positive are well known. Real/complex/quaternionic theory with a shared unit resembles the "ubit" idea (Aleksandrova, Borish, Wootters). I know no source for E1 as a third-cell test, private units per pair, or LL in this use; to be searched.

## Next step
Replace strong symmetry: show that at d=3 C1p+C2p, IC and overlapping connected laws leave only the complex pair. E1' removes one whole class of laws without it.
