# Independent mathematical assessment of the signed trit claim

26 December 2026. Option B, #2037. I reviewed the split argument as a non-author. I found **no counterexample or missing implication** in PROOF.md under its stated quantifiers. I would accept the written deduction within this mathematical comparison. The proof works for every finite independent list, including mixed lists of arbitrary length. The hypotheses grant all split matrices and disjoint readings. The necessity argument uses the particular operations below. It establishes neither their physical supply nor a choice between O and Q. I made no literature or priority assessment and no Lean check.

The claim I checked concerns real unit-mass tables $W$ on $\mathbb F_3^2$. A test applies $(x,y)\mapsto(Gx,G^{-T}y)$ with $G$ invertible over that field to a product, reads at most one coordinate per wire and sums the product over its fibre. The conclusion is that all records have nonnegative weight exactly when the entire family is contained in O (entrywise nonnegative) or the entire family is contained in Q (positive semidefinite under $\rho_{ij}=\sum_y W((i+j)/2,y)\omega^{(i-j)y}$, $\omega=e^{2\pi i/3}$).

I read the blinding rule and local scope first. My technical inputs were the task definitions, the author's mathematical notes, the controls, and the inherited review §2. No manuscript or new experimental material was needed. The coordinator supplied the test arrays and settings missing from the early output log. The numerical targets and the proposed argument were visible. Independence here means separate derivation, implementation and verification, with the main exact replay finished before opening the author's program.

## 1. What is actually read

On $n$ inputs pick the rows of $G$ assigned to $x$ readings and the rows of $G^{-T}$ assigned to $y$ readings. Their mutual dot products vanish because the indices differ. Conversely any subspace of $x$ rows extends to a basis. The complementary dual rows span its orthogonal complement and their basis can be changed by an invertible change of the unused primal rows. Thus the maximal tests have fibres which are products of affine translates of a subspace and its orthogonal complement. This remains true even when a subspace intersects its own orthogonal complement. A partial test is a sum over maximal outcomes.

An intermediate two-coordinate table is an array for a wire on which neither coordinate has been read. Earlier readings were made on other wires. Extend the next matrix by the identity on every dropped wire. The dual action composes in the same order since $(G_2G_1)^{-T}=G_2^{-T}G_1^{-T}$. One final scalar from this procedure is an allowed joint event with the remaining variables summed. The numerical values of earlier entries need never be treated as conditional probabilities.

For agreement the primal equations are $x'_1=x_1$ and $x'_i=x_i-x_1$. Inverting them shows the retained dual row is $(1,\ldots,1)$ even when three divides the width. Swapping which matrix is primal gives the other agreement without exchanging coordinates on a physical wire. Prescribing differences fixes the row choices, leaving a cyclic convolution on the other coordinate. In particular the balanced test has two prescribed differences and one prescribed sum, on three different wires. The comparison uses $G$ with rows $(1,-1),(0,1)$, with dual rows $(1,0),(1,1)$. Reading the first primal and second dual values gives $\sum_{ij}w(i,j)v(r+i,s-j)$ exactly.

**Potential loophole tested.** The proof takes positive sums of shifted arrays of different widths. A shift of an intermediate unmeasured pair contributes only constants to all subsequent affine equations in that term. Move these constants to the prescribed right hand sides. Expand each occurrence of a sum independently, including two or more occurrences of the same sum. Every resulting scalar is a nonnegative coefficient times one original joint weight with all copies drawn separately. The statement assumes every such weight passes at every length. This gives the inequality for the sum. A negative sum certifies an offending term. It supplies no physical randomisation, arbitrary translation or access to a signed conditional law.

I checked this issue directly on two separately shifted sums from the complex example. Apply $Y_2$ and compare with a fresh Vs at zero. With widths $k,m$ and shifts $s,t$, require constant $x$ inside each block and $x_v=x_1+x_{k+1}$. For the two block sums $S,T$ in $y$, require $S-T=t-s$ and $y_v+S=-s$. Every $x$ row is orthogonal to both $y$ rows. The full fibre has $3^{k+m+1}$ points. Direct summation on the original inputs for all 16 terms gave weighted numerator contributions $-512,256,-3352,3280,-33728$ at lengths three through seven. Their sum is $-34056$ over $6\cdot7^6$ after incorporating the positive polynomial weights. The nested calculation agrees. Each event has its own width and denominator.

## 2. The centre argument

For a centrally symmetric intermediate $w$, the desired bound is $3w(0,0)\le\sum w$. Let its rows have masses $H,A,A$ and first coefficients $B,C,\overline C$. The two real quantities $H,A$ must be nonnegative by a final $x$ reading. A strictly negative row mass or total already contradicts passing. By Fourier inversion the proposed violation is $B>A$ and therefore $B>0$.

There is a further check on zero mass that does not use the full group. If the total is zero, all three row masses vanish. Read $y$ after agreement on one, two and three copies. Each distribution has zero total and nonnegative entries, so its first Fourier coefficient vanishes. Thus the three original row coefficients have vanishing first three power sums. Newton's identities over the complex numbers force all three coefficients to vanish. Inversion gives the zero array. This works also without symmetry and after any allowed positive sum. Two powers alone would miss the formal zero-mass array with diagonal $2$ and all other entries $-1$. Its three successive $y$ distributions are $(0,0,0),(0,0,0),(54,-27,-27)$. This is an algebraic stress case only.

### Unequal coefficients

For $C\ne B$, $P(X)=X^2-2\operatorname{Re}(C)X+|C|^2$ has $P(B)>0$. On first coefficients the two opposite translations have sum of multipliers $-1$, and on row masses their multipliers sum to $2$. Hence the coefficient of either sign in $P$ is realised exactly by the prescribed positive combination. The off-row coefficients vanish and
$$
 B'=B^N P(B),\qquad A'=A^N D(A),\qquad H'=H^N D(H).
$$
Here $D$ is the corresponding polynomial with nonnegative mass coefficients. The ratio $A'/B'$ tends to zero, including $A=0$. Choose a finite $N$ making $A'<B'$. If $H'<B'$, the $y$ marginal after $m$ agreements would require $1\le (H'/B')^m+2(A'/B')^m$ for every $m$, which fails at finite $m$. Consequently $H'\ge B'>A'$. This excludes a zero first row mass under the proposed violation. The filtered entries are ordinary by inversion. Neither a bound on $|C|$ nor a choice of complex phase is required here.

To check concentration, write $v(r,s)=-d$ and $V=\max|v|$. Pick $K>3V/d$ first. With $h=(H'/B')^n\ge1$ and $\eta=(A'/B')^n\le[2K(K+1)]^{-1}$, rescaling the $X_n$ output gives row $(h+2,h-1,h-1)$ and six entries $\eta$. For $m=\lceil K(h+2)\rceil$ the centre of $Y_m$ contains the all-centre term $(h+2)^m$ and has only nonnegative other terms. Its total is the sum of the $m$th powers of the three column masses. Dividing by that lower bound on the centre leads to both estimates in PROOF.md. In particular
$$
 \frac{2m\eta}{h+2}\le 2\eta(K+1/3)\le1/K,\qquad
 \frac{m(3-2\eta)}{h+2}\ge 2K.
$$
The reciprocal Bernoulli bounds are valid here. If $h=1,\eta=0$ the second base is zero and its upper bound is immediate. The ratio of off-centre mass to centre is at most $1/(K-1)+2/(1+2K)<3/K<d/V$. Comparison with $v$ is strictly negative. The choices in order $K,n,m$ are finite. No joint limit with a vanishing success probability enters.

### Equal coefficients

If $C=B$ the table is a sum of a row function and a column function. I checked the obstruction in BREADTH.md. Products of axis lines transform into uniform laws on affine factors with direction spaces $U$ and $U^\perp$, which may intersect. Fixing disjoint recorded coordinates restricts each factor independently. A remaining wire cannot have both coordinates fixed, since that would place two vectors with dot product one in orthogonal spaces. More explicitly the vectors would be the unit vector of the remaining wire plus corrections supported on the respective disjoint measured sets. The resulting lines or planes obey all rectangular difference identities. So do their linear combinations and limits. A point violates a rectangular difference identity. This obstruction does not establish that all records pass.

For the balanced test each possible first $x$ contributes $(HA^2-B^3)/3$. The total must be nonnegative. Under $B>A\ge0$ it forces $A>0$ and $H>B$. After dividing by $H$ there are $0<a<b<1$ and $b\le(a/b)^2$. Agreement $X_N$ raises both $b$ and $a/b$ to the $N$th power. Both can therefore be made as small as claimed.

I obtain the following **unnormalised** $Y_2$ rule by convolving the three columns and summing rows,
$$
 3(H',A',B')=
 (H^2+2A^2+6B^2,\ 2HA+A^2+6B^2,\ (2H+4A)B+3B^2).
$$
The first coefficient is common to all rows again. Division by the positive first mass yields (4). While $0\le a\le b\le10^{-3}$ and $b>0$, its denominator lies in $[1,1.000008]$ and the numerator multiplier of $b$ in $[2,2.007]$. Hence $1.5b\le b'\le3b$. For $r'=a'/b'$ the first two terms of the numerator of $a'$ are at most $a(2+4a+3b)$ and the last term contributes at most $3b$ to $r'$. This gives $r'\le r+3b$.

Start with $r\le0.01$ after $X_N$. If all balanced records pass, $r\le0.01+6b$ and $b\le0.001$ imply $r\le0.016$, $b\le r^2\le0.000256$, $b'\le0.000768$ and $r'\le0.01+9b\le0.01+6b'$. This closes the induction. Since the initial $b$ is strictly positive repeated multiplication by at least $1.5$ must take $b$ above the proposed bound in finitely many steps. Some balanced event must have failed by then. With $j$ rounds its width is $3N2^j$ in copies of the original branch. No external negative table is used in this case.

## 3. Checks on the separate limit argument

The shorter argument does not rely on DIRECT.md. I also reconstructed its estimates. For $X_n$ and for a single agreement on $2n$ copies with $n$ row offsets of each of zero and one, the resulting first coefficients after summing rows are respectively
$$
 B^n+2\operatorname{Re} C^n,\qquad |C|^{2n}+2B^n\operatorname{Re} C^n.
$$
The corresponding totals are $H^n+2A^n$ and $A^{2n}+2(HA)^n$. For $C\ne0$ arbitrarily large differences of exponents with phases in the same arc of length less than $\pi/2$ give $\operatorname{Re} C^n\ge0$. The case $C=0$ needs no subsequence. Taking roots first forces $H\ge B>A$, then $|C|^2\le HA$. Thus the rescaling by $H$ is valid. With $a=A/H,\ b=B/H,\ z=C/H$, if $b=1$ the off-row powers vanish and a point results in the limit. Strict negativity at the point gives a finite contradiction.

For $b<1$ and $z\ne b$, inversion of the two off-rows gives the real terms $4r_j\operatorname{Re}z^n$ in $E_n$, and the contribution $-2r_j\operatorname{Re}z^n+2i\sqrt3\,s_j\operatorname{Im}z^n$ in $F_n$. In particular the imaginary term carries a plus sign with the stated Fourier convention. With $q=\max(b,|z|)$ one has $q<1$ and $q^2<b$. For each fixed $t$ all the factors are within $O(q^N)$ of one and there are $O(b^{-N})$ of them. The logarithm series on a fixed disc about one has total second-order remainder $O((q^2/b)^N)$. The floor errors in the linear terms are $O(q^N)$ across a fixed number of block types. The nonoscillatory terms cost $O((a/b)^N)$. Paired offsets negate the cosine and sine terms and $P(z)=0$ cancels both off-row contributions. The surviving exponent is $2t r_j$ on both products. This uses local logarithms of the factors only. The positive leading coefficient of $P$ ensures at least one zero-offset block for sufficiently large $N$.

The resulting limiting column masses and first coefficients coincide. After scaling, the limiting row at $x=0$ is $(1,e^{-3t},e^{-3t})$. One may fix $t$ with $2Ve^{-3t}<d$ and only then choose a sufficiently large finite $N$. In the exceptional case $z=b$, taking $\lfloor t/b^N\rfloor$ identical blocks instead gives limiting column masses $(u^2,u^{-1},u^{-1})$ and three unit coefficients for $u=e^{3t}$. Inversion at $u=4/3$ gives $(H',A',B')=(334,10,37)/108$. The balanced polynomial is $-17253/108^3<0$. Again strict sign and continuity give a finite failure.

## 4. From a centre bound to the classification

Checking $GH^T=I$ modulo three for both seed contacts, I obtain differences $(i,-j)$ relative to the second input. The minus sign on just the second coordinate matters even for centrally symmetric inputs. Pair D has centre $S_2$ and total one. For T the two recorded zero sums force the third input to be $w-(i,-j)$ when the second is $w$ and the first $w+(i,-j)$. The two readings are on different wires. Both output tables are centrally symmetric. In T, each of the twelve lines supplies three origins and two directions, giving total $S_3+6L$. The two necessary inequalities are $1-3S_2\ge0$ and $3L-S_3\ge0$. Any negative entry anywhere in the family supplies the comparison for **each** member, including ordinary ones that could not supply it themselves.

For the reviewed matrix, write $h_i,f_i$ for each row's mass and first coefficient. Its diagonal is $h_i$. The off-diagonal entries in conjugate pairs are $f_i,\bar f_i$ in the positions complementary to $i$. Trace of the square is $\sum_i(h_i^2+2|f_i|^2)=3S_2$. The determinant is
$$
 h_0h_1h_2+2\operatorname{Re}(f_0f_1f_2)-\sum_i h_i|f_i|^2 .
$$
A triple with one point per row has coefficient three if its $y$ sum vanishes, and zero otherwise. The contributing triples are precisely the nine lines transverse to the rows. For each row $(p,q,r)$, $(p+q+r)|p+\omega q+\omega^2r|^2=p^3+q^3+r^3-3pqr$ accounts for the three remaining lines and all cubes. This proves $\det\rho=3L-S_3$. With trace one both inequalities imply $\det(tI+\rho)>0$ for all $t>0$, so the Hermitian matrix has no negative eigenvalue, including in the singular boundary case. Determinant alone would fail on the two-negative example.

Conversely products in O have nonnegative summands. The map to matrices factors on independent products. A split contact is a permutation of basis words since the contragredient action preserves the dot product in the exponent and the midpoint maps linearly. A computational diagonal gives the $x$ marginal. Testing the vector with components $\omega^{jy_0}/\sqrt3$ sums the characters $\omega^{(i-j)(y-y_0)}$ over the difference coordinate and gives the $y_0$ marginal. Distinct wires give commuting tensor factors and unread wires give identities. The trace against such an effect is nonnegative for every product in Q. A point and Vs are respective witnesses for incomparability, and the uniform axis line witnesses overlap. Their zero-offset point/Vs comparison is $-1/3$. Thus a check on singleton powers alone would lose the mixed-family conclusion. Neither maximal family can be enlarged, by the classification and incomparability.

## 5. Cutoff and scope

Take $s=(0,1,-1)/\sqrt 2$, $e=(0,1,1)/\sqrt 2$, $\rho_0=(|0\rangle\langle0|+2|s\rangle\langle s|)/3$. The reviewed edge example is $\rho_0+\delta(|s\rangle\langle s|-|e\rangle\langle e|)$ with $\delta=(2N9^N)^{-1}$.

The inherited lower bound also follows directly for split tests. A maximal test is a unit vector of constant modulus on an affine set of computational words, since inverse permutation carries a product of computational and Fourier vectors to such a vector. Its nonzero amplitudes have modulus at least $3^{-n/2}$. In that set take a word $v$ with most zeros. A second word $w$ with all those zeros either has still more or has exactly the same zero set. In the latter case $-v-w$ is in the affine set and gains at least one zero. So the component of the reviewed $\rho_0^{\otimes n}$ using $|0\rangle$ there and $s$ elsewhere overlaps on exactly one word. With $d$ nonzero positions its mixture coefficient is $3^{-n}2^d$ and its squared overlap is at least $3^{-n}2^{-d}$. This yields the lower bound $9^{-n}$. The perturbation has norm $\delta$, both one-cell norms are at most one, and telescoping bounds the change by $n\delta\le9^{-n}/2$ for $n\le N$. All shorter split records pass. The negative eigenvalue along $e$ and the negative centre put the table outside both families.

Writing $\lambda=1+3\delta$, the row data of this signed table are masses $(1,1,1)/3$ and first coefficients $(-\lambda,0,0)/3$. For odd $m$, reading $y=0$ after $X_m$ gives $(3-2\lambda^m)/3^{m+1}$. For T, direct summation gives masses $(H,1,1)/27$ and coefficients $(\lambda^2,0,0)/27$, where $H=1-2\lambda^3/3$. The zero-offset comparison after $X_n(T)$ therefore gives
$$
 \frac{H^n+2-2\lambda^{2n+1}}{3^{3n+2}} .
$$
In particular $H$ is negative at $N=1$. For every $N\ge1$, $1<\lambda\le7/6$ implies $|H|<1/3$. At $n=2N-1$ for all $N$, or $n=2N-2$ for $N\ge3$,
$$
 H^n\le |H|^n<3^{-n}\le\frac{3(2n+1)}{N9^N}\le 2(\lambda^{2n+1}-1).
$$
The middle comparison is equality at $N=3,n=4$, with strictness already assured. The last inequality is Bernoulli's. This gives the claimed upper bounds $6N-2$ or $6N-5$ at sizes $3n+1$. There are $2n$ earlier T readings, $n-1$ agreements and two final readings. No simultaneous reading of both coordinates of one wire is hidden in this count. The bounds are for this perturbation family. No fixed cutoff decides all inputs.

The full-group result follows on the necessity side also by inclusion of the split tests. Sufficiency for the larger group uses the inherited full-group bridge. The argument reviewed here establishes sufficiency directly for the split group. The law-generated menu, independence of actual repeats, access to chosen settings, generation of a source outside the overlap and persistence of records remain distinct physical questions.

## 6. Reproduction and the failed check

From the Option B root, the replay commands are

~~~sh
python3 meter.py compute trit-critic-replay python3 -B checks/trit_critic/replay.py
python3 meter.py compute trit-critic-stress python3 -B checks/trit_critic/stress.py
~~~

The principal script uses no author code. It grows all subspaces by adjoining vectors and partitions the original words into affine cosets. It checks normalisation and the ten sets of minima, selected mixed products, direct seed fibres, a cyclic group-ring computation of the matrix invariants, and the stated longer records by integer convolution. It also checks the edge comparison and bounds for $1\le N\le20$. The hash file inputs.sha256 identifies the pre-inspection source and notes. I opened the author's verify.py only after obtaining replay.log. The extra stress checks followed this inspection and use only the critic's code.

| Check | Finding |
|---|---|
| Split records, widths 1–3 | 2, 6, 28 maximal subspaces. The minima over 6, 54, 756 outcomes respectively agree for every table. |
| W12 | Specific width-three record $-1/192$. In the T then $y=1$ sequence first failure at 12 inputs. |
| Boundary | Balanced weight zero, then $-362120544/345^6$ on the literal 729-term fibre. |
| Axes | $X_6$ then $Y_{47}$ and balanced is negative at 846 inputs. Six doublings after $X_6$ give a negative weight at 1,152. |
| Complex | Numerators $-1,23,23,-115$. Positive polynomial combination $-27$ in numerator units. |
| W50 | T and comparison at $(1,0)$ or $(2,0)$ first fail at 1,891 inputs. T then $y=1$ first fails at 12,852. |
| Edge3 | T and comparison at zero first fail at 13 inputs. Direct $X_m$ then $y=0$ first fails at 593. T then $y=1$ first fails at 1,518. |

“First” refers to the specified sequence unless all earlier tests were enumerated. All printed exponents, bit lengths and the reduced edge3 weight agree. The first W50 comparison run failed because I interpreted “same comparison” as carrying over the edge3 zero offset. That record is strictly positive at 1,891. The original traceback is in large1.log. An exhaustive nine-offset scan gave offsets.log and the corrected replay gave large2.log. The author's subsequent explicit controls specify the correct nonzero W50 offset. The principal script checks all offsets through these two comparison widths. No discrepancy with the stated records remains.

The supplementary stress script checks the zero-mass example, both W50 signs and the nested summation above. It also checks D and T against the matrix identities on 220 integer nodes, and the balanced polynomial and unnormalised recurrence on 20 nodes. These are all nonnegative integer input tuples of sum at most three in respectively nine and three variables. For polynomial identities of total degree at most three they suffice because the basis $\prod_i {x_i\choose k_i}$ with $\sum k_i\le3$ gives a triangular evaluation matrix with unit diagonal on these tuples ordered by total degree. These algebra checks supplement the argument for arbitrary lengths. They alone cannot justify the universal quantifier.
