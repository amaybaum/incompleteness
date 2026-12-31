# C4 proofs
## Premises
A = carrier with one +-1 reading; B = device, ARBITRARY (no roundness, no dimension, nothing about its readings).
 W  (waiting) A satisfies R1's T1-T4, where "two numbers fix every reading of A" includes readings made through other carriers and holds also GIVEN any record made elsewhere. By R1: A's states form a disc, all in-between readings X_t=cos t Z+sin t X are sharp and are available. (R1 not yet checked by a critic; if A is simply granted to be a disc or ball section, the rest stands.)
 L  (local statistics) joint statistics of local readings fix a pair state; they do not depend on what is chosen at the other side (silence is contained here). Processes respect mixtures.
 R  (record) T(a_i x r0)=a_i x r_i for the two certain states of Z; a device record e tells r1 from r2 without error.
 U  (undoing) one process R_u: pair -> A, applicable to every pair state incl. a fresh A next to the device, restores a1,a2 and returns x_+ and x_- (the certain states of X) with mean length V along x: r(T(x_± x r0))=±V, r = mean of X after R_u. (If the lengths differ, V is their average.)

## P1 Theorem (combined)
W, L, R, U => there is a device record g with
     CHSH(X_t, X_-t ; e, g) >= 2 sqrt(1+V^2)  for tan t = V,
and every CHSH value of the pair is <= 2 sqrt2. So any V>0 violates the Bell limit, and V=1 gives exactly 2sqrt2.
Proof. Write a pair state as three functionals on device records f: beta(f)=E[f], zeta(f)=E[Zf], xi(f)=E[Xf] (enough, by W and L). omega_±=T(x_± x r0).
 1. (x_+ + x_-)/2 and (a1+a2)/2 are the same state of A, so (omega_+ + omega_-)/2=(a1 r1+a2 r2)/2. There Z=e for certain, so also in omega_±: E_±[Ze]=1. Also xi_+=-xi_- (X has mean 0 in a1,a2).
 2. Let q=P(Z=+) and rho_1,rho_2 the device states given Z=± in omega_+. D_+=q a1 x rho_1+(1-q)a2 x rho_2 has the same beta, zeta and has xi=0. Averaged over omega_±, the parts belonging to a_i give a_i x r_i; R_u(a_i x r_i)=a_i is extreme, so R_u(a_i x rho_i)=a_i. Hence r(D_±)=0.
 3. Let p_±, b_± be the weights and device states given X=± in omega_+: xi_+=p_+ b_+ - p_- b_-. By comparison of functionals, as mixtures of genuine states,
    omega_+ + (1/2)[p_+ x_- x b_+ + p_- x_+ x b_-] = D_+ + (1/2)[p_+ x_+ x b_+ + p_- x_- x b_-].
    Apply r. With h_±(sigma)=r(x_± x sigma), which IS a device record (put a fresh A in state x_± beside the device, run R_u, read X):
    V = r(omega_+) = (1/2)[xi_+(h_+) - xi_+(h_-)].
    So one of g=±h_± has E_+[Xg]>=V.
 4. A's settings X_t, X_-t; device records e,g: CHSH=2cos t E[Ze]+2 sin t E[Xg]>=2cos t+2V sin t (Lean `chsh_form`); optimise.
 5. Upper bound: A's state given any device record lies in the disc and L gives silence, so C's one-wing theorem (P6), applied to wing A, gives <=2sqrt2. []
No step uses Bell-type assumptions, a quantum pair space, reversibility or linearity of the hidden law, finiteness, or properties of the device. D2's theorem (pair not divided) is a corollary for V>0. Tight: real-qubit model with the coherence reduced to V: E[Ze]=1, |E[Xg]|<=V.

**With errors.** e wrong with probability eps for a1 and a2; R_u returns a1,a2 with |z|-deficit at most delta. Then
     CHSH >= 2 sqrt((1-2eps)^2+(V-sqrt(2 delta))^2)   if V>=sqrt(2 delta).
Proof. Average over omega_+ (settings t,-t) and omega_- (settings interchanged): mean E[Ze]=1-2eps. In step 2, a returned state in the disc with z-deficit d has |x|<=sqrt(2d); concavity gives average |r(D_±)|<=sqrt(2 delta). []
Example eps=0.02, delta=0.02, V=0.9: CHSH>=2.376.

## P2 Which choices can Alice make? (question 1)
- Undoing forces a second two-member choice: reading X splits the device's average state differently from Z, since xi != 0.
- With waiting: turned two-member choices, for every t the split belonging to X_t=±.
- Three-member choices are NOT supplied. The weakest extra fact would be a three-outcome reading of A with weights w_j(1+n_j.s), sum w_j n_j=0, not all on one line.
- Coins do not help (question 2 as posed: NO). A coin between settings gives, for every record f, a combination of the constraints already present (Lean `coin`). The constraints of all X_t are f(b_t+)+f(b_t-)=const (fair case), and every odd function passes.
  World showing it: uniform hidden direction; Alice's reading at t returns a fair a and puts Bob's vector at a n_t; records any odd f, e.g. sign functions. All her readings are sharp and turned, everything silent, S=4.

## P3 Device records are affine all the same, for another reason (question 2, repaired)
For EVERY record f of the device, assumed or not: E[X_t f]=cos t zeta(f)+sin t xi(f). So the weight P(f, X_t=±)=[beta(f)±(cos t zeta(f)+sin t xi(f))]/2 is affine in the direction t, and where X_t is fair, f(b_t)=c+u.n_t on the remotely reached device states.
Proof. Given f, A's state is a state of A (W), so its reading statistics are cos/sin in t. []
Nothing about silence of three-member choices is used. The odd-record world above violates W: given f, E[X_t|f] is a square wave in t, not a state in the disc. Thus the premise "ensembles with the same two numbers can't be told apart" (C3's (a)) is ASSUMED for A and TRANSFERRED to the device, not created.
Only the remotely reached states are covered; the device may have others with non-affine data.

## P4 Consistency and independence of premises
Model of all premises, V=1: real qubits, T and R_u the controlled flip, pair described by its local statistics. T(c x r0): ZZ=1, XX=c_x, Z1=Z2=c_z, rest 0; undoing returns (<Z1>,<XX>), inside the disc for every pair state because Z1 and XX anticommute (check.py). T and R_u are needed only as maps A->pair and pair->A. As a motion of the whole pair the flip involves a further, locally invisible number (YY).
Drop one premise:
 - W (continuous in-between readings): bit cells: record, undoing, L hold; S<=2.
 - W (two numbers): classical clock hand, x_t=sign cos: sharp, copyable, undoable, S<=2. There (x_+ + x_-)/2 and (a1+a2)/2 are different preparations, step 1 fails.
 - L: memory-key world of B2 (discs): record exact, undoing exact, S<=2.
 - U: divided discs with read-and-copy: V=0, S<=2.
 - R: no contact at all (T=identity): undoing trivial, no pair relation.
