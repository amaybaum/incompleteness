# Can a borrowed bit make a perfect measurement possible?

**Operational comparison for #2053, option B, 26 December 2026.** This is a conditional mathematical result under the sealed design. The exact theorem below is a written proof. The separate Lean check covers the finite zero tests and the matrix shape in the four-dimensional example.

## Decision

In the finite complex matrix setting of PLAN p6, assume the six rules and conditions (i)–(iv). Then **iteration is equivalent to the absence of a particular advantage from borrowing one classical bit and returning its value**. Only a binary instrument, a fixed list of $d+1$ preparations at each dimension $d$, and tests of which final records are impossible are needed. The task does not prescribe the frequencies of the answers.

The distinction concerns **availability at a specified carrier**. A device on a larger carrier might have to read the borrowed bit, use it as workspace and later restore it. Nothing in a consistent probability law guarantees an available device at the original level with the same success. The rank-gap theory permits the former and sometimes forbids the latter. It passes every feasible task in the reduced family with strictly positive target coordinates. The first failure already occurs at dimension four, with zeros in the targets. No positive lower bound on its error survives at fixed finite horizon.

This result isolates one composition requirement. It supplies no reason from OI to assume that a returned bit confers no advantage. It uses the complex matrix kinematics, positivity, tensor factors, full unitary control, the returned state of the native readout and exact calibration. It neither derives a physical measure nor establishes an apparatus.

## 1. Framework and test

Let $A$ be a nonempty finite system. Use the same symbol for its state vector space. Write $C=A\otimes\mathbb C^n$ for an old positive level, $d=\dim C$ and $B=\mathbb C^2$ for one additional bit. We use Hilbert space notation for the matrices indexed by the finite carrier. Put $P_x=|x\rangle\langle x|$ for a unit vector. Available families are finite lists of complex-linear branch maps with outcome labels. An available branch is interpreted by its subnormalised output. Sequential record weights are traces of the composed outputs. In particular a final yes effect $E$ gives the joint weight $\operatorname{tr} E F_y(\rho)$. That interpretation is part of this matrix comparison.

The six rules used here give system identity, coarse-graining on system and levels, outcome-dependent sequencing with both labels retained on levels, uniform mixed attachment and postcomposition of a preparation by a level channel, native reading of the ancilla and discard back to the system after a preparation and a level instrument. The native branch $k$ acts on products as $X\otimes Y\mapsto X\otimes P_kYP_k$. Products of matrix units span, so the branch is fixed even on correlated inputs. Discard back to $A$ is available here. Discard back to an arbitrary old level is precisely at issue.

| Condition | Exact role |
|---|---|
| (i) Validity | Each available level branch preserves positive semidefiniteness. Summed output traces equal the input trace. |
| (ii) Trivial ancilla | Each system family is also available at level one under the canonical identification. |
| (iii) Inert spectators | A level family extends to every finite untouched spectator under every prescribed level relabelling, with the identity on that spectator branchwise on all product matrices. |
| (iv) Control | Every unitary conjugation at every level is available. |
| (v) Iteration | Given any available family on $C\otimes\mathbb C^m$ at the corresponding higher level, $m>0$, the family induced by adjoining $I_m/m$ and tracing out that factor afterward is available on $C$. |

### The restricted comparison R₀

Use the same computational basis $e_0,\ldots,e_{d-1}$ and $s=d^{-1/2}\sum_i e_i$ for every task. The tester chooses one of these $d+1$ labels uniformly, retains the label and supplies just the indicated input to one shared binary instrument. The targets $w_0,w_1$ are two specified real nonnegative unit vectors in this basis.

| Prepared input | Forbidden record for each answer $y=0,1$ |
|---|---|
| $e_i$ | Answer $y$ followed by yes on $I-P_{e_i}$ |
| $s$ | Answer $y$ followed by yes on $I-P_{w_y}$ |

The final binary test may depend on the label and actual answer. Require zero total failure on the whole population. A missing, conflicting or extra answer fails. Do not divide by a branch probability. A branch that genuinely never occurs adds no loss. These tests can equivalently be listed one forbidden joint record at a time, with a uniform independent choice of which $y$ to check. That version halves the total forbidden-record rate. Both define the same perfect tasks for binary instruments.

In the assisted version, choose $b=0,1$ independently and uniformly and supply also $P_b$ on $B$. Return the bit in state $P_b$ in every occurring answer, for every old input with that definite $b$. Thus an assisted family $G$ satisfies
\[
 G_y(X\otimes P_b)=F^b_y(X)\otimes P_b .
\]
No independence of $F^b$ from $b$ is required. One may compare a retained classical copy of $b$ after the run. Coherence between the two possible loan values has no such protection. The final tests on $C$ are unchanged. All label and bit pairs have positive probability. The candidate cannot receive the tester's input label, use the later tester to adjust its returned state, or choose a different map for each preparation.

**R₀** says that for every positive level and target pair, availability of an assisted perfect binary instrument implies availability of some perfect binary instrument at the old level. The unassisted instrument need not reproduce any other specified statistics. The broader **R** in BREADTH allows arbitrary finite lists of pure inputs and forbidden combinations of an outcome with a later test result, under the same conventions. R implies R₀. The broad comparison can be implemented as a list of individual forbidden records, as above.

**Theorem.** Under the six rules and (i)–(iv), (v), R and R₀ are equivalent. R₀ may even be confined to distinct target profiles with both answers forced to occur on $s$.

## 2. What the existing rules supply

**Complete positivity.** For an available level family, extend by a spectator isomorphic to $C$ using (iii). The branch agrees with $\mathrm{id}\otimes F_y$ on every matrix by linearity. By (i) it is positive on $|\Omega\rangle\langle\Omega|$, $\Omega=\sum_i e_i\otimes e_i$. Factor the resulting positive matrix as a finite sum of vector outer products. Writing each vector as $\sum_i e_i\otimes L_{\ell} e_i$ and comparing blocks gives
\[
 F_y(X)=\sum_\ell L_{y\ell} X L_{y\ell}^*,\qquad
 \sum_{y,\ell} L_{y\ell}^* L_{y\ell}=I .
\]
The last equality follows from the trace rule on matrix units. This step uses full positivity on the enlarged carrier, including entangled inputs.

**System instruments needed for calibration.** At the system boundary, attach a uniform ancilla of any positive size. Read it, apply an outcome-dependent permutation sending the observed basis value to zero and forget that reading. The returned-state rule gives $X\otimes P_0$ exactly. The whole reset on the level is one channel by sequencing and coarse-graining, so the preparation rule applies.

* For any finite probability vector $(p_i)$ rotate the fresh zero to $\sum_i\sqrt{p_i}e_i$, read $i$ and discard the ancilla. The resulting system branches are $X\mapsto p_iX$. Zero entries are allowed.
* For a basis reading of $A$, take the ancilla of size $\dim A$ and extend $|i,0\rangle\mapsto|i,i\rangle$ to a permutation. Read and discard the ancilla. This gives $X\mapsto P_iXP_i$ on the system.

Both constructions use (iv) and discard only to $A$. Neither assumes sequencing of arbitrary system instruments. By (ii), then (iii) with the old $n$-dimensional factor as spectator, these instruments act on any old level. In particular the coin scales the entire potentially correlated matrix by $p_i$.

**Inputs, private tester labels and final tests.** A lifted system basis reading together with the native level reading measures the entire product basis. Follow each outcome by a unitary sending its basis vector to the desired unit vector $x$ and forget that outcome. This is the channel $X\mapsto(\operatorname{tr}X)P_x$ on the level, and after uniform attachment it also gives a preparation into the level. A unitary rotation, complete basis reading and coarse-graining test any rank-one projector or its complement. Only the effect of that last test matters.

Use a lifted coin to choose the input label, prepare its vector by the level reset, run the same candidate map on every label and branch the final test on the stored labels. Outcome-controlled sequencing gives the joint record. At the doubled level a coin on the product label set with probabilities $1/(2(d+1))$ followed by the corresponding reset prepares each indicated product with a definite bit. Use (iii) to extend the old final effect past the bit. The native bit reading at level two over $A$, extended with the old $n$-factor as spectator and reindexed, measures the loan bit without disturbing $C$. Hence one can compare the initial and returned labels. Indeed, zero wrong-bit weight on the old basis for both $b$ already implies the required return on all old inputs. Each Kraus operator must map each $e_i\otimes e_b$ into $C\otimes e_b$, by the sum of squared norms of the wrong-bit components. Linearity gives the assertion on the whole subspace.

These are available abstract maps and label histories. A physical control conducting the challenge would still need a source of the calibrated preparations, timing, shielding of the tester's note, recovery, and a record of all trials. A map allowed to see the label can simply prepare the requested return.

## 3. Exact criterion for perfect performance

Write $v_{yi}=w_{yi}^2$ and $u_i=1/d$. A necessary condition for a perfect old instrument is
\[
 t v_0+(1-t)v_1=u,\qquad 0\le t\le1. \tag{1}
\]
Every perfect family has the form below with $t_0=t$ and $t_1=1-t$.
\[
 F_y(X)=D_yXD_y^*,\qquad D_y=\sqrt{d\,t_y}\ \mathrm{diag}(w_y). \tag{2}
\]
Equations (1)–(2) classify the mathematical candidates. Availability of one such family on the old carrier is a further question.

For a basis input $e_i$, zero failure after $y$ gives $\sum_\ell\|(I-P_{e_i})L_{y\ell} e_i\|^2=0$. Each $L_{y\ell}$ is diagonal. On $s$, the same argument gives $L_{y\ell}s\in\mathbb C w_y$, including zero. Hence each diagonal is $c_{y\ell}w_y$ for some scalar. This also forces zeros at every zero target coordinate. Summing the squared moduli gives $d\,t_y=\sum_\ell|c_{y\ell}|^2$. The trace rule on $e_i$ gives $\sum_y d\,t_y v_{yi}=1$. Summing over $i$ yields $\sum_y t_y=1$. The weight of $y$ on $s$ is exactly $t_y$. Conversely (1) normalises (2), which passes all the tests. Under the stated label prior, the unconditional answer weights also equal $t_y$ because the mean over the basis has the same diagonal as $P_s$.

The same necessity holds separately for each $F^b$ in an assisted success. Its Kraus operators are obtained by compressing the enlarged operators to the input and returned bit $b$, and bit return preserves the trace sum. For distinct $v_0,v_1$ any unequal coordinate fixes $t$ uniquely. Hence the old map in (2) is then identical on both loan values. If the profiles coincide, feasibility requires both to equal $u$. With nonnegative targets this means $w_0=w_1=s$. An always-zero answer and an undisturbed carrier pass just as well as any input-independent coin with that same return. The perfect records alone have no ability to fix the bias. An assisted device could even copy $b$ to its answer here.

**Every pair satisfying (1) is feasible with the loan.** More generally, for any binary pair $K_0,K_1$ with $K_0^*K_0+K_1^*K_1=I$, read $b$, retain the label, reset the bit to zero and extend the isometry
\[
 x\otimes e_0\longmapsto K_0x\otimes e_0+K_1x\otimes e_1
\]
to a unitary on $C\otimes B$ by completing orthonormal bases. Read the bit again, record $y$ and conditionally send $e_y$ back to $e_b$. Coarse-grain internal labels to $y$. These are level operations from §2, (iv) and the sequencing rule. The resulting branch on each $X\otimes P_b$ is $K_y X K_y^*\otimes P_b$. This construction consumes access to the bit and a controller remembering its first value. Its first reading dephases a coherent loan.

## 4. Deriving iteration and the converse

**All pure binary instruments.** Let $K_0,K_1$ be as above. Their effects commute because the second is the complement of the first. Choose $U$ making both effects diagonal in the columns of $U$. For each $y$, $K_y U e_i$ are mutually orthogonal with lengths $k_{yi}\ge0$ and $k_{0i}^2+k_{1i}^2=1$. Normalise the nonzero columns and complete the missing ones to a unitary $V_y$. Then
\[
 K_y=V_y\,\mathrm{diag}(k_{yi})\,U^* .
\]
If both effects are scalar, write them as $t_y I$. The lifted coin of §2 followed by $V_y U^*$ gives these exact branches. A zero effect can also be supplied by relabelling a deterministic answer. This covers $d=1$.

Otherwise $t_y=d^{-1}\sum_i k_{yi}^2$ lies strictly between zero and one for both $y$. Put $w_{yi}=k_{yi}/\sqrt{d\,t_y}$. These are unit targets satisfying (1), with distinct profiles since equal profiles would make both effects scalar. The loan construction gives a perfect procedure. By R₀ a perfect old family exists. The uniqueness in §3 makes its maps exactly the diagonal filters with entries $k_{yi}$. Precede by $U^*$ and follow each $y$ by $V_y$. Thus the desired $K_y$ branches are available on $C$. This is the only use of R₀.

**Arbitrary finite instruments.** Refine outcomes to a list of individual Kraus operators $K_1,\ldots,K_q$, $\sum_j K_j^*K_j=I$. A list of length one is unitary. For $q>1$ take the binary pair
\[
 K_1,\qquad D=\Big(\sum_{j=2}^{q} K_j^*K_j\Big)^{1/2}.
\]
On the range of $D$ send $Dx$ to $(K_2x,\ldots,K_qx)$. This is well-defined and isometric because the squared norm of that tuple is $\|Dx\|^2$. Complete to an isometry on all of $C$ into $q-1$ copies of $C$, whose total dimension is at least $d$. Its blocks $L_j$ satisfy $\sum_{j\ge2} L_j^*L_j=I$ and $L_jD=K_j$. This handles singular $D$, including $D=0$, without an inverse or a division by a null record. Apply induction to the $q-1$ blocks on the second branch. On the first branch use identity relabelled into the same $q-1$ answer set. Merge all pairs starting with the first answer to label 1 and the other pairs to their corresponding $j$. The allowed product outcome type is respected. Merge repeated original labels by coarse-graining, including unused zero outcomes. The empty list cannot normalise on a positive carrier.

**Iteration.** For an arbitrary available enlarged family with Kraus operators $M_{y\ell}$ and fresh dimension $m>0$, the uniform-attachment and partial-trace formula has old Kraus list
\[
 m^{-1/2}(I\otimes\langle j|)\,M_{y\ell}\,(I\otimes|i\rangle),\qquad 0\le i,j<m .
\]
Summing the Grams over $y,\ell,i,j$ gives $I$ by the enlarged trace rule. The preceding construction therefore supplies this family at the old level. At the formally possible level $n=0$, the matrix space is zero and the unique family for any outcome type follows by coarse-graining the empty native reading. This covers (v). System completeness also follows by level one and discard back to $A$.

**Converse.** If (v) holds, attach the uniform bit, apply any assisted success and trace out the bit. The old record weights are the arithmetic mean over the two definite-bit starts. Every forbidden joint record still has weight zero. Hence (v) implies broad R, even if the loan-return requirement is omitted in this direction. Together with R implying R₀ this proves the theorem.

## 5. Exact discrimination and the difference between two kinds of return

### Rank-gap theory

The historical theory on a qubit admits at level $N$ precisely the normalised families that have, branch by branch, a Kraus decomposition whose operators are invertible or factor through dimension at most $N$. On $d=2N$ this is the rank condition “full or at most half”. The archive supplies its six rules, (i)–(iv) and the sealed core. Its earlier obstruction at level three used a particular channel and a dilation. Here the outcomes and returned tests themselves exclude **all** possible old solutions of a finite challenge.

* **Old success** is equivalent to (1) for some $t$ such that every active $w_y$ has either at most $N$ nonzero entries or all $2N$. Indeed, §3 applies to any gap-admissible decomposition. At least one nonzero operator occurs for each $t_y>0$ and has rank exactly the support size. Conversely (2) with these ranks is admitted. An inactive target imposes no rank restriction.
* **Assisted success** is equivalent just to (1). More generally, any normalised old Kraus list, whether admitted or not, gives admitted enlarged operators $K_{y\ell}\otimes P_b$ with both $b$ included inside each $y$. Each has rank at most $2N$ on dimension $4N$. Their Grams sum to the enlarged identity. On definite-bit inputs they apply the desired old map and return the bit. They also preserve any classical note of the bit, including on block-diagonal inputs correlated with that note.

Thus a test restricted to strictly positive target coordinates misses this obstruction entirely. Testing only equal targets misses it too. In particular if only one profile is uniform and the other is different, (1) forces the nonuniform answer to have weight zero.

### The first separating dimension

At $N=2$ take
\[
 P=\operatorname{diag}(1,1,1,0),\qquad Q=I-P,\qquad
 w_0=(1,1,1,0)/\sqrt3,\qquad w_1=e_3 .
\]
The common $s$ has four entries $1/2$. Equation (1) forces $t_0=3/4$ and $t_1=1/4$. The five preparations, each of weight $1/5$, force the two branches $X\mapsto PXP$ and $X\mapsto QXQ$. Both answers occur, even on the common input $s$. No deterministic output assignments on the basis were stipulated. Their values follow from the missing target coordinates. At least one first-branch operator must be a nonzero multiple of $P$ with rank three. At $N=1$ there is no excluded rank, so this is the first old level in this family where the comparison can separate.

The quantum projective pair succeeds exactly. The enlarged rank-gap family above succeeds exactly for both bit values. On the old carrier consider instead the full basis reading with labels $0,1,2$ merged to the first answer and $3$ to the second. Its rank-one operators are allowed. Its first probabilities agree on **all inputs**, and it preserves every basis input. On $s$ the joint weight of the first answer and failure of the final return test is $3/4-1/4=1/2$. On the whole uniform challenge the failure is $1/10$. Dropping the superposition or the final tests would lose the distinction. Dropping all basis trials lets a constant preparation of the first target pass the remaining task. An implementation told the trial label could reset appropriately on every trial. These weakened comparisons do not establish R₀.

### Stronger return requirement, weaker discriminator

Now require the helper to be restored even on the coherent input $|+\rangle=(e_0+e_1)/\sqrt2$, for all old inputs, in addition to the two basis values. In the gap theory **no advantage can occur for any such task**, even though (v) fails. For each enlarged Kraus operator, restoration of the two basis values forces the block form $L_0\otimes P_0+L_1\otimes P_1$, by the same zero-component argument as in §2. Restoration of $|+\rangle$ forces $(L_0-L_1)x=0$ for every $x$. Thus each operator is $L\otimes I_B$. Its rank is twice the rank of $L$, and invertibility also transfers both ways. Every such decomposition gives a gap-admissible old family with the same action. Conversely the spectator rule extends every old family in this way. Even two-way agreement for truly untouched spectators therefore fails to justify disposal of a workspace. Requiring a classical value to be recoverable permits more actual uses of the borrowed bit.

## 6. Accuracy, memory and order of quantifiers

For $0<\delta<1$ the pair
\[
 K_0=\sqrt{1-\delta}\,P+\sqrt\delta\,Q,\qquad
 K_1=\sqrt\delta\,P+\sqrt{1-\delta}\,Q
\]
is invertible branchwise, normalised and available at the old level. Every basis return passes. On $s$ the two joint forbidden weights are $\delta/4$ and $3\delta/4$. The whole challenge fails with probability $\delta/5$. The failure rate has infimum zero and no minimum.

This closeness is general. At a fixed positive level take any finite normalised Kraus list with its outcome assignment. Perturb each matrix to $H_j=K_j+\eta I$ with real $\eta\to0$ avoiding the finitely many roots of their nonzero monic determinant polynomials. Write $S=\sum_j H_j^*H_j$. It is positive definite and tends to $I$. Then $L_j=H_j S^{-1/2}$ are invertible and normalised and tend to the $K_j$ by finite-dimensional spectral calculus. Labels with no operators can stay empty. Every such approximant is admitted by the gap theory.

For one use, retain all labels as orthogonal classical blocks. For any trace-one state, including a spectator, the output trace-norm difference is at most
\[
 \sum_j (\|K_j\|+\|L_j\|)\,\|K_j-L_j\|
\]
with operator norms on the right. Expand each difference in its left and right factors and use $\|AXB\|_1\le\|A\|\|X\|_1\|B\|$, which follows by expanding $X$ in singular vectors. Tensoring the factors with identity preserves operator norms. Subsequent common trace-preserving positive maps contract Hermitian differences by applying positivity to their positive and negative parts. Thus changing one slot at a time bounds total variation distance (TV) on final records by half the sum of the slot bounds, maximised over the available choices at each slot. Conditional choices on the retained classical blocks obey the same estimate by summing over their input masses. One approximation per label suffices for a fixed finite menu at any specified finite horizon and tolerance. This concerns approximate statistics. It gives no exact equality between independently approximated circuit descriptions.

Conversely, fix **one** unassisted old device for the separating task. It has some positive failure probability $q$. On $k$ independently reset runs with the same prior and device, the event of any failure has probability $1-(1-q)^k$, against zero for the ideal device. Hence the supremum over finite horizons of the TV distance is one. The same conclusion follows from a uniform positive conditional failure floor after all prior successes. This is a statement about complete records of trials. Merely having the same marginal error on every run is insufficient. A shared hidden flag with probability $q$ of failure on every run and $1-q$ of success on every run keeps the any-failure probability at $q$. It violates the independent reset premise. In the memoryless matrix test the old state can be reset before each run by §2. An embedded implementation would need to justify independence from any outstanding physical memory.

## 7. What extension can force

A common implementation preserving a shared action must preserve its joint output and every shared later record on common starts. It does not by itself confer an action that was never available on the smaller carrier. The counterexample uses a larger matrix carrier even when the bit's initial and final values match. Counting every such enlarged protocol as an old operation by fiat would already grant a form of the disputed closure.

For example, on a fixed finite menu of normalised positive matrix instruments with legal starting states, all finite sequential record laws admit a common deterministic representation. Use one prior on an infinite sequence of independent uniform seeds, the supplied initial state and an empty transcript. At each step apply the chosen instrument's trace weights in a fixed outcome order to the next seed, update to the normalised branch on positive weight and append the record. Use half-open intervals with seeds in $[0,1)$ so zero probabilities have empty intervals. For histories unreachable under every admitted policy, any continuation must still be fixed consistently if a later extension permits those histories. One update rule handles every horizon. The whole transcript can be compared by other observers where reading it is allowed. This is a replacement representation charging an infinite prior and a global update. It gives neither an embedded source nor a locality guarantee. The construction covers the legal level operations of the gap and diagonal theories as well as ordinary finite quantum menus. A finite-horizon conditional table is not being promoted to a physical derivation.

The following distinguishes the five conditions when applying an operational extension test.

| Condition and archived omitted-condition witness | What would have to be tested |
|---|---|
| Validity, everywhereAvailable | If all pure inputs and rank-one output effects are calibrated in the trace interpretation, nonnegative joint weights imply $\langle z,F_y(P_x)z\rangle\ge0$ for every $z$, hence positivity by spectral decomposition. Normalisation on every pure input gives the trace identity by linear span. Unrestricted maps include negative outputs. The invalid theory is no benchmark for genuine probabilities. |
| Trivial ancilla, systemLoose | Matching every shared record across descriptions identifies the maps only once the same action is actually available in both types. Probability consistency on an overlap cannot require the missing lift. The witness concerns availability across types and need not give sensible probabilities for every system family. |
| Inert spectator, round-34 theory | This theory permits two-positive branches beyond complete positivity. A supplied higher operation and product tests can certify a spectator extension as below. Consistent old records alone supply no higher operation. |
| Full control, diagTheory | All calibrated input-output tests can identify an offered conjugation. They cannot produce missing rotations. Diagonal-preserving operations preserve ordinary basis records under repetition but cannot create arbitrary coherences from diagonal starts. |
| Iteration, gapTheory | The perfect-task comparison distinguishes it from the quantum benchmark even though all the other four conditions hold and coherent spectators can be added or removed. |

For the spectator row, take a candidate higher family on $R\otimes C$ satisfying (i). Use pure preparations spanning both matrix spaces. Basis states and normalised pairs $e_i+e_j$, $e_i+\mathrm{i} e_j$ suffice by taking differences of the corresponding projectors. Require the spectator to pass its original ray test with certainty after the operation, unsorted over outcomes. Also require each answer and a spanning set of old final tests to have the old joint weight on those inputs. On $P_r\otimes P_x$, positivity forces each branch output to have support inside $r\otimes C$ because the complementary weight sums to zero. It is therefore $P_r\otimes Z_y$. The old final tests force $Z_y=F_y(P_x)$. Product spanning gives (iii) for this candidate. The higher family, spanning calibrations and joint comparison are independent requirements. Purely real spectator tests would miss, for example, the positive trace-preserving map $X\mapsto (\operatorname{tr}_C X)^T\otimes\tau$ against the old reset to $\tau$. It preserves real spectator projectors but changes a complex one. This example concerns positivity alone.

The first four witnesses in the table each have (v). The averaging argument does not exclude any of them on a meaningful common test domain. It gives only an algebraic implication for families without valid probability semantics. Likewise a full ordinary stochastic theory can average over a returned bit to pass the analogous test on its own menu. Every stochastic kernel $p(y,j\mid i)$ on basis states even has diagonal-preserving Kraus operators $\sqrt{p(y,j\mid i)}|j\rangle\langle i|$ indexed by $y,j,i$. A classical record theory need not offer the coherent input $s$ or its return test. R₀ has decision value relative to the other four conditions and their calibration resources. It is not an autonomous quantum selector.

## 8. Probabilities, return and histories

### A power test independent of the perfect-task proof

For a fixed source take joint amplitudes proportional to the two rows $(1,0)$ and $(1,1)$. Alice retains her row. Bob either leaves the columns alone or applies the same balanced transformation $(u,v)\mapsto a(u+v,u-v)$ in each row, $a\ne0$. Require one complete array law on the same population with four possible joint records, no conditional renormalisation within rows, additive probabilities for a row, and one rule proportional to the $p$-th power of each magnitude, $p>0$, normalised over the complete array. Alice's first-row probabilities are $1/3$ and $2/(2+2^p)$. Their equality forces $2^p=4$, hence $p=2$. The absolute scale of $a$ cancels. A quartic rule gives $1/9$ after mixing. This excludes it on the stated menu. A response table allowed to condition both outputs on Bob's setting can reproduce both distributions if the row constraint is dropped.

The argument requires the same calibrated amplitude addition in the two rows, access to this preparation and choice, a common power rule, actual joint records and operational isolation of Alice. It leaves the physical prior, linear action and availability untouched. Permutation entries alone cannot test the exponent. The historical #1059 threshold had additional phase-free counting and normalisation hypotheses. This comparison does not extend those results to arbitrary weights.

### Challenge to the common radial rule

I separately checked the argument in comparison/RADIAL.md. For the quadrature inputs $(\sqrt a,\mathrm{i}\sqrt b)$ and $(\sqrt c,\mathrm{i}\sqrt d)$ with nonnegative entries summing in intensity to one, the calibrated balanced mixer indeed produces intensities $(s/2,s/2,(1-s)/2,(1-s)/2)$ for $s=a+b$. Hence the preparations $(a,b,c,d)$ and $(s,0,c,d)$ have the same mixed row probability for a common radial weight $f$. Equality across settings in each experiment and a positive second-row weight give
\[
 f(a)+f(b)=f(s)+f(0).
\]
For $f(0)=0$ and positive totals, $f(1/2)>0$ follows from two half entries. Choosing $c=1/2$ proves additivity for $s\le1/2$. Independently of the bounded-multiple argument in RADIAL, nonnegativity then gives monotonicity there. Repeated subdivision fixes the rational multiples of $1/2$, and trapping any real input between them gives $f(x)=2xf(1/2)$ up to $1/2$. For $1/2<s<1$ the anchor $(1-s,0)$ has positive weight and the equal partition $(s/2,s/2)$ gives the same conclusion. A table supported on a single outcome requires just $f(1)>0$. This is enough to fix normalised cell probabilities on the tested domain.

**If zero intensity can yield clicks**, let $\beta=f(0)>0$. Choose $c=0$, $d=1-s$. The positive anchor now works even at $s=1$, so $g=f-\beta$ is additive on $[0,1]$. Also $-\beta\le g(x)\le g(1)+\beta$ by nonnegativity and complements. Such an additive function is linear. Indeed, for $0\le x\le1/n$, $n|g(x)|=|g(nx)|$ is bounded independently of $n$. This gives continuity at zero and then everywhere by differences. Rational subdivision yields the claim. Precisely the additional solutions are
\[
 f(t)=\beta+(f(1)-\beta)t,\qquad \beta>0,\quad f(1)\ge0 .
\]
Every such four-slot array has denominator $3\beta+f(1)$ and first-row numerator $2\beta+(f(1)-\beta)s$ before and after mixing. Even decreasing weights survive. This quantifies the importance of the zero condition.

A restricted preparation menu with equal row profiles, a different contextual assignment of row weights, or extra path labels defeats the general inference. Neither a single balanced input nor a single no-signalling marginal establishes a common response function on all preparations. Full transcript protection must be justified independently for every admitted writer, reader and continuation. These are conditional statements about probabilities of complete records in a calibrated geometry. They supply neither one physical output per trial nor its subsequent update.

### What can still be observed

* **Outcome and repeat.** A deterministic state can have no click or two conflicting clicks. Count these on the same start population as the two designated successes. On a fair binary input the ordinary basis reading with unchanged return and the same reading followed by a reset to zero both give first weights $(1/2,1/2)$. With the original answer retained, disagreement on repetition is respectively zero and $1/2$. Overwriting the original note destroys this comparison. The proof in §3 used a final test available within the assumed matrix menu, with the unnormalised branch weight preserved.
* **A time cut.** A fair bit $X$, a constant middle display and a later output $X$ give perfect agreement between endpoints. Restarting independently from the display gives agreement only $1/2$. An idle mathematical cut must pass all relevant memory. An actual readout or reset can change it. A predictive correlation does not by itself identify a causal writer, accessible archive or recovery operation. The #1059 full-word comparison covers its fixed passive schedules and leaves executing adaptive readers and controls separate.
* **A withheld record after mixing.** In the power test at $p=2$, use normalised amplitudes and $a=1/\sqrt2$. The joint probability of Alice's second row and Bob's difference output is zero. Marking the incoming column by orthogonal states $m_0,m_1$ before mixing instead gives amplitude vector $(m_0-m_1)/\sqrt6$ there, of squared length $1/3$. The sum output on that row has vector $(m_0+m_1)/\sqrt6$. Reading the marker in the sum-and-difference basis gives opposite conditional patterns. Forgetting that reading still gives $1/3$ on the difference record. A second orthogonal marker of the same column prevents those conditional cancellations when only the first marker is read in the rotated basis. For the power rule applied to distinct path-labelled records, each incoming path simply splits into two magnitudes with the same common scale. Thus even $p=4$ preserves the unsorted row marginal in that marked comparison. Marking alters the supplied history, and ordinary late deletion does not restore coherent addition.
* **Several observers.** For actual retained predicates $A_0,A_1,A_2,A_3$ on one agreed protocol,
\[
 \Pr(A_0\cap A_3^c)\le \sum_{i=0}^{2}\Pr(A_i\cap A_{i+1}^c).
\]
Every endpoint failure must first lose a true predicate somewhere along the chain. Each substitution of a supposedly identical note $A'_i$ at comparison costs at most the probability of its disagreement with $A_i$ on this same law. Transfer of a probability-one inference needs a supported conditioning event and the same referenced predicate. An erased record, an incompatible interference choice or a new postselected population does not supply that identity. This bounds what can be inferred in a Frauchiger–Renner comparison and gives no verdict on the full protocol. Distinct reduced descriptions alone settle none of these premises.

The physical stopping point is the same for the tests and their supposed evasions. A trajectory, prepared input, withheld label, timing, available comparison, recovery and unsorted outcome law would have to be sourced from one admissible process on supported histories. An analyst's edit or a witness of occurrence supplies none of these on its own.

## 9. Evidence and limits

**Formal coverage.** ReturnTests.lean uses Lean 4.33.0 with Std and namespace RestoredBit. The Charge structure records that a cost vanishes exactly on zero amplitude and that costs cannot cancel when added. For the matrix proof take amplitudes in $\mathbb C$, costs in the nonnegative reals and the cost function $z\mapsto |z|^2$. The Lean assumptions and integer example are explicit. No complex library or matrix model was imported.

* For an outcome choose a pivot $p$ with $w_p>0$ and put $r_i=w_i/w_p$. On $s$, the vectors $e_i-r_i e_p$ for $i\ne p$ span the orthogonal complement of $w$. Their inner products vanish exactly for vectors in $\mathbb Cw$. Normalising each nonzero test vector and the input contributes positive factors which do not affect these zero tests. The pivot equation itself vanishes identically. This is a finite alternative to the complement test, using one rank-one test at a time.
* The kernel statements total_zero, zero_loss, basis_off and forced_diagonal prove the reduction from these sums and basis tests to $K_{ij}=0$ off diagonal and $K_{ii}=r_iK_{pp}$ for each listed operator for any complete nonduplicated index list. four_forces_block uses both outcomes and positive total mass at $e_0$ to force a nonzero scalar multiple of $\operatorname{diag}(1,1,1,0)$ in the first list. block_passes and dephasing_fails_sum give exact integer controls, including the coincidence of basis weights. They use ordinary kernel decision.
* The translation from complex amplitudes to these charge assumptions, trace normalisation, rank, availability, approximation, all-level implication, history examples and probability arguments here are written. The separate coordinator module for radial weights has its own scope. No assumption about the historical evidence is a new imported theorem in this module.
* ReturnTests.lean SHA-256 is 30f539e8d62bfa4f6d0cf0f9ea4533fccfd59c47562501d8a1d036a86413ee73. Failed attempts 153424086290-op (unavailable tactic) and 153449117970-op (insufficient simplification) are retained. Intermediate success 153430674612-op and final development success 153455527998-op are distinct. Development Lean CPU was 4.195928 seconds. Independent clean checks and axiom inventories belong to the coordinator's record.

**Source boundary.** The preregistration is operations/BREADTH.md. The common basis, one superposition and the support classification sharpen its proposed kernel-basis proof within the same comparison. The authorised masked Main §3.4 on finite equivalence, operational completion and returned states, with lines 745, 836 and 838, and PLAN pp. 5–6, 8, 14–16, 20 and 23 fix the scientific boundary. Historical source at revision 14a17ffcd0384f27a8a16a89123baf3049d00510 includes OperationalAssembly 594–675, the definitions of CompositeOperationalValidity, SystemToLevelOne, InertSpectatorCompositionality and IteratedAncillaClosure, GeneralCarrier 79–103, RankGapTheory 88–105, 270–345, 361–406 and 685–720, CompositionalIndependence 149–184 and DiagonalTheory 245–345. The exponent and passive-history qualifications use the corresponding #1059 results named in BREADTH. The radial note was read only after the independent freeze. The framework witnesses retain their archived status. No new physical premise, empirical result or literature priority is claimed.
