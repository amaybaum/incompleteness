# BORN-W6-SYMP: result

**Standing.** Execution of the unit plan `PLAN.md` in this directory, the text posted at #1059 comment 7462392963 with its preamble and footer omitted; sources at `origin/main` `2f8544bb`. Paper proofs and exact computations; no Lean. Model-written. The one independent non-author review the approval provides for (verdict REVISE, text corrections only) is summarized on #1059 with this record's results; it re-ran every script with byte-identical outputs and recomputed ℓ_t, E·F·E = E/q, the (3,2) model and a T4 case with independent code, and its fixes are applied here. A model's review is evidence of review, not independent mathematical verification (§A.46 item 8). Nothing here is established (§A.46 items 1 and 7), no premise is adopted, and no manuscript, posit-ledger entry, registry or record outside this directory is changed.

**Authorization.** Owner decision recorded at #1059 comment 7462605179 (`amaybaum`, 2026-12-06T18:34:35Z) and #914 comment 7462604823 (2026-12-06T18:34:34Z), quoted: "Run the plan as posted on #1059: paper proofs and small exact checks, Lean only for a non-trivial decisive proof, on a research branch, one independent review; no merge, no premise change."

**Goal link (§A.47).** As in the plan: #1059 (Foundational), part (a), and the W6 junction of #914 row 1e. The lane criterion is "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." No outcome of this unit meets it (§6).

**Hypotheses carried.**
- **HW** (Weil-covariant identification, plan §5): used by T1 and by the controls K-pos and K-comm only.
- **HM** (mixture consistency, DQ (ii)): used by every statement about DQ. T3 (a)–(d) use only its weakest instance: for each site $i$, the fully free state is the average of the single-site states free at $i$. T3 (e) also uses, for each preparation $c$ and each $i\in R$, the instance writing $\rho_c$ as the average of the $\rho_{i,v}$ whose fibres partition $F_c$, so that every support lies in $S$.

Neither has physical support supplied here, and neither has empirical support.

**Notation.** As in the plan. The ring has $L=n$ sites. $V=(\mathbb Z/q)^{2n}$ holds the points $x=(p,c)$, the update is $M(p,c)=(c,Ac-p)$ with period $P$, and $C_t=(0\,|\,I)M^t$ is the slice map at time $t$. For a model, $Q_t(y)=U^{-t}P_yU^t$, $\rho_{i,v}$ is the state of the single-site preparation free at $i$ with rest $v$, and $S=\operatorname{supp}\rho_{\rm free}$. The space $K$ is the smallest $U$-invariant subspace containing every support. Further:

$$\mathrm{Im}_i^{(t)}=C_t(\text{site-}i\text{ directions}),\qquad \ell_t=\bigcap_i \mathrm{Im}_i^{(t)}\subseteq(\mathbb Z/q)^n .$$

***

## 1. Controls

All preregistered controls are green. Two countercontrols were added for the DQ computations (§4), and both are green.

| Control | Instance | Required | Outcome |
|-|-|-|-|
| K-symp | $M^\top JM=J$ mod $q$; rings $q\in\{3,5\}$, $L=2,\dots,5$ | holds | holds at all eight (`step1.out`) |
| K-neg | $(c,Ac-Bp)$, $B=\mathrm{diag}(1,2)$, $q=3$, $L=2$ | neither symplectic nor anti-symplectic | neither |
| K-pos | coset $\{c=b\}$, $p$ free, state $\lvert b\rangle\langle b\rvert$ under HW at $(3,2)$; $U$ the explicit Weil operator | Born table equals counting law, in $\mathbb Q(\zeta_3)$ | equal for all $b,t,y$ |
| K-comm | the commutation test on the permutation model, $(3,2)$; and on HW with state $\lvert0\rangle\langle0\rvert$ ($\dim K=3$) | "commuting"; "non-commuting" | "commuting"; "non-commuting" |
| K-blur (added) | the DQ (i) check on a clock model with a Fourier block where the readout is fixed by the counting laws: at $t=0$ ($\ell_0=0$); along $e_0\notin\ell_1$ at $t=1$; inside the window at $t=P-1$ (all at $(3,3)$); at $t=3$ for $(3,4)$, where $\ell_3=0$ | DQ (i) fails | fails in all four (`dqneg.out`) |

The Weil operators are built explicitly as a twirl $T=\sum_h W(h)\,E\,W(hM)^\dagger$. The check confirms $W(f)\,T=T\,W(fM)$ for all 81 functionals, and $TT^\dagger=\lambda I$ with $\lambda$ rational. Readouts are $Q_t(y)=T^{-t}\lvert y\rangle\langle y\rvert T^t$. All arithmetic is exact, in $\mathbb Z/q$, $\mathbb Q$ and $\mathbb Q(\zeta_q)$.

## 2. T1 (no-go under HW): `proved`

**Statement (under HW).** Let $c\in\mathcal P$ fix site $j$. Then $c_j$, read at $t=0$, and $p_j$, read at $t=P-1$, are deterministic on $c$'s fibre, and $\omega(p_j,c_j)\neq0$. Hence no density operator on $\mathbb C^{q^n}$ reproduces $c$'s counting laws when the readouts are the eigenprojections of $W(C_t)$, with $U$ the Weil operator of $M$.

**Proof.** The row $j$ of $C_0$ is $c_j$. The row $j$ of $C_{P-1}=(0|I)M^{-1}$ is $p_j$, since $M^{-1}(p,c)=(Ap-c,p)$. Both functionals are constant on a fibre that fixes site $j$. Under HW, deterministic outcomes would make the state a common eigenvector of $W(c_j)$ and $W(p_j)$. But $W(c_j)W(p_j)=\zeta^{\pm1}W(p_j)W(c_j)$, and the phase is $\neq1$.

**Exact checks.**
- The readable pair and $\omega=1$, by linear algebra on all eight rings.
- By enumeration, every (preparation, fixed site) case: 18 at $(3,2)$, 513 at $(3,3)$ and 50 at $(5,2)$.
- The plan's witness at $(3,2)$: with site 1 at $(a,b)$, $c_0$ reads $a$ at $t=2$ and $b$ at $t=3$, for all nine $(a,b)$.
- Under HW at $(3,2)$, $E\,F\,E=E/q$ for the deterministic projectors $E=Q_{P-1}(p_j{=}a)$ and $F=Q_0(c_j{=}b)$, for all $j,a,b$. So $E$ and $F$ have no common unit vector.

**Scope.** T1 excludes the Weil-covariant identification on $\mathbb C^{q^n}$ for this fragment. It is not a no-go for Born representations: Main §3.4 (**Dilation existence**; *Remark (coherent extension)*) gives a fixed-basis one on an enlarged space.

## 3. The $(3,2)$ candidate: exact

The model is the Weil representation of T2's $\Omega=p_0\wedge c_1+p_1\wedge c_0$ on $\mathbb C^9$, where $p_0$ shifts the $c_1$ register and $p_1$ the $c_0$ register.

- **$\Omega$.** The commutation exponents realize $\Omega$. It is $M$-invariant and has rank 4 mod 3.
- **$U$.** Built explicitly by the twirl above, with the intertwining checked for all 81 functionals. $U^6$ is a scalar multiple of $I$, so $Q_{t+6}=Q_t$.
- **States.** The single-site preparations go to the stabilizer projectors of their fixed pairs, which are rank-one Hermitian projectors. The free preparation goes to $I/9$.
- **DQ (i).** The Born law equals the counting law for all 19 preparations, $t=0,\dots,5$ and all $y$: 1026 exact entries.
- **DQ (ii).** Each of the two single-site partitions of the free fibre averages to $I/9$. No other disjoint-union relation exists in $\mathcal P$ at $n=2$: a row and a column of the $9\times9$ grid always meet.
- **$K$.** $\dim K=9$.
- **Non-commuting pair.** $C_2$'s component 0 is the functional $p_1$, with $\Omega(c_0,p_1)\neq0$. The commutator $[Q_0(c_0{=}0),Q_2(c_0{=}0)]$ has nonzero entries $\tfrac13$. The commutation test on $K$ returns "non-commuting".

This is an exact model satisfying DQ (i) and (ii) with a non-commuting pair on $K$ at $(q,n)=(3,2)$. It also satisfies DQ (i) at every $t\ge0$. Its non-commuting readouts read $c_0$ and $p_1$, and no preparation in $\mathcal P$ fixes both at $n=2$; this is the step that fails at $n\ge3$ (T3 (c)).

## 4. DQ for $n\ge3$

### 4.1 As preregistered: `noncommuting-model`, by a window artefact

**T5 (paper, any $(q,n)$).** Let $H=\mathbb C^V\otimes\mathbb C^{P+1}$, $U\lvert z,j\rangle=\lvert Mz,\,j+1\bmod (P+1)\rangle$, and $\rho_c=\lvert F_c\rvert^{-1}\sum_{x\in F_c}\lvert x,0\rangle\langle x,0\rvert$, with $F_c$ the fibre of $c$. On sectors $j<P$ let $P_y$ read $c(z)=y$. On sector $P$ let $P_y$ be any projective measurement that does not commute with the classical $p$-readout, for example the Fourier blocks along $e_{p_0}$. Then:
- for $t\le P-1$, $U^t\lvert x,0\rangle=\lvert M^tx,t\rangle$, so $Q_t$ is the classical slice readout on sector 0, and (i) holds;
- (ii) holds, since $\rho_c$ is linear in the indicator of $F_c$;
- $K=H$, and $[Q_0,Q_1]\,U^{P-1}\lvert x,0\rangle=U^{P-1}[Q_{P-1},Q_P]\lvert x,0\rangle\neq0$.

**Exact.** At $(3,3)$ (all 271 preparations) and $(3,4)$ (all single-site preparations; the rest follow by linearity, each fibre being a disjoint union of single-site fibres):
- the projective-measurement blocks are exact;
- DQ (i) holds at $t=0,\dots,P-1$;
- $[Q_0(y),Q_1(y')]\,U^{P-1}\lvert0,0\rangle\neq0$ (`dq.out`).

The preregistered rule therefore assigns `noncommuting-model` at $(3,2)$ (§3), $(3,3)$ and $(3,4)$, where the models are checked exactly; T5 gives the same construction at every $(q,n)$. The models satisfy HM (DQ (ii)).

### 4.2 Adversarial pass (§A.31)

T5's non-commutation sits on $U^mS$ with $m+t\ge P$. There it is the readout at a time outside the window of DQ (i), which the counting laws do not constrain. The witness exhibits no structure of the counting laws. The pass therefore tests two variants outside the preregistered question, neither adding a hypothesis to plan §5:
- **DQ+**: DQ (i) required at every $t\ge0$, which narrows the model class;
- commutation on $S$ alone, which weakens the conclusion.

**T3 (paper).** Let $n\ge3$. Take a model satisfying (ii), and (i) at a set of times $\mathcal T\ni0,P-1$. Then:
- (a) For each site $i$, $S=\bigoplus_v S_{i,v}$, an orthogonal sum, where $S_{i,v}=\operatorname{supp}\rho_{i,v}$.
- (b) Let $E$ be a readout projector at $t\in\mathcal T$ that is constant on every fibre free at $i$. Then $E$ maps $S$ into $S$ and acts on $S_{i,v}$ as $0$ or $1$.
- (c) The $2n$ readouts $c_k$ (at $t=0$) and $p_k$ (at $t=P-1$) commute pairwise on $S$. Hence $S=\bigoplus_{x\in V}S_x$, the joint eigenspaces, and $S_{i,v}=\bigoplus_{x\in F_{i,v}}S_x$.
- (d) If $t\in\mathcal T$ and $\ell_t=0$, then $Q_t(y)|_S=\sum_x[C_tx=y]\,\Pi_{S_x}$.
- (e) Under DQ+, if $\ell_t=0$ for every $t<P$, then $[Q_s(y),Q_t(y')]\,\Pi_K=0$ for all $s,t\ge0$ and all $y,y'$.

*Proof.*
- (a) HM gives $\rho_{\rm free}=q^{-2(n-1)}\sum_v\rho_{i,v}$, so $S=\sum_v S_{i,v}$. For $v\neq v'$, some $c_k$ or $p_k$ with $k\neq i$ is deterministic on both preparations with different values. It is readable at $t=0$ or $t=P-1$, so the two supports lie in orthogonal eigenspaces.
- (b) By (i), $\operatorname{tr}(\rho_{i,v}E)\in\{0,1\}$. For a projector $E$ and a state $\rho\ge0$, this makes $E$ act as $1$ or $0$ on $\operatorname{supp}\rho$. Then use (a).
- (c) $c_k$ and $p_l$ are both constant on fibres free at any $i\notin\{k,l\}$, which exists because $n\ge3$. By (b), both act as scalars on each $S_{i,v}$, so they commute on $S$. Readouts at one time commute because they come from one projective measurement. Each $S_{i,v}$ lies in $\bigoplus_{x\in F_{i,v}}S_x$; summing over $v$ gives $S$ on both sides, so the inclusions are equalities.
- (d) Let $G_i(a)=\sum_{y\in a}Q_t(y)$ for $a\in(\mathbb Z/q)^n/\mathrm{Im}_i^{(t)}$. It is constant on the fibres free at $i$, because $C_t(F_{i,v})$ is a coset of $\mathrm{Im}_i^{(t)}$. By (b) and (c), $G_i(a)$ acts on $S_x$ as $[C_tx\in a]$. Since $\ell_t=0$, the map $y\mapsto(y\bmod\mathrm{Im}_i^{(t)})_i$ is injective, so $Q_t(y)=\prod_iG_i(y\bmod\mathrm{Im}_i^{(t)})$ acts on $S_x$ as $[C_tx=y]$.
- (e) By (ii), each $\rho_c$ is the average of the $\rho_{i,v}$ whose fibres partition $F_c$ ($i\in R$), so every support lies in $S$ and $K=\operatorname{span}_{m\ge0}U^mS$; and $[Q_s,Q_t]\,U^m=U^m[Q_{s+m},Q_{t+m}]$. Under DQ+, the counting laws and $\ell_t$ are $P$-periodic. Apply (d) at $s+m$ and $t+m$. $\square$

T3 uses neither HW nor any relation between $U$ and $M$. The $(3,2)$ candidate shows where $n\ge3$ is used: at $n=2$ no preparation fixes $c_0$ and $p_1$ together, and its non-commuting pair is exactly that one.

**T4 (paper, any $(q,n)$).** If $\ell_{t_0}\neq0$ for some $t_0$, there is a model satisfying DQ+ and (ii) with $[Q_0,Q_{t_0}]$ nonzero on $S$.

*Construction.* Use the clock model of T5 with period $P$, so that $U^P=I$, and its states, so that (ii) holds. Sector $j$ is classical where $\ell_j=0$. Where $\ell_j\neq0$, fix $\delta\neq0$ in $\ell_j$ and take Fourier blocks on the orbits $\{z_0+mw\}$ with $c(w)\in\langle\delta\rangle$, labelled $y=c(z_0)+k\delta$. The diagonal law is then $q^{-1}[\,y-C_jx\in\langle\delta\rangle\,]$. A fibre free at $i$ pushes forward to the uniform law on a coset of $\mathrm{Im}_i^{(j)}\supseteq\ell_j$, which is $\ell_j$-translation invariant, so (i) holds. Choose $w$ so that $M^{-j}w$ has a nonzero $c$-part; this is possible because $C_j^{-1}(\langle\delta\rangle)$ has dimension $n+1$, while the vectors with zero $c$-part form a subspace of dimension $n$. Then $Q_j$ couples points with different currents while $Q_0$ reads currents, and the two do not commute.

**Exact computation of $\ell_t$** (`dq.out`):

| $(q,L)$ | $P$ | $\dim\ell_t$, $t=0,\dots,P-1$ |
|-|-|-|
| (3,3) | 9 | 0 1 1 1 0 1 1 1 0 |
| (3,4) | 12 | all 0 |
| (3,5) | 15 | 0 0 1 0 1 1 0 0 0 1 1 0 1 0 0 |
| (5,3) | 15 | 0 1 1 1 1 1 1 0 1 1 1 1 1 1 0 |
| (5,4) | 20 | all 0 |
| (5,5) | 25 | 0 0 1 0 1 1 0 1 0 1 1 0 0 0 1 1 0 1 0 1 1 0 1 0 0 |

For example, $\ell_1=\langle(1,1,1)\rangle$ at $(3,3)$.

**Exact T4 models.**
- At $(3,3)$, $(5,3)$ and $(3,5)$, the clock model has exact projective-measurement blocks.
- DQ (i) holds at $t=0,\dots,2P-1$: for all 271 preparations at $(3,3)$, and for all single-site preparations at the other two (the rest by linearity).
- $[Q_0(y),Q_{t_0}(y')]\lvert0,0\rangle\neq0$ at $t_0=1,1,2$ respectively, with $\lvert0,0\rangle\in S$.
- At $(5,5)$ T4 applies, but no model was instantiated.

**What the pass finds.**
- (1) The preregistered `noncommuting-model` is a window artefact. In the same model class, DQ's constraint linking $U$ to the dynamics is vacuous: a clock sector makes any family of single-time measurements realizable. The commutation question is therefore static. This is the quantum counterpart of the clock device that Main §4.5 records for ledger item (xvi) (the visible marginal of a map carrying a clock, §3.4).
- (2) Under DQ+ and HM with $n\ge3$, commutation on $K$ is decided by $\ell_t$. Classical readouts are forced when $\ell_t=0$ for all $t$ (T3), which holds at $(3,4)$ and $(5,4)$. Otherwise non-commuting models exist (T4).
- (3) In those models the non-commutation lies only along $\ell_t$. That is a direction of the slice which no preparation in $\mathcal P$ resolves: every preparation's law at $t$ is $\ell_t$-invariant, so the exact classical readout reproduces the same laws. The witnesses also use a clock-dependent readout. Non-commutation there is a freedom of the model that the counting laws leave open, not an interference effect they require.

**Support bound at $(3,3)$.**
- Forced orthogonality among single-site preparations coincides with disjointness of their fibres (checked on the 7140 pairs among the first 120 of the 243 single-site preparations).
- The 81 fibres free at one site give a maximal clique, so $\dim K\ge81$.
- Under T3 (c), each $F_{i,v}$ needs at least $q$ points $x$ with $S_x\neq0$, since $c_i$ is uniform at $t=0$. So $\dim K\ge q^{2n-1}=243$ (paper).

## 5. Outcomes

| Item | Label | Layer | Conditions | $(q,n)$ |
|-|-|-|-|-|
| T1 | `proved` | paper; exact checks | HW | all rings; checked $q\in\{3,5\}$, $n\le5$ |
| $(3,2)$ candidate | exact model, non-commuting on $K$ | exact | HM; no HW | (3,2) |
| DQ, as preregistered | `noncommuting-model` (window artefact, §4.2) | paper (T5); exact | HM | all; exact at (3,3), (3,4) |
| DQ+ (adversarial pass, not preregistered) | readouts commute on $K$ in every model | paper (T3); exact $\ell_t$ | HM, DQ+, $n\ge3$ | (3,4), (5,4) |
| DQ+ (adversarial pass, not preregistered) | non-commuting models exist, confined to $\ell_t$ | paper (T4); exact models | HM, DQ+ | (3,3), (5,3), (3,5); paper only at (5,5) |

The preregistered label `classical-only` is not assigned: DQ as posed has non-commuting models at every $(q,n)$. The DQ+ result at $L=4$ is outside the preregistered labels and has its own scope: conditional on HM and DQ+, every model at $(3,4)$ and $(5,4)$ has readouts at all times jointly diagonal on $K$, so its single-time laws are those of a classical distribution on the joint eigenspaces.

**Lane criterion.** Not met. No outcome derives H0's power form, W6, or the Born rule from counting and dynamics. T1 (under HW) and T3 (post hoc, under HM and DQ+) are eliminations for their classes. The $(3,2)$ model and the T4 models are candidates without physical support, and the T4 non-commutation is unconstrained by the data. No outcome reaches even $q$ or non-additive $F$, or decides OI's coherent theory (plan §6, §8).

## 6. Open items

- **A readout tied to the dynamics.** DQ+ with the readout tied to the dynamics, without a hidden clock, at rings with some $\ell_t\neq0$ ($L=3,5$). One candidate is $U$ acting on a fixed basis as $M$ together with a fixed $P_y$. Whether commutation is then forced is undecided. Such a tie is an additional named hypothesis, outside this unit's model class.
- **Other rings and the torus.** For $n\ge3$, T3 and T4 reduce DQ+ to computing $\ell_t$ over $\mathbb Z/q$. Only the six rings above were computed.
- **Review.** One independent non-author review, verdict REVISE, text corrections only, applied; summarized on #1059.
- **The premise risk.** Plan §10: if fixed-rest preparations are not native (Lane 1), T1's premise lapses and $\mathcal P$ changes. T3 needs only the single-site preparations and the free one.

## 7. Method notes

**Assumption-watch marker (§A.31, NEW).** A question about quantum models of counting laws that constrains only single-time laws, with $U$ otherwise free, reduces to a static question. Any tie between $U$ and the native update is a separate hypothesis and must be named. The window of DQ (i) must also match the closure that defines $K$.

**Lean.** Not used. The decisive preregistered label rests on exact models. T3 is a one-page argument about supports of states and spectral projectors, and its only computational input, $\ell_t$, is exact. Formalizing projective measurements and supports in Mathlib for it would cost more than the result it protects (§A.41, §A.47 item 5).

**Reproduction.** Python 3.8 or later, standard library only. Run from `comp/` at this record's commit:
- `python3 step1.py` takes about 10 s and reproduces `step1.out`;
- `python3 dq.py` takes about 3 min and reproduces `dq.out`;
- `python3 dqneg.py` takes about 5 s and reproduces `dqneg.out`.

The outputs are deterministic; the spot-check in `dq.py` uses a fixed seed.

**References off `main`.** #1059 comments 7462392963, 7462605179 and #914 comment 7462604823. They are provenance for the plan text and the authorization. No claim here uses their content beyond the quoted text.
