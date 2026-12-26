# Three results on preparations and joint tests

**Private technical review • OI 3.2.2 • 26 December 2026 • Version 1**

**Decision.** Retain all three mathematical results with the qualifications below. Revise the composition proposal before considering execution. The mathematical tests are reliable enough to serve as controls. The physical availability of the required preparations, interactions and records is unresolved.

I reconstructed the arguments after reading the handover. This is a separate derivation by a different model family with access to the previous work. Prior conclusions were visible. Outside specialist validation remains unavailable. Experimental blinding remained in force. Each numbered proof below is a written proof. “Lean” identifies narrower statements checked by the kernel. “Exact check” means integer or rational computation with stated coverage. “Known” refers to the public sources in the bibliography. Physical judgements and recommendations are assessments.

## 1. Exclusion by joint measurements

### 1.1 Precisely what the result says

Let $q\ge2$ be an integer and let $V=(\mathbb Z/q)^{2n}$, with coordinates $z=(x,y)$. The weights $U,V'$ of two preparation procedures are real, sum to one and may be signed. Each procedure may be an arbitrary mixture. Each block may have internal correlations. A comparison fixes the same reference procedure under both hypotheses. All blocks so produced are independently prepared. A fresh copy of a mixture samples its mixing variable afresh.

**Theorem F, sufficient form.** Suppose one can read the sum of the full contents of $q$ blocks, coordinatewise modulo $q$. Only two settings are needed. In one, all $q-1$ references are from $U$. In the other they are all from $V'$. If the two targets give identical distributions at both settings, $U=V'$. No subensemble labels, selection, single-cell tomography, positivity or prior calibration of individual entries are needed. A deterministic readout of the statistic can be replaced by any known readout that is injective on the relevant distributions.

The purely algebraic assertion works on every finite abelian group and with any positive number of repeated references **when the corresponding sum can be read**. The number $q$ here is a sufficient block count to implement this measurement using the specified contacts. For a vector alphabet over a field of order $p^k$ the additive exponent is $p$. Alphabet size and exponent must be distinguished.

### 1.2 Implementation over a ring

A split linear contact acts as $x'=Gx$, $y'=G^{-T}y$ on the lists of cells. It preserves the pairing $x\cdot\tilde y-y\cdot\tilde x$. One may read $x$ on some output cells and $y$ on disjoint cells. These are often called CSS measurements. Merely checking that two rows pair to zero can leave a basis completion question over a ring. The following explicit operation settles it for these rows. Do this independently at each of the $n$ positions, using $q$ blocks.

$$
\begin{array}{lll}
x'_1=\sum_i x_i,&x'_2=x_2,&x'_j=x_j-x_2\quad(j>2),\\
y'_1=y_1,&y'_2=\sum_i y_i,&y'_j=y_j-y_1\quad(j>2).
\end{array}
$$

The unchanged $x_2,y_1$ recover the tails, then the two sums recover $x_1,y_2$. Expanding the dot product gives the old dot product plus $q x_2y_1=0$. Hence the displayed $y$ transformation is the inverse transpose. Read the first block in $x$, the second in $y$. No inverse of a non-unit is taken. This supplies the basis-completion argument that a commutation check alone would leave open. **Lean** checks the pairing identity and recovery in `Contacts.blocks` and `Contacts.recover`.

### 1.3 An independent cancellation proof

For a reference weight $u$, define the convolution operator $C_u f(z)=\sum_t u(t)f(z-t)$ and its transpose $C_u^* f(z)=\sum_t u(t)f(z+t)$. Direct reindexing proves adjointness for the ordinary real dot product. Since translations commute, $C_uC_u^*=C_u^*C_u$. Thus $\|C_u f\|^2=\|C_u^* f\|^2$ and the two kernels coincide.

If $C_u^2 f=0$, put $g=C_u f$. Then $C_u^* g=0$ and $\langle g,g\rangle=\langle C_u^* g,f\rangle=0$. Therefore $C_u f=0$. Induction removes every extra power. Apply this to $d=U-V'$ with $u=U,V'$ separately. Equal readouts mean $C_u^{q-1}d=0$. At zero, $C_u^* d(0)=\langle u,d\rangle=0$ for both choices. Subtracting gives $\langle d,d\rangle=0$. This argument uses the additive group alone. **Lean** checks the finite sums, translation, adjoint, commutation, positive definiteness, removal of powers and conclusion in `Exclusion.exclusion`.

As a second check, let $\widehat f(k)=\sum_z f(z)\exp(2\pi i\, k\cdot z/q)$. Product preparation gives readout difference $\widehat d(k)\widehat u(k)^{q-1}$. If $\widehat d(k)\ne0$, at least one of the two reference coefficients is nonzero. The geometric sum on each cyclic factor proves inversion also for composite $q$. No estimate of statistical effort follows from this injectivity. Small coefficients can become very small after powering.

### 1.4 One companion with an exchange

For a chosen frequency $k=(\alpha,\beta)$, rotate **only** the second block by $(X,Y)\mapsto(-Y,X)$. Ask jointly
$$
A=\alpha\cdot x+\beta\cdot Y,\qquad
B=\beta\cdot y+\alpha\cdot X .
$$
In the rotated coordinates the rows are $r=(\alpha,-\beta)$ in $x$ and $s=(\beta,\alpha)$ in $y$. Their dot product vanishes. Their recorded sum is $k\cdot z_1+k\cdot z_2$.

For completeness take integer lifts of $\alpha,\beta$ and divide both rows over the integers by the greatest common divisor of all entries of $r$, unless the frequency is zero. The resulting $r_0,s_0$ are primitive and orthogonal over the integers. Choose a row $b$ with $b s_0^T=1$ by Bézout. The integer rows killing $s_0^T$ form a direct summand. The primitive $r_0$ extends to a basis there by the Euclidean algorithm on its basis coordinates. Adjoin $b$ as the second row. This unimodular matrix has first row $r_0$ and second inverse-transpose row $s_0$. Reduce modulo $q$ and rescale the two recorded answers by the common divisor. This works even when it is a zero divisor modulo $q$.

Use the two fixed reference choices for each frequency. The same cancellation argument on the **scalar projection** gives equality of the two projected laws. Alternatively the visible difference is $\widehat d(k)\widehat u(k)$. Fourier inversion finishes. There may be many settings. This construction does not read every component on one pair. **Lean** covers the exchange algebra per coordinate and scalar convolution cancellation. `Projection.one_companion` also proves reconstruction with explicit phase hypotheses. For the intended application take $p_k(x)=k\cdot x$, $c(a)=\cos(2\pi a/q)$. Projections preserve subtraction. At zero the phase is one. The cosine addition formula gives $c(p_{k+l}(x))+c(p_{k-l}(x))=2c(p_k(x))c(p_l(x))$. For any nonzero $x$, take a coordinate vector $l$ pointing at a nonzero entry, so $c(p_l(x))\ne1$. These are the four written instantiations. The kernel proves the phase sum vanishes off zero by translating the frequency list by $\pm l$, then sums the projected scores $c(p_k(x)-p_k(z))$ to isolate the weight at $z$. The integer basis extension and construction of the phases are written steps.

### 1.5 What survives restricted access

For a fixed available affine record $Az+\sum_j B_j z_j+c$ with independent reference laws $R_j$, the output Fourier difference at $h$ is
$$
 e^{2\pi i h\cdot c/q}\,\widehat d(A^Th)\prod_j\widehat R_j(B_j^Th).
$$
For a menu of such records, mark exactly the target frequencies that occur with a nonzero product. **Necessary and sufficient** for equivalence is vanishing of $\widehat d$ on this marked set. Complete coverage is sufficient. It is necessary for universal tomography of arbitrary real normalised tables with a fixed menu, up to conjugate frequencies. A missing nonzero mode and its conjugate permit a small real cosine perturbation of uniform. On a smaller family one needs only separation of its actual differences.

For general fixed experiments, including adaptive ones with full transcripts, let $E$ contain the effective response vectors of all available events after averaging the specified reference procedure. If responses depend only on contents and the record laws are linear in the target table, equivalence means $d\in\mathrm{span}(E)^\perp$. For arbitrary normalised tables include the constant response. For a restricted family intersect this null space with its difference set. If correlations vary with the preparation procedure, a common response vector on the target may not exist. One must compare joint laws directly. General nonlinear dynamics can still give a linear response in a full initial probability law.

For the masked 3.2.2 setting there is no demonstrated physical compiler for all the displayed contacts and references. The causal-cone argument in Main, line 386, already limits which sites can influence a given record by a deadline. No universal classification of the reachable record space of a particular microscopic rule is implied. A full reachability analysis would be separate work.

### 1.6 Controls and what is necessary

* **Reference supply.** Repeatability of both preparations is a convenient sufficient condition. A single known law with a nonzero coefficient on each required mode works too. It even suffices that the joint law of the references have a suitable *sum* distribution independent of the target. Mutual independence of all references can therefore be relaxed. In contrast, a uniform masking sum kills all nonconstant modes of the sum test. Replacing a fixed reference by another sample from whichever hypothesis is true also changes the experiment. For binary even and odd parity laws, all powers tested separately by split contacts agree. The only active frequency in a factor is $(1,1)$ apart from zero. Every visible product has even degree. Its sign is the same for both laws.
* **How many companions?** Within fixed split linear experiments on single-cell factors drawn solely from the two preparations, $q-1$ is sharp in the worst case. Take $W_\pm(x,y)=[1\pm r\cos(2\pi(x+y)/q)]/q^2$, $0<r\le1$. A character of a joint split record pulls back to $(a,b)$ with $a\cdot b=0\bmod q$. This follows by taking combinations of the disjoint rows in the two dual bases. Every active factor has frequency $\pm(1,1)$, contributing one to the dot product. With fewer than $q$ cells no nonconstant output mode survives. At $q$ the sum with fixed companions separates. This lower bound does not cover extra resource states, individual exchanges, or arbitrary dynamics.
* **Correlations across blocks.** In the binary example use independent uniform $x,X$ independent of signs $i=(-1)^{x+y}$ and $j=(-1)^{X+Y}$. For target setting $s$ and reference choice $t$, each in $\{-1,1\}$, use
  $P(i,j)=(1+si/2+tj/2)/4$.
  This is nonnegative. The requested marginal biases are $s/2,t/2$ but $E[ij]=0$. The five maximal split records $(x,X),(y,Y),(x,Y),(X,y),(x+X,y+Y)$ agree for both targets at each fixed $t$. This list follows by taking an $x$ subspace of dimension zero, one (three choices) or two, and its orthogonal complement for $y$. For additional references take fresh uniform first bits and signs $t_\ell j$ from one common $j$ of bias $1/2$. Nonzero moments again require an even number of parity factors. Those including the target vanish, the others are fixed. Thus even unlimited supplies with the correct individual marginals can fail. This is a countermodel for split records. It says nothing against the product proof.
* **Local access.** Encode two independent uniform bits literally as $(x,y)$. Both single-bit answers can be perfect while the parity is hidden from one local choice per target. Arbitrarily many separate independent references do not help without joint access. Duplicating the *same labelled target* is a different resource. Neither high sharpness alone nor approximate inaccessibility entails the theorem's operational equivalence.

**Exact check.** `checks/exclusion.py` checks 90 equal-marginal pairs, including 45 signed, for $q=2,3,4,5,6,8,9,10,12$ by integer convolution and both constructions. It also checks the five binary records, the local example, and the short-block obstruction for four alphabets. These finite controls supplement the general proof.

### 1.7 The ordinary line is a corollary with extra hypotheses

Let labels $L_1,L_2$ be independent uniform residues. Suppose all mixtures conditioned on $L_1+L_2=s$ are operationally equal with the allowed references. Theorem F gives identical tables. With ordinary **complete** contents $z$ and label-independent responses, the sum is uniform even conditional on $z$ in its support. Choose guesses of each label as functions of $z$. Private randomisation can be included by independent coins. Both guesses being correct implies a correct guess of the sum. Inclusion-exclusion gives
$$
 p_1+p_2\le 1+1/q,\qquad
 a+b\le1,\quad a=(q p_1-1)/(q-1),\quad b=(q p_2-1)/(q-1).
$$
Here $p_i$ are successes for the same labelled ensemble. The binary version also works with two binary labels in a larger content alphabet. If preparations and their mixtures have one common positive response model, equality of tables gives a preparation-noncontextual description for these equivalences. This says nothing general about measurement noncontextuality. A known point has two sharp marginals. It does not satisfy the hidden-sum experiment by this fact alone.

**Signed control.** In a qutrit let $A=2|0\rangle\langle0|-I$ and $B=2|+\rangle\langle+|-I$, with $|+\rangle$ uniform in the computational basis. Work in their two-dimensional span of positive eigenvectors. Encode independent signs $s,t$ by the positive eigenstate there of $sA+tB$. For each parity the antipodal pair averages to half the identity on the plane. Thus all independent-reference tests see equal mixtures. On the plane the two unit Bloch axes have dot product $2/3-1=-1/3$. The projection on either desired axis is $1/\sqrt3$ for equal signs and $\sqrt{2/3}$ for unequal signs. Both mean binary biases are $(1/\sqrt3+\sqrt{2/3})/2$. Their sum exceeds one. Both measurements are coarse grainings of stabiliser measurements. The Wigner representation below supplies signed tables with nonnegative joint chances. Cancellation still holds. The step to a conditional **probability** on complete contents fails.

## 2. The two maximal families for three values

### 2.1 What is classified

Use $V=\mathbb F_3^2$. One table is any real array $W(x,y)$ with sum one. For **every finite list**, including repetitions and different members of a family $S$, form the product. Test all simultaneous linear facts with pairwise zero alternating pairing, allowing offsets. The chance of a specified record is the sum of the product on its affine fibre. Require nonnegative chances. Maximal tests suffice, since an isotropic system of independent rows extends to a symplectic basis and a smaller event is a disjoint sum of maximal ones. This extension uses ordinary vector space elimination over a field. Products, additivity and unrestricted tests here are hypotheses on a mathematical model.

Write $S_k=\sum_z W(z)^k$ and $L=\sum_\ell\prod_{z\in\ell}W(z)$ over the twelve affine lines. Define
$$
 O=\{W\ge0\},\qquad Q=\{3S_2\le1,\ S_3\le3L\}
$$
inside the normalised hyperplane. **Verdict.** The tests pass exactly for $S\subseteq O$ or $S\subseteq Q$. The inclusion-maximal passing families are precisely $O$ and $Q$. These alternatives overlap. A uniform line belongs to both. The theorem neither classifies arbitrary primitive multi-cell preparations nor forces a device to generate a maximal family.

### 2.2 Matrix identification and sufficiency

Put $\omega=\exp(2\pi i/3)$ and
$$
 \rho_{ij}=\sum_y W((i+j)/2,y)\,\omega^{(i-j)y}.
$$
Division by two is in the field of three elements. This is Hermitian and invertible as a **linear correspondence**, by Fourier inversion along each antidiagonal. The matrix itself can be singular. The trace is one. Summing the squares of the diagonal entries and twice the squared moduli above the diagonal gives $\mathrm{tr}(\rho^2)=3S_2$. For the determinant, write $h_i=\sum_y W(i,y)$ and $f_i=\sum_y W(i,y)\omega^y$. Expansion gives
$$
 \det\rho=h_0h_1h_2+2\operatorname{Re}(f_0f_1f_2)-\sum_i h_i|f_i|^2.
$$
The first two terms take three times the products with one point in each row whose $y$ values sum to zero. The other term gives the remaining three line products with coefficient three minus the cubes. Thus $e_2=(1-3S_2)/2$ and $e_3=\det\rho=3L-S_3$ are the last two elementary symmetric functions of the eigenvalues. Positivity implies both are nonnegative. Conversely $\det(tI+\rho)=t^3+t^2+e_2t+e_3>0$ for $t>0$ then excludes every negative eigenvalue, using the Hermitian spectral theorem. **Lean** checks the polynomial identities and a real-root test. The spectral interpretation is a written bridge. For the direction needed to deduce positivity there is also a direct factorisation checked in Lean, below.

**Direct proof avoiding spectral factorisation.** For any Hermitian $3$ by $3$ matrix $H$ let $t=\mathrm{tr}H$, $q_2=t^2-\mathrm{tr}(H^2)$, $d=\det H$ and $P=H^2-tH$. Multiplication, or Cayley–Hamilton, gives
$$
 (2d+tq_2)H=2PP^\dagger+q_2HH^\dagger+2td I .
$$
For $H=2\rho$ we have $t=2$, $q_2=4-12S_2$ and $d=8(3L-S_3)$. When $q_2,d\ge0$ and the coefficient on the left is positive, division gives a positive Gram representation. If the coefficient is zero, both invariants vanish. Every diagonal of $PP^\dagger$ vanishes so $P=0$, giving $H=HH^\dagger/t$. This handles the rank-deficient limit exactly. `Factor.identity` checks the multiplication for general Hermitian entries. `Factor.positive` proves the factorisation for the table matrix using square roots of nonnegative reals.

Products from $O$ give nonnegative sums directly. For $Q$, the displayed map takes products to tensor products and $\mathrm{tr}(\rho_W\rho_U)=3^n\sum_z W(z)U(z)$ by character orthogonality. In the odd-prime Wigner correspondence [G], the uniform table on each maximal affine isotropic fibre, of size $3^n$, is a rank-one stabiliser projector in matrix form. This follows also by taking a fixed computational outcome, whose symbol follows from the formula, through an affine symplectic change of basis using Clifford covariance. The test probability is the trace of a positive matrix against this projector. This proves sufficiency for mixed products of arbitrary length. No ability to prepare all quantum matrices is used here.

### 2.3 Why a negative witness imposes a cap

Take the cone of nonnegative linear combinations of unnormalised one-cell outputs of finite branches using disjoint input blocks from $S$. A branch may apply a symplectic contact, record one coordinate on each measured cell and drop those cells. It may sum over unrecorded outcomes. Fix all record values and follow a fixed path. A later test pulls back through the contacts to a fact commuting with every earlier record, since it acts on remaining cells. Thus a nonnegative probability for the full transcript follows from the joint-test hypothesis. Summing paths gives the same guarantee for discards. A subsequent comparison of two branch outputs uses the product of two disjoint trees. Bilinearity permits positive combinations. This construction does not require that the laboratory can actually condition a future experiment on success, toss a fair coin, or supply the closure as a new family of elementary preparations.

Let $v\in S$ have $v(a,b)=-m<0$. At the origin of any generated output $w$, average over symplectic transformations permuting the eight other points transitively. The result has centre $p=w(0,0)$ and individual off-centre weight $g=(\sum w-p)/8$. Even the group generated by
$$
 \begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
 \begin{pmatrix}1&1\\1&-1\end{pmatrix}
$$
suffices. Both have determinant one, square to $-I$ and anticommute. The eight elements act freely on the eight nonzero points, since the square of every element except $\pm I$ is $-I$. A line missing the centre gives $3g\ge0$. The record $x_v-x_w=a,\ y_v+y_w=b$ gives
$$
 0\le \sum_{i,j}w_{\rm av}(i,j)v(a+i,b-j)=(1+m)g-mp .
$$
If $g=0$ this already forces $p\le0$. Suppose $p>4g$ with $g>0$. Take two independent averaged tables. Impose equality of the first coordinates, keeping $x_1,y_1+y_2$, and average again. Row-by-row convolution gives, up to a common positive scale,
$$
 p'=4(p^2+2g^2),\quad g'=g(2p+10g),\quad
 r'-4=\frac{4(r-4)(r+2)}{2r+10}\ge\frac43(r-4),\quad r=p/g>4.
$$
The comparison requires $r'\le(1+m)/m$ at **every** iteration. A finite iterate contradicts it. Hence $p\le4g$ or $3w(0,0)\le\sum w$. This argument never divides by a branch probability. In particular a zero-mass branch cannot be quietly removed from the inequalities.

**Lean.** `Family.Menu` lists the two seed operations below, averaging, the averaged agreement step, one row test and the offset comparison. The formal average is scaled by eight. `Family.cap`, `Trit.bound` and `Family.classification` prove the deduction from these six rules, using an explicit Archimedean property. The construction of this cone from arbitrary-length physical records is a written implication.

### 2.4 The two tests of a given input

Use the same negative witness against the following outputs of *each* $W\in S$.

1. **Pair D.** Keep $(x_1-x_2,y_2-y_1)$, dropping $(-x_1-x_2,y_1+y_2)$. The dot product identity holds in characteristic three. The new table is $\sum_z W(z)W(z+u)$ at $(i,j)$ with $u=(i,-j)$. Its centre is $S_2$ and mass one. The cap gives $3S_2\le1$.
2. **Triple T.** On three cells use the split rows
$$
 G=\begin{pmatrix}1&1&1\\0&0&1\\1&-1&0\end{pmatrix},\qquad
 H=\begin{pmatrix}-1&-1&0\\1&1&1\\-1&1&0\end{pmatrix}.
$$
Here $GH^T=I$. Record the first new $x$ and the second new $y$, both zero. Keep the third cell. Writing $z=z_2$ gives $z_1=z+u,z_3=z-u$ with $u=(i,-j)$. Thus
$$
 T(W)(i,j)=\sum_z W(z)W(z+u)W(z-u),\quad P=T(W)(0,0)=S_3,\quad Z=\sum T(W)=S_3+6L.
$$
Every nonconstant triple counts each line six times. The cap gives $3S_3\le Z$, precisely $S_3\le3L$. The sign on **one** axis matters for the literal table. Central symmetry alone does not remove it. It leaves all the scalar tests intact. If $Z=0$, the cap still applies. In fact all four directions of line sums of this output would have to vanish by nonnegativity. Summing the four lines through any point counts the mass once and that point three more times, so the output then vanishes identically.

Together these prove necessity. **Lean** checks the two contact identities, coordinate relation for T, both seed identities and the resulting inequalities. The Fourier/matrix identification in `Wigner` uses **twice** the displayed matrix to avoid denominators. It checks the real parts of trace, trace of the square and determinant, and the criterion given the corresponding real spectral invariants.

### 2.5 Exhaustiveness, maximality and selection

A point mass belongs to $O$ and fails the square test. Let $s=(0,1,-1)/\sqrt2$ and let $V_s$ be the table of $|s\rangle\langle s|$. It has centre $-1/3$ and the other eight entries $1/6$. This is in $Q$ alone. Containment, sufficiency and incomparability imply the exact two inclusion-maximal families. **Lean** `Maximal.distinct` and `Maximal.maximal` prove the witnesses and this logical step, conditional on passing families providing the six rules and on both entire sets passing. `Tests.classification_iff` and `Tests.maximal_iff` go further. They deduce both sufficiencies if each nonempty-list test chance can be expressed both as a finite sum of products of table entries and as a diagonal value of a matrix branch. For a maximal record use the product of the input matrices followed by the bra of the corresponding stabiliser state. For a coarse record sum these scalar branches. Since the Lean input is $2\rho$, rescale each bra by $2^{-n/2}$ for $n$ inputs. The empty list adds only tautological tests and can be left out. These representations and the implication from passing all tests to the six rules are explicit hypotheses. The proof does not claim disjointness or a unique largest family.

A separate two-copy check is instructive. Against the **whole** ordinary family, translated point masses test every entry. Against the **whole** quantum family, the zero-offset comparison with $V$ is $\mathrm{tr}(\rho_W\rho_V^T)/3$. If $\rho_W$ has a negative eigenvalue, choose the transpose of its eigenprojector for $\rho_V$. Thus each complete set already excludes additions by a two-cell test. This argument alone cannot classify incomplete families.

A singleton passes all powers exactly when it is in the union. Checking every member only against itself allows the point mass at zero and $V_s$ separately. Their joint comparison gives $-1/3$. Mixed products or a replacement that supplies their constraints are essential to the family statement. Conversely, the tests require no *physical* postselection. The proof used unnormalised joint events. Allowing actual selection, discards and further contacts of the stated kind does not remove either family, by ordinary conditioning and stabiliser quantum operations respectively. In particular, the closure of a source of stabiliser states under stabiliser operations can stay within their convex hull. A source that also has a negative Wigner entry forces quantum containment in this model. Neither control over every density operator nor exclusion of all other ordinary models follows.

### 2.6 Removing hypotheses

**No finite universal cut-off, written proof.** For each fixed $N\ge1$ let $e=(0,1,1)/\sqrt2$, take
$$
 \rho_0=|0\rangle\langle0|/3+2|s\rangle\langle s|/3,\quad
 \rho_\delta=\rho_0+\delta(|s\rangle\langle s|-|e\rangle\langle e|),\quad
 \delta=(2N9^N)^{-1}.
$$
The eigenvalue along $e$ is $-\delta$. The table has first row $(-1/9-2\delta/3,\ 2/9+\delta/3,\ 2/9+\delta/3)$ and the other entries $1/9$. It is outside both sets.

For $n\le N$, each maximal test is a stabiliser vector $\psi$ in the matrix description. Its computational support is an affine subspace with constant nonzero modulus at least $3^{-n/2}$. To see this, project its $n$-dimensional stabiliser space to the subgroup of translations of rank $k$. The $n-k$ independent diagonal constraints confine support to a coset of dimension $k$. The translations preserve moduli, so the full coset is occupied uniformly. Choose a supported word $v$ with the most zero positions. No other word $w$ has zeros at all those positions. Otherwise its zeros coincide and $-v-w$ in the same affine subspace gains a zero at any differing position. **Lean** `Edge.support_unique` checks this uniqueness argument.

Use a product word in the mixture $\rho_0^{\otimes n}$ with $|0\rangle$ at these zeros and $s$ on the other $d$ positions. Only $v$ contributes to the amplitude. The squared overlap is at least $3^{-n}2^{-d}$, and the mixture coefficient is $3^{-n}2^d$. The test has chance at least $9^{-n}$. Both matrix norms are at most one, so the telescoping tensor difference has operator norm at most $n\delta\le9^{-n}/2$. All records remain strictly positive. This singleton survives even the full tests up to the prescribed bound. A finite failure witness still exists for every fixed offending table by section 2.3. The two quantifiers differ.

**Correlation.** Use one hidden fair coin across the whole preparation to choose either $\delta_{(1,0)}^{\otimes n}$ or $V_s^{\otimes n}$ for all $n$. This compatible family of joint tables passes all the tests by linearity. Its one-cell marginal has a negative entry and peak $7/12$, impossible for a quantum state. Independent fresh coins for separate copies would restore the product constraint. This signed-table counterexample carries no assumption of physical availability.

**Contacts.** The full symplectic group is sufficient. The smaller explicit menu in section 2.3 suffices for necessity with the two seeds. It uses mixing of $x,y$ on a cell and has not been sourced from split contacts alone. Local-only $x$ or $y$ readouts admit many extra tables at every length. The intermediate case of signed tables with all split contacts remains open here. No inference about all restricted contact sets follows from the local counterexample.

**Exact checks.** `checks/trits.py` enumerates each maximal isotropic row space once by reduced row echelon form. For $n=1,2,3$ it finds 4, 40 and 1,120 spaces and checks 12, 360 and 30,240 outcomes per table. For
$$
 W_{50}=\frac1{50}\begin{pmatrix}16&-2&-2\\-3&8&14\\-3&14&8\end{pmatrix},\qquad
 W_{12}=\frac1{12}\begin{pmatrix}2&1&1\\-1&2&3\\-1&3&2\end{pmatrix}
$$
the minimum numerators are $(3,9,27)$ and $(0,0,-9)$ over the respective denominator to power $n$. Both are outside the two sets. The first therefore also supplies the local-only counterexample. The pure state $V_s$ reaches minima zero at each level. The $N=3$ perturbation above is strictly positive on all tests through three copies. The all-$N$ assertion rests on the argument above.

## 3. Distillation of an ordinary cell

### 3.1 Strongest statement reviewed

Fix one known normalised, nonnegative trit table $W$. Allow arbitrarily many independent copies, invertible split linear contacts, discards, reading one coordinate of a dropped cell, and accepting specified positive-probability records. The output is one **unmeasured** cell. No other resource state, reset to a known point, or free two-coordinate readout is supplied. For each $\epsilon>0$, a finite protocol with conditional mass at a specified origin at least $1-\epsilon$ exists **if and only if**
$$
 W\notin Q\quad\Longleftrightarrow\quad 3L-S_3<0 .
$$
The centre can be fixed throughout. A quantum input has peak at most $1/3$ in every positive-probability branch. The forward construction needs only T, followed by two agreement tests of suitable widths. It needs neither the full symplectic group nor a supply of pure reference cells.

### 3.2 A redundant seed and a boundary check

For normalised arrays a useful identity is
$$
 e_2-\det\rho=3\sum_{\{i,j,k\}\ \mathrm{noncollinear}} W_iW_jW_k .
$$
Expand $(\sum W)^3-3(\sum W)(\sum W^2)$. The repeated-index cross terms cancel. Subtract twice the determinant. The twelve collinear triples cancel, leaving six times the 72 other unordered triples. **Lean** `Edge.triangle_identity` checks the polynomial before normalisation and `Edge.determinant_only` the nonnegative consequence. Thus on ordinary inputs a nonnegative determinant already implies the square test, including equality. For a negative determinant, T has $3P>Z>0$ since $S_3>0$ and $L\ge0$. D can reduce work for a particular input but is unnecessary for existence.

This simplification fails on signed inputs even with strictly positive one-copy lines. For example
$$
 \frac1{6300}\begin{pmatrix}1730&-742&-742\\1215&-21&-21\\2039&1421&1421\end{pmatrix}
$$
has least line sum $246/6300$ and corresponds to $1.03|v\rangle\langle v|-0.01I$ for $v=(1,2,4)/\sqrt{21}$. Its eigenvalues are $1.02,-0.01,-0.01$. The determinant is positive and the square condition fails. This explains why both seeds remain useful in section 2.

For ordinary inputs, determinant zero is on the nondistillable side. The equation $S_2=1/3$ alone does not decide the issue. A uniform line is quantum. A uniform noncollinear triangle has the same $S_2$ and T succeeds **exactly** with probability $1/9$, since only constant triples from its support sum to zero. A point mass is already exact.

### 3.3 Constructive convergence without a limiting success assumption

Write the first row of $T(W)$ as $(P,b,b)$ and let $A$ be the mass of either other row. The equalities follow by reversing $u$. Put $H=P+2b$, $B=P-b$. Then $Z=H+2A$ and $3P>Z$ is exactly $H\ge B>A\ge0$ given $b\ge0$.

* $X_N$ requires all $N$ values of $x$ equal. Retain the first $x$ with the sum of the $y$ values. Use a first row selecting $x_1$ and other rows $x_i-x_1$. The first dual row is all ones. This is invertible for every width, even multiples of three.
* $Y_M$ does the same with $x,y$ interchanged in the definition of the transformation. Choosing the inverse transpose as the $x$ matrix implements it within the split menu. No individual exchange is required. The transposes in the code are changes of array indexing.

After $X_N$, row zero is $(C,D,D)$ and the total of the remaining rows is $E$, where
$$
 C=(H^N+2B^N)/3,\qquad D=(H^N-B^N)/3,\qquad E=2A^N .
$$
Cyclic convolution multiplies row mass and the difference between its first and second entries for symmetric rows. This proves the formulas by induction. No row is normalised.

For real $K\ge3$ take any positive integer $N$ with
$$
 2[K(K+1)+1]A^N\le B^N .
$$
It exists since $A<B$. Then $\Delta=C-D-E=B^N-E>0$ and $K(K+1)E\le\Delta$. Choose $M=\lceil KC/\Delta\rceil$. Since $\Delta\le C$, $KC\le M\Delta\le (K+1)C$ and $KME\le C$.

After $Y_M$ denote the unnormalised centre by $G_0$ and the total mass by $F$. Keeping only centre inputs gives $G_0\ge C^M>0$. Bounding each column's contamination by $E$ gives $F\le U=(C+E)^M+2(D+E)^M$. For $x\ge y\ge0$,
$$
 M(x-y)y^M\le x(x^M-y^M)\le M(x-y)x^M .
$$
Use the upper bound with $x=C+E,y=C$ and the lower with $x=C,y=D+E$. The choices of $M,N$ give
$$
 K[(C+E)^M-C^M]\le(C+E)^M,\qquad K(D+E)^M\le C^M.
$$
Consequently $K(U-C^M)\le3U$. Since $K-3\ge0$, $(K-3)F\le K G_0$. The accepted error is at most $3/K$. Taking $K\ge\max(3,3/\epsilon)$ proves arbitrary accuracy by finite positive-probability trials. This proves existence for a schedule, without a monotonicity claim for arbitrary iterations.

**Lean.** `Agreement.x_step` and `Agreement.y_step` check pairing, recovery and the equality event at every positive width. `Distill.powers` through `Distill.distill` prove these choices, convolution bounds, positive mass and error inequality. `Edge.triple_suffices` instantiates them for every ordinary input outside the two polynomial tests. No logarithmic estimate or finite-precision limit is needed.

**Correction to the inherited schedule.** In a proof that doubles log odds until they lie in $[K,2K)$, allow zero further rounds if the initial log odds already reach $K$ or are infinite. In this case bound the first-coordinate error directly after X, having chosen X long enough to make it small. When $B=H$ its central row is already perfectly sharp in the other coordinate and the error from other rows is at most $2(A/H)^N$. When $A=0$ there is no contamination. The construction above covers both cases directly.

### 3.4 Converse

The matrix formula of section 2 factors on products. A split contact acts as the basis permutation $|x\rangle\mapsto |Gx\rangle$ because $(Gi-Gj)\cdot G^{-T}y=(i-j)\cdot y$. Fixing $x$ on a removed cell takes the corresponding computational diagonal block. Fixing $y$ takes the block in the Fourier basis $3^{-1/2}\sum_t\omega^{yt}|t\rangle$ by character orthogonality. Summing outcomes gives a partial trace. Thus a branch uses tensor products, maps $A\mapsto KAK^\dagger$ and sums. Every such output of a positive input is positive, including unnormalised ones.

At the origin, $3W(0,0)=\rho_{00}+2\operatorname{Re}\rho_{12}\le\mathrm{tr}\rho$ by positivity on $|1\rangle-|2\rangle$. Relabelling a point by a displacement gives the same bound everywhere. Normalise only when the trace is positive. This excludes even one branch with peak above $1/3$. **Lean** `Quantum.product`, `Quantum.post` and `Wigner.centre_bound` prove the matrix cone statements for finite sums of rank-one matrices and the origin bound. `Protocol.converse` uses the direct factorisation in section 2.2 and induction over matrix branches. `Protocol.distillation_iff` combines both directions for any output relation containing the explicit T, X, Y trials and whose raw outputs have that matrix representation. These two operation-to-formula links are written assumptions, as is displacement covariance. A scale in the matrix branch is absorbed into its linear map. For example $n$ inputs represented twice each require a factor $2^{(1-n)/2}$ on the final linear map for a single output represented twice.

### 3.5 Exactness, correlations and postselection

* With all nine entries strictly positive, **every** nonempty finite branch in this model has full support on a retained cell. Invertible contacts preserve full support, fixing coordinates on removed cells leaves all values of the surviving cells extendible, and discarding or mixing preserves this property. Freeze any adaptive path. The same induction applies. Thus no exact point can be obtained at finite cost from such an input. The triangle shows why the qualification matters. No complete classification of sparse exact protocols is asserted.
* Without record-dependent selection or control, a fixed split contact and discard cannot increase the maximum of an ordinary product of copies. For a retained pair of rows $a,b$, $a\cdot b=1$ implies some $a_i b_i\ne0$. The corresponding trit factor maps bijectively to the output, whose law is its convolution with independent noise. Serial fixed steps with discards embed in one larger split transformation by leaving unused wires untouched. Random mixtures of fixed steps obey the same bound.
* With conditional routing, independent trials can yield an **unconditional** high-accuracy output by keeping the first success and using a fallback when all fail. For success chance $p$ the additional error costs at most $(1-p)^r$ for $r$ trials. This uses records and a success-dependent choice, even if every overall run returns a cell. A ban on throwing away whole runs alone is insufficient to recover the passive bound.
* Independence matters also in the converse. Identical perfectly correlated samples of a uniform trit pair give an exact origin under D, although either marginal is quantum. Their joint preparation is outside the product hypothesis. Giving away an exact ancilla or allowing a known reset would also trivialise the task.
* Unlimited source size here means finite but unbounded as accuracy increases. For a full-support source and any fixed maximum number of copies there are only finitely many nonempty conditional events and deterministic output maps on the finite input space. None produces a point under the allowed operations. Their mixtures cannot close that remaining gap. This does not forbid exact results on sparse sources.

### 3.6 Preparation costs

Keep the raw factors from T in the above formulas. Let $R=H^N+2A^N$ and let $c_j$ be the column masses after $X_N$. For a normalised source
$$
 p_T=Z,\qquad p_X=R/Z^N,\qquad p_Y=\sum_j c_j^M/R^M .
$$
The last two chances condition on accepted inputs from the previous stage. One simultaneous batch consumes $3NM$ source cells. Its chance of total success is $p_{\rm batch}=p_T^{NM}p_X^M p_Y$. Repeating complete batches costs $3NM/p_{\rm batch}$ inputs on average. With perfect storage and independent retries of each failed block at its own level, the mean is $3NM/(p_Tp_Xp_Y)$ by conditioning successively. Both measures omit control, storage errors, record keeping, elapsed time and disposal. No uniform lower bound on acceptance follows from the proof.

**Exact check, rounded display.** Take $W(0,0)=1/2$ and each other entry $1/16$. The first schedule is the cheapest for stored inputs among the tested widths $1\le N\le6,\ 1\le M\le10$ meeting 95%. The second follows the sufficient bound for $K=60$.

| Widths | Batch cells | Conditional peak | $p_T$ | $p_X$ | $p_Y$ | Batch success | Mean cells, whole batches | Mean cells, storage |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 3, 3 | 27 | 0.977986 | 0.185547 | 0.447792 | 0.397563 | $9.3050\cdot10^{-9}$ | $2.9017\cdot10^9$ | 817.39 |
| 6, 96 | 1,728 | 0.998450 | 0.185547 | 0.197560 | $9.5530\cdot10^{-24}$ | $9.9197\cdot10^{-513}$ | $1.7420\cdot10^{515}$ | $4.9346\cdot10^{27}$ |

These are constructive costs, with no claim of optimality. `checks/costs.py` compares convolution with literal small products and checks the probability identities using integers and rational numbers. `checks/trits.py` additionally enumerates the 3,003 normalised arrays on the denominator-six grid. All 2,853 outside $Q$ have positive T success and strictly more than $1/3$ at the centre of the accepted output. A grid cannot prove the general limit.

### 3.7 Two distinctions connecting the verdicts

**Exclusive dynamical alternatives.** Under the full three-valued hypotheses, also allow preparation by positive-probability selection and arbitrary finite independent copies of outputs. If the given family is inside $Q$, every such output is quantum, so no point can be approached. Otherwise the classification puts the family inside $O$ and it contains at least one table outside $Q$. Apply section 3.3 to that table. The closure approaches a known point. Thus the alternatives “approaches a point” and “quantum-contained” are exclusive for this closure. The static alternatives “ordinary-contained” and “quantum-contained” can both hold. An arbitrary subset of $O$ need not contain a useful source.

**A different ordinary-line test.** For $W\in O\cap Q$, choose the most likely $x$ and $y$ of one cell, with probabilities $p_x,p_y$. Then $p_x+p_y\le1+W(x,y)\le4/3$. Their *three-outcome* sharpnesses $(3p_x-1)/2$ and $(3p_y-1)/2$ sum to at most one. The noncollinear triangle in section 3.2 can saturate this sum while still being distillable. This is only a necessary inequality for membership in the intersection. It is distinct from the hidden-label experiment in section 1.7 and does not convert to arbitrary yes/no coarse grainings.

## 4. Literature comparison and priority

**Search limits.** I compared the proofs with public papers located by general topic, author and citation searches. The links below identify the texts checked, including recent preprints. Some search endpoints did not respond. The search was focused and could miss earlier results. No private statement was used as a public query. “No match found” in this comparison is not a priority claim.

### 4.1 Exclusion

**Known.** Finite abelian Fourier inversion, factorisation of characteristic functions of independent sums and cancellation of powers of a normal operator are standard. The binary hidden-parity score is the two-bit case of the classical and preparation-noncontextual bounds in Spekkens, Buzacott, Keehn, Toner and Pryde, [0805.1463](https://arxiv.org/abs/0805.1463), Lemma 1 and Theorem 2. Those bounds do not by themselves force operationally equivalent target preparations to have equal underlying tables.

Controlled-swap overlap estimation in Ekert et al., [quant-ph/0203016](https://arxiv.org/abs/quant-ph/0203016), is an analogue of the independent-reference comparison. Montanaro, [1707.04012](https://arxiv.org/abs/1707.04012), Lemma 2, concerns Bell sampling of qubits. Chen, Gong and Ye, [2404.19105](https://arxiv.org/abs/2404.19105), Theorem 2 and surrounding discussion, distinguish magnitude data from learning signs. Allcock, Doriguello, Ivanyos and Santha, [2510.06848](https://arxiv.org/abs/2510.06848), explain the problems of direct qudit generalisation. One must specify the measured pair of rows, the available transformations and who supplies the reference.

**Assessment.** The claim worth checking for priority is the assembly of these tools into the operational equivalence test with two fixed reference settings, including its composite-ring implementation and sharp worst-case companion count for the stated split menu. I found no exact match in these sources. There is no basis for a claim to a new Fourier theorem or a new binary inequality.

### 4.2 Classification

**Known.** [G] Gross, [quant-ph/0602001](https://arxiv.org/abs/quant-ph/0602001), Theorems 6 and 7 and Lemma 9, supplies the odd-dimensional representation, covariance and stabiliser Wigner functions. Pure-state discrete Hudson results do not classify the arbitrarily signed product families here. In the language of Zurel, Okay, Raussendorf and Heimendahl, [2110.12318](https://arxiv.org/abs/2110.12318), including Lemma 2, membership in the stabiliser-positive polytope $\Lambda_n$ is a fixed-system condition on unit-trace Hermitian operators. The question here asks for membership of **every mixed product** in the corresponding $\Lambda_n$. Closure under adding a stabiliser ancilla or conditioning on stabiliser measurements does not grant this. See also Zurel and Heimendahl, [2407.10349](https://arxiv.org/abs/2407.10349), sections 6 and 7, on phase-space models and tensor products. Fan and Luan, [2610.14758](https://arxiv.org/abs/2610.14758), section 4.6, relate three-copy tests to Wigner invariants in a study primarily for at least two qutrits. A cubic statistic alone is insufficient for the mixed-family conclusion.

**Assessment.** Of the three results, the all-length family classification is the strongest candidate for a distinct result. I did not locate the exact two-maximal-families theorem or the all-finite-cut-offs construction in this comparison. Both use established stabiliser mathematics. Their priority remains open.

### 4.3 Distillation

**Known connection, derived in these conventions.** For ordinary $W$ form the physical Bell-diagonal state $\tau=\sum_{x,y} W(x,y)|B_{xy}\rangle\langle B_{xy}|$ with
$$
 |B_{xy}\rangle=3^{-1/2}\sum_t\omega^{yt}|t+x,t\rangle .
$$
Partial transpose on the second factor sends a term $|t+x,t\rangle\langle u+x,u|$ to $|t+x,u\rangle\langle u+x,t|$. Both sides have the same coordinate sum $h$. The $(a,b)$ entry in the block on $|a,h-a\rangle$ is
$$
 \tfrac13\sum_y W(a+b-h,y)\omega^{y(a-b)}.
$$
Substitute $a=h/2-i,b=h/2-j$. In characteristic three this is $\rho_{ji}/3$. Thus the three blocks are copies of $\rho^T/3$ up to permutations. **Exact check.** `checks/trits.py` verifies all entries on the nine basis tables in Eisenstein arithmetic. Linearity extends the result. Consequently the condition $W\notin Q$ corresponds exactly to a negative partial transpose (NPT) of this Bell mixture.

Baumgartner, Hiesmayr and Narnhofer, [quant-ph/0610100](https://arxiv.org/abs/quant-ph/0610100), equations 53–54 and Theorem 12, already give the block structure. Sutter, Popp and Hiesmayr, [2604.24460](https://arxiv.org/abs/2604.24460), Theorem 3, prove one-copy distillability for NPT Bell-diagonal qutrits of this kind via a Schmidt-rank-two witness. This means that one copy suffices to access an entangled two-dimensional pair under the allowed filtering operations. It does not promise a perfect maximally entangled qutrit pair from one noisy input. Their local operations with classical communication do not automatically compile to the split operations here.

The agreement recurrences have close precedents in Miguel-Ramiro and Dür, [1806.10162](https://arxiv.org/abs/1806.10162), equations 22 and 24. Popp, Sutter and Hiesmayr, [2408.02383](https://arxiv.org/abs/2408.02383), section 4.3, give the FIMAX stabiliser protocol. Compare also Veitch et al., [1201.1256](https://arxiv.org/abs/1201.1256), Theorem 3, on Wigner positivity under stabiliser processing, and de Silva and Zurel, [2612.01428](https://arxiv.org/abs/2612.01428), Theorem 3.1, on limits of magic-state distillation. The resource and target there differ. The trit protocol here starts with nonnegative weights whose **one-cell operator** need not be a state, and approaches a phase-space point. It does not distil a nonstabiliser quantum state from a Wigner-positive quantum input.

**Assessment.** Do not claim a new NPT criterion. The specific restricted T, X, Y implementation, its proof of arbitrary conditional accuracy, and the finite bounds are the narrower contributions to compare. I found no identity of protocols established by the cited NPT result. No physical implementation in OI follows from this dictionary.

## 5. Decision and limits for OI

### 5.1 Where each inference stops

| Step | Sufficient | What can be removed | Failure or unsupported extension |
|---|---|---|---|
| F, target equality | Independent sum records with fixed references covering the relevant modes | Labels, selection, positivity, primality and the full contact group | Correlated substitutes, self-only sources and insufficient local records can conceal a difference |
| F, ordinary line | Hidden-sum label mixtures, common positive model, label-blind responses | A particular deterministic guess algorithm | Signed tables invalidate the conditional-probability step. Sharpness of one unlabelled state is unconstrained |
| Three-valued families | Every finite mixed product, nonnegative joint records, the six consequences in section 2.3 | Physical selection, full group if those consequences are otherwise proved | Any fixed cap fails universally. Local-only tests and correlated substitutes can fail. Signed split case unresolved |
| Quantum containment | A passing family with a negative entry | Maximality, if containment alone is sought | Generating all density matrices needs a separate reachability result |
| Distillation | Ordinary trit source, unbounded independent copies, split joins and selected records | D as a seed, all-axis rotations and logarithmic convergence arguments | No exact finite point from full support. No generic efficient rate. The signed version is unproved |

### 5.2 Recommendation on the pending plan

**Revise before approval.** Keep the scientific question and the three levels of equivalence. The following are recommendations for a later decision. No work on the composition question has started.

1. Put physically available records and preparation procedures first. Specify what is independently repeatable, who knows the settings, which notes survive and which joint tests can be realised within the effort limit. The separation test in section 1.5 is the relevant condition. It makes an early check of physical restrictions useful even without changing additivity.
2. Keep binary composition and three-valued reconstruction distinct. In the three-valued track, separate the full contact theorem from the signed split problem. Keep a negative entry in a chosen representation, the absence of *any* ordinary model, quantum containment, and generation of the entire quantum family as four different claims.
3. Treat the ordinary line, the maximal-family theorem and the costed distillation examples as controls. State acceptance, conditional quality, retries, storage and control separately. Separate operational equivalence of preparations from equivalence of measurement procedures and from impossibility of any common assignment. None of these three proofs supplies a native contextuality witness.
4. Keep the enlargement ladder and the proposed early correlated-reference challenge. Label which comparisons require a product law and which require different joint assumptions. Do not count previously known results as new mechanisms. Limit any universality claim to an explicitly defined class.
5. Re-cost the existing Lean targets 3, 4, 6 and 7 using this package. Reuse the kernels. The remaining work is concentrated in the implementation of the record language, phase and basis constructions, protocol semantics and physical sourcing. The remaining composition targets were outside this review. No new budget is assumed.

### 5.3 Published release 3.2.2

**Assessment from permitted masked text only.** The relevant distinctions in `Main.md` are the scope of fixed-basis statistics and operational reconstruction (opening and lines 380–386), the conditional kinematic construction and assumptions on control (section 3.4, lines 513, 527, 593, 597 and 613), and the later scope qualifications (lines 727 and 832). The mathematical checks here require extra composition, preparation or record resources. They do not supply those resources for the published dynamics. No contradiction or required amendment was identified in these passages. This is not a release-wide audit. Independent provisional items already in the handover register have not been reassessed. No manuscript or release was changed.

### 5.4 Status and responsibility

The project policy in the older owner's message 48 applies. Precise statements checked by Lean are listed separately from written arguments. The three full operational results are **partially formalised**, with written steps awaiting owner review. This assessment includes independent criticism and reproducible computations. It is not final acceptance, outside specialist confirmation or approval of a physical interpretation. No foundational assumption is changed. The next investigation, manuscript work, GitHub writes and publication remain on hold.
