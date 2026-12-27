# Collective readout at first contact · Lean plan for #914

**Goal link (§A.47).** For P-C and O-INS, test whether a selected second-order loss at weak positive gain is compatible with the additive read and whether changing just the disturbance can suffice. Separate the mathematics of the stipulated records from the physical origin of those records.

[Planning request](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7657122451) · [Reviewed collective readout, C0, S1–S3 and majority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7655309811) · [Reviewed OI-CA-1, §§1 and 6](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520). These supply the definitions, proof routes and scope. All Lean statements below are **proposed**. Execution requires separate owner approval.

## 1. General additive bound

Use `U V : Type*` with `[Fintype]` and `[Nonempty]` on each. Use $E$ for uniform finite expectation, distinct indices for independent draws and $P$ for expectation of an indicator. Use one table `F : U → V → ℝ` on the two independent calibration slices. Require $E_{u,v}F(u,v)=0$ and $F(u,v)\in\{-1,1\}$ everywhere. The receiver sees the entire touched block $u$. For the conjugate reread keep the same $v$ and use a fresh $u'$.

$$
a(u)=E_v F(u,v),\quad b(v)=E_u F(u,v),\quad r=E_u|a(u)|,\quad
t=E_{u,v,u'}F(u,v)F(u',v),\quad d=1-t.
$$

* Prove $E_{u,v}D(u)F(u,v)\le r$ for every sign decoder `D : U → ℝ`, with equality for $D(u)=1$ if $a(u)\ge0$ and $-1$ otherwise. Identify the decoder correlation with $2P(\text{correct})-1$ on the balanced mixture. Thus $r_A=r$. The conjugate score $d_A=d$ uses the actual reread.
* Prove $r\le E_{u,v,u'}|F(u,v)-F(u',v)|$ for any centered real table. For each $u$ average the difference over $v,u'$ before applying the triangle inequality. For signs derive $|F-F'|=1-FF'=2\mathbf1_{F\ne F'}$, hence **$r\le d$**. Derive $t=E_v b(v)^2$ by factoring the two independent row averages.

The paper bridge identifies $U,V$ with assignments on the touched and untouched coordinates. Removing the known offsets gives $x_J$. Independent fair additive kicks make the new $z_J$ a fresh block. The two calibrations use the same truth table and flat law, with separate preparing reads. This step supplies no joint sharp preparation or access to kicks.

## 2. Quadratic bound from the two projections

For any centered real table set $w(u,v)=F(u,v)-a(u)-b(v)$. Derive $E_v w(u,v)=0$ for every $u$, $E_u w(u,v)=0$ for every $v$ and $E_{u,v}a(u)b(v)=0$. Cancel the cross terms and use Cauchy–Schwarz on $|a|$ and $1$ to prove

$$
r^2\le E_u a^2,\qquad E_u a^2+E_v b^2+E_{u,v}w^2=E_{u,v}F^2.
$$

For signs deduce **$r^2+t\le1$** without step 1’s inequality. The first inequality retains the operational gain. The identity exhibits the mixed remainder. Neither orthogonality nor the energy bound is a premise.

## 3. A held record protected against every confined change

Draw $x=(u,v)$, $z=(s,h)$ in $U\times V$ and $k$ in $U$ independently and uniformly (one fair kick bit per touched cell on the cube). Hold exactly $R=u$ after offset removal and the full prior $z$ at the preparing holder. Allow any `L : U → V → (U × V) → U → U` and put $z'=(L\ u\ v\ z\ k,h)$. No fresh-copy assumption here.

Condition on product fibres before any reread, averaging over exactly the remaining factors. Derive $P(R=u,z=(s,h))=1/(|U|^2|V|)>0$ and

$$
g(u)=|E_{v,z,k}F(u,v)|=|a(u)|=|E_{v,k}F(u,v)|=g_+(z,u).
$$

For signs set $B=E_{v,k}F(z')$, $d_B=1-|B|$ and $p_{\rm keep}=E_{v,k}\mathbf1_{F(z')=F(z)}$, using pair notation for the curried table. Prove that constancy of $F(\cdot,h)$ is equivalent to pointwise retention at this holding for all $L,v,k$ (test constant replacements for the converse). Derive $B=F(z)$, $p_{\rm keep}=1$ and $d_B=0$ under constancy. A certain reversal also has zero absolute loss, so the converse concerns actual retention.

**Prove applicability.** For $m,\ell:\mathbb N$ with $1\le m<\ell$ and odd $n=m+\ell$, use words `W j := Finset (Fin j)` of plus positions and signed sums $S_j(w)=2|w|-j$ in $\mathbb Z$. Put $U=W m$, $V=W\ell$ and $F=\operatorname{sgn}(S_m+S_\ell)$ in $\mathbb R$. Prove balance by complementation. With $q=1$ for odd $m$ and $2$ for even $m$, the target is

$$
P\bigl(|S_m(u)|=q,\ |S_\ell(h)|>m\bigr)
=P(|S_m|=q)P(|S_\ell|>m)>0.
$$

Choose $\lfloor m/2\rfloor+1$ plus positions and all outside signs positive. The strict outside margin forces the same sign for every completion. On the whole event, for every $L$, prove

$$
p_{\rm keep}=1,\quad d_B=0,\quad 0<g=g_+=P(|S_\ell|<q),\quad (\ell+1)g^2\le4.
$$

Pair each $v$ with its complement. Opposite parity excludes ties. Count the middle layers. With $c_j=\binom{2j}j/4^j$, gain is $c_j$ for $\ell=2j$ and $2c_{j+1}$ for $\ell=2j+1$. Induct on $(2j+1)c_j^2\le1$ via $(2j+2)c_{j+1}=(2j+1)c_j$. This finite estimate gives weak positive gains as $\ell$ grows, even when the holdings are rare.

**Paper boundary.** The reviewed partial-majority argument (#914, majority and h5, applied in #1912 §6) supplies $r_A\to0^+\Rightarrow m/n\to0$ for the unchanged raw read. Then eventually $1\le m<\ell$ and $\ell\to\infty$. Both per-record tests are then Free under the paper convention, since even a sequence of rare supported holdings with vanishing positive gain and zero loss counts. This inference, the asymptotics and the operational reductions stay outside Lean. Step 3 gives no average loss bound for arbitrary $L$.

## Reuse, checks and limits

Base `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`. Under `verification/programmes/oi-qm/reconstruction/` use the sign convention of `joint-realization-914-20261212/JointRealization.lean` (`JointRealization.Sign`), the binary specialization of `TheoremG.gain` in `lean-consolidation-914-20261211/lean/TheoremG.lean`, and fibre counting as in `readiness-budget-1794-20261206/lean/ReadinessBudget.lean` (`ReadinessBudget.marg_unif_apply`). Use their expanded formulas directly to avoid unrelated imports. Theorem G’s linear pair and branch hypotheses do not yield the general table theorem.

Use the project pins in `verification/lean-mathlib/`, Lean 4.33.0 and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. Reuse these source-checked APIs with targeted imports only.

* `Mathlib.Algebra.BigOperators.Expect` and `Mathlib.Algebra.Order.BigOperators.Expect` supply `Finset.expect`, `Finset.expect_comm`, `Finset.abs_expect_le`, `Finset.expect_mul_sq_le_sq_mul_sq`, `Fintype.expect_mul_expect`, `Fintype.expect_equiv` and `Fintype.expect_eq_sum_div_card`.
* `Mathlib.Data.Fintype.Powerset`, `Mathlib.Data.Finset.Powerset`, `Mathlib.Data.Fintype.Card` and `Mathlib.Data.Nat.Choose.Central` supply `Fintype.card_finset`, `Finset.card_powersetCard`, `Finset.powersetCard_nonempty`, `Finset.card_compl` and `Nat.succ_mul_centralBinom_succ`.

| Risk | Checkpoint |
|---|---|
| Missing balance, swapped labels or fresh complement | Review the binders against C0. Constant $+1$ without balance gives $r=1,d=0$. Different labels on disjoint fair bits give the same failure. |
| Quadratic proof collapses to step 1 | Check the centered real identity separately. A product of fair signs has $a=b=0$, $Ew^2=1$. |
| Empty support, wrong conditioning or missing parity | Review both gain fibres, the positive event and quantification over $L$. Middle-layer counts give $g=1/2$ at $(m,\ell)=(1,2)$ and $3/4$ at $(2,3)$. |

After independent plan review and owner approval to freeze and execute, use one designated Lean author in isolation, one independent non-author result reviewer and coordinator-only integration. Allow **120 minutes** including preflight, steps 1–3 in order and review (5, 20, 20, 55, 20). One new `CollectiveReadout.lean` of at most 800 lines. Use the targeted procedure of `joint-realization-914-20261212/BUILD.md` with preflight checks of pins, cached dependencies, space and available memory (§A.40). Cap all cache and Lean calls including failed attempts and independent replay at **600 seconds cumulative**, two threads and **12 GiB peak resident memory** for the process group. No broad build, dependency change, CI dispatch, search, new infrastructure, `sorry`, extra axioms or native shortcuts.

Require a strict `lake env lean -DwarningAsError=true CollectiveReadout.lean` check with `#print axioms` on exported results (only `propext`, `Classical.choice`, `Quot.sound` allowed). Preserve exact source, pins, command, output, resources and scope. One independent review of the final statements, controls, dependencies and strict replay before acceptance, with one recheck of affected work after corrections within budget. Stop on a failed preflight, substantive mismatch, failed final control, unresolved objection or limit. Report each checked part separately. Keep the step 1 bound even if step 2 stalls, and distinguish the general retention criterion from the majority support proof and gain estimate. Identify any missing implication. Retain the reviewed paper support before or with dependent integration under §§A.42 and A.46.

Defer the eight-rule all-duration theorem and 250R transport. The disturbance conclusion is specific to the frozen majority, support, outside slots and holdings. No new premise, manuscript change, gravitational work, return, Node 3, Stage 1 or Q2R. Physical measurement sourcing remains **NOT PASSED**.
