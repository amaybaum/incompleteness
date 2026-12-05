# C-MENU: physically realizable effect, joint-measurement and transformation families (plan)

**Authorization.** Planning and one independent plan review only, under the owner decision recorded at #914 comment 7434606745 (owner `amaybaum`, 2026-12-05): "C-MENU: Investigate physically realizable measurement effects and transformation families, informed by the existing measurement and purification findings. … This authorization covers planning and independent plan reviews only. Scientific execution requires separate approval. … Introduce no new foundational premises." No computation is run and no premise is adopted. All gates, holds, deferrals and posit-ledger entries are unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Drafting snapshot.** `main` at `35580d262a98be35df0b6903ae444d07a1688c40`. Records off `main` are cited by branch and commit and listed in §9.

**Goal link (§A.47).** #914, C-MENU: the condition ranked first by the observational-quotient audit (`contextuality-and-observational-quotient-914-20261204/02-OBSERVATIONAL-QUOTIENT-RESULT.md`, list item 1; #914 comment 7422339013): "a derivation, from the dynamics and the observer's coupling, of the procedures the embedded observer can implement, including adaptive, randomized and stopped policies and their record processing". Adaptive policies are covered only as class A on a region containing the controller cells (§3, item 2). Randomized policies are covered through native mixing (item 4). Stopped policies, with a record-dependent readout tick, are excluded from this plan, and the result will list them as not addressed. The plan decides whether the effect and joint-measurement families that Main's linear update makes available to an embedded observer can leave the classical regime, and if so through which native mechanism. It does not decide which outcome is expected.

## 1. Question and bearing on OI's target

**Question.** Which complete families of effects, joint measurements and transformations can an embedded observer realize through the substratum dynamics, as opposed to those merely consistent with the restrictions F1–F4? What separates the classical (R-C), quantum-compatible nonclassical (R-N) and beyond-quantum (R-B) regimes for realizable families?

**Bearing (§A.29).** OI's research target asks whether quantum mechanics is the effective description an embedded observer obtains through finite measurements. Every represented row of the observational-quotient audit lists C-MENU as its missing condition. Restriction of access alone is already known to overshoot: a classical carrier read through a restricted effect set gives R-B fragments (the gbit; R-SEL C1). So a menu that is merely *allowed* settles nothing. The question that bears on the target is which menus the dynamics *realizes*, and whether realizability moves fragments toward R-N, back to R-C, or leaves R-B placements standing.

## 2. What existing results settle (§A.19)

Paths are relative to `verification/programmes/oi-qm/reconstruction/` unless they start with `papers/`. `R-SEL/` is `regime-selection-914-20261205/` on branch `research/regime-selection-914-20261205` (PR #1757, head `251c85b0`). `CM/` is `c-menu-and-native-mechanism-914-20261204/` on branch `research/c-menu-and-native-mechanism-914-20261204` (PR #1755, head `789e684a`). `PUR/` is `purification-914-20261205/` on the PR #1758 branch (head `3e089db6`).

| Item | Content used here | Location | Standing |
|---|---|---|---|
| Proposition R | for $2^{|X_E|}>(k+1)|C_O|2^{|C_O|}$, native effects under F1, F3, P1 are a proper subset of $\mathrm{Fun}(X_E)\cap[0,1]$; the restriction is relative to $\mathrm{Fun}(X)$, not to the fragment's own dual (the square's $Z/X$ menu satisfies no-restriction as a GPT) | `PUR/RESULT.md` Q5 | paper, pending review |
| Lemma C | point masses, 0/1 record effects: simplex-embeddable iff $V$ is a unital subalgebra of $\mathrm{Fun}(J)$; one direction per paragraph | `R-SEL/01-R-SEL-RESULT.md` | independent result review on #1757 |
| Lemma D | a square $e_a+e_d-e_b-e_c\in V^\perp$ gives POM score 1, hence R-B, under point masses | same | as Lemma C |
| R-SEL D1 | F1–F4 and P1 class A, P2 forced; class-B envelope, $h_0$, X1 chosen; T1 task-relative | same | as Lemma C |
| C1 placements | arm N (rounded rule), $n=7$, $\Sigma=4$, point masses: R-B, not counted (supplied preparations); under P2 unclassified | same; `CM/02-NATIVE-MECHANISM-RESULT.md` | exact computation |
| Lemma W | linear update over $\mathbb F_2$: every class-A record is $r_t=A_ts+B_ty$, a post-processing of the master record $m=(B_ty)_t$; $m$ itself is not shown available, and the $\mathcal M_0$ square shows availability of $m$ cannot be inferred | `CM/01-C-MENU-RESULT.md` | paper, pending review |
| $\mathcal M_0$, $\mathcal M_1$ controls | $Z/X$ square: T3 fails (Farkas certificate in $\mathbb Q$); adding the shear read $z\oplus x$: T3 holds | same | exact computation |
| Lemma Q | arm L with adaptive writes: every record is a function of the undisturbed read sequence $\lambda_t$, itself a record; POM $\le3/4$ | `contextuality-and-observational-quotient-914-20261204/01-NATIVE-CONTEXTUALITY-RESULT.md` | paper, pending review |
| $t_R\le1$ and arm L subalgebra facts | $V=\mathrm{Fun}(J)$ at every computed layout with $t_R\le1$ and at arm L $n=6$–$10$ | `CM/02-NATIVE-MECHANISM-RESULT.md` (K3, K4) | exact computation |
| Owner clarifications | quoted: "only physically realized mixing counts as a native operational capability"; "no writes after tick 0 is a protocol restriction, not a fundamental observer limitation". The second keeps writes from being ruled out as fundamental; it does not make them native. R-SEL D1 states "Main defines no write capability" | #914 comment 7422764296; `R-SEL/01-R-SEL-RESULT.md` D1 | owner record; reviewed result |
| Lemma G | a classical control is generalized-noncontextual for its own equivalences if (i) it contains every point preparation and a complete readout, or (ii) its preparation distributions span $\mathbb R^\Lambda$ **and** its readout response functions span the dual (two-sided spanning) | `measurement-record-formation/amendments/MR-star.md`, §M.6 | paper, reviewed in that unit |
| S-L7 | the symplectic bracket is time-independent; reads of the current slice at a single time are isotropic (an epistemic restriction in Spekkens' sense); reading both slices, or retaining the earlier of two consecutive reads, is not; which slices the access reads is not fixed by the sources | same file, S-L7 | paper, reviewed in that unit |
| Completion conditions | on a finite carrier with complex kinematics given, available families equal the Kraus instruments iff conditions (i)–(v); the stated interventions do not supply (iv) (`substratumGen_not_control`) | `papers/Main.md` §3.4 Remark (operational-extension boundary) | kernel |
| Orbit availability | sharp seed, boundary transitivity, body preservation and V4′ give every sharp effect; with the unit and `MixingClosed`, every affine effect; without mixing closure, not | `round-og-1-orbit-generation/result.md`, `round-eff-1-effect-space/result.md` | kernel, hypotheses unsourced |
| Native step symplectic | for symmetric coupling $A$, $(u_{\rm prev},u)\mapsto(u,Au-u_{\rm prev})$ preserves $J=\begin{pmatrix}0&I\\-I&0\end{pmatrix}$ | `measurement-record-formation/preregistration.md`, AW-MR5 | paper |
| Epistemically restricted toy field | Spekkens-type toy bits with symplectic dynamics are generalized-noncontextual (Catani et al. 2023), used as countercontrol CC4 | `measurement-record-formation/amendments/MR-star.md` | literature, cited in corpus |
| F4 and joint effects | pre-contact persistent wing records give locally tomographic joint effects; post-contact joint procedures can add effects outside the span of products | `PUR/RESULT.md` Q5 | paper, pending review |

**Not found.** Lemma G (ii) gives noncontextuality from two-sided spanning, and S-L7 gives isotropy of current-slice reads. A search of `verification/` and `papers/` at the snapshot found no one-sided criterion: none that compares the characters realizable preparations resolve with the characters realizable effects read, on the effect quotient $J$. That one-sided, quotient-level condition is the new element of (S) below.

## 3. The materially new element: a realizability criterion

**Definition NR (native realizability).** Fix the substratum of the posit ledger at `main` with the linear second-order update ((xiii) with $F$ linear; A5), an observer region $O$ and a finite horizon. A procedure is *natively realizable* if it is a finite schedule built only from:

1. ticks of the native update, with $O$'s configuration at tick 0 as the setting (class A);
2. internal feed-forward only as class A on an enlarged region $O'\supseteq O$ that contains the controller and memory cells, within the capacity of (xv) (class A\*). A "write" is then the update acting on $O'$, so $\mathrm{A}^*(O)\subseteq\mathrm{A}(O')$ by construction, and no write capability beyond Main's is assumed. Under the linear rule, $O$'s records in A\* stay affine in the initial configuration of the ball of $O'$. Adaptive records with nonlinear write policies, such as Lemma Q's policy trees, are not coset indicators in general. They belong to the class-B envelope, which R-SEL D1 classes *chosen*, and are outside NR;
3. coarse-graining of a record $O$ retains;
4. mixing only through a selector that is itself a native record and is screened from every continuation.

A *realizable preparation* is selection on a realizable record under the law of (iv) (P2). Realizable effects, preparations and the transformations they induce form the realizable menu. "Allowed" means consistent with F1–F4 alone, the class Proposition R counts.

**Algebraic form on the linear rule (planning sketch, unverified).** Let $G$ be the finite abelian value group and $\widehat X$ the characters of the ball configuration $X$. For a class-A record $r_t=A_ts+B_ty$, the record indicators span the characters $\chi_w$ with $w$ in the annihilator subgroup $W_t=(\ker B_t)^\perp$. Write $U_E=\bigcup_tW_t$ for the readable characters. Realizable preparations condition on characters whose support on $J$ is the set $K$ defined below. Under a uniform law on $X$, a law obtained by selecting on one record is uniform on a coset of $\ker B_t$. Its Fourier support is $W_t$. The candidate criterion compares the two capabilities:

- **(S) Capability symmetry (one-sided).** Restrict to the quotient $J=X/\bigcap_t\ker B_t$. Let $K$ be the set of characters in the support of the realizable preparations pushed to $J$. (S) requires $K\subseteq\mathrm{span}\{\chi_w:w\in U_E\}$. (S) makes the map from operational states to laws on $J$ injective and linear. That is the state side only. The effect side must be handled separately: effects distinct on $J$ that agree on every realizable preparation are one operational effect, and the embedding needs a linear, positive and unital choice of response function on each such class. A candidate repair, to be checked at N2: if $K$ is a subgroup, take the ontic space $J/K^\perp$ and map each effect class by the conditional expectation onto $K$-measurable functions. That map is linear, positive and unital, and depends only on the class. If $K$ is not a subgroup, the effect quotient is the open step, and (S) is then only the state-side injectivity condition. Under this candidate, (S) together with "$K$ a subgroup" is sufficient for simplex embeddability.
- **(G) Subgroup test.** Under point-mass preparations, $K$ is the whole character group $\langle U_E\rangle$ of $J$, the effect quotient is trivial, and (S) reduces to "$U_E$ is a subgroup". This would be Lemma C restated in characters. It reproduces $\mathcal M_0$ ($U_E=\{0,e_z,e_x\}$, not a subgroup, not embeddable) and $\mathcal M_1$ ($e_z+e_x$ added, a subgroup, embeddable).

If (S) holds, a nonclassical regime on the linear rule requires preparations that resolve characters the observer cannot read. R-SEL's R-B placements use supplied point masses, which have this property by construction. The criterion asks whether any *native* mechanism produces the asymmetry: the screening that mixing requires, the cone deadline T1, or capacity overwrite under (xv). This is the element no existing record supplies. Proposition R counts allowed effects. Lemma C characterizes embeddability for point masses only. Lemmas W and Q describe class-A and arm-L records without comparing preparation and measurement capability. Lemma G (ii) needs spanning on both sides, whereas (S) is one-sided and stated on $J$. S-L7 decides isotropy for a declared access, not the comparison of capabilities.

## 4. Productivity test (fixed in advance; §A.31)

The investigation is a **gem** iff it yields a fact strictly stronger than restating Lemma C, Proposition R, Lemma W, Lemma Q, Lemma G or S-L7, **and** that fact either constrains which regimes Main's linear rule can reach for realizable menus, or exposes a hidden assumption in an existing placement (for example, that an R-B placement depends on preparation capability exceeding measurement capability). The fact must be a proved direction, an exact counterexample, or a named first native mechanism of asymmetry. Otherwise it is a **non-gem**: record-only, no propagation. Output classes: NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE.

## 5. Sub-questions (depth-first branch nodes)

Each node's decision rule is fixed now. Each node is closed by the check named. A result favourable to the framework's quantum target receives the strictest pressure-test at that node.

**N1. Character form of class-A record effects (exact algebra, paper).** Restate Lemma W's proof: $r_t=P_OF^t(E_Os+E_{\bar O}y)=A_ts+B_ty$, by linearity of the update. Then prove that on the linear rule over finite abelian $G$, the span of class-A record indicators equals $\mathrm{span}\{\chi_w: w\in U_E\}$, with $W_t=(\ker B_t)^\perp$. The same holds for A\* read as class A on $O'$, with $B_t$ taken on the ball of $O'$. Adaptive records under nonlinear policies are not coset indicators in general (compare Lemma Q) and are not covered. Prove (G) one direction at a time (§A.34).
*Decision rule.* Both directions proved: go to N2. One direction proved: state that direction only and continue on it. A counterexample within the hypotheses: record it, and close the route here (non-gem unless the counterexample exposes an assumption of Lemma C or W).
*Check.* Written proof; the $\mathcal M_0$ and $\mathcal M_1$ certificates and the CM/02 subalgebra facts as postdictions, which the criterion must reproduce without adjustment. The criterion is not applied to arm N, whose rule is nonlinear.

**N2. Capability symmetry (S) (exact algebra, paper; decisive node).** Prove sufficiency of (S) for simplex embeddability, for single-record selection and for selection on joint records. The proof must handle the effect quotient explicitly: effects distinct on $J$ that agree on every realizable preparation. Check first the candidate of §3 ($K$ a subgroup; ontic space $J/K^\perp$; conditional expectation on effect classes). Where $K$ is not a subgroup, either supply another linear, positive and unital map on effect classes, or state (S) as state-side injectivity only. Then examine necessity.
*Decision rule.* Sufficiency proved, with the effect quotient handled: record it, together with the exact hypotheses it needs (for example, $K$ a subgroup). Then test necessity on the smallest case the proof leaves open. A proof of necessity makes (S) a characterization. An exact counterexample (a non-embeddable fragment satisfying (S), or an embeddable one violating it with no other explanation) is recorded with its carrier; (S) then stands in the proved direction only. Sufficiency refuted: the route closes and N3–N4 are not run.
*Check.* Written proof. The controls of §7. A uniform (iv) law is an explicit hypothesis. Its failure for non-uniform laws is a stated limit, not a repair target.

**N3. Native source of asymmetry (paper; physical realizability).** Under NR on the linear rule, decide whether any realizable preparation conditions on a character the realizable effects of the same observer cannot read. Examine, in this order: (a) selection and measurement by the same region with internal memory (A\*), where a joint record used to select is also readable, unless capacity overwrites it; (b) the screening of selector records that NR item 4 requires for mixing. Natively it is realized in one of two ways. By region exclusion: the selector record is held in cells outside the region of every later procedure. By the cone: the selector lies outside the dependency ball of every readout before its deadline. For each, decide whether the excluded selector makes $K$ exceed what the effects read; (c) the cone deadline T1, which bounds effects but not earlier selection; (d) the symplectic structure, starting from S-L7: current-slice reads at a single time are isotropic, while reads of both slices, or retention of the earlier of two consecutive reads, are not. Decide which case the realizable reads of NR fall into, and whether isotropic reads place realizable menus in the epistemically restricted class of CC4.
*Decision rule.* For each mechanism: either a proof that it preserves (S), or the first explicit realizable configuration that violates (S), with the substratum layout, horizon and capacity stated. The first violation found ends the node with outcome "native asymmetry exists" and goes to N4. Proofs for (a)–(d) give "realizable linear menus satisfy (S) under these mechanisms". Combined with N2, that would place every such menu in R-C. A mechanism that can be neither proved nor refuted is recorded as the precise remaining gap.
*Check.* Written argument on Main's update. A small exact enumeration (§7) only if the owner authorizes it.

**N4. Joint measurability and transformations within the realizable menu (paper).** (a) Two realizable record families are jointly realizable iff one realizable record refines both, $W_t+W_{t'}\subseteq W$ for some realizable $W$. State this in characters, and derive the capacity cost of the refining record from (xv). (b) The update acts on characters by the transpose of the symplectic step. Decide whether the realizable effect set is closed under the induced action on the horizons considered: the finite form of V4′, orbit availability, which OG-1 and EFF-1 assume. (c) For an asymmetric configuration from N3, if one exists, decide by exact algebra whether $V^\perp$ contains a Lemma D square. A sufficient test, not shown complete: an affine 2-flat $y_{ab}=y_0+av_1+bv_2$ with distinct atoms and $U_E\subseteq v_1^\perp\cup v_2^\perp$. A square found any other way is equally valid. Lemma D gives R-B only when the four corner preparations are realizable under NR.
*Decision rule.* (a) and (b): proof or counterexample, recorded at the node. (c): if there is a square with realizable corner preparations, report R-B. If there is a square without them, report "square in $V^\perp$; R-B not established". If no square is found, report "not R-C, no square found" and state the algebraic reason. No score is computed in any case. An R-N claim requires a separate owner decision (§8).
*Check.* Written proofs; square vectors checked in $\mathbb Z$.

**N5 (stated, not run). Nonlinear rules.** Identify the step of N1–N2 that fails for the arm N rounded rule, which lies outside Main's posit ledger. Plan no computation; C2's completion stays gated by its own owner decision.

## 6. Evidence layers expected

[A] exact algebra on paper for N1, N2, N4(a)–(c), N3 proofs; [E] exhaustive finite computation only for the controls of §7 and only under separate authorization; [P] literature already cited in the corpus (Spekkens; Catani et al. 2023; Selby et al. 2024 for T3); [K] none planned. Every [A] item needs one independent non-author review before use as a premise (§A.46 item 7).

## 7. Controls for any later computation (§A.21)

A later computation, if authorized, uses exact integer or rational arithmetic only, and every control below must be green before any verdict prints. The decision rule is preregistered; the expected numbers are not.

| Control | Kind | Requirement |
|---|---|---|
| C-$\mathcal M_0$ | positive (non-embeddable) | (G) says non-subgroup; T3 Farkas certificate reproduced |
| C-$\mathcal M_1$ | positive (embeddable) | (G) says subgroup; T3 embedding reproduced |
| C-toy | countercontrol | Spekkens toy bit, preparations by selection on its own reads: (S) holds and an embedding exists (CC4) |
| C-Lemma C | reduction | (S) with point masses coincides with Lemma C on every enumerated case |
| C-arm L | postdiction | CM/02 K4 subalgebra values reproduced from $U_E$ alone |
| C-prior | limit | a non-uniform law on $X$ for which (S)'s Fourier step fails is enumerated, and the criterion is reported inapplicable there, not adjusted |
| C-neg | negative (non-point-mass preparations) | four-point carrier, $Z/X$ reads, preparations the product laws with marginal bias $7/8$ (the square scaled by $3/4$). Their Fourier support contains the unread parity character, so (S) fails. Non-embeddability is known independently, because the POM score $7/8$ exceeds $3/4$ (Spekkens et al. 2009), and it is decided by an exact T3 Farkas certificate in $\mathbb Q$. The criterion must not report R-C |
| C-sym | symmetry | precondition: a layout symmetric under a reflection that fixes $O$ (and $O'$). Then the reflection maps $U_E$ and $K$ onto themselves, elementwise |
| C-scope | negative | the criterion is not evaluated on the nonlinear arm N rule |

Budget, if authorized: $G=\mathbb Z_2$, $|X|\le2^{16}$, at most ten minutes locally per case. Larger cases go to CI only under their own authorization.

## 8. Stop rule, size and exclusions

**Stop.** N1 refuted or N2 sufficiency refuted closes the route. Otherwise run N1→N2→N3→N4 depth-first. Stop at the fixed point of §A.31: three consecutive nodes with no NEW finding. With four run nodes, this rule amounts to running nearly all of them; the effective bound is the four nodes and the size limit. One RESULT file of at most about 300 lines. Proposals for any computation or premise go to the owner and are not started.

**Exclusions.**
- Outcome probability values and their selection: BORN-SEL (#1059). Posit (iv) is used as given and is not examined.
- Purity of preparations, purification, reversible-group transitivity and continuity (MM 4, Hardy 5): PUR. N4(b) uses the induced action only to test closure of the effect set.
- The system–apparatus contact, record formation and persistence: H-ARCH. Record functions are taken from Main's update; persistence of a joint record is an explicit hypothesis where N3(a) and N4(a) need it.
- The owner's inactive list: no POM, LP or T3 score is planned for an individual restricted fragment, and no contextuality demonstration. Regimes are decided by the structural criteria above. No finite-precision thresholds, quantum-dot candidates, Bell mechanisms, general premise audits or tool development.
- Finite-precision approximation (#1216's stated question).

## 9. Inputs off `main` (§A.42 item 8)

- `R-SEL/01-R-SEL-RESULT.md` (PR #1757): Lemmas C and D and D1 are **support off `main`**. A result that uses them restates their proofs, or waits until #1757 lands.
- `CM/01-C-MENU-RESULT.md` (PR #1755): Lemma W is **support off `main` for N1**. N1 restates its short proof, so the result does not rest on the branch. The $\mathcal M_0$/$\mathcal M_1$ certificates come from a run that halted with no verdict, because its positive control's expectation was wrong. The certificates themselves are exact (checked in $\mathbb Q$) and remain usable as controls. They are **support off `main`** for C-$\mathcal M_0$ and C-$\mathcal M_1$ until #1755 lands, or until they are recomputed under an authorized run.
- `CM/02-NATIVE-MECHANISM-RESULT.md` (PR #1755): the subalgebra values are **support off `main`** for C-arm L; landing #1755 or recomputing them closes the gap.
- `PUR/RESULT.md` (PR #1758): Proposition R and the F4 remarks are **support off `main`**.
- #914 comments 7422339013, 7422764296 and 7434606745: **provenance** for scope and owner clarifications, quoted where relied on.

**Execution needs a separate owner approval.**
