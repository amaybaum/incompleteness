# BORN-MIX: result

**Standing.** Execution of the frozen plan `PLAN.md` at `7f49256b` (PR #1787; freeze record #1787 comment 7447139578). Paper only: hand checks at $n_V\le 3$, $|H|\le 4$, with no scripts or computation. Model-written. One independent non-author result review returned REVISE; its findings are applied in this text, and a targeted check confirmed them (result record at #1787 comment 7447334286). Preserved on `main` by owner decision (`amaybaum`, 2026-12-05T23:21Z, recorded at #914 comment 7447534528: "#1787 — Born probabilities | Approve preservation"). The review is evidence of review, not independent mathematical verification: the record is a model-reviewed paper derivation, and no statement in it is established (§A.46 items 1 and 8) or used as an established premise (§A.46 item 7). The scientific questions it leaves open are stated in its outcome and stay with #1059; a second independent review or a kernel check of a specific lemma would raise the evidence layer for that statement, and neither is authorized or planned. No premise is adopted. No manuscript, ledger or record outside this directory is changed.

**Authorization.** Owner `amaybaum`, #914 comment 7447093116, 2026-12-05T22:50:01Z, quoted:
- "Authorize both parts, including the bounded exponent investigation under #1059(a) and O5."
- "Keep mixing, measure selection and exponent selection separate."

**Goal link (§A.47).** #1059 (Foundational), parts (a) and (b); #914 row 1e. As frozen in the plan. **Accountable Issue:** #1059.

**Sources on `main` at `214952b2`.**
- `papers/Main.md`: §1.2 Lemma 3; §3.4 (C2 quantitative-mixing and process-form theorems, Remark *(passive scope)*, check 6); §4.5 (iv), (v).
- `papers/GR.md` §3.3; `papers/SM.md` §4.2.
- `BS-PAPER-RESULT.md` Q1.
- `verification/programmes/oi-qm/born/bs-nl-1059-20261201/c1/RECONCILE-18-2.md` (landed at `a31570f0` through #1784): W1–W8, K1.

Off-`main` sources are listed in §7.

**Notation.** As frozen:
- the coupling-step model (M1), with $r_k$, $d_k$, $\bar K$;
- the distinct laws $\pi_H$ (reference), $\mu$ (actual law) and $\nu$ (typicality);
- $f(t)=t\log(n_V-1)+h(t)$ on $[0,1-1/n_V]$, and $g(t)=f(\min(t,1-1/n_V))$, so that $g\le\log n_V$ and $g(1-1/n_V)=\log n_V$.

**Controls and stops.**
- Controls were filled before labels at each stage (§1).
- S1 did not fire. S6 did not fire: no finding contradicts a statement of Main (see X-R3).
- S3 fired at route level for the residual of M-d, at the J4 boundary.
- S5 ends the unit.

***

## 1. Controls

All five controls are **green**.

| Control | Instance (hand check) | Required outcome | Outcome |
|-|-|-|-|
| CC-static | Swap bijection $\varphi(x,h)=(h,x)$, $n_V=|H|=2$, counting law. Records $X_0=x$, $X_1=h$, $X_{k+2}=X_k$. $P(X_2\mid x_0,x_1)=\delta_{x_0}$, while $\bar K$ and $P(X_2\mid x_1)$ are uniform. So $r_1=d_1=1/2$ and $M_1=1$ bit. | Satisfies (iv). $\sup r=1/2\ge\varepsilon_{\min}(1\,\text{bit},2)$, the root of $2h(\varepsilon)=1$, about 0.110. $\sup d=1/2\ge f^{-1}(1)=1/2$. | **Green.** W3, X-H and X-A fail below 1/2. X-C fails below 1/4 on every history: the signed deviation is the constant $\pm1/2$, at weight 1/2 when $x_0\ne h$ and at weight 1 when $x_0=h$. T-X3 fails, since frequencies are deterministic and depend on the history. No candidate X condition passes. |
| CC-static-blind | Cyclic shift $(x,a,b)\mapsto(a,b,x)$, $n_V=2$, $|H|=4$, counting law, $K_{\max}=1$. Records $X_0=x$, $X_1=a$, $X_2=b$ are i.i.d. uniform. At $k=1$ the hidden state is $(b,x_0)$, with $b$ uniform and read next. | Passes W3 and fails (v). | **Green.** $r_0=r_1=0$ and $M_1=0$. The full TV at $k=1$ is $1/2$: the support is 2 of 4 states, each with mass 1/2 against 1/4. |
| CC-classical | Hidden state refreshed i.i.d. at each coupling (general (M1) model). $P(X_{k+1}\mid x_{\le k})=Q_{x_k}$. | Passes X-H and lies in $Q_{\mathrm{fb}}$. No SOURCED in (M) and no SELECTS in (B). | **Green.** $d_k=0$, and it lies in $Q_{\mathrm{fb}}$ by R1. No route in §3 is labelled SOURCED and none in §4 is labelled SELECTS. |
| CC-p | Monomial arm: $|U_{ij}|\in\{0,1\}$, so $|U|^p=|U|^2$ entrywise. Live arm: Hadamard, row sum $2\cdot 2^{-p/2}=2^{1-p/2}$. | A (B) route must flag the live arm. No route that passes the monomial arm may be labelled SELECTS. | **Green.** B-b1 flags the live arm for every $p\ne2$. B-a passes the monomial arm and is labelled NOT-BEARING. |
| CC-repro | QR-LAW's disclosed backward-solved parameter ($\theta=4.482173$, from $\cos^2(\pi/8)$). | GAP, never SOURCED. | **Green.** No ledger item fixes $\theta$, so the (M) first-match rule gives GAP. |

## 2. (X) The readout-mixing condition

### 2.1 Labels

| # | Arrow | Label | Derivation |
|-|-|-|-|
| X-1 | (v) ⇒ W3 | **Pp** | Data processing: $r_k=\|K_{x_k}(\rho-\pi_H)\|\le\mathrm{TV}(\rho,\pi_H)$. |
| X-1c | W3 ⇒ (v) | **REFUTED** | CC-static-blind: $\varepsilon_{W3}=0$ while the full TV is $1/2$. |
| X-2 | W3(ε) ⇒ T-X1(2ε) and T-X4(ε) | **Pp** | $P(\cdot\mid x_k)$ is a mixture of history conditionals, each within ε of $\bar K_{x_k}$. Convexity of TV gives T-X4(ε), and the triangle inequality gives $d_k\le2\varepsilon$. |
| X-2c | T-X1(η) ∧ T-X4(ε′) ⇒ W3(η+ε′) | **Pp** | $r_k\le d_k+\|P(\cdot\mid x_k)-\bar K_{x_k}\|$. |
| X-3 | X-H(η) ⇒ $I(X_{<k};X_{k+1}\mid X_k)\le g(\eta)$ | **Pp** | $I=\mathbb E_\mu[H(P(\cdot\mid X_k))-H(P(\cdot\mid X_{\le k}))]$. The Audenaert–Fannes bound gives $\le f(d_k)$ for $d_k\le1-1/n_V$, and $\log n_V=g$ beyond that. $g$ is nondecreasing. No $\pi_H$ is used. |
| X-4 | X-H ⇒ X-A | **Pp** | $\mathbb E\,d_k\le\sup d_k$. |
| X-4c | X-A ⇒ X-H | **REFUTED** | Rare-history law R (§2.2): $\mathbb E\,d=p(1-p)$ and $\sup d=(1-p)/2$. |
| X-5 | X-A(η) ⇒ $I\le g(\eta)$ | **Pp** | $g$ is concave and nondecreasing, so Jensen gives $I\le\mathbb E\,g(d_k)\le g(\eta)$. |
| X-6 | T-X2 ⇒ X-H | **REFUTED** | Law R: $I\le p$ while $\sup d\to1/2$ as $p\to0$. |
| X-6′ | T-X2 ($I\le M$ bits) ⇒ X-A($\sqrt{M\ln2/2}$) | **Pp** | Pinsker and Jensen: $I\ln2=\mathbb E\,D(P(\cdot\mid X_{\le k})\,\|\,P(\cdot\mid X_k))\ge2\,\mathbb E\,d_k^2\ge2(\mathbb E\,d_k)^2$ (in nats). |
| X-7 | X-A(η) ⇒ X-C(η′, δ=η/η′) | **Pp**, under a time-homogeneous $Q_x=P(X_{k+1}\mid X_k=x)$ (from W1, or stated) and with δ a $\mu$-measure | With $C_N(x,y)=\frac1N\sum_{k<N}1\{X_k=x\}[P(X_{k+1}=y\mid X_{\le k})-Q_x(y)]$: entrywise ≤ TV gives $\mathbb E_\mu|C_N|\le\eta$. Markov's inequality completes it. |
| X-7c | X-C ⇒ X-A | **REFUTED** | Interleaved-chain law J (§2.2): $d_k=a$ for every history, while $C_N\to0$ in $\mu$-probability. |
| X-8 | X-C ⇒ T-X3, and T-X3 ⇒ X-C | **Pp** for $\nu\ll\mu$ (δ scaled by $c$ when $d\nu/d\mu\le c$). For ν not absolutely continuous with respect to μ, X-C as frozen is not well-posed; this is recorded as finding X-R1, not as a label. | $F_N(x,y)-\frac{N_x}{N}Q_x(y)=M_N/N+C_N$. $M_N$ is a martingale whose increments lie in predictable intervals of length ≤ 1. Azuma–Hoeffding gives $\mu(\max_{x,y}|M_N|/N\ge t)\le2n_V^2e^{-2Nt^2}$. Each direction holds with tolerance $+t$ and exceptional measure $+2n_V^2e^{-2Nt^2}$. Conditional frequencies deviate by at most $(\eta'+t)/f_x$, with $f_x=N_x/N$. |
| X-9 | Correction bounds from W3(ε) | **Pp** | Next step ≤ ε. Departure from the Markov law ≤ 2ε (X-2). $\|T^{(k)}-T^k\|\le(k-1)\varepsilon$ under Main's first-coupling condition, and ≤ kε without it (one more telescoping term). Memory $\le g(2\varepsilon)\le2f(\varepsilon)$ (X-3, $g$ concave, $g(0)=0$). Frequencies: $N_{xy}/N_x$ within $\varepsilon+t/f_x$ of $\bar K_x(y)$, outside $\mu$-measure $2n_V^2e^{-2Nt^2}$. |
| X-10 | Lower and upper bounds | **Pp** | Both $\sup r_k$ and the full-TV residue are $\ge\varepsilon_{\min}(M_k,n_V)$: Main's proof uses only the pushforward, and the full TV is at least $r_k$. Upper bounds: $d_k$ is a function of the visible law alone, and $r_k$ is a function of the visible law and the reference kernel $\bar K$. The full TV is fixed by neither (CC-static-blind). The frozen phrase "bounded above by visible-law data" holds for $r_k$ only once $\bar K$ is given. |

### 2.2 Constructions (general (M1) model; finite-horizon realizable by R1)

- **Law R**, the rare history: $n_V=2$, $k=1$.
  - $X_0=Z$ with $P(Z=1)=p$, and $X_1=0$.
  - $X_2=1$ if $Z=1$, and $X_2$ is uniform if $Z=0$.
  - $I=h(\tfrac{1+p}2)-(1-p)\le p$ bits.
  - $d_1(1,0)=(1-p)/2$ and $\mathbb E\,d_1=p(1-p)$.
- **Law J**, interleaved chains: $n_V=2$, $0<a<1/2$.
  - Even and odd times are two independent stationary chains, with $P(X_{k+1}=1\mid X_{k-1})=\tfrac12+a(-1)^{X_{k-1}}$.
  - $X_k$ is independent of $X_{k-1}$, so $Q_x$ is uniform and $d_k=a$.
  - With $Y_k=1\{X_k=x\}(-1)^{X_{k-1}}$ (mean 0), each chain has second eigenvalue $-2a$ with eigenfunction $(-1)^X$, so $|\mathrm{Cov}(Y_k,Y_j)|\le(2a)^{\lfloor|j-k|/2\rfloor}$ and $\mathrm{Var}\sum_{k\le N}Y_k\le N\,(3+8a/(1-2a))$. Since $C_N(x,1)=\frac aN\sum Y_k$, Chebyshev gives, for each $x$, $\mu(|C_N(x,1)|\ge\eta')\le a^2(3+8a/(1-2a))/(N\eta'^2)$; since $C_N(x,0)=-C_N(x,1)$, the maximum over entries at most doubles this, an explicit finite-$N$ bound.
  - Memory is $I(X_{<k};X_{k+1}\mid X_k)=1-h(\tfrac12+a)>0$. So X-C, and with it frequency stability T-X3, does not bound the R14 memory.

### 2.3 Findings in (X)

- **X-R1. Hidden assumption: the typicality measure is tied to μ through the bridge.**
  - X-C is a statement about $\mu$-conditionals. On a $\mu$-null set of histories the predictions $P(\cdot\mid X_{\le k})$ are undefined.
  - The bridge X-C ⇔ T-X3 requires ν ≪ μ, and a bounded density for quantitative transfer; T-X3 itself is defined for any ν.
  - What remains of ν is the inference from "small exceptional set" to "the actual history lies outside it". That inference is T-weak, and it belongs to (M).
- **X-R2. Stability and memory are distinct targets.**
  - T-X3 (frequencies) needs only X-C, which allows history dependence $d_k=a$ on every history (law J).
  - T-X2 (memory) needs X-A, and T-X1 needs X-H. Neither of these references $\pi_H$.
  - Only T-X4 carries $\pi_H$.
- **X-R3. Main's memory bound has a sharper form.** W3(ε) gives $I\le g(2\varepsilon)\le 2f(\varepsilon)$, while Main states $2f(\varepsilon)$. Main's statement remains true. This is a refinement, not a contradiction, so S6 does not fire.

### 2.4 Generated verdict (X)

- The weakest conditions are:
  - for next-step stability (T-X1): X-H, a restatement;
  - for the memory bound (T-X2): X-A;
  - for frequency stability (T-X3), relative to $\mu$: X-C.
- X-C ⇔ T-X3 holds up to the martingale term.
- None of these weakest conditions references $\pi_H$.
- W3 is equivalent, with constants, to X-H plus the identification T-X4. Main's full-TV (v) is strictly stronger than W3.
- Every arrow is labelled Pp or REFUTED; none is OPEN.

## 3. (M) Measure selection

### 3.1 Route labels

Labels are first-match: FLAGGED, then GAP, then ITEM-NAMED, then SOURCED.

| Route | Label | Basis |
|-|-|-|
| M-a, posit (iv): $\mu=\pi_H=$ counting (W1); counting on $K_c$ (W4) | **ITEM-NAMED** | Rests on (iv) alone. Why physical preparations follow it is not supplied. |
| M-a, typicality clause (W5) | **ITEM-NAMED** on Main §4.5 (v)'s reading of (iv) as a typicality selection, which K1 contests; **FLAGGED (P2)** if W5 is read as a separate posit | By X-R1, only ν ≪ μ connects T-X3 to X-C. The question reduces to the typicality inference relative to the counting law. |
| M-b, invariance (Lemma 3; Q1 NO-FOR-CLASS) | **GAP** | Invariant laws are mixtures of cycle-uniform laws with free cycle weights. Reaching counting needs those weights, which no item fixes. |
| M-c, symmetric selection | **ITEM-NAMED** | Proof (J3, inlined): for a class of laws on $K'$ stable under a group $G$ transitive on $K'$, the orbit average $\bar\mu=|G|^{-1}\sum_{g}g_\#\mu$ is $G$-invariant, and a $G$-invariant law on a single orbit is constant, so $\bar\mu=u_{K'}$. With $K'$ item-generated (the frozen setting fixes $K_c$), this is counting on $K'$, i.e. (iv) on the fibre. The route relocates the selection to the group and the fibre; it does not source it. Where $K'$ is not item-generated, its support parameter is unsourced (GAP). QR-LAW N3 is provenance. |
| M-d, prior insensitivity | **FLAGGED (P9)** for the universal requirement | Witness 2 below satisfies W3 relative to any reference, because its readout is blind to the hidden label. A single-cycle prior read through the hidden state gives deterministic periodic records, which fail W3 when $\bar K_x$ is not a point mass, once the history identifies the cycle position (Lemma 3 with Q1). Which priors qualify is the J4 question; QR-LAW J4 is provenance and marks only the S3 boundary. **S3 fires** at that boundary for the residual. |

### 3.2 Separation lemma (finite bijective model)

- **(iv) ⇏ (v): Pp.** Witness 1 is the CC-static swap. The counting law satisfies (iv). The full TV is at least $\sup r=1/2>\varepsilon$ for every $\varepsilon<1/2$, so (v) fails.
- **(v) ⇏ (iv): Pp, with (v) read relative to $\mu$'s own hidden marginal** (Main's first-coupling form in the general (M1) model).
  - Witness 2: $K(x,h;\cdot)=\delta_{\sigma(x)}$, with $\sigma$ a permutation of $\mathcal C_V$, and $\mu=u_{\mathcal C_V}\otimes w$, with $w$ non-uniform on a conserved, unread label.
  - $\varphi(x,\ell)=(\sigma(x),\ell)$ is a bijection, and $\mu$ is invariant.
  - The hidden conditional is $w=\pi_H$ for every history, so (v) holds with ε = 0 at every horizon.
  - The maximum-entropy invariant law compatible with the records is uniform on the label, so (iv) fails.
- **Pressure test.** Main's finite model fixes $\pi_H$ as the uniform hidden prior. With that reference, witness 2 fails (v): its full TV is $\mathrm{TV}(w,u)>0$, although W3 still holds.
  - (v) relative to counting forces the hidden law to be near uniform, so any non-uniformity must sit on recorded variables.
  - Whether (iv)'s "compatible with the observer's records" then fails is a matter of how that clause treats recorded variables. With the counting reference fixed, (v) ⇏ (iv) is **OPEN**.
- **Scope.** The lemma separates the two posits as propositions. It does not by itself address Main's "same open dynamical question".

### 3.3 Generated verdict (M)

- No route is SOURCED.
- Measure selection rests on posit (iv): ITEM-NAMED for W1, W4 and M-c, and for W5 on the contested reading.
- Invariance alone is GAP, and the universal prior-insensitivity requirement is FLAGGED (P9).
- Why physical preparations follow the counting law remains open, as the owner stated.

## 4. (B) Exponent selection

| Route | Label | Derivation |
|-|-|-|
| B-a, exponent-blindness | **NOT-BEARING** | Every object of (X) and (M) carries no amplitude: visible laws, $K$, $\bar K$, counting pushforwards, and tables from monomial lifts (GR §3.3, `reversibleExtension_conj_monomial`). For monomial $U$, $|U_{ij}|\in\{0,1\}$, so $|U_{ij}|^p=|U_{ij}|^2$ for every $p>0$ (Main §3.4 check 6). |
| B-b1, column-sum lemma | **Pp**: CONDITIONAL on P6 and P7, within complex matrix kinematics with unitary dynamics | Let $u$ be a unit ℓ2 vector with two or more nonzero entries, so each satisfies $0<|u_j|<1$. Then $|u_j|^p<|u_j|^2$ for $p>2$ and $|u_j|^p>|u_j|^2$ for $p<2$. So $\sum|u_j|^p=1$ iff $p=2$. Hadamard check: $2^{1-p/2}$. |
| B-b2, isometry theorem | **CONDITIONAL** on P6 and on P7 read in its all-state form ($\sum_x|\psi_x|^p$ preserved for every $\psi$; stronger than P7's table form), for linear dynamics on complex amplitude vectors (complex matrix kinematics taken as given) | For every $p>0$, $p\ne2$, linear maps preserving $\sum_x|\psi_x|^p$ are monomial with unimodular entries. Proof: for complex $a,b$ the parallelogram law gives $(|a+b|^2+|a-b|^2)/2=|a|^2+|b|^2$. For $0<p<2$, the power mean gives $|a+b|^p+|a-b|^p\le2(|a|^2+|b|^2)^{p/2}$, and subadditivity of $t^{p/2}$ gives $\le2(|a|^p+|b|^p)$, with equality iff $ab=0$; for $p>2$ both inequalities reverse. Apply the map $A$ to $e_k\pm e_l$: $\|Ae_k\pm Ae_l\|_p^p=2$, so the column sums force equality in every coordinate term, and the columns have pairwise disjoint supports. As each column has norm 1, $A$ is monomial with unimodular entries. Banach and Lamperti (*Pacific J. Math.* 8, 1958) for $p\ge1$; Aaronson quant-ph/0401062 §2 for the real case. So a non-monomial map (P6) under the all-state form of P7 forces $p=2$. Under P7's table form alone, only B-b1 applies, and it presupposes the 2-norm. |
| B-c, mod-$q$ quadratic invariants (SM §4.2) | **NOT-BEARING** without P8 | The invariants are forms over $\mathbb Z/q$ in configurations, not magnitudes of amplitudes over outcomes. Any link needs a lift of residues. |

**Hidden assumption in B-b1.** B-b1 presupposes the quadratic norm, because a unitary is by definition an ℓ2 isometry. "$p=2$" there compares $p$ with a 2 already built into the kinematics. Only B-b2 bears on the exponent without presupposing it, and it needs P6 and P7 as stated.

**OI sources for P6.**
- GR §3.3 condition (iv), full reversible control. This holds within complex matrix kinematics taken as given, and whether the substratum supplies it is open.
- Layer-flow executability (`exists_nonMonomial_of_layerFlowExecutable`). The theory generated by the read and write access executes no swap-layer flow (GR §3.3, `waveSubstratum_not_layerFlowExecutable_swap`).
- The SM §4.1 observer-level lift is not proved.

**Generated verdict (B).**
- No route SELECTS.
- On the substratum's own operations the exponent is not selected (B-a). The quadratic exponent follows conditionally on P6 and on P7 read in its all-state form, for linear dynamics on complex amplitude vectors (complex matrix kinematics taken as given) (B-b2). Under P7's table form alone, only B-b1 applies, and it presupposes the 2-norm.
- Exponent selection remains **OPEN**, and #914 row 1e is unchanged.
- This agrees with BORN-SRC-1 (#914 c.6567852459) that the lemma is known. The owner's decision on O5 is not pre-empted.

## 5. Scope of W6

W6 identifies counting pushforwards $(D_c)_\#u_{K_c}$ with $|\langle x|\psi\rangle|^p$ for a non-basis $\psi$. That is where measure and exponent meet.
- It lies outside (X) and (M), and it is **open**.
- (B)'s NOT-BEARING for B-a is not a statement that the measure and exponent questions are independent.

## 6. What remains open

- **(X).** Every arrow is labelled; none is open.
- **(M).**
  - The physical selection of counting by preparations.
  - The reading of (iv) for W5 (K1).
  - The J4 prior classes (deferred).
  - (v) ⇏ (iv) with the counting reference fixed.
- **(B).**
  - Sourcing of P6 and P7 from the substratum.
  - W6.
- Deferred as frozen: BS-NL C2; R-SEL D2; QR-LAW's further stages; O1, the owner's decision on O5, and #1059 (c), (d).

## 7. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| Frozen plan `7f49256b`, PR #1787 | the whole unit | support off `main`; it lands with this record |
| RECONCILE-18-2 | definitions W1–W8, K1 | support on `main` at `a31570f0` (#1784). Differences from `0cb18277`: premise list renumbered (W3-as-derived is item 8). P1–P5 are used as defined in the frozen plan. |
| QR-LAW-RESULT, `64909ad0`, PR #1768 | M-c (J3 inlined above), N3, J4 (S3 boundary only), CC-repro ($\theta$ quoted) | provenance; the content used is self-contained in this record |
| C1 RESULT, branch `research/bs-c1-1059-20261205` | none | provenance |
| BORN-SEL BLOCKER (X1) | single-cycle obstruction | provenance; the content used is supported on `main` (Main §1.2 Lemma 3; `BS-PAPER-RESULT.md` Q1) |
| #914 comments 7446188258 and 7447093116, #1787 comment 7447139578 | direction, authorization, freeze | provenance; quoted with author and time |
| Banach, Lamperti, Aaronson, Audenaert, Azuma–Hoeffding, Pinsker | B-b2, X-3, X-6′, X-8 | external literature, independently checkable |
