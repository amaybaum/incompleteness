# A classical cut and a delayed choice

**Conditional theorem.** The resource here is a classical sufficient record, including any remote information later used. A device with only a small visible register can have a very large cut. This argument never counts the universe by counting that register.

## 1. A common experiment

Take $G=\mathbb F_2^n$ with $n\ge1$, $d=2^n$. Encode signs $x_i$ by the unit vector $d^{-1/2}\sum_i x_i|i\rangle$. Choose $s$ uniformly in a fixed nonempty menu $M\subseteq G\setminus\{0\}$ of size m. The measurement in the bases $(|i\rangle\pm |i+s\rangle)/\sqrt{2}$ over the pairs of that matching gives a uniform pair and its exact product sign. It is implemented by an invertible binary change taking s to the first axis and one Hadamard. At most a swap of positions and $n-1$ controlled additions suffice with arbitrary wiring. A locally routed circuit has its own clock cost.

Score +1 for a correct pair and sign, −1 for an incorrect sign on a valid pair, zero for an invalid answer or refusal. The receiver chooses which pair to return. Total variation error ε on the joint law of X, s and the complete answer including refusals (equivalently the input-averaged conditional distance with common priors) implies score at least $1-2\epsilon$. A refusal frequency f with conditional wrong rate e gives $(1-f)(1-2e)$ when these exhaust the outcomes. Conditioning away missing trials changes the question. High score alone need not reproduce the pair distribution.

## 2. Exact cost with free independent public coins

Let $\Delta(M)$ be the least size of $B\subseteq G$ with every s in M a sum of two elements of B. With all sign tables available the exact fixed-width cost from source to receiver before s is
$$
a_*=\Delta(M)-1\quad\text{bits}.
$$
It is also the minimum information in a classical screen about a uniform table, in bits, for independent later choice. Hold fixed a realization t of all classical data used for a response, with randomness in the final output still allowed. The conditional distribution of signs is common across choices. In a perfect model select one positive-probability answer per s. It fixes the sign product along each selected edge for all tables in the conditional support. Write v for the number of incident vertices and c for the number of connected components. One sign per component determines all the others, so at most $2^{d-v+c}$ tables survive. Translate each component to put one vertex at zero. Edge differences survive and the union has size at most $1+v-c$. Thus at least $\Delta(M)-1$ bits are fixed in the entropy sense. The same counting argument applies to a deterministic message after conditioning independent coins, with all inputs required to work. For general t use the finite conditional probabilities, ignoring a common null set.

Conversely take a fixed witnessing B, translate it by a public independent uniform r and send all signs there relative to one. Use any predetermined witnessing pair for s, translated by r. Its distribution is uniform since exactly two translations yield each unordered pair. The relative signs are independent for uniform input. Hence the protocol attains the complete law as well as the entropy cost. Counting differences gives $a_*(a_*+1)\ge 2m$. For the full menu split the coordinates into halves and take the union of the two coordinate subspaces. This gives cost at most $2^{\lfloor n/2\rfloor}+2^{\lceil n/2\rceil}-2$. With no public coins the encoder can also send r. The receiver has to know the protocol. Nothing here provides a free table lookup or unlimited computation.

With b bits going back before the forward message, send a b-bit prefix of s ($0\le b\le n$). For each prefix, cover its coset using one low-coordinate subspace through zero and the other translated by the prefix, with total size at most $2^{\lfloor(n-b)/2\rfloor}+2^{\lceil(n-b)/2\rceil}$. These are complementary coordinate subspaces in the remaining bits. A public translation restores uniformity. With all n bits returned a single forward bit suffices. At a fixed s an edge can always be answered by a predetermined parity.

## 3. Information at finite error

Natural logarithms in this section. Let T be a classical record, with conditional response depending only on T and S. Start with uniform X, S independent of $(X,T)$. Set
$$
F(u)=(u-\ln(1+u))/2,\qquad c(L)=(-\ln(1-L)-L)/2,\quad 0<L<1.
$$
For any nonnegative attained mean score v,
$$
I(X;T)\ \ge\ F(v\sqrt{2m}).
$$
A record of at most a bits, even with free randomness independent of X included in T, costs at most $a\ln2$ nats of information about X if it is the only further path. For a nonuniform source replace I by $I+D(P_X\Vert U_X)$ with $U_X$ the independent fair signs. These are cut bounds even for irreversible, stochastic and nonlinear classical hardware. They do not hold for signed weights in place of probabilities.

**Moment step.** At a conditional law of X with divergence D from uniform, let $w_s$ be the largest absolute conditional expectation of an edge product in matching s. Choose one maximizing edge per s and align the signs. For any real weights $b_s$ on these edges put $Q=\sum b_s x_i x_j$. They are distinct edges. For independent signs the exponential moment at $\lambda\ge0$ is at most that of the same sum with absolute coefficients and independent standard normals. Expand moments. Only even multiplicities per vertex survive and Gaussian even moments are at least one. This also bounds individual absolute values of the signed moment expectations by the raw Gaussian moments. Termwise comparison is valid for $\lambda\sqrt{2}\|b\|_2=L<1$ by the spectral bound below, since the exponential of the absolute Gaussian quadratic is integrable in that range. The next log bound applies to the signed quadratic.

For the symmetric zero-diagonal matrix A with off-diagonal entries $|b_s|$ at these edges, the Gaussian form is $g^TAg/2$. The log moment equals $-\ln\det(I-\lambda A)/2$ by diagonalization. The first trace vanishes. Bounding $\operatorname{tr}A^j$ by $\|A\|_F^j$ for $j\ge2$ gives the upper bound $c(L)$ since $\|A\|_F^2=2\sum b_s^2$. Comparing the sign posterior to the exponential tilt of uniform gives $D+c(L)\ge\lambda E Q$. Choose weights of magnitude $w_s$ and aligned signs. Unless all vanish,
$$
\|w\|_2\le\sqrt2(D+c(L))/L .
$$
A uniform late choice gives at most $\|w\|_2/\sqrt m$. Average over t and optimize $L=u/(1+u)$ at $u=v\sqrt{2m}$. At zero take the limit. This proves the bound without a worst-message likelihood assumption.

## 4. How much feedback invalidates it?

Allow arbitrary dependence among X, S and T. Define
$$
A=E D(P_{X|T}\Vert U_X),\quad B=E D(P_{S|T}\Vert U_M).
$$
If the supplied response can be simulated from T and S within mean conditional TV η (conditioning on X, S and T), and $J=I(X;S|T)$, use
$$
v=\max(0,\text{score}-2\eta-\sqrt{2J}).
$$
Indeed, replace the response, then the conditional input law by its product given T. The loss follows from the score range and Pinsker with Jensen. With a true screen and rectangular transcripts, η and J vanish. For $v>0$,
$$
\boxed{\quad A\ \ge\ F\!\left(v\sqrt{2m}\exp\left[-\frac{B+h(v)}{2v}\right]\right),\quad}
$$
where $h$ is binary entropy in nats. When $B=0$ omit h by the direct argument above.

**Proof.** At t let q be the choice posterior, $p=\sum q_s w_s$. Create an auxiliary Bernoulli event with conditional probability $w_s$. Chain rules for the information in the event give
$$
D(q\Vert U_M)+h(p)\ge p D(qw/p\Vert U_M).
$$
For positive p, comparing $qw/p$ to $w^2/\|w\|_2^2$ and then to q gives
$$
D(qw/p\Vert U_M)\ge\ln m+2E_{qw/p}\ln w-2\ln\|w\|_2
\ge \ln m+2\ln(p/\|w\|_2).
$$
Use the zero limit if p vanishes. Average, use entropy concavity and the log-sum inequality on $p\ln(p/\|w\|_2)$. This yields
$E\|w\|_2\ge \bar p\sqrt m\exp[-(B+h(\bar p))/(2\bar p)]$.
The bound increases in $\bar p$ since $h(p)/p$ is decreasing. Use $\bar p\ge v$ and the moment step. Only conditional laws of finite X and S are needed. If the observed distribution is within joint TV δ of one with the required independence and the same physical kernels, subtract $2\delta$ from the score before applying the theorem to that reference experiment, charging its information costs.

For a randomized interactive protocol with independent uniform inputs and input-independent random tapes, include all tapes and the transcript in T. At fixed tapes each leaf is a rectangle by induction on sent messages. Silence, length and termination must either be prescribed by the protocol tree or encoded in it. Conditional independence follows. By the chain rule $A\le a\ln2$ and $B\le b\ln2$ for expected forward and backward binary transcript lengths a,b. Shared input-dependent records do not satisfy this free-tape premise. For exact response, conditional support counts also give
$$
A/\ln2\ge \sqrt{2m}\exp(-B/2)-1/2
$$
because each positive choice defines an edge and the conditional support size of choices is at least $\exp H(S|t)$. Apply Jensen to the square root of this exponential. For a nonuniform sign prior use A as defined, and retain the product condition or account for its defect.

**Attainment in scale for a full menu.** With probability v independently run the exact prefix protocol returning $\ell$ bits. Otherwise answer with uniform edge and random sign. This has mean feedback $b=v\ell$, score v and TV $(1-v)/2$ at every input. The forward cost is at most $v(2^{\lfloor(n-\ell)/2\rfloor}+2^{\lceil(n-\ell)/2\rceil}-1)$ in expectation, for integer $\ell$ between zero and n. Thus the factor $2^{-b/(2v)}$ has the right exponent at fixed v where the bound is growing. This is a flag chosen by public coins. Maximum and expected traffic differ.

## 5. Worst-case feedback

If each run has at most a forward and b backward bits, the exponent improves to $2^{-b/2}$ even at fixed nonzero error. At a leaf, with independent tapes held fixed, write x,y for its two uniform input fractions. For each full input of one party, at most $2^b$ or $2^a$ leaves respectively can be reached. Hence $\sum x\le 2^b,\ \sum y\le2^a,\ \sum xy=1$ and at most $2^{a+b}$ nonempty leaves occur. Use positive leaves only. The moment step for its $my$ available choices gives
$$
v L\sqrt{m/2} \le \sum x\sqrt y\,(-\ln x+c(L)).
$$
By Cauchy $Z=\sum x\sqrt y\le2^{b/2}$ and $H=\sum\sqrt y\le2^{a+b/2}$. By Jensen the RHS is at most $Z(\ln(H/Z)+c(L))$. Since $t\ln(1/t)\le1/e$ on $[0,1]$, this is at most $2^{b/2}(a\ln2+c(L)+1/e)$. For $a\ge2$ the $1/e$ is unnecessary by monotonicity with the stated bound on H. Average over tapes and optimize. Thus
$$
a\ln2+\mathbf1_{a<2}/e\ge F(v\sqrt{2m}\,2^{-b/2}).
$$
This derivation assumes a binary tree with a publicly determined speaking side at every node and a counted output at the receiver. Even stochastic local machinery can be conditioned on independent tapes. A simultaneous nonlocal computation, measurement-dependent preparation or uncharged timing path requires another model.
