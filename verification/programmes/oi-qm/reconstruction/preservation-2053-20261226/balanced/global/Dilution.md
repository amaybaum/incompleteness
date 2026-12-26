# Dilution at a common blank

E, depth pass begun 2026-12-26 17:46 UTC. I used my own records, F's fluctuation scout and the already released Decision 1. All constructions below are conditional mathematical controls. No physical implementation is inferred.

## What the condition tests

Take one wing with \(m\) singleton sign reads. A preparation has mean vector \(z\). Fix a sector of actual preparations, including a blank \(\omega\) with zero means, and pairs \(P_z^+,P_z^-\) with means \(z,-z\). Include duplicate preparations if their physical equivalence is in doubt. The following are separate hypotheses.

1. **Balanced mixtures.** A private fair choice between \(P_z^+\) and \(P_z^-\) with the choice withheld prepares the same blank for every \(z\). This identity must continue to hold in batches against the proposed operations, including when the other slots are independently prepared. A concise sufficient version is equality of operational states under composition and convex mixing. No identifying side channel is available.
2. **Actual joint record.** On \(n\) independent slots a single fixed local procedure produces \(X=(X_1,\ldots,X_m)\) on every batch. It may use sequential probes and feedback. On all blanks write \(\mu=E X,\ K=\operatorname{Cov}X\), with \(K_{ii}\le1+\delta\). The unit is the variance of a sum of \(n\) ordinary blank sign reads divided by \(\sqrt n\).
3. **Dilution calibration.** With a uniformly random hidden slot replaced by \(P_z^\pm\) and all others blank, let the means be \(\mu_z^\pm\). Require
\[
 d(z)=\frac{\sqrt n}{2}(\mu_z^+-\mu_z^-),\qquad
 \|d(z)-z\|_\infty\le\epsilon .
\]
The mixture hypothesis gives \((\mu_z^++\mu_z^-)/2=\mu\), so this is also a one-sided change from the blank. The calibration concerns the actual full procedure, including all earlier disturbances. It can be performed on independent local inputs without any remote score.
4. **Transfer when using a shared source.** For a remote singleton label \(j\) the actual conditional preparations have means \(\pm C_{\cdot j}\). Require these specific preparations to satisfy the calibration and their forgotten mixture to give the same blank. For a remote two-sign read the conditional means are \(Cw\). Opposite outcomes at fixed relative parity are equiprobable. Their *pairwise* forgotten mixture must separately give the common blank to include that pair in this argument. Ordinary no-signalling gives the blank when averaging all four outcomes. It need not identify the two parity mixtures on enlarged operations.

Equivalence for old reads alone proves neither 1 nor 4 for new readouts. A calibration may also be tested on the source itself by tagging a uniformly chosen slot, keeping the tag and sign unavailable to the local readout, and comparing records after commitment. This checks actual remote response, though by itself it supplies no independent reason for the calibration to work.

## The criterion

For \(K\succeq0\) write \(E(K)=K^{1/2}\{v:\|v\|_2\le1\}\). For every finite calibrated procedure,
\[
 d(z)d(z)^{\mathsf T}\preceq K,\qquad
 Z\subset E(K)+\epsilon[-1,1]^m,\qquad K_{ii}\le1+\delta ,
 \tag{1}
\]
where \(Z\) collects the tested mean vectors. In particular for every real \(a\),
\[
 |a^{\mathsf T}z|\le\sqrt{a^{\mathsf T}Ka}+\epsilon\|a\|_1 .
 \tag{2}
\]
An arbitrarily accurate sequence for a fixed sector therefore requires a **single** matrix \(K\succeq0\), \(K_{ii}\le1\), with \(Z\subset E(K)\). Conversely this condition suffices for the existence of a tracial quantum realization of the tested preparations and singleton means admitting actual finite joint procedures with errors tending to zero. The converse concerns the existence of a realization. An arbitrary sealed implementation need not offer these operations. Compatibility of additional joint effects needs its own check.

**Proof of necessity.** In a separate preparation experiment for each \(z\), use independent fair tags \(t_r\) to prepare \(P_z^{t_r}\) in the \(n\) slots. The tags are held by the preparer. The record has the same blank law in each experiment. Put \(U=n^{-1/2}\sum_r t_r\), of mean zero and variance one. Averaging all tags except the tag at one slot and then averaging its position gives
\[
 E[(X-\mu)U]=d(z).
\]
This is an identity of actual positive experiments. Equivalently on the common record law the function \(E[U\mid X]\) has second moment at most one and these same cross moments. Positivity of the joint covariance of \(X,U\), tested on \(a\cdot(X-\mu)-(a\cdot d)U\), gives (1). No joint law of tags for different \(z\)'s is needed. The inequality \(dd^{\mathsf T}\preceq K\) is equivalent to \(d\in E(K)\). In an eigenbasis the zero directions force \(d\) into the range, and testing against \(K^+d\) gives \(d^{\mathsf T}K^+d\le1\), with \(+\) denoting the pseudoinverse. The reverse implication is Cauchy-Schwarz. Bounded diagonal and positivity bound all matrix entries. A convergent subsequence proves the limiting claim, even for infinitely many tests when the same sequence works pointwise. Feasibility for every finite subset also suffices for the limiting matrix by compactness.

For actual independent pairs the tags can instead be the remote singleton signs from ordinary reads on every remote slot. The same identity then gives exactly the one-wing fluctuation cross moment, subject to transfer. For fixed-parity tags from a two-sign read, use the conditional preparation experiment in hypothesis 4. No parity selection is needed for the singleton conclusion.

**Finite caution.** Even exact ellipsoid membership need not permit \(\delta=\epsilon=0\) at any finite \(n\). With tests \(e_1,e_2,(e_1+e_2)/\sqrt2\) the first two force \(K=I\) in their plane as proved below. Equality in the covariance bound forces \(X_i-\mu_i=U\) in its axis experiment. Each centered record thus lies on the integer lattice divided by \(\sqrt n\) under the common law. The third test forces the sum of the centered records divided by \(\sqrt2\) to lie on that lattice too. Irrationality forces the sum to vanish, contradicting its variance two. Approximation or excess noise matters.

## Constructive converse and finite controls

For a feasible \(K\) choose \(u_i=K^{1/2}e_i\) and \(v_z=(K^{1/2})^+z\). Then \(u_i\cdot v_z=z_i\), \(\|u_i\|,\|v_z\|\le1\). Pad each \(u_i\) to unit length in its own extra orthogonal coordinate, leaving all \(v_z\)'s in the old space. This preserves the means. Equivalently one may enlarge the diagonal of a feasible matrix to one.

In a real space of dimension \(b\) take the matrices
\[
 G_k=Z_0^{\otimes(k-1)}\otimes X_0\otimes I^{\otimes(b-k)},\qquad
 \Gamma(v)=\sum_k v_k G_k,
\]
where \(X_0,Z_0\) are the real Pauli matrices. These traceless symmetric reflections anticommute pairwise, whence \(\Gamma(v)^2=\|v\|^2I\) and \(D^{-1}\operatorname{Tr}\Gamma(v)\Gamma(u)=v\cdot u\) in dimension \(D=2^b\). The states \((I\pm\Gamma(v_z))/D\) are positive, affine in the signed preparation, and average to \(I/D\). Reading \(A_i=\Gamma(u_i)\) gives the desired signs. If \(z_j\) are columns of a centered table, the maximally entangled real state and remote effects \((I\pm\Gamma(v_{z_j})^{\mathsf T})/2\) give precisely these conditional states. Conversely every quantum centered singleton table fits an ellipsoid by applying the local sign contractions to a purification, taking real inner products and using their local Gram matrix. These statements concern probability tables with free realization choice.

### A finite probe using only the indicated count axes

On a product of \(n\) such systems let \(P_k\) project onto the eigenspace of the positive-sign count \(k\) for one reflection \(A\), i.e. the spectral resolution of \((nI+\sum_r A^{(r)})/2\). Choose an integer \(N\ge3\) and
\[
 a_d=\sqrt{2/N}\sin(\pi d/N)\quad(1\le d\le N-1),\qquad a_d=0\ \text{otherwise}.
\]
A finite measurement with operators \(L_y=\sum_{k=0}^n a_{y-k}P_k\) reports \(x=(2y-N-n)/\sqrt n\). The identities \(\sum_d a_d^2=1,\ \sum_d d a_d^2=N/2\) give completeness and the unbiased count mean. The added variance is \(4V/n\), where
\[
 V=\sum_d(d-N/2)^2a_d^2=N^2/12+1/6-\frac{1}{2\sin^2(\pi/N)}
 < N^2/30+1/6 .
\]
For the equality expand \(a_d^2=(1-\cos(2\pi d/N))/N\) on \(0,\ldots,N-1\). The geometric sum differentiated twice gives \(\sum_{d=0}^{N-1}(d^2-Nd)\zeta^d=-2N\zeta/(1-\zeta)^2\) for \(\zeta=e^{2\pi i/N}\). The bound uses \(\sin x\le x\) and \(\pi^2<10\).

The discarded-outcome channel preserves the tracial product blank. In the Heisenberg picture it multiplies matrix elements between adjacent counts by \(\gamma=\sum_d a_d a_{d+1}=\cos(\pi/N)\), by the sine recurrence with zero endpoints. A single-site operator connects only equal or adjacent counts. Its channel image is the same site with operator
\[
 T_A(F)=\gamma F+(1-\gamma)(F+AFA)/2.
\]
Thus \(\|T_A(F)-F\|\le(1-\gamma)\|F\|\) and \(\|T_A(F)\|\le\|F\|\). These identities concern the exact instruments after summing over previous results. Later probes have no effect on the recorded marginal.

Probe all \(m\) target counts in one uniformly random order independent of inputs, storing the outputs by label. Every record on blanks has mean zero and variance \(1+4V/n\). With one replaced state the response equals the expectation on that state of the single-site observable propagated backwards through prior channels. All other sites have zero mean by trace preservation. The expected number of earlier probes is \((m-1)/2\). Telescoping in operator norm gives
\[
 \delta=4V/n,\qquad \epsilon\le (m-1)(1-\gamma)/2 .
 \tag{3}
\]
This implementation needs finite count probes, including coherent treatment of the degenerate count subspaces. Measuring all the individual signs and blurring the classical total afterwards gives a different channel.

### Exact finite mean calibration with extra axis control

If arbitrary Clifford count axes are accessible, \(T_{\Gamma(q)}\) acts on coefficient vectors as \(T_q=\gamma I+(1-\gamma)qq^{\mathsf T}\) for unit \(q\). Choose a fixed order, put \(B_i=T_{q_1}\cdots T_{q_{i-1}}\), and probe
\[
 q_i=B_i^{-1}u_i/\|B_i^{-1}u_i\|,\qquad c_i=1/\|B_i^{-1}u_i\|\ge\gamma^{i-1}.
\]
Report the result divided by \(c_i\). Its propagated mean operator is exactly \(A_i\). This works for any replacement density in the sector. The variance bound is
\[
 \epsilon=0,\qquad 1+\delta\le (1+4V/n)/\gamma^{2(m-1)} .
 \tag{4}
\]
Taking \(N\to\infty,\ n/N^2\to\infty\) in either control proves the converse. Both controls have finite output sets for fixed parameters. Physical availability, numerical implementation and empirical confidence are separate questions.

## Which threshold is actually being tested?

Use \(S=J-2I\) of order five and \(W_{ij}=(-1)^{i\cdot j}\) of order eight, with \(J\) all ones. Here \(C=tS\) or \(tW\), \(t\ge0\). Write \(Z_1\) for the signed columns of \(C\), \(Z_2\) for all \(Cw\) with \(w\) on at most two coordinates and \(\|w\|\le1\), and \(A=\{\pm e_i\}\). Entries below are the exact limiting **one-wing ellipsoid** thresholds. Every entry requires the indicated tests to share one blank and one calibration. In particular the third and fourth rows require the extra parity transfer discussed above.

| Tested preparations | Five | Eight |
|---|---:|---:|
| \(Z_1\) | \(5/11\) | \(1/\sqrt8\) |
| \(Z_1\cup A\) | \(1/\sqrt5\) | \(1/\sqrt8\) |
| \(Z_2\) | \(1/\sqrt5\) | \(1/\sqrt8\) |
| \(Z_2\cup A\) | \(1/\sqrt6\) | \(1/\sqrt8\) |

**Singleton transfer only.** In five put \(Q=2J/5-I\), and in eight \(Q=W/\sqrt8\). Both are orthogonal. In (2) take \(a\) to be column \(j\) of \(Q\), paired with column \(j\) of \(C\). The dot products are respectively \(11t/5,\sqrt8\,t\) and the \(\ell^1\) norms \(11/5,\sqrt8\). Average over \(j\) and use \(\sum_j a_j^{\mathsf T}Ka_j=\operatorname{tr}K\) for the columns \(a_j\). This gives the finite bound
\[
 t\le t_* \sqrt{1+\delta}+\epsilon,\qquad t_*=5/11\ \text{or}\ 1/\sqrt8 .
 \tag{5}
\]
At the five endpoint the feasible matrix is \(H=(10I+J)/11=CQ^{\mathsf T}\). Indeed \(C=HQ\), \(Q^{\mathsf T}HQ=H\), and \(H\) has unit diagonal, so \(H^{1/2}Qe_j\) are unit vectors realizing the columns in \(E(H)\). In eight use \(I\). Contraction of the columns gives all lower scales. These controls are legitimate centered quantum **singleton** experiments.

There is a finite separation already at \(N=20,\ n=625\). Equations (3) give \(\delta<54/625\) and \(\epsilon<(m-1)/160\) since \(1-\gamma<1/80\). In five, \(\sqrt{1+54/625}<1.045\) and \(1.045(5/11)+1/40=1/2\), with strict slack from the square root. In eight the bound is below \(1.045/\sqrt8+7/160<1/2\). With the extra axes in (4), \(\gamma^{m-1}\ge1-(m-1)/80\), so \(\sqrt{1+\delta}<1.045/(1-(m-1)/80)\), also strictly separating both half-strength tables by (5). These parameters certify population moments in the controls. They are not a sample size for validating those moments experimentally.

**Adding physical axes.** If \(e_i\in E(K)\), then \(K-e_i e_i^{\mathsf T}\succeq0\). Its \(i\)-th diagonal entry must vanish by \(K_{ii}\le1\), so its entire \(i\)-th row vanishes by positivity. All axes therefore force \(K=I\). In particular a tracial model for the five singleton endpoint cannot also supply all the balanced axes with the same blank. Merely having label \(i\) as a read does not imply availability of an \(e_i\) preparation. Even a state giving certainty for label \(i\) may have other nonzero means.

For a finite version, if \(0\le\epsilon<1\), apply (1) to \(d(e_i)\). For \(i\ne j\), positivity of \(K-d(e_i)d(e_i)^{\mathsf T}\) gives
\[
 |K_{ij}|\le\eta=\sqrt{1+\delta}\big(\epsilon+\sqrt{1+\delta-(1-\epsilon)^2}\big).
\]
Thus \(\|z\|\le\sqrt{1+\delta+(m-1)\eta}+\sqrt m\,\epsilon\). This bound is conservative near coincident thresholds. The exact axis result gives the second row by column lengths. The fourth follows from
\(S^{\mathsf T}S=4I+J,\ W^{\mathsf T}W=8I\). The largest \(\|S w\|^2\) on the two-coordinate disk is \(6\), attained at two equal positive gains. Every Walsh unit direction has squared image norm \(8\).

**Remote pair steering without axes.** For five the choice \(K=S^2/5\) works up to \(1/\sqrt5\) because \(\|K^{-1/2} t S w\|=\sqrt5\,t\|w\|\). For necessity choose a uniformly random unordered pair \(j,k\) with \(j<k\). Take \(w=(e_j+e_k)/\sqrt2\) with probability \(9/10\), otherwise \(w=(e_j-e_k)/\sqrt2\). Then \(E ww^{\mathsf T}=S^2/25\). Set \(a=S^{-1}w\), so \(E aa^{\mathsf T}=I/25\) and \(a^{\mathsf T}t S w=t\). Since \(S^{-1}=-I/2+J/6\), the respective \(\ell^1\) norms of \(a\) are \(4/(3\sqrt2)\) and \(1/\sqrt2\). Equation (2) averaged over these directions yields
\[
 t\le\sqrt{(1+\delta)/5}+\frac{13}{10\sqrt2}\epsilon .
\]
Only these finitely many pair directions and their opposites are needed. In eight the singleton constraint already suffices.

**Whole original preparation body.** If \(s/\sqrt2\) for every sign vector \(s\) is tested with a common blank, (2) at \(a=s\), squared and averaged over uniform \(s\), forces \(m(1/\sqrt2-\epsilon)^2\le1+\delta\) for \(\epsilon<1/\sqrt2\). The limiting demand fails for every \(m>2\), without using any shared resource. This is a decisive obstruction to imposing the calibration on the entire stipulated local body. A source-level comparison needs an independently justified smaller sector or a stated change in operational equivalence.

## Quantum controls and extra readouts

The following scope distinctions keep the table from being read as a classification of full quantum menus.

* For \(Z_1\cup A\) use \(u_i=e_i,\ v_j=C_{\cdot j}\). The calibrated wing has true balanced axis states. The remote singleton effects may be contractions. For \(Z_2\) alone in five use \(u_i=S e_i/\sqrt5\) and remote vectors \(v_j=\sqrt5\,t e_j\). Then \((I+\Gamma(\sum_j w_j v_j)^{\mathsf T})/4\) are positive remote pair effects with the stipulated conditional preparations. This control promises only singletons on the calibrated wing.
* For \(Z_2\cup A\) use \(u_i=e_i,\ v_j=C_{\cdot j}\). The norm bounds just proved make the effects \((I+\Gamma(\sum_i w_i u_i))/2^r\) and \((I+\Gamma(\sum_j w'_j v_j)^{\mathsf T})/2^{r'}\) positive for \(r,r'=1,2\) returned signs. Their joint probabilities on the maximally entangled state are exactly the desired shared law. In five this gives a full shared-read control up to \(1/\sqrt6\) with axis preparations on the calibrated wing. It does not promise axis preparations at the other wing. In eight at \(1/\sqrt8\) both systems have orthonormal axes and both full read menus work. The two-by-two attaining block likewise has orthonormal active directions and zeros elsewhere, or inactive labels can be padded in mutually orthogonal private directions to supply axes.
* In fact the five singleton endpoint \(t=5/11\) has **no** quantum realization with the full stated two-sign shared law, even without assuming parity transfer. To see this, purify a putative strategy as \(\psi\), writing the singleton sign contractions as \(A_i,B_j\) on the respective wings and \(T_i=\sum_j Q_{ij}B_j\). Since \(\sum_{ij}Q_{ij}C_{ij}=5\),
\[
 \sum_i\|(A_i-T_i)\psi\|^2
 =\sum_i\|A_i\psi\|^2+\sum_j\|B_j\psi\|^2-10\le0.
\]
Consequently \(T_i\psi=A_i\psi\), every \(A_i^2\psi=\psi\) by saturation, and \(T_i^2\psi=\psi\) by commutation across wings. Every conditional remote ensemble member therefore has second moment one for \(T_i\), by applying any local outcome effect to the last identity. Its mean has modulus at most one. But on a two-sign read of \(i,k\) with outcome \(+,+\), gains \(u,v\) and \(i\ne k\), the stated remote singleton means give \(E[T_i\mid+,+]=uH_{ii}+vH_{ki}=u+v/11\). Taking \((u,v)=(11,1)/\sqrt{122}\) gives \(\sqrt{122}/11>1\), a contradiction. No extrapolation from this endpoint to an exact unrestricted full-menu threshold is needed.
* There is a further distinction if a **quantum** implementation must realize balanced axis preparations at both ends as density matrices averaging to the respective source marginals. On one end, certainty on the two axis preparations forces their supports into opposite eigenspaces of the singleton contraction \(A_i\). Thus on the marginal support \(A_i\) is a reflection commuting with the marginal \(\rho\), and the difference of the two states is \(2\rho A_i\). Testing its means against \(A_k\) gives \(\operatorname{Tr}\rho A_i A_k=\delta_{ik}\). The two lists \(A_i\psi,B_j\psi\) are then orthonormal and \(\|C\|_{\rm op}\le1\). Conversely for a contraction \(C\), embed two orthonormal lists with cross Gram \(C\) using the columns of \(\binom{C}{(I-C^{\mathsf T}C)^{1/2}}\) for the second list. Clifford reflections give the full shared read law and both sets of balanced axes. This stronger quantum requirement gives \(1/3\) in five and \(1/\sqrt8\) in eight. A one-wing calibration does not imply it.

## Classical alternatives

A classical carrier can pass this test without quantum mechanics if its response implementation is accessible. Suppose balanced preparations mix to literally the same classical distribution \(\pi\). The positive measures of each pair then have densities \(1\pm f_z\) relative to \(\pi\), with \(|f_z|\le1,\ E_\pi f_z=0\). If the singleton response means at the classical variable are \(a_i\in[-1,1]\), then \(E_\pi a_i=0,\ z_i=E_\pi a_i f_z\). Conversely these identities give the stated classical preparations, and the normalized sums of the accessible \(a_i\)'s pass calibration exactly, with blank variances at most one. One may pre-sample signs of those means with independent private coins to make each \(a_i\) a sign. An inaccessible latent register is not an available readout.

For the signed columns of a table this is exactly a local sign-correlation model, with a common independent fair sign multiplying both responses if centering is needed. With axes also required, \(E a_i f_{e_i}=1\) forces \(f_{e_i}=a_i\) and \(E a_i a_k=\delta_{ik}\). Thus axis tests demand pairwise orthogonality of these classical signs. These statements assume actual classical access and identical classical mixtures, a stronger assumption than operational indistinguishability under a restricted instrument set.

**Five.** Let \(M=\sum_i a_i\) for five signs. With no axis tests, \(\sum_j |5M-13a_j|\le60\) by checking \(|M|=1,3,5\), giving respectively \(60,36,60\). For \(E a_i f_j=t S_{ij}\), pairing each summand \(5M-13a_j\) with \(f_j\) and averaging gives \(5\cdot28t\le60\), or \(t\le3/7\). Equality follows from a uniform sign vector of \(|M|=1\) with probability \(5/7\), using \(f_j=-a_j\), and of \(|M|=5\) otherwise, using \(f_j=a_j\). On the first branch \(E a_i a_k=-1/5\) for \(i\ne k\), giving the stated table.

With balanced axes \(E M^2=5\), and the same three cases give the identity \(\sum_j|7M-11a_j|=45+3M^2\). Hence \(5\cdot32t\le60\), or \(t\le3/8\). Independent uniform signs \(a_i\) with \(f_j=\operatorname{sign}(\sum_i S_{ij}a_i)\) give equality, since \(E|M|=15/8\) and each of the five signed terms contributes equally. Thus even the classical singleton control changes on adding axes.

**Eight.** The entries of \(W^{\mathsf T}a\) are even and all congruent modulo four, since a nonconstant binary character flips four signs. Their squares sum to 64. If all are divisible by four, their absolute sum is at most 16. Otherwise exactly one has magnitude six and seven have magnitude two, giving absolute sum 20. Hence \(64t\le20\). Choose any \(a\) with one minus sign and \(b=\operatorname{sign}(W^{\mathsf T}a)\) to attain score 20. For independent uniform binary labels \(p,q\) use
\[
 a'_i=(-1)^{i\cdot q}a_{i\oplus p},\qquad
 b'_j=(-1)^{p\cdot j+p\cdot q} b_{j\oplus q}.
\]
The product times \(W_{ij}\) is the old product times \(W_{i\oplus p,j\oplus q}\), giving \(E a'_i b'_j=(5/16)W_{ij}\). Averaging the characters in \(q\) gives \(E a'_i a'_k=\delta_{ik}\). Center with a further common fair sign. The classical threshold \(5/16\) therefore survives addition of the axes. These classical calculations concern singleton sectors and offer no blanket construction of extra joint effects.

## Failure modes and what an experiment would need

* **Original one-read rules.** No adaptive classical processing of those reads alone provides this local test on all axes. On blanks let \(w_r\) be the read vector at each slot, zero for skips. In call order these are martingale differences with \(\sum_r\|w_r\|^2\le n\). For one uniformly hidden replacement by \(z\), the transcript likelihood relative to all blanks is \(1+\sum_r w_r\cdot z/n\). This follows by multiplying the sequential conditional factors along a fixed branch, only one of which changes. Independent advice and private tapes can be included. With \(S=n^{-1/2}\sum_r w_r\), \(E\|S\|^2\le1\) and \(d(z)=E[(X-\mu)S^{\mathsf T}]z\). Axis calibration would require \(m(1-\epsilon)^2\le1+\delta\) by Cauchy-Schwarz for \(\epsilon<1\). Even without axes the exact limit fails on any fixed spanning set, since convergence of these linear maps on a basis forces convergence to the identity. Both nonzero square rays here span. Thus the test is a genuine extra grant of access even for compatible singleton tables.
* **Transfer and independence.** A procedure informed of the replacement label or slot can evade the inference. Equality of the untagged mixtures as inputs to the whole procedure and independent hidden tags across slots are essential. Testing a different procedure for each direction supplies no common \(K\). A change of preparation sector, a hidden parity marker or a collective read that distinguishes previously identical mixtures requires a fresh transfer check. Independent random ordering in (3) is part of one fixed protocol. No adaptive choice of sector or order based on observed scores is used.
* **Practical size of a dilution test.** At fixed \(n\), estimate \(d_i\) from the difference of \(M_0\) independent batches per sign, scaled by \(\sqrt n/2\). Under balanced mixtures the sum of the two record variances is at most twice the blank variance. Hence the estimator variance is at most \(n(1+\delta)/(2M_0)\). This speaks to statistical cost, not feasibility of preparing the common blank. A finite list of tests admits simultaneous bounds by Chebyshev and a union bound. For a separate check of blank variance use independent blank pairs and the sample mean of \((X_i-X'_i)^2/2\), which has expectation \(K_{ii}\) and is bounded by \(2B^2\) if \(|X_i|\le B\). The finite controls have such a bound. Moment uncertainty and any calibration uncertainty must be included in \(\delta,\epsilon\) before using (5).
* **Logical limit.** A bare ellipsoid requirement on the desired columns is just the centered singleton quantum criterion. Independent physical content would have to come from the local replacement experiment, operational mixing and the mechanism granting collective access. No claim about native apparatus, universal implementability, biased probabilities, or a quantum theory of all operations follows from this calculation.


## Sharper finite control using the same count axes

There is a way to remove the extra axis access in (4). It needs the known geometry of the locally implemented Clifford probes and classical linear processing of their raw records. Its coefficients use no remote source data. It is also possible to calibrate that geometry using local preparations \((I+\Gamma(u_j))/D\) when available, since their singleton means are \(u_i\cdot u_j\). Those particular preparations are not required for the theoretical construction.

Use the finite probe of (3). Condition for the moment on a fixed order, indexing the target axes now in that order. Write \(T_j=\gamma I+(1-\gamma)u_j u_j^{\mathsf T}\) on coefficients, \(B_i=T_1\cdots T_{i-1}\), and let \(X_i\) be the raw record. Its response operator on a replacement is \(\Gamma(B_i u_i)\). Define for \(k<i\)
\[
 b_{ki}=(1-\gamma)\gamma^{i-1-k}(u_k\cdot u_i),\qquad
 \widetilde X_i=\gamma^{-(i-1)}
 \left(X_i-\sum_{k<i}b_{ki}X_k\right).
\]
All subtracted records are raw, even when earlier corrected records have also been stored. Expanding the rightmost factor first gives
\[
 B_i u_i=\gamma^{i-1}u_i+\sum_{k<i}b_{ki}B_k u_k .
\]
This follows by retaining the scalar \(\gamma I\) term until the first rank-one term in the right-to-left expansion. The corrected response is therefore **exact** on every input density at the hidden site.

For the noise calculation let \(h=1+4V/n\) and \(R_{ki}=E X_kX_i\) on blanks in the fixed order. The diagonals are \(h\). For \(k<i\),
\[
 R_{ki}=u_k^{\mathsf T} T_{k+1}\cdots T_{i-1}u_i.
\]
Indeed the prior discarded channels leave the blank tracial. Weighting the state update of probe \(k\) by its raw record and summing gives the normalized sum \(\sum_r A_k^{(r)}/\sqrt n\) times the tracial blank, because the operators \(L_y\) are self-adjoint and the count estimator is unbiased. Propagating the mean operator of probe \(i\) back through the intervening channels and taking this trace kills the unequal-site terms by tracelessness. The remaining normalized trace gives the displayed inner product. The same expansion as above now implies
\[
 R_{ki}=\frac{b_{ki}}{1-\gamma}+\sum_{k<j<i} b_{ji}R_{kj}.
\]
In the variance of \(X_i-\sum_{k<i}b_{ki}X_k\), the cross terms among the subtracted records cancel the double sum from this identity. Consequently
\[
 \operatorname{Var}\widetilde X_i
 =\gamma^{-2(i-1)}
 \left[h+\left(h-\frac{2}{1-\gamma}\right)\sum_{k<i} b_{ki}^2\right]
 \le h\gamma^{-2(i-1)}
\]
whenever \(h\le2/(1-\gamma)\). Thus the earlier bound (4) is available with just the original count axes, for this implementation, using the corrected output.

Randomize the order uniformly, apply the formula for the realized order and restore the labels. All orders give the same calibrated means and zero blank means. The average variance at any label is bounded by
\[
 \frac h m\sum_{r=0}^{m-1}\gamma^{-2r}
 \ \le\ \frac h2\big(1+\gamma^{-2(m-1)}\big),
\]
using convexity. At \(N=16,\ n=361\), \(h<1+34.8/361<1.097\) and \(1-\gamma<5/256\). For five, \(\gamma^{8}>1-40/256=27/32\), so the variance is below \(1.097(59/54)<1.21=(11/10)^2\). For eight, \(\gamma^{14}>1-70/256=93/128\), giving variance below \(1.097(1+128/93)/2<2\). Equation (5) with zero mean error separates \(t=1/2\) in both domains. The number 361 counts systems in one batch for this mathematical control. It does not count repetitions or prove experimental precision. Unknown geometry, noisy coefficients or further disturbance would need actual dilution tests with error margins.

**Learning the correction from blanks alone.** The geometry need not be supplied in advance in this control. For each order, the identity for \(R_{ki}\) permits the backward recursion
\[
 b_{ki}=(1-\gamma)\left(R_{ki}-\sum_{k<j<i}b_{ji}R_{kj}\right),
 \quad k=i-1,\ldots,1 .
\]
Thus separate blank batches suffice in principle. Freeze the coefficients before independent calibration and source runs. For a quantitative perturbation check suppose all off-diagonal moment estimates for all orders differ by at most \(\xi\). Put \(a=(m-1)(1-\gamma)\). Since \(|R_{kj}|\le1\) for \(k\ne j\) by the coefficient formula and \(\sum_{k<i}|b_{ki}|\le1-\gamma^{i-1}\), subtracting the recursions and summing absolute values gives
\[
 \Delta_i=\sum_{k<i}|\widehat b_{ki}-b_{ki}|
 \le a\big(2\xi+(1+\xi)\Delta_i\big).
\]
If \(a(1+\xi)<1\), the scaled coefficient error is at most \(p=2a\xi/[(1-a(1+\xi))\gamma^{m-1}]\). The added mean-response error is at most \(p\), since each raw response operator has norm at most one. The blank standard deviation increases by at most \(\sqrt h\,p\) by the triangle inequality, also with order mixing. At the last parameters \(\xi=10^{-3}\) gives \(p<0.0004\) in both domains, leaving both separations strict. Estimating this many moments could be expensive. Each raw product is bounded in modulus by \((n+N)^2/n\), permitting finite independent-run estimates and a union bound. The recursion is proved for the control model. It cannot replace verification of response on the actual physical preparations.

Frozen 2026-12-26 17:57:19 UTC.
