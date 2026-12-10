# Retained qubit instruments with compatible effects and a matched classical parent

At the fixed gain $\eta=1/2$, the two first-sign effects admit a joint POVM and the two instruments have the same nonselective channel. The complete retained-record test excludes a common quantum instrument on the calibrated qubit sector. The stipulated classical carrier admits one parent that reproduces both separate complete-record laws and both controls. The quantum exclusion therefore depends on the calibrated qubit description. The separate records alone admit the stated classical explanation. [Accepted plan](INCOMPATIBILITY-BENCHMARK-NEXT-PLAN.md) · [Independent plan review](INCOMPATIBILITY-BENCHMARK-NEXT-PLAN-REVIEW.md)

This is a paper derivation under the §A.51 authorization for the accepted plan at SHA-256 `b7684fe4c6330c0a98865972a7c96fb65ae99127092d00c7cb348b6641f128be`. It uses one gain, six axial preparations, three late settings and one classical carrier model, within the 75-minute paper cap. Independent result review is pending.

## Complete record and controls

Write the axial preparation as $\rho=(I+\sum_T r_T T)/2$, where $r_T=\sigma\mathbf 1_{T=S}$ for preparation label $(S,\sigma)$. The source supplies one law per label, with fixed declared readiness, clock and prior record across arms. The label reaches the analyst after the read. The first arm is chosen after loading. The independent late setting $T$ is chosen after the first pointers and the outgoing carrier are committed. It addresses the same analyzer in each arm, with the carrier as its only preparation-dependent input. Both pointers of a parent are readable at the end, jointly with the late result. A parent marginal sums the other pointer and its status.

The laws below are for all attempted records conditional on the settings and preparation. On the stipulated ideal records, the cuts, setting fields, readiness and resource flags have their prescribed values. Inactive slots bear the prescribed blank flag. Every active sign slot succeeds. Lost records, refusal, unreadiness, delivery failure, missed reads, stops and escape from the calibrated qubit sector have zero ideal mass. The two-trit code has a ninth, unused value, which can carry a failure flag with zero ideal mass. Local scratch and tape stay at the first interaction. The declared readout has no additional exported side field. A physical comparison must record any such field it makes accessible. [Record and timing conventions](INCOMPATIBILITY-BENCHMARK-NEXT-PLAN.md#one-finite-interface)

Set $\kappa=\sqrt{1-\eta^2}=\sqrt3/2$, $p=(1+\kappa)/2$, $q=(1-\kappa)/2$, and $h_X=h_Z=\kappa$, $h_Y=\kappa^2$. Put $F_{R,a}=\sqrt{(I+a\eta R)/2}=(\sqrt p\, I+a\sqrt q\,R)/\sqrt2$ for $R=X,Z$. Indeed $p+q=1$ and $2\sqrt{pq}=\eta$. Summing the preceding operation $F_{R,a}\rho F_{R,a}$ over $a$ gives $D_R(\rho)=p\rho+qR\rho R$. In each first arm the opposite dephasing gives the same aggregate channel $\Phi=D_XD_Z=D_ZD_X$. Its Bloch multipliers are $h_T$.

For the operation $\mathcal I_{R,a}(\rho)=D_{R'}(F_{R,a}\rho F_{R,a})$, the unnormalized trace and Pauli moments are

$$
\operatorname{tr}\mathcal I_{R,a}(\rho)
=\frac{1+a\eta r_R}{2},\qquad
\operatorname{tr}\big[T\mathcal I_{R,a}(\rho)\big]
=\frac{h_T}{2}\big(r_T+a\eta\mathbf 1_{T=R}\big).
$$

For the trace, $F_{R,a}^2=(I+a\eta R)/2$. For the moments, conjugation by $F_{R,a}$ sends $R$ to $(R+a\eta I)/2$ and each orthogonal Pauli to $\kappa T/2$. The opposite dephasing multiplies the $R$ and $Y$ moments by $\kappa$ and leaves the $R'$ moment unchanged. The late projection $(I+yT)/2$ then gives

$$
P_R(a,y\mid\rho,T)=\frac{1+a\eta r_R+yh_T r_T+ay\eta h_T\mathbf 1_{T=R}}4.
$$

The sham's late law is $(1+yr_T)/2$. The blind control has the same resource debit and late law $(1+yh_T r_T)/2$. The change of late mean from sham to blind is $(h_T-1)r_T$. Relative to the blind late mean, the conditioned shift at fixed first sign is

$$
\mathbb E[y\mid a,\rho,T,R]-h_T r_T
=\frac{a\eta h_T(\mathbf 1_{T=R}-r_Rr_T)}{1+a\eta r_R}.
$$

This last difference includes selection by the first sign. It compares conditioned records against the same nonselective output channel. The first-only control is also positive. The four operators

$$
G_{a,b}=\tfrac14(I+\eta(a Z+b X))
$$

are positive since $\eta\sqrt2<1$. They sum to $I$ and have the prescribed $Z$ and $X$ effects as marginals. These controls establish compatible first effects and equal aggregate disturbance at the chosen gain. [Earlier gain and sham comparisons](../OI-SCALE-1-INCOMPATIBILITY-RESULT.md)

## Quantum exclusion by Choi support

The six input projectors span the Hermitian two-by-two matrices, since their sums and differences give $I,X,Y,Z$. For each fixed input and retained sign, the two late outcomes for each analyzer determine the sign probability and the three Pauli moments of the subnormalized outgoing operator. Matching the laws thus identifies the two marginal instruments as linear maps on the calibrated sector. Active failures have zero probability for every preparation and setting. Positivity makes their effects zero on the sector, since the two eigenpreparations of any one axis sum to $I$. The same argument applied to the escape outcome eliminates its output block. Positivity then eliminates coherences to the escaped sector. Coarse-grain any unobserved local ancilla or suboutcome into a CP map for each retained sign pair. These maps must have the tomographically fixed instruments as marginals. In particular their sum must be $\Phi$.

Let $p_0=p$, $p_1=q$, and use the four Kraus operators

$$
K_{ij}=\sqrt{p_i p_j}\, X^i Z^j,\qquad i,j\in\{0,1\}.
$$

They are linearly independent since $p,q>0$ and the four Pauli products form a matrix basis. Let $B$ have columns $|K_{ij}\rangle\!\rangle$ in the order indexed by $|i\rangle\otimes|j\rangle$. Congruence by $B^{-1}$ sends the Choi operator of $\Phi$ to $I$ and preserves positivity. The $Z$-arm outcome-$a$ Kraus operators are

$$
\sqrt{p_i}\,X^i F_{Z,a}
= (K_{i0}+aK_{i1})/\sqrt2,
$$

so its transformed Choi operator is $P_a=(I+a\mathsf P)/2$ with $\mathsf P=I\otimes\sigma_x$. The $X$-arm outcome-$b$ Kraus operators are

$$
\sqrt{p_j}\,Z^j F_{X,b}
=(K_{0j}+b(-1)^jK_{1j})/\sqrt2.
$$

Here $Z^jX=(-1)^j XZ^j$. Its transformed Choi operator is $Q_b=(I+b\mathsf Q)/2$ with $\mathsf Q=\sigma_x\otimes\sigma_z$. The Pauli matrices $\sigma_x,\sigma_z$ in these two expressions act on Kraus indices. The two transformed effects are projections and $\mathsf P\mathsf Q=-\mathsf Q\mathsf P$.

A joint transformed Choi operator $H_{ab}\geq0$ would obey $H_{ab}\leq P_a$ and $H_{ab}\leq Q_b$ by its two marginal sums. A positive operator dominated by a projection vanishes on the projection's kernel, so its range is in the projection's range. A common vector in the two ranges would have eigenvalues $a,b$ for $\mathsf P,\mathsf Q$. Anticommutation forces $abv=-abv$ and hence $v=0$. Thus every $H_{ab}$ vanishes, contradicting $\sum_{a,b}H_{ab}=I$. This excludes a quantum parent with one outgoing carrier under the declared analysis, sign and failure requirements. [Quantum comparison](INCOMPATIBILITY-BENCHMARK-NEXT-PLAN.md#fixed-quantum-comparison)

Each separate quantum arm fits the scratch budget using one local binary ancilla in the isometry $\sum_a F_{R,a}\otimes|a\rangle$ and one to implement $D_{R'}$ by a controlled Pauli with weights $p,q$. Read the first ancilla into the active pointer and discard the other ancilla locally. The blind control uses one local binary ancilla for each dephasing and a blank first pointer. The sham transfers the carrier unchanged with blank pointer. All reserve the same declared first-cut slots, schedule and resource debit. The outgoing carrier is one qubit, and the late choice makes one calibrated binary read.

## Classical parent and complete-record match

Use one two-trit carrier code for $w=(w_X,w_Y,w_Z)\in\{-1,+1\}^3$. For label $(S,\sigma)$ fix $w_S=\sigma$ and supply the other two signs independently and fairly at the source. Conditional on each preparation, $\mathbb E[w_T]=r_T$ and $\mathbb E[w_Rw_T]=\mathbf 1_{R=T}$. The latter identity holds since distinct coordinates include at least one independent fair sign. The same stipulated source law feeds every classical arm.

At the first cut, take five independent binary tape values $e_Z,e_X,f_X,f_Y,f_Z$ independent of the load. Their means are $\eta,\eta,h_X,h_Y,h_Z$, respectively. The parent writes $a=w_Ze_Z$ and $b=w_Xe_X$ into the two retained slots and commits one replacement code for $w'_T=w_T f_T$ for all three coordinates. The single arms write only their own sign and use the same transition. The late analyzer receives that one carrier and reads $y=w'_T$ for the independently selected setting. For a single arm with active sign $a_R$,

$$
\mathbb E[a_R]=\eta r_R,\qquad
\mathbb E[y]=h_T r_T,\qquad
\mathbb E[a_Ry]=\eta h_T\mathbf 1_{R=T}.
$$

The joint binary law determined by these moments is exactly $P_R$. The classical blind control writes the blank pointer and uses the same transition, and the sham writes the blank pointer and transfers $w$ unchanged. Their late laws agree with the two quantum controls. The separate fits retain the same predetermined flags and zero ideal failure masses.

The full parent law can also be written explicitly as

$$
\begin{aligned}
P_{ZX}(a,b,y\mid S,\sigma,T)=\tfrac18\big[&
1+a\eta r_Z+b\eta r_X+yh_T r_T\\
&+ay\eta h_T\mathbf 1_{T=Z}+by\eta h_T\mathbf 1_{T=X}\\
&+aby\eta^2h_T\big(r_Z\mathbf 1_{T=X}+r_X\mathbf 1_{T=Z}\big)\big].
\end{aligned}
$$

There is no $ab$ term since $\mathbb E[w_Zw_X]=0$. The three-sign term uses $w_Zw_Xw_T=w_Z$ for $T=X$ and $w_Zw_Xw_T=w_X$ for $T=Z$. For $T=Y$ all three signs occur and the expectation is zero. Positivity and normalization follow from the explicit carrier and tape construction. Marginalizing one pointer and its status gives the corresponding stipulated single-arm law for each $T$. The parent supplies both signs together before any request for a marginal.

The first-cut operation reads one incoming two-trit code and five local tape values and writes one replacement code and two pointer signs for the parent. A single arm uses one sign multiplier and the three carrier flips. The blind uses the three flips, and the sham uses no tape value. They reserve the same five slots and first-cut schedule. No tape or temporary register travels forward. A fixed update of the code and pointer slots implements the indicated finite map with those inputs. The late decoder has one addressed two-trit code and writes only the chosen sign. This comparison matches the declared addresses, timing and record slots and grants eight distinguishable carrier labels on the classical side. The one-binary-route bound requires a different full-input restriction. The earlier two-contact witness makes two classical signs separately readable through independent contacts. A single encoded carrier here requires a physical operation that reads both coordinates and writes both retained pointers while committing the replacement carrier. Merely identifying two mathematical functions of the code does not supply that operation. [Classical comparison](INCOMPATIBILITY-BENCHMARK-NEXT-PLAN.md#matched-classical-comparison) · [Prior route and contact controls](../OI-SCALE-1-INCOMPATIBILITY-RESULT.md#matched-classical-controls)

## Native scope and verdict

The shared 32-site $\mathbb F_3$ carrier provides arranged current-slot readiness at both contacts and retained raw residue values at the later cuts. The first unsupported link is a common native joint loading law across independently selectable arms, conditional on declared setting, prior record and readiness. Under the plan the physical assessment stops there. A later physical comparison needs sourced arm selection, a common complete readiness and record interface, independently calibrated late settings and an actual same-attempt joint read. The communication and memory accounting must then cover every usable route, including side fields and missed or failed readings. [Shared-ring physical stop](COMMON-F3-INTERFACE-NEXT-RESULT.md#physical-scope-and-stop) · [Integrated observer criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907)

The exact incompatibility concerns the externally calibrated qubit instruments, including the common output sector and full failure-inclusive records. The specified classical carrier and tape reproduce both sets of separate records from one parent. The result supplies a benchmark for a native reconstruction and leaves the physical measurement premise open. **Physical measurement sourcing remains NOT PASSED.**
