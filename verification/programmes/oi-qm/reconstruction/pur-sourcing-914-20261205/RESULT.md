# PUR: result of the paper-only execution (N1, N2, N2b, N5; N3–N4 not run)

**Authority.** Owner decision #914 comment 7435271057 (owner `amaybaum`, 2026-12-05, about 08:55Z): paper-only execution of the plan `PLAN.md` at `27657ed6`, with its stated qualifications. That decision authorizes no computation, including the plan's bounded enumerations (C2 and the like), and no foundational premise. No computation was run. Every control in §6 of the plan is unrun and needs separate approval. No verdict that depends on an unrun control is rendered. No premise is proposed for adoption. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #914, PUR lane, as in `PLAN.md`. Unchanged.

**Review status.** Every argument below is exact algebra on paper by the author of this record and is **unreviewed**: evidence layer [A] (mathematical derivation on paper), not independently reviewed, and no kernel or exhaustive check. Inputs that the plan lists as [A] with model review only (the deterministic-channel consequence, Proposition P, Lemma A) are not used as premises. Proposition P is used only for the classification that N5 records.

***

## 0. Verdicts for the interfaces (H-ARCH reads this section)

| Node | Verdict | Layer |
|---|---|---|
| **N1** | The identity $B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}$ has a complete paper proof for every horizon $t$, every region $O$ and every $q$, given a symmetric coupling ($L=L^{\mathsf T}$). The conditioned law is uniform on a coset of $\ker B_t$, the annihilator of $\mathrm{row}(B_t)$; the annihilator and dimension statements are stated for prime $q$. The plan-rule verdict **"proved" is not rendered**, because control C2 (exhaustive enumeration) is unrun and needs separate approval. **"Fails" does not apply:** there is no counterexample, and three hand instances agree with an independent direct bracket computation (§1.4). The stop rule is not triggered. | [A], unreviewed |
| **N2** | **"From ledger posits on class $K$", with $K$ nonempty at $t\ge2$.** $K$ is a single-site observer in the simple-cubic reference graph (ledger (x); a finite ball of radius $R$ with $t\le 2R+1$), unit nearest-neighbour coefficients as in (xiii)'s displayed instance, $q\in\{2,3\}$, and $t\in\{2,3,4,5\}$; $q=2$ is Main's displayed instance. The full criterion (§2.1) is three block conditions. At $t=2$ it reduces to $L_{OE}L_{OE}^{\mathsf T}\equiv0\pmod q$ for every layout; on the unit-coefficient simple-cubic graph this criterion has a coupled solution only for $q\in\{2,3,5\}$, and for $q\ge7$ none. Over the integers, or for $q\ge5$, a single site fails at $t=2,3$, as forecast. The favourable cases are arithmetic: the coordination number $6$ vanishes mod $2$ and mod $3$. On the one-dimensional chain, a chosen layout that is not ledger (x), a single site is isotropic at every odd $t$ for every $q$. This case is structural, not arithmetic. | [A], unreviewed |
| **G1(i)** | **Isotropic knowledge at $t\ge2$ holds on a nonempty native class**, the $K$ of N2. On its subclass $t\in\{2,3\}$ it is established by a direct bracket computation that does not use the N1 identity, so it does not depend on C2. At $t=4,5$ it rests on the N1 identity and so is subject to C2. It is strictly stronger than S-L7: S-L7 concerns declared readouts, while this concerns the observer's own dynamics. It contradicts the reading "two consecutive ticks give non-isotropic knowledge" for observers whose own slots absorb the bracket. The isotropy is non-local: no probed region has Lagrangian known functionals from a single-site observer (§2.5). The conditioning uses a retained record of $s$; without it the observer learns nothing (§2.6). | [A], unreviewed |
| **G1(ii)** | **The per-cell condition of SA-1(c) is not derived, and is proved impossible** in three cases: (a) at $t=2$, for every layout with $L_{OE}\neq0$, every symmetric $L$ and every prime $q$; (b) at every $t\ge1$ for a single-site observer at the centre of a symmetric region of the simple-cubic graph; (c) at every $t\ge2$ for a single site on the one-dimensional chain (before wrap). It is open for multi-site observers at $t\ge3$. **SA-1(c) is not derived on any class.** | [A], unreviewed |
| N2b | The isotropic native fragment lies inside the quadrature-epistricted theory by definition, not by Prop. C(d), which concerns the SA-1 class. Hence its outcomes are noncontextual, and stabilizer-equivalent at odd $q$. A PJM or N4 outcome inside it would be confirming, not a gem. Native existence of PJM: open (N3). | [A] with the literature as recorded in MECH-1 |
| N3, N4 | **Not run.** They need separately authorized computation. No verdict. | — |
| N5 | (P-a)–(P-d) are classified on the conditioned-law fragment (§5). No conclusion is drawn from Proposition P, which is not independently validated. | [A], unreviewed |
| G2, G3 | **Not scored.** G2 needs N3; G3 needs N3 and a validated Proposition P. | — |

**Three distinctions.**
1. **Conditioning is not preparation.** Every statement in §1–§2 is about conditional laws of the selected measure. Reading them as preparations is H-PREP, which is open and not adopted.
2. **Microscopic definiteness is not operational knowability.** In each realization, $e$ is definite. The observer's knowledge is a coset, and operational purity concerns cosets and effects, not microstates.
3. **A Spekkens-type restriction is not quantum mechanics.** At most, isotropy places a fragment inside an epistricted theory. That theory is noncontextual: stabilizer-equivalent at odd $q$, and at $q=2$ Spekkens' toy theory, which is not the qubit stabilizer theory.

***

## 1. N1: the knowledge identity

### 1.1 Setting

Coordinates are taken site by site as (previous, current) $=(p_i,c_i)$, the phase-space form of ledger (xiii) in its linear instance. Let $L$ be the coupling matrix, so that $F(x)=Lx$, and let $J=\begin{pmatrix}0&I\\-I&0\end{pmatrix}$ in (prev block, cur block). One step is

$$M=\begin{pmatrix}0&I\\-I&L\end{pmatrix},\qquad MJM^{\mathsf T}=\begin{pmatrix}0&I\\-I&L-L^{\mathsf T}\end{pmatrix}.$$

So $M$ is symplectic if and only if $L=L^{\mathsf T}$, which is AW-MR5 in the transposed convention. At $q=2$, $J\equiv J^{\mathsf T}$ mod 2 and has zero diagonal, so it is alternating, and the statement holds verbatim. $J$ is block-diagonal in any split of sites $O\sqcup E$, because it pairs only $p_i$ with $c_i$.

### 1.2 Proof of the identity

$M^t$ is a product of symplectic matrices, so $M^tJ(M^t)^{\mathsf T}=J$. Reorder the coordinates as $(O\text{-slots}\,|\,E\text{-slots})$ and write $M^t=\begin{pmatrix}A_t&B_t\\C_t&D_t\end{pmatrix}$ and $J=J_O\oplus J_E$. The top-left block of $M^tJ(M^t)^{\mathsf T}$ is $A_tJ_OA_t^{\mathsf T}+B_tJ_EB_t^{\mathsf T}$, and it equals $J_O$. $\square$

The identity is a matrix identity over any commutative ring, so over every $\mathbb Z_q$. Its only hypothesis is $L=L^{\mathsf T}$, which is needed for $M$ to be symplectic. Regions, horizons and finite lattices are arbitrary; the lattice is finite, as with the measure on a finite ball.

### 1.3 The conditioned law

Under ledger (iv) on a finite representative, the selected measure is uniform on $\mathbb Z_q^{2\Lambda}$. Conditioned on $O$'s slots being $s$ at time $0$, $e$ is uniform on $\mathbb Z_q^{2|E|}$, because a uniform law on a product is a product. Conditioning further on $A_ts+B_te=c$ gives the uniform law on $\{e:B_te=c-A_ts\}$. This set is nonempty exactly when $c-A_ts\in\mathrm{im}\,B_t$, and it is then a coset of $\ker B_t$. For prime $q$ the linear functionals constant on the coset are exactly $\mathrm{row}(B_t)$, and $\ker B_t=\mathrm{row}(B_t)^{\circ}$.

For the symplectic-complement claims of the plan's §3, put $W_t=J_E\,\mathrm{row}(B_t)^{\mathsf T}$. For $w=J_Er^{\mathsf T}$:
- $w^{\mathsf T}J_Ee=rJ_E^{\mathsf T}J_Ee=re$, so $W_t^{\perp_\omega}=\ker B_t$;
- $(J_Er^{\mathsf T})^{\mathsf T}J_E(J_Er'^{\mathsf T})=rJ_Er'^{\mathsf T}$, so $W_t$ is isotropic if and only if $B_tJ_EB_t^{\mathsf T}=0$.

The coset is then coisotropic. It is Lagrangian if and only if, in addition, $\mathrm{rank}\,B_t=|E|$, which needs $|E|\le2|O|$. The $A$-marginal of a probed region $A\subseteq E$ is uniform on the projection of the coset. The annihilator of that projection is the space of known functionals supported on $A$. The matrix identity and the coset statement hold over every $\mathbb Z_q$; the annihilator and dimension statements are stated for prime $q$, and composite $q$ is out of scope (Main §3.2 Remark).

### 1.4 Paper consistency checks (not controls)

For $|O|=1$, a $2\times2$ matrix satisfies $AJA^{\mathsf T}=\det(A)\,J$, so the identity reads $\{f_1,f_2\}_E=1-\det A_t$, where $f_1,f_2$ are the $E$-parts of $x_o(t-1),x_o(t)$. Each bracket below was computed twice:
- directly, from the walk-count coefficients of $f_1,f_2$ (bracket $r_p\cdot r'_c-r_c\cdot r'_p$);
- from $\det A_t$ (§2.2).

| Instance | Direct bracket | $1-\det A_t$ |
|---|---|---|
| chain, $t=2$ | $2$ | $1-(-1)=2$ |
| chain, $t=3$ | $0$ | $1-1=0$ |
| $\mathbb Z^3$, $t=2$ | $6$ | $1-(-5)=6$ |
| $\mathbb Z^3$, $t=3$ | $-6\cdot13+54=-24$ | $1-25=-24$ |

At $\mathbb Z^3$, $t=3$ the direct route uses $(U_3)_{o,n}=(L^3)_{on}-2L_{on}=15-2=13$ at each of the six neighbours, and $\sum_{|j-o|_1=2}(L^2)_{oj}^2=(L^4)_{oo}-(L^2)_{oo}^2=90-36=54$. The two routes use different data and agree.

These are hand instances, not C2. C2 enumerates supports by running the dynamics and is unrun. The countercontrol C3 has a paper counterpart. For non-symmetric $L$, $B_1$ reads only $E$'s current slice, so the left side vanishes at $t=1$, while the right side is $\begin{pmatrix}0&0\\0&L_{OO}^{\mathsf T}-L_{OO}\end{pmatrix}$. So the hypothesis $L=L^{\mathsf T}$ cannot be dropped. The computational C3 remains unrun.

***

## 2. N2: native horizons

### 2.1 Closed form and criterion

Let $U_{-1}=0$, $U_0=I$ and $U_{k+1}=LU_k-U_{k-1}$ (Chebyshev polynomials of the second kind in $L$). Induction on $M^{t+1}=M\cdot M^t$ gives

$$M^t=\begin{pmatrix}-U_{t-2}&U_{t-1}\\-U_{t-1}&U_t\end{pmatrix},\qquad A_t=\begin{pmatrix}-P_{t-2}&P_{t-1}\\-P_{t-1}&P_t\end{pmatrix},\quad P_k:=(U_k(L))_{OO}.$$

Each $P_k$ is symmetric. A block matrix $\begin{pmatrix}a&b\\c&d\end{pmatrix}$ is symplectic if and only if $ab^{\mathsf T}=ba^{\mathsf T}$, $cd^{\mathsf T}=dc^{\mathsf T}$ and $ad^{\mathsf T}-bc^{\mathsf T}=I$. So:

> **Criterion.** $A_t$ is symplectic, equivalently (N1) the knowledge at horizon $t$ is isotropic, if and only if
> $$[P_{t-1},P_{t-2}]=0,\qquad [P_t,P_{t-1}]=0,\qquad P_{t-1}^2-P_{t-2}P_t=I\pmod q.$$

For $O=\Lambda$ these conditions are the Cassini identity $U_{t-1}^2-U_{t-2}U_t=I$. For a proper $O$, the restriction to $OO$ does not commute with products, and that is where they can fail. The direction "$A_t$ symplectic ⇒ isotropic" and its converse both follow from the N1 identity, read in each direction (§A.34): the right side vanishes exactly when $A_tJ_OA_t^{\mathsf T}=J_O$.

### 2.2 Reductions

- **$t=2$, every layout and every symmetric $L$.** Here $P_0=I$, $P_1=L_{OO}$ and $P_2=L_{OO}^2+L_{OE}L_{OE}^{\mathsf T}-I$. The conditions reduce to
  $$L_{OE}L_{OE}^{\mathsf T}\equiv0\pmod q,$$
  that is, the rows of the boundary coupling span a self-orthogonal code over $\mathbb F_q$. The second condition is then automatic.
- **$|O|=1$, every $t$.** The criterion is $\det A_t=p_{t-1}^2-p_{t-2}p_t\equiv1\pmod q$, where $p_k=U_k(L)_{oo}$. On a bipartite graph with no self-term (Substratum A4), $p_{\rm odd}=0$. Then $\det A_t=p_{t-1}^2$ for odd $t$, and $\det A_t=-p_{t-2}p_t$ for even $t$.

### 2.3 Classes

**(K) Simple-cubic reference graph (ledger (x)), unit coefficients, single site.** Closed walks give $(L^2)_{oo}=6$ and $(L^4)_{oo}=12d^2-6d=90$, so
- $p_0=1$, $p_2=5$, $p_4=73$, and the odd $p_k$ vanish;
- $\det A_2=-5$, $\det A_3=25$, $\det A_4=-365$, $\det A_5=5329$.

Isotropy ($1-\det\equiv0$) holds:
- at $t=2,3$ if and only if $q\mid6$ or $q\mid24$, that is, $q\in\{2,3\}$;
- at $t=4$ if and only if $q\mid366=2\cdot3\cdot61$;
- at $t=5$ if and only if $q\mid5328=2^4\cdot3^2\cdot37$.

On a finite ball $B_R(o)$, $(L^j)_{oo}$ equals its $\mathbb Z^3$ value for $j\le2R+1$, because a closed walk of length $j$ reaches $\ell_1$-distance at most $\lfloor j/2\rfloor$. So the class holds for $t\le2R+1$.

**$t=2$ on the simple-cubic graph, all regions, unit coefficients.** The $(o,o)$ entry of $L_{OE}L_{OE}^{\mathsf T}$ is $\deg_E(o)\in\{0,\dots,6\}$. The $(o,o')$ entry is the number of common $E$-neighbours, which is at most $2$. Hence:
- $q=2$: every $\deg_E(o)$ is even, and every common count is even;
- $q=3$: $\deg_E\in\{0,3,6\}$, and no two sites of $O$ share an $E$-neighbour;
- $q=5$: $\deg_E\in\{0,5\}$, and no two sites share an $E$-neighbour. Example: an adjacent pair, $L_{OE}L_{OE}^{\mathsf T}=\mathrm{diag}(5,5)$;
- $q\ge7$: $\deg_E\equiv0$ forces $L_{OE}=0$. **No coupled layout is isotropic at $t=2$.**

Over the integers no coupled layout is isotropic at $t=2$, because the diagonal entries are positive.

**(K₁) One-dimensional chain (a chosen layout, not ledger (x)).** By induction $U_k(L)\delta_0=\sum_{j\in\{-k,-k+2,\dots,k\}}\delta_j$, so $p_k=[k\text{ even}]$.
- **Single site.** $A_t=J$ for odd $t$ and $A_t=\mathrm{diag}(-1,1)$ for even $t$. Isotropic at every odd $t$ for every $q$, and at every $t$ for $q=2$.
- **Two sites at separation $d$.** At odd $t$, isotropic if and only if $d\ge t$, for every $q$. At even $t$, isotropic if and only if $q=2$ and $d\ge t+1$.
- **Any number of sites with all separations $\ge t$, $t$ odd.** Then $P_{t-1}=I$ and $P_{t-2}=0$, so the knowledge is isotropic. This is sufficient; necessity is not proved for three or more sites.

These hold before boundary effects. On a ring of length $\ell$, $U_k(L)_{ij}=\sum_{m\in\mathbb Z}U_k(L_{\mathbb Z})_{i,j+m\ell}$, and the formulas hold while no image contributes. For a single site this means $t<\ell$. The specific rings of the N3 class are left to N3 and C2.

### 2.4 Classification under the plan's rule and the forecast

- **Classification.** "From ledger posits on class $K$." Symplecticity of $A_t$ on $K$ uses (viii), (x), the linear instance of (xiii) with $F$ the unit nearest-neighbour sum read from its displayed instance, A5 (a named conditional assumption) and the finite ball. No switching, terminal decoupling or E-iso is used. For $q=3$ (and $q=5$ at $t=2$) the value group is a choice that (xiii) leaves open; $q=2$ is the displayed instance. The one-dimensional results are "conditional on chosen item: one-dimensional layout".
- **Forecast.** The forecast in §4 of the plan, generic non-isotropy at $t\ge2$, holds over the integers and for $q\ge5$ at $t=2,3$. It fails on $K$ at Main's own $q=2$, by an arithmetic coincidence ($2d=6\equiv0$). It also fails structurally on the one-dimensional chain at odd $t$: there $A_t=J$ absorbs the whole bracket of the observer's two slots, so the two-tick readouts of S-L7 do not transfer to an observer's own dynamics.

### 2.5 Pressure test of the favourable outcome (§A.31)

- **Retention.** $A_t$ is the block of $O$'s own two slots across $t$ ticks, so retention is included. Every other neighbour is kept in $E$ and is uniform. The measure is on a finite ball, with the range stated in §2.3.
- **Non-vacuity.** At $\mathbb Z^3$, $t=2$, $f_1=\sum_{n\sim o}c_n$, and $f_2$ carries $-\sum_{n\sim o}p_n$. So $\mathrm{rank}\,B_2=2$, and the isotropy is not the trivial rank-one case.
- **Locality, which fails.** A Lagrangian $A$-marginal needs $|A|$ independent known functionals supported in $A$. From a single site $\dim\mathrm{row}(B_t)\le2$, so $|A|\le2$. The case $|A|=1$ needs a known functional supported on one cell, which §3 excludes (Propositions B and C). The case $|A|=2$ needs the whole known space supported on two cells. But on the chain $f_2$ alone has support of at least $4$ cells for $t\ge2$, and on $\mathbb Z^3$ the support of the known space is a union of $G_o$-orbits of at least $6$ cells (§3). So **no probed region has a Lagrangian marginal from a single-site observer on these classes.** The isotropy is global, produced by mod-$q$ cancellation over many cells, and supplies no knowledge-balanced cell. Extremality in the operational quotient is a weaker condition, decided with respect to the N3 effect class. It is not excluded by this argument and remains N3's question.
- **Arithmetic origin.** On $K$ the result holds because $\pm1$ and the coordination number $6$ degenerate mod $2$ and mod $3$. It is real within the model, but it is not robust to $q$.

### 2.6 Hidden assumption: the record of $s$ (assumption-watch, for H-ARCH)

Suppose the conditioning is on the present configuration $c$ alone, with $s$ distributed by the measure. Then $P(e\mid c)\propto\#\{s:A_ts=c-B_te\}$. Whenever $A_t$ is invertible this count is $1$ for every $e$, so $e$ stays uniform and the observer learns nothing about $E$. A symplectic $A_t$ is always invertible. Hence every isotropic case of N2 obtains its knowledge only from the two-time conditioning, through the correlation between a retained $s$ and $c$. A single-site observer cannot hold $s$ in its two slots at $t\ge2$. The record of $s$ is therefore either:
- the observer's visible past, read through H-PREP; or
- a separate memory, which under the free native update has no static slot (no self-term) and so needs decoupling, a chosen item whose availability is H-ARCH's question.

This sharpens the plan's statement that "both times are read through H-PREP": the isotropic knowledge exists only relative to a record of $s$ that N1–N2 do not supply.

***

## 3. G1(ii): the per-cell condition

**Proposition A ($t=2$, every layout).** Let $q$ be prime and $L$ symmetric. If the known-functional space $K_2=\mathrm{row}(B_2)$ is per-cell in the sense of the plan's §3, that is $K_2=\bigoplus_nK_n$ with each $K_n\subseteq\mathrm{span}(p_n,c_n)$ of dimension at most $1$, then $L_{OE}=0$.

*Proof.* For each $o\in O$, $K_2$ contains $f_o=x_o(1)|_E=\sum_nL_{on}c_n$ and $g_o=x_o(2)|_E$, whose $p$-part is $-\sum_nL_{on}p_n$; the latter enters through $x_n(1)\ni -p_n$. Write $K_n=\mathrm{span}(\alpha_np_n+\beta_nc_n)$. Expanding $f_o$ in this basis gives, for each $n$ with $L_{on}\neq0$, $\lambda_n\beta_n=L_{on}$ and $\lambda_n\alpha_n=0$. Hence $\lambda_n\neq0$ and $\alpha_n=0$. Then the $p_n$-coefficient $-L_{on}$ of $g_o$ cannot be produced by $K_n$, which is a contradiction unless $L_{on}=0$. $\square$

**Proposition B (single site at a symmetric centre in $\mathbb Z^3$, every $t$).** Let $o$ be the centre of a region invariant under the point group $G_o$ (order $48$), such as an $\ell_1$ ball or a torus. Then $x_o(t)$ and $x_o(t-1)$ are $G_o$-invariant functionals of the initial data, because the dynamics commutes with lattice automorphisms. So $K_t$ is $G_o$-invariant, and so is its support. Every $G_o$-orbit in $\Lambda\setminus\{o\}$ has at least $6$ elements. A per-cell $K_t$ has support of exactly $\dim K_t\le2$ cells. Hence $K_t=0$, and then no half-known cell is supplied. $\square$

**Proposition C (one-dimensional chain, single site, $2\le t<$ wrap).** Write $f_1=x_o(t-1)|_E$ and $f_2=x_o(t)|_E$. Their $c$-parts lie on offsets of opposite parity: $S_{t-1}\setminus\{0\}$ and $S_t\setminus\{0\}$. In $af_1+bf_2$, the $c$-coefficients at the two symmetric offsets of smallest modulus of the relevant parity, either $\pm1$ or $\pm2$, come from one functional only. So every nonzero combination is supported on at least two cells. $\square$

**Verdict G1(ii).** The per-cell condition is not proved on any class. It is excluded:
- at $t=2$ for every coupled layout (Proposition A);
- at every $t$ for symmetric single-site observers on $\mathbb Z^3$ (Proposition B), which covers $K$;
- on the chain for single sites at every $t\ge2$ (Proposition C).

It is open for multi-site observers at $t\ge3$, where Proposition A's use of $x_o(1)$ is unavailable, since $O$ retains only its two current slots. **SA-1(c) is not derived on any class**; on $K$ the result is stated as isotropic knowledge only.

***

## 4. N2b: reduction to existing results

(a) **The fragment lies in the epistricted theory.** On a class where the N2 criterion holds, each conditioned law is uniform on a coset of $W_t^{\perp_\omega}$ with $W_t$ isotropic (§1.3). This is the form of a valid epistemic state of the quadrature-epistricted theory, as recorded in MECH-1 from Spekkens arXiv:1409.5041 §V.A–B: pure when $W_t$ is Lagrangian, mixed otherwise. The N3 effect class consists of the readouts a second observer registers, the rows of its own $B$ block. That class is isotropic exactly when the criterion holds for the second observer, by the same identity. Native reversible maps are affine symplectic (AW-MR5). So on such classes the fragment is a subtheory of the epistricted theory at odd $q$, and of Spekkens' toy theory (arXiv:quant-ph/0401052) at $q=2$.

This containment follows from the definitions once isotropy holds. **It does not follow from Prop. C(d)**, whose hypothesis is SA-1, including SA-1(c), which G1(ii) shows is not met here.

(b) **Items.**

| Item | Class | Reason |
|---|---|---|
| PJM in the native fragment | does not follow; open | Prop. C(d) does not apply (SA-1(c) not met). Containment gives only that any PJM found is an epistricted (stabilizer-type at odd $q$) PJM. Whether conditioning produces one is N3, which is unrun. §2.5 excludes a Lagrangian probe from single-site knowledge but not extremality in the quotient. |
| N4(a) native reversible maps | open | Containment bounds them by affine symplectic maps. Which are induced natively on the fragment is N4, which is unrun. |
| N4(b) transitivity | open on the fragment | The full affine symplectic group is transitive on Lagrangian cosets (Witt's theorem with translations); the native subset is undetermined. |
| N4(c) same-marginal connection on $B$ | open | Not established here for the native fragment, and not taken from the literature on this record's reading. |
| N5 noncontextuality consequence | follows (conditional) | Any fragment inside the epistricted theory inherits its noncontextual phase-space model (MECH-1's reading of 1409.5041), and is stabilizer-equivalent at odd $q$. |

All verdicts carry H-PREP. Under the plan's §4, any G2 or G3 outcome on an isotropic native class would be confirming, not a gem.

***

## 5. N5: hypotheses of Proposition P on the conditioned-law fragment

The admitted preparations are the conditioned laws of N1 on a fixed finite layout.

| Hypothesis | Without convex closure | With convex closure |
|---|---|---|
| (P-a) convexity | fails: a finite set of coset laws | holds |
| (P-b) two distinct states | holds whenever two pairs $(s,c)$ give different cosets, for example whenever $B_t\neq0$ | holds |
| (P-c) countably many systems and pure states | holds (finite) | holds |
| (P-d) marginal maps | holds: the projection of a coset law is a coset law (§1.3) | holds |

Purification of the non-convex admitted set differs from CDP purification of its convex hull. This is the plan's own question, and it is undecided here, because it needs N3's fragment. No conclusion is drawn from Proposition P, which is not independently validated (§A.46 item 7).

***

## 6. Answer to the motivating question (conditional on H-PREP; partial)

- **Whether PJM arises from reversible native dynamics:** not determined. N3 is unrun.
- **What would make a preparation operationally pure:** the candidate is a Lagrangian coset in a probed region, together with an effect class that does not resolve points inside it. Native conditioning gives isotropic knowledge on a nonempty native class at $t\ge2$. It gives no per-cell structure at $t=2$ for any layout, and no Lagrangian probe for single-site observers. The locality and independence content of SA-1(c), not its isotropy, is the part native conditioning fails to supply on the classes treated.
- **Origin of the marginal randomness:** the conditioned law is a law over a definite but unknown $e$. Any marginal randomness on these classes is ignorance of the initial configuration that the observer cannot resolve. That is the hidden-information-recovery side of #1758 Q2, which is cited as context and not used as support here.

***

## 7. Controls and evidence

| Control | Status |
|---|---|
| C1 full classical access | not run; needs separate approval |
| C2 enumeration check of N1 | not run; needs separate approval. N1's "proved" verdict is withheld on it. |
| C3 non-symmetric countercontrol | not run; paper counterpart in §1.4 |
| C4 Spekkens two-bit positive control | not run; needs separate approval |
| C5 exact arithmetic | all arguments here are exact; no floating-point quantity is used |

**Off-`main` references (§A.42 item 8).**
- #1758 RESULT (`research/purification-914-20261205` at `3e089db6`): provenance and context only. No claim here uses its content.
- Prop. P: used only as the list of hypotheses classified in §5.
- MECH-1, MR★ S-L7, AW-MR5, SA-1(c) and Main are on `main`.
- The Spekkens statements are used as MECH-1 records them. There was no web access.

## 8. Gem classification (§A.31)

| Finding | Class | Note |
|---|---|---|
| N1 identity and coset structure | ELABORATING (non-gem under §4) | It restates a consequence of symplecticity. |
| N2 criterion; $t=2$ self-orthogonal-code form; $|O|=1$ determinant form | ELABORATING | It makes the identity checkable for any layout. |
| Isotropy at $t\ge2$ on native class $K$ at $q\in\{2,3\}$, and the emptiness of coupled $t=2$ layouts for $q\ge7$ | **NEW** (G1(i) gem, borderline on robustness) | It contradicts the forecast at Main's $q=2$. Its origin is arithmetic. |
| Chain: single site isotropic at every odd $t$, every $q$; pairs at separation $d\ge t$ | NEW, on a chosen layout | Structural, not arithmetic. |
| Per-cell impossibility (Propositions A–C) | **NEW** (G1(ii): route closed on the stated classes) | SA-1(c) is not obtainable by native conditioning at $t=2$, or for symmetric single sites at any $t$. |
| Isotropy without locality (§2.5) | NEW; assumption-watch | "Knowledge balance" is not the load-bearing content of SA-1(c); locality and independence are. |
| Knowledge needs a retained record of $s$ (§2.6) | NEW; assumption-watch for H-ARCH | With an invertible $A_t$ and no record of $s$, the observer learns nothing. |
| N2b containment in the epistricted theory | CONFIRMING | Any G2 or G3 outcome on these classes is confirming. |

There was one pass; the fixed point of §A.31 (three to four passes without a NEW finding) is not reached. Every item above is unreviewed and needs independent review before any use as a premise.
