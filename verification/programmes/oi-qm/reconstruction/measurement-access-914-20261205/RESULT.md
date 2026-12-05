# Physical measurement access: result (#914, paper-only)

**Authority.** Owner decision record, #914 comment 7436717425 (owner `amaybaum`, given in session on 2026-12-05 at about 10:47Z). Quoted:

> I adopt the proposed owner authorization in full.

The authorization adopted, as presented to the owner, quoted:

> Approve paper-only execution of the measurement-access plan at 8ca56766.
>
> Retain the preregistered stopping rule, controls and scientific qualifications.
>
> Distinguish physically acquired memory from supplied knowledge, and structural compatibility from arithmetic compatibility.
>
> Obtain one independent result review. Do not run the optional computation.
>
> If the stopping condition is met, accept the scoped negative result. Do not initiate further model searches.
>
> Keep R-SEL-dependent conclusions conditional until #1757 lands.
>
> Continue the existing merge queue.
>
> Maintain all existing scientific gates, holds, deferrals and posit-ledger entries.
>
> Physical measurement sourcing remains NOT PASSED.

This executes [PLAN.md](PLAN.md) at `8ca56766d4bf913ca81d12a388c6f42f24f0b69b`. No computation, enumeration, script or Lean build was run; E-1 was not run. No premise is proposed for adoption. Every gate, hold, deferral, blocker and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Decision rules.** `git diff 8ca56766 -- PLAN.md` is empty at this record. **Layers.** [A]: derivation on paper by the author of this record, exact algebra over $\mathbb Z$ reduced mod prime $q$; **unreviewed**. [C]: corpus record on `main`, cited as in PLAN §2. [O]: off-`main` record (table at the end). No item has kernel, exhaustive or numerical support. **D1.** #1757 is merged at `690275a73ac937f8ba1171a9e6a6a103b07636f0`; `251c85b0` is its ancestor, and D1's table (`verification/programmes/oi-qm/reconstruction/regime-selection-914-20261205/01-R-SEL-RESULT.md:45-58`) is byte-identical at both commits. Every verdict using a D1-forced input carries "conditional on D1".

## Summary

| Node | Verdict | Layer |
|---|---|---|
| N1 | Survives natively, conditional on D1, in HA's sense (carrier's tick-0 state, separate reader $R_V$), through selection on current-slice records; $M$ holds $u_m(-1)$ in its current slot for one tick only (PAD, SS-2 reproduced). On the decision row (present state, single observer) the same records give isotropic $K_\Sigma(1)$ (Lemma AW-7). | [A] |
| N2 | Identities (a)–(c) proved. Per class: single site, $q\in\{2,3\}$: isotropic for every $T$, both rows, arithmetic; single site, $q\ge5$: non-isotropic for some $T$; adjacent pair, $q\ne5$: non-isotropic for some $T$; enclosing observer, $\Sigma$ one cell: non-isotropic for some $T$ at every $q$ (bracket $-1$ over $\mathbb Z$). Lemma AW-7: records spanning at most three consecutive current values give isotropic $K_\Sigma(t_k)$; it restricts $T$, and the same classes are non-isotropic once records span four (Instance C). | [A] |
| N3 | Conditioning branch only. Both-slice read of $O\cup M$ at $t_k$ after one current-slice herald tick: conjugate pair exhibited (rests on declared both-slice access; does not count for (I1)). Current-slice read, $\Sigma=\{n\}$: excluded on this layout ($K_\Sigma=\{0\}$), resting on the declared current-slice read. | [A] |
| N4 | (i) $s$-free heralded route to a conjugate pair in $K_\Sigma(t_k)$ exhibited, conditional on D1. (ii) Linear heralds preserve the coset form and add exactly their functionals; some nonlinear heralds leave it. (iii) Prices by PREP-R. | [A], [C] |
| N5 | Native C9, conditional on D1 (P2 heralds): $D_1=V_1=1$ for the carrier's present state with always-on contact, no SA-1(a′), E-iso or supplied meter. Under a history convention instead, C9 holds but rests on that chosen item. | [A] |
| N6 | "Arithmetic or declared only" under the per-class reading R1 (K4 green); "natural split" under the per-pattern reading (§7 verdict). | [A] |
| N7, N8 | Not executed: the unit stops at §7's verdict (§8 stop rule). Slice access and R-2R stay open. | — |

**§7 verdict.** (I1) is met through $s$-free heralding (N4): at $q=2$ (native, conditional on D1) and at every odd prime, conditional on the chosen group $\mathbb Z_q$ and on D1; $q=3$ and $q=5$ were examined explicitly, and the exhibited pair has bracket $-1$ over $\mathbb Z$. It is not met through physical retention:
- with memory and no conditioning ($s$ unknown), $K_\Sigma(t_k)=\{0\}$ for every $\Sigma$ disjoint from $O\cup M$, by support alone ($K$ consists of functionals of $O\cup M$ at the single tick $t_k$); this is the purely physical memory case;
- every non-isotropic native case found (Instances P and C, N4(i), N5) rests on P2 selection on records, which is supplied knowledge, not physically acquired memory;
- the conditioned memory case with current-slice read is excluded for $\Sigma=\{n\}$ on the stated layout (N3); it is not open.

(I2) is met under reading R1: each case is a class (region, $\Sigma$, $q$, access) quantified over $T$, drawing on N2's per-class rule ("isotropic for every $T$" … "non-isotropic for some $T$") and §7's favourable alternative ("every native retention, memory and herald pattern on a stated class with a structural proof"), and with N3 limited by "N3 evaluates that conditioning branch only". Under R1, N6 returns "arithmetic or declared only". Under the per-pattern reading, in which each N6 pattern with its $T$ is a case, Lemma AW-7 gives a native structurally isotropic case (nonzero, under every slice access), so N6 would return "natural split" and §7 "open". The plan's wording admits both readings (N2 and §7 are per class; N6 lists patterns including $T$). The owner resolved the ambiguity by adopting R1 (#914 comment 7437227008, owner `amaybaum`, 2026-12-05, about 11:29Z: "Adopt the per-class interpretation of the second stopping criterion. Record the per-pattern alternative as a scientific qualification."); the per-pattern outcome above is that qualification. The stop below is rendered under R1.

**Conditional on D1, the investigation stops and reports:** some native apparatus on the simple-cubic class acquires incompatible carrier information, for §5's access modes and carrier class, at $q=2$ and, conditional on the chosen group, at the odd primes examined; the acquisition is by selection on the apparatus's own current-slice records at three earlier ticks (P2), which is conditioning (supplied knowledge), not physically acquired memory; the ledger does not force the restriction there; a restriction would be a new premise, judged under §A.29 and not proposed. This does not claim that every observer acquires incompatible information. No further layouts, graphs, coefficients, value groups, rule variants or apparatus models are searched under this plan.

***

## Common objects [A]

Coordinates per site (previous, current) $=(p,c)$; one step $p'=c$, $c'=Lc-p$, $L=L^{\mathsf T}$ the unit simple-cubic adjacency (no self-term). Functionals are rows $f=(f_p|f_c)$; $\omega(f,f')=f_p\cdot f'_c-f_c\cdot f'_p$, preserved by pullback iff $L=L^{\mathsf T}$ (AW-MR5). $U_{-2}=-I$, $U_{-1}=0$, $U_0=I$, $U_{k+1}=LU_k-U_{k-1}$; $p_k:=(U_k)_{oo}$; $W_n:=(L^n)_{oo}$. Records are current values $u_j(t)$. In the frame of tick $t_k$ the current value of $o$ at $t_k-s$ is
$$w_s^{(o)}=\big((U_{s-1})_{o\cdot}\,\big|\,-(U_{s-2})_{o\cdot}\big)\qquad(s\ge0),$$
by the backward recursion $u(t-1)=Lu(t)-u(t+1)$ with $w_0=c_o$, $w_1=p_o$. $K$ is the span of the record functionals (uniform measure, linear records); $K_\Sigma(t_k)$ is the subspace of $K$ supported on $\Sigma$ in this frame.

**Input table (all nodes).**

| Input | N1 | N2 | N3 | N4 | N5 |
|---|---|---|---|---|---|
| linear (xiii), symmetric unit $L$, no self-term | ledger | ledger | ledger | ledger | ledger |
| layout | simple cubic (x) | simple cubic; chain as comparison | simple cubic | simple cubic | simple cubic |
| $q$ | 2 native; odd conditional on $\mathbb Z_q$ | same | same | same | same |
| measure | (iv), conditioned | same | same | same | same |
| contact | always-on (S-C1) | same | same | same | same |
| setting / selection | P2 on current slices at ticks $-2..0$ (D1-forced); slice: chosen, conclusion slice-neutral | history convention (chosen) or P2 heralds (D1-forced) | P2 on $O\cup M$ current slice at $t_k-3$ | P2 heralds, current slices, ticks $t_k-3..t_k-1$ | as N4 |
| read access at $t_k$ | current slice | current slice; both-slice variant stated | both slices (declared) / current slice | current slice | current slice |
| retention | $M$ native, one tick; heralds | convention or heralds | native memory $M\subset R$ | heralds | heralds |
| $\Sigma$ (fixed first) | $\{c\}$ | per class, below | $\{n\}$ | $\{n\}$; E-sites within distance 2 of $o$ | $\{n\}$ |
| SA-1(a′), (b), (c), E-iso, decoupling, known $s$ | none | none | none | none | none |

"Slice-neutral": each non-isotropy below holds with current-slice records, hence with any access reading more slots; it does not rest on a declared both-slice access. Isotropy that holds only for current-slice records rests on a declared current-slice access.

## N1. The both-slice counterexample as physical history

*Controls.* K1 green (integer coefficients; each tick symplectic). K2 green: HA's RC-A instance reproduced with $M$ equal to $m$'s own previous slot; PAD and SS-2 reproduced (below). K6 green (all functionals from the update).

*Postdiction, HA's instance [A from O].* $u_m(1)=u_c(0)+\sum_{l\in N(m)\setminus c}u_l(0)-v_m(0)$ and $u_c(1)=u_m(0)+\sum_{l\in N(c)\setminus m}u_l(0)-v_c(0)$; with $(v_m,u_m)(0)$ set and $u_l(0)=v_l(1)$ read, $D=V=1$ (HA line 96). Current-slice rewrite: $v_m(0)=u_m(-1)$, $v_l(1)=u_l(0)$, so every record is a current value at a tick in $\{-1,0,1\}$.

*Memory.* $M\in N(m)\setminus\{c\}$ (so $M\in O$). $u_M(0)=u_m(-1)+g_M$, $g_M:=\sum_{l\sim M,\,l\ne m}u_l(-1)-u_M(-2)$ (H1's form for $M$ as meter of $m$). PAD: if $u_M(-2)$ is uniform and independent, $u_M(0)$ is independent of $u_m(-1)$; reproduced. SS-2: $u_M(1)=\sum_{l\sim M}u_l(0)-u_M(-1)$ does not contain $u_m(-1)$ ($u_m(0)$ contains $u_M(-1)$, not $u_m(-1)$); the held value sits in $v_M(1)$, so a current-slice read of $M$ loses it at the next tick; reproduced. Without conditioning no functional of $M$'s configuration at a tick $t\ge0$ equals $u_m(-1)$: every nonzero combination of $M$'s two slots has nonzero coefficients on a shell of at least six sites at distance $t$ or $t+1$ from $M$ (shortest-walk counts are positive).

*Instance.* Select (P2) on $g_M$ (current slices of $M$ at $-2$ and of $N(M)\setminus m$ at $-1$; one slot per site), on $u_m(0)$, and on $u_l(0)$ for $l\in(N(m)\setminus c)\cup(N(c)\setminus m)$; read $u_m(1)$ ($O$) and $u_c(1)$ ($R_V$). Then $u_m(-1)=u_M(0)-g_M$, $u_c(0)=u_m(1)-\sum_{l\in N(m)\setminus c}u_l(0)+u_m(-1)$ ($D=1$), $v_c(0)=u_m(0)+\sum_{l\in N(c)\setminus m}u_l(0)-u_c(1)$ ($V=1$). Shifted by two ticks the selection ticks are $0..2$, within R-SEL's $h_0=2$ ("a witness under it is native"). Both-slice selections only enlarge $K$: slice-neutral.

*Verdict.* **Survives natively, conditional on D1**: native inputs, $D=V=1$, and $M$'s readiness ($g_M$, one functional, $\log_2q$ bits by PREP-R) uses no both-slice setting. Qualification: $M$ holds $u_m(-1)$ in its current slot for one tick; the value reaches the read tick through the tick-0 selection, or through a declared both-slice read of $M$ at tick 1. Physical retention alone does not carry it. "Fails" does not apply (with conditioning $M$ determines $u_m(-1)$).

| Row | N1 |
|---|---|
| Definiteness | not decided |
| Present ($K_\Sigma(1)$, single observer) | isotropic for every $\Sigma$ disjoint from $O$, on current-slice and on HA's both-slice access (both reduce to current values at ticks $-1..1$; Lemma AW-7) |
| Past ($\tau=0$) | non-isotropic across $O$ and $R_V$ (HA's $D=V=1$) |
| Preparation | $g_M$ and the tick-0 values by selection; cost $\le$ (number of selected values)$\,\log_2q$ |
| Quantum uncertainty | not decided |

*Classical.* RC-A sits with HIR-U for the carrier's past state under selection, not under physical retention; its present-state content at this horizon is isotropic.

## N2. Retained reads: closed form and per-class verdict

*Identities [A].* (a) $\omega(u_i(t_a),u_j(t_b))=(U_{\Delta-1})_{ij}$, $\Delta=t_b-t_a\ge0$, earlier first; on $O$, $+P_{\Delta-1}$. Proof: by invariance evaluate at $t_a=0$: $u_j(\Delta)=(-U_{\Delta-1}e_j|U_\Delta e_j)$, and $\omega((0|e_i),\cdot)=(U_{\Delta-1})_{ij}$. (b) The $\omega$-matrix of $x_O(t_i)$ against $x_O(t_j)$ is $E_OM^{t_i}J(M^{t_j})^{\mathsf T}E_O^{\mathsf T}=E_OJ(M^\Delta)^{\mathsf T}E_O^{\mathsf T}=J_OA_\Delta^{\mathsf T}$, using $M^{t_i}J(M^{t_i})^{\mathsf T}=J$ and $J$ block-diagonal by site. (c) The top-left block of the same product is $A_{t_i}J_OA_{t_j}^{\mathsf T}+B_{t_i}J_EB_{t_j}^{\mathsf T}$, so $B_{t_i}J_EB_{t_j}^{\mathsf T}=J_OA_\Delta^{\mathsf T}-A_{t_i}J_OA_{t_j}^{\mathsf T}$. Status: **proved** (each item). The Chebyshev identity $U_aU_{b-1}-U_{a-1}U_b=U_{b-a-1}$ (difference in $a$ vanishes since $U$'s commute; $a=0$ gives it) gives (a) also directly.

*Controls.* S-L7: (a) at $\Delta=0$ gives $U_{-1}=0$ (single-time current reads isotropic), at $\Delta=1$ gives $1$ (S-L7's consecutive-read bracket); green. K3: for $L\ne L^{\mathsf T}$ (and the A1-C C3 copy-only step, $L_{mc}=k$, $L_{cm}=0$), $\omega(u_i(1),u_j(1))=L_{ij}-L_{ji}\ne0$, so (a) fails at $\Delta=0$ and invariance fails; green. Consistency (not independent): (c) at $i=j$ is PUR-N1; single site, PUR-FH pairs $(1,2)=1+5=6$, $(2,3)=1-25=-24$, $(1,4)=5+73=78$ reproduced.

*Present-row bracket [A].* For a single site $o$, $\Sigma\subseteq$ complement of $o$: elements of $K_\Sigma(t_k)$ have zero $o$-part, so $K_\Sigma(t_k)\subseteq\mathrm{span}\{w_s|_E\}$, with equality for $\Sigma\supseteq$ the cone when $\{0,1\}\subseteq S$. For $s>s'$:
$$\beta(s,s'):=\omega(w_s|_E,w_{s'}|_E)=p_{s-s'-1}-p_{s-2}p_{s'-1}+p_{s-1}p_{s'-2}.$$
Simple cubic: $p_0=1,p_2=5,p_4=73,p_6=1445$, odd $p_k=0$; $\beta(3,2)=6$, $\beta(4,3)=-24$, $\beta(5,2)=78$, $\beta(5,4)=366$, $\beta(6,3)=-360$, $\beta(6,5)=-5328$, $\beta(7,2)=1518$, $\beta(7,4)=7230$, $\beta(7,6)=105486$; same-parity pairs vanish (bipartite).

**Proposition S (single site, $q\mid6$) [A].** On $\mathbb Z^3$, on any region invariant under the point reflection through $o$ and the cyclic permutation of the axes about $o$, or containing $B_{\lfloor k/2\rfloor}(o)$ as an induced subgraph for the walks used: $W_n\equiv0\pmod 6$ for $n\ge1$. *Proof.* Step negation is a fixed-point-free involution on closed walks from $o$ (a step is never its own negative); the cyclic axis permutation generates a free $\mathbb Z_3$-action (no step is fixed). Hence $p_k=c_{k,0}+\sum_{j\ge1}c_{k,j}W_j\equiv U_k(0)$ mod 2 and mod 3, the values of an isolated vertex, for which every $E$-part vanishes; the bracket formula is a polynomial in the $p$'s, so $\beta\equiv0$. $\square$ *Consequences.* For $q\in\{2,3\}$ the single-site $K_\Sigma(t_k)$ is isotropic for every $T$, every $\Sigma$ and either slice access (both slots at $t$ are current values at $t-1,t$); the past row likewise (future offsets give the same polynomial form); PUR's two-time criterion $p_{t-1}^2-p_{t-2}p_t\equiv1$ holds at every $t$ and PUR-FH at every $t$. Over $\mathbb Z$ and for $q\ge5$, $\beta(3,2)=6\ne0$: **arithmetic**.

**Lemma AW-7 (three consecutive current values) [A].** For any $O$, any symmetric $L$, records that are current values at ticks in $[t_k-2,t_k]$, and $\Sigma\cap O=\emptyset$: $K_\Sigma(t_k)\subseteq\mathrm{span}\{p_x:x\in\Sigma\}$, isotropic over $\mathbb Z$. *Proof.* The $c$-parts of $w_0,w_1,w_2=(Le_o|-e_o)$ lie on $O$. $\square$ Both-slice reads at $\{t_k-1,t_k\}$ give current values at $t_k-2..t_k$, so the lemma holds under every slice access, and $K_\Sigma(t_k)$ is nonzero in general (dimension 2 for $O=\{o,o'\}$ adjacent). It is a bound on the span of $T$, not a slice-access restriction: the classes it covers become non-isotropic once records span four consecutive current values (Instances P, C).

**Instance P (adjacent pair) [A].** $O=\{o,o'\}$ adjacent, $\Sigma$ = sites of $E$ within distance 2 of $o$, records at $t_k-3..t_k$. $a=w_2^{(o)}+w_0^{(o)}-w_1^{(o')}=\sum_{l\sim o,l\ne o'}p_l$ and $b=w_3^{(o)}-5w_1^{(o)}+w_0^{(o')}=\big(\textstyle\sum_{|j-o|=2}(L^2)_{oj}p_j\,\big|\,-\sum_{l\sim o,l\ne o'}c_l\big)$ lie in $K_\Sigma(t_k)$ ($(L^2)_{oo'}=0$, no triangles); $\omega(a,b)=-5$. Non-isotropic at $q=2,3$ and every $q\ne5$. At $q=5$ and this $T$: $N=L_{OE}L_{OE}^{\mathsf T}=5I\equiv0$ (no common $E$-neighbours), and the brackets of the $a$'s and $b$'s are $0$, $-N$ and $\pm[L_{OO},N]$, all $\equiv0$: isotropic at this $T$, arithmetic ($-5$ over $\mathbb Z$); other $T$ at $q=5$ unchecked.

**Instance C (enclosing observer) [A].** $\Sigma=\{n\}$, $o\in N(n)$, $O=N(n)\cup N(o)\setminus\{n\}$ (11 sites; or $B_2(n)\setminus\{n\}$). Current-slice records: $o$ at $t_k-3..t_k$, $N(o)\setminus n$ at $t_k-2,t_k-1$, $N(n)$ at $t_k-1$. All neighbours of $o$ other than $n$ lie in $O$, so
$u_n(t_k-1)=u_o(t_k)+u_o(t_k-2)-\sum_{l\sim o,l\ne n}u_l(t_k-1)$, $u_n(t_k-2)=u_o(t_k-1)+u_o(t_k-3)-\sum_{l\sim o,l\ne n}u_l(t_k-2)$, $u_n(t_k)=\sum_{l\sim n}u_l(t_k-1)-u_n(t_k-2)$.
So $c_x=p_n=u_n(t_k-1)$ and $c_z=c_n=u_n(t_k)$ lie in $K_\Sigma(t_k)$, $\omega(c_z,c_x)=-1$ over $\mathbb Z$: $D_1=V_1=1$ at every $q$. **Structural non-isotropy.** The same algebra holds on the chain ($O=\{-1,1,2\}$, $n=0$). Past row: $u_n(t_k-2)$, $u_n(t_k-1)$ known, so $K_\Sigma(t_k-1)$ is non-isotropic as well (recorded only).

*Pressure test (single-site isotropy, favourable).* Every neighbour kept in $E$, uniform; no decoupling; the proof is on $K_\Sigma$ directly ($K$ itself holds both slots of $o$ and is non-isotropic, S-L7). The isotropy fails for $q\ge5$, over $\mathbb Z$, and on adding one adjacent site at $q=2,3$ (Instance P).

*Verdict per class (simple cubic).* Single site, $\Sigma$ = sites of $E$ within distance 2 of $o$, $q\in\{2,3\}$: **isotropic for every $T$** (both rows; arithmetic). Single site, same $\Sigma$, $q\ge5$: **non-isotropic for some $T$**. Adjacent pair, $q\ne5$: **non-isotropic for some $T$**. Enclosing observer, $\Sigma$ one cell: **non-isotropic for some $T$**, every $q$. Lemma AW-7 restricts $T$ and is not a class. *Note (single site, smaller $\Sigma$).* The $p$-coefficient of $w_s^{(o)}$ at each axial site $o\pm(s-1)e_i$ is $1$ (one shortest walk), and no $w_{s'}$ with $s'<s$ reaches distance $s-1$ in its $p$-part. So if $\Sigma$ contains no site $o\pm ke_i$ with $k\ge2$ (for instance $\Sigma\subseteq N(o)$), only $s\le2$ contributes and $\dim K_\Sigma\le1$ for every $T$ and every $q$: such classes are trivially structural. Examples: $\Sigma=\{n\}$, $n\sim o$, gives $K_\Sigma=\{0\}$; $\Sigma=N(o)$ gives $\mathrm{span}\{\sum_{l\sim o}p_l\}$. Proposition S's statement for every $\Sigma$ stands as a proposition.

| Row | N2 |
|---|---|
| Definiteness | not decided |
| Present | per class, as above |
| Past | single site, $q\in\{2,3\}$: isotropic for every $T$ (Prop. S); Instance C: non-isotropic at $\tau=t_k-1$ (recorded only) |
| Preparation | history convention (chosen) or P2 heralds (D1-forced), priced in N4 |
| Quantum uncertainty | not decided |

*Classical:* Instance C is HIR-U behaviour; the single-site class at $q\in\{2,3\}$ is EPI under retention, arithmetically.

## N3. Native memory: history versus direct (conditioning branch)

*Scope.* By PREP-R and RECF (not re-derived) a ready $M$ arises natively only by conditioning; without it, $K$ is a space of functionals of $O\cup M$ at one tick and $K_\Sigma(t_k)=\{0\}$ for $\Sigma$ disjoint (support), the PREP-R content. A corollary [A]: Instance C's herald values cannot all be held exactly in an unconditioned memory disjoint from $n$, since $O\cup M$ at $t_k$ would then determine $n$'s state at $t_k$. This branch is recorded, not classified (PLAN N3).

*Controls.* K1, K6 green; K2: PAD and SS-2 for a one-site ready $M$ with current-slice read reproduced in N1; green.

*Both-slice read.* $R=O\cup M=B_4(n)\setminus\{n\}$, selection on $R$'s current slice at $t_k-3$, read of both slots of $R$ at $t_k$. $w_3^{(o)}$, $o\in N(n)$: its $p$-part lies in $R$, its $c$-part is $-c_n$ plus $R$-terms, so $c_n\in K_\Sigma$; $w_3^{(j)}$, $j=n+2e_1$: $p$-coefficient $(L^2)_{jn}=1$ at $n$, all other terms in $R$, so $p_n\in K_\Sigma$. Conjugate pair exhibited; **rests on the declared both-slice read**; does not count for (I1).

*Current-slice read, same $R$, $\Sigma=\{n\}$.* $K=\mathrm{span}\{c_j(t_k),\,w_3^{(j)}:j\in R\}$. An element is $\sum_jb_jw_3^{(j)}+\sum_j\gamma_jc_j$ with $b$ supported on $R$; its $p$-part is $U_2b$, which no $c_j$ can cancel. If $b\ne0$, for generic $\theta$ let $x^*$ be the $\theta$-maximal point of $\mathrm{supp}\,b$ and $e_\theta$ the signed axis maximizing $\theta$; the unique maximal 2-walk puts $x^*+2e_\theta$ in $\mathrm{supp}\,U_2b$ with coefficient $b_{x^*}\ne0$ (the $-I$ term does not reach it). Support on $\{n\}$ requires that point to be $n$ for $\theta$ near $+e_1$ and near $-e_1$, so $n-2e_1$ and $n+2e_1$ are both in $\mathrm{supp}\,b$ and $n-2e_1$ has maximal first coordinate there, a contradiction. So $b=0$, and the element lies on $R\not\ni n$: $K_\Sigma(t_k)=\{0\}$. The same argument holds for one selection tick at any offset $s\ge2$ ($U_{s-1}$ has leading walk coefficient 1).

*Verdict.* **Excluded on this layout for $\Sigma=\{n\}$ ($K_\Sigma=\{0\}$), resting on the declared current-slice read**; with a declared both-slice read the pair is exhibited (above). Pressure test: the both-slice exhibit rests on a declared access, not on decoupling, terminality or a value of $q$. *Classical:* the both-slice exhibit is HIR-U under declared access; nothing native is placed in EPI here.

| Row | N3 |
|---|---|
| Present | non-isotropic on declared both-slice read; $\{0\}$ on current-slice read ($\Sigma=\{n\}$) |
| Past | not evaluated |
| Preparation | $R$'s tick-$(t_k-3)$ current slice by selection, $\le|R|\log_2q$ bits |
| Definiteness; quantum uncertainty | not decided |

## N4. Preparation and heralds

*Controls.* K1, K6 green. *(i)* With $s$ unknown, records at $T$ and selection on $O$'s earlier records as heralds, $K$ is the span of all record functionals and the conditioned law is uniform on a coset of its annihilator. Instances P and C with heralds at $t_k-3..t_k-1$ and the read at $t_k$ (ticks $0..2$ and $3$; within $h_0=2$): conjugate pair in $K_\Sigma(t_k)$. **Native route exhibited, conditional on D1** ($q$ odd also conditional on $\mathbb Z_q$). *(ii)* A linear herald (a linear function of $O$ or $M$ at a tick) intersects the coset with an affine hyperplane: the coset form is preserved and $K$ gains exactly that functional. Some nonlinear heralds leave it: at $q=2$, conditioning two independent uniform bits on $x\vee y=1$ gives support $\{01,10,11\}$, not a coset; $x\wedge y=1$ is nonlinear and gives the coset $\{11\}$. **Linear: proved; nonlinear: counterexample only.** *(iii)* PREP-R prices conditioning at $\log_2 1/\mu(E)=r\log_2q$, $r$ the rank of the selected functionals: Instance C $r\le18$; Instance P $r\le6$; N1's $g_M$ alone $\log_2q$. Class-A setting of $s$: D1-forced, $|s|\log_2q$; Theorem S's herald: chosen (H-AR, MP-0b or (V-ii-H), heralds, C-PM, (PT)) and determines the whole configuration (PUR §2.6(b)); visible past: H-PREP, open; separate memory: N3. Conditioning is not preparation (H-PREP open).

| Row | N4 |
|---|---|
| Present | non-isotropic for some native $T$ (Instances P, C), conditional on D1 |
| Past | non-isotropic (Instance C) |
| Preparation | by conditioning only; prices above |
| Definiteness; quantum uncertainty | not decided |

*Classical.* A heralded conjugate pair of the present state is HIR-U.

## N5. Disturbance under successive interactions

*Postdictions (K2) [A from O].* Under SA-1 with E-iso the four A1-law rows follow from H1 (record readable iff $g$ known; kick $k u_m$) as in HA line 88; A1-C C9 (registered record, then the kick through a fresh meter, sharp carrier) follows from the same identity. Both reproduced; green. K5 green: Spekkens toy bit, Z read records $z$ and shifts $x$ by a uniform $w$, X read records $x+w$ and shifts $z$ by a uniform $w'$, so $r_3=z+w'$ and $P(r_3=r_1)=1/q$; each known space is one-dimensional, isotropic.

*Instance [A].* Instance C read as successive contacts: meter $o$, carrier $n$, always-on. The record of $u_n(t_k-1)$ in $o$ is readable because $g=-u_o(t_k-2)+\sum_{l\sim o,l\ne n}u_l(t_k-1)$ is fixed by $O$'s own records; the carrier's update $h$-form $u_n(t_k)=u_o(t_k-1)+\sum_{l\sim n,l\ne o}u_l(t_k-1)-u_n(t_k-2)$ contains the kick $u_o(t_k-1)$ and the earlier record. $g$- and $h$-type functionals both lie in $K$; $D_1=V_1=1$ for $n$'s present state. No SA-1(a′), E-iso or supplied fresh meter. **Native C9, conditional on D1 (P2 heralds)**; under a history convention instead, C9 holds but rests on that chosen item. K7 green: point reflection about $o$ fixes each $w_s^{(o)}$ (Proposition S's involution), so the single-site brackets are invariant, as $\beta$'s dependence on the $p_k$ alone shows; point reflection through $n$ fixes $(p_n,c_n)$ and the bracket; $o\leftrightarrow o'$ leaves Instance P's $-5$ unchanged; $c\leftrightarrow m$ exchanges record and kick in the one-tick identity (HA K6).

| Row | N5 |
|---|---|
| Definiteness | not decided |
| Present | $D_1=V_1=1$: non-isotropic |
| Past | $u_n(t_k-2)$, $u_n(t_k-1)$ known: non-isotropic at $\tau=t_k-1$ (recorded only) |
| Preparation | no supplied meter or readiness; P2 heralds, $\le18\log_2q$ bits (PREP-R) |
| Quantum uncertainty | not decided |

*Classical.* After a read at $D_1=1$ the observer also knows the conjugate: preparation-and-verification that quantum theory excludes and HIR-U admits.

## N6. Regimes under one dynamics

*Patterns examined* ($T$; memory coupling; region; $\Sigma$; $q$ → verdict, basis).

| Pattern | Verdict |
|---|---|
| current values spanning $\le3$ consecutive ticks; none; any $O$; disjoint $\Sigma$; any $q$ | isotropic, structural, every slice access (AW-7); restricts $T$, not a class under R1 |
| any $T$; none; $\{o\}$; E within distance 2 of $o$; $q\in\{2,3\}$ | isotropic, arithmetic (Prop. S); $\Sigma$ with no axial site at distance $\ge2$: $\dim K_\Sigma\le1$, trivially structural |
| $t_k-3..t_k$; none; $\{o\}$; E within distance 2; $q\ge5$ | non-isotropic ($\beta=6$) |
| $t_k-3..t_k$; none; adjacent pair; E within distance 2 of $o$; $q\ne5$ | non-isotropic ($-5$); $q=5$: isotropic at this $T$, arithmetic; other $T$ unchecked |
| $t_k-3..t_k$; none; enclosing $O$ (11 sites); $\{n\}$; every $q$ | non-isotropic ($-1$ over $\mathbb Z$); heralds native, conditional on D1 |
| ticks $-2..1$; $M\in N(m)$, one tick; HA's $O$; $\{c\}$ | present isotropic (AW-7); past non-isotropic (two readers) |
| $\{t_k-3,t_k\}$; $M\subset B_4(n)\setminus n$; $\{n\}$ | non-isotropic on declared both-slice read; current-slice: $K_\Sigma=\{0\}$ |
| N5 successive contacts = Instance C | non-isotropic |
| K4: shift on 3-cell ring, reader cell 0, $\Sigma$ cell 1 | current-slice: $K\subseteq$ current coordinates, isotropic, structural, rests on declared current-slice access; both-slice: non-isotropic, declared |

*K4.* Applied to K4, the rule finds no non-isotropic native case and only declared isotropic cases: no "natural split"; **green**. *Verdict.* Non-isotropic native cases occur (Instances P, C; N5). Under R1 the native isotropic classes with nonzero knowledge beyond one dimension are the single-site classes at $q\in\{2,3\}$, which are arithmetic; Lemma AW-7 restricts $T$ and its classes are non-isotropic for some $T$; the null $K_\Sigma=\{0\}$ of unconditioned memory lies outside N3's conditioning branch. **"Arithmetic or declared only"** (R1). Under the per-pattern reading AW-7 is a native structurally isotropic case and the rule returns "natural split" (§7 verdict). *Classical:* no EPI regime is produced natively without an arithmetic coincidence or a declared access.

## Controls (all paper)

| Control | Result |
|---|---|
| K1 exactness | green: integer coefficients reduced mod prime $q$; each tick bijective and symplectic |
| K2 postdictions | green: S-L7 (three cases, N2), HA RC-A (N1), A1-law and C9 under SA-1 (N5), PAD and SS-2 (N1, N3); consistency: PUR-N1, PUR-FH $(1,2),(2,3),(1,4)$ |
| K3 reciprocity removed | green: (a) fails at $\Delta=0$ for $L\ne L^{\mathsf T}$ and copy-only |
| K4 classical countercontrol | green (N6) |
| K5 epistricted positive | green (N5) |
| K6 non-reproduction | green: every $K$, $K_\Sigma$, $D_1$, $V_1$ from the update rows |
| K7 symmetry | green (N5) |
| E-1 | not run (not authorized) |

## Productivity classification (§A.31)

| Finding | Class | Gem? | Reason |
|---|---|---|---|
| Instance C and P; N4(i); N5 native C9 | ELABORATING | yes | Extends S-L7's retention failure and A1-C C9 to a disjoint carrier's present state with neighbours carried and no readiness supplied; decides (I1); exact instance |
| Proposition S | NEW | yes | Single-site isotropy at $q\in\{2,3\}$ for every $T$ and both rows; the arithmetic is $W_n\equiv0$ mod the order 6 of a freely acting symmetry group; closes PUR G1(i) beyond $t=5$ and PUR-FH beyond $t=4$ on paper |
| Lemma AW-7 and N1's decision row | ELABORATING | borderline | HA-H4's $D=V=1$ concerns the carrier's tick-0 state with two readers; on the present row with one observer the same records are isotropic. AW-7 restricts $T$ (three consecutive current values) and is not a class verdict |
| N2 identities (a)–(c) | ELABORATING | no | Extend PUR-N1 and S-L7 to arbitrary separations; used as tools |
| N3 both-slice exhibit; unconditioned null | CONFIRMING | no | Declared access; PREP-R content |
| N3 current-slice exclusion for $\Sigma=\{n\}$ | ELABORATING | no | Extreme-walk argument on one layout; rests on declared access |
| N4(ii), (iii) | CONFIRMING | no | Coset algebra; PREP-R prices |

**Assumption-watch.** (AW-6) A claim about an observer's knowledge states which tick of the carrier it concerns: complementarity results about a carrier's state before the read (HA-H4) are past-row results. (AW-7) Present-state knowledge from retained or heralded reads changes character at four consecutive current values (Lemma AW-7 against Instance C); a horizon bound such as $h_0$ decides the outcome only together with the read tick.

## Invariant checkpoints

| Invariant | Checkpoint |
|---|---|
| no premise adopted; no slice or region rule imposed | input table; chosen items: history convention, slice-access declarations, $h_0$ bound |
| execution approved; no computation | authority above; E-1 unrun |
| decision rules unchanged | `git diff 8ca56766 -- PLAN.md` empty |
| verdicts over green controls | controls stated at each node and in the table |
| rows of §1 | row tables at N1–N5 |
| $\Sigma$ fixed first, never $E$ | input table |
| §A.34 | (I1) and (I2) decided separately; $K\Rightarrow K_\Sigma$ not used (Prop. S is proved on $K_\Sigma$) |
| §7 as written | verdict above, per $q$ |
| slice access, R-2R open | N7 not executed; nothing here decides them |
| diff scope; register | this file only |

## Off-`main` references (§A.42 item 8), re-traced

| Ref | Used by | Classification |
|---|---|---|
| Owner record #914 comment 7436717425 | authority | provenance; quoted above |
| Owner record #914 comment 7437227008 | resolution of the (I2) reading | provenance; quoted in the (I2) paragraph |
| PLAN.md (`8ca56766`, this branch) | decision rules | support off `main`; lands with this record |
| HA RESULT (`h-arch-plan-914-20261205/RESULT.md`, `b8267f8a`) | N1, N5 inputs | support off `main`, closed here by restating the tick identities and H1 |
| First unit RESULT (`b8267f8a`) | HIR-U | closed by PLAN §5's definition |
| PUR RESULT (`dad1345c`) | consistency checks; sources of $s$ | identity (c) re-proves PUR-N1 here; PUR-FH values used as consistency only |
| C-MENU RESULT (`797884d5`) | R-2R statement | provenance; K4's shift is stated in PLAN §8 |
| R-SEL D1 (`690275a73ac937f8ba1171a9e6a6a103b07636f0`, #1757, on `main`) | D1-forced inputs | support on `main`, identical to the cited `251c85b0`: every native verdict is conditional on D1. D1's items, quoted: "F1 finite records \| forced"; "F2 trace-out \| forced"; "F3 cone, finite $X$ \| forced, relative to (viii), (ix), (xiii)"; "F4 no joint read before contact \| forced, relative to (viii), (ix)"; "P1 class A \| forced (native)"; "P2 selection on records \| forced (native)"; "P2 bound $h_0=2$ \| chosen \| truncation; a witness under it is native". D1's C1/C2 rest on `CM/check_native_mechanism.py` of PR #1755 (`982cba20`, on `main`), and its Lemmas A–D are model-reviewed only |
| #1758 (`3e089db6`) | context | provenance |

## Not established

- Every [A] item, pending the independent result review the authorization requires.
- N3 with current-slice memory read for $\Sigma\ne\{n\}$ or other layouts; nonlinear heralds beyond the one counterexample; Instance P at $q=5$ for other $T$; multi-site isotropy at $q\in\{2,3\}$ beyond the patterns listed; $\mathbb Z^d$, $d\ne3$.
- Any conclusion using P2 or class A beyond D1's own status: D1's Lemmas A–D are model-reviewed only.
