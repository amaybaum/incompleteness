# OWN5 (written before opening C4)
K5.1 TRUE. My proof. w_+-=T(x_+-,r0); (w_+ + w_-)/2=(a1 r1+a2 r2)/2.
1. Phi(w)=X-mean after R_u is affine on pair states. A has 3 coordinates (1,Z,X), so by L every pair state is a finite linear combination of products a x beta with beta = B's states conditional on A's outcomes; hence Phi(w)=E[p0]+E[Z pz]+E[X px], where Phi(a x beta)=p0(beta)+a_z pz(beta)+a_x px(beta). Works for B of any dimension.
2. px is a device record: fresh A in x_+ or (coin) x_-, run R_u, read X, flip sign in the second case: value (Phi(x_+,b)-Phi(x_-,b))/2=px(b). Call it g.
3. E[p0]+E[Z pz]=P(Z=1)Phi(a1 x beta1)+P(Z=-1)Phi(a2 x beta2). The beta1 of w_+ and w_- average (with weights) to r1; R_u(a1 x r1)=a1 has Z=1, so each R_u(a1 x beta1) has Z=1, so X=0 (disc). Same for a2. Therefore E_+-[X g]=Phi(w_+-). The average state has X=0 on a_i, so E_+[Xg]=-E_-[Xg]; both sizes equal V.
4. E[Ze]=1 in both (average 1). S(X_t,X_-t;e,g)=2cos t E[Ze]+2 sin t E[Xg]=2cos t+2V sin t -> 2sqrt(1+V^2).
5. Upper bound: A's state conditional on B's setting and outcome lies in the disc: K2.5 with roles exchanged. Uses W's bracket.
Not used: anything on r1,r2,B; equal Z counts; turns on B.
Own non-ball model: B = SQUARE (e,g) in [-1,1]^2, r0=r1=(1,0), r2=(-1,0): not even extreme points. T(a,r0): A=(a_z,0), B=(a_z,0), E[Ze]=1, E[Xg]=a_x, rest 0. R_u: (z,x)'=(z_A, E[Xg]); lies in the disc for every pair state whose A-states given g lie in the disc. V=1, S=2sqrt2.
K5.2 TRUE. Given A=a1 part, deficits d_j average <=delta, |X|<=sqrt(2d_j), concavity gives sqrt(2 delta). So half difference t>=V-sqrt(2delta); average of the two CHSH values (g->-g in w_-) gives the bound; the better of x_+,x_- reaches it. T must still leave a_i exactly intact.
K5.3 Plausible: W: toy bits; U: read-and-copy; L: memory hidden from local readings. The L world must satisfy U on fresh A as well.
K5.4 TRUE. Mixing silent choices is silent. Then K2.32.
Shared noise: excluded by W's bracket ("conditional on any record made elsewhere"), i.e. exactly my 6' phrased for A's readings. If A's click used noise that b also uses, A's statistics given b leave the disc. The LOWER bound doesn't need it for V>0? (It uses W for R_u's output and L.)
Entanglement: sits in R+U+L jointly (faithful record, coherence V>0 restored); each alone is harmless.
