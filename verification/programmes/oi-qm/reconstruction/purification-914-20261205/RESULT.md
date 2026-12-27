# Purification, reversibility and available effects: result (paper-only)

Execution of [PLAN.md](PLAN.md) under the owner instruction quoted there (#914 comment 7432580598). No computation was run and no premise is adopted. Physical measurement sourcing remains **NOT PASSED**. Evidence layers [P], [K], [C], [A], [Q] are as defined in the plan. Every [A] item awaits the independent review the instruction requires.

**Sources read.** Hardy, arXiv:quant-ph/0101012v4 (PDF SHA-256 `f809918a4518f4b5cfca032c8fa9bd54474f129782b87e2fab5c887d14232df4`); Chiribella, D'Ariano, Perinotti (CDP 2010), arXiv:0908.1583v5 (`376069e70e096636658833095c66e03ed63a69106151eed7d98fb261da97d7a7`); CDP 2011, arXiv:1011.6451v3 (`71bc890fc29e1ea180306b387ae27982735fd73243492f01ad85cc8737a31d20`); Masanes and Müller (MM), arXiv:1004.1483v4 (`bbcb667a4232dccaa859e14e7c3c2f5d7fd31d0c0f89fc99cbe336f991ff6ccf`). Corpus at `main` `e720532a`. The R-SEL record (regime-selection-914-20261205, not on `main`) is cited for its D1/D2 tables as the object checked; the one lemma used from it (Lemma A) is restated with its proof below. Two items in Q5 use R-SEL D1 (off `main`) as support: the qualifier that Proposition R uses forced items only (D1's forced/chosen classification and its class-A definition of P1), and "F2 bounds no readout". This gap closes only if R-SEL lands no later than this record (§A.42 item 8). The mathematics of Proposition R needs only its setting as restated, with F1 from (xv) and Main Lemma 1 and F3 from Main §3.3, both on `main`.

**Lemma A (restated).** For a finite region $O$ and horizon $k$, the ball $B(O,k)$ is finite by (ix), and each site carries a previous and a current value in a finite abelian group by (xiii) under (viii); so the configuration set $X$ of the ball is finite. A fragment whose preparations are a finite list of laws on $X$, or all of $\Delta(X)$, has state space the image of a polytope under a linear map, hence a polytope with finitely many extreme points; a reversible transformation (an affine bijection of the state space) permutes them and is determined by that permutation, so the reversible group is finite. Neither step uses total finiteness of the carrier. ∎ [A, from the R-SEL proof]

## Q1. Exact statements, verified against the sources

**Hardy 2001.** Definitions (§1): $K$ is "the minimum number of probability measurements needed to determine the state"; $N$ is "the maximum number of states that can be reliably distinguished from one another in a single shot measurement". Pure states are the extremal states other than the null state (§6.9). [P]

| Axiom | Text (§1; restated §6, §7) |
|---|---|
| 1 Probabilities | Relative frequencies tend to the same value (the probability) for any case where a given measurement is performed on an ensemble of $n$ systems prepared by a given preparation, in the limit $n\to\infty$. |
| 2 Simplicity | $K=K(N)$, $N=1,2,\dots$; for each $N$, $K$ takes the minimum value consistent with the axioms. |
| 3 Subspaces | A system whose state is constrained to an $M$-dimensional subspace (support on only $M$ of a set of $N$ distinguishable states) behaves like a system of dimension $M$. |
| 4 Composite systems | $N=N_AN_B$ and $K=K_AK_B$. |
| 5 Continuity | There exists a continuous reversible transformation on a system between any two pure states of that system. "Reversible": $Z^{-1}$ exists and is in the set $\Gamma$ of allowed transformations (§7); "continuous": composed of transformations infinitesimally close to the identity, so the reversible group is a compact Lie group (§7). |

Separating axiom: "The first four axioms are consistent with classical probability theory but the fifth is not (unless the word 'continuous' is dropped)"; dropping Axiom 5 gives CPT ($K=N$) by Axiom 2 (§1; $K=N$ excluded by Axiom 5 in §8.5). [P]

**CDP 2010.** Standing assumptions (§VI): (1) causal; (2) local discriminability; (3) tests closed under coarse-graining and conditioning; (4) finite-dimensional state sets, closed in the operational norm; (5) perfectly discriminable states exist; (6) the theory is not deterministic. The no-restriction hypothesis (Def. 16, §II.G: every binary probability rule is an observation-test) is explicitly not assumed. Definition 34: a pure $\Psi\in\mathrm{St}_1(AB)$ is a purification of $\rho$ if $\rho=(e|_B\Psi$. **Postulate 1 (Purification):** every state has a purification, unique up to reversible transformations on the purifying system (§VII.A). Consequences used below [P]: Lemma 20 (reversible transformations act transitively on the pure states of every system; proof: apply uniqueness with the trivial system); Corollary 6 (a purification of a mixed state is entangled) and the Remark after it (purification rules out CPT; the only causal theories with purification and no entanglement are classical deterministic theories, in which there are no mixed states); Theorem 10 (no information without disturbance, §VII.D); Corollary 14 (pure states are not jointly perfectly discriminable); Theorem 15 (every channel has a reversible dilation, unique up to reversible transformations on the environment, with a pure environment state; §IX.A); Corollary 23 (existence and uniqueness of purification is equivalent to existence and uniqueness of reversible dilation). Theorem 5: no physical transformation maps three collinear states to purifications of them, for any finite number of copies.

**CDP 2011.** Axioms (§III.A) [P]:

| Axiom | Text |
|---|---|
| 1 Causality | The probability of preparations is independent of the choice of observations (equivalently, a unique deterministic effect). |
| 2 Perfect distinguishability | Every state that is not completely mixed can be perfectly distinguished from some other state ($\omega$ completely mixed: every normalized state occurs in a convex decomposition of $\omega$, Def. 1, Lemma 1). |
| 3 Ideal compression | For every state there exists an ideal compression scheme (lossless on the face $F_\rho$ and maximally efficient: every state of the encoding system encodes a state of $F_\rho$). |
| 4 Local distinguishability | If two bipartite states are different, they give different probabilities for at least one product experiment. |
| 5 Pure conditioning | If a bipartite system is in a pure state, each outcome of an atomic measurement on one side induces a pure state on the other. |
| Postulate 1 Purification | Every state has a purification; for fixed purifying system, every two purifications of the same state are connected by a reversible transformation on the purifying system. |

Separating principle: "All these axioms are satisfied by classical information theory" (§I); purification "introduces in our derivation the genuinely quantum features" (§III.B). §III.A.2 states that perfect distinguishability can be obtained from the no-restriction hypothesis. Under all six principles: Corollary 7 (§IV), no state space is a segment; Corollary 22 (§VIII), every system with $d_A=2$ has a continuous set of pure states; Corollary 40 (§XII.B), systems of equal dimension are operationally equivalent (derived, not assumed). [P]

**Masanes–Müller 2011.** Capacity $c$: size of the largest family of perfectly distinguishable states (§II); $S_2$ is a generalized bit. Requirements (§III) [P]:

| Req. | Text |
|---|---|
| 1 Finiteness | A state space with capacity $c=2$ has finite dimension $d$. |
| 2 Local tomography | The state of $AB$ is completely characterized by the statistics of measurements on $A$ and $B$; equivalently $(d_{AB}+1)=(d_A+1)(d_B+1)$. |
| 3 Equivalence of subspaces | For a complete measurement $\Omega_1,\dots,\Omega_c$ on $S_c$, the states with $\Omega_c(\psi)=0$ form a state space equivalent to $S_{c-1}$. |
| 4 Symmetry | For every pair of pure states there is a reversible transformation mapping one onto the other. |
| 5 All measurements allowed | All effects on $S_2$ are outcome probabilities of possible measurements. |

Requirement 4 imposes no continuity: "all the analysis in this work is done without imposing continuity" (§III). CPT and QT satisfy Requirements 1–5 (§I; CPT's reversible group is the full permutation group, §IV.D). Theorems 4 and 6 (§IV) give the converse: the only GPT satisfying them with $d_2=1$ is CPT, and with $d_2>1$ it is QT. QT is singled out by strengthening Requirement 4 to continuous reversible transformations (§I), or by $d_2>1$. Requirement 5 may be replaced by Requirement 5′, perfect distinguishability of non-completely-mixed states (relative interior), §III. **No MM requirement separates QT from CPT; CPT satisfies all five.** [P]

**Corrections to the synthesis.**

1. MM 4 is transitivity without continuity, satisfied by CPT (MM §I, §IV.D; Theorem 4 is the uniqueness direction). The synthesis pairs it with Hardy 5 as "continuous reversibility" and lists CPT as satisfying "MM 1, 2, 3, 5" only; CPT satisfies MM 4. The R-SEL D2 row "Continuity / continuous reversibility (Hardy 5; MM 4) — fails (Lemma A)" carries the same conflation: for fragments whose preparations are a finite list or all of $\Delta(X)$, Lemma A excludes continuity, not transitivity, since a finite group can act transitively on the extreme points (permutations of a simplex). For MM 4 the finite-form status on OI fragments is open: it holds or fails according to whether the available reversible transformations act transitively on a fragment's extreme points, which is not derived.
2. MM 5 concerns $S_2$ only; the synthesis's row-5 wording ("every effect in the dual of the accessible state cone") is CDP 2010's general no-restriction hypothesis (Def. 16), which MM obtain for all systems only together with Requirements 1–4.
3. Row 7 from row 5 is a published statement (CDP 2011 §III.A.2; MM Requirement 5′ as a substitute for 5, with MM Theorem 1 using the same supporting-hyperplane method on $S_2$). The synthesis's sketch supplies a proof of that statement (Q4), not a new dependency.
4. "Fails for every finite classical theory" (row 10) holds for classical theories with a mixed state. CDP 2010 (Remark after Cor. 6) shows that a causal theory with purification and no entanglement is deterministic. Conversely, a classical deterministic theory satisfies purification iff its reversible transformations act transitively on the pure states of every system (CDP 2010 Lemma 19 and the uniqueness clause; [A]). Deterministic theories violate CDP's standing assumption 6.
5. G-R grouping: purification gives transitivity on pure states (CDP 2010 Lemma 20). TRB-1's hypothesis is transitivity on all boundary states (`TransBody`, `round-trb-1-transitive-body/result.md`), strictly stronger: the square's symmetry group is transitive on its four vertices and maps no vertex to an edge midpoint. The chain row 10 ⇒ TRB-1 ball needs, in addition, that every boundary state is pure.

**Related corpus statement (not edited here).** `papers/Main.md` §3.2 (operational-reconstruction route) states that "the purification, continuous-transitivity, and tomographic-locality axioms of the cited reconstructions are hypotheses of their continuum endpoint". For MM, the transitivity requirement carries no continuity and is satisfied by CPT on a finite carrier. CDP 2011 has no transitivity axiom: transitivity is derived from purification (CDP 2010 Lemma 20) and the continuum of pure states is derived (CDP 2011 Cor. 22). The sentence's continuous-transitivity clause matches Hardy's Axiom 5 only. Whether the sentence needs narrowing is a propagation question for the owner (Proposals, item 2).

## Q2. Distinctions and implications

Definitions, in OI's terms.

- **MR (microscopic reversibility):** the update $\varphi$ is a bijection of the carrier (Lemma 3; (iii) or (REV)). Under (xiii) the step $(x_{t-1},x_t)\mapsto(x_t,F(x_t)-x_{t-1})$ has inverse $(u,v)\mapsto(F(u)-v,u)$, defined on any site set on which each $F_i$ reads finitely many sites; so MR under (xiii) needs no finiteness of the carrier. [A, exact algebra]
- **OR (operational reversibility):** for a fragment (state space $\mathcal S$, effects $\mathcal E$), an available transformation $T$ that is an affine bijection of $\mathcal S$ whose inverse is also available (Hardy §7: $Z^{-1}\in\Gamma$).
- **TR:** the available reversible transformations act transitively on the pure states of each system (MM 4).
- **CPR:** TR through a connected (continuous) group (Hardy 5).
- **PUR:** CDP Postulate 1 within the operational theory (existence, and uniqueness up to reversible transformations on the purifier).
- **HIR (classical hidden-information recovery):** information about an earlier visible state that $\varphi$ moved into hidden degrees of freedom is recoverable later, by the joint inverse or by reading the hidden register (record fibres, `papers/Substratum.md` Proposition 24.5; readback lemma, `papers/Main.md` §2.3).

| Pair | Holds | Fails / open | Support |
|---|---|---|---|
| MR ⇒ HIR (joint) | yes, at substratum level: $\varphi^{-1}$ recovers the full prior configuration | operational HIR needs access to the hidden register | [A] |
| MR ⇒ OR | no | the swap realization $\varphi(x,h)=(h,x)$ is bijective while its first visible step is $\rho\mapsto|0\rangle\langle0|$, not invertible (`papers/Main.md` §4.5); more generally a bijection of the whole induces a channel, not a reversible map, on a part | [C] |
| MR ⇒ TR | no | one update generates a cyclic group; transitivity on a fragment's pure states needs further available transformations (reversible-readiness Lane A: a four-state cyclic control has capacity and pointwise reachability but no common allowed translation, `reversible-readiness-914-20261202/SYNTHESIS.md`) | [C] |
| PUR ⇒ TR | yes | — | [P] CDP 2010 Lemma 20 |
| TR ⇒ PUR | no | CPT simplex with all permutations | [P] CDP 2010 Cor. 6 |
| PUR ⇒ reversible dilation with pure environment | yes, and conversely with uniqueness | — | [P] CDP 2010 Thm 15, Cor. 23 |
| CPR ⇒ TR, OR | yes | — | definitions |
| TR ⇒ CPR | no | CPT; the square | [P] MM Thm 4; [A] |
| CPR at a fixed finite carrier | excluded for fragments whose preparations are a finite list or all of $\Delta(X)$ (Lemma A, finite reversible group) | open for restricted convex non-polytopal preparation domains (Q4 escapes; `papers/Main.md` §3.4 Remark: restricted preparations carry the whole Bloch ball inside $\Delta_3$) | [A] |
| PUR at a fixed finite carrier | excluded under the hypotheses of Proposition P (Q4) | — | [A] |
| PUR ⇒ CPR | under all six CDP principles a continuum of pure states follows (CDP 2011 Cor. 22) | open in CDP 2010's framework alone; under (P-a), (P-b), (P-d), Proposition P gives that there are uncountably many systems or some system has uncountably many pure states | [P], [Q] |
| HIR ⇒ PUR | no | a reversible classical carrier has HIR; its full description $\Delta(X)$ has mixed states with no purification (CDP 2010 Cor. 6) | [P], [A] |
| HIR vs reversible dilation | the reversible realizations of the corpus use a mixed hidden reference: `papers/Main.md` §3.2 states that $(\mathcal H_H,U_\varphi,\rho_H)$ with uniform $\rho_H$ "is a unitary realization rather than a Stinespring dilation"; CDP's dilation (Thm 15) uses a pure environment | — | [C], [P] |

Consequence [A]: on a classical carrier, a bijection $g$ of $X_S\times X_M$ with the apparatus prepared in a point mass $\delta_m$ induces the deterministic map $s\mapsto\pi_S\,g(s,m)$ on $X_S$. A non-deterministic channel on $X_S$ from a reversible contact therefore requires a mixed apparatus or environment preparation. Reversible realization with a mixed reference is HIR-type (ignorance of hidden data); CDP's dilation produces non-deterministic channels from pure environments. The two are distinct structures.

## Q3. Classical cross-check on OI's carrier

Full classical description: for a finite region at finite horizon, states $\Delta(X)$, effects $\mathrm{Fun}(X)\cap[0,1]$, all stochastic maps as transformations; composite of $A$, $B$ with disjoint dependency balls is $X_A\times X_B$ under (viii).

| # | Principle | Abstract finite CPT | On OI's carrier | Support |
|---|---|---|---|---|
| 1 | Limiting frequencies | consistent (Hardy §1) | not a property of $(\Delta(X),\mathrm{Fun}(X))$; depends on the supply of independent runs (Q6) | [P] |
| 2 | Simplicity | holds, $K=N$ | holds, $K=N=|X|$, with all $N$ supplied through faces (row 3 condition) | [P] Hardy §1 |
| 3 | Subspaces / equivalence of subspaces | holds: faces of a simplex are simplices | holds if every face is admitted as a system | [A] |
| 4 | $N=N_AN_B$, $K=K_AK_B$ | holds | holds for disjoint dependency balls; overlapping balls do not give a product carrier | [A] |
| 5 | All measurements allowed | holds | holds by definition of the full description; physical availability is Q5 | — |
| 6 | Local distinguishability | holds: $\mathrm{Fun}(X_A\times X_B)=\mathrm{Fun}(X_A)\otimes\mathrm{Fun}(X_B)$ | as row 4 | [P] CDP 2011 §III.A.4; [A] |
| 7 | Perfect distinguishability | holds | holds | [P] CDP 2011 §III.A.2 |
| 8 | Ideal compression | holds | holds if a system with exactly $|\mathrm{supp}\,\rho|$ states exists, i.e. faces admitted as systems (row 3 condition); region carriers alone have $|X|=|G|^{2|B|}$ | [P] CDP 2011 §III.A.3; [A] |
| 9 | Pure conditioning | holds trivially | holds | [P] CDP 2011 §III.A.5 |
| 10 | Purification | fails (non-deterministic case) | fails: pure joint states are point masses with point-mass marginals | [P] CDP 2010 Cor. 6 |

Outside the ten: Hardy 5 fails for CPT; MM 4 holds iff the available reversible maps act transitively on $X$; it holds for the full description (all stochastic maps), and the native update is not shown to supply it (Q2 shows only MR ⇏ TR).

**Verdict.** "Eight of ten" is confirmed for abstract CPT (rows 2–9), with two corrections: row 1 is excluded because it is not decided by the description, not because CPT fails it; and on OI's carrier rows 3 and 8 need faces to be admitted as systems, rows 4 and 6 need disjoint dependency balls. The synthesis's phrase "they fail only for restricted fragments" should read "they can fail for restricted fragments"; no row-by-row failure for OI's restricted fragments is established here.

## Q4. The two sketches in precise form

**Proposition N (no-restriction ⇒ perfect distinguishability, per system).** Let $\mathcal S$ be a compact convex subset of a finite-dimensional affine space, not a point. Suppose every affine $e:\mathcal S\to[0,1]$ is an effect and $\{e,u-e\}$ is a test for each. Then every $\omega$ that is not completely mixed (CDP 2011 Def. 1) is perfectly distinguishable from some $\omega'\in\mathcal S$.

*Proof.* In finite dimension, $\omega$ is completely mixed iff $\omega\in\mathrm{ri}\,\mathcal S$ (the face generated by $\omega$ is $\mathcal S$ iff $\omega$ is relatively interior; Rockafellar, *Convex Analysis*, Thm 18.2; MM use this as the definition in Requirement 5′). If $\omega\notin\mathrm{ri}\,\mathcal S$, the supporting-hyperplane theorem in $\mathrm{aff}\,\mathcal S$ gives an affine $f$, nonconstant on $\mathcal S$, with $f(\omega)=\min_{\mathcal S}f$. By compactness $f$ attains its maximum at some $\omega'$; $\max f>\min f$. Put $e=(f-\min f)/(\max f-\min f)$: $e(\omega)=0$, $e(\omega')=1$, $0\le e\le1$. The test $\{e,u-e\}$ distinguishes $\omega$ from $\omega'$ with certainty. ∎ [A]

Scope: per system. CDP's Axiom 2 applies to every system including composites, so it follows for all systems when no-restriction holds for all systems (CDP 2010 Def. 16); from MM 5 alone it follows for generalized bits only. The converse is not claimed. No gap remains in the stated form.

**Proposition P (finite-form failure of purification existence).** Hypotheses: (P-a) each system's normalized state set is convex (in CDP's framework this follows from standing assumptions 3, 4 and 6; CDP 2010 §V.B, Lemma 10, Cor. 5); (P-b) some system $A$ has two distinct states; (P-c) the theory has countably many systems, each with countably many pure states; (P-d) for each system $B$ there is a marginal map $\mathrm{St}_1(AB)\to\mathrm{St}_1(A)$ (CDP Def. 34 via $e_B$). Then all but countably many states of $A$ have no purification.

*Proof.* By (P-a), (P-b) the segment $\{(1-t)\omega_0+t\omega_1\}$ lies in $\mathrm{St}_1(A)$ and has continuum many distinct points. By (P-c) the set of pure states of all composites $AB$ is countable, and by (P-d) so is the set of their marginals. ∎ [A]

The proof does not use Lemma A's reversible group, so it is independent of transitivity and of essential uniqueness; it needs only cardinality. It generalizes the counting argument of `hobs-operational-purification-914-20261202/1-GEOMETRY.md` (one fixed partner; a countable family of partner contexts) [C].

*Application to OI, and its gaps.* (P-c) holds for fragments of Lemma A type (preparations a finite list or all of $\Delta(X)$) if the site set is countable, menus range over finite sets and the admitted preparation lists range over a countable set (for example native lists generated by P2 from (iv)), since then the admitted systems are countable and each has finitely many pure states. Finite lists of arbitrary real laws range over uncountably many lists and do not meet (P-c). Countability of the site set is a property of the selected lattice ($\mathbb Z^d$), not a listed posit. (P-a) is the physical availability of untagged mixing, which the H-OBS record did not qualify. (P-d) needs $A$'s fragment to be the marginal quotient of $AB$'s fragment (the idle-partner embedding of the H-OBS record, unqualified). Escapes: restricted preparation domains that are convex but not polytopal fall outside Lemma A (1-GEOMETRY notes that an affine image of a restricted preparation set can be non-polytopal); continuously parametrized partner families violate (P-c); non-convex fragments fall outside CDP's framework, where purification is not failed but not applicable. Under (P-a)–(P-d) row 10 is classed "fails" in finite form; it is non-discriminating, since finite CPT with a mixed state fails it too (CDP 2010 Cor. 6). The R-SEL record leaves this row unclassified; the classification here is conditional on (P-a)–(P-d) and does not change R-SEL's outcome.

## Q5. Do F1–F4 restrict the available effects?

Setting (forced items only). Observer region $O$ with configuration set $C_O$, $|C_O|=|G|^{2|O|}$ by (xiii). Read domain $E=B(O,k)\setminus O$ with configuration set $X_E$. A class-A procedure fixes a setting $s\in C_O$ (O's initial configuration, P1); by F3 O's configuration at tick $t\le k$ is a function $r_{s,t}:X_E\to C_O$; by F1/(xv) the retained record at readout is one element of $C_O$. Sharp native effects are indicators $\mathbf 1[r_{s,t}\in A]$, $A\subseteq C_O$ (coarse-grainings included).

**Proposition R (restriction relative to the full description).** If $2^{|X_E|}>(k+1)\,|C_O|\,2^{|C_O|}$, the set of native effects, closed under mixing, is a proper subset of $\mathrm{Fun}(X_E)\cap[0,1]$.

*Proof.* There are at most $(k+1)|C_O|2^{|C_O|}$ sharp native effects. Each of the $2^{|X_E|}$ indicator functions is an extreme point of $[0,1]^{X_E}$; an extreme point of a convex set is not a convex combination of other points of it, so an indicator that is not a sharp native effect lies outside the convex hull of the sharp native effects. ∎ [A]

Reading: a finite-capacity observer realizes at most about $|C_O|2^{|C_O|}$ distinct response functions per horizon, so on a read domain with more configurations than that, some classical response functions are unavailable. The condition holds when the read domain is large relative to $O$ and fails when $O$ is large relative to a thin shell $E$ (for $k=1$ on a one-dimensional lattice $|X_E|=|G|^4$).

**Restriction relative to the fragment's own dual: not implied.** Counterexample [A]: on the four-point carrier of `hobs-operational-purification-914-20261202/1-GEOMETRY.md`, the $Z/X$ menu has state quotient the square $[-1,1]^2$. Its effects $a+bm_z+cm_x$ with $0\le a\pm b\pm c\le1$ form the section of $[0,1]^4$ by the hyperplane $p+w=q+r$ (coordinates the four vertex values); its vertices lie on edges of the cube and are exactly $0$, $u$ and the four functionals equal to $1$ on two adjacent vertices, which are the $Z$ and $X$ outcome effects. With mixing closure the menu realizes every effect of the square, so no-restriction holds for the fragment, while the parity indicator of $\mathrm{Fun}(X)$ is unavailable. Hence a restriction relative to $\mathrm{Fun}(X)$ (Proposition R) does not entail a failure of MM 5 / CDP Def. 16 for the fragment.

F2 bounds no readout (R-SEL D1). F4 (no joint read before contact): if wing records persist and are compared later, joint effects of pre-contact records are functions of $(r_A,r_B)$, spanned by products of wing effects, so such a fragment is locally tomographic by construction [A]; post-contact joint procedures can add effects outside the span of products of wing-native effects (each wing reading only one bit $x$ of a two-bit configuration $(x,y)$, a joint procedure reading $y_A\oplus y_B$) [A]. Whether local tomography holds therefore depends on whether post-contact joint procedures count as composite effects. Record persistence and a comparison procedure are T1-kind conditions, not supplied by F1–F4.

**Strongest result and gap.** Strongest: Proposition R, from F1, F3 and P1 alone (that these are forced items is R-SEL D1's classification, off `main`; see Sources read). Gap: whether native fragments at the R-SEL layouts satisfy no-restriction relative to their own dual is a finite comparison of the native effect cone with the dual of $\pi(\Delta(X))$, not run (no computation authorized). Whether mixing closure is supplied by selection on records (P2) is open.

## Q6. Repetition, continuity and limits after retirement of total finiteness

What the retirement does: the ledger at `main` leaves $|S|$ open; results using a finite representative carry that scope (`papers/Main.md` §1.2 Remark, §4.5). The realized-frequency bound $H(A^m)\le\log_2|S|$ (`selection-discriminator-20261113/ASSESSMENT.md`) is then a statement about finite representatives, not about the carrier. [C]

What it does not supply:

- **Unbounded independent repetition.** Requires many identically prepared runs with a product law across runs. The measure selection (iv) is stated on a finite representative; no measure is selected on an infinite carrier, and (IP), (IL), (NR) are assumed where used, not adopted (`papers/Main.md` §1.2 Remark). F1 bounds each record. Independence of runs is not supplied. [C]
- **Continuity.** Lemma A uses (viii), (ix), (xiii), not total finiteness: every fixed fragment whose preparations are a finite list or all of $\Delta(X)$ is a polytope with a finite reversible group whatever $|S|$. Retirement supplies no continuous pure-state transformation of such a fragment. Fragments with restricted convex non-polytopal preparation domains are outside Lemma A (`papers/Main.md` §3.4 Remark: the Bloch ball inside $\Delta_3$); for them the question is open and is not settled by the retirement. [A]
- **Limits.** A continuum operational endpoint needs compatible marginal and policy maps across stages, uniform record control and finite rank of the closure (`papers/Main.md` §3.2; `1-GEOMETRY.md`, approximation paragraph). None is supplied. [C]
- **What survives retirement.** MR under (xiii) (Q2) and Lemma A both hold on an infinite site set.

The finite local alphabet of (xiii) is the posit that keeps every fixed fragment of Lemma A type polytopal; it is not affected by the retirement.

## Common measurement architecture

Records on `main` bearing on one interaction structure:

- `two-path-interference-914-20261202/` — one reciprocal oscillator fixture (switched spring contacts for split, recombination and marker) gives port fractions $(1\pm\cos\phi)/2$, visibility $2|r|/(1+|r|^2)$, marker storage and phase-resolved recoil, late marker read with unchanged marginals, and a screened CHSH ceiling 2; the record law is the pushforward $(R\circ\Phi_u)_\#\mu$ of the apparatus preparation under the scheduled evolution (5-COMMON-INTERACTION-RESULT.md). Persistent detection and the event law are open.
- `access-detection-erasure-914-20261202/` — timed-tap access, exclusivity from a shared token and hold, and the $2/\pi$ erasure bound for a uniform marker phase.
- `native-preparation-quantum-behaviour-914-20261202/` — which-path, individual-detection and delayed-erasure plans on the same marker.
- `hobs-operational-purification-914-20261202/` — read-and-refresh geometry, the finite polytope gate, and reversible donor exchange for conditional fairness.
- `reversible-readiness-914-20261202/` — capacity condition $|I\cap X_c|\le|R_\rho\cap X_c|$ for a common reversible preparation into a ready class.
- `measurement-record-formation/` — MR-1 frozen; its stage-1 token `GAP` is provisional pending an unauthorized stage 2.

**Hypothesis H-ARCH (open; not adopted).** Every record-forming measurement in OI is a reversible, reciprocal contact $g$ between the system and an apparatus prepared in a ready class, followed by a read of the apparatus alone; interference, which-path marking, erasure and detection differ only in contact schedule and in which apparatus variable is read.

Bearing on the reconstruction question (from Q2): on a classical carrier, a point-mass ready state with a reversible contact induces a deterministic channel on the system. Under H-ARCH every non-deterministic record law then traces to a mixed system or apparatus preparation, the HIR structure, not the pure-environment dilation that purification supplies. The reciprocal contact couples record formation to back-action on the conjugate variable (5-COMMON recoil); classical mechanics with such contacts still permits non-disturbing readout of the coupled variable itself, so this back-action is not CDP's no-information-without-disturbance (Thm 10) [A]. The deterministic-channel argument of Q2 applies equally to the apparatus marginal $(s)\mapsto\pi_M\,g(s,m)$.

Tests: (T-a) one calibrated contact model accounts jointly for the interference, marker, late-read and recoil data (the 5-COMMON joint test at $\phi=\pi/2$, half contact, $(1/8,5/8,1/4)$, is the first instance); (T-b) whether native ready states are operationally pure (point-like) or mixed; (T-c) whether record laws at fixed native preparation are non-deterministic only through preparation mixedness, which would place OI's measurement architecture on the HIR side of Q2. None is evaluated here.

## Not established

- Every [A] item, pending independent review (Lemma A restatement; MR under (xiii); Propositions N, P, R; the square effect-polytope vertices; the F4 local-tomography remarks; the deterministic-channel consequence).
- PUR ⇒ CPR within CDP 2010's framework alone.
- MM 4 on OI fragments in finite form.
- No-restriction of native fragments relative to their own dual at the R-SEL layouts; mixing closure under P2.
- (P-a) and (P-d) physically; countability of the site set as a posit; countability of the admitted preparation lists (P-c).
- CPR and Lemma A's polytope conclusion for fragments with restricted convex non-polytopal preparation domains.
- Independence of runs and any limit structure after retirement of total finiteness.
- H-ARCH and its tests.
- The independence of pure conditioning (row 9) from the other rows; the literature on CDP axiom independence was not read.

## Proposals needing separate approval

1. Independent non-author review of the [A] items above (paper-only).
2. Owner decision on the MM 4 conflation: the R-SEL D2 row (frozen at its execution; correction by a mutable record or a native round) and the `papers/Main.md` §3.2 "continuous-transitivity" sentence, which matches Hardy only: MM's transitivity is not continuous and CDP has no transitivity axiom (a propagation edit under §A.25).
3. A bounded finite computation comparing native effect cones with the duals of their state quotients at the R-SEL layouts (decides Q5's gap); needs its own authorization.
4. Candidate premises, stated for §A.29 judgment and not recommended: (i) operationally pure ready states for apparatus; (ii) a continuous local value set in place of (xiii)'s finite group, which would be a Layer-0 revision requiring preregistered controls and an independent prediction.
