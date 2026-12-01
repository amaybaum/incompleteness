# NL-ENERGY Q2R paper result

**Goal link (§A.47).** Determine for #1049 and #1217 which physical-energy criteria the fixed nonlinear reversible Q2R rule can meet and whether the rule supplies an observable phase structure.

**Record.** The reviewed plan and review are pinned at `b7c60fa63b27b6fe279182de56088e4f37ad5735`. The starting audit uses corpus pin `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. This result uses `main` at `0503c587dce4b9e305e706bc292184d929751ea6` for the landed comparisons. Owner `amaybaum` approved the Q2R paper tier at 15:29 UTC on 2026-12-01 in #914 comment 7315988827, including “Defer H-CIRC, XY-OR, Q4d and C1–C4.” The preceding controls checkpoint is `b54b3a1528a8b79c79ffcf68b7ad2feba3b1908b`. It distinguishes the hand checks from the deferred seeded K-Q2R run. This is a paper result for independent non-author review. [Owner decision][owner] · [Plan][plan] · [Audit][audit] · [Independent plan review][review] · [Control checkpoint][controls]

## Result at a glance

Q2R in two and three dimensions has a nonconstant real additive invariant, the cross-slice nearest-neighbour bond total. On every torus of side $L\ge 3$ in those dimensions, this invariant spans the nonconstant real polynomial conserved totals of degree at most two in the two Ising spin slices, even with arbitrary site-dependent coefficients. Counting bounds show that the finite-difference entropy slope is nonconstant across an extensive interval of occupied shells. Uniqueness above degree two and an operational energy source remain open. The invariant supplies no native nontrivial continuous phase action on the discrete carrier.

For the real-vector-space question P-1, a linear commuting $J$ tamed by the standard symplectic form forces a homogeneous linear drive. The same conclusion holds for any invariant constant symplectic form under the differentiable pullback assumptions of P-1′. The conditional stationarity constraints in the linear carrier comparison leave the physical distinguishability of its static null labels open at the observer interface.

C1(a), the seeded test in the reviewed K-Q2R control, is deferred. The hand statements below are available for review. A generated Q2R verdict governed by that complete control is withheld.

## 1. Structural paper questions P-1 to P-3

### P-1 and P-1′

Let $F(u,v)=(v,G(v)-u)$ on a real two-slice vector space. Let $J=\begin{pmatrix}A&B\\ C&D\end{pmatrix}$ be real linear with $J^2=-I$ and $FJ=JF$. Comparing the first components gives $C=-B$ and $BG(v)=(D-A)v$ for every $v$. For $\omega((u,v),(u',v'))=u\cdot v'-v\cdot u'$, taming at $(0,v)$ gives $(Bv)\cdot v>0$ for $v\ne0$. Thus $B$ is invertible and $G$ is homogeneous linear. This argument requires neither differentiability nor a range restriction.

For the constant-form extension suppose $G$ is differentiable and $F$ preserves the constant alternating form with matrix
\[
\Omega=\begin{pmatrix}P&Q\\-Q^{\mathsf T}&R\end{pmatrix}.
\]
Write $H(v)=DG(v)$. The top-left and top-right blocks of $(DF)^{\mathsf T}\Omega\,DF=\Omega$ give $R=P$ and $RH(v)=Q^{\mathsf T}-Q$. Differentiating the first-component identity gives $BH(v)=D-A$. It follows that every column of $H(v_1)-H(v_2)$ lies in $\ker B\cap\ker R$. A vector $z$ in that intersection has
\[
\omega'\bigl(J(0,z),(0,z)\bigr)=(Bz)\cdot Qz+(Dz)\cdot Rz=0.
\]
Taming forces $z=0$, so $DG$ is constant and $G$ is affine. Commutation at zero gives $JF(0)=F(0)$, and $J^2=-I$ allows only zero as a fixed vector. Hence $G(0)=0$. This proves the extension for constant symplectic forms preserved in the differentiable pullback sense.

### P-2

For the standard form, the pullback condition for the same $F$ reduces to $DG$ symmetric. On a finite real carrier this makes $G=\nabla\Phi$, since the domain is a vector space. Centre independence makes each within-site block of the Hessian of $\Phi$ vanish, including mixed components at one site. SC-NN makes a Hessian block between non-neighbours vanish on the entire domain. Every third derivative of $\Phi$ therefore vanishes. If a site repeats, use the within-site block. If three different sites occur, triangle-freeness supplies a non-neighbour pair. SC-C3 supplies the regularity for the derivatives and permutation of their order. Thus $G$ is affine. The argument applies to several components per site when centre independence covers the whole site vector. It applies on periodic carriers with $L\ge4$, and the local derivative argument on the infinite lattice follows by realizing each finite neighbourhood on a sufficiently large torus. A side-$3$ torus contains triangles. The reference-graph condition (x) alone does not give SC-NN. [Reviewed restrictions][structural]

### P-3

A time-independent fixed-step discrete Lagrangian supplies no general exact energy-conservation conclusion by the discrete Noether argument. Marsden–West §4.3 derives the discrete energy equation only when time nodes vary in the extended discrete variational problem. Their extended Noether argument for time translations uses that equation. Constraining the nodes to a fixed grid discards this variation. An exact energy may still follow from a separate identity, as in the Q2R proof below. [Marsden–West §4.3][mw]

Paper dispositions for these questions are P-1 **PROVED**, P-1′ **PROVED** with the differentiable invariant-form meaning specified above, P-2 **PROVED** on SC-NN, SC-LAT and SC-C3 with centre independence, and P-3 **CONFIRMED** for the fixed-step Noether inference. These real-carrier obstructions do not transfer a vector-space structure to the binary carrier.

## 2. The bond invariant and its conservation law

On a periodic lattice with $N=L^d$ sites take the older and current spins $a_i,b_i\in\{-1,+1\}$. In the symmetric nearest-neighbour multiset, $n_i(b)$ counts minus neighbours, $S_i(b)=2d-2n_i(b)=\sum_{j\sim i}b_j$, and
\[
F(a,b)=(b,w),\qquad w_i=a_i f_i(b),\qquad f_i(b)=1-2[S_i(b)=0].
\]
Inversion gives $(a,b)=(w f(b),b)$ with componentwise multiplication. The swap of slices conjugates $F$ to its inverse. On a lattice with distinct neighbours, the Boolean drive $[n_i=d]$ is nonaffine when $d=2,3$. Its value is zero at the all-zero input and at every one-bit neighbour input, and it is one at inputs of weight $d$. A site-wise relabelling of two symbols is affine, so it cannot turn an affine binary rule into this drive. The rule has the specified centre-free, nearest-neighbour, cubic-symmetric dynamics. That agreement pertains to the dynamics, with physical selection of the model still open.

Define
\[
\rho_i(a,b)=-a_i S_i(b),\qquad E(a,b)=\sum_i\rho_i(a,b)=-\sum_i\sum_{j\sim i}a_i b_j.
\]
The sitewise identity $w_i S_i(b)=a_i S_i(b)$ holds because a flip occurs only at zero field. Exchange $i$ and $j$ in the symmetric multiset sum to obtain $E(b,w)=-\sum_i w_i S_i(b)=E(a,b)$. This proves the equality on every periodic configuration, including repeated neighbours in small tori. In particular, the three-dimensional $L=2$ drive never fires under the multiset convention. The proof applies to the nontrivial larger tori as well. All-minus $a$ and all-plus $b$ give $+2dN$. Both slices all plus give $-2dN$. The total is configuration-dependent at fixed $N$, so constants and coboundaries cannot account for it. [Definition and scope][plan] · [Primary Q2R model, §2][q2r]

The same identity gives a local balance. For each directed edge set $J_{ij}=b_i w_j-w_i b_j$. Then $\rho_i(F(a,b))-\rho_i(a,b)=-\sum_{j\sim i}J_{ij}$, $J_{ij}=-J_{ji}$ and $|J_{ij}|\le2$. The current uses only the two input slices in a finite neighbourhood of the edge. Defining the regional total by bonds with both spatial endpoints in the region, the total on the union of disjoint regions differs from the sum of the regional totals by at most two per crossing unoriented edge, including its multiplicity. Non-interacting copies add exactly. Configuration dependence, local balance and this composition bound do not supply a physical readout or coupling. [T4 criteria][criteria]

### The two bipartite copies and the one-dimensional control

On $\mathbb Z^d$ and even tori each site-time variable belongs to a copy labelled by spatial parity plus time parity. A site at $t+1$ depends on its own value at $t-1$ and on opposite-parity sites at $t$. Both dependencies have its copy label. The energies of the two decoupled copies add to $E$. Written with a fixed spatial parity for the older slice in the autonomous two-slice representation, the component energies are exchanged by $F$ and individually conserved by $F^2$. They are separately constant along their time-tracked copies. This is the plan's frozen bipartite exception. No copy split is used on odd tori.

At $d=1$, $[n_i=1]=n_i\bmod 2$, and $w_i=a_i b_{i-1}b_{i+1}$. The two mover fields $p_i=a_i b_{i-1}$ and $q_i=a_i b_{i+1}$ shift in opposite directions under the step. Thus $E=-\sum_i(p_i+q_i)$ and $\sum_i p_i p_{i+1}$ is another local conserved total. Its independence from the two mover counts and the split copy energies can be seen on an even ring $L\ge 6$ with $b$ all plus. Put the two minuses of $a$ at $(0,1)$ in one state and $(0,3)$ in the other. Counts of each mover and their parity counts agree. Adjacent minus movers give $\sum_i p_i p_{i+1}=L-4$, whereas the separated pair gives $L-8$. This is the linear calibration, including a higher-degree total of the spin slices, and does not enter the two- or three-dimensional uniqueness proof. [Calibration][criteria]

## 3. Thermal counting and the uniqueness attempt

### T4b(i) on occupied shells

Let $B=2dN$ be the number of cross-slice edges and $g(E)$ the number of two-slice states of total $E$. The observation that all of the following shells are occupied fixes an energy interval independently of any simulation. With $b$ all plus and exactly $m$ minuses in $a$, one obtains $E_m=-B+4dm$. There are at least $\binom Nm$ states on this shell. For an upper bound, a shell $E=-B+2M$ has exactly $M$ unsatisfied edges for each of its states. The set of unsatisfied edges fixes all relative signs within each component of the two-layer graph. That graph covers the connected spatial graph with two sheets, so it has at most two components. Hence
\[
g(-B+2M)\le 4\binom BM .
\]
The layer-wide sign flip of $a$ maps $E$ to $-E$ bijectively.

Set $r=\lfloor N/128\rfloor$ and $m_*=\lfloor N/2\rfloor$. For $h(p)=-p\log p-(1-p)\log(1-p)$, the binomial upper bound is $\binom{B}{2dr}\le\exp(B h(r/N))$. Since $h(1/128)\le (7\log2+1)/128<1/16$, for $d=2,3$,
\[
\log g(E_r)=\log g(E_{N-r})\le\log 4+3N/8,\qquad
\log g(E_{m_*})\ge N\log 2-\log(N+1).
\]
The last quantity is strictly higher for sufficiently large tori. The occupied grid from $E_r$ to $E_{N-r}$ has a constant energy spacing and an extensive span. The entropy values at the two ends agree and an interior value is higher. Some finite-difference slopes are therefore positive and some negative on this grid, and the slope cannot be constant on the full set of occupied shells in that interval either. This establishes the counting criterion in T4b(i) on the stated extensive interval. It does not establish equilibration or a dynamically selected shell law. For example, the translated single-minus configurations with $a=b$ are distinct fixed states in the same shell when $d\ge2$ and $L\ge3$. Each current site sees at most one minus neighbour. The respective point laws are stationary. [T4b definitions][criteria] · [Thermodynamic context][takesue]

### T4b(ii) for quadratic totals

**Claim.** On a periodic cubic lattice with $L\ge3$ and $d=2$ or $3$, every real conserved multilinear polynomial of degree at most two in all the variables $a_i,b_i$ is a constant plus a multiple of $E$. A polynomial is read here as a function of the spins, so factors $a_i^2$ and $b_i^2$ reduce to constants. No restriction on the positions of its pairs, on coefficient periodicity, or on coefficient homogeneity is needed.

To prove the claim, write such a total in the unique multilinear basis on the two slices as
\[
Q(a,b)=c+\sum_i (p_i a_i+q_i b_i)
+\sum_{i<k}\bigl(U_{ik}a_i a_k+V_{ik}b_i b_k\bigr)
+\sum_{i,j}C_{ij}a_i b_j .
\]
For fixed $b$, compare the coefficient of $a_i a_k$ in $Q(a,b)=Q(b,a f(b))$. It gives $U_{ik}=V_{ik} f_i(b) f_k(b)$. At all-plus $b$ the product is $+1$. For distinct $i,k$, the neighbour sets differ. In each coordinate the offset multiset of the $2d$ neighbours has a unique most frequent value at zero, since $2d-2>1$ and $0,+1,-1$ are distinct for $L\ge3$. An equal pair of neighbourhoods would make the translation $k-i$ preserve these most frequent values in every coordinate, forcing $i=k$. Now put exactly $d$ minuses in the neighbourhood of $i$, including one outside that of $k$, and let the rest be plus. This gives $f_i=-1$ and $f_k=+1$. Thus $U_{ik}=V_{ik}=0$.

Next compare the coefficient of $a_i$, obtaining
\[
p_i+\sum_j C_{ij}b_j=f_i(b)\left(q_i+\sum_j C_{ji}b_j\right).
\]
At all-plus $b$ and every one-minus $b$ the factor $f_i$ is $+1$ because $d\ge2$. An affine expression vanishing on these assignments vanishes identically. Hence $p_i=q_i$ and $C_{ij}=C_{ji}$. On any balanced assignment in the neighbourhood of $i$, $f_i=-1$, forcing $p_i+\sum_j C_{ij}b_j=0$. Exterior spins can vary freely, so $C_{ij}=0$ for non-neighbours, including $i$. Reversing all balanced neighbour signs gives $p_i=0$. Interchanging the signs on any two chosen neighbours, keeping the total balance fixed, gives equality of their coefficients. Such an assignment exists because the other $2d-2$ neighbour spins can be split equally. Thus every coefficient on edges leaving $i$ is the same number. Symmetry $C_{ij}=C_{ji}$ and connectivity make this number constant through the graph. This proves the formula for $Q$.

This controls every range within degree at most two, at the level of conserved totals. The proof is about the autonomous step $F$. It allows general site-dependent coefficients on each torus and is compatible with the exchange of the fixed-parity component energies. It does not classify higher-degree local densities. The full T4b(ii) question quantifies over all finite-range densities and remains open.

### T4d and T4f

T4d stays NOT-EVALUATED for the fixed binary member under the reviewed correspondence rule. No slowly varying small-amplitude two-slice field or real tangent dynamics is supplied by its two-valued site alphabet.

For the number-type test, take two $a=b$ states on $L\ge4$ with two minus sites. Place the minuses at adjacent sites in one case and at non-neighbours in the other. The counts of every on-site spin pair, including the separate slice magnetizations, are the same. The separated pair has two more disagreeing spatial bonds, and $E$ is higher by $8$ because the equal-slice bond total counts both orientations. Thus the invariant cannot be an affine combination of site count and additive on-site counts. The quadratic theorem also rules out any distinct nonconstant quadratic conserved total as an independent candidate for a charge on these tori. This separates $E$ from the prescribed on-site number/mass control. An independently identified physical momentum or other off-site charge for this interface is still missing. The identity between $E$ and a count of unlike cross-slice bonds represents the same invariant and gives no physical particle interpretation. [Number-type control and scope][plan]

## 4. Phase selection and the null-mode boundary

The finite Q2R phase carrier has the discrete topology on a torus. A continuous action of a connected circle has constant orbit maps into it. For the native infinite spin carrier with its product topology, each coordinate projection of such an orbit map into the discrete alphabet is also constant. These facts rule out a nontrivial native continuous phase action with those topologies. A continuous observer description could carry a different action if supplied by the accessible interface. T5/T6 remain NOT-EVALUATED under the reviewed finite-alphabet plan. The Q4a real-linear and taming premises do not apply to this binary carrier. A formal complex permutation representation of its state transition does not select a physical complex structure. Any demand for an observable phase needs independently sourced preparations, clock, operations and records. [Phase criteria][phase] · [Operational objective][owner]

The conditional real linear carrier already has a tamed commuting $J_F$ on its elliptic sector by the cited Theorem 1, using the specified real lift, linear dynamics and $\omega$. This supplies a structure relative to those data. The cited even-multiplicity comparison preserves the same dynamics and positive-energy relation in a quaternionic representation. A physical selection over equivalent-access representations needs an additional discriminator with sourced observables. The present invariant yields no such discriminator. Interacting dynamics may also change the chosen tangent description, as in Counterexample 10 and H-PF-int. [Carrier theorem][carrier] · [Representation comparison][represent] · [Interacting scope][interact]

At the linear normalization $\alpha=1/d$ on the torus, the constant mode and the staggered mode when $L$ is even are parabolic. A commuting $J$ preserves the isotropic eigenline sector there and cannot tame it. In the cited $b=0$ stationary finite-second-moment comparison, stationarity removes drift directions and still permits the constant and time-alternating staggered static labels. Unit C finds shift invisibility contradicted at the specified substratum registers. Its transfer to the SM observer is conditional on the register transfer, and physical invisibility remains unsourced within the searched scope. A quotient by those labels requires H-ZM and suitable access. Centring within fixed label sectors yields the conditional F-slice alternative while retaining the labels. The justification and consumers of that alternative remain as stated in unit C. Q2R conservation does not supply either interface. [Parabolic and reduction results][null] · [Sourcing comparison][sourcing]

## 5. Evidence disposition and independent review

| Item | Paper disposition |
| --- | --- |
| Q2R invariant | Exact real, finite-range additive total on the full periodic state space. The drive is nonlinear on the stated nontrivial $d=2,3$ carriers. The hand witness shows the fixed broken rule violates the same identity. |
| Identification as physical energy | Configuration dependence, local balance, additivity and the stated entropy-slope counting criterion have direct proofs. The all-degree uniqueness test, the operational source and relevant physical charge interpretation remain open. T4d is unevaluated. |
| Complex structure | Native discrete state topology gives no nontrivial continuous circle action. Physical phase readout and continuous observer type remain unsourced. Linear and null-mode comparisons retain their stated conditions. |
| Reviewed plan headlines | Generated Q2R labels and headlines are withheld because the sampled K-Q2R component C1(a) is NOT RUN. The hand proofs stand at their precise scopes. H-CIRC, XY-OR, Q4d and C1–C4 are deferred. |

The bond invariant is known for the chosen model and does not by itself meet the plan's productivity test. The extended constant-form argument decides a scoped structural P-1′ question, and the T4b(ii) analysis establishes an exact quadratic restriction. Any claim of novelty beyond the cited record and any full uniqueness classification remain open. The results bear on the programme by separating a conserved microscopic total from an observable energy or phase. They give no selected probability law and no revision to the working assumptions of the other lanes. [Decision rules][decision]

For independent non-author review, check the exact owner and control pins, the two derivative-block constraints and taming argument, the sign of each flipped site's contribution in the broken-rule witness, and the current/cut normalization. Check the parity split against the time-indexed copy labels, the two-layer graph shell bound and the three cases in the degree-two coefficient matching. Check that all-range uniqueness, physical momentum and the null-mode interface stay open, and that no sampled K-Q2R outcome is attributed to the hand work.

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[plan]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-PLAN.md#L57-L160
[audit]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-AUDIT.md#L189-L243
[review]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-REVIEW.md#L176-L231
[controls]: https://github.com/amaybaum/incompleteness/blob/b54b3a1528a8b79c79ffcf68b7ad2feba3b1908b/verification/programmes/substratum/nl-energy-1049-20261201/NE-PAPER-CONTROLS.md#L1-L24
[structural]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-PLAN.md#L180-L194
[mw]: https://www.cds.caltech.edu/~marsden/bib/2001/09-MaWe2001/MaWe2001.pdf#page=120
[q2r]: https://arxiv.org/abs/1903.11761
[criteria]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/gravity/energy-inv-873-20261130/PLAN.md#L69-L78
[takesue]: https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.2499
[phase]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-PLAN.md#L100-L133
[carrier]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L81-L129
[represent]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L299-L309
[interact]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L447-L507
[null]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L256-L309
[sourcing]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/substratum/hzm-energy-sourcing-20261126/REPORT-r3.md#L424-L491
[decision]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-PLAN.md#L259-L309
