# OWN5 (written before opening C4)
K5.1 TRUE. Own proof. w± = T(x±.r0). (w+ + w-)/2 = (a1.r1+a2.r2)/2 (centre of disc, mixtures). Z=±1 and e agree for certain in the mean, hence in each w±: <Z e>=1.
 F(pair)=mean of X after R_u, affine; on products F(a,b)=f0(b)+a_x f1(b)+a_z f2(b) (disc => 3 numbers; L => pair state is in the span of a.b, A finite-dimensional, so B's size doesn't matter).
 F(w)=<X f1>+[F(a1,s1)+F(a2,s2)], s_i = unnormalised device state conditional on reading Z=±1 on A. s1 is a component of r1; R_u(a1.r1)=a1 extreme => R_u(a1.s1)=a1 => F=0. Same for 2. So <X f1>_{w±} averages to ±V.
 g=f1=[F(x+,.)-F(x-,.)]/2 is a legitimate record: fresh A' in x± by a coin, run R_u on (A',B), read X, flip for x-.
 CHSH=2cos t<Ze>+2 sin t<Xg>: max 2sqrt(1+V^2). Upper: record b gives vector c_b in the disc: |c_e+c_g|+|c_e-c_g|<=2sqrt2 (needs W conditional on records).
 Premises used silently: (i) the product a1.s1 with a CONDITIONAL device state is a possible state, and R_u acts on it; (ii) fresh A' beside the used device while the first A is away and still correlated; R_u acts then as on an uncorrelated pair (three-member situation); (iii) coin + flip; (iv) first A and A' are the same kind; (v) mixtures respected also for conditional states; (vi) x-knob of A alone, or X_t as a reading in its own right.
K5.2 TRUE: <Ze>=1-2eps in the mean of w±; |x|<=sqrt(1-z^2)<=sqrt(2(1-z)), concave => correction <= sqrt(2 delta); one of w± reaches the mean value.
K5.3 plausible. Without U: measure-and-copy, S<=2. Without W: stabiliser-type toy bits with x,y,z readable (local, L,R,U hold). Without L: needs an example.
K5.4 unclear before seeing definitions. Without W on conditional states, the upper bound fails (c_b not in the disc), so S=4 isn't excluded.
Judgement: entanglement sits in R+U for x± (V>0): by K1.11 that already forces non-divided states. What is new is the step to Bell violation, through L and W: local tomography turns undoing into a device record.
Shared noise: a click whose noise is also used by A's outcome makes the pair (A',B) or (A,B) non-product; excluded by "fresh A" = product state + L.
