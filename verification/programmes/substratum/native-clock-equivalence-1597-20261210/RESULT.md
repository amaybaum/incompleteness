# #1597 — On the conditional factorized branch of SM Theorem 4, idealized native clocks read the update frame at second order (boost) and fourth order (rotation)

Record of the paper execution of the preregistered plan `PLAN.md` in this directory (preregistered at `623a23076523590bad054abea4df03d8db725819`, Revision 1, with its independent review `PLAN-REVIEW.md`). Plan base `38e846035`; the cited sources `papers/SM.md` and `papers/Main.md` are unchanged between that base and `origin/main` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b`, so every line number below holds at both. Support layer throughout: paper derivation with exact hand algebra. No script was run; the plan's optional exact script is not part of the approved execution (§9 of the plan makes it conditional on a separate owner authorization), and the second derivation that plan §9 requires for every fourth-order entry is the independent result reviewer's own paper derivation, which reproduced every verdict and every C-pre entry. Physical measurement sourcing remains NOT PASSED.

Executed under the owner's decision: `amaybaum`, 2026-12-10, replied "Approved" adopting decision items A–G, recorded at amaybaum/incompleteness#914 comment 7578003806. Item A approves execution of the native clocks plan; item B records the §A.47 item 2 reason (emergence of time and Lorentz symmetry).

## Verdicts

Every line below holds only with P1 (closure of the factorized branch from $\varphi$) and P2 (descent of observer-level CI) open, as stated in §4 of the plan.

| # | Verdict (generated from the expressions of §§3–6) | Layer | Class (§A.31) |
|---|---|---|---|
| V1 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): characterization (a), direction (→), proved for every collinear direction class (axis, face diagonal, body diagonal, general): if $R_a(v\hat e)=m_a\sqrt{1-v^2/c(\hat e)^2}$ for every block used, then $\rho_1=1/\cosh\eta$, $\rho_2=m_a/m_b$ and $k_{AB}=k_{BA}$ exactly, independent of $u$; for a general $\hat e$ the collinearity of pulses and clock trajectories is a configuration condition, met to the order decided under H-SIG (§3.2). P1 and P2 remain open. | exact algebra | ELABORATING |
| V2 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): characterization (a), direction (←), proved from {O3} alone, with labelled added hypotheses {} (none), for every collinear direction class: $k_{AB}=k_{BA}$ for all pairs of one block on the line forces $R(v\hat e)=R(0)\sqrt{1-v^2/c(\hat e)^2}$ on the realized velocity interval, exactly, and through order $N$ when reciprocity holds through order $N$. O1 alone and O2 alone do not force it (exact counterexamples, §3.3); adding O1 or O2 to O3 adds nothing. P1 and P2 remain open. | exact algebra | ELABORATING (no novelty claim, §0) |
| V3 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): READS(B, $v^2$) for O2, two co-moving blocks $a\neq b$; $\ln\rho_2(u)=\ln(m_a/m_b)-\tfrac12\big(\tfrac{\tan m_a}{m_a}-\tfrac{\tan m_b}{m_b}\big)u^2/c^2+O(u^4)$, coefficient nonzero for all $m_a\neq m_b$ in $(0,\pi/2)$. P1 and P2 remain open. | exact algebra | CONFIRMING (Lemma 4a) |
| V4 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): READS(B, $v^2$) for O3, one block; $\ln(k_{AB}/k_{BA})=g(v_B)-g(v_A)$ with $g(v)=\big(1-\tfrac{\tan m}{m}\big)v^2/c^2+O(v^4)$, coefficient strictly negative on $(0,\pi/2)$. P1 and P2 remain open. | exact algebra | CONFIRMING (Lemma 4a) |
| V5 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): EQUIV(B, $v^2$) for O1, one block; READS(B, $v^3$) for O1, the term $\frac{\tan m(\tan m-m)}{m^2}\,\frac{u}{c}\,\eta^2$ in $\rho_1$, coefficient strictly positive on $(0,\pi/2)$, odd under reversal of the excursion direction. P1 and P2 remain open. | exact algebra (two routes) | CONFIRMING (fixed by Lemma 4a's $c_a$) |
| V6 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): fourth-order boost entries: in $\rho_1$ the coefficient of $u^2\eta^2/c^2$ is $\frac{T}{4m}-\frac{T^2}{4m^2}-\frac{3\hat q T^3}{4m}-\frac{3T(T-m)^2}{2m^3}<0$; in $g$ the coefficient of $v^4/c^4$ is $\tfrac12-\frac{T}{4m}-\frac{T^2}{4m^2}-\frac{\hat qT^3}{4m}<0$ ($T=\tan m$, $\hat q=\sum_j\hat e_j^4$), both on all of $(0,\pi/2)$. P1 and P2 remain open. | exact algebra; second derivation by the independent result reviewer (paper) | ELABORATING |
| V7 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): EQUIV(R) through $O(v^3)$ and READS(R, $v^4$) for O1 at $u=0$; the $\eta^4$ coefficient of $\rho_1$ depends on direction through $-\frac{T^3}{8m}\hat q$, nonzero on $(0,\pi/2)$; axis minus body diagonal: $-\frac{T^3}{12m}\eta^4$. P1 and P2 remain open. | exact algebra; second derivation by the independent result reviewer (paper) | ELABORATING |
| V8 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): READS(R, $v^4$) for O3 at $u=0$ with natively fixed partner ($k_{BA}=e^\eta$); the $\eta^4$ coefficient of $\ln(k_{AB}/k_{BA})$ depends on direction through $-\frac{T^3}{4m}\hat q$; its $\eta^2,\eta^3$ coefficients are direction-independent. P1 and P2 remain open. | exact algebra; second derivation by the independent result reviewer (paper) | ELABORATING |
| V9 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): EQUIV(R) at all orders for O2 (at $u=0$ the reading is $m_a/m_b$ and carries no direction). P1 and P2 remain open. | exact algebra | CONFIRMING |
| V10 | On the conditional branch of SM Theorem 4 (P1, P2), under H-SIG, H-TURN, H-READ, with H-PK replaced by the conditions of §2, for free blocks (P3): H-PK holds as a derived clock law, $R_a(\mathbf v)=\omega_a(\mathbf k)-\mathbf k\cdot\mathbf v$ at $\nabla\omega_a(\mathbf k)=\mathbf v$, for a Gaussian momentum envelope of width $\sigma$, with the carrier phase evaluated on the trajectory through the packet centre, on legs $t\le t_{\rm sp}=1/(\max_j|h_j|\sigma^2)$ and with $C_3M_3\sigma^3t<1$; the relative count error is then at most $(\tfrac12\operatorname{tr}|H|\sigma^2+C_3M_3\sigma^3)/R_a$ (§2), and H-PK is thereby closed at every order for which this error is below $v^N$. P1 and P2 remain open. | paper derivation | POSITIVE |
| V11 | On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3), with P2's kernel replaced by a general $O_h$-invariant comparator kernel $f=1-a_2k^2+b_0k^4+b_4\sum_jk_j^4+O(k^6)$, $a_2>0$ (not adopted), with its own massless cone $c^2=2a_2$: the clock-rate coefficient $A=c^2/2c_a^2=\tan m/2m$, equivalently the clock-cone mismatch $c^2/c_a^2=\tan m/m$, is kernel-independent, while the fourth-order coefficient depends on the kernel through $(b_0+b_4\hat q)/a_2^2$, and its direction-dependent part through $b_4/a_2^2$ alone. P1 and P2 remain open. | exact algebra; second derivation by the independent result reviewer (paper) | ELABORATING |

**Lowest orders.** Boost sector: $O(v^2)$, set by O2 (two blocks) and O3 (one block); single-block O1 first reads at $O(v^3)$. Rotation sector: $O(v^4)$, set by O1 and O3 through the massive block's cubic $O(k^4)$ term. No verdict is UNDECIDED, subject to the H-SIG and H-PK conditions of §§1–2 holding at the order of each line.

## Premises

Equal to plan §4: P1, P2 (conditional; open), P3 (free blocks), P4 (cubic lattice, $d=3$), P5 (frame of simultaneous updates of P1's rule), H-PK (derived here, §2, under its stated width condition), H-SIG, H-TURN, H-READ. Step 3 added no hypothesis. Main §3.5's horizon hypothesis is not used. Units: lattice spacing $a=1$, one update per unit time; the massless block's $k\to0$ cone is $c=1/\sqrt3$; velocities written over $c$ are in signal units.

## 0. Literature

Recorded from the standard references, consulted within the step's time box: Bondi's $k$-calculus (Bondi, *Relativity and Common Sense*, 1964), which derives time dilation from Doppler-factor reciprocity together with the relativity principle; the Mansouri–Sexl test theory (Gen. Rel. Grav. 8, 497 (1977)) and the clock-comparison sector of the Standard-Model Extension (Colladay and Kostelecký, Phys. Rev. D 58, 116002 (1998)), in which Doppler (Ives–Stilwell-type) measurements determine the time-dilation function given the signal speed; Coleman and Glashow (Phys. Rev. D 59, 116008 (1999)) on species-dependent limiting speeds. Ignatowsky is context only and enters no proof. Direction (←) of §3 is the collinear lattice-frame form of the Mansouri–Sexl/Ives–Stilwell determination; no novelty is claimed. The duplication search of plan §3 was repeated over `papers`, `book` and `verification/programmes` at `origin/main` ("time dilation", "twin paradox", "Bondi", "clock comparison", "Kennedy–Thorndike", "Hughes–Drever", "proper time", "Ives–Stilwell", "Mansouri"): the hits are bonding chemistry, a proper-time remark in `papers/Computation.md`, accelerated-observer proper time in the relational-horizons record, the gravity lattice-experiment records and the #1597 launch plan; none states a clock-rate law on any branch.

## 1. Definitions (fixed before step 2)

**Signal pulses.** Massless block, $\cos\omega=f(\mathbf k)$, $f=\tfrac13\sum_j\cos k_j=1-\tfrac16k^2+\tfrac1{72}\sum_jk_j^4+O(k^6)$. With $F=1-f$, $\omega^2=2F+\tfrac13F^2+O(k^6)$, so along a direction $\hat e$ with $\hat q=\sum_j\hat e_j^4$ ($1$ axis, $\tfrac12$ face diagonal, $\tfrac13$ body diagonal),
$$c(\hat e;k_s)=c\Big[1+(k_sa)^2\big(\tfrac1{24}-\tfrac{\hat q}{8}\big)+O((k_sa)^4)\Big].$$
On the body diagonal $f=\cos(k/\sqrt3)$ exactly, so $\omega=k/\sqrt3$ and $c(\hat e;k_s)=c$ for every $k_s$. Inversion gives $c(-\hat e)=c(\hat e)$. H-SIG condition at order $N$: $(k_sa)^2\ll v^N$ and $(a/\ell_s)^2\ll v^N$ (pulse width $\ell_s$); then $c(\hat e)=c$ to that order, the dependence of the carrier on the emitter's motion enters at $O((k_sa)^2v)$ and is below order $N$, and on axis, face and body diagonals the pulse group velocity is parallel to $\hat e$ by reflection symmetry (for a general $\hat e$ the transverse drift is $O((k_sa)^2)$, inside the same condition). A pulse class that cannot meet this is an UNDECIDED trigger at that order; none was needed.

**Clock packet.** Carrier $\mathbf k$ with $\nabla\omega_a(\mathbf k)=\mathbf v$; on the branch $\mathbf k=3\tan m\,\mathbf v+O(v^3)$ in lattice units, so the clock-carrier order $O((ak)^2v^2)$ coincides with $O(v^4)$.

**Bondi factor.** For emitter at lattice velocity $v_e$ and receiver at $v_r$ on the line, pulses moving in the sense $\pm\hat e$, the receiver's count per received interval over the emitter's count per emitted interval is
$$k=\frac{R(v_r)}{R(v_e)}\,\frac{c(\hat e)\mp v_e}{c(\hat e)\mp v_r}.\qquad\text{(K1)}$$

**O1 (native twin).** As plan §5 step 1: home clock at $u\hat e$, traveller of the same block departing toward $+\hat e$; outbound leg fixed by the home-measured factor $k=e^\eta$, turn after $N_1$ traveller counts, inbound leg fixed by the home-measured factor $k^{-1}$, run to reunion; $\rho_1=N_{\rm trav}/N_{\rm home}$. With $\psi(v)=\ln(1+v/c)-\ln(R(v)/R(0))$, (K1) gives $\psi(v_1)-\psi(u)=\eta=\psi(u)-\psi(v_2)$, and
$$\rho_1=\frac{R(v_1)(u-v_2)+R(v_2)(v_1-u)}{R(u)(v_1-v_2)},$$
independent of $N_1$. Inputs are $\eta$, $N_1$, $\hat e$ and the excursion sense: native counts only. Pulse emission at intervals of the emitter's own count, and preparation of each leg by feedback on a measured Bondi factor, are supplied apparatus covered by H-TURN (supplied launch infrastructure, extended to supplied emitters and leg preparation); reading those counts and factors is covered by H-READ. The same holds for O3. Audit against $\mathcal O$ (plan §4): no lattice velocity and no composition law enters the definition; $u$ appears only as the parameter whose influence is tested.

**O2, O3, sector criteria.** As plan §5 step 1. With (K1), for $A$ behind $B$ or ahead of it,
$$\frac{k_{AB}}{k_{BA}}=\Big(\frac{R(v_B)}{R(v_A)}\Big)^2\frac{c^2-v_A^2}{c^2-v_B^2}.\qquad\text{(K3)}$$

**General kinematic expansions** (continuum, signal units $c=1$, $r(v)=R(v\hat e)/R(0)=1-Av^2+Bv^4+O(v^6)$, $p_2=A-\tfrac12$):
$$\ln\frac{k_{AB}}{k_{BA}}=g(v_B)-g(v_A),\quad g(v)=2\ln r-\ln(1-v^2)=(1-2A)v^2+\big(2B-A^2+\tfrac12\big)v^4+O(v^6);$$
$$\rho_1=1-A\eta^2+4Ap_2\,u\eta^2+\big[B-A(3p_2^2-\tfrac23)\big]\eta^4+\big[2A+6B-A^2-12Ap_2^2\big]u^2\eta^2+O(v^5).\qquad\text{(K2)}$$
(K2) derivation: invert $\psi$ as $\phi(y)=y-p_2y^2+(2p_2^2-\tfrac13)y^3+\dots$, write $v_{1,2}=\phi(s\pm\eta)$ with $s=\psi(u)$, expand the leg weights $w_1=v_1-u$, $w_2=u-v_2$ (the $\eta^2$ terms of $w_1/(w_1+w_2)-\tfrac12$ cancel), collect through fourth order and convert $s=u+p_2u^2+\dots$. Checks: (i) the $u\eta^2$ coefficient re-derived directly in $u$ from $w_{1,2}=\eta\mp p_2\eta^2-2p_2u\eta$; (ii) to first order in $A$ about $r\equiv1$ the exact expression is $\rho_1=1-2A(1+u)^2(\cosh\eta-1)$, whose expansion reproduces every term of (K2) linear in $A$; (iii) $A=\tfrac12$, $B=-\tfrac18$ gives the exact $1/\cosh\eta$ (all $u$-terms vanish); (iv) $A=0$ gives $\rho_1-1=B(\eta^4+6u^2\eta^2)$, reproduced directly. The quadratic and cubic powers of $A$ in the fourth-order coefficients are fixed by this derivation and check (iii), and by the independent result reviewer's differently organized paper expansion, which reproduced all four coefficients.

## C-pre. Control expectations (before step 2)

Entries computed from (K1)–(K3) and the controls' exact rate functions only. Digest: SHA-256 of the table block below (from the header line through the C4 line, each line LF-terminated) is `2a1694fe7d03aa4c9be2b02ee92618da0ff177c947e4380d540eb461458787b0`, recorded before step 2. Recipe: `sed -n '/^| Control | Model (signal-speed/,/^| C4 |/p' RESULT.md | sha256sum`.

| Control | Model (signal-speed units, $c_s=1$; $r=R/R(0)=1-Av^2+Bv^4$) | O1 | O2 | O3 |
|---|---|---|---|---|
| C1 | $A=\tfrac12$, $B=-\tfrac18$ (both masses) | $\rho_1=1/\cosh\eta$ exactly: EQUIV(B, R) all orders | ratio $m_a/m_b$: EQUIV all orders | $g\equiv0$: EQUIV all orders |
| C2 untuned | $A=A_0=c_s^2/2c_0^2\neq\tfrac12$, $B=0$ | $O(v^2)$: EQUIV(B); $O(v^3)$: READS(B), coefficient of $u\eta^2$ $=4A_0(A_0-\tfrac12)$; $O(v^4)$: coefficient of $u^2\eta^2$ $=2A_0-A_0^2-12A_0(A_0-\tfrac12)^2$ | EQUIV all orders (universal $g$) | READS(B, $v^2$), $g_2=1-2A_0$ |
| C2 tuned | $A=\tfrac12$, $B=0$ | $O(v^2)$, $O(v^3)$: EQUIV(B); $O(v^4)$: READS(B), coefficient of $u^2\eta^2$ $=\tfrac34$ | EQUIV all orders | $O(v^2)$: EQUIV; READS(B, $v^4$), $g_4=\tfrac14$ |
| C7 | $A=1/2c_a^2$, $B=-A^2/2$, $c_a\neq c_b\neq1$ | $O(v^2)$: EQUIV(B); $O(v^3)$: READS(B), $4A(A-\tfrac12)$; $O(v^4)$: $-A(2A-1)(6A-1)$ | READS(B, $v^2$), $\ln(R_a/R_b)=-\tfrac12(c_a^{-2}-c_b^{-2})u^2+\dots$ | READS(B, $v^2$), $g_2=1-c_a^{-2}$ |
| C3 | saddle $\mathbf k^*=(\pi,0,0)$, $\cos\omega^*=\tfrac13$; $R=\omega^*-\tfrac32\sin\omega^*(-v_1^2+v_2^2+v_3^2)$ | READS(R, $v^2$): $A(\hat e_1)<0<A(\hat e_2)$ | n/a | READS(B, $v^2$), $g_2=1-2A(\hat e)\neq0$ on every axis, including $\hat e_1$ where $R$ increases |
| C4 | $A=\sin m/2m<\tfrac12$ | $O(v^2)$: EQUIV(B); $O(v^3)$: READS(B), $4A(A-\tfrac12)<0$ | READS(B, $v^2$) for distinct $\epsilon$ ($\sin m/m$ strictly monotone) | READS(B, $v^2$), $g_2=1-\sin m/m$ |

In the C7 row, "$c_a\neq c_b\neq1$" means $c_a\neq c_b$, $c_a\neq1$ and $c_b\neq1$.

The plan's order bins are $O(v^2)$, $O(v^4)$, $O((ak)^2v^2)$. (K2) has an $O(v^3)$ term, odd in $u$ and in the excursion sense, which the bins do not name; the entries report it at its own order rather than folding it into either bin (reading recorded under "Readings").

## 2. Clock law (H-PK)

For a packet $\Psi(\mathbf n,t)=\int A(\mathbf q)\,e^{i[(\mathbf k+\mathbf q)\cdot\mathbf n-\omega(\mathbf k+\mathbf q)t]}d\mathbf q$ with a Gaussian envelope of width $\sigma=1/\ell$ in momentum, evaluated on $\mathbf n=\mathbf n_0+\mathbf vt$, $\mathbf v=\nabla\omega(\mathbf k)$:
$$\Psi=e^{i\mathbf k\cdot\mathbf n_0}\,e^{-i[\omega(\mathbf k)-\mathbf k\cdot\mathbf v]t}\,I(t),\quad I(t)=\int A(\mathbf q)e^{i\mathbf q\cdot\mathbf n_0}e^{-i[\frac12\mathbf q\cdot H\mathbf q+\rho_3(\mathbf q)]t}d\mathbf q,$$
$H=\partial^2\omega(\mathbf k)$. The carrier phase advances at $R=\omega-\mathbf k\cdot\mathbf v$ per update; the envelope contributes $\arg I$. The phase is read on the trajectory through the packet centre, $\mathbf n_0=0$, so the factor $e^{i\mathbf q\cdot\mathbf n_0}$ is $1$. Without $\rho_3$, $I_0(t)=\prod_j(1+ih_j\sigma^2t)^{-1/2}$, so $|\arg I_0|\le\tfrac12\sum_j|h_j|\sigma^2t$ and $|I_0|\ge2^{-3/4}$ for $t\le t_{\rm sp}=1/(\max_j|h_j|\sigma^2)$; this holds for either sign of each $h_j$. With $|\rho_3(\mathbf q)|\le\tfrac16M_3|\mathbf q|^3$, $M_3=\sup_{\mathbf k}\|\partial^3\omega(\mathbf k)\|$, the supremum of the norm of the third-derivative trilinear form ($\|D\|=\sup_{|\mathbf q|=1}|D(\mathbf q,\mathbf q,\mathbf q)|$), $|I-I_0|\le\tfrac16M_3t\,\sigma^3\,\mathbb E|Z|^3$ ($Z$ a standard three-dimensional normal, $\mathbb E|Z|^3=8\sqrt{2/\pi}$), hence $|\arg I-\arg I_0|\le C_3M_3\sigma^3t$ with $C_3=\tfrac\pi2\,2^{3/4}\,\mathbb E|Z|^3/6$ while the right side is below $1$. Over a leg of duration $T\le t_{\rm sp}$ the relative count error is at most
$$\varepsilon_{\rm PK}\le\frac{\tfrac12\operatorname{tr}|H|\,\sigma^2+C_3M_3\sigma^3}{R}.$$
For a massive block, $\cos\omega=\cos m\,f\in[-\cos m,\cos m]$ keeps $\omega\in[m,\pi-m]$ and $\sin\omega\ge\sin m>0$, so $\omega$ is real-analytic on the whole Brillouin zone and $M_3<\infty$; near $\mathbf k=0$, $H\simeq\tfrac13\cot m\,I$ and $R\simeq m$. Periodizing the Gaussian on the torus adds $O(e^{-\pi^2/2\sigma^2})$. Condition for order $N$: $\cot m/(2m\ell^2)\ll v^N$ with legs $T\lesssim3\ell^2\tan m$; both are met by taking $\ell$ large for any fixed leg, so H-PK holds at $O(v^2)$ and at every order decided here. On a saddle (C3) the same bound holds; the Hessian signature is reported there.

## 3. Characterization (a), collinear, per direction class

**3.1 (→).** Let $R(v\hat e)=m\sqrt{1-v^2/c(\hat e)^2}$ and pulses move at $c(\hat e)$ in both senses. Write $v=c\tanh y$. Then $\psi(v)=y$ exactly, so $v_{1,2}=c\tanh(s\pm\eta)$, $u=c\tanh s$, and with $\tanh a-\tanh b=\sinh(a-b)/(\cosh a\cosh b)$ the O1 formula gives
$$\rho_1=\frac{2\sinh\eta/(\cosh s\cosh y_1\cosh y_2)}{\sinh2\eta/(\cosh s\cosh y_1\cosh y_2)}=\frac1{\cosh\eta},$$
independent of $u$ and $N_1$. O2: $\rho_2=m_a/m_b$ for blocks with a common $c(\hat e)$. O3: in (K3), $R(v)^2/(c^2-v^2)=m^2/c^2$ for every $v$, so $k_{AB}=k_{BA}$. Exact; the argument uses only the 1+1 kinematics on the line and holds for each direction class separately.

**3.2 (←) from O3 alone.** By (K3), $k_{AB}=k_{BA}$ iff $R(v_B)^2/(c(\hat e)^2-v_B^2)=R(v_A)^2/(c(\hat e)^2-v_A^2)$. Positions on the line are free, so reciprocity for all pairs with velocities in the realized interval $V\ni0$ (open, since $\partial^2\omega(0)$ is positive definite) makes $R(v)^2/(c(\hat e)^2-v^2)$ constant on $V$, equal to $R(0)^2/c(\hat e)^2$:
$$R(v\hat e)=R(0)\sqrt{1-v^2/c(\hat e)^2},\qquad v\in V,\ |v|<c(\hat e).$$
If reciprocity holds through order $N$ uniformly on pairs in $V$, the same identity holds through order $N$. Hypotheses used: H-SIG (one pulse speed $c(\hat e)$ per sense for all emitters, equal in both senses by inversion), H-PK, H-READ; nothing outside plan §4 (invariant check: the step-3 hypothesis list is a subset of §4). No group, isotropy or homogeneity hypothesis enters, and $c(\hat e)$ may differ between classes. For a general $\hat e$ the collinearity of pulses and clock trajectories is a configuration condition, met to the order decided under H-SIG.

**3.3 O1 and O2.** O2 alone does not force the form: any $R_a=m_a\,\gamma(\mathbf v)$ with universal $\gamma$ gives a constant $\rho_2$ (C2). O1 alone does not force it: $R\equiv R(0)$ gives $\rho_1\equiv1$ exactly for every $u$. Through $O(v^4)$, by (K2), $u$-independence of $\rho_1$ for all $\eta$ holds iff $Ap_2=0$ and $2A+6B-A^2-12Ap_2^2=0$, i.e. iff $(A,B)\in\{(0,0),(\tfrac12,-\tfrac18)\}$ (second derivation by the independent result reviewer (paper)). Since O3 alone suffices, O3 with O1 or O2 adds nothing.

## 4. Branch computation

With $\cos\omega=\cos m\,(1-F)$, $F=\tfrac16k^2-\tfrac1{72}Q$, $Q=\sum_jk_j^4$, and $t=\cot m$: $\frac{d\omega}{dF}\big|_0=\frac{\cos m}{\sin m}=t$, $\frac{d^2\omega}{dF^2}\big|_0=-\frac{\cos^3m}{\sin^3m}=-t^3$, so
$$\omega=m+tF-\tfrac12t^3F^2+O(k^6)=m+\tfrac t6k^2-\tfrac t{72}Q-\tfrac{t^3}{72}k^4+O(k^6).$$
For $\omega=m+\alpha k^2-\beta Q-\gamma k^4$, $R=\omega-\mathbf k\cdot\nabla\omega=m-\alpha k^2+3\beta Q+3\gamma k^4$, and inverting $v_i=2\alpha k_i-4\beta k_i^3-4\gamma k^2k_i$ gives $R=m-\frac{v^2}{4\alpha}-\frac{\beta\sum_jv_j^4+\gamma v^4}{16\alpha^4}+O(v^6)$ (the fourth-order term is also the envelope-theorem value $\delta\omega$ at $\mathbf k=\mathbf v/2\alpha$). With $\alpha=t/6$, $\beta=t/72$, $\gamma=t^3/72$ and $T=\tan m$, in lattice units
$$R_a(\mathbf v)=m-\tfrac32T\,v^2-\tfrac98\big(T+\tfrac35T^3\big)v^4-\tfrac98T^3\Big(\sum_jv_j^4-\tfrac35v^4\Big)+O(v^6),$$
isotropic and cubic-harmonic parts separated. The $v^2$ term is Lemma 4a restated: $m/2c_a^2=\tfrac32T$ with $c_a^2=\tfrac13m\cot m$ (SM `:364`). In signal units ($v=c\beta$, $c^2=\tfrac13$) along $\hat e$:
$$A=\frac{T}{2m},\qquad p_2=\frac{T-m}{2m}>0,\qquad B(\hat e)=-\frac{T}{8m}\big(1+\hat q\,T^2\big).$$

## 5. Kernel dependence

At $O(k^2)$: for $f=1-a_2k^2+\dots$, $c^2=2a_2$ and $\alpha=ta_2$, so $A=c^2/(4\alpha m)=2a_2/(4ta_2m)=T/2m$ with $a_2$ cancelled; this is Lemma 4a's own proof. At $O(k^4)$, with $f=1-a_2k^2+b_0k^4+b_4Q$: $\omega=m+ta_2k^2-t(b_0k^4+b_4Q)-\tfrac12t^3a_2^2k^4$, and in signal units $m\,B(\hat e)=-\big[\frac{b_0+b_4\hat q}{4a_2^2}T^3+\frac T8\big]$. The branch kernel ($a_2=\tfrac16$, $b_0=0$, $b_4=\tfrac1{72}$) gives $\frac{b_4}{4a_2^2}=\tfrac18$, reproducing §4. The fourth-order clock-cone mismatch therefore depends on the kernel's quartic coefficients through $(b_0+b_4\hat q)/a_2^2$; its direction-dependent part depends on $b_4/a_2^2$ alone.

## 6. O1–O3 on the branch

Substituting §4 into (K2), (K3) (signal units; $T=\tan m$, $0<m<\pi/2$, so $T>m$):

- **O2, boost.** $\ln\rho_2=\ln\frac{m_a}{m_b}-(A_a-A_b)u^2+O(u^4)$; $\tan m/m$ is strictly increasing on $(0,\pi/2)$, so $A_a\neq A_b$ for $m_a\neq m_b$. Lemma 4a corollary.
- **O3, boost.** $g_2=1-2A=1-T/m<0$. With $A$ at $u$ and $B$ prepared by $k_{BA}=e^\eta$, the defect is $-2p_2(2u\eta+\eta^2)+O(v^3)$, so it depends on $u$ at second order. Lemma 4a corollary.
- **O1, boost.** No $u$-term through $O(v^2)$. At $O(v^3)$: $4Ap_2=T(T-m)/m^2>0$. At $O(v^4)$: $2A+6B-A^2-12Ap_2^2=\frac T{4m}\big(1-\frac Tm\big)-\frac{3\hat qT^3}{4m}-\frac{3T(T-m)^2}{2m^3}$, each term negative.
- **O3, fourth order.** $g_4=2B-A^2+\tfrac12=\tfrac12-\frac T{4m}-\frac{T^2}{4m^2}-\frac{\hat qT^3}{4m}<0$, since $T/m>1$.
- **O1, rotation ($u=0$).** $\rho_1=1-A\eta^2+[B(\hat e)-A(3p_2^2-\tfrac23)]\eta^4+O(\eta^6)$, no $\eta^3$ term; $A$, $p_2$ isotropic (Lemma 4a), so the direction enters first through $\partial\rho_1/\partial\hat q=-\frac{T^3}{8m}\eta^4$.
- **O3, rotation ($u=0$, $A$ at rest, $k_{BA}=e^\eta$).** $\ln\frac{k_{AB}}{k_{BA}}=g(\phi(\eta))=-2p_2\eta^2+4p_2^2\eta^3+\big[g_4-2p_2(5p_2^2-\tfrac23)\big]\eta^4+O(\eta^5)$; direction enters first through $\partial g_4/\partial\hat q=-\frac{T^3}{4m}$.
- **O2, rotation.** $\rho_2(0)=m_a/m_b$, no direction.

Limits: as $m\to0$, $A\to\tfrac12$, $B\to-\tfrac18$, $T^3/m\to0$, and every coefficient above vanishes (small-$m$ forms: $4Ap_2\simeq m^2/3$, $A_a-A_b\simeq(m_a^2-m_b^2)/6$, O1 $u^2\eta^2$ coefficient $\simeq-m^2(\tfrac1{12}+\tfrac34\hat q)$, $g_4\simeq-\tfrac{m^2}4(1+\hat q)$, rotation coefficient $\simeq-m^2/8$).

## 7. Magnitude

All coefficients are functions of $m$, the block's rest frequency per update; with update interval $\tau$, $m=Mc^2\tau/\hbar$ for rest mass $M$, and the leading coefficients scale as $m^2$, the order of SM `:368`'s $1-c_a/c\simeq m_a^2/6$. No bound comparison is made.

## Controls (evaluated before the branch verdicts)

| Control | Expected (plan §7 / C-pre) | Found | Status |
|---|---|---|---|
| C1 | EQUIV all orders, O1–O3 | §3.1: $\rho_1=1/\cosh\eta$, $\rho_2$ constant, $g\equiv0$ | pass |
| C2 untuned | O1 EQUIV(B) at $v^2$; O2 EQUIV all orders; O3 READS(B, $v^2$) $\propto c_0^{-2}-c_s^{-2}$ | (K2): no $u$-term at $v^2$; $u\eta^2$ coefficient $4A_0(A_0-\tfrac12)\neq0$; $u^2\eta^2$ coefficient $2A_0-A_0^2-12A_0(A_0-\tfrac12)^2$; universal $\gamma$; $g_2=1-c_s^2/c_0^2=c_s^2(c_s^{-2}-c_0^{-2})$ | pass |
| C2 tuned | O1 EQUIV(B) through $v^3$, READS(B, $v^4$) with $\tfrac34$; O3 READS(B, $v^4$) | (K2) at $A=\tfrac12$, $B=0$: $4Ap_2=0$, $u^2\eta^2$ coefficient $1-\tfrac14=\tfrac34$; $g_2=0$, $g_4=\tfrac14$ | pass |
| C7 | O2 READS(B, $v^2$) $\propto c_a^{-2}-c_b^{-2}$; O3 READS(B, $v^2$) $\propto c_a^{-2}-c^{-2}$ | (K2) with $B=-A^2/2$: no $u$-term at $v^2$; $u\eta^2$ coefficient $4A(A-\tfrac12)\neq0$; $u^2\eta^2$ coefficient $2A-4A^2-12A(A-\tfrac12)^2=-A(2A-1)(6A-1)$; $\ln(R_a/R_b)=-\tfrac12(c_a^{-2}-c_b^{-2})u^2$; $g_2=1-c^2/c_a^2$ | pass |
| C3 | O1 READS(R, $v^2$); O3 READS(B, $v^2$) along the direction where $R$ increases | At $\mathbf k^*=(\pi,0,0)$, $\sin\omega^*=2\sqrt2/3$, $H=\operatorname{diag}(-1,1,1)/(3\sin\omega^*)$, signature one negative and two positive (at $(\pi,\pi,0)$ two negative, one positive); the Gaussian bound of §2 holds for indefinite $H$, so $R(\mathbf v)=\omega^*-\sqrt2(-v_1^2+v_2^2+v_3^2)$ is defined on a full neighbourhood. In signal units $A(\hat e_1)=-\frac{\sqrt2}{3\omega^*}<0<A(\hat e_2)=\frac{\sqrt2}{3\omega^*}$: READS(R, $v^2$). $g_2=1-2A\neq0$ on $\hat e_1$, and on $\hat e_2$ because $\omega^*=\arccos\frac13>\frac\pi3>\frac{2\sqrt2}3$. Cutoff-scale modes. | pass |
| C4 | O2, O3 READS(B, $v^2$); superluminal clock cone is a comparator property | $c_a^2/c^2=m/\sin m>1$; $A=\sin m/2m<\tfrac12$; O1 from (K2): no $u$-term at $v^2$, $u\eta^2$ coefficient $4A(A-\tfrac12)<0$; $g_2=1-\sin m/m\neq0$; $\sin m/m$ strictly monotone | pass |
| C5 | $R(\mathbf v)=R(-\mathbf v)$; $O_h$ invariance; $v^2$ term gives Lemma 4a's $c_a$; $m\to0$ recovers the cone | §4 has only $v^2$, $v^4$, $\sum_jv_j^4$; $\tfrac32T=m/2c_a^2$; $R/m\to\sqrt{1-v^2/c^2}$ through $v^4$ with vanishing anisotropy | pass |
| C6 | body-diagonal closed form matches step 4; axis closed form derived | Body diagonal: $\cos\omega=\cos m\cos\kappa$, $\kappa=k/\sqrt3$, gives $\omega=m+\tfrac t2\kappa^2-(\tfrac t{24}+\tfrac{t^3}8)\kappa^4$; its one-dimensional Legendre transform in $u=d\omega/d\kappa=\sqrt3v$ gives $R=m-\tfrac32Tv^2-\tfrac98(T+\tfrac13T^3)v^4$, equal to §4 at $\sum_jv_j^4=v^4/3$. Axis: $\cos\omega=\cos m\,(2+\cos k)/3$ gives $F=\tfrac16k^2-\tfrac1{72}k^4$ and $R=m-\tfrac32Tv^2-\tfrac98(T+T^3)v^4$, equal to §4 at $\sum_jv_j^4=v^4$. The two bracket the cubic harmonic. The common step $\omega(F)$ is shared with §4 and was checked separately by differentiating $\arccos(\cos m(1-F))$. | pass |

All C-pre entries were reproduced; no control failed; no stop fired. The O1 entries of C2, C7 and C4 are evaluations of (K2), not separate controls; their independent support is C1 (the exact $1/\cosh\eta$), check (ii) of §1, and the independent result reviewer's re-derivation of (K2), which also re-derived every C-pre entry.

## Invariant checks (plan §7)

| Invariant | Check |
|---|---|
| Observables and decision rule fixed before computation | §1 and the C-pre table precede §2. The digest establishes the table's content, not its time of writing; the ordering before step 2 rests on the writer's record. Its evidence is the digest together with the table's independence from steps 2–6: every entry is a function of the controls' own rate functions and (K1)–(K3) only, and every entry was re-derived by the independent result reviewer independently of step 2 |
| O1 native | §1 audit: inputs $\eta$, $N_1$, $\hat e$, excursion sense |
| Controls before branch verdicts | Controls table complete, all pass |
| Clock law valid per order | §2 condition $\cot m/(2m\ell^2)\ll v^N$, legs $\le t_{\rm sp}$, carried in V10 and the lowest-orders note |
| Signal correction below each order | §1 H-SIG condition $(k_sa)^2,(a/\ell_s)^2\ll v^N$; required at $N=4$ for V6–V8 and V11 |
| (←) uses no hypothesis outside §4 | §3.2 list: H-SIG, H-PK, H-READ |
| Directions separately witnessed | §3.1 (→) and §3.2 (←) are separate arguments; V1, V2 separate lines |
| Conditional status carried | every verdict line starts with the §6 prefix and ends with P1, P2 open |
| Lemma 4a restatements labelled | V3, V4, V5 CONFIRMING; §4 and §5 mark the $O(v^2)$ term and the $O(k^2)$ cancellation as Lemma 4a |
| Lemma 4a reproduced before $O(v^4)$ | C5 |
| Exact, not floating-point | closed forms only; no numerical evaluation certifies any sign (signs from $T>m$, monotonicity of $\tan m/m$ and $\sin m/m$, and $\arccos\frac13>\frac\pi3$) |
| No new premise | premise list equals plan §4; step 3 added none |
| Off-`main` content provenance only | trace below |

## Off-`main` references (§A.42 item 8)

| Reference | Attached claim | Classification |
|---|---|---|
| #1772 RESULT, `research/moving-laboratory-1597-20261205` at `04de036d` | plan §3 context: moving-laboratory work stops at matched preparation | provenance: no step or verdict here uses its content |
| #1776 RESULT, `research/moving-clock-calibration-1597-20261205` at `dd89d65d` | plan §3 context: stored-ion product identifiability | provenance: no step or verdict here uses its content |
| `PLAN.md`, `PLAN-REVIEW.md` at `623a2307` (branch of PR #1870) | the preregistered method and decision rule this record executes | support for the protocol, not for any mathematical claim; lands with this record |

The on-`main` sources used are `papers/SM.md:126,:130,:270-278,:354-368` and the #1597 launch result `verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md` (context for H-READ only).

## Readings recorded

- **$O(v^3)$ term.** The decision rule lists $O(v^2)$, $O(v^4)$ and $O((ak)^2v^2)$; O1's first $u$-dependence is $O(v^3)$. READS(S, N) is read with $N=3$ for that reading, and EQUIV(B, $v^2$) is reported for O1 separately.
- **O3 without lattice velocities.** The rotation-sector O3 reading fixes the partner by a native Bondi factor ($k_{BA}=e^\eta$) at $u=0$, as O1 fixes its legs; the boost-sector O3 criterion is the internal one, $k_{AB}=k_{BA}$.
- **Pulse class.** The pulse class is specified by its carrier as in plan §1; emitter-dependent carriers enter only through the H-SIG error at $O((k_sa)^2v)$.

## Scope

EQUIV and READS lines hold only on the conditional branch (P1, P2 open), under H-PK, H-SIG, H-TURN, H-READ, for free blocks, for the stated readings and orders, and for collinear configurations. They establish no Michelson–Morley null or fringe, no rod behaviour, no interacting or composite statement, no descent from $\varphi$, nothing about K1 or K2, and no measurement sourcing; READS lines state detection of the update frame by native readings within this branch only, not detectability in nature (magnitudes scale with $\tau$; interactions are unexamined) and not failure of other observer-level extensions. No manuscript change is proposed. Verification status: paper derivation with exact hand algebra; fourth-order entries (V6–V8, V11) and §3.3's fourth-order statement have a second derivation by the independent result reviewer (paper); the plan's one independent non-author result review is complete and reproduced every verdict and C-pre entry; the optional exact script is not authorized and is not claimed.
