# When do individual measurement tests certify a whole history?

**A + D + E · #2088, #2003, #1995, #1216 · paper proofs.** Goal link to #1973 M2–M5. This is a finite causal quantum process with arbitrary private memory, the same in calibration and use, initialized independently of the tester. Only the specified input and output wires and an ordinary classical answer at each slot cross the boundary. All questions below concern equality of observable processes for arbitrary quantum testers. Nothing here derives the quantum process model from OI.

## 1. Exact answer

Fix a sequence of target instruments, one per slot. A channel has one label. Treat labels as dephased in a specified basis, including in correlations. In one run feed independent halves of normalized maximally entangled pairs to all slots and retain **everything** returned and every other half. Use the state $\Omega$ of this experiment, including labels. Its prefix states obey

$$
 \operatorname{tr}_{B_i,b_i}\Omega_{1:i}
 =\Omega_{1:i-1}\otimes I_{R_i}/d_i
$$

by causality, with input dimension $d_i$, reference $R_i$, output $B_i$ and label $b_i$. Let $J_i$ be the trace-one Choi state of target $i$ including its label. Product $\Omega=\bigotimes_i J_i$ is equivalent to agreement with independent targets under every adaptive tester by [the Bell contraction](HISTORIES.md). The **marginals** below come from this single experiment. Resetting the process between individual slots changes the question.

* **Support test.** Project each returned pair and its label onto the support of $J_i$. Probability one of passing all these tests certifies the product for all processes **iff every target is extreme** in the convex set of instruments on its wires and labels.
* **Full marginal test.** Suppose each reduced state is known to equal $J_i$. This certifies the product for all processes **iff there is no pair** $i<j$ for which $J_i$ is mixed and instrument $j$ is nonextreme. A nonextreme first gate is therefore permitted if every subsequent target is extreme.

These are uniqueness claims, with exact probabilities. A single successful trial never determines an unknown probability with certainty.

### Why support and full marginal tests differ

In the real space of Hermitian, label-block-diagonal matrices supported in $J_i$, tracing over output and label is injective exactly at extreme instruments. A kernel element allows small opposite perturbations of $J_i$ since it is positive definite on its support. Conversely a convex splitting has both positive terms on the same support and their difference is in the kernel. This is the usual supported-perturbation criterion. The affine constraint uses $I/d_i$, including all labels.

Passing the support test with certainty puts the entire joint state on that support at slot $i$, by positivity. At the last slot compare $\Omega$ with $\Omega_{1:n-1}\otimes J_n$. Trace over its output and label. The difference there vanishes by causality. Expanding on a Hermitian basis of the earlier factors and using injectivity on every coefficient proves equality before that trace. Peel off the last slot and repeat. Conversely at any nonextreme slot replace its target by a distinct member of a proper splitting. All supports still pass and joint tomography detects a difference.

For the full marginal test, all slots strictly before the first mixed marginal factor off by purity. Every later slot after that first mixed one must be extreme under the stated condition, so use the same argument from the end. The remaining marginal is given.

For necessity, split the earlier mixed $J_i=A+B$ into two nonzero positive, nonproportional parts respecting labels, e.g. separate one spectral term. Their traces are $q,1-q$. These are implementable **subinstruments** by Choi factorization. Keep which part occurred in private memory. At the later nonextreme slot choose two distinct instruments $C,D$ with $qC+(1-q)D=J_j$, possible by taking short, possibly unequal displacements along a two-sided perturbation. Use $C$ on the first flag, $D$ on the second. Leave all other slots alone. Both marginals agree in the Bell experiment but

$$
 A\otimes C+B\otimes D-J_i\otimes J_j=(A-qJ_i)\otimes(C-D)\ne0.
$$

The private flag can depend on the earlier input. No prearranged classical mixture of two whole trace-preserving protocols was required. Order matters. Measuring Z then letting the result select a later replacement bit passes the two marginal tests for ideal Z followed by a fair replacement. A fair replacement followed by ideal Z is rigid given those marginals.

For Lüders measurement the labeled Choi support has one line per outcome, spanned by $\operatorname{vec}P_b$ in that label. The partial traces are proportional to $P_b^T$, which are independent. So **support tests alone suffice**, even for degenerate questions. More generally, with one nonzero Kraus operator per nonempty label, extremality is precisely linear independence of the nonzero effects. A coin choosing two identical channels with different labels fails this test. Neither repeatability nor purity of each individual branch alone suffices.

## 2. Stability of a history of Lüders measurements

Take square wires of dimensions $d_i\ge2$, nonzero sector projections $P_{i,b}$ summing to identity, ranks $r_{i,b}$. Given label $b$ in calibration, test the corresponding output and reference against $\operatorname{vec}P_{i,b}/\sqrt{r_{i,b}}$. Write $p_i$ for the chance the first $i$ pass, $p_0=1$, $F=p_n$, $\epsilon=1-F$. Histories $h$ of length $k$ have *ideal calibration* weights $w_h=\prod_{i\le k}r_{i,h_i}/d_i$, with minimum $w_k$ at length $k$ and $w_0=1$. Let

$$
 A=\sum_{i=1}^n\sqrt{d_i(p_{i-1}-p_i)/w_{i-1}},\qquad
 L=\sum_{i=1}^n d_i/w_{i-1}.
$$

For maximum final trace distance $D_*$ over adaptive testers,

$$
 D_*\le\min(1,A+\epsilon/(2w_n))\le
 \min(1,\sqrt{L\epsilon}+L\epsilon/2).
$$

### Propagating the calibration residuals

Purify the process with isometries $V_i$ and keep an inaccessible orthogonal copy of each classical label. Condition the following **amplitudes** on the ordered label history, omitting the copy index. Start with a unit memory ket $m_\varnothing$. For each prefix $h$ define

$$
 m_{hb}=\frac1{r_{i,b}}\sum_{j\in b}
 (\langle j|\otimes I)V_{i,b}(|j\rangle\otimes m_h)
$$

using an orthonormal basis adapted to the sectors and its complex conjugate on the reference. Here $V_{i,b}$ is the output block at label $b$. The true successful calibration memory amplitude is $\sqrt{w_{hb}}m_{hb}$ by Bell contraction. Thus $p_k=\sum_{|h|=k}w_h\|m_h\|^2$. The norms are nonincreasing down each path by contraction and triangle inequality. Subtract the ideal block with memory $m_{hb}$ from the actual block on incoming memory $m_h$. The sum of squared Hilbert–Schmidt norms is

$$
 u_{i,h}=\sum_b\|V_{i,b}(\cdot\otimes m_h)-P_{i,b}(\cdot)\otimes m_{hb}\|_{\rm HS}^2
 =d_i\|m_h\|^2-\sum_b r_{i,b}\|m_{hb}\|^2.
$$

Consequently $\sum_h w_h u_{i,h}=d_i(p_{i-1}-p_i)$ at that depth.

For an arbitrary purified adaptive lab compare the actual final ket $v$ to the ideal ket $z$ with each ideal history amplitude tensored with its corresponding $m_h$ instead of a normalized memory. At a step the previous difference propagates isometrically. New errors on different histories are orthogonal by the copies. The ideal incoming lab amplitudes have squared norms summing to one and each squared new error is at most that history's norm squared times $u_{i,h}$ by the operator norm bound. Thus the new norm cost is at most $\sqrt{\max_h u_{i,h}}$ and $\|v-z\|\le A$.

Upon discarding the copies and private systems, the state from $z$ is dominated by the ideal laboratory state. Its trace deficit $T$ is at most $\max_h(1-\|m_h\|^2)\le\epsilon/w_n$ by the calibration average. Half trace norm between the two vector projectors (including the subnormalized one) is at most $(\|v\|+\|z\|)\|v-z\|/2\le A$ by expanding the difference. Add $T/2$ for the missing ideal weight. Cauchy–Schwarz and $1/w_n\le d_n/w_{n-1}$ finish the bound. For a pure unitary target use the stronger [unitary estimate](STABILITY.md).

### A sharp exponential rate

Measure Z on $n$ qubits in succession. On only the all-zero outcome history, replace the last returned $|0\rangle$ by $\cos\theta|0\rangle+\sin\theta|1\rangle$, leaving the last label correct. One internal bit suffices to remember whether a one has occurred, given the slot schedule. Then

$$
 1-F=2^{-n}\sin^2\theta,\qquad D_*=|\sin\theta|.
$$

Each outcome has its ideal probability. Only one final branch changes, giving the upper distance by weighting its pure-state error. Feeding zeros reaches that branch with certainty. Taking $\theta=\pi/2$ also gives a binary **repeatability** witness. With $L=2^{n+1}-2$ the upper and lower rates agree up to constants. There is no length-polynomial prefactor on $\sqrt{1-F}$ for these tests. The example is causal, irreversible on the announced wires, and classically controlled. This is a limitation of this calibration. A tester can deliberately visit the rare history if it knows which one to try. A second independent derivation sharpens this first bound below.

## 3. Exact finite-error envelope when the last measurement has a choice

Assume the same Lüders targets. Write $r_i=\min_b r_{i,b}$, $R_i=1/w_i$, $S_i=d_i R_{i-1}=r_i R_i$, $\ell_i=p_{i-1}-p_i$. Thus $R_0=1,\ L=\sum_i S_i,\ \epsilon=\sum_i\ell_i$. The stronger bound is

$$
 D_*\le\min(1,\sum_i\sqrt{S_i\ell_i})\le\min(1,\sqrt{L\epsilon}).
$$

Here is an **exact** optimization when the last measurement has at least two sectors. For $t_i\ge0$ with $\sum_i t_i\le\pi/2$, put

$$
 c_i=1-(1-\cos t_i)/r_i,\quad A_0=1,\quad A_i=\prod_{j\le i} c_j,
 \qquad B(t)=\sum_i (A_{i-1}^2-A_i^2)/R_i .
$$

The largest possible adaptive distance with failure budget $\epsilon$ is

$$
 \max_{t:\ B(t)\le\epsilon}\sin\big(\sum_i t_i\big).
$$

The same holds with total failure fixed at exactly $\epsilon$. This optimization does not prescribe all individual prefix losses. A single nontrivial measurement with minimum rank one has maximum distance $\min(1,\sqrt{d\epsilon})$.

### Upper bound for every schedule

Put $\alpha_h=\|m_h\|$ and $a_i^2=\max(0,1-\sum_{j\le i}R_j\ell_j)$. Take nonnegative roots, $a_0=1$. Each drop $\alpha_h^2-\alpha_{hb}^2$ costs at least $w_i$ times the drop in $\ell_i$, so $\alpha_h\ge a_{i-1}$ for prefixes before $i$. While $a_i>0$, let $\mu_h=m_h/\alpha_h$ and $f_i=a_i/a_{i-1}$. Then $\alpha_{hb}/\alpha_h\ge f_i$.

Purify the ideal lab experiment with private memory $\mu_h$ on each branch. The overlap operator against the actual step on that incoming memory is the contraction

$$
 K_h=\sum_b P_{i,b}(I\otimes\langle\mu_{hb}|) V_{i,b}(I\otimes|\mu_h\rangle).
$$

Its trace is $\sum_b r_{i,b}\alpha_{hb}/\alpha_h$. Therefore $I-\operatorname{Re} K_h$ is positive with norm at most its trace,

$$
 \sum_b r_{i,b}(1-\alpha_{hb}/\alpha_h)
 \le\frac{u_{i,h}}{\alpha_h^2(1+f_i)}
 \le\frac{S_i\ell_i}{a_{i-1}^2(1+f_i)}=r_i(1-f_i).
$$

The angle between pure vectors, $\arccos|\langle v|z\rangle|$, thus increases by at most $\theta_i=\arccos[1-r_i(1-f_i)]_+$ in this step. This holds for references and sums over histories because the same real overlap lower bound holds on every orthogonal record block. Propagate older error through the same actual isometry and use the triangle inequality for the angle. The latter follows by resolving both endpoint vectors along and perpendicular to the middle one. At the first $a_i=0$ set $\theta_i=\pi/2$ and stop, using the trivial distance bound.

Truncate these angles on first reaching total $\pi/2$, shortening the last as needed and setting the rest to zero. Use the resulting $t_i$. Before the cutoff $A_i=a_i$. At the cutoff the cost is at most $\ell_i$ since $c_i\ge f_i$ when defined, and $a_{i-1}^2\le R_i\ell_i$ in the zero case. Later costs vanish. Partial trace contracts distance, giving $D_*\le\sin(\sum t_i)$. Moreover $c_i\ge\cos t_i$ and $r_i(1-c_i^2)\ge\sin^2 t_i$. Expanding the sine of the sum from the first angle gives

$$
 \sin\big(\sum_i t_i\big)\le\sum_i\sin t_i\prod_{j<i}\cos t_j
 \le\sum_i A_{i-1}\sin t_i\le\sum_i\sqrt{S_i\ell_i}.
$$

### Attainment by a private two-state memory and a classical history flag

In each slot choose a least-rank label and a unit ket $u_i$ in that sector, plus an orthogonal ket $v_i$ from a different sector whenever possible. In particular $v_n$ lies outside the final designated sector. Use a sector basis including these kets. Once a label departs from the designated word, act ideally thereafter. On the designated history keep a private qubit starting in 0.

* Before the last slot rotate columns $|u_i,0\rangle,|v_i,1\rangle$ by the real rotation with first column $(\cos t_i,\sin t_i)$ in the output basis $|u_i,0\rangle,|v_i,1\rangle$. Give both the designated label.
* In the last slot use the same input rule but rotate into $|u_n,0\rangle,|v_n,0\rangle$, still with the same designated label. The ordinary column on $|v_n,0\rangle$ carries a **different** label. Thus returning that private bit to 0 preserves orthogonality.
* All other memory-zero basis inputs give the ideal output with memory 0. Complete the orthogonal columns to an isometry, enlarging private space as needed. Copy labels to an inaccessible register. This keeps the public labels classical.

Each successful Bell projection leaves the memory bit 0. On the designated path its relative amplitude is multiplied by $(r_i-1+\cos t_i)/r_i=c_i$. The transition from $u_i$ to $v_i$ has zero contracted trace. Upon departure the relative amplitude freezes. Thus loss in slot $i$ is exactly $(A_{i-1}^2-A_i^2)/R_i$.

A live lab starts with $u_1$ and sends each ordered output pair $u_i,v_i$ coherently to $u_{i+1},v_{i+1}$, storing other dimensions locally if needed. Both ideal and actual experiments always give the designated labels. The rotation angles add coherently. The final lab gets $\cos(\sum t_i)u_n+\sin(\sum t_i)v_n$ versus $u_n$, at exactly the claimed distance. The public record is identical throughout. The private bit permits this much stronger accumulation than a sum of classical failure probabilities.

A maximum exists by compactness. If it leaves budget unused the angle sum must already be $\pi/2$ by continuity. Mix with the ideal process followed by a fixed-point-free permutation of the final labels. This fails the final Bell check certainly. For the designated live inputs it also gives an outcome orthogonal to the ideal, hence preserves distance one. This fills the budget without reducing the maximum.

## 4. Identity gates after the last genuine measurement

Let $k$ be the last slot with more than one label, or zero for an entirely unitary target after known corrections. At fixed schedule put

$$
 T=\sum_{i\le k} S_i+\tfrac12\sum_{i>k} S_i.
$$

The sharp leading squared coefficient is $T$. The maximum is $\sqrt{T\epsilon}+O(L\epsilon)$ as $\epsilon\to0$. The finite-error formula of §3 remains an upper bound. **Correction to the preceding checkpoint.** That optimization is strictly loose for every nonempty identity tail at sufficiently small positive error. Indeed its feasible angles $t_i=S_i\sqrt{\epsilon/L}$ have total $\sqrt{L\epsilon}$ with cost at most $\sum t_i^2/S_i=\epsilon$ by $2(1-\cos t_i)\le t_i^2$. Its leading squared coefficient is therefore $L$, whereas $T<L$ in this case. On a single identity qubit with $F=0.81$, §3 permits $0.6$ since $(1+\cos t)/2=0.9$. The actual maximum is $\sqrt{0.19}$ by [the one-channel result](STABILITY.md). The exact finite-error optimum for general schedules with trailing identity gates remains open.

Split after $k$ and sum first failures on the prefix and tail as $\epsilon_p,\epsilon_t$. Compare to the normalized ideal-memory prefix evolved through the actual tail. The purified angle proof gives a trace-distance cost at most $\sqrt{(\sum_{i\le k}S_i)\epsilon_p}$. With the ideal prefix each private direction $\mu_h$ is conditionally independent of the lab. The copies remove interference between distinct histories. Conditional tail failures $\epsilon_h$ in calibration from $\mu_h$ obey

$$
 \epsilon_t=\sum_{|h|=k}w_h\alpha_h^2\epsilon_h,\qquad
 \max_h\epsilon_h\le R_k\epsilon_t/(1-R_k\epsilon_p)
$$

when the denominator is positive. Apply [the unitary estimate](STABILITY.md) with dimension sum $\sum_{i>k}d_i$ to each tail, using $R_k d_i=S_i$ there. Add the prefix cost and use Cauchy–Schwarz for the stated upper asymptotic.

Conversely release the private qubit at $k$ and thereafter rotate just the visible plane on that designated history. For $k=0$ use only visible rotations. The lab still adds the angles. Tail contraction factors become $1-2(1-\cos t_i)/d_i$. The leading cost is $\sum_{i\le k}t_i^2/S_i+\sum_{i>k}2t_i^2/S_i$ with fourth-order remainder. Taking angles proportional to $S_i$ before and including $k$, and $S_i/2$ after it, attains the coefficient. In fact the exact cost is bounded above by this quadratic form since $1-c^2\le2(1-c)$ and $2(1-\cos t)\le t^2$. This gives a lower bound $\sin(\min(\pi/2,\sqrt{T\epsilon}))$ for a failure budget, including when $k=0$.

## 5. Where the conclusions fail

* Support tests for extreme instruments need a conditioning parameter for uniform accuracy outside the Lüders case. For effects $(I\pm sZ)/2$, $0<s<1$, the two positive square roots have independent effects. Identity always labeled plus passes the corresponding conditional support test with probability $(1+\sqrt{1-s^2})/2\to1$, yet the label distribution differs by $1/2$ on a maximally mixed input.
* A coherent label wire changes the test. The isometry $\sum_b|b\rangle P_b$ passes all the diagonal checks but preserves coherence between sectors. A joint output measurement can detect this. The stated label is genuinely classical.
* Full access to the **coherent premeasurement** instead permits a different calibration. If a desired whole-register unitary including the meter can actually be targeted, tested and used on the same wires, the polynomial bound in [STABILITY](STABILITY.md) applies before reading or discarding. Its scale is the sum of whole-register dimensions, which may itself grow rapidly with length. This requires control of the extra inputs, outputs and timing. Closing those physical interfaces remains a separate question.
