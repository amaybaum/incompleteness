# Records + "a fully known cell has no hidden link" => hidden pair numbers feel only orientation (coordinator)
## Setting
As in R7: (Q), (Rec). Two cells 1, 2 of a pair may have further ("hidden") numbers H that no joint local reading shows; H = 0 on products. (Rec) is used for a cell that is linked: the contact is with cell 1 only, so
 (off) partner in w: the whole pair stays as it is; (record) partner in r or r': as in R7, and the joint statistics of e_a with any reading of cell 2 are unchanged.
(CU) If cell 1 is in a sharp state, the pair is the product of that state with a state of cell 2 (so H = 0).
## Theorem R8. The half turn S_a of cell 1 multiplies ALL hidden numbers of the pair by -1. Hence an even number of half turns, that is every turn, changes no hidden number.
Proof. Partner in r, result f=yes: cell 1 is certainly in a, by (CU) the pair is a ⊗ b1; f=no: a' ⊗ b2. So after the record H = 0 whatever it was: D_a H = 0. S_a = E_{w'} = E_r + E_{r'} - E_w = 2D_a - 1 on the whole pair, so S_a H = -H. Two half turns: H -> H. They generate all turns (R7). QED
So clause 2 of "nothing covert" (a turn of one cell changes no further number), i.e. the old condition C*, is a conclusion.
## Corollary. Add: (N1) a one-cell procedure that does nothing to a free cell does nothing to a linked one.
If d is odd, there are no hidden numbers at all: pairs are fixed by joint local readings.
Proof. d odd: choose d perpendicular questions a_1..a_d. The product of the d half turns multiplies the axis i by (+1)(-1)^(d-1) = 1, so it does nothing to a free cell. On H it is (-1)^d = -1. By (N1) H = -H = 0. QED
If d is even, a half turn reverses orientation (determinant (-1)^(d-1) = -1) and hidden numbers are exactly numbers that change sign with the orientation of either cell. d=2: x1x2, y1y2 visible; hidden y⊗y. OK for the real pair.
## With a reversible record contact and a pair stays a pair
d odd: local tomography is a conclusion, so d=3 and n complex quantum bits (R5). d even: C* and clause 1 give d=2, the real pair (K2 2.12), and n real quantum bits (D3, R7/ADD). So:
**(Q) + (Rec, reversible, every question, linked cells too) + (CU) + (what looks like nothing is nothing) + (a pair stays a pair) => for n>=3 exactly n real or n complex quantum bits.** No premise on local tomography, C*, roundness, turning, numbers, continuity in time. "Odd or even" = three sharp questions or not.
## Checks
Complex pair d=3: H empty, S = phase flip. Real pair: S_z = Z⊗1, y⊗y -> ZyZ⊗y = -y⊗y. ok. Quaternionic pair with qubit cells: |0>(|0>+j|1>): cell 1 sharp, H not 0: violates (CU). ok. Private sign bit s per pair (K2's NC0 world): product with s: H = s-odd numbers; (CU) fails if s survives a sharp cell. ok. Complex pairs read in discs: |0>⊗|+i>: visible (z,0), cell 2 looks like the centre; hidden y2 alone is a one-cell number: excluded since the cell's body is the disc by definition.. then CU is violated by |0>⊗|+i>? H includes 1⊗y: not 0 there. ok.
## Weak points
(CU) is a clean statement but it is the place where hidden numbers are cut; it is a theorem under local tomography, not the converse. (N1) and clause 1 say "nothing covert". Is H = 0 on products a premise? It's the choice of coordinates: H = deviation from the unique ... needs: the product state is determined by its cells (independent preparation), and H linear.
