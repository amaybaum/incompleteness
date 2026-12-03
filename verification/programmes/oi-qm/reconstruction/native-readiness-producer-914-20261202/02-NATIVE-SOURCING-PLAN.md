# Native sourcing of the seed and the quiet region: plan

**Standing.** Paper-first research plan under #914, following the accepted result of this round ([RESULT.md](RESULT.md); reviews in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)). It executes nothing, adopts no premise and changes no manuscript, Lean module or registry. Execution needs one independent non-author acceptance of this exact file and then a separate owner approval. §6 recommends that two owner decisions come first: Q2 (the level downstream claims need) and Q6 (a sourcing-criteria audit). Physical measurement sourcing is **NOT PASSED** and is not tested here.

**Authority and guidance.**
- Owner `amaybaum`, #914 comment 7367335921, 2026-12-03T04:09Z: "Prepare a bounded plan for native production of the seed and quiet region. Allow independently motivated alternative constructions. Execution of the new investigation requires independent plan acceptance and my separate approval." The same comment: "Nonequilibrium structures: Consider dynamically maintained nonequilibrium structures as candidate mechanisms for native preparation and record stability. Planning only; no hypothesis is adopted." and "Native preparation and record stability have the highest scientific priority."
- Owner guidance (`amaybaum`, given in the coordinating session on 2026-12-03 before 04:24Z), recorded with verbatim excerpts at #914 comment 7367614223 (2026-12-03T04:24:48Z). The points used, paraphrased:
  - native sourcing should not automatically become a prerequisite for downstream work;
  - the sourcing criteria may be unnecessarily strong.

  The comment attributes the independence-and-robustness criterion (IR, §1.2) to the designated writer of this round, not to the owner.

Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`; repository links are pinned to `D`. This revision is drafted on the branch head `17b39d13`. Notation follows [PLAN.md](PLAN.md) §§3–4: \(n=2^k\), \(\tau_P=2^k-2\), \(C_j=T_j^nB\), \(X^{(r)}\) the graph-distance-\(r\) neighbourhood, \(R_j(k)=C_j^{(\tau_P)}\) read at tick \(n+\tau_P\). The update \(M\) is symmetric as a block matrix over the group ring, since \(S^{\mathsf T}=S\).

***

## 0. Goal link (§A.47)

Item served: OI–QM reconstruction (#914); native ready-state preparation (#1147, O-RDY); native preparation source (#866). The owner ranks native preparation and record stability highest. For link L6 of the accepted chain, the investigation decides which of the following holds for the seed and the quiet region, or for a configuration that meets the accepted criteria in their place, and at which of the claim levels of §1.1:

- they are formed from independently specified native precursors;
- they arise with a stated probability under a specified law;
- native production is obstructed for a stated class;
- the need moves to a smaller supplied input;
- the question stays undecided.

It also asks which downstream claims need sourcing at all (§5.5, Q2). The Goal link names no expected outcome. §7 discloses which verdicts already follow on paper from the definitions and the dynamics.

***

## 1. Question and claim levels

### 1.1 Four claims of increasing strength

| Level | Claim | What it requires |
| --- | --- | --- |
| (i) Realizability | The configuration and its evolution are permitted by the substratum. | A state of the substratum, and the dynamics from it performing the preparation. |
| (ii) Formation | The configuration arises from other native configurations. | A precursor class specified independently of the target (IR-1), and the dynamics from it. This is a conditional statement about the dynamics; it carries no probability. |
| (iii) Typicality | It arises with a stated probability under a specified law. | A law fixed in advance, and an exact or bounded probability. |
| (iv) Necessity | It, or a functional equivalent, must arise. | A proof that every history in a stated class produces it. |

In a finite bijective substratum every configuration is a permitted state, so realizability of a state alone carries almost no content. The content of #1735 is dynamical. From the supplied state (a seed with zero complete state on \(Z_k\)) the update performs the preparation, meeting G, S, R, P and Rd. That result is at level (i). L6 asks about levels (ii) or (iii), not about existence.

Conditional formation (ii) and probability selection (iii) are kept separate throughout. The writer notes that reversibility does not obstruct formation from specified precursors, or under a nonstationary initial law; #1735 is itself formation from a specified precursor. Lemma N (§3.1) bears only on (iii) under an invariant law.

### 1.2 The risk sourcing guards against: the independence-and-robustness criterion (IR)

A supplied configuration can encode the answer. This is the same rule as "representing quantum statistics is not deriving them". A level-(i) or level-(ii) result is informative only if it meets **IR**:

- **IR-1 (independent class).** The precursor class is fixed before any output, by a description that does not refer to the readiness criteria. Examples: all complete states on a box of stated size; the zero state on a stated region.
- **IR-2 (robustness reported).** The result reports the fraction of the class that performs the preparation.
- **IR-3 (encoding measured).** The result reports the dynamical gain \(g\) of §1.3.

### 1.3 Events, supply and gain (one definition each)

- **Readiness event at scale \(k\).** \(E_k\) is the event that the seed on \(B\) at tick 0 is nonzero, and the complete state on \(\bigcup_jR_j(k)\) at tick \(n+\tau_P\) equals the translate of the isolated evolution, to tick \(\tau_P\), of that seed. The union is over the scored copies, two or three, stated with each result. The seed is otherwise unconstrained. The environment may compensate a seed outside \(K\), and \(E_k\) counts such histories, because they meet the accepted criteria as the round defines them. \(E_k^K\) adds the constraint that the seed lies in the accepted subspace \(K\); it is reported beside \(E_k\).
- **Supply.** \(s(E)=-\log_2\nu(E)\) under the stated law \(\nu\). Under the counting measure, for a linear event, \(s\) is the GF(2) rank of the joint (seed, environment) constraint, plus a seed-class correction for "nonzero" of \(-\log_2(1-2^{-16})\approx2\times10^{-5}\) bits.
- **Gain.** For generations \(k-1\) and \(k\): \(g=s(E_{k-1})+s(E_k)-s(E_{k-1}\cap E_k)\). This is the single formula used for two generations; for one generation, \(g=s_{\rm dir}-s\), the direct per-region supply less the joint supply. Under the counting measure it is the number of bits by which one joint supply undercuts two separate per-generation supplies.
- **Cross-time mutual information.** \(I_k=I(Y_{k-1};Y_k)\), where \(Y_k=(M^{n+\tau_P}x)|_{\cup R_j(k)}\) are complete-state readings and \(x\) is uniform. For linear readings, \(I_k=\operatorname{rank}Y_{k-1}+\operatorname{rank}Y_k-\operatorname{rank}(Y_{k-1},Y_k)\).
- **Bound (from T2 applied to complete-state readings).** \(\operatorname{rank}Y_k=2\lvert\cup R_j(k)\rvert\). Modifying the 16 seed columns changes each rank by at most 16. Hence \(g\le I_k+16\), and \(g>16\) requires \(I_k>0\).

### 1.4 The question

Can the substratum's own dynamics produce, from generic or typical initial conditions or from independently specified native precursors, (a) a seed whose copies meet the accepted criteria and (b) the environment condition around it? If so: at what probability, at what cost in supplied bits and blank sites, and at which claim level? If not: what obstructs it, for which class and which law?

### 1.5 Standing constraints

- **O (observers are ordinary subsystems).** No candidate may use an observer-specific capability or dynamics. Locating, heralding or selecting an occurrence is a native read under the same update, belongs to L7, and is never assumed. A herald \(I\) that implies \(E\) is at least as rare as \(E\), so it gives no gain in rate. The bound (N-a) applies to \(E\cap I\), and a herald changes only the read cost.
- **N (no new premises).** A candidate needing a premise outside Main's posit ledger, or outside the round's explicit local hypotheses, is listed as an open hypothesis and is not executed (§A.50 items 2 and 6).
- **L (linearity).** Where the linear update is used, linearity stays an explicit local hypothesis, stated in every conclusion.

***

## 2. Corpus and literature survey (§A.19)

### 2.1 What was looked for

At drafting, `papers/`, `book/`, `verification/` and the Lean trees were searched at commit `d30f0fe5`, which is `D` plus this round's commits. The search terms were:

- "quiet region", "quiet vacuum", "low entropy";
- "nonequilibrium", "dissipative", "gradient", "boundary-driven";
- "past hypothesis", "H-PH";
- "Poincaré", "recurrence time", "entropy rate", "typical";
- "self-imaging", "mod 2"/GF(2), "fork rule", "initial law".

Files matching: quiet region 8, nonequilibrium 52, dissipative 26, boundary-driven 0, H-PH 39 (reconstruction records and draft-thread citations), entropy rate 15, self-imaging 4 (this round only). Execution step 1 repeats the search at the execution head.

### 2.2 What was found and is reused

| Source at `D` | Content | Use here |
| --- | --- | --- |
| [Main Lemma 3 and remarks](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L56-L60) | The counting measure is the default canonical measure on a finite representative. A realization may carry its own prior as part of the realization datum. | Unconditioned counting is A's law. Structured priors are supplied. |
| [Main posit ledger, item (iv)](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L740) | "the maximal-entropy invariant measure compatible with the observer's records", on a finite representative. | A is scoped to unconditioned counting. Laws conditioned on records, or on an observer's existence, form a complement class left open (§3.2 A). |
| [`ensemble_underdetermined`](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/lean-mathlib/OIBridge/StochasticInterface.lean#L117) | Under a linear rule the zero configuration is fixed; invariance does not select the law. | The point mass on the vacuum, and orbit-uniform laws, are invariant alternatives to counting (see the PC-1 row). |
| [PC-1 fork rule, §4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/physical-coupling-pc1/preregistration.md#L176-L225) | A law is fixed by a selection branch (an independently motivated principle with a necessity assessment) or an invariance branch: the verdict must hold for *every* invariant law consistent with the preparation records in an admissible class \(\mathcal A\), with at least two inequivalent members, exclusions needing a stated physical reason. | A's verdict is a selection-branch result under (iv), unconditioned. Under the invariance branch it would not hold, since orbit-uniform invariant laws make readiness frequent (§3.1(c)). IR is a different criterion and is not derived from PC-1. |
| [MR★, quiet-region item](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L1353-L1366) and [its scope correction](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L1530-L1533) | In the sources read there, no principle supplies a quiet region. The route "(i) a sourced ready supply" there means a selection principle for \(\mu\) with its necessity assessment, or an admissible class whose members supply a prepared quiet region. | That route maps to PC-1's two branches, not to claim level (i). It is re-tested corpus-wide here, not inherited. |
| [Main §4.6](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L756-L776); [ARROW-1, row A9](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/manuscript/arrow-1-20261105/RECOVERY.md#L47) | Observer selection, conditional on (EM); time-symmetric; supplies no low-entropy boundary. The exact Koopman operator of a finite permutation has no dissipative gap. | Not a source. Any dissipative-like behaviour belongs to a compression. |
| [REC-1, Prop. 3.8](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/foundations/rec1-recurrence-normalized-20261116/REC-1.md#L382-L400) | Rigid recurrence forces zero visible entropy rate; on a finite carrier the visible process is periodic. | Context for T1. |
| [SM §4.2, cycle remark](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L296) | The exact linear rule conserves further quadratic invariants and is not ergodic on its shells (scope \(p\nmid L\)). | Context only; \(q=2\), \(L=2^m\) is outside its scope, and T1 replaces it there. |
| [Complexity §5.6](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Complexity.md#L292) | Finite bijections neither copy nor grow; copying consumes blank states. | Blank-site ledger. |
| [OA-1 status](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oa-1-20261112/STATUS.md#L48-L56) | Under one affine update a stored setting acts on a carrier only by translation. | Context for C-1. |
| [UNIV-2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L41-L60) | In rule Q, all 2 720 quiescent junction gadgets radiate when a signal arrives. | Context for C-4. |
| [Organized preparation, Lane 4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/organized-preparation-914-20261202/4-PHYSICAL-PREMISES-RESULT.md) | Replenishment across a pressure difference in a classical fixture, with a supplied head and stock. | Example of a driven mechanism with a supplied drive (C-3). |
| [This round's result](RESULT.md) | \(K\), the 20 and 132 seeds, \(\lvert Z_k\rvert\), (D1), C1–C7, the reviewed all-k derivation. | Reused as is. |

No web access is used. Measure invariance under a bijection, and the Loschmidt and Boltzmann point about reversible measure-preserving dynamics, are textbook background, re-derived in §3.1 for the finite case.

### 2.3 Open threads and off-`main` items (context only, §A.46 item 7)

- RECFORM-1/2 (draft PRs #1662, #1673) carry H-PH, an unadopted initial-law candidate (B).
- #1461 (draft PRs #1523, #1549) covers local periodic structures in Q (C-4).
- COMP-2, STRING-2 and ENERGY-INV are off `main` and not used.
- #1147 Q8/Q9 is an owner answer, `amaybaum`, #1147 comment 6894144708. As [PLAN.md](PLAN.md) §1.1 records it: a ready marginal moved into place by a producer without an executed herald is classed *relocation*, not native; a use read conditionally on a herald without gating by the update is *representable only*. The comment is dated 2026-11-15T12:13:48Z.

### 2.4 Torus facts (paper; the reviewer of the first draft confirmed both)

- **T1.** On \((\mathbb Z/2^m)^3\) at \(q=2\), \(M^{2^m}=I\). On \((\mathbb Z/6)^3\) the period is 12.
- **T2.** For a bijective linear \(F\), \(x\mapsto(F^tx)|_R\) is onto \(\mathbb F_2^{2|R|}\), so the complete state on \(R\) is uniform under counting for every bijection \(F\).

***

## 3. Paper note (the core of the plan)

### 3.1 Lemma N, with its scope

Let \(F\) be a bijection of a finite set \(X\) and \(\nu\) an \(F\)-invariant law. For every event \(E\) and tick \(t\), \(\nu(F^{-t}E)=\nu(E)\).

- **(N-a)** The probability that place-indexed events \(E_p\) occur somewhere in a window of places \(P\) and ticks \(T\) is at most \(T\sum_{p\in P}\nu(E_p)\). Only with spatial translation invariance of \(\nu\) and \(F\), as for counting on a torus, does this equal \(\lvert P\rvert T\,\nu(E)\).
- **(N-b)** For a supplied event \(I\) with \(\nu(I)>0\), \(\nu(F^{-t}E\mid I)\le\nu(E)/\nu(I)\).
- **Scope (b).** "No mechanism raises the probability above the static value" holds for single-time events with a fixed target. The readiness events \(E_k\) compare tick 0 with tick \(n+\tau_P\), so \(\nu(E_k)\) depends on \(F\) through cross-time correlation. By T2 that dependence is at most 16 bits for one generation, the seed's columns. For several generations it is unbounded: the translation calibration of §4 has \(g=2\lvert R\rvert\). Typicality therefore does not discriminate mechanisms for single-time events, and may for multi-generation ones.
- **Scope (c).** For a non-invariant law \(\mu\) on a finite \(X\), the Cesàro average \(\bar\mu\) is invariant and supported on the orbits through \(\operatorname{supp}\mu\), each orbit uniformly weighted by \(\mu\)'s mass on it. A non-invariant law raises time-averaged readiness only through this orbit structure. Example: on \((\mathbb Z/L)^3\), \(L=2^m\), the orbit of a ready state has at most \(L\) states (T1). The uniform law on it gives readiness frequency at least \(1/L\).
- **Scope (d).** A herald or observer-accessible event \(I\subseteq E\) has \(\nu(I)\le\nu(E)\). It changes only the read cost (L7), not the rate.

### 3.2 Candidates (closed list) and their paper status

Each candidate is introduced by the physical property it would supply, then challenged (§A.29, "Introduce, then challenge").

**A. Spontaneous occurrence under unconditioned counting.**
- *Property.* Equilibrium fluctuations yield a ready configuration.
- *Native and supplied.* Native: the update and unconditioned counting on \((\mathbb Z/L_k)^3\), \(L_k=2^{k+4}\), which exceeds the configuration diameter \(2^{k+3}+5\). Supplied: nothing. Locating an occurrence is L7.
- *Posits.* (iv), restricted to unconditioned counting; (xiii); linearity. None added.
- *Corollary A.* By T2, \(s(E_k)\in[2\lvert\cup R_j(k)\rvert-16,\;2\lvert\cup R_j(k)\rvert]\) for every \(k\); the lower bound holds for every bijective update, the upper end for linear updates. The region size \(\lvert\cup R_j(k)\rvert\) grows as \(2^{3k}\), from P's window, while \(\log_2W_k=4k+16\). So \(s-\log_2W_k\to\infty\): DIV holds.
- *Scope of Corollary A.* It follows from counting, bijectivity and P's window alone and says nothing specific to OI's update. It is a selection-branch statement under unconditioned (iv). Laws conditioned on records or on observer existence, where observers are ordinary subsystems, and orbit-uniform invariant laws, are complement classes left open.
- *Independent prediction (stated as a value).* For the G-full window, the joint map from the complete state on \(B^{(1)}\) at tick 0 and on \(C_j^{(1)}\) at tick \(n\) has full rank 128: zero mutual information, so self-imaging is invisible in typical states. It is computed in K-GEN at \(k=2,3\).
- *Level.* Negative for (iii) under unconditioned counting.

**B. Structured native initial law.** The survey finds no non-invariant native law on `main`. The point mass on the vacuum and orbit-uniform laws are selections, hence supplied. **Open hypothesis H-B (initial-law selection, such as H-PH).** Not executed. Independent prediction: none stated, which counts against it under the Layer-0 rule. Level: (ii) or (iii), after an owner-adopted premise.

**C. Dynamically maintained structures.**

| Id | Property | Paper statement and scope | Predicate decided, and label |
| --- | --- | --- | --- |
| C-1 | Protection: a fixed background structure \(w\) that reduces the environment constraint around a copy. | Under linearity the admissible environments are a coset of \(\ker L'\) or empty, so their fraction is \(0\) or \(2^{-\operatorname{rank}L'}\). A fixed background's *content* does not change that fraction. Only *which* coordinates a structure fixes does, at the bit cost of fixing them. Nonlinear protection, and protection by fixed coordinates paid for in bits, are not excluded. This overlaps any record-stability plan of the same stage; reconciliation is for the owner. | \(P_{C1}\): the coset statement holds (paper, reviewed). OBSTRUCTED for the class "protection by background content under a linear update" if \(P_{C1}\) passes review; otherwise INCONCLUSIVE. |
| C-2 | Emission: a localized oscillator or glider that releases seeds. | If \(M^pz=T^az\) with finite support, then (D1) at large dyadic \(n\) puts six disjoint nonzero copies near \(\pm n\hat e_i\). The terms \(M^{\pm n}z\) lie near \(\pm(n/p)a\) within radius \(p+\operatorname{diam}z\) and cover at most two copies. So no nonzero finite-support state is exactly periodic or translating on \(\mathbb Z^3\). Emitters with non-periodic cores, and dyadic emission, are not excluded. An emitter would itself be a supplied structure, relocating L6. | \(P_{C2}\): the proof passes review and K3 is green. OBSTRUCTED for the class "exactly periodic or translating finite-support emitters" if so; otherwise INCONCLUSIVE. |
| C-3 | Drives, gradients, reservoirs. | They need boundary data or an initial macrostate outside the closed torus dynamics. | **Open hypotheses H-C3a (open-boundary drive), H-C3b (initial gradient law).** Not executed; no label. |
| C-4 | Maintained structures in Q. The frozen phase, states whose centred neighbour sums lie in \(\{-1,0,1\}\) in both slices, is invariant and period 4 (paper). Breathers are also in this class. | Q does not run the copy mechanism (round control C3). | Executed only if routed here (Q1). Its output is a record-stability finding, reported with predicate values (§4, K8). It carries no L6 label, so no L6 verdict is forced by it. |

**D. Minimal configuration that keeps the accepted criteria.** Variants fixed now: the environment satisfies a linear condition instead of being zero on \(Z_k\); two copies instead of three; one joint supply for generations \((k-1,k)\). For one generation, T2 gives \(g\le16\) with no computation (§1.3). Supply below per-generation supply therefore needs \(I_k>0\).

- *Proposition attempted (all \(k\ge2\)): \(I_k=0\).* By the symmetry of \(M\), a linear relation between \(Y_{k-1}\) and \(Y_k\) exists iff some nonzero \(b\) supported on \(\cup R_j(k)\) has \(M^{\Delta}b\) supported on \(\cup R_j(k-1)\), where \(\Delta=2^k\).
- *Candidate route.* Use (D1) for \(M^{\Delta}\) and an extreme-point argument in each axis direction. The image of a nonzero \(b\) should reach \(\Delta-1\) beyond \(b\)'s extent, while \(\cup R_j(k-1)\) has axis width \(3\cdot2^{k-1}-2\) for three copies (\(2^{k+1}-2\) for six), against \(2\Delta-1=2^{k+1}-1\).
- *Missing lemma.* For every nonzero \(b\) supported on \(\cup R_j(k)\), the axis extent of \(\operatorname{supp}M^{\Delta}b\) exceeds that of \(b\) by at least \(\Delta-1\) on each side. The unproved case is a \(b\) whose \(u\)-slice vanishes on its extreme face, so that the copy term can cancel against the \(v\)-part of \(M^{-\Delta}b\) in that slice; this is the mechanism that defines \(K_{\rm site}\). For six copies the width comparison leaves a margin of exactly 1, so the route needs the full \(\Delta-1\) on both sides.
- *Status.* Until a proof of the lemma is written and independently reviewed, D's label is INCONCLUSIVE.
- *Level.* (i) under IR, with \(s\) reported.

### 3.3 Disclosed drafting-time computations

The reviewer of the first draft computed, in exact GF(2) arithmetic, the full mutual information for two and three copies and the environment-only ranks for three copies; the two-copy environment-only and joint entries are the writer's. The writer re-derived all values with separate code (column-wise forward simulation; scratch only, not committed). They are disclosed because they decide D at the tested scales.

| Pair | Copies | \(\operatorname{rank}Y_{k-1}\) | \(\operatorname{rank}Y_k\) | joint | \(I_k\) | env-only ranks \(r_a, r_b, r_{ab}\) | \(g\) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| (1,2) | 3 | 48 | 480 | 528 | 0 | 47, 480, 527 | 0 |
| (2,3) | 3 | 480 | 4 032 | 4 512 | 0 | 480, 4 032, 4 512 | 0 |
| (1,2) | 2 | 32 | 320 | 352 | 0 | 32, 320, 352 | 0 |
| (2,3) | 2 | 320 | 2 688 | 3 008 | 0 | 320, 2 688, 3 008 | 0 |

Single generation, three copies, \(k=2,3\): the joint (seed, environment) rank equals the environment-only rank, \(2\lvert\cup R\rvert\) (480 and 4 032). Every one of the \(2^{16}\) seeds is compensable, so \(s(E_k)=2\lvert\cup R\rvert\) up to the nonzero-seed correction, and \(g=0\). The joint accepted subspace for all three copies has dimension 2. At \(k=1\), \(\tau_P=0\), so P is not scored and generation 1 enters only the pair \((1,2)\), as the round's criterion R does.

***

## 4. Checks (minimal set)

All arithmetic is exact. Every check writes its verdict as an exit status and a JSON summary (§A.44).

| # | Check | Failure condition | Control or countercontrol (determinate answer) |
| --- | --- | --- | --- |
| K1 | (a) T2: rank of \(x\mapsto(M^tx)|_R\) on \((\mathbb Z/8)^3\), \(R=B^{(r)}\), \(r\le2\), \(t\le8\), equals \(2\lvert R\rvert\). (b) T1: \(M^L=I\) for \(L=4,8,16\), checked on the two single-site states, which span by translation invariance. | (a) any rank below \(2\lvert R\rvert\); (b) any state not returned at tick \(L\) | (a) First-order rule \(S\) on \((\mathbb Z/8)^3\) is nilpotent (\(S^8=6I=0\)): rank 0 at \(t=8\). (b) \((\mathbb Z/6)^3\): the single-site states (\(u\) and \(v\) slice) are not returned at tick 6 and are returned at tick 12; by translation invariance they span, so \(M^6\ne I=M^{12}\). |
| K3 | Kernel of \((M^p-T^a)\) on states supported in the box \(\{0,\dots,5\}^3\), computed on the torus \((\mathbb Z/24)^3\) (no wrap for \(p\le8\)), \(1\le p\le8\), \(\lvert a\rvert_1\le p\). | any nonzero kernel element | Linear fixture through the same GF(2) kernel code: the translation rule \(u'=T_{+x}u\) (one slice, \(\mathbb F_2^{(\mathbb Z/24)^3}\)). At \((p,a)=(p,p\hat e_x)\) the kernel has dimension 216 for every \(p\). Nonlinear countercontrol: rule Q over centred amplitudes \(\{-1,0,1\}\) on a \(2\times2\times2\) current slice, previous slice zero, must find the period-4 single site (round control C3). |
| K-GEN | Joint ranks, \(I_k\) and \(g\) for pairs \((1,2)\), \((2,3)\), two and three copies, on \((\mathbb Z/32)^3\) and \((\mathbb Z/64)^3\). Single-generation joint and environment ranks at \(k=2,3\). A's rank-128 prediction at \(k=2,3\). | (a measurement; it decides nothing beyond §3.3's disclosure and A's prediction) | Calibration: the translation rule on \(\mathbb F_2^{(\mathbb Z/16)^3}\), events "\(R\) holds its target at \(t_1\)" and "\(T_{+x}^{t_2-t_1}R\) holds the translated target at \(t_2\)". Both read the same initial coordinates, so \(g=2\lvert R\rvert\) exactly. |
| P-ALL | Attempted all-\(k\) proof of \(I_k=0\) (§3.2 D), checked against K-GEN at \(k=2,3\). | no proof of the missing lemma (§3.2 D) accepted by independent review; a step contradicted by K-GEN fails it at once | Independent non-author review of the proof (the decisive control). |
| K8 | Only if routed here (Q1). In Q, does a frozen domain of thickness \(h\in\{1,2,3,4\}\) keep its interior unchanged for \(\tau\le16\) ticks against 100 uniform random exteriors with amplitudes in \(\{-1,0,1\}\)? | Predicates per \(h\): SHIELD if unchanged in all 100 samples; NOSHIELD if changed in all 100; otherwise MIXED, reported with the fraction. | Control: an all-frozen state stays in the frozen class every tick. Countercontrol \(h=0\): with every exterior site adjacent to the interior at amplitude \(+1\), an interior boundary site has neighbour sum at least 2 and changes at tick 1. |

**Dropped from the first draft.** The sampling check K4, the rank check at \(k=4\), the background-dependence part of K7, and the shell-uniform robustness check were removed under proportionality. They are not needed for any label.

**Invariant-to-checkpoint table (§A.41).**

| Invariant | Checkpoint |
| --- | --- |
| The rule is the displayed update | round C1 rerun |
| Bijectivity and torus period as used | K1 with its countercontrols |
| The kernel code finds kernels that exist | K3 translation fixture; Q countercontrol |
| The gain code detects correlation | K-GEN translation calibration |
| No wrap | \(L_k=2^{k+4}\) exceeds the configuration diameter; round C7 margin assertion |
| Exact arithmetic | dtype assertions |
| Labels reachable | §5.3 calibrations through the same decision code |
| Rule fixed before outputs | this file's SHA-256 in PLAN-REVIEWS.md before the first check commit |
| No new premise | inputs listed against the posit ledger and §1.5 |

***

## 5. Outcome classification (single, preregistered)

### 5.1 Predicates (all computed and reported)

- **P0** Every control of §4 behaves as stated.
- **NS** For every tested \(k\), and each \(L_k\in\{2^{k+3},2^{k+4},2^{k+5}\}\), \(\nu(E\text{ somewhere in }W_k)\ge\tfrac12\). The lower bound is exact where the events at distinct places are read from disjoint coordinates at one tick, since T2 makes them independent. Otherwise a second-moment bound from exact pair ranks is used. The necessary condition \(s\le\log_2W_k+1\) comes from N-a.
- **NR** \(s(k+1)-s(k)\le4\) for every consecutive tested pair, using exact values where computed and brackets otherwise; \(4=\log_2(W_{k+1}/W_k)\). \(s-\log_2W_k\) is reported with it.
- **DIV** A reviewed proof that \(s(k)-\log_2W_k\to\infty\) for the class and law, or that \(E\) cannot occur.
- **RF** \(g>16\) at every tested pair, at the accepted level.

### 5.2 Labels

| Candidate type | Members | Rule |
| --- | --- | --- |
| Typicality | A (B if a native law is found) | VOID if ¬P0; NATIVE-SOURCED if NS; NATIVE-WITH-RATE if ¬NS ∧ NR ∧ ¬DIV; OBSTRUCTED if DIV; otherwise INCONCLUSIVE. |
| Formation | C-1, C-2 | VOID if ¬P0; OBSTRUCTED (narrow class of §3.2) if \(P_{C1}\), resp. \(P_{C2}\), holds; otherwise INCONCLUSIVE. NS, NR and DIV are not computed for them. |
| Supply | D | VOID if ¬P0; RELOCATED-FURTHER if RF; OBSTRUCTED if P-ALL gives a reviewed proof of \(I_k=0\) for all \(k\); otherwise INCONCLUSIVE. |
| Record stability | C-4 | No L6 label. Reports SHIELD, NOSHIELD or MIXED per \(h\). |

**Overall L6 outcome.** VOID if any executed candidate is VOID. Otherwise the highest label in the order NATIVE-SOURCED, NATIVE-WITH-RATE, RELOCATED-FURTHER, OBSTRUCTED, INCONCLUSIVE, except that OBSTRUCTED is the overall label only if every labelled candidate is OBSTRUCTED; a mix of OBSTRUCTED and INCONCLUSIVE gives INCONCLUSIVE overall. Each obstruction is reported with its class and law, and every open hypothesis (H-B, H-C3a, H-C3b, the conditioned-law and orbit-uniform complements of A) is listed as a complement class left open.

### 5.3 Reachability (calibrations through the same decision code)

| Label | Construction |
| --- | --- |
| NATIVE-SOURCED | "complete state on one fixed site equals a fixed target", counting: \(s=2\) exactly (T2). Eight sites at one tick are independent, so \(\nu(\text{none})=(3/4)^8<\tfrac12\). |
| NATIVE-WITH-RATE | "complete state on a fixed 32-site region equals a fixed target": \(s=64\) for every \(k\); NS false, NR true, no DIV. |
| RELOCATED-FURTHER | translation rule (K-GEN calibration), \(g=2\lvert R\rvert>16\) for \(\lvert R\rvert\ge9\). |
| OBSTRUCTED | "zero complete state on \(B^{(2^k)}\)": \(s=16\binom{2^k+3}{3}\), DIV by the formula. |
| INCONCLUSIVE | D with P-ALL not completed. |
| VOID | update with one neighbour dropped; round C1 red. |

### 5.4 Claim level and first unsupported link

| Outcome | Claim level established | First unsupported link |
| --- | --- | --- |
| NATIVE-SOURCED (scoped) | (iii) at probability at least ½ in \(W_k\) under the named law; not (iv) | L7 (locating and reading by native reads) |
| NATIVE-WITH-RATE | (iii) at rate \(2^{-s}\), with \(s-\log_2W_k\) | L7, selection of occurrences by native reads |
| RELOCATED-FURTHER | (i) under IR for a smaller supplied input | L6, with the supplied input restated |
| OBSTRUCTED (class) | negative for (iii) (A) or for a stated formation or supply class (C-1, C-2, D), under the stated law; #1735's (i) unaffected; (ii) from other precursors and nonstationary laws untouched | L6, closed for the class; open for every listed complement |
| INCONCLUSIVE | #1735's (i) only | L6 UNSOURCED |
| VOID | none | none |

Every conclusion states linearity (where used), the law and posit (iv) as scoped, and the torus scope. No conditional result is presented as physically established.

### 5.5 Which downstream claims need which level

| Downstream claim | Level needed, as the corpus states it | Source |
| --- | --- | --- |
| O-RDY native readiness | (ii) by a native producer with any herald executed by the update; a moved-in ready marginal is relocation | #1147 Q8/Q9 |
| Sourced ready supply for record formation | A law fixed by PC-1's selection branch (with a necessity assessment) or its invariance branch (every admissible invariant law consistent with the records). This is (iii) under a selected law, or a verdict invariant over \(\mathcal A\); it is neither IR nor claim level (i). | MR★ L1353–1366; PC-1 §4 |
| Emergent laws in Main | Functions of \((\varphi,\text{partition},\mu_H)\) with \(\mu_H\) a realization datum; (i) with the prior stated | Main Lemma 3 remarks |
| Physical measurement sourcing; setting sources, ledger item (xiv) | Not determined from the records read | open, Q2 |

No claim read requires (iv). The owner's guidance (comment 7367614223) is that native sourcing should not automatically become a prerequisite. Whether any downstream claim needs more than (i) under IR is Q2.

***

## 6. Scope, limits, stops and owner questions

**Scope.** The displayed update at \(q=2\) with linearity as an explicit local hypothesis (A, C-1, C-2, D). Unconditioned counting on \((\mathbb Z/L_k)^3\). Rule Q only for C-4 if routed. Seed class \(2\times2\times2\). Accepted criteria exactly as in the round. Tested pairs \((1,2)\) and \((2,3)\). All \(k\) only through reviewed paper proofs.

**Resource limits.** Local only. Each check finishes within ten minutes and 2 GB; the largest step (K-GEN at \((2,3)\)) took under 40 s at drafting. No CI dispatch.

**Stop conditions.** A red control voids the affected verdicts. A provenance anomaly stops execution (§A.26). A step beyond the limits stops, and a CI plan is proposed instead. A survey finding of a non-invariant native law on `main` stops execution and is reported before continuing.

**Not decided here.**
- L7 and L8.
- Physical measurement sourcing.
- Probability laws for outcomes.
- Other \(q\), and Q's breathers (#1461).
- Adoption of any open hypothesis.
- Any change to the posit ledger, including (iv).

**Proportionality.** Most labels follow on paper or are already decided at the tested scales (§7). The new information an execution can add is limited to: the reviewed paper note (§3); P-ALL; K1, K3 and K-GEN as code checks. A's rank-128 prediction is already computed (128 of 128 at \(k=2,3\), copies \(+x,+y,+z,-x\), by the reviewer) and is a code check, not new information. The owner's guidance is that the sourcing criteria may be unnecessarily strong and should not automatically become a prerequisite. So the plan recommends answering Q2 and deciding Q6 before any execution.

**Open questions for the owner.**
1. **Q1.** Route C-4 (frozen phase in Q as record medium or shield) here, or leave it with #1461?
2. **Q2 (first).** Which downstream claims, notably the physical measurement sourcing gate and setting sources for item (xiv), need level (ii) or (iii), and which need only (i) under IR?
3. **Q3.** Open H-B (a non-invariant initial law, such as H-PH) or H-C3a/b (drive, gradient) as named hypotheses (§A.50 item 6)? These are the routes to (ii) and (iii) that Lemma N does not constrain.
4. **Q4.** Search for a weaker alternative to (iv), or decide how conditioning on records and on observer existence enters (§A.29 substratum rule; §A.50 item 2)?
5. **Q5.** Should execution be limited to the paper note, P-ALL and the code checks K1, K3 and K-GEN, as recommended?
6. **Q6 (first).** Authorize a separate audit of the sourcing criteria: whether L6 as posed, the accepted P window \(\tau_P=2^k-2\), and the requirement of native production are stronger than any downstream claim needs.

***

## 7. Self-check against the plan-review checklist

### 7.1 Arithmetic (definitions; exact entries computed as in §3.3)

\(\lvert B^{(r)}\rvert=8\binom{r+3}{3}\), verified by direct count for \(r\le6\). \(S_0\) is the round's ledger supply: G-full seeds, three copies, zero on \(Z_k\), \(2\lvert Z_k\rvert+11.68\) bits. It is a sufficient-region figure at a different level and is not comparable with \(s(E_k)\).

| \(k\) | \(\tau_P\) | \(\lvert C^{(\tau_P)}\rvert\) | \(S_0\), G-full, 3 copies | \(s(E_k)\), G-cone(\(\tau_P\)), 3 copies, seed unconstrained | G-full without P, 2 copies (T2 bracket) | \(\log_2W_k\) |
| --- | --- | --- | --- | --- | --- | --- |
| 2 | 2 | 80 | 5 211.7 | 480 (exact) | [112, 128] | 24 |
| 3 | 6 | 672 | 53 323.7 | 4 032 (exact) | [112, 128] | 28 |
| 4 | 14 | 5 440 | 477 867.7 | [32 624, 32 640] | [112, 128] | 32 |
| 6 | 62 | 349 440 | 33 184 491.7 | [2 096 624, 2 096 640] | [112, 128] | 40 |

### 7.2 Checklist

**1. Test sensitivity.** Each check has a failing construction:
- K1: nilpotent \(S\), rank 0; \((\mathbb Z/6)^3\), no return at tick 6.
- K3: translation fixture, kernel dimension 216, through the same code; Q, the period-4 site.
- K-GEN: translation calibration, \(g=2\lvert R\rvert\).
- K8 (if routed): \(h=0\) with the constructed exterior changes at tick 1.

T2, Lemma N and Corollary A are theorems for every bijective update. Their checks can fail only on code or rule errors, which the countercontrols exhibit; they do not test the dynamics.

**2. Discriminability.**
- A separates rates that are uniform in scale (NR) from rates that diverge from the window (DIV).
- D separates one supply serving several generations (\(I_k>0\)) from separate supply per generation (\(I_k=0\)).
- C-1 and C-2 each decide one stated narrow class.
- Single-time typicality cannot discriminate mechanisms (§3.1(b)); no label relies on it for that.

**3. Non-predetermination.** Disclosed:
- A's OBSTRUCTED follows from Corollary A (counting, T2, P's window). It is fixed by bijectivity and the accepted criterion, not by label order, score choice or horizon. It is generic to every bijective update.
- D cannot be RELOCATED-FURTHER at the tested pairs: \(I_k=0\) gives \(g\le16\), and §3.3 shows \(g=0\). D's label is INCONCLUSIVE unless P-ALL succeeds, and then OBSTRUCTED. RELOCATED-FURTHER is reachable for D only at untested \(k\) where \(I_k>0\), which P-ALL would exclude.
- C-1's OBSTRUCTED for its narrow class is forced by linearity: the coset statement holds identically. C-2's follows from a proof already written in §3.2, pending its review.
- A's rank-128 prediction is already computed (128 of 128 at \(k=2,3\)).
- The overall label is therefore OBSTRUCTED if P0 holds and P-ALL, C-1 and C-2 pass review (with K3 green); VOID if any control is red; INCONCLUSIVE otherwise.
- The round's \(S_0\) is not used as a comparator, since \(Z_k\) is a causally sufficient region and any necessary condition is smaller by construction.
- Changed levels carry no label.
- C-4 carries no L6 label, so its result cannot force one.
- First-match hazard (#1738): all predicates are computed and reported, and every label is reached by its calibration under the stated order.
- *Consequence.* With these disclosures, the likely overall outcome is OBSTRUCTED or INCONCLUSIVE for the executed classes, with every complement listed. This is why Q2 and Q6 are recommended before execution.

**4. Satisfiability.**
- K1's answers hold because \(M^{-1}=PMP\), and by T1 (periods 4, 8, 16; 12 on \((\mathbb Z/6)^3\)).
- K3's linear fixture has a nonzero kernel by construction, and its Q countercontrol is the round's green C3.
- K-GEN's calibration value follows because the two readings share coordinates.
- K8's \(h=0\) answer follows from \(\lfloor(2+1)/3\rfloor=1\).
- \(L_k\) exceeds the configuration diameter at every tested \(k\).
- NS is not excluded by definition: the seed adds no fixed cost, because every seed is compensable (§3.3). NS's necessary condition \(s\le\log_2W_k+1\) fails only through the rank, a property of the update.
- The NATIVE-SOURCED and NATIVE-WITH-RATE calibrations meet their predicates exactly.

***

## 8. Review, approvals and limits

1. One independent non-author review of this exact file, recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md) with its SHA-256.
2. Owner answers to Q2 and Q6 (recommended), then a separate owner execution approval.
3. Execution by the designated writer, and one independent non-author review of the result, including P-ALL.
4. Any merge needs its own owner decision.

No new premise is adopted, and no manuscript, Lean module, registry or AGENTS.md is changed. Physical measurement sourcing is **NOT PASSED**. Existing gates, suspensions and deferred statuses apply, including QX-4a and #1723.
