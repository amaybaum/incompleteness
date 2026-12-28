# SHEET-3: surface-medium world (two versions a, b)
- Boundary sites i=1..n on a closed graph. State: contact number a_i>0 (real), conserved charge q_i, and weak signals (x,y): x distance from boundary, y its conjugate, y<0 ingoing. D = -x*y >= 0.
- Energy: H = sum_i h(a_i + s_i, q_i), h(a,q) = a + q^2/(2a) - this is a*eps(q/a), eps(r)=1+r^2/2... price eps - r eps' = 1 - r^2/2.
  Version a: s_i = D_i/K (energy knows signals only through the contacts they would add).
  Version b (control): H = sum h(a_i,q_i) + k0(q_i/a_i) D_i with k0(r) = 1/(1+r).
- Motion: Hamilton's equations for (x,y); a_i, q_i fixed while a signal is outside; when x<1 the signal is absorbed with a_i changed so that H is unchanged (q unchanged). Local, finite range, H>=0 conserved, H is the generator of the clock: that is why it's the energy.
- Afterwards a and q spread evenly over sites with totals kept (slow exchange between neighbours); released energy goes to a heat store.
- Area A = sum a_i. kappa = measured e-folding rate of x per unit time. Observer outside sees x until absorption.
- Family: (A, Q): two parameters. Work term Phi dQ, Phi = dh/dq.
- Known weakness: a_i is a supplied number of contacts, not a surface in the lattice; the coupling in version a may be equivalent to the conclusion.
- Test fixed now: K_eff = dE/(kappa dA) at fixed Q, for many (A,Q), first order; second-order remainder and its sign. Sign +.
