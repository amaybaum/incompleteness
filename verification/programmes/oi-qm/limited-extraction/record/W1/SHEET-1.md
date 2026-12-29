# W1 sheet 1 (before any program). Start 12:57:59 UTC
Rule Q ("spring ring", F2 written on top of F4's exact core). Particles i, whole-number positions x_i (vector), p_i = x_i(t+1)-x_i(t).
Bond bit b on an ordered pair (i,j) and a type a (fixed offset vector); stretch e = x_j-x_i-a, e+ = same one step later. Heat H_i >= 0 owned by i.
Step = M after T.  M: p_i += e+ , p_j -= e+ for every bond (new positions), then x moves by p.
T: pair is a candidate iff exactly one of e, e+ lies in the box |.|<=w. A particle in two candidates blocks both. V = e.e+ - w^2.
 bonded and H_i+V>=0: bond removed, H_i += V. Not bonded, both have <2 bonds, H_i-V>=0: bond made, H_i -= V.
Expected (paper): 2E = sum p^2 + sum_bonds(e.e+ - w^2) + sum H exact; momentum exact; one-to-one; energy bounded below.
T1 every state of a small box, 3 particles: forward then inverse = identity; no two states share an image; E,P exact. Refute: one exception. Controls: (a) heat not updated -> E must fail; (b) degree limit tested only on breaking / conflict rule dropped -> one-to-one must fail.
T2 kick d on any one particle of a resting body N=2..8: max stretch <= d expected; d<=w never breaks, d=w+1 breaks (H=0). Refute: a break at d<=w.
T3 one law, one kind of start: chain (medium) + gap + body, all H=0. Pulse D sent down the chain; does the body end up apart from the medium and moving? Reverse: moving body hits resting chain: wave in the chain afterwards? Controls: no pulse; no body; bonding off. Refute: no case in scan.
T4 gas, no bonds, random start: do bonds and bodies of >=3 appear? Control: bonding off.
T5 plain F4 with rounded smooth pair force, 2-d, 7-particle body: energy error against size, step tau, cells per length R. Expect growth like rms noise 0.29/(R tau) per kick, steady heating ~ steps*sigma^2 per particle; refute: no dependence on R. Also 2-d sheet pulse on a body: controls as T3.
