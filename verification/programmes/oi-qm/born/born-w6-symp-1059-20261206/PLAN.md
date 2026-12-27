# Lane 2 unit plan: native counting and the Weil identification (BORN-W6-SYMP)

Planning only (#914 comment 7461487579). Nothing is executed, adopted or established. Sources are at `origin/main` `2f8544bb`.

## 1. Goal link (§A.47)

The plan serves #1059 (Foundational), part (a), and the W6 junction of #914 row 1e. The lane criterion is "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule". On the additive odd-prime fragment, the unit decides whether native preparations admit a quantum model in which amplitudes do work, or whether the fragment is eliminated as a W6 mechanism.

No reachable outcome meets the lane criterion: each is an impossibility or a candidate without supplied physical support (§6).

## 2. Question

**Objects.**
- H0 is defined in Main §3.1 and BORN-EXP T5; W4 and W6 are defined in RECONCILE-18-2 §3.
- The fragment is ledger item (xiii) with $F=A$ symmetric over $\mathbb Z/q$, $q$ an odd prime. The update is $M(p,c)=(c,Ac-p)$, with period $P$ (Main §4.5; SM §4.1.2).
- $\mathcal P$ is the set of SM §4.1.2's fixed-rest preparations: a free region $R$, with every other site's pair fixed.
- A functional is readable at time $t$ if it is a row of $(0\,|\,I)M^t$.

**T1 (no-go under HW).** A preparation in $\mathcal P$ with a fixed site $j$ has a readable conflicting pair in its constraint space: $c_j$ at $t=0$, and $p_j$ at $t=P-1$, since $M^{-1}(p,c)=(Ap-c,p)$. Here $\omega(p_j,c_j)\neq0$. Deterministic outcomes for two Weyl operators with $ZX=\zeta XZ$, $\zeta\neq1$, are impossible. So no density operator on $\mathbb C^{q^n}$ reproduces the counting laws under the Weil-covariant identification.

T1 excludes that identification only, not a Born representation: Main §3.4 (**Dilation existence**; *Remark (coherent extension)*) gives a fixed-basis one through a deterministic dilation, the §3.4 dilation below.

Checked exactly at $q=3$, ring $L=2$ (period 6): with site 1 fixed at $(a,b)$, $c_0$ is $a$ at $t=2$ and $b$ at $t=3$, for all nine $(a,b)$; likewise on rings with $q\in\{3,5\}$, $L\le5$.

**T2 (linear identifications).** The class $\mathcal I$ of linear Weyl identifications consists of the $M$-invariant alternating forms $\Omega$ under which current slices are isotropic. HW is $\Omega=\omega$; the §3.4 dilation's permutation model is $\Omega=0$. For $n\ge3$, any $\Omega$ under which every preparation in $\mathcal P$ is isotropic is zero: two of the functionals $p_k,c_k$ involve at most two sites, and a single-site free region outside them fixes both. $M$-invariance is not used. Hence T1's argument excludes every nonzero $\Omega$ for $n\ge3$. On the ring with $L=2$, whose two neighbours coincide, $\Omega=p_0\wedge c_1+p_1\wedge c_0$ is $M$-invariant, nondegenerate and meets both conditions. T2 is not a target of the unit.

**DQ (decisive, either way).** Here $\mathcal P$ takes $R\neq\emptyset$. A model at $(q,n)$ is a finite-dimensional Hilbert space $H$, a unitary $U$, a projective measurement $\{P_y\}_{y\in(\mathbb Z/q)^n}$ and a density operator $\rho_c$ for each $c\in\mathcal P$, such that (i) for every $c$, every $t\in\{0,\dots,P-1\}$ and every $y$, $\operatorname{tr}(\rho_c\,U^{-t}P_yU^t)$ equals the fraction of $c$'s fibre whose current slice at $t$ is $y$ (the counting laws, single-time only); and (ii) whenever the fibre of $c\in\mathcal P$ is the disjoint union of the fibres of $c_1,\dots,c_k\in\mathcal P$, $\rho_c=\sum_i(|c_i|/|c|)\,\rho_{c_i}$ (hypothesis HM, §5). Let $K$ be the smallest $U$-invariant subspace containing every $\operatorname{supp}\rho_c$, with projector $\Pi_K$. Does every model satisfy $[U^{-s}P_yU^s,\,U^{-t}P_{y'}U^t]\,\Pi_K=0$ for all $s,t\in\{0,\dots,P-1\}$ and all $y,y'$? Main §3.4's coherent-extension remark leaves this open. Without (ii), DQ is decided `noncommuting-model` at every $(q,n)$: place the fully free preparation on a Fourier block (maximally mixed state) and every other preparation in the §3.4 dilation's permutation model. On preparations whose readouts are all deterministic, commutation holds on their supports. At $(q,n)=(3,2)$, the Weil model of T2's $\Omega$ satisfies (i) and (ii): the single-site preparations go to the stabilizer states of their fixed pairs, and both single-site partitions average to the maximally mixed state. Its readouts $c_0$ at $t=0$ and $t=2$ pair to $\Omega(c_0,p_1)\neq0$, so it is a candidate `noncommuting-model`, and the decisive case is $n\ge3$.

## 3. Starting point

**Reused.**
BORN-MIX B-a (exponent not selected natively), B-b2, CC-p; JOINT-REASSESS (`verification/audits/physical-realization/joint-gaps-914-20261206/`) F-4, P12; Main §3.4 **Dilation existence** and the coherent-extension remark; SM §4.1.2 (holders record a full initial pair; `ring_half_turn_swap`); `OIBridge/WeylTwirl.lean` (`W_commute_iff`, `isotropic_iff_commute`, over $\mathbb F_2$); `updateLevel_symplectic_inert`.

Settled: H0–H3 and P6 open; W6 not supplied by §18.2.

**Literature (abstracts and summaries read; full texts are read before freeze).**
- Gross 2006 (J. Math. Phys. 47, 122107): in odd dimension, only stabilizer pure states have non-negative Wigner function.
- Gibbons–Hoffman–Wootters 2004 (Phys. Rev. A 70, 062101): finite-field phase space.
- Spekkens 2016, "Quasi-quantization": classical complementarity (only Poisson-commuting variables known; affine symplectic maps) reproduces the stabilizer theory for odd prime $d$.
- Catani–Browne 2017 (New J. Phys. 19, 073035): the same, in all odd dimensions.

These results are cited as known mathematics, without novelty or "derived" claim.

Corpus search (§A.19): nothing on `main` relates fixed-rest preparations to these.

Threads: #1059 comments 7453643987, 7454277101; #914 comment 7456448380.

## 4. Preserved results

Main §3.1 (i)–(iv); the §3.4 dilation; BORN-MIX (iv)⇏(v) and B-a; P12; SM §4.1.2 (no preparation at even $q$, readiness budget); polarization O2. A contradiction stops the unit (S1).

## 5. Hypotheses

No premise of the framework is added or weakened, and the posit ledger is untouched.

**HW (Weil-covariant identification).**
- *Physical property:* the coherent theory in W6 acts on current-slice readouts covariantly with the native symplectic update.
- *Mathematical form:* current slices are the computational basis of $\mathbb C^{q^n}$, and $M\mapsto W(M)$.
- *Support:* mathematically consistent; no physical support sourced; no empirical support.
- *Role:* T1 is conditional on HW; T2 extends it to class $\mathcal I$ for $n\ge3$, and DQ widens it under HM.

**HM (mixture consistency).** *Physical property:* a preparation whose fibre is a union of preparations' fibres is the ignorance mixture of those preparations, since its counting law is their weighted mixture. *Mathematical form:* $c\mapsto\rho_c$ respects disjoint fibre unions with counting weights (DQ (ii)). *Support:* mathematically consistent and standard (convex-linearity of preparations); physically motivated by the counting construction, not derived from it; no empirical support. *Role:* without it DQ is trivial (§2).

Classical complementarity is not an input. By T1, SM §4.1.2's own preparations violate it, so imposing it would be a premise change under §A.50 item 6, outside this unit.

## 6. Decision rule (preregistered)

Labels come from the checks, and only over green controls.

**Controls.**
- K-symp: $M^\top JM=J$ exactly.
- K-neg: $(c,Ac-Bp)$, $B=\mathrm{diag}(1,2)$, is neither symplectic nor anti-symplectic (checked at $q=3$, $n=2$).
- K-pos: a coset that constrains only current values matches its stabilizer Born table under HW, in $\mathbb Q(\zeta_q)$.
- K-comm: the commutation test returns "commuting" for the permutation model and "non-commuting" for HW on an isotropic fibre.

**Labels.**
- **T1:** `proved`; or `refuted`, given a fixed-site preparation with no readable conflicting pair.
- **DQ:** `classical-only`, if proved, conditional on HM and stated for the $(q,n)$ the proof covers; or `noncommuting-model`, given an exact model satisfying DQ (i) and (ii) at the stated $(q,n)$, with a non-commuting pair on $K$.
- **Otherwise:** `open`, naming the remaining step.

**What each outcome would establish.**
- *`classical-only`* (every model in DQ's class, conditional on HM, at the $(q,n)$ the proof covers):
  - In the covered class every model is interference-free: $|\cdot|^2$ coincides with counting and is not selected over $|\cdot|^p$ (B-a).
  - This eliminates the additive fixed-rest fragment as an H0 or W6 mechanism for that class.
  - It names a condition necessary on this route: an update outside the additive odd-prime fragment, or a preparation class that never fixes a conflicting pair; the second is a premise change.
- *`noncommuting-model`*: a candidate identification beyond HW, with its data, and no physical justification supplied.
- No outcome derives H0's power form, reaches even $q$ or non-additive $F$, or decides OI's coherent theory.

## 7. Method

**Lean-first, not Lean-only.**
- T1 follows from $M^P=I$ and the Weyl relation; Lean is not the right route.
- The Lean target is a proof of DQ (Mathlib `Matrix`, projections).
- A witness for `noncommuting-model` is checked in exact arithmetic.

**Step 1 (cheap; controls and T1).** Exact enumeration at $q\in\{3,5\}$, $n\le5$, in under one CPU-minute:
- the controls;
- T1's pair at every fixed site;
- the exact check of the $(3,2)$ candidate, with $U$ constructed explicitly as the Weil representation of $M$ for $\Omega$, against DQ (i) and (ii);
- for DQ at $q=3$, $n=3$: the support graph of $\mathcal P$, which bounds $\dim K$ from below.

**Step 2.**
- A paper attempt at DQ in both directions: a commutation proof, or an exact counter-model at $q=3$, $n=3$.

**Step 3.** Lean for DQ, only if Step 2 proves it.

**Stops.** S1, contradiction with §4; S2, a hypothesis outside §5 needed; S3, budget exceeded (stop with the gap named).

## 8. Scope limits

- Each no-go holds for its class of identifications on the additive odd-prime fragment (HW: on $\mathbb C^{q^n}$). None is a no-go for Born representations (the §3.4 dilation).
- No outcome derives the Born rule or H0, or sources H1 or P6 (Lane 3).

## 9. Resources

One writer, one independent non-author reviewer, two sessions, ordinary CI, no new infrastructure.

## 10. Risks and hidden assumptions (§A.31)

- **The assumption most likely to be wrong** is that fixed-rest preparations are native. If Lane 1 finds that an embedded observer cannot fix a full pair, T1's premise lapses, and $\mathcal P$ is replaced by Lane 1's class.
- A favourable `noncommuting-model` gets maximum skepticism.
