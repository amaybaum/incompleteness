# PUR: result of the paper-only execution (N1, N2, N2b, N5; N3–N4 not run)

**Authority.** Owner decision record, #914 comment 7435271057, owner `amaybaum`, given in session on 2026-12-05 at about 08:55Z. The owner's instruction, quoted from that record:

> I adopt the proposed owner authorization in full.
>
> Approve paper-only execution of all four independently reviewed investigations in parallel:
>
> - H-ARCH at 45277fb3.
> - PUR at 27657ed6.
> - C-MENU at f833a84d.
> - GR at dbebc402.
>
> Retain all stated scientific qualifications and dependencies.
>
> Confirm the 2σ threshold for GR as a prospective observational-test criterion, not an empirical exclusion.
>
> Accept the BORN-SEL blocker at e16b7398. Retain the C1/C2 deferrals unchanged.
>
> Prepare the proposed book corrections for separate approval. Do not modify the manuscripts yet.
>
> Obtain one independent result review per investigation.
>
> Continue the existing merge queue independently.
>
> Introduce no new foundational premises. Maintain all existing scientific gates, holds and deferrals.
>
> Physical measurement sourcing remains NOT PASSED.
>
> Minimize unnecessary verification and procedural complexity.

Under this decision, the plan `PLAN.md` at `27657ed6` is executed on paper only. No computation was run, including the plan's bounded enumerations (C2 and the like). Every control in §6 of the plan is unrun and needs separate approval. No verdict that depends on an unrun control is rendered. No premise is proposed for adoption. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #914, PUR lane, as in `PLAN.md`. Unchanged.

**Review status.** Every argument below is exact algebra on paper and is **unreviewed** by an independent mathematical check. Its evidence layer is [A], a mathematical derivation on paper; there is no kernel or exhaustive check. The plan lists three inputs as [A] with model review only: the deterministic-channel consequence, Proposition P and Lemma A. None of them is used as a premise. Proposition P serves only as the list of hypotheses that N5 classifies.

***

## 0. Verdicts for the interfaces (H-ARCH reads this section)

Throughout this section, "two-time conditioning" means conditioning on $O$'s slots $s$ at time $0$ and $c$ at time $t$. "Full-history conditioning" also conditions on $O$'s configurations at times $1,\dots,t-1$ (§2.7).

| Node | Verdict | Layer | Depends on C2 |
|---|---|---|---|
| **N1** | The identity $B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}$ has a complete paper proof for every $t$, every region $O$ and every $q$, given $L=L^{\mathsf T}$. The conditioned law is uniform on a coset of $\ker B_t$. Statements about annihilators and dimensions are made for prime $q$. **"Proved" is not rendered:** the plan's rule requires control C2, which is unrun and needs separate approval. **"Fails" does not apply:** there is no counterexample, and hand instances agree with an independent direct bracket computation (§1.4). The stop rule is not triggered. | [A] | the verdict "proved" waits on C2 |
| **N2** | Symplecticity of $A_t$ is decided by three block conditions on $P_k=U_k(L)_{OO}$ (§2.1). On the unit-coefficient simple-cubic graph (ledger (x)), for a single-site observer:<br>• **$q=2$: from ledger posits, with the value group read from (xiii)'s displayed instance**, on $t\in\{2,3,4,5\}$;<br>• **$q=3$: conditional on the chosen value group $\mathbb Z_3$**, on $t\in\{2,3,4,5\}$.<br>The region is any finite region containing the induced $\ell_1$ ball of radius $\lfloor t/2\rfloor$ about $o$, or a torus of side greater than $t$. The result does not depend on the boundary shape beyond that (§2.3).<br>At $t=2$, for every layout, isotropy holds if and only if $L_{OE}L_{OE}^{\mathsf T}\equiv0\pmod q$. This is shown by a direct bracket, independent of N1. On the unit cubic graph this has coupled solutions only for $q\in\{2,3,5\}$, with $q=5$ conditional on the chosen group $\mathbb Z_5$. It has none for $q\ge7$, and none over the integers. Over the integers, or for $q\ge5$, a single site fails at $t=2,3$, as forecast. The favourable cases are arithmetic.<br>On the one-dimensional chain, a chosen layout that is not ledger (x), a single site is isotropic at every odd $t$ for every $q$. This case is structural. | [A] | $t=2$ (every layout) and single-site $t=3$: no. $t=4,5$, the iff criterion at $t\ge3$, and the chain results beyond single-site $t\le3$: yes |
| **G1(i)** | **Isotropic knowledge at $t\ge2$ holds under two-time conditioning on the native class of N2:** at $q=2$ from ledger posits, and at $q=3$ conditional on $\mathbb Z_3$. Every case carries the source of $s$, which is either chosen (a supplied ready site) or named with its hypotheses (§2.6). It also carries H-PREP for its preparation reading.<br>It is strictly stronger than S-L7, which concerns declared readouts and not an observer's own dynamics. It excludes a Lagrangian probe for a single-site observer on these classes (§2.5).<br>**Full-history conditioning** is a separate case. On the simple-cubic class at $q\in\{2,3\}$ it is hand-checked isotropic through $t=4$, with the $(3,4)$ pair resting on N1 (§2.7). Beyond $t=4$, and for locality, it is open. | [A] | $t\in\{2,3\}$: no. $t=4,5$ and the full-history $(3,4)$ pair: yes |
| **G1(ii)** | **The per-cell condition of SA-1(c) is not derived on any class.** It is excluded in three cases:<br>(a) at $t=2$ for every layout with $L_{OE}\neq0$, every symmetric $L$ and every prime $q$ (Proposition A);<br>(b) for a single site at the centre of a $G_o$-symmetric region of $\mathbb Z^3$: at every $t$ under two-time conditioning, and at $t\le5$ under full history (Proposition B);<br>(c) for a single site on the chain at every $t\ge2$ before wrap, under two-time conditioning (Proposition C).<br>The weaker variant, a single half-known cell, is excluded only by (b) and (c), not for multi-site layouts at $t=2$. Open: multi-site observers at $t\ge3$; single sites off-centre or in non-symmetric regions at $t\ge3$; other graphs. | [A] | no |
| N2b | Containment of the isotropic fragment in the epistricted theory follows from the definitions once isotropy holds, not from Prop. C(d). **Noncontextuality of the native fragment is open.** Restricting the effects coarsens the operational equivalences, so noncontextuality does not pass from the full theory to a fragment. It follows only under the closure conditions of §4. Native existence of PJM is open (N3). | [A] | — |
| N3, N4 | **Not run.** They need separately authorized computation. No verdict. | — | — |
| N5 | (P-a)–(P-c) are classified on the conditioned-law fragment. (P-d) is undecided (§5). No conclusion is drawn from Proposition P. | [A] | — |
| G2, G3 | **Not scored.** G2 needs N3. G3 needs N3 and a validated Proposition P. | — | — |

**Three distinctions.**
1. **Conditioning is not preparation.** Every statement in §1–§3 concerns conditional laws of the selected measure. Reading them as preparations is H-PREP, which is open and not adopted.
2. **Microscopic definiteness is not operational knowability.** In each realization, $e$ is definite. The observer's knowledge is a coset. Operational purity concerns cosets and effects, not microstates.
3. **A Spekkens-type restriction is not quantum mechanics.** At most, isotropy places a fragment inside an epistricted theory. That theory is stabilizer-equivalent at odd $q$, and at $q=2$ it is Spekkens' toy theory, not the qubit stabilizer theory. Whether a native fragment is noncontextual is a separate, open question (§4).

***

## 1. N1: the knowledge identity

### 1.1 Setting

Coordinates are taken site by site as (previous, current) $=(p_i,c_i)$, the phase-space form of ledger (xiii) in its linear instance, with $F(x)=Lx$. Take $J=\begin{pmatrix}0&I\\-I&0\end{pmatrix}$ in (prev block, cur block). One step is

$$M=\begin{pmatrix}0&I\\-I&L\end{pmatrix},\qquad MJM^{\mathsf T}=\begin{pmatrix}0&I\\-I&L-L^{\mathsf T}\end{pmatrix}.$$

So $M$ is symplectic if and only if $L=L^{\mathsf T}$ (AW-MR5, transposed convention). At $q=2$, $J$ is alternating and the statement holds verbatim. $J$ is block-diagonal in any split of sites $O\sqcup E$.

### 1.2 Proof of the identity

$M^tJ(M^t)^{\mathsf T}=J$. Reorder coordinates as $(O\text{-slots}\,|\,E\text{-slots})$ and write $M^t=\begin{pmatrix}A_t&B_t\\C_t&D_t\end{pmatrix}$ and $J=J_O\oplus J_E$. The top-left block gives $A_tJ_OA_t^{\mathsf T}+B_tJ_EB_t^{\mathsf T}=J_O$. $\square$

This is a matrix identity over any commutative ring. Its only hypothesis is $L=L^{\mathsf T}$, on a finite lattice of any shape.

### 1.3 The conditioned law

Under ledger (iv) on a finite representative, the selected measure is uniform on $\mathbb Z_q^{2\Lambda}$. Given $O=s$ at time $0$, the configuration $e$ of the rest is uniform. Conditioning further on $A_ts+B_te=c$ gives the uniform law on a coset of $\ker B_t$; the coset is nonempty exactly when $c-A_ts\in\mathrm{im}\,B_t$. For prime $q$:
- the functionals constant on the coset are exactly $\mathrm{row}(B_t)$, the **known space**;
- with $W_t=J_E\,\mathrm{row}(B_t)^{\mathsf T}$, one has $W_t^{\perp_\omega}=\ker B_t$, and $W_t$ is isotropic if and only if $B_tJ_EB_t^{\mathsf T}=0$;
- the coset is then coisotropic, and Lagrangian exactly when $\mathrm{rank}\,B_t=|E|$;
- the $A$-marginal of a probed region $A\subseteq E$ is uniform on the projected coset, whose annihilator is the space of known functionals supported on $A$.

Composite $q$ is out of scope (Main §3.2 Remark).

This section uses only linear algebra of the conditioned law, not the N1 identity. The direct brackets of §1.4, §2.2 and §2.7 rest on it alone.

### 1.4 Paper consistency checks (not controls)

For $|O|=1$, the identity reads $\{f_1,f_2\}_E=1-\det A_t$, with $f_1,f_2$ the $E$-parts of $x_o(t-1),x_o(t)$. The brackets below were computed both directly from the walk-count coefficients and from $\det A_t$ (§2.2).

| Instance | Direct bracket | $1-\det A_t$ |
|---|---|---|
| chain, $t=2$ | $2$ | $2$ |
| chain, $t=3$ | $0$ | $0$ |
| $\mathbb Z^3$, $t=2$ | $6$ | $6$ |
| $\mathbb Z^3$, $t=3$, region containing the radius-2 ball | $-6\cdot13+54=-24$ | $-24$ |

The $R\ge2$ entry uses $(U_3)_{o,n}=15-2=13$ and $\sum_{|j-o|_1=2}(L^2)_{oj}^2=(L^4)_{oo}-36=54$. Both need the radius-2 ball. On the radius-1 ball (the star) the direct coefficients are $(U_3)_{o,n}=4$ and $(L^2)_{on}=0$, and the bracket is $-6\cdot4=-24$. So the direct $t=3$ check holds for $R\ge1$.

These are hand instances, not C2. The countercontrol C3 has a paper counterpart. For non-symmetric $L$ the left side vanishes at $t=1$, while the right side is $\begin{pmatrix}0&0\\0&L_{OO}^{\mathsf T}-L_{OO}\end{pmatrix}$. The computational C3 remains unrun.

***

## 2. N2: native horizons

### 2.1 Closed form and criterion

Let $U_{-1}=0$, $U_0=I$ and $U_{k+1}=LU_k-U_{k-1}$. This is the Chebyshev-type closed form already recorded at `verification/programmes/oi-qm/reconstruction/phase1-post-a1-obstructions-20261127/REPORT.md` line 208. Induction gives

$$M^t=\begin{pmatrix}-U_{t-2}&U_{t-1}\\-U_{t-1}&U_t\end{pmatrix},\qquad A_t=\begin{pmatrix}-P_{t-2}&P_{t-1}\\-P_{t-1}&P_t\end{pmatrix},\quad P_k:=(U_k(L))_{OO}.$$

Each $P_k$ is symmetric. $A_t$ is symplectic if and only if

$$[P_{t-1},P_{t-2}]=0,\qquad [P_t,P_{t-1}]=0,\qquad P_{t-1}^2-P_{t-2}P_t=I\pmod q.$$

By N1, read in each direction, this criterion is equivalent to isotropy of the known space under two-time conditioning. The equivalence rests on N1 and so is subject to C2.

### 2.2 Reductions

**$t=2$, every layout and every symmetric $L$; direct, independent of N1.** Put $N=L_{OE}L_{OE}^{\mathsf T}$. The known space is spanned by:
- $f_o=x_o(1)|_E$, with $p$-part $0$ and $c$-part $L_{oE}$;
- $g_o=x_o(2)|_E$, with $p$-part $-L_{oE}$ and $c$-part $(L^2)_{oE}$.

With $\{r,r'\}=r_p\cdot r'_c-r_c\cdot r'_p$:

$$\{f_o,f_{o'}\}=0,\qquad \{f_o,g_{o'}\}=N_{oo'},$$
$$\{g_o,g_{o'}\}=\big((L^2)_{OE}L_{EO}-L_{OE}(L^2)_{EO}\big)_{oo'}=[L_{OO},N]_{oo'},$$

using $(L^2)_{OE}=L_{OO}L_{OE}+L_{OE}L_{EE}$. Hence the known space at $t=2$ is isotropic if and only if $N\equiv0\pmod q$, that is, the rows of $L_{OE}$ span a self-orthogonal code over $\mathbb F_q$. The same condition follows from §2.1.

**$|O|=1$.** The criterion reads $p_{t-1}^2-p_{t-2}p_t\equiv1$, with $p_k=U_k(L)_{oo}$. On a bipartite graph with no self-term (Substratum A4), $p_{\rm odd}=0$.

### 2.3 Classes

**Simple-cubic graph (ledger (x)), unit coefficients, single site.** In $\mathbb Z^3$:
- $p_0=1$, $p_2=5$, $p_4=73$, and the odd $p_k$ vanish;
- $\det A_t=-5,\,25,\,-365,\,5329$ for $t=2,3,4,5$.

Isotropy holds:
- at $t=2,3$ if and only if $q\in\{2,3\}$;
- at $t=4$ if and only if $q\in\{2,3,61\}$;
- at $t=5$ if and only if $q\in\{2,3,37\}$.

*Region.* $p_k$ depends only on closed walks of length at most $k$ from $o$. Such walks stay within the induced $\ell_1$ ball $B_{\lfloor k/2\rfloor}(o)=\{x:|x-o|_1\le\lfloor k/2\rfloor\}$, with induced edges. So the values hold on any finite lattice that contains $B_{\lfloor t/2\rfloor}(o)$ as an induced subgraph, and on a torus of side greater than $t$. On a bipartite region the odd $p_k$ vanish whatever the region. No boundary shape is chosen beyond this containment.

*Classification.*
- $q=2$: from ledger posits (viii), (x) and the linear instance of (xiii), with the value group and $F$, the unit nearest-neighbour sum, read from its displayed instance; together with A5, a named conditional assumption, and (iv) for the conditioned law.
- $q=3$: conditional on the chosen value group $\mathbb Z_3$, since (xiii) leaves the group open, with the same $F$.

No switching, terminal decoupling or E-iso is used.

**$t=2$ on the unit simple-cubic graph, all regions (direct).** $N_{oo}=\deg_E(o)\in\{0,\dots,6\}$, and $N_{oo'}$ is the number of common $E$-neighbours, at most $2$.
- $q=2$: every $\deg_E$ is even, and every common count is even.
- $q=3$ (chosen $\mathbb Z_3$): $\deg_E\in\{0,3,6\}$, and no two sites share an $E$-neighbour.
- $q=5$ (chosen $\mathbb Z_5$): $\deg_E\in\{0,5\}$, with no shared $E$-neighbours. Example: an adjacent pair.
- $q\ge7$: $L_{OE}=0$, so **no coupled layout is isotropic at $t=2$**.

Over the integers there is no coupled solution.

**One-dimensional chain (a chosen layout, not ledger (x)).** $U_k(L)\delta_0=\sum_{j\in\{-k,-k+2,\dots,k\}}\delta_j$, so $p_k=[k\text{ even}]$.
- **Single site.** $A_t=J$ at odd $t$, which gives isotropy for every $q$; $A_t=\mathrm{diag}(-1,1)$ at even $t$, which gives isotropy only for $q=2$. The single-site cases $t=2,3$ are direct. Beyond them the results rest on N1.
- **Two sites at separation $d$.** At odd $t$, isotropic if and only if $d\ge t$, for every $q$. At even $t$, isotropic if and only if $q=2$ and $d\ge t+1$. These rest on N1.
- **All separations $\ge t$, $t$ odd.** Sufficient for isotropy; this rests on N1.

On a ring of length $\ell$, the formulas hold while no image contributes, $U_k(L)_{ij}=\sum_mU_k(L_{\mathbb Z})_{i,j+m\ell}$. The N3 rings are left to N3 and C2.

### 2.4 Forecast

The forecast of the plan's §4, generic non-isotropy at $t\ge2$, holds over the integers and for $q\ge5$ at $t=2,3$. It fails on the simple-cubic class at $q=2$ and $q=3$, by an arithmetic coincidence ($2d=6\equiv0$). It fails structurally on the chain at odd $t$, where $A_t=J$ absorbs the bracket of the observer's two slots.

### 2.5 Pressure test (§A.31)

- **Retention and neighbours.** $A_t$ is the block of $O$'s own two slots across $t$ ticks, so retention is included. Every other neighbour is kept in $E$ and is uniform. The region condition is as in §2.3.
- **Non-vacuity.** At $t=2$ on $\mathbb Z^3$, $\mathrm{rank}\,B_2=2$.
- **Locality (two-time conditioning).** From a single site, $\dim\mathrm{row}(B_t)\le2$, so a Lagrangian probe needs $|A|\le2$.
  - $|A|=1$ needs a single-cell known functional, which Propositions B and C exclude.
  - $|A|=2$ needs the whole known space on two cells. On the chain, $f_2$ alone has support of at least $4$ cells; on $\mathbb Z^3$, the support is a union of $G_o$-orbits of at least $6$ cells.

  Hence **no probed region has a Lagrangian marginal from a single-site observer on these classes, under two-time conditioning.** Extremality in the operational quotient is weaker. It is not excluded and remains N3's question. Under full history the $\dim\le2$ bound does not hold, and locality there is open (§2.7).
- **Arithmetic origin.** On the simple-cubic class the result rests on the degeneracy of $\pm1$ and of $6$ modulo $2$ and $3$. It is not robust to changes of $q$.

### 2.6 The source of $s$ (assumption-watch, for H-ARCH)

**Two-time conditioning needs $s$.** Suppose the conditioning is on $c$ alone, with $s$ distributed by the measure. Then $P(e\mid c)\propto\#\{s:A_ts=c-B_te\}$. This count is $1$ for every $e$ whenever $A_t$ is invertible, and a symplectic $A_t$ is invertible. So every isotropic case of N2 gets its knowledge only from the correlation between a known $s$ and $c$. A single-site observer cannot hold $s$ in its two slots at $t\ge2$.

**The sources of $s$ named by the plan's §5, each carried as stated.**
- **(a) Supplied ready site.** Chosen.
- **(b) Heralding under Theorem S** (`oa-3-20261112/OA-3-REPORT-r4.md` N3). Its hypotheses are carried:
  - H-AR, three consecutive held sites, a finite ring of $L\ge4$ sites;
  - MP-0b or (V-ii-H); heralds and C-PM;
  - a measurement stage of at least $2(L-2)$;
  - (PT).

  Its setting is the ring of that report, not the simple-cubic class. A herald of that theorem determines the whole configuration, so conditioning on it leaves no unknown $E$. That is control C1's simplex regime, not a coset of $\ker B_t$. Using it as a source of $s$ alone needs a herald restricted to $O$, which Theorem S does not supply.
- **(c) A class-A setting in the sense of MR★ §S.3**, with the hypotheses stated there. Their compatibility with this conditioning is not examined here.
- **(d) The observer's visible past, read through H-PREP**, which is open.
- **(e) A separate memory region.** Under the free native update no slot is static (Substratum A4: no self-term). Whether a memory can hold $s$ without decoupling, which would be a chosen item, is **not proved either way**. A memory whose time-$t$ state is a known bijective function of $s$ alone is not excluded by this record.

The knowledge of every G1(i) case is conditional on one of (a)–(e). Under (d) the visible past also contains $x_o(1),\dots,x_o(t-1)$, which is the full-history case of §2.7.

### 2.7 Full-history conditioning (separate case)

Conditioning on $s$ and on $O$'s configurations at times $1,\dots,t$ gives the known space $\mathrm{span}\{x_o(k)|_E:1\le k\le t\}$ for a single site. Its dimension can reach $t$, and the bound of §2.5 does not apply.

On the simple-cubic class with $q\in\{2,3\}$, on a region containing the radius-2 ball:
- **Same-parity pairs.** On a bipartite graph with no self-term, $x_o(k)$ involves only $c_j$ with $|j-o|$ of parity $k$ and $p_j$ with $|j-o|$ of parity $k-1$. Those coordinates are pairwise non-conjugate, so pairs $(k,k')$ with $k\equiv k'\pmod 2$ bracket to $0$ (direct).
- **Opposite-parity pairs through $t=4$.**
  - $(1,2)=6$ and $(2,3)=-24$: direct (§1.4).
  - $(1,4)=-\sum_{n\sim o}1\cdot(-(U_3)_{on})=6\cdot13=78$: direct.
  - $(3,4)=1-\det A_4=366$: rests on N1.

  All four vanish modulo $2$ and modulo $3$.

So under full history the knowledge is isotropic through $t=4$ on this class. This is hand-checked and unreviewed, and the $(3,4)$ pair depends on C2. At $t=5$ (pairs $(2,5)$ and $(4,5)$) it is open, and locality under full history is open.

***

## 3. G1(ii): the per-cell condition

**Proposition A ($t=2$, every layout).** Let $q$ be prime and $L$ symmetric. If $K_2=\mathrm{row}(B_2)=\bigoplus_nK_n$ with each $K_n\subseteq\mathrm{span}(p_n,c_n)$ of dimension at most $1$, then $L_{OE}=0$.

*Proof.* $K_2\ni f_o$ (pure $c$-part $L_{oE}$) and $g_o$ ($p$-part $-L_{oE}$). Write $K_n=\mathrm{span}(\alpha_np_n+\beta_nc_n)$. Expanding $f_o$ gives, for each $n$ with $L_{on}\neq0$, $\lambda_n\beta_n=L_{on}$ and $\lambda_n\alpha_n=0$, so $\alpha_n=0$. Then $K_n$ cannot produce the $p_n$-coefficient $-L_{on}$ of $g_o$. $\square$

Proposition A excludes the full per-cell decomposition. It does not exclude a single half-known cell, that is, a single-cell functional in $K_2$, for multi-site layouts. Full-history conditioning adds nothing at $t=2$, since $x_o(1)$ is already in $K_2$.

**Proposition B (single site at a symmetric centre in $\mathbb Z^3$).** Let $o$ be the centre of a region invariant under the point group $G_o$ of order $48$: the induced $\ell_1$ ball $B_R(o)$ or a torus. Each $x_o(k)$ is a $G_o$-invariant functional of the initial data. So the known space is $G_o$-invariant under either conditioning, and so is its support. Every $G_o$-orbit in $\Lambda\setminus\{o\}$ has at least $6$ cells.
- Suppose the known space contains a nonzero functional supported on one cell $n$. Its $G_o$-images are known functionals supported on the at least $6$ distinct cells of the orbit of $n$. They are linearly independent, so $\dim\ge6$.
- A nonzero per-cell known space contains such a functional.
- Under two-time conditioning $\dim\le2<6$, so both are excluded at every $t$.
- Under full history $\dim\le t$, so both are excluded for $t\le5$. $\square$

**Proposition C (one-dimensional chain, single site, $2\le t<$ wrap, two-time conditioning).** The $c$-parts of $f_1=x_o(t-1)|_E$ and $f_2=x_o(t)|_E$ lie on offsets of opposite parity. In $af_1+bf_2$, the $c$-coefficients at $\pm1$ (if $b\neq0$) or at $\pm2$ (if $b=0\neq a$) come from one functional only. So every nonzero known functional is supported on at least two cells. $\square$

**Verdict G1(ii).** The per-cell condition is not proved on any class and is excluded in cases (a)–(c) of §0. The weaker single-half-known-cell variant is excluded only by Propositions B and C.

Open:
- multi-site observers at $t\ge3$;
- single sites off-centre or in non-symmetric regions at $t\ge3$;
- the chain under full history;
- graphs other than the simple-cubic graph and the chain.

**SA-1(c) is not derived on any class.** On the simple-cubic class the result is isotropic knowledge only.

***

## 4. N2b: reduction to existing results

(a) **Containment.** On a class where the criterion holds, each conditioned law is uniform on a coset of $W_t^{\perp_\omega}$ with $W_t$ isotropic (§1.3). This is the form of an epistemic state of the quadrature-epistricted theory, as MECH-1 records it from Spekkens arXiv:1409.5041 §V.A–B. The N3 effect class consists of a second observer's registered readouts, which are isotropic exactly when the criterion holds for that observer. Native reversible maps are affine symplectic (AW-MR5). So on such classes the fragment's states, effects and reversible maps lie inside the epistricted theory at odd $q$, and inside Spekkens' toy theory (arXiv:quant-ph/0401052) at $q=2$. This follows from the definitions. **It does not follow from Prop. C(d)**, whose SA-1 hypothesis includes SA-1(c), which is not met (§3).

(b) **Items.**

| Item | Class | Reason |
|---|---|---|
| PJM in the native fragment | does not follow; open | Prop. C(d) does not apply. Whether conditioning yields PJM is N3, which is unrun. §2.5 excludes a Lagrangian probe from single-site two-time knowledge, but not extremality in the quotient. |
| N4(a) native reversible maps | open | Containment bounds them by the affine symplectic maps. Which are induced natively is N4, which is unrun. |
| N4(b) transitivity | open on the fragment | The full affine symplectic group is transitive on Lagrangian cosets. The native subset is undetermined. |
| N4(c) same-marginal connection on $B$ | open | Not established for the native fragment. |
| Noncontextuality of the native fragment | open; follows only under the closure conditions below | Containment does not carry it. Restricting effects enlarges the set of operationally equivalent preparation pairs, and a noncontextual model of the full theory need not assign equal ontic distributions to the new pairs. So generalized noncontextuality is not inherited by fragments. |

*Closure conditions (sketch, unreviewed).* Suppose the admitted effects are the coarse-grainings of the joint readout of a subspace $R$ of functionals, so that operational equivalence of preparations is equality of the joint $R$-readout law. Suppose also that the model is taken on the quotient by $R^{\perp}$, by twirling over translations in $R^{\perp}$, which the effects do not see. Then operationally equivalent preparations have equal ontic distributions, giving preparation noncontextuality. Measurement noncontextuality needs a further argument, for example that the admitted preparations separate the points of the quotient. Neither condition is shown for the native effect class, whose readouts need not be jointly measurable.

All verdicts carry H-PREP.

***

## 5. N5: hypotheses of Proposition P on the conditioned-law fragment

The admitted preparations are the conditioned laws of N1 on a fixed finite layout.

| Hypothesis | Without convex closure | With convex closure |
|---|---|---|
| (P-a) convexity | fails: a finite set of coset laws | holds |
| (P-b) two distinct states | holds whenever two pairs $(s,c)$ give different cosets, for example whenever $B_t\neq0$ | holds |
| (P-c) countably many systems and pure states | holds (finite) | holds |
| (P-d) marginal maps | undecided: no subsystem fragment, meaning admitted preparations and effects of a part with a marginal map onto them, is defined here. Projection of a coset law is a coset law (§1.3), but that alone does not define the subsystem's fragment. | undecided |

Open question: does purification of the non-convex admitted set differ from CDP purification of its convex hull? It needs N3's fragment. No conclusion is drawn from Proposition P, which is not independently validated (§A.46 item 7).

***

## 6. Answer to the motivating question (conditional on H-PREP; partial)

- **Whether PJM arises from reversible native dynamics:** not determined, since N3 is unrun.
- **What would make a preparation operationally pure:** the candidate is a Lagrangian coset in a probed region, together with an effect class that does not resolve points inside it. On a nonempty native class at $t\ge2$, native two-time conditioning gives isotropic knowledge. That knowledge is conditional on a source of $s$ (§2.6). It has no per-cell structure at $t=2$ for any layout, and no Lagrangian probe for single-site observers. On the classes treated, the locality and independence content of SA-1(c) is not supplied.
- **Origin of the marginal randomness:** the conditioned law is a law over a definite but unknown $e$. Any marginal randomness is ignorance of the initial configuration that the observer cannot resolve. That is the hidden-information-recovery side of #1758 Q2, cited as context and not as support.

***

## 7. Controls and evidence

| Control | Status |
|---|---|
| C1 full classical access | not run; needs separate approval |
| C2 enumeration check of N1 | not run; needs separate approval. N1's "proved" verdict, and every item marked as depending on C2 in §0 and §8, waits on it. |
| C3 non-symmetric countercontrol | not run; paper counterpart in §1.4 |
| C4 Spekkens two-bit positive control | not run; needs separate approval |
| C5 exact arithmetic | all arguments are exact; no floating-point quantity is used |

**Off-`main` references (§A.42 item 8).**
- #1758 RESULT (`research/purification-914-20261205` at `3e089db6`): provenance and context only. No claim here uses its content.
- Proposition P: only as the list classified in §5.
- On `main`: MECH-1, MR★ S-L7 and §S.3, AW-MR5, SA-1(c), OA-3 Theorem S, the phase-1 Chebyshev form and Main.
- The Spekkens statements are used as MECH-1 records them; there was no web access.

## 8. Gem classification (§A.31)

| Finding | Class | Depends on C2 |
|---|---|---|
| N1 identity and coset structure | ELABORATING (non-gem under §4) | "proved" verdict: yes |
| N2 criterion and $|O|=1$ determinant form | ELABORATING | yes |
| $t=2$ self-orthogonal-code criterion (direct), and no coupled $t=2$ layout for $q\ge7$ on the unit cubic graph | NEW | no |
| Single-site isotropy at $t\in\{2,3\}$ on the simple-cubic class: $q=2$ from ledger posits (displayed instance); $q=3$ conditional on $\mathbb Z_3$; two-time conditioning; source of $s$ per §2.6 | **NEW** (G1(i) gem, borderline on robustness) | no |
| The same at $t\in\{4,5\}$ | NEW, borderline | yes |
| Full-history isotropy through $t=4$ on the same class | NEW, borderline; open beyond $t=4$ and for locality | the $(3,4)$ pair: yes |
| Chain: single site isotropic at every odd $t$, every $q$; pairs at separation $d\ge t$ (chosen layout) | NEW | single site $t\le3$: no; the rest: yes |
| Per-cell exclusions (Propositions A–C) | **NEW** (G1(ii): route closed on the stated classes) | no |
| No Lagrangian probe from single-site two-time knowledge (§2.5) | CONFIRMING/ELABORATING: a class-specific exclusion | no |
| Two-time knowledge needs a known $s$ (§2.6) | ELABORATING; assumption-watch for H-ARCH | no |
| N2b containment; noncontextuality of the fragment open | CONFIRMING (containment) | — |

One pass was made, so the fixed point of §A.31 is not reached. Every item is unreviewed by an independent mathematical check, and needs one before any use as a premise.
