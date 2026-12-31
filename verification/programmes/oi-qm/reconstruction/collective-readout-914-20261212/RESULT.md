# Collective readout | Bounds on average loss and protection of individual records

[Owner authorization and frozen scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7658163374) · [Approved plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Exact Lean source](CollectiveReadout.lean) · [Axiom reports](LEAN-CHECK.txt) · [Reproduction record](BUILD.md)

**Goal link (§A.47).** For #914, P-C and O-INS, does additive acquisition allow a selected second-order loss at weak positive gain? Can a change confined to the disturbance mechanism suffice while the readout, support and holdings are fixed?

The checked declarations below are in `CollectiveReadout`. The [collective paper, C0 and S1–S3](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7655309811) and [OI-CA-1 §6](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520) supply the measurement interpretations. The module checks implications about finite averages. No physical probability law or observation interface follows from these implications.

## 1. Average gain and loss

Let $U,V$ be finite nonempty types with independent uniform draws. Take one table $F:U\times V\to\mathbb R$ of mean zero. Write $a(u)=E_vF(u,v)$ and $b(v)=E_uF(u,v)$. The same column $v$ is held fixed on reread and the row $u'$ is fresh. The scores are
$$
r=E_u|a(u)|,\qquad t=E_{u,v,u'}F(u,v)F(u',v)=E_v b(v)^2,\qquad d=1-t.
$$

For signs, the receiver observes the row. The optimal sign decoder uses the sign of $a$ with a specified tie convention. Its correlation is $r$, equal to twice success probability minus one (`score_le_gain`, `best_attains`, `score_eq`). The column identity is `reread_eq`.

- **Linear obstruction.** `gain_le_variation` bounds $r$ by $E|F(u,v)-F(u',v)|$ for a centered real table. It uses the common column inside the difference. For signs the upper bound equals $1-t$, twice the probability of a sign flip (`loss_eq`, `additive_bound`). For $r>0$ this gives $d/r^2\ge1/r$.
- **Quadratic bound by a separate route.** For a centered real table the mixed remainder $w=F-a-b$ has zero mean on each row and column. The two projections are orthogonal. The kernel establishes
$$
E a^2+E b^2+E w^2=E F^2,\qquad r^2\le E a^2 .
$$
For signs this gives $r^2+t\le1$ (`projections`, `projection_identity`, `gain_sq_le`, `quadratic_bound`). The argument uses Cauchy–Schwarz directly. It retains the absolute posterior mean in the gain. The squared column mean enters the reread correlation.

**Reuse limits.** A constant $+1$ violates centering and has $r=1,d=0$. Swapping from the row sign on acquisition to an independent column sign on reread also permits $r=1,d=0$. For the product of two fair signs the entire squared norm lies in the remainder. These paper controls explain the hypotheses. A conservation law for an unrelated quantity would not imply the required projection identities.

## 2. What is protected for every confined replacement?

Take independent uniform $x=(u,v),z=(s,h)$ and $k\in U$. The receiver holds $u$ and a preparing holder has the full prior $z$. The atom $(u,z)$ has probability $1/(\lvert U\rvert^2\lvert V\rvert)>0$. The conditional expectation divides the joint weighted sum by the atom's mass before the reread. Receiver-only inference averages over $v,z,k$. Joint inference at $(u,z)$ averages over $v,k$. Both gains equal $|a(u)|$ (`atom_eq`, `conditional_eq`, `heldMean_eq`, `record_mass`, `gains_eq`).

Allow every function $L(u,v,z,k)\in U$, replacing only the touched part of $z$. The new label is $F(L(u,v,z,k),h)$. The kernel proves
$$
F(\cdot,h)\text{ constant}\quad\Longleftrightarrow\quad
\forall L,v,k,\ F(L(u,v,z,k),h)=F(s,h)
$$
for each fixed $u,z$ (`retention_iff`). The reverse implication tests constant replacements. This criterion is pointwise and works for real tables. For signs, on a constant column, the conditional reread mean equals the old sign, the keep probability is one and absolute loss is zero (`protected_record`). A certain reversal has zero absolute loss too, which is why the equivalence uses actual retention. Arbitrary $L$ need not realize a fresh independent row. The average obstruction in §1 makes no such claim for arbitrary $L$.

## 3. Majority has such records at weak positive gain

Represent a sign word by the subset of its plus positions. For $j$ bits write $S_j(w)=2|w|-j$. Take $1\le m<\ell$ and odd $n=m+\ell$. Majority uses the sign of $S_m+S_\ell$. Complementation proves balance. Take $q=1$ for odd $m$ and $q=2$ for even $m$.

In `Majority`, `event_mass` gives the exact product of the two marginal probabilities and proves it is positive for the event
$$
|S_m(u)|=q,\qquad |S_\ell(h)|>m.
$$
A witness uses $\lfloor m/2\rfloor+1$ plus signs in $u$ and all plus signs in $h$. The strict outside margin fixes the label against **every** replacement of the touched signs (`outside_fixed`). Full prior retention makes that protection assessable on the specified holding.

Pairing each possible $v$ with its complement gives $|a(u)|=P(|S_\ell|<|S_m(u)|)$ (`abs_row`). Write $c_j=\binom{2j}{j}/4^j$. On this event, `band_even` gives gain $c_j$ when $\ell=2j$, and `band_odd` gives $2c_{j+1}$ when $\ell=2j+1$. As checks on the formulas, the gains at $(m,\ell)=(1,2),(2,3)$ are $1/2,3/4$ respectively. The central binomial recurrence gives $(2j+1)c_j^2\le1$ (`central_bound`). The combined finite result `protected_majority` gives, for every allowed $L$ on the event,
$$
p_{\rm keep}=1,\qquad d_B=0,\qquad 0<g=g_+=P(|S_\ell|<q),\qquad (\ell+1)g^2\le4.
$$
The two gain scores agree. Loss here conditions on the joint holding. The result requires no lower bound on the event probability uniform in size.

## 4. Scope of the inference

- **Kernel-checked.** The additive bound, independent projection proof, conditioning and pointwise retention criterion, and finite majority application including both counts and the gain estimate. See [the strict output](LEAN-CHECK.txt) for the 28 axiom reports.
- **Reviewed paper inputs.** In C0 the full raw read with known offsets removed gives the touched $x_J$. Independent fair additive kicks refresh $z_J$ while preserving its complement. This identifies the finite averages for the separate calibrations. It supplies neither a simultaneous sharp preparation nor access to the kicks. In the disturbance-only comparison the supplied law, outside slots, read and full prior holding remain fixed.
- **Incompatible within scope.** The additive average cannot have finite quadratic scaling as $r\to0^+$. For unchanged raw partial majority, the reviewed paper implication $r_A\to0^+\Rightarrow m/n\to0$ yields eventually $1\le m<\ell$ with $\ell\to\infty$. The finite estimate then supplies supported holdings with arbitrarily weak positive gain and zero loss. Both per-record tests are *Free* in the paper convention, which counts even rare such holdings. These limiting deductions remain on paper. Changing only the confined disturbance cannot force a positive quadratic coefficient on every such holding.
- **Additional inputs and open questions.** The product law, physical read, access to the prior and restrictions on the update require independent sourcing. These results leave other readouts, preparations and unrestricted changes open. They establish no quantum law. Physical measurement sourcing remains **NOT PASSED**. P-C is unresolved. Node 3, Stage 1 and Q2R remain stopped.

The general identities in §§1–2 can be reused directly under their stated hypotheses. This module makes no claim about conserved physical energy or gravitational coupling.
