# D5 proofs
## Setting
K convex compact in R^2, U_t (t>=0) one unchanging affine semigroup, U_tK in K (R1's T1, T2). x reading in [-1,1], x_t=x after waiting t.
 C(e,T): some state has x_T>=1-e, some has x_T<=-(1-e). This implies the same at every earlier t (take U_{T-t}k). So only the LAST time needs testing.
 G(g,s): |x+x_s|<=2-g and |x-x_s|<=2-g on all states.

## A. Contrast after m half turns fixes damping and shape
Let the linear part have eigenvalues -gamma±i omega, omega>0, m=floor(omega T/pi)>=1. Then
 (1) gamma/omega <= ln(1/(1-e))/(pi m);
 (2) with rho=(1-e)^(2/m), in suitable coordinates: disc of radius rho ⊂ K ⊂ disc of radius 1, and U_t = rotation by omega t times exp(-gamma t). Deviation from a disc <= 1-(1-e)^(2/m), about 2e/m.
 e=0 and m>=1: exactly a disc and exact rotations. No infinite time is needed.
Proof. For d a difference of two states and l the linear part of x: l(U_{t+pi/omega}d)=-q l(U_t d), q=exp(-pi gamma/omega). Half the largest difference of x_t is C_t<=1, so C_T=q^m C_{T-m pi/omega}<=q^m; C_T>=1-e gives (1). Origin at the fixed point, units with the farthest state at radius 1: within one turn its orbit has a point of radius >=q^2>=rho in every direction; the hull contains the disc of radius rho. QED
Finite worlds. A time-independent law on n hidden states has gamma>=omega tan(pi/n), so it survives only if n >= pi/arctan(ln(1/(1-e))/(pi m)), about pi^2 m/e. With e=0, m>=1 none survives. With pulses timed from outside the clock must be counted in n (K1.7).

## B. That it turns at all
If contrast C(e,T) holds, G(g,s) with s<T/2, and g > e+(sqrt(e)+91 s/(T-s))^2, then the eigenvalues are complex and omega T>pi. (So A applies with m>=1.)
Proof. Suppose real eigenvalues, or omega T<=pi. Put T'=T-s, k with x_{T'}(k)>=1-e, D(t)=1-x_t(k)>=0, D<=2. D'=h has the form R exp(-gamma t)cos(omega t+phi) (or the real analogue).
 Curvature. Let |x_t|<=1. For omega T'<=pi: if the zero p of h before T' has T'-p<=T'/4, compare with the mirrored stretch before p, where |h| is larger by the damping, and use concavity of the sine; otherwise use the stretch [7T'/8,T']. Either way |h(T')|<=16(change of x)/T'<=32/T'. The same for h' on half the interval: |x''|<=4096/t^2. For real eigenvalues the literature inequality for exponential sums (Borwein, Erdelyi: |f'(t)|<=3/t for constant plus two exponentials) gives less, 36/t^2.
 So |D''|<=M=16384/T'^2 from T'/2 to T. D>=0 gives D'(T')<=sqrt(2eM). Taylor: D(T)<=(sqrt(e)+s sqrt(M/2))^2, sqrt(M/2)<91/T'. Then x>=1-e and x_s>=1-(...)^2 hold together on U_{T'}k: x+x_s contradicts G. QED
The constant 91 is crude. For e=0, small s/T, the numerical optimum on a grid is 2.2 (1.0 for real eigenvalues), i.e. the order (s/T)^2 is right; not a proof.
**The condition on s/T can't be dropped.** World: orbit x(w)=w(2-w), w=(12/5)exp(-rt), K = hull of ± this orbit (and 0). Two real rates r,2r; irreversible; never turns; not a disc. Exact: x reaches +1 and -1 at T (w=1), so contrast is perfect up to T; for s=0.63T |x±x_s| stay <=2-g with g=0.136. All R1 premises hold up to T with e=0, conclusion false.

## C. Contact with joint sharpness 1-e at time T
Assume the pair body IS the real two-qubit body, V=V_T positive on it with V(1)=1 (no preferred state), and for all directions a,b some state has e_a and e_b jointly true with probability >=1-e after V.
 Let r_P=|V^*P|^2/4 (fraction kept, 1 for a reversible law) for the 8 locally visible numbers P. Then
   (1/2)[sum over 4 single numbers (1-r_P)] + (1/4)[sum over 4 correlations (1-r_P)] <= 4-4(1-e)^2 <= 8e.
Uniform damping of the visible numbers by lambda: lambda^2>=(4(1-e)^2-1)/3, loss <= about 4e/3. So damping rate*T above about 4e/3 is excluded.
Proof. F=V^*(e_a x e_b) has an eigenvalue >=1-e, so |F|^2>=(1-e)^2. Average over a,b on the circles: cross terms vanish, a_i^2 averages 1/2: mean|F|^2=(1/4)[1+(1/2)sum r+(1/4)sum r]. Every r_P<=1, as V and V^* are positive and unital. QED
The strength c of the correlation is not needed here: damping of visible numbers is bounded with or without it. The unseen number Y is covered only as far as the contact turns it into visible ones during T.
No general body: for unknown bodies I have no explicit bound (A4's dichotomy is exact only). Smallest damping an experiment can exclude scales as e/T. World passing every finite test: ideal contact plus uniform noise of strength <=4e/3 up to T; it is irreversible.

## D. Certification list (cell + C4)
Measured: e, T, m (half turns), s, g; record error eps (each of two inputs), undoing deficit delta (|z| returned), restored coherence V.
From A, B: eta=1-(1-e)^(2/m). Write x=k+alpha*(unit coordinate). K between the discs gives alpha>=1-e+|k|, alpha*rho<=1-|k|, so |k|<=(eta+e)/(2-eta). Settings are waits up to a quarter turn, so each differs from the ideal disc reading by at most
   z = |k|+max(1/rho-1, 1-(1-e)rho^(1/4)), about 1.5e+eta.
   **CHSH >= 2 sqrt((1-2eps)^2 + (rho V - sqrt(2(delta+10 eta)))^2) - 4z** (bracket >=0).
Standing. eta=0: C4's proved error form minus 4z (CHSH has four correlations, each off by <=z). eta>0: to first order; choose the four inputs at radius rho so that their even mixtures coincide exactly; the terms rho and 10 eta are my allowance for states missing between the two discs, ARGUED, not proved.
Example: e=0.01, m=100, s=half a half-turn (quarter turn), g=0.55, eps=delta=0.01, V=0.95: B's condition holds even with 91; eta=2.0e-4; damping ratio <=3.2e-5; n>=98201; CHSH>=2.46. With all errors 0.02, V=0.90, g=0.5: >=2.23. With 0.03, V=0.85, m=60: 2.01, and B's crude condition fails there (turning must then be seen directly). With 0.05, V=0.8: 1.69, nothing follows.
