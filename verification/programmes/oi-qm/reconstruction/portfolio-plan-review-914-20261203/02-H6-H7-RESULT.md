# H6 and H7 for a deterministic forward map

**Goal link.** Identify the dynamical assumptions needed for hidden predictive memory and its capacity bound. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/adc10da2b0a1042e286ed44011f0d82de35044ab/verification/programmes/oi-qm/reconstruction/portfolio-plan-review-914-20261203/02-H6-H7-PLAN.md#L1) · [Owner execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7385295471)

**Result.** H6(a-c) and H7 hold for every faithful deterministic forward realization in the stated finite-horizon setting. Present-state sufficiency and counting of the complete hidden carrier do the work. A noninjective control can retain all the information required before readback and then merge the two microscopic histories.

## Hypotheses and the trajectory law

Fix a finite visible alphabet $V$, a nonempty finite hidden alphabet $H$ of size $m$, a horizon $K\ge2$, a total map $F:V\times H\to V\times H$, and an arbitrary joint initial probability law $\lambda$ on $V\times H$. Set $(X_t,H_t)=F^t(Z_0)$, where $Z_0\sim\lambda$. Faithfulness means the visible trajectory has the target joint law on $0,\ldots,K$. Any clock, controller, memory or input that can influence the future belongs to the counted state. No source of new information between steps is supplied.

For $1\le t<K$, write $P=X_{<t}$. Push $\lambda$ forward along $z\mapsto((\pi_VF^jz)_{j<t},\pi_VF^tz,\pi_HF^tz)$ to obtain $w_t(p,x,h)$. For $\sum_h w_t(p,x,h)>0$ the conditional hidden law is $\mu_{p,x}(h)=w_t(p,x,h)/\sum_{h'}w_t(p,x,h')$. This construction bridges the trajectory law to the joint weights used in the formal statements. Correlations in $\lambda$ are permitted. [Main, hidden predictive memory](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/papers/Main.md#L618)

## H6 and H7

1. **H6(a), conditional pushforward.** Set $f_x(h)=\pi_VF(x,h)$. Each possible next outcome $y$ has probability $\sum_{h:f_x(h)=y}\mu_{p,x}(h)$ given the positive history $(p,x)$. This equals the target conditional probability by faithfulness of the full visible law. Grouping hidden states with the same next outcome uses forward evaluation only.
2. **H6(b), distinguishability.** At a common endpoint $x$, sum the absolute difference of the two conditional probabilities over outcomes and divide by two. Applying the triangle inequality within each disjoint fibre of $f_x$ gives $\mathrm{TV}((f_x)_\#\mu_{p,x},(f_x)_\#\mu_{p',x})\le \mathrm{TV}(\mu_{p,x},\mu_{p',x})$. A nonzero observed gap therefore requires at least that much distinguishability in the two hidden posteriors.
3. **H6(c), one-step predictive information.** For any $Y=d(X_t,H_t)$, conditioning on $(X_t,H_t)$ fixes $Y$. Applying the chain rule to $I(P;H_t,Y\mid X_t)$ in both orders gives
   $I(P;H_t\mid X_t)=I(P;Y\mid X_t)+I(P;H_t\mid X_t,Y)$.
   Take $Y=X_{t+1}$. Nonnegativity of the final term and the entropy bound give
   $I(P;X_{t+1}\mid X_t)\le I(P;H_t\mid X_t)\le H(H_t\mid X_t)\le\log_2 m$.
4. **H7, whole remaining future.** Take $Y=(\pi_VF^j(X_t,H_t))_{j=1}^{K-t}$. It too is a function of the present complete state, so the same inequality holds for $I(X_{<t};X_{>t}\mid X_t)$ on this horizon. The same hidden carrier is counted at all cuts. Taking the supremum $I^*$ over those cuts gives $m\ge 2^{I^*}$. An empty past or future contributes zero. [Main, C3 necessity and its corollary](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/papers/Main.md#L518)

Only the last entropy ceiling uses the cardinality $m$. A fixed forward-closed state description and a faithful visible law are essential to this argument. The proof uses neither injectivity, surjectivity, an invariant initial law nor an independent preparation. The separate assertions in Main's subsequent remark about disjoint hidden supports for a bijective realization retain their own hypotheses. [Reviewed dependency audit, H6 and H7](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md#L224)

## One total noninjective control

Let $V=\{0,1,\bot\}$ and $H=\{r,s_0,s_1,d\}$. The stage is encoded in these four hidden labels. Use a single total forward map on the 12 pairs:

$$
F(b,r)=(\bot,s_b),\qquad F(\bot,s_b)=(b,d)\quad (b=0,1),\qquad
F(x,h)=(\bot,d)\ \text{on all remaining pairs}.
$$

The common state $(\bot,d)$ is absorbing. With probability $q$ start in $(1,r)$ and with probability $1-q$ in $(0,r)$, for $0<q<1$. These are the only admitted initial states.

| Tick | Input bit 0 | Input bit 1 | Visible role |
| --- | --- | --- | --- |
| 0 | $(0,r)$ | $(1,r)$ | Initial bit |
| 1 | $(\bot,s_0)$ | $(\bot,s_1)$ | Same visible blank, hidden memory |
| 2 | $(0,d)$ | $(1,d)$ | Final bit read |
| 3 | $(\bot,d)$ | $(\bot,d)$ | Actual microscopic merger |

The complete visible transcripts $(0,\bot,0,\bot)$ and $(1,\bot,1,\bot)$ have probabilities $1-q$ and $q$. The control uses seven reachable pairs of the twelve. At tick 1 the hidden posteriors and the two next-outcome laws are distinct point masses, each pair at TV distance one. Both the one-step and whole-future predictive information equal the binary entropy $h_2(q)$, as do $I(X_0;H_1\mid X_1)$ and $H(H_1\mid X_1)$. At tick 2 the only remaining visible outcome is a fixed blank, giving zero predictive information there. Hence $I^*=h_2(q)$, reaching one bit at $q=1/2$. The resulting lower bound is two hidden states at the fair preparation. The example uses four, including its stage labels.

At tick 3 the full state is identical in the two histories. Their different earlier transcripts are features of the trajectory probability law. A separately retained copy would itself be part of a larger counted physical state. The control isolates memory through the read from preservation after it.

## Verification and scope

The general-forward-map argument and the control above are paper derivations. The existing Lean realization packages a bijective step and a joint weight law. Its readout-function lemma is generic in the readout inside that wrapper. The original H6/H7 kernel results apply on their stated formal domain. The paper proof supplies the forward-map generalization and the trajectory-to-joint-law bridge. These findings concern the two indicated claims and leave the status of other uses of reversibility to their own proofs. [HiddenMemory.lean, realization and pushforward](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/lean-mathlib/OIBridge/HiddenMemory.lean#L54) · [C3Necessity.lean, future and capacity](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/lean-mathlib/OIBridge/C3Necessity.lean#L80)
