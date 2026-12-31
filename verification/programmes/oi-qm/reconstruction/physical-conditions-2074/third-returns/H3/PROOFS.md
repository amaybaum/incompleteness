# PROOFS (H3)

## Setting (field form)
Two ports with fields a,b in R^d; psi=(a,b) in Omega. g sees L_g psi=ua+vb, h sees L_h psi=wa+zb; u,v,z and u-v z^-1 w invertible (so (L_g,L_h) is invertible).
**Known total (KT).** k(a) = click frequency of a detector put directly into port a; l(b) the same for port b. k and l are arbitrary functions, measured without the junction. KT: P_g(psi)+P_h(psi)=k(a)+l(b) for every psi in Omega, attenuated and blocked ones included. In words: a run clicks at the outputs as often as it would have clicked in port a or in port b. No square is mentioned.

## Lemma A (boundedness replaces continuity)
f bounded on a ball in R^m, D_xD_yD_z f(c)=0 whenever the whole cube lies in the ball. Then f is a polynomial of degree <=2.
Proof. B(x,y)=D_xD_yf(c) is additive in each small argument, independent of c, and |B|<=4M. B(x/n,y)=B(x,y)/n, so B is continuous at 0, hence bilinear. f(c+x)-f(c)-B(x,x)/2 is additive and bounded, hence linear by the same argument. []
P>=0 alone is not enough: g(s)=f(s)^2 with f additive and discontinuous. The upper bound 1 does the work.

## F1 (sharp law on a limited region)
Omega = closed unit ball |a|^2+|b|^2<=1 (or any connected open set containing 0). 0<=P<=1, KT, no clicks when nothing is sent. Then P_g(psi)=psi^T Q_g psi and P_h(psi)=psi^T Q_h psi on ALL of Omega, Q>=0. If every psi with |psi|=1 surely clicks, then Q_g+Q_h=1: P=|psi_g|^2 with total exactly 1.
Proof. Interior: around each c small sources X in ker L_h, Y in port a, Z in port b give any three small increments at g. Lemma 0 (H) with KT: third differences vanish locally. Lemma A: P_g is locally a polynomial of degree <=2 in psi; Omega's interior is connected, so it's one polynomial. P_g(0)=0 is a minimum, so there is no linear part. Same for h.
Boundary: let s=L_g psi0. If s=L_g psi with |psi|<1, done, since g depends on s only. Otherwise psi0 is the shortest solution, so psi0=L_g^T w0=(u^T w0, v^T w0), w0!=0. Both components are nonzero, and psi0 is not orthogonal to ker L_h, as ran L_g^T and ran L_h^T meet only in 0. So there are small X in ker L_h, Y in port a, Z in port b, each with negative inner product with psi0. The other seven corners of the cube are interior; the third difference fixes g(s) by continuity of the same polynomial. []
Total: Q_g+Q_h is a quadratic form equal to 1 on the sphere, so it's 1. []

## F2 (KT can't be weakened to full beams)
d=1, s=(a+b)/sqrt2, t=(a-b)/sqrt2, P_g=s^4, P_h=2t^2-t^4. All in [0,1], zero at zero field. Total = a^2+b^2-2ab(1-a^2-b^2): exactly 1 on all full beams and exactly right when either port is blocked. Yet three sources 1/3 give I3=4/9. Only beams attenuated in both ports betray it: (1/2,1/2) gives 1/4, not 1/2. []

## F3 (source form)
V: real vector space of source settings (order-free, cancellable, adjustable strength). K in V: allowed configurations. U in K balanced (lambda U in U for |lambda|<=1), with sums of up to four elements of U in K. Assume 0<=P_g<=1 on K, P_g(0)=0, and T6's premises only where all configurations involved lie in K:
 (total) for p in port a, q in port b: T(c+p+q)-T(c+p)-T(c+q)+T(c)=0;
 (imitation) in contexts c in U, r,s,t in U have imitators d (dark at h), p, q with all eight c+subset sums in K and the same g-values.
Then there is a real-linear psi:span U->H (real Hilbert space) with P_g=|psi|^2 on U.
Proof. The eight configurations suffice for T6 (Lean `local_pair_rule`). B(s,t)=D_sD_tP(0)/2 is biadditive on U/2 and extends uniquely to span U by B(s,t)=n^2B(s/n,t/n). P-B(s,s) is additive near 0; P(+-s/n)>=0 for all n kills it and gives B>=0. This gives an additive psi. For real lambda, |lambda|<=1/n: n lambda s in U, so |psi(lambda s)|^2=P(n lambda s)/n^2<=1/n^2; so psi is continuous along rays, hence real-linear. []
Covering step: if c is one corner of an imitated cube in K whose other seven corners already obey the law, c obeys it. So the law holds on everything reachable in this way. In F1 that is the whole closed ball.
T9 doesn't apply: ns leaves K.

## F4 (one laboratory, one click per run => quantum correlations)
Premises, each once:
 1. Bob's allowed beams are the closed unit ball of ports a,b in the field form of F1 (or F3 with full reach).
 2. For every setting y and outcome b, "b" against "not b" is a junction of F1 type: it mixes both ports, and "not b" can be kept dark.
 3. One run gives at most one click; 0<=P<=1; nothing sent, no click.
 4. KT, the port detectors' k,l being the same for all y (they refer to the ports, before y is chosen).
 5. Full beams (|psi|=1) always click, and only full beams arrive.
 6. Alice's (x,a) reaches Bob only through the arriving beam; its distribution doesn't depend on y; ensembles average affinely.
 7. Silence: the symmetrised products of Bob's effects have, summed over a, the same mean for all x (all such products).
Conclusion: P(b|y,psi)=psi^T E_{b|y} psi, 0<=E<=1, sum_b E_{b|y}=1, and p(ab|xy) is quantum (tensor product, finite d).
Proof. 1-5 and F1 give E; the total form is k+l, the same for all y and all outcome groupings, and equals 1 on the sphere. This is C2's B1,B2 with G=1. 6,7 are its B3-B5; use C2 T1. []
Two settings, two outcomes, only T=(F0F1+F1F0)/2 silent up to delta: S<=2sqrt(2+delta) (C2 T3).
Consistent and sharp: d=1, F0=(Z+X)/sqrt2, F1=(Z-X)/sqrt2 (both mix the ports); Alice sends an eigenvector of Z (x=0) or X (x=1), a = which. Unit beams only, total 1, T=0, all silent, each |E|=1/sqrt2, S=2sqrt2.

## F5 (integer fields, |a|,|b|<=N)
g sees a+b, h sees a-b, KT on the box, N>=1. Cubes with X=(1,1) (dark at h), Y=(1,0), Z=(0,1) reach every n from -2N to 2N-4 as base, so the fourth-order recurrence of H's T2 holds on all of [-2N,2N]. So the solutions are the same as on Z: quadratic plus delta(-1)^n (-delta at h). (Solution dimension 7 for N=1..8 by exact elimination.)
With P>=0 and P_g(0)=P_h(0)=0: |delta|<=alpha/2. Averaging the total over the four corners gives 4 alpha N^2<=1. So
   |I3| <= 8|delta| <= 4 alpha <= 1/N^2, attained: P=(n^2+-(n mod 2))/(4N^2).
Relative: against the full-beam total 1 it's 1/N^2; against P of the same three sources of strength m it's of order 1/m^2 (4/10 at m=1, for every N).
Without "nothing sent, no click" there's no shrinking: P=(1+-(-1)^n)/2 has total 1 and |I3|=4.
**Bell on a shell.** One click per run with KT forces a common total: 2 alpha (a^2+b^2)=1, a^2+b^2=N0, for every arriving beam (symmetric law, no linear terms). There (a+b) mod 2 = N0 mod 2 is constant (Lean `shell_parity`). So every exceptional reading is its quadratic value plus a constant e_y, |e_y|<=1/N0. For readings F0=X,F1=Z, T=0 and the quadratic part obeys S<=2sqrt2; the constants add sum_y e_y(<A_0>+-<A_1>)<=2/N0. Hence S<=2sqrt2+2/N0.
C2's integer ensembles (S=10/3, 34/11) use totals 1,10 and 1,5,10 divided by each beam's own total; with one click per run and one law they aren't allowed. []

## F6 (corrections)
- H's Corollary 1a: "No Hilbert space was put in" goes too far. KT with a mixing junction is a generalised parallelogram law. The result is a representation theorem: it says lossless coherent mixing and the quadratic law are nearly the same thing.
- H2's T8c holds only if any number of copies of each source may be on together, with P>=0 for all of them. Counterexample with one copy (K2): k1^2+k2^2+k3^2+k1k2k3, k_i in {-1,0,1}.
- H's T1b (any number of outputs) needs unlimited field strength. On a bounded region it fails (H2's three-outcome example, I3=-1/9). Hence premise 2 of F4 is stated for "b" against "not b".
