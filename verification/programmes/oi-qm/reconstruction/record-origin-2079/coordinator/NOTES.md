# Coordinator's own first attempt (05:05 to 05:09 UTC, before any investigator's return)
**CO-1 (axis), Lean `CO/Axis.lean`.** Principle 1 only. If the number of cell parameters is odd and a symmetry V of the cell keeps orientation (determinant > 0), V fixes a sharp state. So with principle 3 and b, e: "odd + V keeps orientation" gives d. No roundness, no turning, no blank start is used, so nothing is circular. V keeps orientation if the change it makes is something done twice, or can be built up from nothing. Price: "odd" must now come from somewhere else, because Round 2 derived it from the half turn, which uses w.

**CO-2 (mutual contact).** Say the contact is *mutual*: exchanging the two cells gives the same contact, apart from one-cell symmetries before and after:
 s g s = (A2 x B2) g (A1 x B1), s = exchange.
Claim: principle 1, b and mutual imply d. Principle 3, c and e aren't used.
Proof. Let R(x), L(x) be the states of the recorder and of the cell in x. R(g x) = L(s g x) = L((A2 x B2) g y) = A2 L(g y) with y = (A1 x B1) s x, and L(y) = A1 R(x). By b, e_a(L(g y)) = e_a(L(y)). So e_a(A2^-1 R(g x)) = e_a(A1 R(x)) for every pair state x. Take w = A1^-1 a, z = A2 a, both sharp. If R(x) = w, the right side is 1, so A2^-1 R(g x) = a, that is R(g x) = z. In particular a x w and a' x w both leave the recorder in z. This is d. QED
Plain wording: "Two cells of the same kind are in contact. Nothing in the contact marks one of them as the observer." Or weaker: "the contact leaves the statistics of one question unchanged on EACH side."
Classical bit: a mutual contact that records doesn't exist there. If each side keeps its question, nothing is recorded.
Real bits: the contact without a blank start must be one-sided.
Known relative: symmetry of control and target (Lee, Selby 1510.04699, in READ/LITERATURE.md).
Doubt: given all other principles, d leads to quantum theory, and there every such contact is mutual. So test 3 ("not equivalent given the rest") can never be passed by a true and sufficient premise. The test must be read as: not equivalent by a short argument from the record requirements alone.
