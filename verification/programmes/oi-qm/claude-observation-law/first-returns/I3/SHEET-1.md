# SHEET-1 (I3) exact checks on the released rule x+ = A x - x- (mod q)
Families fixed BEFORE testing, criterion in brackets: linear local field [released]; site rounding [paper's rounded rule];
bond rounding [smallest change that keeps an exact local balance]; reflect-if-not-divisible [exact quadratic energy];
two coupled fields [several species]; collision gas HPP [exact positive number and momentum, independent motive].
P1 balance. For y=Dx (D time shift or space shift), w=y+ x - y x+ obeys w_t-w_{t-1}+div J=0 cell by cell, J(n->n+e)=y(n)x(n+e)-y(n+e)x(n),
   for d=1,2,3, q=2,5,6,16. Control: rule with added x^2 term, or a wrong-sign J, must fail (q>2).
P2 no compact carrier. C_t(A) mod p has exactly 2 monomials for d=1 and always the 2d monomials T_j^{+-t} with coefficient 1 for d=2,3 (t<=16).
P3 beams. x=c(n_perp) f(n1-t), A_perp c=0, is exact mod q. Cut at half width h: centre line correct for all t<=h+1.
P4 reading = back-action. For every split of sites into C and R, rank(final R on initial C)=rank(final C on initial R) over F_p, all t.
   Control: a non-symmetric A must break equality in at least one of the trials.
Decision: any single failure of P1-P4 refutes the corresponding statement; a control that does not fail voids it.
