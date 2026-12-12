# BORN-NAT amendment 1 (#1059)

This amendment changes the frozen plan `PLAN.md` of `verification/programmes/oi-qm/born/born-nat-1059-20261207/`, which is the text posted at #1059 comment 7483721994. The record is on branch `research/born-nat-1059-20261207` at head `4ddfe80f54515e32517159a60cce8a9613cbae10`, cut from `644b914f`; the `main` baseline is `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.

Each change below is stated against a section of the plan, and the rest of the plan stands as written. The amendment changes no posit, manuscript, registry or `main` Lean module. It does not alter the halted record (`RESULT.md`, and the stop report at #1059 comment 7484319986).

**Owner decisions.** Recorded verbatim at #914 comment 7484392683 (`amaybaum`, 2026-12-07). Two quotations govern this amendment:
- "Keep the failed square example as a negative control. Use an exactly representable finite rebit fragment as the positive control, and revise K-hand and K-generic consistently. A continuous disc itself is outside the finite-model search."
- "Matching the shape of a state space is insufficient. Its physically available measurements must also match."

**Goal link (§A.47).** As in the plan: #1059 (Foundational), and Q3 of #914 comment 7463668990. The amendment repairs the controls and preparation definitions on which the unit's verdict depends; on its own it decides nothing.

## A1. §6 effect clause: kept

The requirement in §6's exponent analysis is unchanged: every site-0 readout effect must be a non-negative sum of the dual $p$-th power functionals. Representability is therefore a property of a fragment, meaning its states, its map and its effects, and not of the shape of its cone alone.

## A2. Controls (§6: K-reach, K-hand, K-generic)

**A2.1 Negative control: the square.** This is K-reach's fitted 4-cycle: $X=\mathbb Z/4$, $f=x+1$, the identity readout, and the uniform laws on $\{x,x+1\}$.
- Expected readings: `mixing`, `simplex-embeddable`, the exponent set $\emptyset$ over both $\mathbb R$ and $\mathbb C$, and the head `non-Born rule`.
- These follow from L-eff, L-d3 and L-ind (`RESULT.md` §2): each time-0 effect is nonzero and vanishes on two distinct rays of a three-dimensional cone.
- The square remains K-reach's non-native `mixing` witness.

**A2.2 Positive control: a finite rebit fragment with its effects.** The fragment enters the exponent analysis only; no record-level label is asserted for it.
- *Amplitudes.* $W=\mathbb R^2$, with six rays $e_1,e_2,u,u^\perp,v,v^\perp$, where $u=(3/5,4/5)$, $u^\perp=(-4/5,3/5)$, $v=(5/13,12/13)$ and $v^\perp=(-12/13,5/13)$. These are rational points on the unit circle, from the Pythagorean parametrization.
- *States.* The real density matrices $aa^{\mathsf T}$. They span $Q=\mathrm{Sym}_2(\mathbb R)$, so $\dim Q=3$.
- *Map.* $B$ is the rotation by $\pi/2$; it permutes the rays, and $A$ is the induced map $\rho\mapsto B\rho B^{\mathsf T}$.
- *Effects.* The six projectors $\rho\mapsto w^{\mathsf T}\rho w$, for $w$ among the six amplitudes, together with the unit $e_1e_1^{\mathsf T}+e_2e_2^{\mathsf T}$. Each is a positive semidefinite real quadratic functional, with $\beta=1$ and $b=w$.
  - They form three two-outcome measurements, $\{P_{e_1},P_{e_2}\}$, $\{P_u,P_{u^\perp}\}$ and $\{P_v,P_{v^\perp}\}$, each summing to the unit.
  - $A$ maps the effect set to itself ($P_w\circ A=P_{B^{\mathsf T}w}$), as time-shifted readouts require.
- *Expected exponent sets.* $\{2\}$ over $\mathbb R$, and $\{2\}$ over $\mathbb C$, since real amplitudes embed in $\mathbb C^2$.
  - $p=2$ is established by the closed-form certificate: the amplitudes, $B$, the pairs $(\beta_j,b_j)$, and the identity isomorphism of $Q$. The independent checker verifies it exactly, and the routine of A2.3 must also return `yes`.
  - $p=3$ over $\mathbb R$ is excluded by L-ind: four non-proportional cubes are independent, but $\dim Q=3$.
  - $p=4$ over $\mathbb R$ and $\mathbb C$ is excluded by L-d3.
  - L-eff does not fire, because no effect vanishes on two rays.
- *Out of scope.* A continuous disc is outside the finite-model search; no control or instance uses one.

**A2.3 How `yes` is decided.** An instance reads `yes` at a given $(p,\mathbb F)$ only with an explicit exact certificate, which the independent checker re-verifies. An instance that no exclusion rule excludes, and for which neither a certificate nor the routine below decides, reads `undecided` at that $(p,\mathbb F)$.

**Decision routine (preregistered; $p=2$, $\dim Q=3$, at least five extreme rays, over $\mathbb R$ and $\mathbb C$).**
- *Input.* The extreme rays $\rho_i$ (vectors of $Q$), the map $A$, and the readout effects $e$, including the unit.
- *Step 1.* Solve the linear system $q(\rho_i,\rho_i)=0$, for all $i$, on the six-dimensional space of symmetric bilinear forms on $Q$.
- *Step 2.* If the solution space is not one-dimensional, or its generator is degenerate, read `no`. Otherwise fix the sign of $q$ so that its signature is $(1,2)$.
- *Step 3.* Fix the nappe by $\rho_1$. Require:
  - (b) $q(\rho_1,\rho_i)>0$ for every $i\ne1$;
  - (c) $A^{\mathsf T}qA=\lambda q$ with $\lambda>0$;
  - (d) for every effect, with $f_e=q^{-1}e$ (so that $e=q(f_e,\cdot)$), both $q(f_e,f_e)\ge0$ and $q(f_e,\rho_1+\rho_2)\ge0$.
- *Output.* If all of (b)–(d) hold, read `yes` with the certificate $(q,\lambda,(f_e))$, which the independent checker re-verifies in exact arithmetic. Otherwise read `no` at $p=2$, over both $\mathbb R$ and $\mathbb C$.
- *Other cases.* Four rays, $\dim Q\ne3$, and $p\ne2$ read `undecided` unless an exclusion rule applies.
- *Controls on the routine.* The rebit control is presented to the routine in the fixed rational coordinates $s\mapsto(s_{11}+s_{12},\,s_{12}+s_{22},\,s_{11}+s_{22})$ of $Q$. That change of coordinates is invertible, with determinant 2. The routine passes only if it returns `yes` there and the checker verifies the certificate. The square has four rays and is outside the routine's domain; its `no` comes from the exclusion rules (A2.1). The routine's negative control is K5-facet: the rays and map of K5-int (A2.5) with the single effect $S\mapsto2S_{12}$, which is non-negative on every ray and vanishes on the rays of $e_1$ and $e_2$. The routine must return `no` on K5-facet, at step (d). A second negative control, K5-sharp, has the same rays and map with the single effect $S\mapsto\tfrac1{10}(S_{11}+S_{22})+2S_{12}$, i.e. $E=\begin{pmatrix}1/10&1\\1&1/10\end{pmatrix}$. It is positive on every ray (values $1/10,1/10,53/50,53/50,11/10$), so L-eff does not exclude it, and it is not psd. The routine must return `no` on it, at step (d).

**Paper argument for the routine (preregistered for the re-check, not established).** Write $\det$ for the determinant form on $\mathrm{Sym}_2(\mathbb R)$, $\langle F,S\rangle_{\det}=\tfrac12(\operatorname{tr}F\operatorname{tr}S-\operatorname{tr}(FS))$. It has signature $(1,2)$. Its forward nappe $\{\det\ge0,\operatorname{tr}\ge0\}$ is the psd cone, and the null vectors in that nappe are the matrices $aa^{\mathsf T}$.

*(⇒) over $\mathbb R$.*
1. Suppose a $p=2$ representation exists. With at least four rays, L-d3 gives $\dim W=2$.
2. The isomorphism $\varphi$ of the representation maps $Q$ into the three-dimensional space $\mathrm{Sym}_2(W)$, so it maps onto it. Set $q=\varphi^*\langle\cdot,\cdot\rangle_{\det}$.
3. (a) holds because $\det(aa^{\mathsf T})=0$. (b) holds because the images are psd, hence in one nappe, and distinct null rays in one nappe pair positively.
4. (c) holds with $\lambda=\det(B)^2$, because $\det(BSB^{\mathsf T})=\det(B)^2\det S$.
5. (d): an effect is $e=\operatorname{tr}(E\,\cdot)$ with $E=\sum\beta_jb_jb_j^{\mathsf T}\succeq0$. Then $\langle F,\cdot\rangle_{\det}=\operatorname{tr}(E\,\cdot)$ for $F=2\,\mathrm{adj}(E)=2(\operatorname{tr}E\cdot I-E)\succeq0$, and so $\det F\ge0$ and $F$ lies in the forward nappe.

*(⇐) over $\mathbb R$.*
1. Given (a)–(d), Sylvester's law gives a real isomorphism $\varphi:Q\to\mathrm{Sym}_2(\mathbb R)$ with $q=\varphi^*\langle\cdot,\cdot\rangle_{\det}$. Composing with $-1$ if needed, the nappe of (b) maps to the psd cone, so every ray maps to some $a_ia_i^{\mathsf T}$.
2. By (c), $\varphi A\varphi^{-1}$ is a similitude with multiplier $\lambda>0$. It maps the null rays $\varphi\rho_i$ of the forward nappe to forward null rays, so it preserves that nappe.
3. The similitudes preserving the forward nappe are $\mathbb R_{>0}\cdot O^+(1,2)$. Congruence by $GL_2(\mathbb R)$ realizes exactly this group: $SL_2(\mathbb R)$ maps onto $SO^+(1,2)$, $\mathrm{diag}(1,-1)$ gives the other component, and $c>0$ is absorbed as $\sqrt c\,B$. So $A$ is induced by some $B$.
4. By (d), $F=\varphi f_e$ is psd, so $E=\tfrac12\mathrm{adj}(F)$ is psd. Then $e=\operatorname{tr}(E\,\cdot)$, which by spectral decomposition is a non-negative sum of at most two terms $\langle b,\cdot\rangle^2$. Here $t=\rho_1+\rho_2$ has $q(t,t)=2q(\rho_1,\rho_2)>0$ by (b), so $t$ is timelike in the nappe of (b). The closed forward cone is $\{f:q(f,f)\ge0,\ q(f,t)\ge0\}$, so (d) places $f_e$ in it. A test against the null vector $\rho_1$ alone would admit $f_e=-\rho_1$.
5. The amplitudes and the $b$ need not be rational.

*Uniqueness of $q$.* Distinct points on a nondegenerate conic include no three collinear points, and five such points determine the conic. With at least five rays, a nondegenerate solution of (a) is therefore unique up to scale. If the solution space has dimension other than 1, or contains only degenerate forms, no representation exists.

*Over $\mathbb C$.*
- If a real representation exists, a complex one does, by embedding.
- Conversely, take a complex representation. With at least four rays, L-d3 gives $\dim W=2$, and $Q$ maps onto a three-dimensional real subspace $S$ of $\mathrm{Herm}_2\cong\mathbb R^{1,3}$.
- $S$ contains a positive definite element: the sum of two distinct rank-one images. So the orthogonal complement of $S$ is spacelike, and $\det|_S$ is nondegenerate of signature $(1,2)$.
- (a) and (b) follow as over $\mathbb R$. (c) follows with $\lambda=|\det B|^2$.
- (d): each effect is $\operatorname{tr}(E\,\cdot)$ restricted to $S$, with $E\succeq0$, so it is non-negative on $S\cap\mathrm{psd}$, which is the forward nappe of $\det|_S$. The forward Lorentz cone is self-dual, so $f_e$ lies in its closure.
- Hence (a)–(d) hold. At $\dim Q=3$, therefore, $p=2$ reads the same over $\mathbb R$ and over $\mathbb C$.

**A2.4 K-hand, as revised.**
- **(i)** Unchanged (routes). Replace 2 by $r\in\{1,3,4\}$ wherever it appears in an encoding or readout. A route that gives $r$ for each $r$ is `represents`.
- **(ii)** Unchanged. A route that needs unitarity or an inner product reads `kinematic-2`. This applies to the cited routes, not to native models, which contain neither.
- **(iii) Controls.**
  - Positive: the rebit fragment (A2.2) reads $\{2\}$ over $\mathbb R$ and $\mathbb C$.
  - Negative: the square (A2.1) reads $\emptyset$.
  - BORN-MIX's B-b1 reads `kinematic-2`, and the fine-graining embedding reads `represents` through (i).
  - The $(3,2)$ Weil model reads `kinematic-2`; its exponent set and $Q$-label are reported, not expected.
- **(iv) Detector calibration.**
  - *Fragments.* Use the positive-orthant amplitude set $(1,0),(0,1),(3/5,4/5),(4/5,3/5),(5/13,12/13),(12/13,5/13)$, with $B$ the coordinate swap. For each $r\in\{2,3,4\}$ the $r$-fragment has the symmetrized $a^{\otimes r}$ as states, the functionals $|\langle b,\cdot\rangle|^r$ for $b$ in the same set as effects, and the map induced by $B$.
  - *Requirement.* Each $r$-fragment must read $r$ in its exponent set over $\mathbb R$: no exclusion rule may exclude $r$, the checker must verify the closed-form certificate, and for $r=2$ the routine of A2.3 must return `yes`.
  - *Expected sets.* For $r=2$ the set $\{2\}$ follows from L-ind and is expected. For $r=3$ and $r=4$, other memberships are reported.
  - *What the check establishes.* The exclusion rules do not exclude an exponent written into a fragment, the checker accepts it, and for $r=2$ the routine finds it. The check does not establish that any exponent is selected.

**A2.5 K-generic, as revised.** This replaces the plan's K-generic.
- *Draws.* The seed is fixed and stated in the preregistration.
  - $A$ is kept as the fragment's own rational matrix on $Q$, which keeps its spectrum.
  - The unit $u$ is drawn first, as an integer combination, with independent uniform coefficients in $[-10,10]$, of a fixed rational basis of $\{u:u\circ A=u\}$; a zero draw is rejected.
  - For each $A$-orbit of extreme rays, of length $\ell$, one representative $v$ is drawn in the same way from a fixed rational basis of $\ker(A^\ell-I)$. It is replaced by $-v$ when $u(v)<0$, and the draw is rejected when $u(v)=0$. The rays are its $A$-images, each scaled so that $u=1$ on it.
  - For each time-0 measurement with outcomes $e_1,\dots,e_k$, let $L$ be the affine space of tuples with every kept zero incidence and $\sum_je_j=u$. The draw is $x_0+\tfrac1D\sum_mt_mh_m$, where $x_0$ is the least-Euclidean-norm rational point of $L$, $(h_m)$ is a fixed rational basis of its direction, the $t_m$ are uniform integers in $[-10,10]$, and $D$ is uniform in $\{1,\dots,10\}$. The time-$t$ effects are $e\circ A^t$.
  - A draw is rejected and redrawn, at most 2000 times, unless all of the following hold:
    - its rays are distinct, all extreme, and have the fragment's cycle type under $A$;
    - $\dim Q$ and the number of effects are those of the fragment;
    - every effect is positive on every ray outside its kept zeros and vanishes exactly on them.

    Rejection counts are reported. A draw not obtained within 2000 attempts reads `undecided`.
- *Rule.* Each draw reads `yes`, `no` or `undecided` at the same $(p,\mathbb F)$, by the same rules as an instance (A2.3).
  - If at least one draw reads `yes` by a verified certificate, that $(p,\mathbb F)$ is `generic` and reads `represents`.
  - If every draw reads `no`, it is `non-generic`.
  - Otherwise it is `undecided`, and the head at that $(p,\mathbb F)$ reads `undecided`.
- *What it checks.* Whether a `yes` survives when only the combinatorial data of the fragment are kept, that is, whether its rays and effects could arise by coincidence of dimension and incidence.
- *Domain.* K-generic runs on the rebit control and on every grid instance that reads `yes`. It does not run on the calibration fragments of K-hand (iv).
- *Non-vacuity, checked before the run.*
  - `non-generic`: the draw procedure is run on the square's data. This lies outside the rule's domain, since the square reads `no` everywhere. Every draw keeps a nonzero effect vanishing on two of four rays with $\dim Q=3$, so L-eff, L-d3 and L-ind exclude every $(p,\mathbb F)$, and the rule returns `non-generic`.
  - `generic`: the fragment K5-int is run. Its rays are $aa^{\mathsf T}$ for $a\in\{(1,0),(0,1),(3/5,4/5),(4/5,3/5),(1,1)/\sqrt2\}$, $B$ is the coordinate swap, and its effects are the unit and the measurement $\{\mathrm{diag}(2/3,1/3),\mathrm{diag}(1/3,2/3)\}$, so that no effect vanishes on any ray. K5-int must read `yes` by the routine, and at least one of its 20 draws must read `yes` by a verified certificate. K5 is also run and its K-generic outcome reported. Its effect $P_{(1,-1)}$ vanishes on a ray, which forces tangency, so its draws are expected to read `no` apart from lattice coincidences; that outcome is not expected.
  - If either requirement fails, K-generic is `reach-undetermined`. Every exponent head then reads `undecided`, while the record-level labels and their precedence are unaffected.
- *Rebit fragment.* Its K-generic outcome is reported and not expected. It is a control and carries no head label.

## A3. Odd exponents: sign convention (§6 exponent analysis)

- *Odd $p$ (only $p=3$ here).* Representability is tested over $\mathbb R$ only.
  - A certificate names a basis of $\mathbb R^m$ in which every amplitude $a_i$ has non-negative coordinates and every effect vector $b_j$ has non-negative coordinates in the dual basis. Then $\langle b_j,a_i\rangle\ge0$, so $\langle b_j,a_i\rangle^p=|\langle b_j,a_i\rangle|^p$ on every state, and each effect is a non-negative sum of the linear functionals $s\mapsto\langle b_j^{\otimes p},s\rangle$ on $\mathrm{Sym}^p$.
  - With non-negative amplitudes this agrees with Main §3.1's power readout under phase-free encoding ($\psi=\mu^{1/p}\ge0$), restricted to readout rows with non-negative entries. Main §3.1's power readout with rows of arbitrary sign is not linear on $\mathrm{Sym}^p$ for odd $p$, and it is not tested.
- *Even $p$.* No sign restriction applies, since $x^p=|x|^p$.
- *Over $\mathbb C$.* Only even $p$ is tested, through $a^{\otimes p/2}\otimes\bar a^{\otimes p/2}$.

The convention chosen is the restriction to the positive cone above, not $|x|^p$ on arbitrary vectors: for odd $p$ the latter is not linear on $\mathrm{Sym}^p$.

## A4. Record-selected preparations (§3 H-prep)

This replaces "an H-prep law conditioned on site 0 having read $y$ one step earlier".
- Start from an admitted non-selected law $\mu=\mu_{A,g,c}$ at time 0. For R4 on the eventual image, this is on $E$, with $\mu$ the A5 law.
- Take an actual site-0 record $y$ at time 1, one step after the preparation, with $(f_\#\mu)(\{x:r(x)=y\})>0$. The time-0 record is not used, because every cylinder of A6 fixes it: every arc contains site 0, and every coordinate choice contains site 0's current value.
- The prepared law is $\mu_y=(f_\#\mu)(\cdot\mid r=y)$ at time 1. It is propagated by the native dynamics, as $f_\#^t\mu_y$ for $t\ge1$, with no re-uniformization at any step. It enters $\mathcal P$ as $\mu_y$, and its orbit enters $V$ as for every preparation.

The record-selected set is $\{\mu_{A,g,c,y}\}$, over the pairs $(c,y)$ with positive probability, for the cylinder $g$. G1's condition is evaluated on these instances as on every other (K-G). Selection on one record at one time does not by itself make $V$ closed under conditioning on complete record histories, so G1 does not decide their label in advance.

## A5. Eventual-image preparations (§3, R4)

On R4's eventual image $E=\bigcap_nf^n(X)$, a preparation is the uniform law on $\{x\in E: g(x|_A)=c\}$ wherever that set is nonempty; empty sets are omitted.
- *Status.* This is a restricted-carrier preparation assumption, not a physically derived law, and it is reported as such. Its support: mathematically consistent; physically, only the representation choice of ledger item (iii); empirically, none.
- *What it is not.* It differs from evolving the original law into $E$, that is, $f_\#^n\mu_{A,g,c}$ for $n$ at least the transient length, which in general is not uniform on $E$. The evolved laws belong to the orbit span of R4 on $X$, which is run and reported separately.
- *Labelling.* Every R4 instance on $E$ is labelled as using the restricted-carrier assumption.
- *Constraints on $E$.* The constraints of A6 and the record selection of A4 are applied with the law of this section as $\mu$.

## A6. Grid (§3 rules and preparations; §7 resources)

**Selection rule.** The rule is fixed before execution and is independent of any outcome. It replaces the plan's enumeration of coordinate sets and $g$.

- *Coordinate sets.* $A$ ranges over the arcs of the cycle that contain site 0, of sizes $1$ to $n-1$; there are $n(n-1)/2$ of them. On the path $P_2$ the only arc is $\{0\}$.
  - For R1 and R2, an arc contributes either both slices at its sites or only the current slice. For R1 with a three-argument $F$, only both slices.
  - For R3 and R4, an arc contributes its sites, and R3's Margolus phase is fixed.
- *Constraints per arc.* Four kinds: the cylinder; the sum mod $q$; equality of the current values at the arc's two end sites (arcs of size at least 2 only); and record selection on the cylinder (A4). This gives $4\cdot n(n-1)/2-1$ preparation sets per cycle $C_n$, and 3 on $P_2$.
- *Rules.* All four rule families are kept; only R4 on $C_6$ is dropped.
  - R1 with a two-argument $F$: all 16 maps $F$, on $C_3$ and $C_4$.
  - R1 with a three-argument $F$: all 256 maps $F$, on $C_3$.
  - R2: the four parameter pairs $(a,c)$, with $q=3$ on $C_3$ and with $q\in\{4,5\}$ on $P_2$.
  - R3: all 24 maps $\beta$, on $C_4$ and $C_6$.
  - R4: in each class of the 256 elementary rules under reflection and complement, the lexicographically smallest rule number (88 rules), on $C_4$ and $C_5$, each on $X$ and on $E$.
- *Count before execution.*

  | Family | Count |
  |-|-|
  | R1, two-argument $F$ | $16\cdot2\cdot(11+23)=1088$ |
  | R1, three-argument $F$ | $256\cdot11=2816$ |
  | R2 | $4\cdot(22+6+6)=136$ |
  | R3 | $24\cdot(23+59)=1968$ |
  | R4 | $88\cdot2\cdot(23+39)=10912$ |
  | Total | $16920$ |

  The total is an upper bound. The executor prints the actual count before any instance runs, and a count of $2\times10^4$ or more is a stop.
  - Empty eventual-image sets are omitted.
  - Coinciding preparation sets are run once and counted once in the printed count. For R3, R4 and the current-slice choice of R1 and R2, the sum constraint on the arc $\{0\}$ equals the cylinder.
  - No further symmetry reduction is applied, and no label is claimed to be invariant under the selection.
  - R4 results are stated for the 88 representatives and are not extended to the other 168 rules.
  - The first check of plan §7 (R3 on $C_4$) uses this selection.

## A7. Limits retained (§7)

All of the plan's hard stops are retained, including:
- the 6 h total CPU limit and the 60 s per-instance limit;
- the 900-line Lean limit;
- the axiom list;
- the bans on `sorry`, `admit` and `native_decide`.

## A8. Existing Lean results (§4)

`lean/BornNat.lean` at `4ddfe80f` is preserved, and any additions are appended to it. Its theorems were checked by an independent non-author review before resumption, with verdict ACCEPT WITH FIXES and no change to the file. That review is a model review, not independent mathematical verification. The fixes concern the claim text, which is stated here as follows.

- **G1** (`g1`). Closure under record conditioning implies a record-monomial action, over any field, for any readout family, with no dynamics.
- **G2** (`g2_of_indep`, `exists_counter_of_not_indep`, `g2_iff`).
  - For arbitrary subspaces $V$, the converse of G1 holds for every $V$ iff the realized histories have linearly independent signatures (`g2_iff`).
  - `g2_of_indep` and `g2_iff` assume a finite outcome set (`Fintype R`). `g2_iff` and `exists_counter_of_not_indep` assume at least one readout time (`Nonempty τ`).
  - The kernel counterexample (`exists_counter_of_not_indep`) is a line inside $N_X$, so its $Q$ is zero and it is not a preparation span.
  - With probability preparations and an $f_\#$-invariant span, G2 fails for a non-bijective map (`RESULT.md` §2) and for a bijection (A9.2), both on paper only.
- **G3** (`g3`, `g3_points`). One direction, as stated in `RESULT.md`.
- **G4** (`g4_pow`, `g4_quot`, `g4_gen`, `NX_inv`).
  - `g4_quot`: the induced map on a quotient by an invariant subspace has order dividing $n$ whenever $g^n=1$. This holds for every $n$, vacuously at $n=0$.
  - `g4_pow` gives $n=$ `orderOf e` $>0$. With $V$ invariant and $V\cap N_X$ invariant (`NX_inv`), $A$ on $Q$ then has finite order and is invertible. That assembly, including the restriction to $V$, is a paper step.
- **G5** (`g5`, `g5_iff`), and `psd_eq_zero_of_span`. As stated in `RESULT.md`.

## A9. Lean priority within the existing budget (§4, §7)

The existing budget is about 469 lines under the 900-line limit. In order of priority:

1. **The general theorem and its sharpness.** G1 (closure under record conditioning implies record-monomial), with its sharp converse `g2_iff`. Then, where the lines allow, a kernel iff for record-monomiality in the realized-history form of `RESULT.md` §2 (the label reduction), which is currently a paper link.
2. **G2 for bijections with probability preparations: refuted on paper.**
   - The example: $X=\{0,1,2,3\}$, with $f$ fixing 0 and 1 and exchanging 2 and 3, readout $r=(1,0,0,1)$, and preparations $\delta_0$ and $\tfrac12(\delta_2+\delta_3)$.
   - $V$ is $f_\#$-invariant, $V\cap N_X=0$, and $\dim Q=2$.
   - $V$ is record-monomial, through $\delta_0$ on the history $(1,1)$ and $-\tfrac12\delta_0+\tfrac12(\delta_2+\delta_3)$ on the history $(0,0)$.
   - G1's condition fails: the functional $v\mapsto v_2-v_3$ vanishes on $V+N_X$ and equals $\tfrac12$ on $1_{\{2\}}\cdot\tfrac12(\delta_2+\delta_3)$.
   - Within the existing line budget, this example is kernel-checked. If the budget runs out, the gap is named.
   - The record-monomial decomposition uses a class outside the preparation cone.

**Assumption-watch item for the owner.** The plan's `RecMono` is a linear notion that admits signed record-concentrated classes. The open question is whether the physically intended notion requires each $Q_\lambda$ to be generated by classes of non-negative vectors, and whether G2 then holds for bijections. That question is put to the owner and is not part of this unit.

**Owner's reading** (#914 comment 7484392683; a hypothesis, not a result): "Quantum-like mixing may require restrictions on which conditional preparations are physically available." By G1, unrestricted conditioning on complete record histories excludes record mixing in the theorem's sense. This links BORN-NAT to OI-ACCESS and to the physical origin of measurement incompatibility. No result of either unit is a premise of the other.

## A10. Standing

The search resumes only after two conditions are met:
1. An independent re-check of this amendment, covering the A2.3 routine and its paper argument, K-generic (A2.5), and the record selection (A4).
2. The owner's explicit authorization to resume (§A.50 item 5).

Until both hold, no instance runs. The resumed run begins with K-reach, K-red, K-hand and K-generic, including K-generic's non-vacuity check (A2.5), and runs the grid only over green controls. No merge and no premise adoption follow from this amendment.

## §A.42 item 8

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record at `4ddfe80f` (`RESULT.md`, `lean/BornNat.lean`) | L-eff, L-d3, L-ind; G1–G5 theorems | support off `main`: lands with this record |
| BORN-PHYS `644b914f` and its ancestors | as in the plan | as in the plan |
| Main §3.1 and posit ledger on `main` (`3bc7a926`) | power readout and phase-free encoding (A3); item (iii) (A5) | support on `main` |
| #914 comment 7484392683; #1059 comments 7484319986, 7483721994 | owner decisions, stop report, plan text | provenance |
