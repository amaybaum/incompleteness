# C5 proofs
K = accessible states of A: classes of preparations, INCLUDING those conditioned on records made elsewhere, that some record (direct or through any device) can tell apart. Convex. x_t = wait t, then read x (values ±1; mean x_t(rho)).

## Premises
 T2 waiting acts by maps U_t on K that respect mixtures, U_{s+t}=U_sU_t, U_t rho continuous in t; x_{t}(U_s rho)=x_{s+t}(rho). Limits of states are states.
 T3 for every t>=0 some state has x_t=+1 for certain, some -1.
 C1 (a certain answer leaves nothing else to know) for each t and sign there is only ONE state in which x_t has that value for certain.
 C2 (no other certainty) if no x_t (t>=0) is certain in rho, then nothing is excluded: every state sigma is a part of rho, rho=l sigma+(1-l)rho', l>0.
   Finite-dimensional reading of C2, if every affine yes/no quantity is a possible record: whenever ANY record is certain, some x_t is certain.
Not assumed: number of parameters, finite dimension, reversibility, periodicity, alternatives (T4), quantum or ball geometry.

## Theorem 1
T2, T3, C1, C2 => K is either a segment with x_t=x for all t (a frozen classical bit), or a disc on which waiting is a rotation and x_t=cos,sin combination of two numbers.
Proof. Let e_t^± be the unique sharp states.
 (1) A mixture of two different states is never sharp (if it has x_t=1, so have both parts; by C1 they are equal; Lean `certain_parts`).
 (2) U_s e_t = e_{t-s} for s<=t, since x_{t-s}(U_s e_t)=x_t(e_t). So {e_t: t<=T} is a continuous image of [0,T], s->U_s e_T; it is a point, an arc or a closed curve (if two times agree, the map is periodic, or constant). Dimension <=1. All sharp states together: a countable union of closed sets of dimension <=1, hence dimension <=1 on every closed piece (sum theorem).
 (3) Suppose K contains four affinely independent states, E their 3-dimensional affine hull, S=K cap E (compact convex: on E the records separate points, are bounded, and K is closed), rho0 their mean, interior in S. Let p be on the boundary of S. If p is not sharp, C2 gives p=l rho0+(1-l)rho', rho' in S by collinearity; then p lies strictly between an interior point and a point of S, so p is interior, contradiction. So the boundary, a 2-sphere, consists of sharp states, dimension <=1: contradiction. Hence dim K<=2.
 (4) dim K=2: the same argument makes the boundary circle consist of sharp states. U_t=exp(tG) about a fixed point (R1). Real parts both <0: sharpness is lost, against T3. An eigenvalue 0: as in R1 (ii) (or G=0) the same states are sharp at all times, only two sharp states by C1, not a circle. So G has eigenvalues ±iw, K is a disc, x has range [-1,1], x_t=a.R(wt)s.
 (5) dim K=1: K is a segment with ends sharp for all t, continuity gives x_t=x. dim 0 contradicts T3. []
So "two numbers fix every reading, also given records elsewhere" is a CONSEQUENCE. T4 is only needed to exclude the frozen bit.

## Theorem 2 (several motions; ordinary qubit)
K finite-dimensional, dim>=2. Replace waiting by a compact connected group of reversible motions of K, readings = the turned versions of one reading x, C1 and C2 for this family. Then K is a ball and each reading is a direction.
Proof. As in (3) the boundary consists of sharp states. The '+' states form one orbit, the '-' states another; both are closed, their union is the connected boundary, so they coincide or intersect, thus are the same orbit. An averaged inner product about the fixed centre is constant on the boundary. [] With one waiting motion: disc. With all turns in space: 3-ball.

## Independence and failure of the candidates
W4 "4-ball hand": state s in the unit ball of R^4, v(t)=(sqrt3/2 e^{it}, 1/2 e^{3it}), x_t=s.v(t). Harmonics 1 and 3, four numbers. Sharp states v(t); from v(0): x_t=cos^3 t. Realisation: v(t).Gamma with four anticommuting 4x4 matrices, one unchanging quantum law (check.py). It satisfies
 (i) a repeatable record of x_s leaves (s.v(s))v(s): everything about x_t except what x_s tells is wiped; also C1;
 (ii) every pair: positive Gram matrix of (state,v(s),v(t)), i.e. a^2+b^2-2abc<=1-c^2, the qubit bound; with the Gamma readings alone one bit per carrier;
 (iii) differences of states are seen by the x_t, as v(t) spans R^4;
 (iv) undoable records of every x_t (controlled X_t).
 It violates only C2: s in the second plane has |x_t|<=1/2 for all t, yet excludes the opposite state. Generally: any number m of odd harmonics works in a 2m-ball.
 => **No limit on records that quantum theory obeys for carriers of every size can force two numbers.** The condition must say that the carrier is elementary; C2 does.
C1 without ball structure: x_t from K=hull of translates of c(t)=1.1cos t-0.1cos 3t=1.4cos t-0.4cos^3 t. |c|<1 between 0 and pi, so C1 holds; c isn't positive definite, no ball; C2 fails.
Quarter-turn bet alone: f(t)=cos(t+e sin 4t) has f(t)^2+f(t+pi/2)^2=1 for all t, infinitely many harmonics; mixtures obey <=1.
(i) as mere disturbance: clock hand whose reading re-draws the angle uniformly in the half circle found. Repeatable, wipes everything else, infinitely many numbers. C1 fails: before the reading a hand at a definite angle has many certainties.
Drop C1, keep C2: bicone |r|+|z|<=1 in R^3, x_t=r.n_t+z: every boundary state has a certain x_t, three numbers. At the tips x_t is certain for all t.
Drop T3: damped hand (R1).
