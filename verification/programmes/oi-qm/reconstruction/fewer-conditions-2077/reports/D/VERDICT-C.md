# D as critic of C, stage 4. OWN-C.md was written first; then C/REPORT4.md, R6 and R7 were read.
| Item | Verdict | Exact change |
|---|---|---|
| c1 | **CONFIRMED** | Say "affine symmetry" and "angle and orthogonality in the invariant inner product of K". The half turns generate a dense subgroup of SO(d) for d odd, of O(d) for d even (determinant (-1)^(d-1)); all of SO(d) is reached in the limit either way |
| c2 | **CONFIRMED WITH CHANGE** | Normal form right, both directions. Add for Q²=1: "the one-cell corrections are allowed laws and the contact may be repeated" |
| c3 | **CONFIRMED, and stronger than C states** | Neutral at the same w up to one-cell maps is enough; "does nothing when the answer is yes" and Q²=1 aren't needed. Needed: g'∘g⁻¹ is nonnegative on products |
| c4 | **No contradiction; number CONFIRMED** | -50927/273800 = -0.18600 with my own gate code at C's readings |

**c1, what carries it.** All symmetries fix the centroid, so all lines meet there. Two half turns make a turn by twice their angle. Induction over dimensions: rotation groups of two different hyperplanes generate the whole rotation group. My proof and C's are the same. Without the irrational angle it's false (finite groups, bodies that aren't round).

**c2, what carries it.** (i) A pure cell forces a product. (ii) Nonnegativity gives |x-part|² <= (1+b'.b)(1+b'.Ub), which vanishes in two places; so the x-part lies in aut ∩ aut·U. (iii) The record excludes the coefficient of 1; invertibility gives a fixed w, and only one. (iv) Exchange the cells. C's text is sound at each step.
The gap: C gets g²=1 from g² applied to x⊗(1+y), but g there is already the *corrected* contact L∘g. If the correction L isn't itself a law, only g, g², ... are known to be nonnegative, not (Lg)². From g and g⁻¹ alone I get Q²=1 for d1=3 or d2=3; I have neither proof nor counterexample beyond that. With free turns the gap is empty; in "no turn assumed" it must be stated. One ready state r is enough (-r follows by linearity).
Converse: for a=cz+sx and reading c'z+s'x' the Q-term is at most |x'_perp||y'_perp|, because Q is antisymmetric. So each probability is a mixture of ordinary two-qubit CZ values, hence >=0.

**c3, second proof (shorter, own).** Let h=g'∘g⁻¹. Its one-cell corrections all stand outside, so they don't matter. With partner w, h leaves cell 1 alone; with partner -w it turns cell 1 by twice the angle of z,z' in their plane and fixes the complement O (dimension d1-2). So each pure v in O stays pure, and h(1⊗y)=½(S+S')y + v⊗½(S-S')y for some maps S, S' of cell 2. The part of h(1⊗y) on O would have to point along v for every v in O. If dim O>=2 it is zero. Directly, h(1⊗y)=g'(z⊗y)=cos·1⊗y+sin·Q'(p'⊗y), and Q'(p'⊗y) is a nonzero element of O⊗Y. So dim O<=1. From c2, d1=2 is impossible (Q would be 0). Hence d1=3. QED
C's own proof of Theorem 8 is also right: I checked the contraction, |ζ|<=s and the length count. It uses Q²=1 and so inherits the c2 premise. With my proof the gap doesn't touch c3.

**c4.** In T_m only z is recordable, and the allowed cell laws keep the line of z. The two contacts of c3 don't exist there, so c3 and R6 agree. They say the same thing from two sides: a second recordable axis is what fixes three.
Ring: contacts 12, 23, 13, start three times (0; 3/5,0,4/5,0), all three readings (0; 0,12/37,0,-35/37): exact value as stated. T_m gives +0.2435 there. My own search: lowest -0.1874 for the new contact, 0 for T_m (floating point). g²=1 exact.
The ring excludes this one Q only. "A ring leaves only J⊗J2" is open, as C says.

**Most serious objection.** c3 rests on local tomography for the pair (k=0) and on one common neutral state w for two different contacts. The second is a real physical premise: the same partner setting must switch off both recordings. It should be listed as such. Known? (memory) c1: standard group theory; c2, c3: I know no source. Lean: none used here.
