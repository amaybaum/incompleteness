# C-MENU result: a two-sided character criterion for linear native menus

Paper execution of [PLAN.md](PLAN.md) (blob `402dfe06`, commit `f833a84d`) under #914.

**Authorization.** Owner `amaybaum`, given in session on 2026-12-05 at about 08:55Z and recorded at #914 comment 7435271057. Quoted:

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

The C-MENU clause of the adopted text: "For C-MENU, distinguish generalized contextuality, quantum-compatible behaviour and beyond-quantum behaviour within explicitly specified operational fragments." The adopted text also states: "No additional computation or foundational premise adoption is authorized."

No computation was run, and no premise is adopted. All gates, holds and posit-ledger entries are unchanged. Physical measurement sourcing remains **NOT PASSED**. Goal link: as frozen in the plan.

**Review standing.**

- [A] marks the executor's own paper reasoning. It is not to be used as a premise until an independent non-author review accepts it (§A.46 item 7).
- [P] marks literature already cited in the corpus and not re-read here (no network access).
- [E] marks an exact certificate already in the corpus.

**Not addressed.**

- Stopped policies.
- Adaptive records under nonlinear write policies.
- N3 mechanism (c) beyond the instance of Lemma S, and mechanism (d).
- Preparation families strictly smaller than the effect family ($\mathcal W'\subsetneq\mathcal W$) beyond the instance of Lemma S.
- N5, which is stated only.

## Outcome

1. **N1 [A].** On Main's linear rule, the class-A and A\* record indicators span exactly the characters in $U_E=\bigcup_tW_t$, where $W_t=(\ker B_t)^\perp$. Under point masses, the fragment is simplex-embeddable iff $U_E$ is a subgroup; each direction is proved separately. On the $d=1$, $q=2$ instance with a single-site observer (Lemma S), $U_E$ is a subgroup for $t_R\le2$ and not for $t_R=3$.
2. **N2 [A].** The plan's candidate holds: (S) together with "$K$ a subgroup" is sufficient for embeddability. A weaker two-sided trace condition (T) is also sufficient (Theorem T). Two exact counterexamples [A] fix the relation between the conditions:
   - X1 satisfies (S) and is not embeddable, so the subgroup hypothesis cannot be dropped.
   - X2 violates (S) and is embeddable, so (S) is not necessary.

   On $\mathbb Z_2^2$, (T) holds iff the fragment is embeddable. Whether (T) is necessary in general is open. The smallest open case is $\mathbb Z_2^3$, and settling it needs computation approval.
3. **N3 [A].** Under NR as fixed (one observer region $O$, records from $O$ or from $O'\supseteq O$), I find no native violation of (S):
   - (a) and (b) are proved to preserve (S).
   - (c) preserves (S) in the instance of Lemma S for $h_0,t_R\in\{2,3\}$.
   - (d) is not examined.

   (S) does fail under one further reading, **R-2R**: that a second region's tick-0 setting counts as a realizable preparation for $O$'s fragment. Whether R-2R is admissible is an **owner question**. Under R-2R the violation comes from region assignment together with the T1 cone deadline at $t_R=3$, and so engages mechanism (c) in part. It is the mechanism already characterized in OA-3 N4.2 and MECH-2 (CONFIRMING/BORDERLINE). The same construction gives R-B on a trivial shift, so it is no evidence about Main's rule.
4. **N4 [A].**
   - (a) Exact joint realizability holds iff one realizable record refines both. The capacity cost is $|W_t+W_{t'}|$.
   - (b) In the instance of Lemma S, the realizable character segment is not closed under the induced update action at $t_R=2$.
   - (c) Under R-2R, the configuration of N3 carries a square whose four corners are realizable, so the plan's rule gives **R-B (T1 variant)**. This is a placement of a restricted description, not nonclassicality of the dynamics. It is not counted.
5. **Regimes on Main's linear rule in this scope.**
   - Symmetric capability ($\mathcal W'=\mathcal W$): R-C.
   - Asymmetry under R-2R with T1: R-B.
   - Quantum-compatible nonclassical (R-N(q)): none found. Mechanisms (c), (d) and $\mathcal W'\subsetneq\mathcal W$ are not examined in general.

   X1 (abstract) is contextual and has POM score exactly $3/4$, yet admits no quantum model. It is a witness of R-SEL's own caveat that R-N certifies the bounds only.

**Gem verdict (§A.31, test fixed in §4): gem.** NEW at N2 (Theorem T and Corollary ii). N1 is ELABORATING, N3 CONFIRMING/BORDERLINE, N4 CONFIRMING/ELABORATING. Propagation is deferred to independent review, and no manuscript is changed.

**Prior work (§A.19).**

- N1's affine record form is MECH-1 Lemma A, as restated in OA-2 Theorem E(a). Coset-uniform record laws are obsmu Proposition C and TUNE-1 Lemma A-T (all cited in `oa-2-20261112/OA-2-REPORT-r4.md` N2.4).
- X1 is the "gbit's dual form" of OA-2's "Counterexample to r1's version" (`OA-2-REPORT-r4.md`, about lines 290–316), and the "shape (b) dual" of `oa-3-20261112/OA-3-REPORT-r4.md`.
- OA-2 Theorem E(b) gives embeddability of the affine class under nested records (its (H4)) and spanning (SP). OA-3 N4 treats non-nested reads under heralded composites.
- Theorem T assumes neither nested records nor heralded composites; its hypothesis is the trace condition instead. Its relation to OA-3 N4.3 is not traced in detail here.

## Notation and hypotheses

**The read domain.** $Y$ is the configuration group of the measurer's read domain. It is finite abelian directly from the posit ledger: the ball is finite by (ix), and each site carries a previous and a current value in the finite group $G$ of (xiii), under (viii).

**Characters.** $\widehat Y$ is the character group of $Y$, written additively. For $G=\mathbb Z_2$, characters are $\mathbb F_2$-linear functionals $w$, with $\chi_w(y)=(-1)^{w(y)}$. For $H\le Y$, $H^\perp\le\widehat Y$ is the annihilator, and $|H^\perp|=|Y/H|$.

**Records.** A record is affine, $y\mapsto a+By$, where $B$ is a homomorphism. Its character group is $W(B)=(\ker B)^\perp$.

**Families.** The effect family is $\mathcal W=\{W_t\}$ and the preparation family is $\mathcal W'=\{W'_i\}$. We write
$$U_E=\textstyle\bigcup\mathcal W,\qquad K'=\bigcup\mathcal W',\qquad M=K'\cap U_E,$$
and $K=K'\cap\langle U_E\rangle$, which is the plan's $K$ on $J=Y/\bigcap_t\ker B_t$, with $\widehat J=\langle U_E\rangle$.

**Hypotheses.**

- (H1) Effect and selection records are affine in $y$.
- (H2) The law on $Y$ is uniform, by (iv).
- (H3) Each selecting record contributes its selection on every value.
- (H4) Every coarse-graining of every effect record is realizable (NR item 3). Effects are those coarse-grainings and their mixtures. Preparations are mixtures of selections; any subset of the mixtures may be realizable.
- (H5) Selection records do not depend on the measurer's choice of procedure.

**Fourier facts [A].**

- The uniform law on a coset $a+H$ has transform $\overline{\chi_w(a)}\mathbf 1[w\in H^\perp]$.
- Indicators of cosets of $H$ have transforms supported on $H^\perp$.
- For a subgroup $S\le\widehat Y$, multiplying a transform by $\mathbf 1_S$ is convolution with the uniform law on $S^\perp$. It preserves probability laws and $[0,1]$-valued functions.
- Parseval: $\sum_yP(y)e(y)=|Y|^{-1}\sum_w\hat P(w)\overline{\hat e(w)}$.

## N1. Character form of class-A records [A]

*Lemma W, restated.* By A5, the update $\Phi$ is a group endomorphism. Hence
$$r_t=P_O\Phi^t(E_Os+E_{\bar O}y)=A_ts+B_ty.$$
For A\*, take $B_t=P_O\Phi^tE_{\overline{O'}}$ on the ball of $O'$.

*Span, (⊆).* $\mathbf 1[r_t=c]=\mathbf 1[B_ty=c-A_ts]$ is a coset indicator of $\ker B_t$, or zero. Coarse-grainings are sums of these. All of them lie in $\mathrm{span}\{\chi_w:w\in W_t\}$.

*Span, (⊇).* As $c$ ranges over $\mathrm{im}B_t$, the cosets of $\ker B_t$ span all $\ker B_t$-invariant functions. Characters are linearly independent, so the union over $t$ spans exactly the characters in $U_E$. ∎

The setting only relabels outcomes.

*(G), (⇐).* With point masses, $\widehat Y\in\mathcal W'$. If $U_E$ is a subgroup, every trace is a subgroup: $W_t\cap K'=W_t$ and $\widehat Y\cap U_E=U_E$. Theorem T (N2) then gives embeddability. Equivalently: $V=\mathrm{Fun}(J)$, so no two distinct point-mass states are equivalent, and the identity on $J$ is an embedding. ∎

*(G), (⇒).* An embedding makes $V$ a unital subalgebra, by Lemma C (necessity), restated below. Then $\chi_w\chi_{w'}=\chi_{w+w'}\in V$, and by independence of characters $w+w'\in U_E$. So $U_E$ is a subgroup. ∎

*Lemma C, necessity direction (restated from R-SEL; the sufficiency direction is not used here).* Let $p_j=\iota_S(\delta_j)$ and $r_e=\iota_E(e)$. Since $r_e\cdot p_j=e(j)\in\{0,1\}$, distinct atoms have disjoint supports, so the $p_j$ are linearly independent. Any $c\in V^\perp$ then gives $\sum c_jp_j=0$, hence $c=0$, so $V=\mathrm{Fun}(J)$. ∎

*Postdictions.*

- $\mathcal M_0$: $U_E=\{0,e_z,e_x\}$ is not a subgroup, so the fragment is not embeddable [E, `CM/01` Farkas certificate, off `main`].
- $\mathcal M_1$: adding $e_z+e_x$ gives a subgroup, so the fragment is embeddable [E].
- Arm L, `CM/02` K4: if $\lambda_t$ is a record of that menu (Lemma Q, on `main`), then $U_E=W(\lambda_t)$ is a subgroup and the fragment is a subalgebra. This is structural and conditional on Lemma Q. The numeric check needs approval.

The criterion is not applied to arm N.

*Lemma S (the $d=1$ instance).* Setting: $q=2$, $F_i=x_{i-1}+x_{i+1}$, a ring of $n\ge7$ sites, $p_i=x_i(-1)$, $c_i=x_i(0)$, $O=\{0\}$, and setting $(p_0,c_0)$. Then
$$x_i(1)=c_{i-1}+c_{i+1}+p_i,$$
$$x_i(2)=c_{i-2}+c_i+c_{i+2}+p_{i-1}+p_{i+1},$$
$$x_0(3)=c_{-3}+c_3+p_{-2}+p_2+c_{-1}+c_1+p_0.$$
Put $f_1=c_{-1}+c_1$, $f_2=c_{-2}+c_2+p_{-1}+p_1$ and $h=c_{-3}+c_3+p_{-2}+p_2$. These are independent. The record character groups are
$$W_1=\langle f_1\rangle,\qquad W_2=\langle f_1,f_2\rangle,\qquad W_3=\langle f_2,f_1+h\rangle.$$

- $t_R\le2$: $U_E=W_2$, a subgroup.
- $t_R=3$: $U_E=W_2\cup W_3$ has 6 elements and $\langle U_E\rangle$ has 8. It misses $h$ and $f_2+h$, so it is not a subgroup.
- The reflection $i\mapsto-i$ fixes $f_1$, $f_2$ and $h$ (C-sym).

*Decision.* Both directions are proved, so the investigation proceeds to N2. **ELABORATING.**

## N2. Capability symmetry (decisive node) [A]

**Theorem T (sufficiency).** Assume (H1)–(H5). Suppose every effect trace $W_t\cap K'$ and every preparation trace $W'_i\cap U_E$ is a subgroup. Then the fragment is simplex-embeddable on $\Lambda=Y$.

*Proof.*

1. *The maps.* Let $\iota_S(P)$ be the function with transform $\hat P\mathbf 1_M$, and $\iota_E(e)$ the function with transform $\hat e\mathbf 1_M$. Both are linear.
2. *States are positive.* For a selection on record $i$, $\hat P\mathbf 1_M=\hat P\mathbf 1_{W'_i\cap U_E}$. This is $P$ convolved with the uniform law on $(W'_i\cap U_E)^\perp$, so it is a probability law. Mixtures go to mixtures.
3. *Effects lie in $[0,1]$.* For a coarse-grained indicator of record $t$, $\hat e\mathbf 1_M=\hat e\mathbf 1_{W_t\cap K'}$. This is a coset average, so it lies in $[0,1]$. Also $\iota_E(1)=1$.
4. *Pairings are kept.* By Parseval the pairing reads only $M$, and both maps keep exactly $M$.
5. *Effect classes.* By (H3) the preparations span the characters in $K'$. So effects are equivalent iff their transforms agree on $M$, and $\iota_E$ is constant on classes. This step and step 3 use (H4) for every coarse-graining.
6. *State classes.* By (H4) the effects span the characters in $U_E$. So equivalent preparations agree on $M$, and $\iota_S$ is constant on classes.

Restricting the realizable mixtures changes nothing above. ∎

**Corollaries [A].**

- **(i) Plan's candidate.** Assume (S) and that $K$ is a subgroup. Then $M=K$, and the traces are $W_t\cap K$ and $W'_i\cap\langle U_E\rangle$, both subgroups. So (T) holds. The construction in §3 of the plan is the same map. It needs (H3) for constancy on classes.
- **(ii) Equal families.** If $\mathcal W'=\mathcal W$, then $M=U_E$ and every trace is a $W_t$. The fragment is embeddable whether or not $U_E$ is a subgroup.
- **(iii) Point masses.** If $\widehat Y\in\mathcal W'$, then (T) is equivalent to (G). By Lemma C (necessity), (T) is then necessary and sufficient.

**Scope.** Theorem T extends (G) from point masses to coset selections on the affine class. Within this class it reduces to Lemma G (ii): under spanning on both sides, $M=\widehat Y$, so every trace is trivially a subgroup. Lemma C covers arbitrary 0/1 records, including arm N, and Lemma G covers general classical controls. Neither is subsumed by Theorem T.

**X1: (S) without the subgroup hypothesis is not sufficient (exact) [A].** This is OA-2's "gbit's dual form" (OA-3's "shape (b) dual"). The new elements here are the exact POM value, the absence of any quantum model, and its role as a counterexample to (S).

*Setup.* $Y=\mathbb Z_2^2$. Effects: a complete read, $\mathcal W=\{\widehat Y\}$. Preparations: $\mathcal W'=\{\langle e_z\rangle,\langle e_x\rangle\}$. Then (S) holds, since $K=\{0,e_z,e_x\}\subseteq U_E$, but $K$ is not a subgroup.

*Cones.* In coordinates $(1,\langle\chi_z\rangle,\langle\chi_x\rangle)$:

- the states are $(1,\pm1,0)$ and $(1,0,\pm1)$;
- the effect cone is generated by $(1,\pm1,\pm1)/4$.

*Isomorphism with the gbit.* The map $L(1,u,v)=(1,u+v,u-v)$, with $L^{-T}$ on effects, fixes the unit. It carries the triple (state cone, effect cone, unit) onto the gbit's. Embeddability depends only on that triple, for effect sets closed under $e\mapsto u-e$, because positivity on an effect set is positivity on its cone. The gbit is not embeddable by Lemma C (necessity), so neither is X1.

*Effect sets differ.* The two fragments differ in their effect sets. Under $L^{-T}$, X1's sharp effects (the classes of the point indicators) go to $Z_0/2$, $Z_1/2$, $X_0/2$ and $X_1/2$, where $Z_0=(u+z)/2$ and so on. This is why X1's POM score is $3/4$ (footnote \*).

**X2: (S) is not necessary (exact) [A].**

*Setup.* $Y=\mathbb Z_2^2$. Effects: the $Z$ and $X$ reads, $\mathcal W=\{\langle e_z\rangle,\langle e_x\rangle\}$. Preparations: $\mathcal W'=\{\langle e_z\rangle,\langle e_x\rangle,\langle e_z+e_x\rangle\}$.

*Conditions.* (S) fails: $K=\widehat Y\not\subseteq U_E$. (T) holds: the traces are $\langle e_z\rangle$, $\langle e_x\rangle$ and $\{0\}$.

*Embedding.* Send each preparation to its actual law, except the parity preparations, which go to the uniform law. Send each effect to its actual indicator. This is a subfragment of Spekkens' toy bit, consistent with CC4.

**Necessity on $\mathbb Z_2^2$ [A].** On $\mathbb Z_2^2$, a union of subgroups fails to be a subgroup exactly when it is two lines. So (T) fails in exactly two cases:

- (A) $\widehat Y\in\mathcal W'$ and $U_E$ is two lines. This is the gbit, which is not embeddable.
- (B) $\widehat Y\in\mathcal W$ and $K'$ is two lines. This is X1, using (H4) for the complete read's coarse-grainings. It is not embeddable.

Hence on $\mathbb Z_2^2$, (T) holds iff the fragment is embeddable. The smallest open case is $\mathbb Z_2^3$; it **needs separate approval**.

*Decision.* Sufficiency is proved under (H1)–(H5), with the effect quotient handled. (S) stands in the proved direction only, so the investigation proceeds to N3. **NEW**: Corollary (ii) constrains the regimes, since on the linear rule symmetric capability gives R-C. X1 and X2 are exact.

## N3. Native source of asymmetry [A]

**(a) Same region with internal memory (A\*): (S) is preserved.**

- A selection record of the observer's own class at tick $\le t_R$ lies in $\mathcal W$.
- A joint record is one configuration of $O'$ at one tick. Later overwrite under (xv) does not remove it from $\mathcal W$.
- Sequential discarding requires the decision to be held, so it is again a joint record.

Hence $K\subseteq K'\subseteq U_E$. If $\mathcal W'=\mathcal W$, (T) also holds. In the instance of Lemma S with $\mathcal W'\subsetneq\mathcal W$, (T) holds for $h_0,t_R\in\{2,3\}$; for example $W_3\cap W_2=\langle f_2\rangle$.

**(b) Screened mixing selectors: (S) is preserved.** Under NR item 4, a mixture is $\sum_vP(\sigma=v)P_v$, where the components $P_v$ are realizable preparations, i.e. selections on records of the class. Its transform is supported in $\bigcup_v\mathrm{supp}\hat P_v\subseteq K'$. Mixing therefore adds no character, whether the selector is screened by region exclusion or by the cone. A selector's own characters enter $K$ only if a preparation selects on the selector itself, and for a selector outside $O$ and $O'$ that is reading R-2R.

**(c) The cone deadline.** In the instance of Lemma S, (S) and (T) hold for every pair $h_0,t_R\in\{2,3\}$. For $t_R=2$ and $h_0=3$, for instance, $K=(W_2\cup W_3)\cap W_2=W_2\subseteq U_E$. No general proof is given; that is the remaining gap.

**(d) Symplectic access (S-L7, CC4).** Not examined; this is also a remaining gap.

**Outcome under NR as fixed.** No native violation of (S) was found in (a), in (b), or in (c) within the instance. The gaps are (c) in general and (d). If the observer is $O\cup E$, with $E$ as below, then (S) holds.

**Reading R-2R (owner question): the construction.**

- Substratum: the $d=1$ instance of (xiii) with A5, $q=2$, $n\ge7$.
- Measurer: $O=\{0\}$, class A, $t_R=3$, capacity 4.
- Preparer: the region $E=B(0,3)\setminus\{0\}$, selecting on its tick-0 configuration under uniform (iv), which is $E$'s setting in the sense of R-SEL D1/P1. This gives point masses on $Y$.
- (H5) holds, since $E\cap O=\varnothing$.

Then $K=\langle f_1,f_2,h\rangle\not\subseteq U_E$, so (S) fails, and (T) fails as well.

*The deadline is essential.* At $t_R\le2$, $U_E$ is a subgroup and the same preparations are embeddable (Corollary iii). The violation therefore comes from region assignment together with the T1 cone deadline, which engages mechanism (c) in part.

*Prior work.* This is the mechanism of OA-3 N4.2: a preparation with more capability than a one-cell reader gives an exact gbit, there "imposed by convention, not native". It is also MECH-2's read-restriction instance with its caveat, quoted in OA-2 Corollary B′: "not a nonclassicality witness unless the missing reads are absent for a physical reason". **CONFIRMING/BORDERLINE.**

*Shift countercontrol.* Take the 3-cell cyclic shift of OA-3 N4.2 with a single-cell reader. Its tick-1 and tick-2 reads have character groups $\langle x\rangle$ and $\langle y\rangle$. Point masses come from the other cells' tick-0 setting. Then $U_E=\langle x\rangle\cup\langle y\rangle$ is not a subgroup, and the fragment is gbit-type, R-B. The construction thus does not discriminate a trivial shift. It is scoped accordingly: it bears on no property of Main's rule.

*Owner's inactive list.* The construction is a contextuality construction resting only on restricted access, which is the owner's inactive item. It is recorded only, and nothing further is pursued.

*On R-SEL.* R-SEL's P2 states its same-class restriction openly (records of the measuring class at horizon $\ge1$; C2 used horizons 1 and 2). D1 classes P2 as forced but gives no argument that preparations must be same-class. R-2R is the alternative reading. Whether it is admissible is for the owner, and R-SEL's counting is not changed here.

## N4. Joint measurability, transformations, squares [A]

**(a) Joint realizability.** Records $t$ and $t'$ are jointly realizable as functions on $Y$ iff some realizable record $R$ has $W_t+W_{t'}\subseteq W(R)$.

- (⇐) Both records factor through $B_R$.
- (⇒) An indicator is an extreme point of $[0,1]^Y$, so every component of a mixture that equals it is $\{0,1\}$-valued. Such a component makes $r_t$ constant on $R$-cosets.

*Capacity.* $R$ takes at least $|W_t+W_{t'}|$ values (xv). In Lemma S, $|W_2+W_3|=8>|C_O|=4$, so $O$ cannot jointly read its tick-2 and tick-3 records. The region $\{-1,0,1\}$ at tick 3 holds both, since $x_0(1)=x_0(3)+x_{-1}(2)+x_1(2)$. For operational joint measurability only (⇐) is claimed. **CONFIRMING/ELABORATING.**

**(b) Induced action, instance of Lemma S.**

- The pullback of $\chi_w$ under $\Phi$ is $\chi_{\Phi^Tw}$, so $W_t=E_{\bar O}^T(\Phi^T)^t\widehat W_O$.
- At $t_R=2$, the next step contains $x_0(3)$, which reads $c_{\pm3}$. So the segment $\bigcup_{t\le2}(\Phi^T)^t\widehat W_O$ is not closed under $\Phi^T$.
- In this instance, therefore, the finite form of V4′ (`SeedOrbitAvailable`) is not supplied at that deadline. On a finite ring, closure holds once $t_R$ reaches the period of $\Phi$.

The general claim is not proved. It would need the light-cone edge coefficient to be nonzero, and over non-prime $\mathbb Z_q$ that coefficient can vanish. **ELABORATING.**

**(c) Square, under R-2R.**

*The square.* Work in coordinates $(f_1,f_2,h)$ on $J\cong\mathbb F_2^3$, with $v_1=(0,0,1)$ and $v_2=(1,0,1)$. Every $w\in U_E$ vanishes on $v_1$ or on $v_2$. Hence, for the atoms $a=0$, $b=v_1$, $c=v_2$, $d=v_1+v_2$:
$$\chi_w(a)+\chi_w(d)-\chi_w(b)-\chi_w(c)=\chi_w(a)(1-\chi_w(v_1))(1-\chi_w(v_2))=0.$$
So $e_a+e_d-e_b-e_c\in V^\perp$, with integer entries.

*Corners and queries.* The corners are realized by selections on $E$'s tick-0 configuration: $0$, $\{c_3=1\}$, $\{c_1=c_3=1\}$ and $\{c_1=1\}$. Then:

- $r_2$ reads $f_1$ and separates $\{a,b\}$ from $\{c,d\}$;
- $r_3$ reads $f_1+h$ and separates $\{a,c\}$ from $\{b,d\}$;
- the parity mixtures agree on $V$.

*Verdict.* By the plan's rule, **R-B (T1 variant)**, conditional on R-2R. No score is computed, and the result is not counted. The fragment is generalized-contextual for this fragment only. An unrestricted classical representation is not excluded: the configurations of $Y$, with their actual laws and response functions, reproduce every statistic, and are contextual only relative to the fragment's equivalences. Gbit statistics have no quantum model (footnote \*\*). **CONFIRMING.**

## Owner qualification: fragment table

POM is two-bit parity-oblivious multiplexing. CHSH does not apply, since no composite is involved.

R-SEL's labels:

- "R-N certifies these two bounds only."
- "Sub-label **R-N(q)** when an exact finite-dimensional quantum realization of the fragment is exhibited; only R-N(q) is described as quantum-realizable."

| Fragment | Generalized contextual (this fragment) | Unrestricted classical model excluded? | Quantum bounds | Quantum-realizable | Label |
|---|---|---|---|---|---|
| $\mathcal M_0$ = gbit | yes | no | POM 1, above $\cos^2(\pi/8)$ [P]\*\*\* | no (\*\*) | R-B |
| $\mathcal M_1$ | no | no | respected | yes | R-C |
| X1 (dual gbit) | yes | no | POM exactly $3/4$ (\*) | no (\*\*) | R-N by the battery; no R-N(q) |
| X2 | no | no | respected | yes | R-C |
| Linear, $\mathcal W'=\mathcal W$ (Cor. ii) | no | no | respected | yes | R-C |
| N3/N4(c), under R-2R | yes | no | POM 1 [P]\*\*\* | no (\*\*) | R-B (T1 variant), not counted |

X1 witnesses R-SEL's caveat. It satisfies the battery and has no quantum realization.

\* The preparations are $m\pm p$ and $m\pm q$ in the diamond. The effects form a zonotope whose linear part is $|b|+|c|\le\frac12$. The success probability is
$$\tfrac12+\tfrac18\big(\|p+q\|_\infty+\|p-q\|_\infty\big)\le\tfrac34.$$
The bound holds because $\|p\|_1,\|q\|_1\le1$, and the sum is at most $2\max_i(|p_i|,|q_i|)$ (same coordinate) or $\|p\|_1+\|q\|_1$ (different coordinates). The value $3/4$ is attained.

\*\* Suppose four density operators $\rho_{ab}$ satisfy $\rho_{00}+\rho_{11}=\rho_{01}+\rho_{10}$, and two effects $0\le A,B\le I$ have $\mathrm{tr}(A\rho_{ab})=[a=0]$ and $\mathrm{tr}(B\rho_{ab})=[b=0]$. Then:

- $\mathrm{tr}((I-A)\rho_{0b})=0$ puts $\mathrm{supp}\,\rho_{0b}$ in $\ker(I-A)$;
- $\mathrm{tr}(A\rho_{1b})=0$ puts $\mathrm{supp}\,\rho_{1b}$ in $\ker A$, which is orthogonal to $\ker(I-A)$;
- compressing the identity by the projector onto $\ker(I-A)$ gives $\rho_{00}=\rho_{01}$;
- this contradicts $\mathrm{tr}(B\rho_{00})=1\ne0=\mathrm{tr}(B\rho_{01})$.

So gbit statistics have no quantum model in any dimension. For X1, a quantum model $Q$ would give such $A$ and $B$. The generator relations $F_{++}+F_{--}=F_{+-}+F_{-+}=u/2$ give $Q(F_{\pm\pm})\le I/2$, so $A=2Q(F_{++})$ and $B=2Q(F_{+-})$ are valid effects. They give the gbit statistics on $(z_0,x_0,x_1,z_1)$, labelled $00,01,10,11$, which is impossible. ∎ [A]

\*\*\* The comparison with $\cos^2(\pi/8)$ cites Spekkens et al. 2009 [P]. I did not check here whether that source proves the quantum maximum in arbitrary dimension. Non-realizability does not depend on it (\*\*).

## Controls (§7), all on paper

| Control | Status |
|---|---|
| C-$\mathcal M_0$, C-$\mathcal M_1$ | (G) reproduces both; certificates cited [E, off `main`] |
| C-toy | green on paper (Corollary ii); consistent with CC4 and Lemma G (ii) |
| C-Lemma C | green on paper in general (Corollary iii) |
| C-arm L | structural, conditional on Lemma Q; numeric check **needs approval** |
| C-prior | on paper: selection under a non-uniform law gives full Fourier support in general, so (H2) fails and the criterion is inapplicable; enumeration **needs approval** |
| C-neg | vacuous here: product laws fall outside (H1)–(H3), so the criterion reports nothing. The working negative controls are X1 and case (A) on $\mathbb Z_2^2$. The T3 certificate **needs approval** |
| C-sym | green on paper for Lemma S and N4(c): the reflection fixes $f_1$, $f_2$, $h$, $v_1$ and $v_2$ |
| C-scope | arm N not evaluated |
| Shift (N3) | the R-2R construction gives R-B on a shift, so it is scoped away from Main's rule |

## N5 (stated only)

On arm N, N1 fails first: records are not affine, so their indicators are not coset indicators. Theorem T's positivity argument is then unavailable.

## Items needing separate approval (none started)

1. Necessity of (T) at $\mathbb Z_2^3$: exhaustive subgroup-family pairs, each with an exact T3.
2. C-arm L: the 65 K4 layouts, recomputed from $U_E$.
3. The C-neg T3 certificate, and the C-prior enumeration.
4. The $\mathcal M_0$ and $\mathcal M_1$ certificates, if #1755 does not land.
5. A T3 decision for any native configuration of the dual-gbit type. None has been constructed.

## Inputs (§A.42 item 8)

**Off `main`:**

- R-SEL (#1757):
  - Lemma C: only the necessity direction is used here, and it is restated above.
  - D1/P1: support off `main` for the statement of reading R-2R.
  - P2 and the "supplied" classification: provenance.
- `CM/01` (#1755): Lemma W is restated in N1. The $\mathcal M_0$/$\mathcal M_1$ certificates support only the two controls of the same name.
- `CM/02` (#1755): the K4 values, used only for C-arm L.
- `PUR/RESULT.md` (#1758): Proposition R, cited only.

**On `main`:**

- Lemma Q (`contextuality-and-observational-quotient-914-20261204/01-NATIVE-CONTEXTUALITY-RESULT.md`).
- S-L7 and CC4 (`measurement-record-formation/amendments/MR-star.md`).
- OA-2 and OA-3 (`oa-2-20261112/OA-2-REPORT-r4.md`, `oa-3-20261112/OA-3-REPORT-r4.md`).
- MECH-1 and MECH-2 (`mechanism-1-20261107/`, `mechanism-2-20261108/`).
- The posit ledger (`papers/Main.md`: (iv), (viii), (ix), (xi), (xiii), (xv), A5).

**Provenance:** #914 comments 7434606745 and 7435271057.
