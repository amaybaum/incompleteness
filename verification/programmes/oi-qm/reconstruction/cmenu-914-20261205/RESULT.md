# C-MENU result: a two-sided character criterion for linear native menus, and a native asymmetry by region assignment

Paper execution of [PLAN.md](PLAN.md) (blob `402dfe06`, commit `f833a84d`) under #914. Authorization: owner `amaybaum`, #914 comment 7435271057 (2026-12-05, about 08:55Z), as relayed by the coordinating session: paper-only execution of the plan at `f833a84d` with its stated qualifications. It authorizes no computation and no foundational premise. Existing exact certificates may be cited. Any new LP, Farkas, T3 or enumeration run is recorded as needing separate approval, and no verdict that depends on one is rendered. The owner's added qualification is to distinguish generalized contextuality, quantum-compatible behaviour and beyond-quantum behaviour within explicitly specified fragments. Failure of simplex embeddability establishes generalized contextuality for that fragment only, and not the absence of an unrestricted classical representation. Whether each fragment respects quantum bounds is also determined. The verbatim text is at the comment cited. No computation was run, no premise is adopted, and all gates, holds and posit-ledger entries are unchanged. Physical measurement sourcing remains **NOT PASSED**. Goal link: as frozen in the plan.

**Review standing.** Every argument marked [A] is the executor's own paper reasoning. It is **unreviewed** and is not to be used as a premise before an independent non-author review (§A.46 item 7). [P] marks literature already cited in the corpus and not re-read here (no network access). [E] marks exact certificates that already exist in the corpus.

**Not addressed.** The following are not addressed: stopped policies (a record-dependent readout tick); adaptive records under nonlinear write policies (class-B envelope); N3 mechanisms (c) and (d), because the node ended at (b); and N5, which is stated only.

## Outcome

1. **N1 [A].** On Main's linear rule, the span of the class-A (and A\*) record indicators is the span of the characters in $U_E=\bigcup_tW_t$, with $W_t=(\ker B_t)^\perp$. Under point masses, the fragment is simplex-embeddable iff $U_E$ is a subgroup. Each direction is proved separately.
2. **N2 [A].** The plan's candidate holds as stated: (S) together with "$K$ a subgroup" is sufficient. A strictly weaker two-sided condition (T) is also sufficient. Two exact counterexamples [A] separate the conditions:
   - a fragment satisfying (S) that is not embeddable, so the subgroup hypothesis cannot be dropped;
   - an embeddable fragment violating (S), so (S) is not necessary.

   On $Y=\mathbb Z_2^2$ (T) is necessary and sufficient. In general its necessity is open. The smallest open case is $\mathbb Z_2^3$, which needs computation approval.
3. **N3 [A].** If the preparer and the measurer use the same record family, (S) holds, and (T) holds whenever the two families are equal. Such fragments are therefore R-C.

   A native asymmetry exists through region exclusion. On the $d=1$ instance of (xiii) with A5 and $q=2$, take a single-site measurer with class-A readouts at ticks $\le3$. The preparer is the measurer's read domain and selects on its own tick-0 configuration. (S) fails for this fragment.
4. **N4 [A].**
   - (a) Exact joint realizability holds iff one realizable record refines both, with capacity cost $|W_t+W_{t'}|$. The measurer of N3 cannot jointly read its tick-2 and tick-3 records.
   - (b) The realizable effect characters form a finite orbit segment of the transposed update. At cone-bounded horizons the segment is not closed under that action, so the finite form of V4′ is not supplied.
   - (c) The N3 configuration has a Lemma D square, and its four corner preparations are realizable. The plan's rule therefore reports **R-B**.

   The R-B label applies to that restricted description of a deterministic classical carrier. It is not nonclassicality of the dynamics.
5. **Regimes found on Main's linear rule in this scope:**
   - R-C under symmetric capability;
   - R-B under region asymmetry;
   - no R-N(q) mechanism.

   An abstract fragment of the dual-gbit type (N2) is contextual and meets the two-bit POM bound $3/4$, yet has no quantum realization. The R-SEL battery label R-N therefore admits fragments that are provably not quantum-realizable.

**Gem verdict (§A.31, test fixed in §4): gem.** NEW at N2 and N3; N1 ELABORATING; N4 CONFIRMING/ELABORATING. Propagation is deferred to independent review. No manuscript is changed.

## Notation and hypotheses

- $Y$ is the configuration group of the measurer's read domain. It is finite abelian (Lemma A, restated in `PUR/RESULT.md`), with the value group $G$ of (xiii).
- $\widehat Y$ is its character group, written additively. For $G=\mathbb Z_2$, characters are $\mathbb F_2$-linear functionals $w$ with $\chi_w(y)=(-1)^{w(y)}$.
- For $H\le Y$, $H^\perp\le\widehat Y$ is its annihilator, and $|H^\perp|=|Y/H|$.
- A record is affine, $y\mapsto a+By$, with $B:Y\to C$ a homomorphism; its *character group* is $W(B)=(\ker B)^\perp$.
- The measurer's records form the effect family $\mathcal W=\{W_t\}$. The preparation selection records form the preparation family $\mathcal W'=\{W'_i\}$.
- Write $U_E=\bigcup\mathcal W$, $K'=\bigcup\mathcal W'$ and $M=K'\cap U_E$. The plan's $K$ is $K'\cap\langle U_E\rangle$, the support pushed to $J=Y/\bigcap_t\ker B_t$, with $\widehat J=\langle U_E\rangle$.

Hypotheses for N2–N4:

- (H1) Every effect record and every selection record is affine in $y$. N1 shows this for class A and A\* on the linear rule.
- (H2) The law on $Y$ is uniform, under (iv).
- (H3) Each selecting record contributes its selection on every value. This is P2's "every record value".
- (H4) Effects are coarse-grainings and mixtures of record indicators. Preparations are mixtures of selections; any subset of the mixtures may be realizable.
- (H5) Selection records do not depend on the measurer's choice of procedure.

Fourier facts used [A]:

- The uniform law on a coset $a+H$ has transform $\overline{\chi_w(a)}\,\mathbf 1[w\in H^\perp]$.
- The indicator of a coset of $H$ has transform supported on $H^\perp$.
- For a subgroup $S\le\widehat Y$, multiplying a transform by $\mathbf 1_S$ is convolution with the uniform law on $S^\perp$. It therefore maps probability laws to probability laws and $[0,1]$-valued functions to $[0,1]$-valued functions.
- Parseval: $\sum_yP(y)e(y)=|Y|^{-1}\sum_w\hat P(w)\overline{\hat e(w)}$.

## N1. Character form of class-A records [A]

*Restated Lemma W.* By A5, $F$ in (xiii) is a group endomorphism, so the phase-space step $\Phi$ is one. A setting $s$ gives $x(0)=E_Os+E_{\bar O}y$, so the record is $r_t=P_O\Phi^tx(0)=A_ts+B_ty$, with $A_t$ and $B_t$ homomorphisms. For A\*, replace $O$ by $O'$ in the embeddings, take $B_t=P_O\Phi^tE_{\overline{O'}}$ on the ball of $O'$, and the proof is unchanged.

*Span, (⊆).* For fixed $(s,t)$, $\mathbf 1[r_t=c]=\mathbf 1[B_ty=c-A_ts]$. This is the indicator of a coset of $\ker B_t$, or zero, and coarse-grainings are sums of such indicators. These are $\ker B_t$-invariant, hence in $\mathrm{span}\{\chi_w:w\in W_t\}$.

*Span, (⊇).* With $s$ fixed, as $c$ ranges over $\mathrm{im}B_t$ the indicators run over all cosets of $\ker B_t$. Their span is all $\ker B_t$-invariant functions, which is $\mathrm{span}\{\chi_w:w\in W_t\}$. Characters are linearly independent, so the union over $t$ spans $\mathrm{span}\{\chi_w:w\in U_E\}$. ∎

The setting only relabels outcomes, so the span does not depend on $s$. Adaptive records under nonlinear policies are not coset indicators in general and are not covered.

*(G), (⇐).* If $U_E$ is a subgroup, it equals $\langle U_E\rangle=\widehat J$. Then $V=\mathrm{Fun}(J)$, which is a unital subalgebra, and Lemma C (sufficiency) gives embeddability. ∎

*(G), (⇒).* Suppose the fragment is embeddable. Then $V$ is a unital subalgebra by Lemma C (necessity), restated below. For $w,w'\in U_E$, $\chi_w\chi_{w'}=\chi_{w+w'}\in V$, and by independence of characters $w+w'\in U_E$. So $U_E$ is a finite subset closed under addition and containing $0$, hence a subgroup. ∎

*Lemma C (necessity), restated from R-SEL (off `main`).* Let $p_j=\iota_S(\delta_j)$ and $r_e=\iota_E(e)$. From $r_e\cdot p_j=e(j)\in\{0,1\}$, distinct atoms have disjoint supports, so the $p_j$ are linearly independent. Then $c\in V^\perp$ gives $\sum c_jp_j=0$, hence $c=0$, and $V=\mathrm{Fun}(J)$. ∎

*Postdictions, without adjustment.*

- $\mathcal M_0$ has $U_E=\{0,e_z,e_x\}$. This is not a subgroup, so the fragment is not embeddable, in agreement with the Farkas certificate in $\mathbb Q$ [E, `CM/01`, off `main`].
- $\mathcal M_1$ adds $e_z+e_x$, giving the whole group, so the fragment is embeddable, in agreement with the 4-term embedding [E, same].
- Arm L, `CM/02` K4. Lemma Q (on `main`) states that the undisturbed sequence $\lambda_t$ is a record of the K4 menu, and that every record is a function of $\lambda_t$. With open-loop words every record is affine, so $U_E=W(\lambda_t)$, a subgroup, and the fragment is a subalgebra. This is a structural postdiction conditional on Lemma Q. Reproducing the 65 layouts numerically needs approval.

The criterion is not applied to arm N (C-scope).

*Single-site records on the $d=1$ instance (Lemma S) [A].* Take $q=2$, $F_i=x_{i-1}+x_{i+1}$ (center independence (xi)), and a ring of $n\ge7$ sites. Write $p_i=x_i(-1)$ and $c_i=x_i(0)$, with $O=\{0\}$ and setting $(p_0,c_0)$. Then:

- $x_i(1)=c_{i-1}+c_{i+1}+p_i$;
- $x_i(2)=c_{i-2}+c_i+c_{i+2}+p_{i-1}+p_{i+1}$;
- $x_0(3)=x_{-1}(2)+x_1(2)+x_0(1)=c_{-3}+c_3+p_{-2}+p_2+c_{-1}+c_1+p_0$.

With $f_1=c_{-1}+c_1$, $f_2=c_{-2}+c_2+p_{-1}+p_1$ and $h=c_{-3}+c_3+p_{-2}+p_2$, which are independent with disjoint supports:

- $W_1=\langle f_1\rangle$;
- $W_2=\langle f_1,f_2\rangle$;
- $W_3=\langle f_2,f_1+h\rangle$.

For $t_R\le2$, $W_1\subseteq W_2$ and $U_E=W_2$ is a subgroup. For $t_R=3$, $U_E=W_2\cup W_3$ has 6 elements, while $\langle U_E\rangle$ has 8. The missing characters are $h$ and $f_2+h$, so $U_E$ is not a subgroup.

The reflection $i\mapsto-i$ fixes $O$, and it fixes $f_1$, $f_2$ and $h$ elementwise (C-sym, green on paper).

*Decision.* Both directions are proved, so the node goes to N2. **ELABORATING.** (G) is Lemma C in characters. Lemma S is a new evaluation, but under point masses only.

## N2. Capability symmetry (decisive node) [A]

**Theorem T (sufficiency).** Assume (H1)–(H5). Suppose every effect trace $W_t\cap K'$ and every preparation trace $W'_i\cap U_E$ is a subgroup. Then the fragment is simplex-embeddable on the ontic space $\Lambda=Y$.

*Proof.* Define the two maps by Fourier restriction to $M$:

- $\iota_S(P)$ is the function with transform $\hat P\,\mathbf 1_M$;
- $\iota_E(e)$ is the function with transform $\hat e\,\mathbf 1_M$.

*Linearity.* Both maps are linear.

*Positivity of $\iota_S$.* A selection on record $i$ has $\hat P$ supported on $W'_i\subseteq K'$, so $\hat P\mathbf 1_M=\hat P\mathbf 1_{W'_i\cap U_E}$. This is $P$ convolved with the uniform law on $(W'_i\cap U_E)^\perp$, a probability law. Mixtures map to mixtures.

*Positivity of $\iota_E$.* A coarse-grained indicator of record $t$ has $\hat e$ supported on $W_t\subseteq U_E$, so $\hat e\mathbf 1_M=\hat e\mathbf 1_{W_t\cap K'}$. This is a coset average, with values in $[0,1]$. Mixtures map to mixtures, and $\iota_E(1)=1$ because $0\in M$.

*Probabilities.* $\hat P$ is supported in $K'$ and $\hat e$ in $U_E$, so by Parseval the pairing reads only $M$. Both maps keep exactly the $M$-components, so all probabilities are reproduced.

*Effect quotient.* By (H3) the selections on all values of record $i$ span $\mathrm{span}\{\chi_w:w\in W'_i\}$. So the preparations span $\mathrm{span}\{\chi_w:w\in K'\}$. Two effects are operationally equivalent iff their transforms agree on $K'\cap U_E=M$. Hence $\iota_E$ is constant on effect classes.

*States.* Effects span $\mathrm{span}\{\chi_w:w\in U_E\}$, so equivalent preparations agree on $U_E$, hence on $M$. Hence $\iota_S$ is constant on state classes.

The construction does not depend on which mixtures are realizable, so it holds with or without NR item 4. ∎

**Corollaries [A].**

- **(i) The plan's candidate.** Assume (S) and that $K$ is a subgroup. Then $M=K$, and every trace is an intersection of subgroups: $W_t\cap K'=W_t\cap K$ and $W'_i\cap U_E=W'_i\cap\langle U_E\rangle$. So (T) holds, and the fragment is embeddable.

  The §3 construction ($\Lambda=J/K^\perp$, conditional expectation on effect classes) is the same map. It needs (H3) for class-independence, which the plan did not state.
- **(ii) Equal families.** If $\mathcal W'=\mathcal W$, then $M=U_E$ and every trace is $W_t$ itself. The fragment is therefore embeddable whether or not $U_E$ is a subgroup.
- **(iii) Point masses.** Suppose $\widehat Y\in\mathcal W'$. Then (T) holds iff $U_E$ is a subgroup, which is (G). On this class (T) is therefore necessary and sufficient, by Lemma C (C-Lemma C, on paper, in general).

**Counterexample X1: (S) without the subgroup hypothesis is not sufficient (exact) [A].** Take $Y=\mathbb Z_2^2$, $\mathcal W=\{\widehat Y\}$ (a complete read) and $\mathcal W'=\{\langle e_z\rangle,\langle e_x\rangle\}$.

- (S) holds, since $K=\{0,e_z,e_x\}\subseteq U_E$.
- $K$ is not a subgroup.
- In coordinates $(1,\langle\chi_z\rangle,\langle\chi_x\rangle)$ the states are $(1,\pm1,0)$ and $(1,0,\pm1)$, a diamond cone. The effect cone is generated by $(1,\pm1,\pm1)/4$, a square cone.
- The map $L(1,u,v)=(1,u+v,u-v)$, with $L^{-T}$ on effects, fixes the unit. It carries this pair onto the gbit's: states $(1,\pm1,\pm1)$, effects generated by $u\pm z$ and $u\pm x$.

Embeddability depends only on the state cone, the effect cone and the unit, for effect sets closed under $e\mapsto u-e$. The reason is that positivity of $\iota_E$ on an effect set is positivity on its cone. The gbit is not embeddable by Lemma C, and the corpus also holds a Farkas certificate for it [E, `CM/01`]. So X1 is not embeddable.

**Counterexample X2: (S) is not necessary (exact) [A].** Take $Y=\mathbb Z_2^2$, $\mathcal W=\{\langle e_z\rangle,\langle e_x\rangle\}$ ($Z$ and $X$ reads) and $\mathcal W'=\{\langle e_z\rangle,\langle e_x\rangle,\langle e_z+e_x\rangle\}$.

- (S) fails: $K=\widehat Y\not\subseteq U_E$, because the parity preparations resolve $e_z+e_x$.
- (T) holds: the traces are $\langle e_z\rangle$, $\langle e_x\rangle$ and $\{0\}$.
- An explicit embedding exists. Every preparation goes to its actual law, except that the parity preparations go to the uniform law. Effects go to their actual indicators. This is a subfragment of Spekkens' toy bit, consistent with CC4.

**Necessity on $\mathbb Z_2^2$ [A].** On $\mathbb Z_2^2$, a union of subgroups fails to be a subgroup exactly when it is two lines. So (T) fails in exactly two cases:

- (A) $\widehat Y\in\mathcal W'$ and $U_E$ is two lines. This is the gbit: the state set is the convex hull of the point masses whatever else is prepared. It is not embeddable.
- (B) $\widehat Y\in\mathcal W$ and $K'$ is two lines. This is X1, which is not embeddable.

So on $\mathbb Z_2^2$, (T) holds iff the fragment is embeddable, with one direction per case. The smallest open case is $\mathbb Z_2^3$: enumerating the pairs of subgroup families up to $GL(3,2)$ with an exact T3 for each case. **This needs separate approval.**

*Decision.* Sufficiency is proved with the effect quotient handled, under hypotheses (H1)–(H5). (S) stands in the proved direction only. The route stays open, and N3 runs. **NEW.** Theorem T is strictly stronger than Lemma C, Lemma G (ii) and the plan's candidate. Corollary (ii) constrains the regimes: on the linear rule with symmetric capability, every fragment is R-C. X1 and X2 are exact.

## N3. Native source of asymmetry [A]

(S) is tested as the plan's rule requires. (T) is reported beside it.

**(a) Same region with internal memory (A\*): (S) preserved.** Every selection record of the measurer's own class at a tick $\le t_R$ is a record in $\mathcal W$, so $\mathcal W'\subseteq\mathcal W$ and $K\subseteq K'\subseteq U_E$.

A joint record used to select exists only as one configuration of $O'$ at one tick $T$. If $T\le t_R$, that configuration is a member of $\mathcal W$, and later overwrite under (xv) cannot remove it. Overwrite matters only if $T>t_R$, which is mechanism (c). Sequential discarding on two ticks needs the discard decision to be held as a record, so it is again a joint record of some region.

When the two families are equal, (T) holds by Corollary (ii). When $\mathcal W'\subsetneq\mathcal W$, (T) can fail (the type of X1). For Lemma S it does not: with $h_0,t_R\in\{2,3\}$ every trace is a subgroup, for example $W_3\cap W_2=\langle f_2\rangle$.

**(b) Screening by region exclusion: first violation.** The configuration:

- *Substratum:* the $d=1$ periodic instance of (xiii) with A5, $q=2$, $F$ the nearest-neighbour sum, and $n\ge7$ sites.
- *Measurer:* $O=\{0\}$, class A, all settings, readout ticks $t\le3$. Its capacity is $|C_O|=4$.
- *Preparer:* $E=B(0,3)\setminus\{0\}$, the measurer's read domain. Its capacity is $2^{12}$.
- *Preparation:* $E$ selects on its tick-0 configuration under uniform (iv). This is NR's selection on a realizable record: a class-A record at readout tick 0, which is $E$'s setting in the sense of R-SEL D1, P1.

The selection precedes every readout. It is independent of the measurer's procedure, because $E\cap O=\varnothing$. It gives point masses on $Y$. So $K=\langle U_E\rangle=\langle f_1,f_2,h\rangle\not\subseteq U_E$, and (S) fails. The trace $\widehat Y\cap U_E=U_E$ is not a subgroup, so (T) fails too.

Region exclusion, as worded in the plan, keeps the selector out of $O$'s cells but not out of $O$'s dependency ball, so it does not screen the selector's content. The parity mixtures that N4(c) needs come from coarse-grained selection on $E$'s record, with no mixing selector.

**Outcome:** native asymmetry exists. Mechanisms (c) (cone deadline) and (d) (symplectic access, S-L7 and CC4) are not examined, because the rule ends the node at the first violation. They remain the stated gaps for any symmetric-capability claim beyond (a).

**Hidden assumption exposed (NEW).** R-SEL counts point-mass preparations as "supplied, not native". That classification restricts preparations to records of the measuring class (R-SEL's P2). Under this plan's NR, a second region's class-A setting on the read domain is a realizable preparation and gives point masses natively. R-SEL's C1 placement is in arm N, outside this criterion's scope. Whether its counting changes is left to an owner decision on R-SEL and is not applied here. The R-B placements on the linear rule depend, as the productivity test anticipated, on preparation capability exceeding measurement capability. N3(b) shows that excess is reachable natively, by assigning regions.

## N4. Joint measurability, transformations, squares [A]

**(a) Joint realizability.** Two record families $t$ and $t'$ are jointly realizable as functions on $Y$ iff some realizable record $R$ has $W_t+W_{t'}\subseteq W(R)$.

- *(⇐)* $\ker B_R\subseteq\ker B_t\cap\ker B_{t'}$, so both records factor through $B_R$, and coarse-grainings of $R$ give both.
- *(⇒)* An indicator is an extreme point of $[0,1]^Y$. So a mixture of stochastic post-processings of records that equals it does so in every component. A component $\sum_mq(c\mid m)\mathbf 1[R=m]$ that is $\{0,1\}$-valued makes $r_t$ constant on $R$-cosets, which gives $\ker B_R\subseteq\ker B_t$. The same holds for $t'$.

*Capacity.* $R$ takes at least $|Y/(\ker B_t\cap\ker B_{t'})|=|W_t+W_{t'}|$ values, so its region needs $|C_{O_R}|\ge|W_t+W_{t'}|$ under (xv). In Lemma S, $|W_2+W_3|=8>|C_O|=4$, so the tick-2 and tick-3 reads of site 0 have no joint realization within $O$. The region $\{-1,0,1\}$ at tick 3 does realize them, since $x_0(1)=x_0(3)+x_{-1}(2)+x_1(2)$.

Operational joint measurability, which only requires agreement on the realizable preparations, is weaker. Only (⇐) is claimed for it.

**(b) Induced action.** The pullback of $\chi_w$ under $\Phi$ is $\chi_{\Phi^Tw}$. So $W_t=E_{\bar O}^T(\Phi^T)^t\widehat W_O$, where $\widehat W_O$ is the group of characters supported on $O$. The realizable effect characters are the image of the finite orbit segment $\bigcup_{t\le t_R}(\Phi^T)^t\widehat W_O$.

The segment is closed under $\Phi^T$ iff $(\Phi^T)^{t_R+1}\widehat W_O$ lies in it. In Lemma S with $t_R=2$, the next step contains $x_0(3)$, which reads $c_{\pm3}$, outside every character of ticks $\le2$. So the segment is not closed.

On a finite ring the orbit is periodic, and closure holds once $t_R$ reaches the period of $\Phi$. For a deadline-bounded menu, the finite form of V4′ (`SeedOrbitAvailable`, the native cyclic group acting on the seed) is therefore not supplied. OG-1 and EFF-1 keep it as an unsourced hypothesis. **ELABORATING.**

**(c) Square for the N3 configuration.** Use coordinates $(f_1,f_2,h)$ on $J\cong\mathbb F_2^3$, with $v_1=(0,0,1)$ and $v_2=(1,0,1)$. Every $w\in U_E=\{0,f_1,f_2,f_1+f_2,f_1+h,f_1+f_2+h\}$ vanishes on $v_1$ or on $v_2$. So for the atoms $a=0$, $b=v_1$, $c=v_2$, $d=v_1+v_2$:
$$\chi_w(a)+\chi_w(d)-\chi_w(b)-\chi_w(c)=\chi_w(a)(1-\chi_w(v_1))(1-\chi_w(v_2))=0,$$
and $e_a+e_d-e_b-e_c\in V^\perp$. The entries are integers.

The corners are realizable as selections on $E$'s tick-0 configuration, for example $0$, $\{c_3=1\}$, $\{c_1=c_3=1\}$ and $\{c_1=1\}$. They are checked directly, without Lemma D:

- $r_2$ reads $f_1$, which separates $\{a,b\}$ from $\{c,d\}$;
- $r_3$ reads $f_1+h$, which separates $\{a,c\}$ from $\{b,d\}$;
- the parity mixtures agree on $V$.

**Verdict by the plan's rule: R-B.** No score is computed. The certain outcomes and parity-obliviousness on $V$ are the structural content. Labels for this fragment:

- *Generalized contextuality:* yes, for this fragment only.
- *Quantum bound:* the two-bit POM quantum maximum $\cos^2(\pi/8)$ [P, Spekkens et al. 2009] is exceeded.
- *Unrestricted classical representation:* not excluded. The carrier is deterministic and classical, and if the measurer also reads $\{-1,0,1\}$ at tick 3, $U_E$ becomes $\widehat J$ and the fragment is R-C.

This is the gbit mechanism realized with NR preparations. Under the owner's inactive list, no score, search or extension is pursued. **CONFIRMING.**

## Owner qualification: fragment table

POM denotes the two-bit parity-oblivious multiplexing bound. CHSH is not applicable, because no composite is involved.

| Fragment | Generalized contextual (this fragment) | Quantum bounds | Quantum-realizable | Label |
|---|---|---|---|---|
| $\mathcal M_0$ = gbit ($Z/X$ reads, point masses) | yes (Lemma C) [A][E] | POM 1: violated | no | R-B |
| $\mathcal M_1$ | no | respected | yes (classical) | R-C |
| X1, dual gbit (complete read; $Z$/$X$-selected preparations) | yes [A] | POM $=3/4$ exactly: respected [A]\* | no [A]\*\* | battery R-N, not R-N(q) |
| X2, toy subfragment | no | respected | yes | R-C |
| Linear native, $\mathcal W'=\mathcal W$ (Corollary ii) | no | respected | yes | R-C |
| N3/N4(c) configuration | yes [A] | POM 1: violated | no | R-B |

\* For preparations $m\pm p$ and $m\pm q$ in the diamond, with effects in the zonotope (whose linear part is $|b|+|c|\le\frac12$), the success is $\frac12+\frac18(\|p+q\|_\infty+\|p-q\|_\infty)\le\frac34$, since $\|p\|_1,\|q\|_1\le1$ and the sum is at most $2\max_i(|p_i|,|q_i|)$ (same coordinate) or $\|p\|_1+\|q\|_1$ (different coordinates), both $\le2$. The value $3/4$ is attained.

\*\* Suppose there is a quantum model $Q$. The generators $F_{ss'}$ (classes of the point indicators) satisfy $F_{++}+F_{--}=u/2$, so $Q(F_{++})\le I/2$, and $2Q(F_{++})$ and $2Q(F_{+-})$ are valid quantum effects. On the preparations $(z_0,x_0,x_1,z_1)$, labelled $00,01,10,11$, they give gbit statistics, with equal parity mixtures as density operators. That would give a quantum POM score of 1, above the quantum maximum [P]. So no quantum model exists, although the fragment's own effect set is not closed under that rescaling.

## Controls (§7), all on paper; no verdict rests on a computation

| Control | Status |
|---|---|
| C-$\mathcal M_0$, C-$\mathcal M_1$ | (G) reproduces both. Certificates cited [E, `CM/01`, off `main`]; not recomputed |
| C-toy | green on paper: $\mathcal W'=\mathcal W$, so (T) holds, consistent with CC4 and Lemma G (ii) |
| C-Lemma C | green on paper in general (Corollary iii); no enumeration |
| C-arm L | structural postdiction conditional on Lemma Q; numeric reproduction **needs approval** |
| C-prior | the paper statement holds: for a non-uniform law, selection gives a law restricted to a coset with full Fourier support in general, so (H2) fails and the criterion is inapplicable. The enumerated case **needs approval** |
| C-neg | (H1)–(H3) fail (product laws are not selections), so no R-C is reported. POM $7/8>3/4$ [P]. The T3 Farkas certificate **needs approval** |
| C-sym | green on paper for Lemma S and N3: the reflection fixes $f_1$, $f_2$, $h$, $v_1$ and $v_2$ |
| C-scope | arm N not evaluated |

## N5 (stated only)

On the arm N rounded rule, the first step to fail is N1's: records are not affine, so their indicators are not coset indicators. Theorem T's Fourier-restriction maps then lose their positivity argument. No computation is planned.

## Items needing separate approval (none started)

1. Necessity of (T) at $\mathbb Z_2^3$: exhaustive subgroup-family pairs with exact T3.
2. C-arm L: the 65 K4 layouts from $U_E$.
3. C-neg T3 certificate, and the C-prior enumeration.
4. Recomputation of the $\mathcal M_0$ and $\mathcal M_1$ certificates, if #1755 does not land.
5. Any T3 decision for a native dual-gbit-type configuration ($\mathcal W'\subsetneq\mathcal W$ with non-subgroup effect traces). None was constructed on paper.

## Inputs off `main` (§A.42 item 8)

- **R-SEL (#1757)**:
  - Lemma C: its necessity proof is restated above, so the support is on this record.
  - D1, P1 (the reading of a setting as a condition): support off `main` for N3(b)'s classification of $E$'s selection.
  - Point-mass classification: provenance for the N3 finding.
- **`CM/01` (#1755)**:
  - Lemma W: restated in N1.
  - $\mathcal M_0$ and $\mathcal M_1$ certificates: support off `main` for C-$\mathcal M_0$ and C-$\mathcal M_1$ only. No verdict here rests on them.
- **`CM/02` (#1755)**: K4 values, support off `main` for C-arm L only.
- **`PUR/RESULT.md` (#1758)**: Lemma A (finiteness of $Y$, used in (H2)) and Proposition R (cited). Lemma A's proof is short and is in that record. It is support off `main` until #1758 lands.
- **On `main`**: Lemma Q (`contextuality-and-observational-quotient-914-20261204/01-NATIVE-CONTEXTUALITY-RESULT.md`), S-L7 and CC4 (`measurement-record-formation/amendments/MR-star.md`), and the posit ledger (`papers/Main.md`, (iv), (xi), (xiii), (xv), A5).
- **#914 comments 7434606745 and 7435271057**: provenance for the authorization.
