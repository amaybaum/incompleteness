# F • Five settings, independent first attempt

## Exposure and scope

I read the supplied blinding scope first, then the static brief. The brief gave both proposed endpoints and singled out \(1/2\). Those numbers were known to me before deriving the bounds. I have no recalled prior encounter with this specific problem or its solution. I knew the general methods of deterministic Bell bounds, Hilbert space bounds for correlations, and Pauli matrices. I received no proposed route, author evidence or other attempt. I used no outside source, empirical input, physical programme, numerical search or proof software.

## Result and conventions

Write \(J\) for the all-ones matrix of order five, \(I\) for the identity, and \(M=J-2I\). For the specified family \(C=tM\) the exact nonnegative intervals are

- Local classical \(0\le t\le 3/7\).
- Quantum \(0\le t\le 5/11\).

Thus \(1/2\) is beyond both. It gives well-defined, nonsignalling probabilities, as does every \(0\le t\le1\). Larger \(t\) gives a negative probability.

All 25 conditional laws must hold in a single experiment. Write \(X,Y\) for the settings, \(A,B\) for the signs and \(i,j\) for specific labels. The source variable is independent of the **pair** \((X,Y)\). All pairs must be accessible to test all the laws. Independent full-support choices on the two wings suffice. The bounds use the sum of conditional correlations with specified coefficients, so no uniform sampling assumption is needed. In a local classical model the conditional response given the source factors into a law for each wing depending only on that wing's setting and the source. There is no postselection. In the quantum model a single state, independent of the choices, is used with separate local binary measurements, one per setting. The tensor product convention suffices. The upper bound also covers commuting wings, and no bound on dimension or restriction to projective measurements is needed for it.

For signs \(s,r\) the indicator of a joint outcome is \((1+sA)(1+rB)/4\). With zero conditional means its expectation is exactly \((1+sr C_{ij})/4\). Thus proving the two means vanish and calculating \(C_{ij}\) proves every probability.

## Local necessity

At a given source value one can sample a response table of five signs per wing using the local response laws with independent draws, including independent draws across the two wings. This mathematical coupling preserves every observed pair law by factorization. By joint setting independence the same distribution of tables works for all pairs. It is therefore sufficient for an upper bound to handle deterministic tables \(a,b\in\{-1,1\}^5\).

Use the coefficient matrix \(H=5J-13I\). With \(m=\sum_i a_i\),
\[
a^{\mathsf T}Hb=\sum_j(5m-13a_j)b_j\le\sum_j |5m-13a_j|.
\]
A simultaneous change of both tables' signs preserves the score. Take \(m>0\), which leaves only three cases because there are five signs.

| \(m\) | Number of positive \(a_i\) | Maximum over \(b\) |
|---|---|---|
| 1 | 3 | \(3\cdot8+2\cdot18=60\) |
| 3 | 4 | \(4\cdot2+28=36\) |
| 5 | 5 | \(5\cdot12=60\) |

Averaging gives \(\sum_{ij} H_{ij} C_{ij}\le60\). The proposed family has score \((5\cdot8+20\cdot5)t=140t\), hence \(t\le3/7\). No assumption on outcome means entered this bound.

## Local attainment

Use the following shared randomness independently of the settings.

- With probability \(2/7\), take all entries of both tables equal to one shared fair sign.
- With probability \(5/7\), uniformly permute \((1,1,1,-1,-1)\), multiply the whole table by a fair sign to obtain \(a\), and set \(b=-a\).

Each branch has zero means. In the second branch all off-diagonal \(\mathbb E[a_i a_j]\) coincide by permutation symmetry. Since \((\sum_i a_i)^2=1\), their value is \((1-5)/20=-1/5\). The mixture gives diagonal correlation \(2/7-5/7=-3/7\) and off-diagonal correlation \(2/7+(5/7)(1/5)=3/7\). It lies on the required line and attains the upper bound.

## Quantum necessity

Regard the two binary observables on the joint space as \(A_i,B_j\). For a binary measurement with positive effects summing to identity the difference of the effects is a self-adjoint contraction, so its square is at most identity. With commuting wings, the correlation is the expectation of \(A_i B_j\) in a common state \(\omega\). In particular this holds for tensor factors, where the observables are extended by identity on the other factor.

Put \(P=J/5\) and \(Q=2P-I\). Because \(P\) is an orthogonal projection, \(Q\) is symmetric and orthogonal. Write \(D_i=\sum_j Q_{ij} B_j\). Orthogonality gives
\[
\sum_i D_i^2=\sum_{jk}\left(\sum_i Q_{ij}Q_{ik}\right)B_jB_k=\sum_j B_j^2 .
\]
No commutation between different measurements on the same wing was used. Positivity and cross-wing commutation give
\[
0\le\sum_i\omega((A_i-D_i)^2)
=\sum_i\omega(A_i^2)+\sum_j\omega(B_j^2)-2\sum_{ij}Q_{ij}C_{ij}.
\]
Consequently \(\sum_{ij} Q_{ij} C_{ij}\le5\). The diagonal entries of \(Q\) are \(-3/5\) and the others \(2/5\), so this score on \(tM\) is \(11t\). This proves \(t\le5/11\), even allowing biased outcomes.

## Quantum attainment

Let \(R=I-P\). Then \(M=3P-2R\), \(Q=P-R\). Set
\[
S=\sqrt{15/11}\,P+\sqrt{10/11}\,R,\qquad
u_i=Se_i,\qquad v_j=QSe_j
\]
using the standard basis of \(\mathbb R^5\). The diagonal of \(S^2\) is \((15/11)/5+(10/11)(4/5)=1\), so all these vectors are unit. They satisfy
\[
u_i^{\mathsf T}v_j=(SQS)_{ij}
=\left((15/11)P-(10/11)R\right)_{ij}=(5/11)M_{ij}.
\]

Here is a measurement model for these inner products. Use the matrices
\[
X_0=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
Y_0=\begin{pmatrix}0&-\mathrm i\\\mathrm i&0\end{pmatrix},\quad
Z_0=\begin{pmatrix}1&0\\0&-1\end{pmatrix}
\]
and the two-dimensional identity \(I_2\). These three matrices are traceless Hermitian involutions and anticommute in distinct pairs by multiplication. Take the five matrices
\[
(\Gamma_1,\ldots,\Gamma_5)=
(X_0\otimes I_2,\ Y_0\otimes I_2,\ Z_0\otimes X_0,\
 Z_0\otimes Y_0,\ Z_0\otimes Z_0).
\]
They are traceless Hermitian involutions. Each pair anticommutes in exactly one tensor factor and commutes in the other. Thus for real \(x\), \(G(x)=\sum_k x_k\Gamma_k\) is traceless Hermitian and \(G(x)^2=\|x\|^2 I_4\). Cyclicity of the finite trace and anticommutation give \(\operatorname{Tr}(\Gamma_k\Gamma_l)=4\delta_{kl}\), hence \(\operatorname{Tr}(G(x)G(y))/4=x^{\mathsf T}y\).

Take \(\Phi=\frac12\sum_{h=1}^4 |h\rangle\otimes|h\rangle\) in \(\mathbb C^4\otimes\mathbb C^4\). Measure \(G(u_i)\) and \(G(v_j)^{\mathsf T}\) in that basis, using sign projectors \((I_4\pm O)/2\) for observable \(O\). The ordinary transpose on the second wing matters for the imaginary entries. Expanding the double sum gives
\[
\langle\Phi|U\otimes V|\Phi\rangle
=\tfrac14\sum_{h,k}U_{hk}V_{hk}=\tfrac14\operatorname{Tr}(UV^{\mathsf T}).
\]
Each mean vanishes by tracelessness, and the correlation equals \(u_i^{\mathsf T}v_j\). This directly realizes the required table with finite-dimensional projective measurements. No general vector representation theorem is assumed.

## Interval coverage

At either attained endpoint \(t_*\), multiply the first output by an independent sign of mean \(t/t_*\) for \(0\le t\le t_*\), choosing its positive probability as \((1+t/t_*)/2\). This preserves each zero mean and scales every correlation by \(t/t_*\). Even if quantum measurements must be projective and the state pure, use a local qubit prepared with amplitudes equal to the square roots of the two sign probabilities, and tensor the first observable with \(Z_0\) on that qubit. The indicator identity above supplies all joint masses throughout each interval.

## Adverse checks and limits

The strongest apparent counterexample at \(1/2\) is that **any two rows against all five columns** admit a local model there. For two chosen rows give the first wing two independent fair signs \(a_1,a_2\) indexed by those rows. Share them with the second wing, which picks one of the two row indices \(K\) uniformly and independently, returning \(M_{Kj}a_K\) on input \(j\). Only the matching index contributes to the correlation, giving \(M_{ij}/2\) with zero means. The model depends on which two rows were retained. No single model extends to all five rows since the full quantum score would be \(11/2>5\). This checks why smaller setting tests could miss the obstruction.

Independence of the source from each setting separately is insufficient. For example, on labels modulo five, choose independent uniform \(X,D\), let \(Y=X+D\), and give the source \(D\) together with independent signs \(U,W\), where \(U\) is fair and \(\mathbb E W=t\). The settings are mutually independent uniform, and each is individually independent of the source. Their pair reveals \(D\). The local outputs \(U\) and \(UW(1-2\mathbf 1_{D=0})\) then give the entire table for every \(0\le t\le1\). This fails the stipulated joint independence and identifies where it is essential.

The results concern only the stated exact static family and the experimental conventions above. I see no unresolved mathematical step under those assumptions. The derivation is analytic and self-contained, without a machine check.

Frozen on 2026-12-26 at 17:27:41 UTC before comparison.
