# Proofs (D)
Notation: K cell body, c its centre, D = number of cell parameters, e_a question of a, a' opposite, T_a = directions t with e_a(t)=0 and total probability 0 (dimension D-1). "Hidden" = invisible to every joint reading of single cells.

## P1. If the recorder has no blank because EVERY sharp start is reversed, information must go into hidden numbers
**Hypotheses.** Principles 1 and 3; pair bodies as in the frame; a contact g with b and e; and for every sharp y the recorder afterwards is opposite for a and a': g(a x y)=a x Uy, g(a' x y)=a' x (Uy)'. **Claim.** For every t in T_a, t not 0, the vector g(t x c) isn't 0, but every joint local reading of it is 0. So the pair has at least D-1 hidden numbers. In particular with D>=2 "nothing hidden" excludes such a contact.
**Proof.** Take y sharp, s=Uy. The probability that after g(x x y) the cell says "a" and the partner "not s" is affine in x and is 0 at x=a and at x=a'. So it is 0 at c, an inner point of K, hence for all x. The same for "a'" and "s". So the partner's answer s leaves the cell in a (principle 1), the answer s' leaves it in a': cond(e_s) g(x x y)=e_a(x) a, cond(1-e_s) g(x x y)=(1-e_a(x)) a'. These are linear in x, so for t both are 0. The same for y', where s and s' change places. Averaging over y and y': cond(e_s) g(t x c)=0 for this s, and s is arbitrary because U is onto. The e_s with the total probability span all linear readings of a cell (if v has total 0, v=k(s-c) for a sharp s, then e_s(v)=k/2). So cond(q) g(t x c)=0 for every reading q. And g is one-to-one. QED
For the classical bit D-1=0: nothing to hide. That is where it drops out.

## P2. Without links no record can be undone
**Hypotheses.** Principles 1, 3; the pair body is the hull of products; contact with b, c, e. **Claim.** Impossible (D>=2). **Proof.** g maps extreme points of the body to extreme points, so for sharp x, g(x x r) is a sharp product and the cell is sharp afterwards. As in P1 with y=r the cell is afterwards in e_a(x)a+(1-e_a(x))a', which isn't sharp for sharp x other than a, a'. QED

## P3. World T_D: only d fails, as long as there are two cells (all exact, `triple.py`)
**States.** Three unit vectors A, B, C in R^D, D>=2; A, B belong to cells 1, 2, C to the pair. The state is fixed by the numbers M1=A C^T, M2=B C^T, M3=A B^T; pair body = hull of all these. Fixed unit vector z. Cell 1 shows M1 z=(C.z)A, cell 2 shows M2 z=(C.z)B; joint answers ("u","v") have probability (1+u.M1z+v.M2z+u.M3v)/4. With k=C.z this is linear in k and at k=1,-1 a product, so never negative. Product: x x y = (x z^T, y z^T, x y^T); bilinear.
**Contact for a.** R a turn with Rz=a. g: exchange A and C, namely A->RC, C->R^T A, B->B. On the numbers it is linear: M1->R M1^T R, M2->M3^T R, M3->R M2^T, and g g=1.
- b: a.(R M1^T R z)=z.M1^T a = a.M1 z. c, d: g(a x y)=a x y, g(a' x y)=a' x (-y) for every y. So every sharp start records perfectly and NO start except c is blank.
- a: every a. e: g is its own inverse. 1: K is the unit ball.
- 3: cell 1 sharp: the average of (C.z)A is a unit vector a, so in every part C=+-z and A=+-a with the same sign; changing all three signs changes no number, so C=z, A=a, and the state is a x (average of B). Same for cell 2.
- 4, 6 for free turning of A (a free turn that does nothing to A does nothing to the pair; half turn = quarter turn twice; D odd).
- No other law built from these has d together with b and c: laws are turns of A, B, C and exchanges. If no exchange, the partner's answer never depends on the cell; "A<->B" and all exchanges other than A<->C break b; A<->C makes the partner's factor C'.z = +-1 with opposite signs for a, a'.
- 5, f: only checked for two cells, where they say nothing. If C is common to n cells, g on cells 1, 2 also reverses cell 3: principle 5 fails.
P1 is visible here: t x c goes to numbers (1/2 M1 off the z column) that no joint local reading shows.

## P4. A helper cell supplies the missing blank state in the real world (Lean: `Helper.lean`)
Real bits, laws of a pair = real matrices with determinant +1 (the known world "d fails"). C_ij = "if cell i says 1, apply J to cell j", J=(0 1; -1 0). J turns the disc by 180 degrees: all sharp starts record, none is blank. Exact identity, 8x8 integers:
**C_23 C_12^-1 C_23^-1 C_12 C_13 = (controlled Z on cells 1, 2) x (nothing on cell 3).**
Controlled Z has the sharp blank start |0> and the perfect recording start (|0>+|1>)/sqrt2. So five contacts without a blank state, with a third cell in ANY state that comes back unchanged, also when linked, are a contact with a, b, c, d, e, f. With classical bits (NOT in place of J) the same word does nothing.
Lean covers both matrix identities and "controlled Z isn't the identity". Not in Lean: the reading as contacts.
**Abstract form.** Hypotheses: 1, 3; contact g(b x y)=b x y, g(b' x y)=b' x Vy with V V=1, V b=b', for control and target alike, with b, e, f, and a law on a pair whose first cell is sharp in b does nothing to the second even if that one is linked. Then for W=the word above: first cell b: nothing; first cell b': F on cells 2, 3 with F(b x y)=b x y, F(b' x y)=b' x y (follow the five steps). For sharp y, e_y stays certain at b and b', so for all x, and by 3 F(x x y)=B(x) x y, B a symmetry of K with b, b' fixed. So **b is always a sharp blank start of W. W records perfectly exactly if B carries some sharp r to r'.** Classical bit: B=1. Real bits: B=reflection, r=|+>. So d follows from the rest PLUS "B isn't trivial enough". Whether principles 1 and 3 give that is open; in T_D, g g=1 and no third cell is known.

## P5. World F: undoing works alone, not when linked
One and two cells: ordinary quantum bits, contacts CNOT_a. For n>=3 cells: states (rho, h), rho a density matrix, h a number with |h|<=m(rho)=smallest eigenvalue among all single-cell states (concave, so the body is convex). Everything local ignores h; products have h=0; regrouping keeps h; one global reading has probability (1+h)/2.
Principle 3: one cell sharp gives m=0, so h=0 and rho is a product. Linked contact: (rho,h)->(g rho,0).
**No contact that acts on the pair as g can be undone when linked.** A linear map that acts rightly for every local result is (rho,h)->(g rho, k h+l(rho)). If one-to-one on the body, it carries the segment over rho onto that over g rho: |k| m(rho)=m(g rho) for all rho. For rho=Bell pair x centre, m=1/2, but after CNOT cells 1, 2 are sharp and m=0. So k=0: not one-to-one. QED
Principle 4 (procedures): a half turn made of two contacts, done twice, does nothing to a free cell but sets h to 0 if the cell is linked to two others: 4 fails. In a world of only three cells it holds (partner + cell + one other: h=0 from the start).
**Remark.** f is principle 4 said for pairs: g^-1 g does nothing to a free pair; f says it does nothing to a linked one. If nothing is hidden, f follows from e and 5 at once.

## P6. World Q_eps: as close to quantum theory as you like, only e (with f) fails
Quantum bits, all density matrices, all turns; contact g_eps = CNOT_a followed, with chance eps, by a complete dephasing of the cell in the basis a, a'. b, c, d hold exactly (dephasing doesn't touch e_a or the recorder). For 0<eps<1 the only linear inverse multiplies the cell's off-diagonal blocks by 1/(1-eps): it gives a pure |+>|0> the eigenvalue -eps/(2(1-eps))<0. For eps=1 g isn't one-to-one. So no law undoes it, whatever eps>0.
