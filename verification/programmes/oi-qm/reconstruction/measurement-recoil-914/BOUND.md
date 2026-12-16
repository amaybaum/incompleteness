# What a record must hide to meet a return constraint

[Scope](SCOPE.md) · [Finite kernel check](Recoil.lean) · [Prior optical comparison](../marker-reuse-914/RESULT.md#L9-L42)

## One report before a later choice

A booking contains a full input and a return program, including the specified feedback. A common prefix acquires and keeps a usable side $b=\pm1$, and commits a finite label $r=(b,W)$ before optical selection. The label can be delivered later. The final request asks for $by$ or $byZ$ with port $y=\pm1$, impulse $t$ and $Z=Z(t)=\pm1$. For a response $u(t)\in\mathbb C$, $|u|\le1$, impose

$$
 G_W=\max_{r:m_r>0}|E[u\mid r]|\le L,\qquad m_r=P(r).
$$

The bound is a condition on the cell laws. For the optical application it follows only under the common-return benchmark and calibration below. Use actual early labels, including all physically available refinements claimed to have a shared fit. A retrospective estimate from the port or a later success flag is not automatically such a label.

Let $e$ be the maximum failure probability over the full inputs, programs and requests, integrating over **all** starts and random tapes for each. This is distinct from worst failure conditional on the hidden impulse, from an average over requests and from success on every start. For a lower bound take just one full single arm with the sign request. Multiply a valid act by $by$ to obtain a guess for $Z$. Give even missing, mistimed, invalid and duplicate acts a legal guess by a fixed convention for this calculation. Its error cannot exceed the service failure rate. All invalid record cells must also be included in the cap for this argument, or accounted for as uncovered mass.

### The two-report theorem

Write $F$ for the calibration law of $t$. For any measurable binary kernel $a_j(t)$, $j=\pm1$, with $a_j\ge0$ and $a_++a_-=1$, require

$$
 \left|\int a_j u\,dF\right|\le L\int a_j\,dF,\qquad
 V(F,u,L)=\inf_{a\ {\rm feasible}}\int a_{-Z(t)}(t)\,dF(t).
$$

A null declaration has no condition beyond this mass inequality. Assume $0\le L\le1$. Feasibility is equivalent to $|E_F u|\le L$, by adding the two constraints and by using a constant report. If infeasible there is no error rate under this benchmark.

1. **Necessity on a single calibration.** Suppose on this calibration that a decoder restricted to $r$ can predict the sign as well as one using all clues. An allowance $\Delta$ for improvement by those clues is also possible. Then $e+\Delta\ge V$. No conditional independence of the port on every optical input is required.
2. **Equality in the free prediction problem.** Take the same impulse law on every booking, independent of $b$. Allow a common kernel from $t$ alone, exact valid transmission with no informative accessible finer code, exact $b,y$, and deterministic multiplication on command with no resource, timing or causal failures. The infimum worst prediction error with perfect first service is $V$. This is an equality about prediction. It grants no physical sensor, channel, actuation or reset.
3. **Zero-error criterion.** In this free problem $V=0$ exactly when each positive true-sign cell satisfies the cap. This statement includes the case of an infimum approached by a sequence.

**Proof.** Write $p_r^+,p_r^-$ for the joint masses of each true sign with $r$ on the calibration. Assign each record to its more likely sign, breaking ties consistently. Its error $E_0=\sum_r \min(p_r^+,p_r^-)$ is at most $e+\Delta$. Within either group the weighted complex moments add, so the disk constraint survives by the triangle inequality. Conditional probabilities of the assigned signs given $t$ now give a feasible binary kernel with error $E_0$. Equivalently the two submeasures of $F$ have densities $a_j$ relative to $F$. This coarsening is a mathematical certificate. No decoder gets to send a bit back in time.

Conversely implement any such kernel as $W=j$ before selection. The conditional masses and moments at each $b$ acquire the same positive factor $P(b)$ by independence. Answer $by$ exactly and $byj$ otherwise. A wrong sign always gives the wrong second answer whatever the dependence of $y$ on $t$. Thus every sign booking costs the same error even under the fixed feedback. Taking infima proves equality. For the last statement the true sign itself suffices if feasible. If errors tend to zero then $a_j$ converges in $L^1(F)$ to the corresponding sign indicator. Both integrals pass to the limit since $|u|\le1$. This also shows why simply adding more report symbols cannot make the infimum zero.

### How much screening is actually needed?

Let $A$ denote **all** additional clues timely for the act. Using a pooled set can favor the observer. The exact reduction in optimal prediction error is

$$
 \Delta=E_0-E_A=\tfrac12\left(E|E[Z\mid r,A]|-E|E[Z\mid r]|\right).
$$

This follows from $\min(p,1-p)=(1-|2p-1|)/2$. The difference is nonnegative. Equality holds precisely when, in each cell, the refined posterior means have one weak sign almost surely, since otherwise positive and negative parts strictly cancel on averaging. In a tied cell equality requires zero posterior mean throughout. A clue can change the probability from a mean of $3/4$ to equally likely $2/3,5/6$ without improving the best declaration. Conditional independence is stronger than necessary. For a specific decoder the needed check is even smaller. In a table of joint masses with true sign as row and declared sign as column, in order $+,-$, the improvement over a constant declaration is

$$
 \min(pp-np,nn-pn)
$$

by subtracting $pn+np$ from the two constant errors. Only positive improvement needs charging. This covers randomized and asymmetric errors. If a fraction $\eta$ of the calibration lies outside the cap, one can still use the clipped inequality below with a penalty for its missing projection bound. Never renormalize on success.

**Limits of the reduction.**

- For the actual full single arm in the stipulated isolation, conditional port mass is $1/2$ for each sign, and first-crossing time given the port is uniform. Neither supplies extra sign information if the gap and clock are independent of $(t,b,W)$ and all control tapes usable in decoding. Both may become informative with other clues. Inspect the joint law even for marginally independent tapes. The product and deadline requirements are further restrictions.
- For a mathematical removal test let $Z$ be fair, $u=iZ$, $L=0$. With a constant early record $V=1/2$. If $W=ZK$ with an independent fair key $K$ available later, the early cells still pass but the pair $(K,W)$ recovers the sign exactly. A port can play a similar role on a particular coherent input. This defeats the screened bound if no calibration excludes that gain. If the key too is in the admitted early record, its refinement already violates the cap.
- The lower bound needs neither independence of $t,b$ nor a transferable kernel on other inputs. For the upper bound it suffices that the candidate kernel satisfies the cap **within** each $b$ on all required laws and meets the same error guarantee. Failure is possible. Take $t$ uniform on $\{-2,-1,1,2\}$, $Z=\operatorname{sgn}t$, $b=+1$ for magnitude one and $-1$ for magnitude two, $u=bZ$, $L=0$. The pooled sign passes and has zero error. At fixed $b$ any allowed report leaves the sign fair. A pooled optimum need not be attainable with the required first record.
- Different kernels across preparations cannot lower the single-calibration bound. The optical inference does need matched raw arm masses and coefficients across the tested settings. For example, sorting by $Z$ on a single arm but by a fresh coin on the balanced preparations can keep the printed label masses while severing the inference of its single-arm impulse moment from balanced fringes. The coefficient must then be rederived. These are premise tests, not additional apparatus configurations.

## A quantitative certificate with a matching encoder

Use a real probe $X(t)$ and a signed quadrature $Y(t)$. Suppose in each cell

$$
 E[X+Y\mid r]\le H,\qquad E[X-Y\mid r]\le H.
$$

For example $X=\lambda\operatorname{Re}u$, $Y=\operatorname{Im}u$ and $H=L\sqrt{1+\lambda^2}$ suffice by the disk. These two linear tests alone are enough for the following certificate. For every clipping level $s\ge0$,

$$
 E[X+ZY]\ \le\ H+2s(e+\Delta)+2E[(ZY-s)_+].\tag{1}
$$

Use the record-majority sign $J_r$. Then $E[X+J_rY]\le H$ and the left score exceeds this by $2E[1_{J_r\ne Z}ZY]$. Bound the last factor by $s$ plus its excess, and use $P(J_r\ne Z)=E_0\le e+\Delta$. The same proof with upper bounds $H_r$ uses $\sum m_r H_r$. For a fraction $\eta$ of uncontrolled cells in the example one may replace $H$ by $H+\eta(\sqrt{1+\lambda^2}-H)$. This assumes those cells are identifiable and $|u|\le1$ still holds. Postselecting reliable cases would in general bias both terms.

### Sharp form for the tested symmetric laws

Take $u=e^{it}$ and an even impulse law supported on $[-\pi,\pi]$, without mass at zero. Write $S=\sin |t|$, $C=E\cos t$, $K=E S$. Let $|C|\le L$ and $R=\sqrt{L^2-C^2}$. If $K\le R$ the sign itself works. Otherwise put $d_*=(K-R)/2$. Any feasible decoder must satisfy

$$
 d_*\ \le\ s(e+\Delta)+E[(S-s)_+]\qquad(s\ge0).\tag{2}
$$

For the free bound, apply the majority grouping above. The vector with coordinates $(C,E[J_r\sin t])$ has norm at most $L$ since it is the average of conditional means with the second coordinate possibly reflected. Thus $E[J_r\sin t]\le R$. Subtract from $K$ and clip as in (1). This proof includes $R=0$.

Choose $s_*>0$ such that $E[S1_{S>s_*}]\le d_*\le E[S1_{S\ge s_*}]$. Such a threshold exists by taking a quantile of the finite measure weighted by $S$, since $0<d_*<K$. Flip the true sign where $S>s_*$, with just enough randomization on equality to make $E[S1_{\rm flip}]=d_*$. The probability of a flip depends only on magnitude. Each declaration therefore has mass $1/2$ and conditional phasor $C\pm i(K-2d_*)=C\pm iR$. For this encoder (2) is exact at $s_*$. Consequently

$$
 V=\frac{d_*-E[(S-s_*)_+]}{s_*}.
$$

This is an optimum **over free predictors**. It needs no symmetry of the competing decoders. It asks a physical encoder to sacrifice correctness on impulses with the largest relevant quadrature, a different operation from reading a direction. If an accessible log identifies the flips, either the fine cap fails for an otherwise excluded sign or a later clue restores the missing information. A signed mistake recorded as a mistake can reveal the sign.

### Application without fitting a controller

Use the [two calibrated laws](../marker-reuse-914/RESULT.md#L157-L187). The full-packet common-return test at $D^2=369/994$ sets $L=16/25$. This is a **supplied benchmark**. With the uniform law, $C=0$, $K=2/\pi<L$, hence $V=0$. With the mixture,

$$
 C=1/16,\quad K=1/\pi+3\sqrt3/16,\quad
 R=\sqrt{(16/25)^2-1/256}.
$$

Only the uniform half of the mixture contributes near the peak of $S$. In the band $\big||t|-\pi/2\big|<x$, $0<x<\pi/6$, its unconditional mass is $x/\pi$ and integrated $S$ is $\sin(x)/\pi$. The atoms at magnitudes $\pi/3$ and $\pi$ are outside. Thus $s_*=\cos x$ gives

$$
 V_{\rm mixed}=\frac1\pi\arcsin\!\left(\frac{\pi}{2}(K-R)\right),\qquad
 0.003 < V_{\rm mixed} < 0.0031 .\tag{3}
$$

For example $3.1415<\pi<3.1416$ and $1.73205<\sqrt3<1.73206$ give $0.643<K<0.6431$, and squaring gives $0.63694<R<0.637$. Thus $0.003<d_*<0.00308$. The upper bracket follows from $\sin v\ge v-v^3/6$ at $v=0.0031\pi$. The lower follows from $\sin v\le v$. This is about three wrong declarations per thousand in the mathematical optimum, independently of the carrier budget.

**A simpler falsifiable inequality.** Set $\lambda=1/10$ and $s=1$ in (1). No tail remains. In the mixed case $E[X+ZY]=1/160+K>0.6492$ whereas $H=(16/25)\sqrt{1.01}<0.6432$. Hence **$e+\Delta>0.003$**. This uses only the two linear caps and the calibrated score. Recovering a true-sign score independently requires calibration of the impulse or a qualified sign instrument. Coarse port data alone need not identify it. There is no measurement of that score here. Use explicit margins on the score, cap and screening before transferring an inequality to imperfect data.

### Restricted sensing and a separate classical question

With **only** the directional bit at the encoder and independent private randomization, any sign error event made by a record-only decoder on a single arm is independent of $S$ for these even laws. This assumes all accessible report variables depend on the impulse only through its sign. The unclipped argument then gives $V_{\rm dir}\ge d_*/K$ when $K>R$. Independent flips with that probability give equality in this *restricted prediction relaxation* if the randomization and its concealment are available. In the mixture this cost strictly exceeds (3), since the band used there has mean $S$ above $K$. A deterministic latch that exposes the exact sign does not implement either randomization. Giving its reader the entire sign precludes the mixed-stock common fit even if the reader later garbles its action.

There is also a classical implication without a quantum disk. For an even law with $C=0$, let an accessible exchange transcript include $r,y$ with balanced off-diagonal coefficient $m_r E[e^{it}\mid r]$, where $m_r$ is the balanced label mass. At phase $\pi/2$ the total variation from the same-policy arm mixture is at least $\tfrac12\sum m_r|E[\sin t\mid r]|$ by projection. Thus demanding variation at most $\tau$ implies $E[J_r\sin t]\le2\tau$. The clipped argument gives (2) with $R=2\tau$ **on the balanced label law**. For a full-arm prediction bound use the fair mixture of the two single-arm calibrations, provided their averaged joint $(t,r)$ law agrees with the balanced law and neither arm offers a prediction gain. This uses their common kernel, the supplied impulse law and $q_{Lr}+q_{Rr}=2m_r$ with the same conditional impulses.

For uniform stock, $0\le\tau<1/\pi$, the free error for exchange alone is at least
$$
 (2/\pi)\arcsin(1/2-\pi\tau/2).
$$
Indeed now $d_* = 1/\pi-\tau$, band mass $2x/\pi$ and its integrated $S$ is $2\sin x/\pi$. The same binary band assignment attains the bound for exchange, including all phases, **if** the only informative digital transcript is this label and port with their common downstream processing. Its two phasors are $\pm 2i\tau$, so no other phase has larger variation. Additional accessible records require a new test. With mixed stock the unsorted real quadrature alone at phase zero costs $1/32>0.01$, so even complete sign suppression cannot meet that exchange target. Bypass obstructs additivity for both stocks on the entire menu. This argument concerns one transferable arm mixture. The continuous two-field model is itself classical.

## Formal scope and reuse

[Recoil.lean](Recoil.lean) uses only Std with the pinned Lean 4.33.0 toolchain. Run `lean Recoil.lean` in this directory. The five printed axiom reports list only `propext`, `Classical.choice` and `Quot.sound`.

- `Recoil.blind` derives the absence of a positive advantage for a fixed decoder from a one-sided product test. Conditional independence gives equality of the two products. The product test is sufficient only. `Recoil.gain` proves the exact alternative using the four rational joint masses of a cell, without dividing by its weight.
- For the finite certificate let `x` be the unnormalized integral of $X$ in that cell, `yp` the sum of $Y$ on positive signs, and `yn` the sum of $-Y$ on negative signs. The two tails bound the corresponding positive excesses above $s$. `Recoil.one` and `Recoil.weighted` prove (1) in mass units for any finite list of rational summaries, with a separate allowed advantage per cell and asymmetric errors. The code accepts the two linear tests and clipping inequalities, and proves the score bound from them. Their link to the calibrated return and physical access is analytical.
- `Recoil.strict_floor` obtains the strict three-per-thousand inequality at zero tail and unit clipping with the displayed score and cap bounds. The rational proof permits unnormalized tables. The continuous result uses the real integral proof above, with no rounding of the data into Lean. The kernel result does not formalize the infimum, the optical model or attainment.

The local counting theorem in [Transport.lean](../measurement-late-choice-914/Transport.lean#L69-L152) requires distinct answer profiles, a physical cover and a first decoder. Its four competing response profiles per label are absent here. The table bound instead concerns the impulse information that can remain in each physically available cell. It assumes no finite total state space, microscopic reversibility or linear microscopic update. Ordinary probability, a response calibration, the tested resolution and for equality a free code are additional inputs. Replacing linear optical response by a different calibrated $u$ preserves (1) whenever the two tests still hold. The numerical verdict and the optical source of those tests must then be checked afresh.
