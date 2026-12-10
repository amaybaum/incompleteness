# Uniform native offsets and the readable characteristic exchange on the F3 reference ring (#873): result

**Label (PLAN §6, first match): R-BLIND-READABLE, A = {−8, −6} (equivalently {−8, −4}), for the relative flux decoded jointly at the three cuts of K.** Decoded cut by cut, the declared record decodes a two-dimensional subspace of 𝒲 at −6|−5 with no added pair, and the label is the same under that reading; at −5|−4 the record alone decodes span{L1}, whose flux there is identically zero on the support. On the 32-site 𝔽₃ reference ring, conditional on linearity of the ring rule, the offset-blind space 𝒲 has dimension 4. Every nonzero element of 𝒲 registers the prepared rows at the frozen cuts (Sil = {0}) and sees the localized offset at the frozen edge cuts (Vnull = {0}). With the declared record plus ideal cut-0 pairs at A, a fixed decoder determines the relative flux of every element of 𝒲 at the three frozen cuts on the S7 support (Dec = 𝒲). For the two ℓ-mover basis elements a single pair, {−6} or {−4}, suffices.

**Separate items.** H-COUPLED for O-U; H-BLIND for O-K and O-λ. H-SUBTRACTABLE under 𝒜_abs, with A = {−6} or {−4}. Under 𝒜_C (conditional, A5-LINEAR-AFFINE §6 Q1) H's relative exchange collides for every set of added pairs.

No premise is adopted. G3-B stays open, G3-C stays gated and SEL stays open. **Physical measurement sourcing remains NOT PASSED.**

## 0. Header

- **Plan.** `PLAN.md` in this directory (SHA-256 `b8a14b4636d11d52fea611aae951090fe3b901a80e15a322b183e82060a8ef21`), with `PLAN-REVIEW.md` (SHA-256 `8ff5b2a2be8303f06cdbd1d7c3e8730e12d1f6189db86791a0d64e6aff656768`), preregistered at `6405457a9ce75d44b21788a0a618980dbde93675` (PR #1868). Executed as written.
- **Authorization.** Executed under the owner's execution decision: `amaybaum`, 2026-12-10, replied "Approved" adopting decision item A, recorded at #914 comment 7578003806: "Approve execution of all nine independently accepted plans within their exact reviewed digests, hypotheses, resource limits and acceptance criteria … Start the following seven investigations immediately and concurrently: … Gravity. … Require one independent result review per investigation."
- **Re-pin.** The plan's base was `main` at `38e84603`, with the predecessor result off `main` at `5cbbb949`. The predecessor landed on `main` before execution (#1859), and this result is re-pinned to `main` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b`. `GRAVITY-EXCHANGE-NEXT-RESULT.md` there is byte-identical to the version at `5cbbb949`. GR line numbers :342, :356 and :582 hold at the re-pinned base.
- **Support layer.** Every statement below is a paper derivation, by exact arithmetic in 𝔽₃ and real linear algebra on finite function tables. No computation is relied on.
- **Budget.** One writer. Total execution time about 25 minutes, within the 90-minute cap. The replay (S1–S4) and open-content (S5–S7) times were not recorded separately. C9 NOT-RUN: the plan runs it only if the execution decision names it, and the decision quoted above does not name it.
- **Stops.** None fired. No offset class, block, cut, lift, branch, selection principle or mover width beyond §4 was needed. The A2(ii) limit question was not reached. No physical access was assumed.

## 1. Controls

| Control | Status | Where |
| --- | --- | --- |
| C1 replay | PASS | §3, S1 |
| C2 superposition | PASS (exact; conditional on linearity) | §3, S2 |
| P1 planted negative (H at x = −u) | PASS | §3, S3 |
| P2 planted positive (n(m_{j+1} − m_j)) | PASS | §3, S3 |
| P3 planted negative (n(m_j)·n(m_{j+1})) | PASS | §3, S3 |
| C4 trivial offsets | PASS | §3, S3 |
| C5 K-TRIV | PASS | §3, S3 |
| C6 localized offset | PASS (completed for V₁ and V₂, all eight (a,b) ≠ (0,0), both preparations, frozen cuts) | §4, S6 |
| C7 reflected donor | PASS | §4, S5 |
| C8 comparator | PASS (completed) | §5, S8 |
| C9 exact cross-check | NOT-RUN (not named by the execution decision) | Header |

No control is red or vacuous, so labels are issued.

## 2. Objects and conventions

All field arithmetic is in 𝔽₃; densities are real-valued. The state before one update is $(p,c)$ on the 32-ring with $p'_j=c_j$, $c'_j=c_{j-1}+c_{j+1}-p_j$. The characteristic fields are $r_j=c_j-p_{j+1}$ and $\ell_j=c_j-p_{j-1}$.

**Prepared support at cut 0** (COMMON-F3-INTERFACE-NEXT-RESULT, `main`). The previous slice is blank, $p=0$. The current slice is

$$
c=\sum_{i\in J}d_ie_i+k_-(e_{-5}-e_{-7})+k_+(e_5-e_7),\qquad J=\{\pm2,\pm4,\pm6,\pm8\},\ d\in\{0,1\}^8,\ k_\pm\in\mathbb F_3 .
$$

So $r_j=\ell_j=c_j$, and on sites $-9,\dots,-1$ write $\kappa=k_-$:

| site | −9 | −8 | −7 | −6 | −5 | −4 | −3 | −2 | −1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $c_j$ | 0 | $d_{-8}$ | $-\kappa$ | $d_{-6}$ | $\kappa$ | $d_{-4}$ | 0 | $d_{-2}$ | 0 |

For contact $j$, $q_j=d_{j-1}+d_{j+1}$ and $s(j)=d_{j-3}+d_{j-1}+d_{j+1}+d_{j+3}$ in 𝔽₃ (the predecessor's notation; $q_j$ is COMMON-F3-INTERFACE-NEXT-RESULT's $r_j$, renamed to avoid the mover symbol). The declared contact pairs at $j=\pm5$ are $(0,k_j)$, $(q_j,0)$, $(0,s(j))$, $(s(j),0)$ at cuts 0, 2, 3, 4, and the target pairs at site 0 are $(0,s(-5)+s(5))$ at cuts 8 and 10.

R4 is the predecessor's four rows, $(\kappa,d_{-8},d_{-6},d_{-4})$ = (0,0,0,0), (1,0,0,0), (1,0,1,0), (1,0,0,1), with every other donor blank and $k_+=0$. The reflected donor control has $d_6=1$ only and $\kappa=1$.

**Mover-width-2 fluxes.** Under the plan's anchor convention, a width-2 density of the form $f(m_{j+1}-m_j)$ has rightward flux across $k\mid k+1$

$$
F_k=f_r(\Delta r_k)-f_\ell(\Delta\ell_{k+1}),\qquad \Delta r_k:=r_k-r_{k-1},\quad \Delta\ell_{k+1}:=\ell_{k+2}-\ell_{k+1}.
$$

Since $\Delta r_k=(c_k-c_{k-1})-(p_{k+1}-p_k)$ and $\Delta\ell_{k+1}=(c_{k+2}-c_{k+1})-(p_{k+1}-p_k)$, $F_k$ reads the pairs at sites $k-1,\dots,k+2$.

**Basis of 𝒲.** For each mover, the functions $f$ on $\mathbb F_3$ with $f(0)=0$, with basis $\delta_1=1[\Delta=1]$ and $\delta_2=1[\Delta=2]$ (S3). A general element is $(\alpha_1,\alpha_2,\beta_1,\beta_2)$ with $f_r=\alpha_1\delta_1+\alpha_2\delta_2$ and $f_\ell=\beta_1\delta_1+\beta_2\delta_2$. The basis elements are R1, R2 (r-mover) and L1, L2 (ℓ-mover). The domain-wall counter $n(\Delta m)$ is $\delta_1+\delta_2$, and the signed variant $\langle\Delta m\rangle$ is $\delta_1-\delta_2$. The normalization $f(0)=0$ fixes the representative modulo constants. Constants change no relative flux.

## 3. Replay (S1–S4)

**S1 (C1).** Substituting the rule gives $r'_j=c'_j-p'_{j+1}=c_{j-1}-p_j=r_{j-1}$ and $\ell'_j=c_{j+1}-p_j=\ell_{j+1}$. With $H_V=\sum_{j\in V}(n(r_j)+n(\ell_j))$ and $F_j=n(r_j)-n(\ell_{j+1})$, $H'_V-H_V=F_{a-1}-F_b$ for $V=[a,b]$. At $B=0$, on the four rows, $(F_{-6},F_{-5},H_{\{-5\}},H'_{\{-5\}})$ = (0,0,0,0), (−1,1,2,0), (0,1,2,1), (−1,0,2,1), and continuity holds row by row ($-2=-1-1$, $-1=0-1$, $-1=-1-0$). This reproduces the predecessor table. **C1 PASS.**

The same translation argument gives transport for every local density: the r-window anchored at $j$ at the next cut holds the values of the window anchored at $j-1$, and the ℓ-window anchored at $j$ holds those anchored at $j+1$. So every $G$ in $\mathcal S_1\oplus\mathcal S_2$ obeys a pointwise continuity law with the §2 flux. Transport is a property of the dynamics, and offset sensitivity is a property of the readout.

**S2 (C2, offset classes, O-V edges).**
- *Kernel.* $(r,\ell)=0$ requires $c_j=p_{j+1}=p_{j-1}$ for all $j$. On the even ring of 32 sites this is $p_j=a'$ (j even), $b'$ (j odd), with $c_j=b'$ (j even), $a'$ (j odd). This is O-K, of dimension 2, so the map has rank 62.
- *Image.* $r_j-\ell_j=p_{j-1}-p_{j+1}$, whose sums over even $j$ and over odd $j$ telescope to zero. These two constraints are independent and give the full 62-dimensional image. A uniform $(r,\ell)=(u,v)$ needs $16(u-v)=u-v=0$, so O-U is $r=\ell=u\cdot\mathbf 1$, $u\in\mathbb F_3$. Its (p,c) states are the nine uniform states $(a,b)$, with $u=b-a$.
- *Native orbits.* Uniform $(a,b)\mapsto(b,2b-a)\mapsto(2b-a,a)\mapsto(a,b)$: period 3 for $a\ne b$, fixed for $a=b$, with $u$ invariant. Staggered $(a',b')\mapsto(b',a')$: period 2, with $(r,\ell)=0$ throughout. Both classes are invariant under the update.
- *C2.* The update $M(p,c)=(c,Ac-p)$ is 𝔽₃-linear, so $M^t(s+B)=M^ts+M^tB$ pointwise for every $s$ and every offset, O-V included. This uses linearity only as the conditional model assumption (#873 c.7441359325; A5 retired as a universal posit, #1049, #1692). **C2 PASS.**
- *O-V edges.* For $p_j=a$, $c_j=b$ on $V=[L,R]$ and zero elsewhere, with $u=b-a$:
  - $r_{L-1}=-a$, $r_j=u$ for $L\le j\le R-1$, $r_R=b$, and $r=0$ elsewhere;
  - $\ell_L=b$, $\ell_j=u$ for $L+1\le j\le R$, $\ell_{R+1}=-a$, and $\ell=0$ elsewhere.

  For V₁ = [−7,−3] this gives $r_{-8}=-a$, $r_{-7..-4}=u$, $r_{-3}=b$, $\ell_{-7}=b$, $\ell_{-6..-3}=u$, $\ell_{-2}=-a$. For V₂ = [−8,−2] it gives $r_{-9}=-a$, $r_{-8..-3}=u$, $r_{-2}=b$, $\ell_{-8}=b$, $\ell_{-7..-2}=u$, $\ell_{-1}=-a$. The edges differ from a uniform $u$-block at the two edge sites of each mover.

**S3 (the blind space; P1–P3, C4, C5).** For an O-U offset, $F_k[s+B]$ evaluates $G_r$ and $G_\ell$ on windows shifted by $u\mathbf 1$. The r-window and the ℓ-window at one cut occupy disjoint coordinates of $(r,\ell)$, and the image constraints are two global sums, so the windows are independent free variables. Blindness therefore holds for each mover separately: with $g(x)=G(x)-G(0)$, it is $g(x+u\mathbf 1)=g(x)+g(u\mathbf 1)$ for all windows $x$ and all $u$. Applying this three times gives $3g(u\mathbf 1)=0$, so $g(u\mathbf 1)=0$, and $g$ is invariant under the diagonal shift. Conversely, every diagonal-invariant $g$ is blind.
- Mover width 1: $g(x+u)=g(x)$ for all $u$, so $G$ is constant (A3-T torsion form).
- Mover width 2: $G=\text{const}+f(m_{j+1}-m_j)$.
- *Classes.* If $f(\Delta)=\gamma+h(x_2)-h(x_1)$ with $x_2=x_1+\Delta$, then summing over $x_1\in\mathbb F_3$ gives $3f(\Delta)=3\gamma$, so $f$ is constant. So every nonconstant $f(\Delta)$ is nontrivial modulo constants and coboundaries, and distinct normalized $f$ give distinct classes. A class has a blind representative exactly when it is the class of some $f(\Delta)$. Hence $\dim\mathcal W=4$, two per mover. This is the 𝒜_C-diagonal class of A5-LINEAR-AFFINE §3.3.1, and it contains the domain-wall counter recorded as having no energetic content (A2-ii-iii-RESULT §1.4; CRITERIA-REV1 item (b)).
- **C5 PASS.** Each representative $f(\Delta)$ is a finite-range real density. It is not an orbit function or the mod-q E, and it is not a coboundary plus a multiple of N (the derivation above).
- **P1 PASS.** For H at mover width 1 with $G=n$, at $x=-u$, $u\ne0$: $n(0)-n(u)=-1$ while $n(-u)-n(0)=1$. The procedure returns coupled.
- **P2 PASS.** $n(m_{j+1}-m_j)$ is diagonal-invariant, so the procedure returns blind.
- **P3 PASS.** For $G=n(m_j)n(m_{j+1})$, take $x=(-u,-u)$, $u\ne0$: $g(x+u\mathbf 1)=g(0,0)=0$, while $g(x)+g(u\mathbf 1)=1+1=2$. The procedure returns coupled.
- **C4 PASS.** O-λ adds the same constant to $G_r$ and $G_\ell$ and leaves $F_k$ unchanged. O-K leaves $(r,\ell)$ unchanged, and with it every density and flux. 𝒲 is defined by O-U blindness alone, so blindness to O-λ or O-K is not counted.

**S4 (H).** On the symmetric lift $\langle\cdot\rangle\in\{-1,0,1\}$, $\langle0\rangle^2=0$ and $\langle1\rangle^2=\langle2\rangle^2=1$, so $H=\sum_j\langle r_j\rangle^2+\langle\ell_j\rangle^2$.
- *Class and T4b.* The ring rule is ENERGY-INV's d = 1 class with α = 1 and q = 3 ($a_z=-\ell_{z+1}$, $b_z=-r_z$ in that record's movers). H is a T2 density of that class and inherits T4b NOT-MET by (ii) (VERDICT-S5 §2), since independent T2 densities exist at every range; the four elements of 𝒲 are explicit examples at mover width 2.
- *T4d at q = 3: NOT-EVALUATED.* T4d is a leading-order gradient statement on slowly varying states without alphabet-boundary crossings. At q = 3 every nonzero gradient of a lifted field is one unit out of an alphabet of three, so no regime of slow variation exists, as at q = 2 (VERDICT-S5, C-T4-1).
- *SEL record.* No candidate is assessed against E-a to E-e here, and SEL is not discharged. Among the mover-alone T2 densities at mover width ≤ 2, modulo constants and coboundaries, the O-U-blind classes span exactly the four-dimensional space 𝒲. H and every nonconstant width-1 function are O-U-coupled. Blindness is G3-C-motivated and is barred from discharging SEL or serving as a selection criterion (CRITERIA-REV1 §1 route (b); STAGE0 §6).
- **H-COUPLED** for O-U (witness P1). **H-BLIND** for O-K (it leaves $(r,\ell)$ unchanged) and for O-λ (a constant cancels in the signed flux).

## 4. Open content (S5–S7)

### S5. Registration; Sil

For $G\in\mathcal W$ and $B$ in O-U or O-K, $\Delta r$ and $\Delta\ell$ are unchanged by $B$, and $F_k[B]=f_r(0)-f_\ell(0)=0$. Hence $\Phi_k[s;B]=F_k[s]$ for every offset in both classes. On the support,

$$
\Delta r_{-7}=-\kappa-d_{-8},\ \Delta\ell_{-6}=\kappa-d_{-6};\quad
\Delta r_{-6}=d_{-6}+\kappa,\ \Delta\ell_{-5}=d_{-4}-\kappa;\quad
\Delta r_{-5}=\kappa-d_{-6},\ \Delta\ell_{-4}=-d_{-4}.
$$

$\Phi_k$ for the general element at the cuts of K, for every O-U and O-K offset:

| Row $(\kappa,d_{-8},d_{-6},d_{-4})$ | cut −7\|−6 | cut −6\|−5 | cut −5\|−4 |
| --- | --- | --- | --- |
| (0,0,0,0) blank | 0 | 0 | 0 |
| (1,0,0,0) stock only | $\alpha_2-\beta_1$ | $\alpha_1-\beta_2$ | $\alpha_1$ |
| (1,0,1,0) load at −6 | $\alpha_2$ | $\alpha_2-\beta_2$ | 0 |
| (1,0,0,1) load at −4 | $\alpha_2-\beta_1$ | $\alpha_1$ | $\alpha_1-\beta_2$ |

Equality across R4 at every cut forces $\alpha_2=0$ (row 3, cut −7), $\alpha_1=0$ (row 2, cut −5), $\beta_1=0$ (row 2, cut −7) and $\beta_2=0$ (row 2, cut −6). **Sil = {0}**: every nonzero element of 𝒲 registers the prepared rows at the frozen cuts. The two single-load rows, which carry the predecessor's record collision, are separated at cut −7 by $\beta_1$ and at cut −6 by $\alpha_2-\beta_2-\alpha_1$.

**C7 PASS.** With $d_6=1$, $\kappa=1$ and $k_+=0$, the values on sites −9 … −1 equal row 2's, so the fluxes at K equal row 2's. In the declared record, $q_{-5}=s(-5)=0$ and $q_5=s(5)=1$: the contact pairs at 5 become (0,0), (1,0), (0,1), (1,0) at cuts 0, 2, 3, 4, the cut-0 stock pairs stay $(0,1)$ at −5 and $(0,0)$ at 5, and both targets stay $(0,1)$. This matches the predecessor result.

### S6. Localized offset; Vnull

$F_k[s+B_V]$ is computed from $(r,\ell)(s)+(r,\ell)(B_V)$ (C2 and linearity of the characteristic map). The blank row is $s=0$, so $F_k[\text{blank}+B_V]=F_k[B_V]$, the absolute flux. Stock-only is row 2.

| Block, cut | $F_k[B_V]$ (blank) | $F_k[s+B_V]$ (stock only) | $F_k[s]$ (stock only) |
| --- | --- | --- | --- |
| V₁, −8\|−7 (edge) | $f_r(-a)-f_\ell(-a)$ | $f_r(-a)-f_\ell(1-a)$ | $-f_\ell(1)$ |
| V₁, −3\|−2 (edge) | $f_r(a)-f_\ell(a)$ | $f_r(a)-f_\ell(a)$ | 0 |
| V₂, −9\|−8 (edge) | $f_r(-a)-f_\ell(-a)$ | $f_r(-a)-f_\ell(-a-1)$ | $-f_\ell(2)$ |
| V₂, −2\|−1 (edge) | $f_r(a)-f_\ell(a)$ | $f_r(a)-f_\ell(a)$ | 0 |
| V₁, −7\|−6 | $f_r(b)$ | $f_r(b-1)-f_\ell(1)$ | $f_r(2)-f_\ell(1)$ |
| V₁, −6\|−5 and −5\|−4 | 0, 0 | equal to $F_k[s]$ | $f_r(1)-f_\ell(2)$, $f_r(1)$ |
| V₂, all of K | 0 | equal to $F_k[s]$ | as in row 2 |

**Vnull.** The blank edge rows require $f_r(-a)=f_\ell(-a)$ for $a=1,2$, that is $f_r=f_\ell$. On V₁ the stock-only edge −8|−7 then requires, at $a=1$, $\alpha_2=-\beta_1=-\alpha_1$, and at $a=2$, $\alpha_1-\beta_2=-\beta_1$, that is $\alpha_1-\alpha_2=-\alpha_1$. Together these give $3\alpha_1=0$. On V₂ the stock-only edge −9|−8 gives $\alpha_2-\beta_1=-\beta_2$ and $\alpha_1=-\beta_2$, hence $3\alpha_2=0$. Each block alone forces the zero element; the edge values do not depend on $b$. **Vnull = {0}.**

Two further facts follow from the table:
- The mover-symmetric elements ($f_r=f_\ell$) carry zero absolute flux at the four frozen edge cuts of a block on the blank background, for every $(a,b)$. The stock background breaks this.
- At the cuts of K, V₂ is invisible to every element of 𝒲 on both preparations (K lies inside the block's uniform interior). V₁ changes only cut −7|−6, through the edge value $r_{-8}=-a$.

**C6 PASS:** completed for both blocks, all eight $(a,b)\ne(0,0)$ and both preparations, at the frozen edge cuts and at K.

### S7. Readability; Dec

**Reading recorded.** The plan does not name the cuts at which Φ is decoded in S7(a). This result decodes the triple $(\Phi_{-7},\Phi_{-6},\Phi_{-5})$ at the frozen cuts K, and reports each cut separately as well. "Every O-U offset and every O-K offset" is read as $B\in$ O-U ∪ O-K (15 states of $(p,c)$). The result is the same for the sum O-U + O-K (27 states). Minimality is by inclusion and by cardinality over subsets of {−8, …, −3}.

**The declared record fixes the offset under 𝒜_abs.** On the support, the contact pairs at −5 have zero s-components in four slots: the previous slot at cuts 0 and 3 and the current slot at cuts 2 and 4. For a uniform offset $(a,b)$ the pair at −5 is $(a,\kappa+b)$, $(q_{-5}+2b-a,\,a)$, $(a,\,s(-5)+b)$, $(s(-5)+b,\,2b-a)$ at cuts 0, 2, 3, 4. The second current slot gives $a$, and the fourth gives $2b-a$, hence $b$. For a staggered offset $(a',b')$ at the odd site −5 the pairs are $(b',\kappa+a')$, $(q_{-5}+b',a')$, $(a',s(-5)+b')$, $(s(-5)+b',a')$, which give $b'$ and $a'$. A uniform and a staggered offset with the same four slot values satisfy $a=b'=a'$ and $2b-a=a'$, so $b=a$, and they are the same state. In the sum class, $B$ is fixed by $a+a'$, $a+b'$ and $b-a$, which the four slots give, up to the identification of uniform $(x,x)$ with staggered $(x,x)$. So under each reading the declared record alone determines $B$, and then $\kappa$, $k_+$, $q_{\pm5}$ and $s(\pm5)$. Since the donors are binary, $q_{-5}=d_{-6}+d_{-4}$ is known as an integer, and so is $\sigma:=d_{-8}+d_{-2}$ (from $s(-5)-q_{-5}$). No other part of the record involves $d_{-8},d_{-6},d_{-4}$ or $d_{-2}$. An added cut-0 pair at $j$ gives $c_j(s)$ once $B$ is known. Pairs at −7, −5 and −3 carry nothing new ($-\kappa$, $\kappa$, 0).

**Record collisions.** Φ at K depends on $(\kappa,d_{-8},d_{-6},d_{-4})$. Two support points with the same record therefore differ in Φ-relevant coordinates only by two moves:
- **Q:** $(d_{-6},d_{-4})=(1,0)\leftrightarrow(0,1)$ when $q_{-5}=1$. Invisible to A unless A meets {−6, −4}.
- **Σ:** $(d_{-8},d_{-2})=(1,0)\leftrightarrow(0,1)$ when $\sigma=1$. Invisible to A unless −8 ∈ A, since −2 lies outside the admissible range.

Both moves keep $B$, $\kappa$ and the record fixed. Their functionals $G\mapsto\Phi_G(s_1)-\Phi_G(s_2)$, for $\kappa=0,1,2$:

| Move, cut | κ = 0 | κ = 1 | κ = 2 | Kernel in 𝒲 |
| --- | --- | --- | --- | --- |
| Q, −7\|−6 | $-\beta_2$ | $\beta_1$ | $\beta_2-\beta_1$ | $\beta_1=\beta_2=0$ |
| Q, −6\|−5 | $\alpha_1+\beta_1$ | $\alpha_2-\alpha_1-\beta_2$ | $\beta_2-\beta_1-\alpha_2$ | $\beta_1=-\alpha_1$, $\beta_2=\alpha_2-\alpha_1$ (dimension 2) |
| Q, −5\|−4 | $\alpha_2+\beta_2$ | $\beta_2-\alpha_1$ | $\alpha_1-\alpha_2+\beta_2$ | span{L1} |
| Σ, −7\|−6 | $\alpha_2$ | $\alpha_1-\alpha_2$ | $-\alpha_1$ | $\alpha_1=\alpha_2=0$ |

Σ does not affect cuts −6 and −5. A pair that applies both moves gives the sum of the two functionals. The κ = 1 instance of Q is the predecessor's pair of single-load rows, at $B=0$ and with every other donor blank. A Σ instance at κ = 0 is $d_{-8}=1$ against $d_{-2}=1$, with every other coordinate zero: both give the record (0,0), (0,0), (0,1), (1,0) at −5, zeros at 5, and targets (0,1).

**Dec(A) on K.**

| A ∩ {−8, −6, −4} | Collisions left | Dec(A) |
| --- | --- | --- |
| ∅ | Q, Σ | {0} |
| {−8} | Q | {0} |
| {−6} or {−4} (either or both) | Σ | span{L1, L2} |
| {−8} together with −6 or −4 | none | 𝒲 |

Per cut, with A = ∅: Dec at −7|−6 is {0}; Dec at −6|−5 is 2-dimensional, spanned by (1,0,−1,−1) and (0,1,0,1); Dec at −5|−4 is span{L1}. L1's flux at −5|−4 is identically zero on the support, since $\Delta\ell_{-4}\in\{0,2\}$. An element decodable from the declared record alone is constant on the Q-fibre, so it does not separate the predecessor's collision pair.

**Decoders.**
- With A = {−8, −6}: read $B$, $\kappa$ and $q_{-5}$ from the record, $d_{-8}$ and $d_{-6}$ from the added pairs, and set $d_{-4}=q_{-5}-d_{-6}$. Then evaluate the three fluxes. With {−8, −4}, $d_{-6}=q_{-5}-d_{-4}$ instead.
- The ℓ-mover elements need only {−6} or {−4}.
- R1 and R2 need −8 (Σ) and one of −6, −4 (Q at −6|−5, where R1 violates $\beta_1=-\alpha_1$ and R2 violates $\beta_2=\alpha_2-\alpha_1$).
- Minimal A for the whole basis: {−8, −6} or {−8, −4}, with Dec = 𝒲.

**Support-independent decoder.** With A = {−8, …, −3}, every $G\in\mathcal W$ is decoded at each cut of K by evaluating $F^G_k$ on the read pairs at $k-1,\dots,k+2$. Adding an O-U or O-K state leaves $\Delta r$ and $\Delta\ell$ unchanged, so this value is $\Phi_k$. The decoder uses neither the record nor the support structure, and it holds for every $B$ in O-U + O-K. It reads only within-slice differences at one cut, so it is also an 𝒜_C readout. The minimal sets above use the support structure: binary donors, the blank lag and the fixed stock pattern.

**S7(b), H.** $\Phi^H_{-6}[s;B]=n(d_{-6}+u)-n(\kappa+u)$, with $u$ the uniform characteristic value of $B$ ($u=0$ on O-K).
- *Under 𝒜_abs*, the record gives $B$ (hence $u$) and $\kappa$. A pair at −6 gives $d_{-6}$, and a pair at −4 gives $d_{-4}$, hence $d_{-6}=q_{-5}-d_{-4}$. With A = ∅, the predecessor collision (rows 3 and 4, $B=0$: $\Phi^H_{-6}=0,-1$) remains, and so does every A disjoint from {−6, −4}. **H-SUBTRACTABLE**, with minimal A = {−6} or {−4}.
- *Under 𝒜_C* (conditional), take $d_{-6}=1$, every other donor blank, $\kappa=k_+=0$, with uniform offsets $(0,0)$ and $(0,1)$. A uniform offset is a constant on each slice at every cut, so every 𝒜_C readout of the record and of any added pairs agrees, while $\Phi^H_{-6}=n(1)-n(0)=1$ against $n(2)-n(1)=0$. **H-COLLISION under 𝒜_C** for every A.

**S7(c), offset parameters.**
- *Under 𝒜_abs*, the declared record alone determines $u$ and the O-K parameters $(a',b')$: the full $B$, under each reading.
- *Under 𝒜_C* (conditional), the uniform pair $(a,b)$, and so $u$, is not determined by the record plus any A. The O-K parameter modulo its uniform part, $a'-b'$, is not determined by the declared record alone, because its pairs at a common cut sit at sites of one parity (−5 and 5) or at one site (0). It is determined by the record plus A exactly when A contains an even site (−8, −6 or −4), through $p_e-p_{-5}=a'-b'$ at cut 0 (on the support $p=0$).
- So under 𝒜_C the elements of 𝒲 stay decodable (support-independent decoder), and H does not.

## 5. Classical comparator (S8; C8)

The same rule over ℝ has the same characteristic fields and translation laws. The image constraints give $16(u-v)=0$, so O-U is again $r=\ell=u\mathbf 1$, now with $u\in\mathbb R$.
- *Width 1.* Blindness is $g(x+u)=g(x)+g(u)$ for all real $u$. For continuous (or polynomial) $G$ this gives $g(x)=\lambda x$. So the blind width-1 densities are the linear densities $\lambda m$ plus constants. They are nontrivial (the linear totals $\sum r_j$ and $\sum\ell_j$ are conserved and are not coboundaries), and over 𝔽₃ they do not exist (A3-T).
- *Width 2.* Writing $x=x_1\mathbf 1+(0,\Delta)$, blindness gives $g(x)=g(0,\Delta)+g(x_1\mathbf 1)$, with $g(u\mathbf 1)$ additive. So $G=\text{const}+\varphi(m_{j+1}-m_j)+\lambda m_j$.
- *The quadratic.* $\tfrac12(r^2+\ell^2)$ is coupled. Its relative flux carries the background cross term: $\Phi_k[s;u]=\tfrac12(r_k^2-\ell_{k+1}^2)+u\,(r_k-\ell_{k+1})$, that is, $u$ times the flux of the linear charge. The width-2 extension $(m_{j+1}-m_j)^2$ is blind; $\tfrac12(m_j^2+m_{j+1}^2)$ and $m_jm_{j+1}$ are coupled.

**Alphabet-independent:** the blindness of difference functions $f(\Delta m)$; the coupling of the natural quadratic or occupation count.
**Alphabet-dependent:** the absence of blind linear densities over 𝔽₃, and with it the form of the coupling. Over ℝ the offset enters the quadratic as $u$ times a linear-charge flux; over 𝔽₃, H's dependence on $u$ is not of that form.

## 6. Pressure tests and productivity (S9; §A.31)

**Favourable reading under test: "a blind density is a vacuum-decoupled energy."**
1. *What O-U is.* It is the uniform native class. This plan gives it no vacuum or slowly-varying interpretation, and it coincides with the C-some reading's Σ, which does not govern (C-every governs, #1783 c.7443138984 item 4). Blindness to O-U is not decoupling from a vacuum.
2. *Content.* Every element of 𝒲 is a function of mover gradients. The class contains the domain-wall counter, recorded as having no energetic content. Blindness is an invariance of the readout (the 𝒜_C-diagonal property), not evidence of energy. E-g and SEL stay open, and the carry clause applies.
3. *Selection.* Blindness is G3-C-motivated and cannot discharge SEL (CRITERIA-REV1 §1 route (b); STAGE0 §6).
4. *Readability does not discriminate under the baseline.* Under 𝒜_abs the declared record fixes the offset, and H is subtractable with one added pair. So on this ring, this support and this declared record, offset blindness gives no readability advantage under 𝒜_abs. The blind/coupled distinction separates readability only under 𝒜_C, which is a conditional alternative.
5. *Registration.* Sil = {0} is relative to supplied, arranged preparations and ideal pairs. Native loading, timing and retained adjacent reads remain the first physical stop (NATIVE-COMMON-LOADING-NEXT-RESULT). No pair carries a physical-access claim.
6. *Minimal A rests on the support.* The sets {−8, −6} and {−6} use binary donors (integer $q_{-5}$ and $\sigma$), the blank lag and the fixed stock pattern. Only the full-window decoder is free of them.
7. *Scope.* One ring of the d = 1 control class, mover width ≤ 2, the frozen read points. Nothing transfers to d ≥ 2, where the class has no real additive T2 density (VERDICT-S5).

**Productivity test (PLAN §8): met.** S5–S7 yield facts not derivable from A3-T, C3 or A5-LINEAR-AFFINE §3.3.1 that constrain H and 𝒲, and they expose an assumption:
- Sil = {0} and Vnull = {0} at the frozen points;
- the explicit Dec(A) lattice, with Dec = 𝒲 at A = {−8, −6} or {−8, −4};
- the declared record determines the full offset under 𝒜_abs;
- H-SUBTRACTABLE with one pair, −6 or −4, where −4 works through the cut-2 record;
- the observation that offset blindness affects readability only under 𝒜_C.

Classification:
- *ELABORATING:* Sil, Vnull and Dec.
- *ELABORATING (assumption-watch marker AW-OFF-1):* the claim "the observer cannot separate the exchange from a uniform offset" holds only conditionally on 𝒜_C, as the plan's readout statement (§6) and its review (B3(c)) located before execution. Execution adds that, on this support, the declared record alone determines the offset under 𝒜_abs, and that the coupled count is subtractable with one added pair. The marker bears on any later use of offset blindness as an observer-side argument.
- *CONFIRMING:* H-COUPLED; "blind elements are difference functions".

## 7. Scope

**Established, for this ring only, conditional on linearity (paper derivation, exact):** under 𝒜_abs, the four-dimensional space of nontrivial O-U-blind densities at mover width ≤ 2 registers the prepared exchange at the frozen cuts, sees both localized blocks at their frozen edge cuts, and is decodable from the declared record plus ideal cut-0 pairs at {−8, −6} (or {−8, −4}). H is O-U-coupled and subtractable under 𝒜_abs with one ideal pair, and not subtractable under 𝒜_C.

**Not established:**
- a physical energy (E-g open, SEL open; the carry clause applies);
- any statement for d ≥ 2, wider windows or other offset classes;
- vacuum decoupling, or any G3-B or G3-C label;
- that k = 0 content is vacuum rather than homogeneous matter;
- physical access to any pair.

No premise is adopted. Linearity is used only as the conditional model assumption, and the 𝒜_C statements are conditional on that readout class (#1049 c.6624263637: 𝒜_abs is the baseline). **Physical measurement sourcing remains NOT PASSED.**

## 8. Reference trace (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
| --- | --- | --- |
| `PLAN.md`, `PLAN-REVIEW.md` at `6405457a` (PR #1868) | The plan executed | Support; lands in this directory with this record |
| `GRAVITY-EXCHANGE-NEXT-RESULT.md` (`main` `675c5596`; formerly off `main` at `5cbbb949`) | C1 replay; H, $F_k$, continuity | Support on `main`; byte-identical to the cited version |
| `COMMON-F3-INTERFACE-NEXT-RESULT.md` (`main`) | Support, record formula, C7 | Support on `main` |
| `NATIVE-COMMON-LOADING-NEXT-RESULT.md` (`main`) | First physical stop | Support on `main` |
| `energy-inv-873-20261130/VERDICT-S5.md`, `PLAN.md` (`main`) | T4b, T4d, d = 1 class | Support on `main` |
| `g3-abc-873-20261205/CRITERIA-REV1.md`, `A2-ii-iii-RESULT.md`, `PLAN.md`, `STAGE0.md` (`main`) | SEL, K-TRIV, domain-wall counter, A2(ii) readings | Support on `main` |
| `a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` (`main`) | 𝒜_abs, 𝒜_C, §6 Q1 | Support on `main` |
| #873 c.7441359325 | Linearity as a conditional model assumption | Support on `main` (cited in `g3-abc-873-20261205/STAGE0.md`; the retirement statement is in that directory's `PLAN.md`) |
| #1049 c.6624263637; #873 c.7441887622; #1783 c.7443138984 | Owner decisions on 𝒜_abs, SEL and A2(ii) | Support on `main` (quoted in A5-LINEAR-AFFINE §6 Q1, CRITERIA-REV1 and A2-ii-iii-RESULT §1.4) |
| #873 c.7576725623 | Requirement of a separate execution decision | Provenance |
| #914 c.7578003806 (decision item A) | Authorization | Provenance |
| #1859, #1868 | Landing and plan pull requests | Provenance |
