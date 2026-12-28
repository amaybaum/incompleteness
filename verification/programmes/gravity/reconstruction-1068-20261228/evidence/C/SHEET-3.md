# Sheet 3: stiffness that depends on the content (world W3)
- Cell states as W1. Energy sum [p^2/2 + Y(fbar)(f_{n+1}-f_n)^2/2 + mu^2(1-cos f_n)], fbar = mean of the two neighbours, Y(f)=1+e(1-cos f). Rule = Hamilton equations. Spacing 1. Reach one cell. Reversible, nonlinear.
- The same constituent carries waves and kinks. Change of interaction: e. Quiet starts; one kink pushed by a weak uniform force F, then left free.
- Observer sees kink position and waves. Distance in cells, time in wave periods. Radiation is discarded.
- Paper formulae (written before any program): wave speed^2 u0=Y(0)=1. Kink rest: M=int sqrt(2UY), M*=int sqrt(2U/Y); c_in^2=M/M*. Top speed^2 of free kinks = min(1, min Y).
  e=+1: top speed 1 at finite momentum P_max=2pi sqrt2 mu = 8.89 mu; e=-0.4: top speed sqrt(0.2)=0.447; e=0: v=P/sqrt(M^2+P^2), M=8mu.
- Test: mu=0.1; force until P=18 mu, then free. Decision: after release the e=+1 kink is not faster than 1 (+1 %), e=-0.4 not faster than 0.447 (+3 %), e=0 agrees with formula to 2 %. Low-momentum slope P/v agrees with M* to 3 %.
- Supplied: Hamiltonian law, mu<<1. No metric.
