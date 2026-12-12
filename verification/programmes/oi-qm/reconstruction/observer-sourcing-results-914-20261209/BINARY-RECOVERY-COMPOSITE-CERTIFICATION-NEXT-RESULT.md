# Stage-specific bounds and composite tests for retained-report recovery

**Paper result under #914 and #1723.** Relaxing complete positivity at either stage increases both sharp qubit recovery gains in the declared binary-report interface. One device-calibrated Bell frame at each relevant stage suffices to impose the inequalities that give the original $2/9$ and $1/9$ ceilings. The fixed 24-frame signed-axis menu permits gains of $3/8$ and $1/4$ in the corresponding tests. These statements use the externally specified qubit calibration. [Accepted plan](BINARY-RECOVERY-COMPOSITE-CERTIFICATION-NEXT-PLAN.md#which-composite-tests-enforce-the-retained-report-recovery-bounds) · [Independent plan review](BINARY-RECOVERY-COMPOSITE-CERTIFICATION-NEXT-PLAN-REVIEW.md#independent-plan-review-of-composite-tests-for-retained-report-recovery)

**Execution scope.** The owner approved paper execution of plan SHA-256 `a8a5b8cbd5f05107d26a36b15a6b52a5054ef65dd07c5e46db1e12e8c3bc2f16` on 2026-12-09 with a 90-minute cap and one independent result review. The proof reuses the reviewed CPTP inequalities and the fixed preparation, erasure, report and correction resources. [Prior recovery result](RETAINED-REPORT-RECOVERY-NEXT-RESULT.md#exact-qubit-upper-bounds)

## Sharp gains when one stage is only required to be positive

Write $C_\pm(x)=\pm(Tx+t)$ and $B_\pm(x)=S_\pm x+b_\pm$ for the normalized encoder and correction maps. Erasure follows from the opposed encoder maps and the two fixed probabilities $1/2$. For a positive trace-preserving (PTP) qubit map $x\mapsto Mx+m$, the output belongs to the Bloch ball on each input $\pm x$ with $\|x\|=1$. Hence $2\|Mx\|\le \|Mx+m\|+\|-Mx+m\|\le 2$ and $\|M\|_{\mathrm{op}}\le1$ even with a translation. Let $\|M\|_*$ denote the sum of the singular values.

For nonzero gain $\lambda$ the aggregate equation and the branch-consistent equations imply, respectively,

$$ S_+ - S_- = 2\lambda T^{-1},\qquad S_+ = -S_- = \lambda T^{-1}. $$

Local positivity of the encoders gives $\|T^{-1}\|_{\mathrm{op}}\ge1$ and $\|T^{-1}\|_*\ge3$ because each singular value of $T$ is at most one. With completely positive trace-preserving (CPTP) encoders the reviewed opposed-block estimate gives $\|T\|_*\le1$. The smallest singular value is at most $1/3$ and the arithmetic and harmonic mean inequality gives $\|T^{-1}\|_*\ge9$. Thus $\|T^{-1}\|_{\mathrm{op}}\ge3$ in that case.

For PTP corrections the aggregate equation uses $\|S_+-S_-\|_{\mathrm{op}}\le2$ and the branch-consistent equations use $\|S_+\|_{\mathrm{op}}\le1$. For CPTP corrections the corresponding reviewed bounds are $\|S_+-S_-\|_*\le4$ and $\|S_+\|_*\le1$ when the blocks are opposed. Division by the inverse-norm bounds gives every entry below. Zero gain is included in each bound. [Reviewed norm estimates](RETAINED-REPORT-RECOVERY-NEXT-RESULT.md#exact-qubit-upper-bounds)

| Encoder requirement | Correction requirement | Maximum aggregate gain | Maximum branch-consistent gain |
| --- | --- | ---: | ---: |
| CPTP | CPTP | $2/9$ | $1/9$ |
| CPTP | PTP | $1/3$ | $1/3$ |
| PTP | CPTP | $2/3$ | $1/3$ |
| PTP | PTP | $1$ | $1$ |

Attain the entries with $C_\pm=D_{\pm a}$, where $a=1/3$ in the CPTP case and $a=1$ for the local positive comparison. For CPTP corrections use $(D_1,D_{-1/3})$ in the aggregate test and $(D_{1/3},D_{-1/3})$ in the branch-consistent test. Their returned branch gains are $(a,a/3)$ and $(a/3,a/3)$ respectively. For PTP corrections use $(D_1,D_{-1})$, giving $(a,a)$ and attaining both targets. The reviewed depolarizing weights certify the stated CPTP maps, and $D_{-1}$ preserves the local Bloch ball. All attaining maps have zero translation, so the targets hold on the full affine family. The gains quantify restoration of the returned carrier. [Reviewed attaining channels](RETAINED-REPORT-RECOVERY-NEXT-RESULT.md#attainment-and-complete-channels)

## A calibrated reference test for each required inequality

Use the normalized maximally entangled state $\Phi$ of the tested qubit and its isolated spectator. Write $\sigma_i$ for the Pauli matrices and use $\Phi=(I\otimes I+\sum_j\sigma_j\otimes\sigma_j^{\mathsf T})/4$. For a branch map with block $M$ and offset $m$, the extension to this input has Pauli expansion

$$ J(M,m)=\tfrac14\left(I\otimes I+\sum_i m_i\sigma_i\otimes I+\sum_{ij}M_{ij}\sigma_i\otimes\sigma_j^{\mathsf T}\right). $$

For $Q\in SO(3)$ the rotated Bell projector is the expansion with block $Q$ and zero offset. Pauli trace orthogonality gives its conditional probability

$$ p_Q(M)=\tfrac14(1+\operatorname{tr}(Q^\top M)). $$

Both marginals of the Bell projector are maximally mixed, so the output translation contributes zero to the tested probability. The four projectors in a frame have orientation matrices $QK_\alpha$, with $K_\alpha$ the identity and the three diagonal rotations by $\pi$. They form an orthogonal projective measurement, and $\sum_\alpha K_\alpha=0$ gives total conditional weight one. The encoding record includes the retained value with joint probabilities $p_{QK_\alpha}(\pm T)/2$. Correction tests exercise both fixed correction maps on separately supplied copies of the reference input and record which selector was exercised.

For each real $3\times3$ matrix $A=U\Sigma V^\top$ take $Q=UV^\top$ when that matrix is proper and $Q=-UV^\top$ otherwise. In dimension three the latter choice is proper and $|\operatorname{tr}(Q^\top A)|=\|A\|_*$. For any other orthogonal $Q$, expansion in the singular-vector bases gives absolute trace at most $\sum_i\Sigma_{ii}$, since the corresponding orthogonal matrix has diagonal entries in $[-1,1]$. Select each frame from independent block calibration and fix it before the reference trials. The selection can depend on the device being certified. In each row the same frame is tested on both named branches.

| Stage or condition | Matrix $A$ used to choose $Q$ | Required branch outcome constraints in that frame | Consequence |
| --- | --- | --- | --- |
| Encoding | $T$ | $p_Q(T),p_Q(-T)\ge0$ | $\|T\|_*\le1$ |
| Aggregate correction | $S_+-S_-$ | $p_Q(S_+),p_Q(S_-)\in[0,1]$ | $\|S_+-S_-\|_*\le4$ |
| Branch-consistent correction at positive gain | $S_+$ | $p_Q(S_+),p_Q(-S_+)\ge0$ | $\|S_+\|_*\le1$ |

The opposed pairs give a probability of $(1-|\operatorname{tr}(Q^\top A)|)/4$ in one branch. The correction difference gives $4|p_Q(S_+)-p_Q(S_-)|$. At zero gain the ceiling holds directly. These are the outcome bounds the proof uses. With a known trace sign the opposed test uses the lower bound in the smaller-probability branch, and the difference test uses the upper bound in the larger-probability branch and the lower bound in the other. Retain both branches, all Bell outcomes and all attempt records. Marginalizing over the encoding report fixes the tested Bell probability at $1/4$ and removes the opposed-block constraint. With the selected constraints in force, the inverse-norm argument gives $2/9$ and $1/9$ and the earlier CPTP witnesses still attain them.

This certificate leaves other composite tests open. For example, with $0<a\le2/3$ the local positive encoders $C_\pm(x)=\pm(x/3+a e_z)$ have the Bell-frame probabilities of $D_{\pm1/3}$ in every orientation. For the minus branch $J=(I-\Phi)/3-(a/4)\sigma_z\otimes I$ has zero expectation on the Bell vector of $\Phi$ and sends that vector to a nonzero vector. A positive matrix with zero expectation on a vector annihilates it. Thus this branch fails complete positivity even though those Bell laws pass. The test establishes sufficiency of selected calibration inequalities for the ceilings. Universal minimality over possible reference tests and validity for arbitrary correlated inputs are separate questions.

## Fixed signed-axis menu

Put $$ R=\tfrac13\begin{pmatrix}2&-1&2\\2&2&-1\\-1&2&2\end{pmatrix}. $$ Its rows are orthonormal and the cross product of the first two is the third, so $R$ is a proper rotation. Use unital encoder blocks $\pm R/2$. Use corrections $(R^\top,-R^\top/2)$ for aggregate recovery and $(R^\top/2,-R^\top/2)$ for branch-consistent recovery. These blocks map the Bloch ball into itself. Their live products are $(I/2,I/4)$ in the aggregate construction and $(I/4,I/4)$ in the branch-consistent construction. Thus the respective gains $3/8$ and $1/4$ exceed both original ceilings.

For any signed permutation $P$, the overlap $|\operatorname{tr}(P^\top M)|$ is at most one when $M$ is $\pm R/2$ or $\pm R^\top/2$. The trace sums three entries of magnitude at most $1/3$. For the remaining correction $R^\top$, $P^\top R^\top$ is a proper rotation when $P$ is proper, with trace between $-1$ and $3$. All four outcomes in every specified frame obey the same bounds because $PK_\alpha$ is a proper signed permutation. They are nonnegative and sum to one in each branch. This is an insufficiency witness for exactly the fixed 24-frame, one-stage reference menu and the local recovery histories. Extra correlated inputs and composed reference tests impose separate conditions.

## Retained histories and physical admission

For each example the live, blocked and independent-correction arms have local returned maps $B_r C_r$, $C_r$ and $B_k C_r$ respectively, where $k$ is the charged fair selector independent of the report. The conditional law for a signed late read along $n$ on a returned Bloch vector $v$ is $(1+y\,n\cdot v)/2$ for $y=\pm1$. All maps in these local histories preserve the ball. Keep the raw $r$, $k$ when used, late setting, outcome and declared timing, readiness and failure fields. Failures have zero assigned probability in the ideal mathematical examples. The independent selector also makes the ideal unflagged output independent of the input, as does the blocked arm. Raw joint records can still retain input information, as in the previously reviewed decoding comparison. The restoration tests score the physical output map before any late setting or decoder. The existing equal-prefix criterion applies only when the complete accessible prefixes agree on the compared inputs. [Reviewed history controls](RETAINED-REPORT-RECOVERY-NEXT-RESULT.md#retained-histories-and-source-blind-decoding) · [Main §2.3](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Main.md#23-p-indivisibility)

Embedded observation motivates testing a local change in the presence of a correlated system. Here the first unsourced composite input is a physical common reference preparation with an isolated, identified spectator and the stipulated correlation calibration. The same encoding or correction operation must act on the tested factor in each reference branch, with the selector, any ancillary input and any failures recorded. The joint effect, physical selection of the frame from independent calibration, and relevant retention and readout are further sourcing obligations. The reference preparation and frame are counted resources of the dedicated tests and do not provide inputs to the live writer. The conditional K2 cone characterization and Bell-set approximation delimit what their own assumed gates and calibrations would give. Native reference preparation, factor-wise action and accessible Bell outcomes require independent evidence. [K2 result](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/verification/programmes/oi-qm/reconstruction/two-operation-k2-868-20261209/RESULT.md#two-finite-order-operations-select-the-closed-k2-pair-cone) · [Bell calibration result](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/RESULT.md#finite-calibration-bounds-the-distance-of-complete-bell-laws-to-quantum-behavior)

The native ring has separate first stops at the common donor launch and at the production of both timed pulse slices from a physically acquired report. Its arranged west residue spans three values, so admission to the binary benchmark requires a physically retained calibrated binary report and an audit of every additional control-carrier, raw residue, phase, timing or source-dependent route available to the writer. A two-valued output label alone leaves that budget open. The classical simplex and affine-square gains retain their original operation-space assumptions. **Physical measurement sourcing remains NOT PASSED.** [Loading decision](NATIVE-COMMON-LOADING-NEXT-RESULT.md#physical-sourcing-decision) · [Native writer ledger](EDITORIAL-AND-SOURCING-HANDOFF.md#native-launch-and-writer-resource-ledger)
