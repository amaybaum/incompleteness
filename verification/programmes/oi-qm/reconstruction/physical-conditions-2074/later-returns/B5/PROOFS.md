# B5 proofs
World: sites on a line, state c_t(x). LAW: c_{t+1}(x)=F(c_t(x-1),c_t(x),c_t(x+1),noise(x,t)), any F (random, many-to-one allowed), noise private to (x,t), independent of everything else. Observer, controller, device are patterns in the world. A = carrier; its accessible states, also GIVEN any reading elsewhere that cannot influence it, lie in a unit ball of dimension >=2 (disc is enough) with perpendicular readings Z,X. Inputs a1,a2 (Z=±1), x_± (X=±1); the two even mixtures are the same accessible state, and stay so for all joint readings (M). A state given with weight w is written as a vector v, |v|<=w.

## 0. Cone lemma (Lean `cone`)
Two worlds with the same noise, equal on sites > L and with interventions only on sites <= L+t at step t, agree at time t on all sites > L+t. So a reading at (y,s) and an event at (0,T) cannot influence each other if |y|>|T-s|. Call such a reading REMOTE from (0,T).

## 1. Nobody can undo what is known elsewhere
**Theorem 1.** Let any process whatever (any law, any controllers) bring A back at (0,T): a1,a2 exactly, x_± with mean length V along X. Let k be the result of any reading remote from (0,T), or of a reading of anything else existing beside A at T; P_k,Q_k its probabilities for inputs a1,a2. Then
   **V <= sum_k sqrt(P_k Q_k)**,  hence V^2+D^2<=1 with D=(1/2)sum|P_k-Q_k| .
Copies that are independent given Z multiply: V <= prod_j B_j, B_j the sum for copy j. For n copies of strength eta: V<=(1-eta^2)^(n/2).
Proof. k and the final A have a joint statistic, since reading k doesn't disturb A. Averaged over a1,a2, outcome k has weight m_k=(P_k+Q_k)/2 and Z-part z_k=(P_k-Q_k)/2. By (M) the same holds averaged over x_±. In the runs x_± A's vectors given k have x-parts x_k^±; (x_k^+-x_k^-)/2 <= [sqrt(w_+^2-z_+^2)+sqrt(w_-^2-z_-^2)]/2 <= sqrt(m_k^2-z_k^2)=sqrt(P_kQ_k), as sqrt(w^2-z^2) is concave on the cone (Lean `disc_add`). Sum over k; Cauchy-Schwarz: sum sqrt(m^2-z^2)<=sqrt(1-D^2). QED
*Error version.* a1,a2 come back with wrong Z with mean probability delta: V <= sum sqrt(P_kQ_k)+2 sqrt(delta D). (z_k drops by at most e_k, sum e_k<=2delta; sqrt(A+B)<=sqrt A+sqrt B; Cauchy-Schwarz.)
*Sharp.* Quantum theory reaches it with equality (pure escaped states, best reading).
*Other balls of states.* For a bit cell (|x|+|p|<=1) the same proof gives V<=1-D; for a classical bit (M) is empty, no bound; for the square no bound. So a bound needs that sharp Z and sharp X exclude each other.

**Corollary 1 (copies at greatest speed).** A copy leaves site 1 at time 0 at one site per step. For every T, its position 1+s is remote from (0,T) once s>=T/2. A perfect copy at that time gives V=0 for every inside strategy, for random and irreversible laws too. Noise that spoils the copy later than T/2 doesn't help. Noise that spoils it before counts only by the B left at s=ceil(T/2).
**Corollary 2 (the controller can't know).** Take k = anything readable in the controller's memory at the end. V=1 (with a1,a2 restored) forces P=Q: it holds no trace of Z, and by exchanging Z and X none of X. More generally V^2+D^2<=1. It may know that a record was made and undone, not which. It may have known in between only if that memory is itself wiped as part of the undoing.

## 2. Sufficient conditions
**Theorem 2.** Let M be a block of sites containing carrier and device. Suppose, from the contact until the end:
 S1 (sealed) M's next state is a function of M and a switch c; outside M nothing depends on M;
 S2 (blind switch) c evolves by a rule that doesn't refer to M, and turns the same contact phi on a preset number of times;
 S3 phi is one-to-one on the finitely many states of M [exact], or accessible states of M form a compact convex finite-dimensional K with phi K=K [as closely as wanted], or some available local operation G has G phi G^-1=phi^-1 [exact, one repetition].
Then the record is undone for every recorded value and every input: phi^N=1, N-1 repetitions. The final state of c is independent of the input (S2), consistent with Corollary 2. Position: the controller must sit so that no signal from M's contact passes it unsealed, i.e. the walls are already in place when the contact starts; walls sent afterwards at speed 1 never overtake a signal of speed 1 (cone lemma).
**Is "outside knows nothing" enough? No.** Key split: outside holds uniform k=(k1,k2), inside gets (x+k1,p+k2). Outside alone and inside alone are independent of the input; V=0 for every inside process (check.py). In quantum theory the converse of Theorem 1 holds for globally pure states (known); in hidden-state worlds it fails. Exact criterion for finite deterministic worlds: some map on M restores A's hidden state iff that state is a function of M's present hidden state.
**A cell of A2's kind cannot be the switch.** "Contact on if x_c=1" on bit cells, x2->x2+x_c x1 with the matching p-changes, is one-to-one but not affine (check.py), hence excluded by A2's S1. In such worlds the preset schedule has to come from geometry (which device passes when) or from a carrier that has no hidden partner quantity.

## 3. Bell value against knowledge elsewhere
**Theorem 3.** A as above, B any system with +-1 records f0,f1, E a third party; reading E's k neither disturbs nor is disturbed by B's or A's readings. D=E[Z h] for ANY direction Z of A and ANY ±1 record h of E. Then the CHSH value S of A with B satisfies
   **S^2+4D^2 <= 8.**
No quantum theory, record, undoing, reversibility or property of B used.
Proof. Given k: weight m, A's vector v, |v|=l<=m. Record f splits v=v_+ + v_-, |v_+|+|v_-|<=m, so v_+ lies in the ellipsoid with foci 0 and v, and tau_f=v_+-v_-=2v_+-v lies in the centred ellipsoid with half-axis m along v and b=sqrt(m^2-l^2) across. Write tau_i=M e_i, |e_i|<=1. The value is |tau_0+tau_1|+|tau_0-tau_1|, convex, so take unit e_i: e_0±e_1=2cos(u)c, 2sin(u)c' with c,c' orthonormal; value <=2sqrt(|Mc|^2+|Mc'|^2)<=2sqrt(m^2+b^2)=2sqrt(2m^2-l^2). Settings can't depend on k, which only lowers S. l>=|v.Z| and sum_k|v_k.Z|>=D; sqrt(2m^2-l^2) is concave and homogeneous, sum m=1: S<=2sqrt(2-D^2). QED
Reached for every D: quantum t=diag(1,sqrt(1-D^2)).
**Corollary 3 (with C4).** Exact record in the device, undoing with length V, strength D known elsewhere at the same time:
   2 sqrt(1+V^2) <= S_max <= 2 sqrt(2-D^2),   V<=sqrt(1-D^2).
If V=sqrt(1-D^2) all are equalities. D=1: S<=2 and V=0.
**Corollary 4 (Bell value from what has escaped).** After undoing, A in a run x_± has length >=V; Theorem 3's estimate with m=1 gives for A with ANY other system S <= 2 sqrt(2-V^2): perfect restoration leaves no Bell violation with the escaped part in those runs. Two partners: from D>=S_AE/(2 sqrt2) for the better of E's two records, S_AB^2+S_AE^2/2<=8 (weaker than the known quantum S_AB^2+S_AE^2<=8).
Precision on Corollary 3: S_max is the best CHSH value of the pair averaged over the two runs x_+, x_- (settings mirrored between them). C4's lower bound holds in each run; E[Zh] averaged over the runs equals D because it equals the average over a1,a2. The bound on V also needs k to be remote from the restoration.
