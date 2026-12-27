# G4-SOURCE first paper tier

**Goal link (§A.47).** Determine whether the spectral obstruction concerns the phase-locking reconstruction method, distinguishes branches for an available observer, or leaves the branches equivalent on a specified menu. This serves #1052 and the observer-domain objective of #914. [Observer-domain amendment][amendment] · [Programme decision][owner]

**Authorization and baseline.** The instruction below is quoted from owner amaybaum’s 2026-12-01 coordinating-session decision, recorded by 15:28 UTC in #914 comment 7315988827.

> Adopt the reviewed observer-domain amendment at e9c856bb.
>
> Approve P1/P3/P5 and the interface comparison as the first paper tier.
>
> Use the three-cycle and equally spaced quantum Hamiltonian as complementary controls.
>
> Determine whether spectral obstructions represent physical limitations, observationally irrelevant distinctions or limitations of the reconstruction method.
>
> Preserve the phase-locking lemma as conditional.
>
> Defer the remaining paper components and K1–K3. Resolve the exactness discrepancy before proposing computational execution.

This paper result is for independent review. The original plan is pinned at 80039b6fb9830714b7856394ab2f4ba2878c489f, the adopted amendment and its review at e9c856bb31c274f56bb013154f8e0dd5372d5722, and the scientific source baseline at main 0503c587dce4b9e305e706bc292184d929751ea6. The argument uses paper algebra within the approved tier. [Owner record][owner] · [Original plan][plan] · [Amendment][amendment] · [Amendment review][amendment-review] · [Baseline][main]

| Approved item | Paper outcome | Residual question |
| --- | --- | --- |
| P1, Q1(a) and Q1(c) | Real-logarithm spectral obstruction on the stated class. Exact reversal identity including the principal branch's $-1$ block. | When that block survives reduction non-scalarly, the spectrum of the full effective generator requires separate analysis. |
| Common-interface comparison | Equality for all protocols in the declared native-tick comparison menu. Exact distinction at the supplied $t=1/3$ readout. | A physical source for the preparation and fractional-time record is open. |
| P3, Q4 | Closed-form exact failures for the ring and the path compression. Circulancy alone fixes neither the spectrum nor its gap conditions. | A graph compression gives no effective configuration-space operator without an observer model. |
| P5, Q5 | Conditional sufficient coefficient test for identifying level pairs under (G1)–(G3) and an eigenbasis condition with no spectral or pairing input. | The eigenbasis condition and continuous transition data are mathematical inputs. Their physical availability on an OI interface is open. |

## 1. P1. Real logarithms and time reversal

Write $U=U_\varphi$ on the full finite configuration carrier of dimension $N=nm$, and take the native time step as one. O1 is a Hermitian $H$ satisfying $e^{-iH}=U$. O1-dil is that same operator read through the ancilla-marginal visible projectors, so its spectrum is the full spectrum. Use the trace representative of O2,
\[
L_\rho(H)=\operatorname{Tr}_H[(I_V\otimes\rho_H)H],\qquad
\rho_H=\operatorname{diag}(p_1,\ldots,p_m).
\]
The effective operator defined by the bath split differs from $L_\rho(H)$ at most by an energy origin. This is an initial Hamiltonian generator for the reduced channel under the specified interpolation and product preparation. Its use as the generator over a window requires the approximation conditions in Main §3.2. The phase-locking lemma uses the specified continuous transition data and its explicit assumptions. [Fixed objects and branches][objects] · [Effective generator][effective] · [Conditional lemma][lemma]

### Q1(a). Obstruction for B-REAL

For B-REAL, $H=iA$ with $A$ real antisymmetric and $e^A=U$. Since $\det e^A=e^{\operatorname{tr}A}=1$, the permutation must be even. Conversely, a real orthogonal matrix of determinant one has real planar rotation blocks and $+1$ axes, with the $-1$ axes paired into rotations by $\pi$. Choosing the corresponding real antisymmetric rotation generators gives a real antisymmetric logarithm. A cycle of length $L$ contributes one axis at $-1$ precisely when $L$ is even. The principal branch is B-REAL exactly when there are no even-length cycles. Otherwise the principal convention puts the whole $-1$ block at $+\pi$, and a real logarithm can be chosen only after pairing those axes. [Plan branch rules][objects] · [Landed interpolation correction][interpolation]

Entrywise conjugation $K$ gives $KHK=-H$. Thus the spectrum counted with multiplicity pairs $E$ with $-E$. The same holds for O1-dil. In O2 the matrix $-iL_\rho(H)$ has entries $\sum_h p_h A_{ah,bh}$. It is real antisymmetric, so the trace representative pairs about zero as well. A scalar shift changes the center and leaves all gaps invariant. The symmetry argument uses real hidden weights and the factorized conjugation in the stated configuration basis. It applies whether the microscopic bijection is linear or nonlinear. The transformation $H\mapsto-\overline H$ acts trivially on the B-REAL representative. [Audit W2 and landed scope][real] · [Landed interpolation correction][interpolation]

On a spectrum of distinct levels, let $d$ denote the operator dimension ($N$ for O1 and O1-dil, $n$ for O2).

- For $d\ge 3$, a zero level and a nonzero pair give $\omega_{a,0}=\omega_{0,-a}$. With no zero level there must be two positive levels $a>b>0$, and $\omega_{a,-b}=\omega_{b,-a}$. Thus (G2) fails.
- For $d\ge 4$, there are two positive levels $a>b>0$. The identity $\omega_{a,-b}+\omega_{a,b}=\omega_{a,-a}$ uses three distinct pairs incident to $a$ and gives a nontriangle relation. Thus (G4) fails independently of the gap multiplicity test.
- For $d=3$ and (G1), the three positive gaps are $u,v,u+v$. A relation among the three pairs is the triangle relation up to orientation. Thus (G4) holds even when $u=v$. Repeated levels already fail (G1). The distinct-level (G4) thresholds above do not classify how to treat such repeated spectra.

Q1(a) is **OBSTRUCTION** on $\mathcal K_{\mathrm{even}}$ with B-REAL at these thresholds. The reviewed W7 nine-cycle is the landed three-visible-level example within this scope. C3 below exhibits a non-real branch that restores (G2) for a single cycle. [Approved Q1 and W7][q1] · [Main §3.1][interpolation]

### Q1(c). Principal reversal and the $\pi$ correction

For a two-slice rule $\varphi(a,b)=(b,F(b)-a)$ on the stated phase-space carrier, $R(a,b)=(b,a)$ gives $R\varphi R(a,b)=(F(a)-b,a)=\varphi^{-1}(a,b)$. Hence $U_R U U_R^{-1}=U^{-1}$. Put $W=\ker(U+I)$, let $P_W$ project onto $W$, and write $H_{\mathrm{pr}}=H_s+\pi P_W$ with $H_s$ the principal generator on $W^\perp$ and zero on $W$. Spectral calculus gives $U_R H_s U_R^{-1}=-H_s$ and $U_R P_W U_R^{-1}=P_W$. Therefore
\[
U_RH_{\mathrm{pr}}U_R^{-1}=-H_{\mathrm{pr}}+2\pi P_W .
\]
The principal spectrum on $W^\perp$ pairs about zero even for odd permutations. The states in $W$ have generator value $+\pi$ under this convention. Hence principal reversal only establishes the pairing on the stated complement. With $W=\{0\}$, it obeys the full anti-symmetry and B-REAL already applies. [Plan Q1(c)][q1] · [Prior review of the $-1$ block][review]

For a coordinate split in which both slices of each site lie in the same sector, $U_R=R_V\otimes R_H$. If $R_H\rho_H R_H^\dagger=\rho_H$, covariance of the partial trace gives
\[
R_V L_\rho(H_{\mathrm{pr}}) R_V^{-1}
=-L_\rho(H_{\mathrm{pr}})+2\pi L_\rho(P_W).
\]
For a positive hidden weight on every hidden basis state and nonempty $W$, the positive operator $L_\rho(P_W)$ is nonzero because $\operatorname{tr}[(I\otimes\rho_H)P_W]>0$. If the prior lacks full support this correction can vanish exactly when $P_W$ vanishes on the supported product subspace. In general, for this descended $R_V$, zero-centered anti-symmetry is equivalent to $L_\rho(P_W)=0$ and anti-symmetry after a scalar shift is equivalent to $L_\rho(P_W)$ being scalar. If the correction is non-scalar, the relation alone settles neither accidental spectral symmetry nor genericity of O2. With slices divided across sectors, reversal sends some visible coordinates to hidden coordinates and the stated factorization argument is unavailable. In particular it does not apply to the split of the current field from its retarded register. [Time-reversal scope][reversal] · [Companion realization][split]

Q1(c) therefore records the reversal **OBSTRUCTION** for O1 and O1-dil on $W^\perp$ when its distinct levels reach the thresholds above. The identity gives the exact condition for centered reversal anti-symmetry on O2 under a factorized split. A general O2 classification when even cycles occur remains **OPEN**. The identity constrains a chosen interpolation. The strongly continuous algebra path *driveQ* reaches the update's Heisenberg action, with neither a group law nor a generator established for the composite path. [Interpolation and path][interpolation]

## 2. One common-interface comparison

Fix the partition, preparation law, clock, interventions, readouts and retention for a common menu $\mathcal M$. Two descriptions belong to the same operational class on $\mathcal M$ exactly when every admitted finite protocol has the same joint law of retained records, including its adaptive choices when admitted. This quotient uses the full record laws. An O2 generator and its spectrum alone do not specify them. The following menus are comparisons; physical use requires a source for each operation. [Adopted comparison and stopping rules][amendment]

### The three-cycle at native ticks

On the three configurations $x=0,1,2$ with $Ue_x=e_{x+1\bmod 3}$, let $f_\ell(x)=3^{-1/2}e^{2\pi i\ell x/3}$ for $\ell=-1,0,1$. Take $H_0 f_\ell=(2\pi\ell/3)f_\ell$ and $H_1=H_0+2\pi|f_1\rangle\langle f_1|$. They are respectively the real-logarithm and shifted branches of C3. At each integer $k\ge0$, both flows equal $U^k$. Fix the same preparations, operations and recording rules at integer ticks, and use only native update powers between operations. The two descriptions give the same initial law. Given the same law of any record prefix and accompanying state, every allowed choice after that prefix applies the same operation to the same law, followed by an identical native update. The next record and state laws agree. Induction gives identical joint record laws, including in finite adaptive protocols whose actions use those records. This argument works with native operations directly and requires no postulate that they are quantum instruments. [C3 and integer-tick control][controls] · [Declared menus][amendment]

Thus the two branches are in the same operational class on the stated tick menu with branch-independent interventions and records at the ticks. Physical sourcing of the full instrument remains open. [Native instrument obligation][equiv]

### Supplied intermediate readout

The adopted mathematical comparison prepares $e_0$ at zero, uses the corresponding interpolation until $t=1/3$, and reads the site basis. Put $u_x=2\pi x/3-2\pi/9$ and $v_x=\cos(u_x-\pi/3)$. The amplitudes at site $x$ are
\[
\begin{aligned}
a_0(x)&=\tfrac13(1+e^{-iu_x}+e^{iu_x}),\\
a_1(x)&=\tfrac13(1+e^{-iu_x}+e^{i(u_x-2\pi/3)})
       =\tfrac13(1+2e^{-i\pi/3}v_x).
\end{aligned}
\]
The full site-basis probability distributions of the supplied readout are
\[
p_0(x)=\frac{(1+2\cos u_x)^2}{9},\qquad
p_1(x)=\frac{1+2v_x+4v_x^2}{9}\quad (x=0,1,2).
\]
The three cosines in each expression sum to zero and their squares sum to $3/2$, so each distribution sums to one. For $x=0$, $\cos(2\pi/9)>1/2$ makes $p_0(0)>4/9$. Since $v_0=\cos(5\pi/9)$ is strictly between $-1/2$ and $0$, $2v_0(1+2v_0)<0$ gives $p_1(0)<1/9$. The same nominal preparation and readout therefore distinguish the interpolations in the supplied menu. Choosing the interpolation freely changes this mathematical prediction. [Adopted fractional-time fixture][amendment]

| Protocol | Preparation | Clock and intervening operations | Readout and retention | Evidence level |
| --- | --- | --- | --- | --- |
| Native-tick comparison | Common input law fixed across descriptions | Integer clock, identical allowed interventions and powers of $\varphi$ between them | Same readout rules and retained records in the declared menu | Equality proved for the specified model and menu. Source of an operational instrument belongs to #914. |
| Fractional-time comparison | Ideal site basis $e_0$ | Supplied exact $t=1/3$ timing and choice of interpolation, with no other intervention | Ideal full site-basis measurement with stipulated recording of its label | Distinction proved for the supplied mathematical access. Native preparation of this basis state is unsourced. Even given that preparation, the corresponding fractional clock, interaction and persistent readout are unsourced. |
| Standard-QM comparison below | Ideal basis preparation | Supplied Hamiltonian flow in the assessed time range | Ideal basis readout with a recorded label, as for the fractional-time comparison | Ordinary unitary QM on its declared menu. It supplies a necessity control and carries no claim of physical sourcing by the native rule. |

The first missing source for promoting the supplied fractional comparison is native preparation of its specified initial state. The distinct operation on which the branch witness depends is a physically timed fractional readout and retained record. Neither the arbitrary logarithm nor the derived algebra path supplies that operation. Report **missing source** for the physical comparison and stop there. The landed O-ACC/O-REC AM1 negative is scoped to the tested data and does not close the native-instrument obligations. The paper witness gives a concrete target for #914 only if the whole preparation, clock, interaction and record chain can be sourced. [O-INS and phase source][equiv] · [Landed AM1 result][accrec] · [Adopted stopping rule][amendment]

### Equally spaced and degenerate quantum controls

Use any $\Delta>0$ and the stipulated normalized four-mode Fourier basis for the supplied standard-QM Hamiltonian $H_Q=V\,\operatorname{diag}(0,\Delta,2\Delta,3\Delta)V^\dagger$. The ideal basis preparations, timed unitary evolution, and basis readouts give the usual four-dimensional unitary quantum law. Its level and overlap conditions (G1) and (G3) hold. (G2) fails from the two adjacent gaps $\Delta$. (G4) fails from the star of three distinct pairs between level $0$ and the levels $\Delta,2\Delta,3\Delta$, since $\Delta+2\Delta=3\Delta$. The adopted degenerate comparison $V\,\operatorname{diag}(0,0,\Delta,2\Delta)V^\dagger$ yields an ordinary unitary quantum law with (G1) failing. These are independent countercontrols to necessity of (G1), (G2), or (G4) for unitary quantum operation in a declared mathematical menu. They provide no inference that the native sequence laws fit that comparison class. No accessible witness excluding a declared QM class has been sourced. [Adopted quantum controls][amendment] · [Conditional phase-locking hypotheses][lemma]

## 3. P3. Ring, interval and circulant spectra

These are single-particle operators of the kind specified in Q4. The graph compression acts on retained site amplitudes. An O2 reduction would require a specified configuration-space factorization, source law, prior and interpolation. The site calculation determines the full and compressed operators below and leaves a separate O2 classification **OPEN**. [Q4 objects and methods][ring-plan]

- **Ring.** For $N\ge3$, the nearest-neighbor adjacency $S+S^\dagger$ of the cyclic shift $S$ has Fourier eigenvalues $E_k=2\cos(2\pi k/N)$. Modes $1$ and $N-1$ are different and have equal energies strictly below $E_0$. (G1) fails exactly, and the two labeled nonzero gaps from $E_0$ coincide. If repeated energies are collapsed to distinct numerical levels, this is a different spectral input. The phase-locking test on the ring has already failed (G1) on its original modes, so a (G4) classification on collapsed levels is left open here.
- **Proper interval compression.** On $n<N$ consecutive sites, compression deletes the wrap edge and gives the path adjacency. The vectors $\sin(\pi k j/(n+1))$ for $1\le j,k\le n$, with zero boundary values at $j=0,n+1$, give eigenvalues $2\cos(\pi k/(n+1))$. They are strictly ordered and pair under $k\mapsto n+1-k$. Equivalently the alternating sublattice sign conjugates the path adjacency to its negative. Thus (G1) holds, (G2) fails for $n\ge3$, and (G4) fails for $n\ge4$ by the distinct-level argument in §1. At $n=3$, (G4) follows from (G1). Further cosine coincidences do not enter these verdicts. The sine eigenbasis can have nodes, so this check supplies no (G3) conclusion.
- **General Hermitian circulants.** The Fourier basis diagonalizes them, and any real list of levels specifies a Hermitian circulant through that basis. A repeated list entry can fail (G1), and the equally spaced example in §2 fails (G2) and (G4). Conversely a choice off the finite collection of proper linear coincidence hyperplanes has distinct levels and gaps and only triangle relations among three different pairs. To see that the forbidden relation is proper, regard its coefficients as an incidence balance of three directed edges. Three distinct unordered edges can balance identically only as a directed triangle. Circulancy alone therefore supplies no general yes/no verdict for (G1), (G2) or (G4). The flat Fourier moduli make the specific diagonal-moduli test in §4 uninformative, in agreement with the coefficient-route caution in the audit.

These failures concern exact relations. If each labeled level is reported with absolute error at most $\epsilon$, an exact level coincidence can split by at most $2\epsilon$, an exact equality of two gaps by at most $4\epsilon$, and an exact three-gap relation acquires residual at most $6\epsilon$. Conversely a measured residual above its bound excludes that exact relation under the stipulated errors. No precision is supplied for the physical observer by the ring or path. [Named Q4 tests][ring-plan] · [Audit W4 and W6][ring-audit]

## 4. P5. Conditional coefficient identification of level pairs

Let $H=V\operatorname{diag}(E)V^\dagger$ have $n\ge3$ and satisfy (G1)–(G3). Use the mathematical data $T_{ij}(t)$ of the phase-locking lemma, for all basis pairs and exact continuous times. This is the reconstruction data of Q5. Define $w_{ik}=|V_{ik}|^2>0$. For each positive frequency $g$, (G2) gives a unique unordered pair $e(g)=\{a,b\}$ with difference magnitude $g$, which the data have yet to label. Write $A_g^{ii}$ for its diagonal Fourier coefficient. (G3) makes $q_g(i)=\sqrt{A_g^{ii}}=\sqrt{w_{ia}w_{ib}}$ positive. For three different positive frequencies $g+h=k$, test
\[
S(g,h;k)=\sum_i \frac{q_g(i)\,q_h(i)}{q_k(i)}=1 .
\]
Every true level triangle passes, since the ratio is the normalized moduli column of the shared middle level. [Q5][p5-plan] · [Fourier convention and coefficient formula][lemma] · [Audit W6][ring-audit]

### Eigenbasis condition and genericity

Impose the following condition solely on the absolute squares of the eigenbasis. For every $\gamma\in\{-\tfrac12,0,\tfrac12,1\}^n$ with $\sum_j\gamma_j=1$ that is not a unit coordinate vector, require
\[
F_\gamma(V)=\sum_i\prod_j w_{ij}^{\gamma_j}\ne 1 .
\tag{1}
\]
This finite condition is invariant under row and column permutations. Checking it uses the eigenbasis moduli alone. It holds on an open dense subset of complex unitary eigenbases with all entries nonzero.

- If $\gamma$ is nonnegative and is not a coordinate vector, it has two entries $1/2$. On unitaries with all entries nonzero tending to the identity, the corresponding sum of square-root products tends to zero.
- If $\gamma_j=-1/2$, choose a first row with its $j$ entry zero and all other entries nonzero. Complete that row to a unitary and approach it by unitaries with all entries nonzero. The first-row term tends to $+\infty$, and the other terms are positive.
- The domain of unitaries with all entries nonzero is connected. For each entry, the column projection to the unit sphere is a submersion and the entry-zero locus has real codimension two. A path in the connected unitary group can be perturbed with its endpoints fixed to be transverse to all finitely many such loci, so it misses them. This also gives density of the domain. On it every $F_\gamma$ is real analytic. The preceding two tests make $F_\gamma-1$ non-identically zero for each $\gamma$, so its zero set has empty interior. A finite intersection of the resulting open dense sets gives (1).

Thus (1) is a genuine genericity condition on the mathematical class of complex eigenbases. No claim of genericity on the available OI interpolations or observer windows follows. [Coefficient route request][p5-plan]

### Identify triangles and then pairs

For the three candidate edges $e(g),e(h),e(k)$, the exponent vector in $S$ counts the endpoints of the first two edges with weight $+1/2$ and those of the third with weight $-1/2$. It has the form tested in (1). If it is a coordinate vector $e_b$, both numerator edges meet at $b$, the denominator avoids $b$, and its two ends cancel the two other numerator endpoints. Hence the edges are precisely a triangle. Conversely every actual triangle passes. Thus the test marks exactly the level triangles from the labeled frequencies. This step distinguishes false additive relations without deriving the spectral condition (G4).

Build the adjacency graph on the frequency labels by joining two labels iff they occur together in a marked triangle. In a complete graph on the levels, this says their edges meet. Each recovered level is one maximal clique containing no marked triangle. Indeed, if two edges of a clique meet at $a$, any edge in the clique avoiding $a$ must join their other endpoints and completes a marked triangle. The cliques with no such triple are stars, and the maximal ones include all edges at their center. An edge belongs to the two stars of its endpoints. The description also separates the size-three stars at $n=4$ from the actual marked triangles. Thus the frequency-to-pair association is determined up to relabeling.

**Second written check (§A.31).** Use the unique largest frequency $D$, which is the diameter between the two extremal levels. Each marked triangle containing $D$ gives one interior level's two complementary distances to the extrema. For one interior level choose either complementary distance as its distance to the left endpoint. This fixes the reflection convention. For every other interior level exactly one of its two distances is adjacent to that chosen edge in the marked triangles. The edge to the left endpoint shares that endpoint and belongs to a triangle. The edge to the right endpoint is disjoint from the chosen edge and belongs to none with it. This identifies all positions relative to the left endpoint and hence all pair frequencies by their differences. At $n=3$ the single interior level requires only the initial orientation choice. Both reconstructions use the full marked relation, with independent incidence and metric recovery arguments. [Second-check rule][decision]

If a second same-dimension description obeying (G1)–(G3) gives the data, its true triangles all pass the test whether or not its eigenbasis satisfies (1). It has exactly $\binom n3$ triangles with distinct labeled triple-sets by (G2). The data have exactly that many passing triples from the first description. Thus the second description has the same marked triangles, which is enough for the pair-identification conclusion.

**Scope and pressure tests.** The sufficient input is the exact coefficient data together with (G1)–(G3) of the comparison class and (1) for one source. Flat Fourier moduli give $w_{ij}=1/n$ and $F_\gamma=1$ for every $\gamma$ here. The test then classifies no false additive coincidence and cannot certify pair association by this route. For B-REAL, conjugate mirror eigenvectors have equal moduli, and (G2) fails on the distinct-level range checked in §1. With repeated gaps the Fourier coefficient accumulates several contributions and the single-pair expression for $q_g$ is unsupported. Time reversal with a permutation of rows does not generally give pointwise equal moduli. The conditional theorem covers spectra failing (G4), such as C2 with a unitary basis chosen in the open dense set of (1). Conversely (G4) is compatible with a flat Fourier basis, so it does not imply (1). The proof uses no H-BG classification. It establishes the pair-identification step requested in Q5 and leaves any claim about physical selection of the data or eigenbasis outside its scope. [Original Q5 criterion and limitations][p5-plan] · [H-BG comparison][bg]

This is the conditional **SUFFICIENT** outcome of Q5, hence the **D-COEF** report under the plan. It uses an eigenvector condition and is separate from criterion 2's demand for a strictly weaker spectral condition. The ordinary phase-locking lemma retains its own hypotheses. [Decision rules][decision]

## 5. Controls, decision and review checks

The relevant plan controls are passed by the following hand checks. C5 and C6 guard deferred P4 and P2(c) respectively.

| Control | Check |
| --- | --- |
| C1 | The declared Hermitian matrix has characteristic polynomial $x^3-6x^2-9x+9$. Sign changes on $(-2,-1),(0,1),(7,8)$ give three distinct levels. Their mean is $2$, where the polynomial is $-25$, so adjacent gaps are distinct. An eigenvector proportional to $(x^2-6x-4,x-5-6i,3+2i-2ix)$ has nonzero components at all three roots. The only potential zeros of the first component are $3\pm\sqrt{13}$, where the polynomial reduces to $-5x+9\ne0$. Thus (G1)–(G3) hold. The three-level (G4) statement is a consistency check. |
| C2 | The two six-mark spectra in the plan each give the fifteen different positive gaps $1,2,\ldots,13,16,17$. For the first spectrum, gaps $1,2,3$ come from pairs $\{0,1\},\{10,12\},\{1,4\}$. For the second they come from $\{0,1\},\{11,13\},\{8,11\}$. In both cases $1+2=3$ is nontriangle. Both satisfy (G2) and fail (G4). |
| C3 | The three-cycle spectra are $\{-2\pi/3,0,2\pi/3\}$ and $\{-2\pi/3,0,8\pi/3\}$. The first repeats $2\pi/3$, and the second has distinct gaps $2\pi/3,8\pi/3,10\pi/3$. Each satisfies (G4) by the three-level check. The integer and supplied fractional record checks are in §2. |
| C3b | A four-cycle is an odd permutation. Principal levels $\{-\pi/2,0,\pi/2,\pi\}$ are equally spaced and fail (G2), while the $+\pi$ level is unpaired about zero. The B-REAL argument does not apply. |
| C4 | The stated real rank-one projection $P$ gives a gate $e^{i\pi tP}$ whose group generator for that gate is $-\pi P$, real symmetric. The gate and the derived composite *driveQ* path are outside the B-REAL and principal reversal generator conclusions. |
| Adopted QM controls | The equally spaced example fails (G2) and (G4), and the degenerate example fails (G1), even though each supplied law is the ordinary unitary quantum law. |

The unit-level **D-OBS** rule also tests all Q2 routes. Q2 is deferred, so only the stated Q1 obstruction and the separate interface conclusions are available in this tier. **D-DER** and **D-WEAK** receive no verdict here. The P5 result gives **D-COEF** under its explicit mathematical condition. The observed relation between spectral data and accessible records is conditional on the named menu. The #914 physical classification stays open. The W7 manuscript correction is already landed, and any consumer status change follows the separate decision required by the original plan. [Original hand controls][controls] · [Decision rules and consumer map][decision] · [#1702 completion][main264]

### Coordination, exactness and evidence

- **#914.** The operational quotient definition uses the common sourced menu required by the programme decision. The native preparation, setting, record and access gates for O-INS and the row 8 phase-source obligation still govern physical use. The landed AM1 record supplies the scoped control context. The present fractional result gives a target operation to source and no evidence of an available instrument. [Reconstruction obligations][equiv] · [Landed AM1 result][accrec]
- **#1217 and #1698.** The field-level complex structure in the COMPLEX-CARRIER report is conditional on LIN and LIFT outside the null modes. H-ZM is the additional route for a quotient of the static zero modes, with physical sourcing open. This tier uses no map from that field-level $J$ to O1 or O2, which remains open. P6(c) remains separate and uses the EMERGENT-LIN observer-field definition if later approved. [Complex-carrier record][carrier] · [Plan boundaries][boundaries]
- **K1 exactness resolution for a later proposal.** Bind the computational contract to exact labels for each reported certified class. An all-exact K1 can use the rational cyclotomic input matrices and exact real algebraic roots of their characteristic polynomials, with a stated feasible budget. If numerical routing is proposed instead, amend the “all exact, no floating point” description explicitly so that floating point only orders cases and never certifies or excludes a case. A sample of certified passes supports that sample alone unless an independent completeness argument covers the remaining classes. After checking (G1) by characteristic-polynomial squarefreeness, dividing the energy-difference resultant by its $z^n$ factor and checking squarefreeness of the remainder tests nonzero gap multiplicity for (G2). (G4) requires its own exact test. Identify the directed level pairs from the isolatable real roots, test $\omega_1+\omega_2=\omega_3$ exactly among three distinct unordered pairs, and test incidence against the triangle condition. K2 yields only equal-gap candidates and K3 concerns bounded ring/interval instances. None of K1–K3 is executed or certifies a result of this tier. K4 and any manuscript action retain their separate gates. [Original K scopes][compute] · [Adopted exactness requirement][amendment]

**Review checklist.** Check the B-REAL parity and level thresholds, the principal $+\pi$ correction and its partial trace, and the restricted jointly recorded tick equality against the exact fractional witness. Check that the two standard-QM controls answer necessity in the declared mathematical family. Verify the P3 compression boundary and the P5 moduli genericity proof, marked-triangle identification and independent endpoint check. Check that (G1)–(G3), the source limits, the deferred decision rules and the K1 exactness distinction remain explicit. [Paper order and review scope][paper]

**Evidence trace (§A.42).** The original plan supplies the approved P steps, controls and verdict rules, and the adopted amendment supplies the exact comparison and stopping rule. They and their reviews are supporting files on the same #1705 branch and are required with this report for any landing. The audit and original review document the initial proof obligations and controls, including prior acceptance of the landed W7 case. The results above present their paper derivations and controls. Main, GR, SM, the landed #1702 correction, AM1 and the COMPLEX-CARRIER report are pinned main sources for the objects, dependencies and scope qualifications. #914 comment 7315988827 supplies authorization and programme provenance. #914 and #1217 Issue entries identify the responsible physical-sourcing lanes. No off-main result of those lanes is used as mathematical support. [Original plan][plan] · [Amendment][amendment] · [Prior review][review] · [Main pin][main]

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[main]: https://github.com/amaybaum/incompleteness/commit/0503c587dce4b9e305e706bc292184d929751ea6
[plan]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L1-L30
[amendment]: https://github.com/amaybaum/incompleteness/blob/e9c856bb31c274f56bb013154f8e0dd5372d5722/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-OBSERVER-DOMAIN-PROPOSAL.md#L7-L47
[amendment-review]: https://github.com/amaybaum/incompleteness/blob/e9c856bb31c274f56bb013154f8e0dd5372d5722/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-OBSERVER-DOMAIN-REVIEW.md#L1-L10
[review]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-REVIEW.md#L185-L251
[objects]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L35-L56
[effective]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L342-L349
[lemma]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L232-L246
[interpolation]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L264-L276
[real]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-AUDIT.md#L176-L215
[q1]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L63-L83
[reversal]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-AUDIT.md#L220-L238
[split]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/SM.md#L252
[controls]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L191-L203
[equiv]: https://github.com/amaybaum/incompleteness/issues/914
[accrec]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-AM1-RESULT.md#L26-L38
[ring-plan]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L126-L133
[ring-audit]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-AUDIT.md#L257-L288
[p5-plan]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L135-L147
[decision]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L161-L189
[bg]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/GR.md#L166-L181
[main264]: https://github.com/amaybaum/incompleteness/pull/1702#issuecomment-7313434145
[carrier]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L501-L537
[boundaries]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L254-L279
[compute]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L242-L252
[paper]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L205-L227
