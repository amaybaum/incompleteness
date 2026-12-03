# Native sourcing of the seed and the quiet region: plan

**Standing.** Paper-first research plan under #914, following the accepted result of this round ([RESULT.md](RESULT.md); acceptance in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)). It executes nothing, adopts no premise and changes no manuscript, Lean module or registry. Execution needs one independent non-author acceptance of this exact file and then a separate owner approval. Physical measurement sourcing is **NOT PASSED** and is not tested here. Authority: owner `amaybaum`, #914 comment 7367335921, 2026-12-03T04:09Z: "Prepare a bounded plan for native production of the seed and quiet region. Allow independently motivated alternative constructions. Execution of the new investigation requires independent plan acceptance and my separate approval." The same comment: "Nonequilibrium structures: Consider dynamically maintained nonequilibrium structures as candidate mechanisms for native preparation and record stability. Planning only; no hypothesis is adopted." and "Native preparation and record stability have the highest scientific priority."

Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Repository links are pinned to `D`. Notation follows [PLAN.md](PLAN.md) §§3–4: \(n=2^k\), \(\tau_P=2^k-2\), \(C_j=T_j^nB\), \(X^{(r)}\) the graph-distance-\(r\) neighbourhood, \(K\) the accepted seed subspaces.

***

## 0. Goal link (§A.47)

Item served: OI–QM reconstruction (#914); native ready-state preparation (#1147, O-RDY); native preparation source (#866). The owner ranks native preparation and record stability highest. For link L6 of the accepted chain, the investigation decides which of the following holds for the seed and the quiet region, or for a configuration that meets the accepted criteria in their place:

- they are formed by the substratum dynamics from other native configurations;
- they arise with a stated probability under a specified native law;
- native production is obstructed for a stated class of mechanisms and laws;
- the need moves to a smaller supplied input;
- the question stays undecided.

It also decides which of the four claim levels of §1.1 each result establishes. The Goal link names no expected outcome. Paper consequences that the self-check of §7 derives from the definitions are disclosed there, together with what they leave open.

***

## 1. Question and claim levels

### 1.1 Four claims of increasing strength

| Level | Claim | What it requires |
| --- | --- | --- |
| (i) Realizability | The configuration and its evolution are permitted by the substratum. | A state of the substratum, and the dynamics from it performing the preparation. |
| (ii) Formation | The configuration arises from other native configurations. | A precursor that is not itself the supplied answer, and the dynamics from it. |
| (iii) Typicality | It arises with a stated probability under a specified law. | A law fixed in advance as native (§2), and an exact or bounded probability. |
| (iv) Necessity | It, or a functional equivalent, must arise. | A proof that every history in a stated class produces it. |

In a finite bijective substratum every configuration is a permitted state, so realizability of a state alone carries almost no content. The content of #1735 is dynamical: from the supplied state (a seed in \(K\) and zero on \(Z_k\)), the update performs the preparation, meeting G, S, R, P and Rd. That result is at level (i). L6 asks whether that state, or an equivalent one, is formed or typical: it is a question at level (ii) or (iii), not a question of existence.

### 1.2 The risk sourcing guards against, and the independence-and-robustness criterion (IR)

A supplied configuration can encode the answer. This is the same rule as "representing quantum statistics is not deriving them": a preparation chosen with the target in view yields the target trivially. A level-(i) result counts as informative only if it meets **IR**:

- **IR-1 (independent class).** The configuration class is fixed before any output, by a description that does not refer to the readiness criteria. Examples: all complete states on a box of stated size; the selected measure; the states of one conserved-quantity shell.
- **IR-2 (robustness reported).** The result reports the fraction of the class that performs the preparation, exactly or with bounds. A subset defined by the target, such as \(K\) itself or the kernel of §4.D, counts only together with that fraction.
- **IR-3 (encoding measured).** The result reports the information supplied, \(s\) bits (the negative base-2 logarithm of the class fraction that performs the preparation under the uniform law on the class). It also reports the *dynamical gain* \(g=s_{\rm dir}-s\). Here \(s_{\rm dir}\) is the information needed to supply each produced ready configuration directly, separately for each generation (per-attempt supply, the architecture #1147 Q8 classes as relocation), at the same level. A gain of 16 bits or less, the dimension of the seed space, means the supplied state encodes the answer to within the seed. By (N-b) of §3, \(g\) cannot exceed the mutual information among the generations' ready events under the law, plus \(16\) bits less the seed-membership bits. So \(g>16\) holds exactly when one supply serves several generations through correlations the dynamics creates.

Under the uniform law on an IR-1 class, IR-2's fraction is the level-(iii) probability on that class. The two coincide for uniform class laws, and the plan reports them as one number.

### 1.3 The question

Can the substratum's own dynamics produce, from generic or typical initial conditions, (a) a seed in the accepted G-full or G-cone(\(\tau_P\)) subspaces and (b) a quiet region around it of the required size and shape? Or can it produce a configuration that meets the accepted criteria G, S, R, P (\(\tau_P\)) and Rd in their place? If so: at what rate or probability, at what resource cost in supplied bits and blank sites, with what persistence and robustness against a typical environment, and at which claim level? If not: what exactly obstructs it, and for which class?

### 1.4 Standing constraints on every candidate

- **O (observers are ordinary subsystems).** No candidate may use an observer-specific capability or dynamics. Locating a spontaneous occurrence, heralding it, or selecting it for an intended attempt is a native read under the same update. Such reads are part of link L7, which this plan does not evaluate, and they are never assumed.
- **N (no new premises).** A candidate that needs a premise outside the posit ledger of Main, or outside the explicit local hypotheses already carried by this round, is listed as an open hypothesis for the owner and is not executed (§A.50 items 2 and 6).
- **L (linearity).** Where the linear update is used, linearity stays an explicit local hypothesis, stated in every conclusion, as in [PLAN.md](PLAN.md) §3.1.

***

## 2. Corpus and literature survey (§A.19)

### 2.1 What was looked for

At drafting, `papers/`, `book/`, `verification/` and the Lean trees at `D` were searched for: "quiet region", "quiet vacuum", "low entropy", "nonequilibrium", "dissipative", "gradient", "boundary-driven", "past hypothesis", "H-PH", "Poincaré", "recurrence time", "entropy rate", "typical", "self-imaging", "mod 2"/GF(2), "fork rule", "initial law". Counts of matching files: quiet region 8, nonequilibrium 52, dissipative 26, boundary-driven 0, H-PH 39 (all in reconstruction records and draft-thread citations), entropy rate 15, self-imaging 4 (all in this round). Execution step 1 repeats the search at the execution head and records any change.

### 2.2 What was found and is reused

| Source at `D` | Content | Use here |
| --- | --- | --- |
| [Main Lemma 3 and remarks](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L56-L60) | On a finite representative the counting measure is selected as the maximal-entropy invariant measure. A realization may carry its own prior as part of the realization datum. | Fixes the native law of candidate A. Structured priors count as supplied (IR, candidate B). |
| [Main posit ledger, item (iv)](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L740) | The measure selection is a posit (maximal-entropy principle). | Is the posit on which every typicality verdict here depends; it is named in every conclusion. |
| [`ensemble_underdetermined`](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/lean-mathlib/OIBridge/StochasticInterface.lean#L117) | Under a linear rule the zero configuration is fixed, so invariance does not select the law. | The point mass on the quiet vacuum is invariant. A law that puts weight on it is a selection, so it is supplied (candidate B). |
| [PC-1 fork rule, §4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/physical-coupling-pc1/preregistration.md#L176-L200) | A law is fixed either by an independently motivated selection principle with a necessity assessment, or by invariance over an admissible class with at least two inequivalent members. | Source of IR-1 and IR-2, and of the open question in §3.5. |
| [MR★, quiet-region item](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L1353-L1366) and [its scope correction](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L1530-L1533) | In the sources read there, no principle supplies a quiet region. The finding is not a corpus-wide claim. | Prior statement of L6 for another construction. Here it is re-tested corpus-wide (step 1), not inherited. |
| [Main §4.6](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L756-L776); [ARROW-1, row A9](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/manuscript/arrow-1-20261105/RECOVERY.md#L47) | Observer selection, conditional on (EM) and the rate condition. It is time-symmetric and supplies no low-entropy boundary. The exact Koopman operator of a finite permutation has no dissipative gap. | Rules out using §4.6 as a source. Any dissipative-like behaviour is a property of a compression, not of \(\varphi\). |
| [REC-1, Prop. 3.8](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/foundations/rec1-recurrence-normalized-20261116/REC-1.md#L382-L400) | Rigid recurrence forces zero visible entropy rate; on a finite carrier the visible process is periodic. | Context for the torus fact T1 below (exact period \(L\)). |
| [SM §4.2, cycle-structure remark](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L296) | The exact linear rule conserves further quadratic invariants and is not ergodic on its energy shells (scope \(p\nmid L\)). | Shell-uniform laws are invariant alternatives for A's robustness check. At \(q=2\), \(L=2^m\) lies outside the remark's scope and T1 replaces it. |
| [Complexity §5.6](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Complexity.md#L292) | Finite bijections neither copy nor grow; copying consumes blank states. | Basis of the blank-site ledger. |
| [OA-1 status](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oa-1-20261112/STATUS.md#L48-L56) | Under one affine update a stored setting acts on a carrier only by translation. | Bounds every protection mechanism under linearity (C-1). |
| [UNIV-2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L41-L60) | In rule Q, all 2 720 quiescent junction gadgets radiate when a signal arrives, and a dead end radiates. | Evidence bearing on protection by quiescent structures in Q (C-4). Not re-run. |
| [Organized preparation, Lane 4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/organized-preparation-914-20261202/4-PHYSICAL-PREMISES-RESULT.md) | Replenishment across a pressure difference works in a classical fixture with a supplied head and stock. | An example of a driven mechanism whose drive is supplied (C-3). |
| [This round's result](RESULT.md) | Subspaces \(K\), the 20 and 132 seeds, \(\lvert Z_k\rvert\) (§6), the derivation (D1) and the controls C1–C7. | Reused as is. Its script is the starting code. |

Literature: no web access is used. Two standard facts are taken as textbook background and checked here exactly on finite instances: invariance of a measure under a measure-preserving bijection (Poincaré, Liouville; on finite sets it is counting), and the Loschmidt and Boltzmann point that a reversible measure-preserving dynamics does not raise the probability of a low-entropy event above its equilibrium value.

### 2.3 Open threads and off-`main` items (context only, §A.46 item 7)

- **Initial-law readiness.** RECFORM-1/2 (draft PRs #1662, #1673) carry H-PH, a named candidate initial-law posit. It is not adopted and serves as no premise here (candidate B).
- **Local periodic structures in Q.** #1461 (draft PRs #1523, #1549) covers the period-10 breather NU9 and contact obstructions. The thread is unreviewed and on branches (C-4).
- **COMP-2, STRING-2, ENERGY-INV.** Off `main`. For the exact linear rule they report no confined moving excitations. They are not used, and C-2 re-derives its statement independently.
- **#1147 Q8/Q9** (owner answers on Issue #1147). A ready marginal moved into place by a producer with no executed herald is classed *relocation*. Cited as an owner classification, not as evidence.

### 2.4 Two torus facts used throughout (paper derivations, to be checked)

- **T1.** On \((\mathbb Z/2^m)^3\) at \(q=2\), \(T_j^{2^{m-1}}=T_{-j}^{2^{m-1}}\), so the six copies in (D1) cancel in pairs and \(M^{2^{m-1}}=M^{-2^{m-1}}\). Hence \(M^{2^m}=I\): every state is periodic with period dividing \(L=2^m\). For \(m=k+1\) this is control C2 of the round.
- **T2.** For any bijective linear \(F\) on a finite state space, the map \(x\mapsto(F^tx)|_R\) is onto \(\mathbb F_2^{2|R|}\). Deleting the 16 seed coordinates lowers its rank by at most 16.

***

## 3. Candidate mechanisms (closed list)

Each candidate is introduced by the physical property it would supply, then challenged (§A.29, "Introduce, then challenge"). The list is closed: A, B, C-1 to C-4, D. A candidate needing a new premise is marked **open hypothesis** and is not executed. The claim level each candidate can reach is stated before any computation.

**Central lemma (N), stated for all candidates.** Let \(F\) be a bijection of a finite set \(X\) and \(\nu\) an \(F\)-invariant law. For every event \(E\) and tick \(t\), \(\nu(F^{-t}E)=\nu(E)\). Hence:

- (N-a) the probability that \(E\) occurs somewhere in a window of \(W\) place–time points is at most \(W\,\nu(E)\);
- (N-b) for any supplied event \(I\) with \(\nu(I)>0\), \(\nu(F^{-t}E\mid I)\le\nu(E)/\nu(I)\), so certainty of \(E\) requires supplying at least \(-\log_2\nu(E)\) bits.

N is a paper derivation, checked by control K1. Under the counting measure, no mechanism, linear or not, equilibrium or not, raises the probability of a readiness event above its static value. Mechanisms can differ only through correlations among several readiness events (§4.D, dynamical gain) or under a law that is not invariant.

### A. Spontaneous occurrence under the selected measure

| Item | Statement |
| --- | --- |
| Physical property | Equilibrium fluctuations of the substratum produce a ready configuration somewhere, sometimes. |
| Native / supplied | Native: the update and the counting measure on the torus \((\mathbb Z/L_k)^3\), \(L_k=2^{k+4}\), which contains the whole configuration without wrap. Supplied: nothing. Locating an occurrence belongs to L7 (constraint O). |
| Posits used | Main ledger items (iv) (measure selection) and (xiii) (update form), and the round's linearity hypothesis. None added. |
| Controls to preserve | C1–C7 of the round; K1–K3 below. |
| Independent prediction | Under the counting measure the complete state on \(B^{(1)}\) at tick 0 and on \(C_j^{(1)}\) at tick \(n\) are independent, with zero mutual information, if the joint map has full rank 128. Self-imaging would then be invisible in typical states. This is checked exactly by rank and by sampling at G-site level (K4). |
| Claim level reachable | (iii), and (ii) only in the trivial sense that typical precursors exist. |

### B. Production from structured native initial data

| Item | Statement |
| --- | --- |
| Physical property | A native law other than counting, such as a low-entropy initial macrostate or the vacuum carrying sparse excitations, from which the dynamics forms seeds and quiet regions. |
| Native / supplied | The survey (§2.2) finds no non-invariant native law on `main`. The point mass on the vacuum and any mixture weighting it are selections, so they are supplied. H-PH is an unadopted candidate. |
| Posits | Would add a law-selection premise. |
| Disposition | **Open hypothesis H-B (initial-law selection).** Not executed (constraint N). Step 1 re-runs the survey. If a non-invariant native law on `main` is found, B is executed by the same checks as A with N-a replaced by direct computation, and the finding is reported to the owner before execution continues. |
| Independent prediction | None stated, which counts against it under the Layer-0 rule. |
| Claim level reachable | (ii) and (iii), only after the owner adopts a premise. |

### C. Dynamically maintained nonequilibrium structures

Under (N), nonequilibrium structure changes no single-event probability under an invariant law. Such structures matter only through (a) protection, which reduces the environment constraint (record stability), (b) emission, a localized structure that repeatedly releases seeds, (c) a non-invariant law or an external drive. Each sub-candidate is stated by the property it would supply.

| Id | Property supplied | Native / supplied | Posits | Disposition | Independent prediction | Level |
| --- | --- | --- | --- | --- | --- | --- |
| C-1 | **Protection:** a structure that shields a region so that environments outside it cannot disturb a copy. | Native under the linear update if it exists. | (xiii), linearity. | Executed: paper check plus countercontrol. Under superposition the environment's effect on \(R\) is \(L'e\), independent of any background \(w\); the set of admissible environments is a coset of \(\ker L'\) or empty, with probability \(0\) or \(2^{-\operatorname{rank}L'}\). | Under a linear update, no record-stability mechanism by structures exists. This bears beyond L6 on record persistence in every linear construction and agrees with OA-1. | Refutes (ii) for the class if confirmed. |
| C-2 | **Emission:** a localized oscillator or glider that releases seeds periodically. | Native if it exists. | (xiii), linearity. | Executed: paper check. If \(M^pz=T^az\) with finite support, then (D1) at large \(n\) puts six disjoint nonzero copies near \(\pm n\hat e_i\). The two terms \(M^{\pm n}z\) sit near \(\pm(n/p)a\) within radius \(p+\operatorname{diam}z\), and can cover at most two of them. So no nonzero finite-support periodic or translating state exists on \(\mathbb Z^3\). Bounded exact search as control. | No oscillators or gliders in the linear \(q=2\) rule on \(\mathbb Z^3\). Checkable independently of L6. | Refutes (ii) for the class if confirmed. |
| C-3 | **Driven or gradient structures:** boundary-driven flows, imposed gradients, reservoirs that maintain a quiet region and feed seeds. | A drive or gradient needs boundary data or an initial macrostate outside the closed torus dynamics. | Would add an open-boundary drive or an initial-law premise. | **Open hypotheses H-C3a (open-boundary drive) and H-C3b (initial gradient law).** Not executed. | None stated. | (ii) after a premise. |
| C-4 | **Maintained structures in Q:** the frozen phase (paper fact: states whose neighbour sums in centred amplitude lie in \(\{-1,0,1\}\) in both slices form an invariant class, every member period 4) and breathers, as record media or shields. | Native in Q, which is an existing update form. Self-imaging does not occur in Q (C3 of the round), so Q cannot run the accepted copy mechanism. | (xiii) member Q. | Listed. Executed only if the owner confirms it is not owned by #1461 (§6 Q1). Check C4-a: does a frozen domain of thickness \(h\le4\) keep its interior unchanged for \(\tau\le16\) ticks against a random exterior of amplitude \(\{-1,0,1\}\)? Exact integer simulation, small box. | Frozen-domain shielding would be a record-stability prediction independent of L6. | (i) with IR, or (ii) if the domain itself forms. |

### D. Minimal functionally equivalent configuration (relaxations that keep the accepted criteria)

| Item | Statement |
| --- | --- |
| Physical property | Readiness needs only what the accepted criteria actually test. The environment may be any state that leaves the copies intact, not zero on \(Z_k\). Two copies suffice for S. One supply may serve several generations. |
| Variants (fixed now) | D-env: environment in \(\ker L'\) instead of zero on \(Z_k\). D-copies: the two-copy minimum for S instead of three. D-gen: joint supply for scales \((k-1,k)\), testing whether one supply serves both generations. |
| Native / supplied | Supplied: the seed and an environment constraint of \(\operatorname{rank}L'\) bits. Native: the update. |
| Posits | (xiii), linearity. None added. |
| Controls to preserve | C1–C7; every accepted criterion G, S, R, P (\(\tau_P\)), Rd evaluated unchanged by the round's scorer on sampled kernel environments (K5). |
| Independent prediction | The probability that a uniformly random environment leaves a copy intact equals \(2^{-\operatorname{rank}L'}\). At G-site level (rank at most 16) this is checked by sampling, independently of the rank code (K4). |
| Claim level reachable | (i) under IR, with robustness \(2^{-s}\) reported. Not (ii) or (iii). |

Changed levels (G-site, G-full without P) are reported in a sensitivity table only. They carry no label, because they drop criterion P.

***

## 4. Decisive checks, cheapest first

All arithmetic is exact: GF(2) on packed integers, or integers for Q. Ranks for the accepted level are computed for \(k=2,3\) (P is scored from \(k=2\)); \(k=4\) is computed only within the limits of §6. Every check reads its verdict from structured output: exit status and a JSON summary (§A.44).

### 4.1 Checks

| # | Check | Candidates | Failure condition (what would refute) | Control / countercontrol |
| --- | --- | --- | --- | --- |
| K1 | Lemma N and T2: exact rank of \(x\mapsto(M^tx)\vert_R\) on \((\mathbb Z/8)^3\) for \(R=B^{(r)}\), \(r\le2\), \(t\le8\). Must equal \(2\lvert R\rvert\). | all | rank \(<2\lvert R\rvert\) for the bijective rule | Countercontrol: the first-order rule \(S\) on the same torus is nilpotent (\(S^8=\sum_jT_j^8=6I=0\)), so its rank at \(t=8\) is 0. The check must report the deficit. |
| K2 | T1: \(M^{L}=I\) on \((\mathbb Z/L)^3\), \(L=4,8,16\), on 16 basis seeds plus 4 random states. | A | any state not returned at tick \(L\) | Countercontrol: \(L=6\) (not a power of 2); return at tick 6 is not required, and the check must not report it as forced. |
| K3 | C-2: kernel of \((M^p-T^a)\) on finite-support states in a box with zero margin, \(p\le8\), \(\lvert a\rvert_1\le p\). | C-2 | nonzero kernel element that survives the margin check | Countercontrol: the same search in Q over amplitudes \(\{-1,0,1\}\) in a \(2\times2\times2\) current slice with zero previous slice must find the period-4 single site (round control C3). |
| K4 | Sampling: \(2^{20}\) uniform environments, fraction leaving a G-site copy intact, against \(2^{-\operatorname{rank}}\) from the rank code. Mutual information at G-site between \(B\) at 0 and \(C_j\) at \(n\) (A's prediction). | A, D | \(\lvert\hat f-2^{-r}\rvert>5\sigma\) | Countercontrol: the same sampler on a masked fixture (§4.2) whose rank differs. |
| K5 | Exact rank \(r_k=\operatorname{rank}L'\) for the accepted event at \(k=2,3\), two and three copies; bracket \(2\lvert\cup R_j\rvert-16\le r_k\le2\lvert\cup R_j\rvert\), \(R_j=C_j^{(\tau_P)}\) at tick \(n+\tau_P\). The equivalence of G-cone(\(\tau_P\)) with matching at \(t=\tau_P\) alone is proved by backward determination: the state at tick \(s\) on the interior of \(R\) is fixed by the state at \(s+1\) on \(R\), since \(u_s=v_{s+1}\) and \(v_s=u_{s+1}+\sum v_{s+1}\). Five sampled kernel environments must pass the round's scorer at every accepted criterion, and five non-kernel environments must fail. | A, D | rank outside the bracket; a kernel environment fails, or a non-kernel one passes | Two-sided scorer check as stated; C1–C7 rerun. |
| K6 | D-gen: joint rank \(r_{k-1,k}\) for scales \((1,2)\) and \((2,3)\); gain \(g=r_{k-1}+r_k-r_{k-1,k}\) in bits. | D | — (a measurement; decides RF in §5) | Calibration: the translation rule \(u'=T_{+x}u\) (bijective), event "region \(R\) holds its target at tick \(t_1\) and \(T_{+x}^{t_2-t_1}R\) holds the translated target at tick \(t_2\)"; both read the same coordinates of the initial state, so \(g=2\lvert R\rvert\) exactly. |
| K7 | C-1: rank of the environment map from an annulus around \(R\) (inside the dependence cone) to \(R\), with and without 10 random backgrounds \(w\); must be identical and nonzero. | C-1 | rank depends on \(w\), or is 0 | Countercontrol: a masked linear fixture, \(u'_x=\sum_{z\sim x}m_{xz}u_z+v_x\) with \(m=0\) across a closed surface (bijective, not an OI candidate). Rank from outside the surface must be 0. |
| K8 | C4-a (only if routed here): frozen-domain shielding in Q, exact integers, \(h\le4\), \(\tau\le16\), 100 exterior samples. | C-4 | interior changes in every sample at some \(\tau\le16\) (no shielding), or never (shielding) | Control: the frozen class is invariant (asserted every tick on an all-frozen state). Countercontrol: \(h=0\). |

### 4.2 Fixtures used only as countercontrols or calibrations

The first-order rule (non-bijective on power-of-2 tori), the masked linear rule, the translation rule and \(L=6\) are test fixtures. None is an OI candidate, and no conclusion is drawn about the substratum from them.

### 4.3 Invariant-to-checkpoint table (§A.41)

| Invariant | Checkpoint |
| --- | --- |
| The computed rule is the displayed update | round C1 rerun; K2 |
| Bijectivity and measure invariance hold where used | K1 (with nilpotent countercontrol) |
| The rank code reports deficits when present | K1 countercontrol; K7 masked fixture |
| Sampled probabilities match exact ranks | K4 |
| Kernel environments preserve every accepted criterion | K5 two-sided scorer check |
| No wrap on tori | \(L_k=2^{k+4}\) exceeds the configuration diameter \(2^{k+3}+5\); round C7 margin assertion |
| The gain is measured, not assumed | K6 with translation calibration |
| No oscillator or glider is missed by construction | K3 Q countercontrol finds the known period-4 site |
| Exact arithmetic only | dtype assertions as in the round's script |
| Every label is reachable | calibration runs of §5.3 evaluated by the same decision code |
| Decision rule fixed before outputs | this file's SHA-256 recorded in PLAN-REVIEWS.md before the first check commit |
| No new premise | result lists every input against Main's posit ledger and §1.4 |

***

## 5. Outcome classification (single, preregistered)

### 5.1 Quantities

For each executed candidate \(c\), law \(\nu\) and tested \(k\):

- \(s_c(k)=-\log_2\nu(E_k)\), the supply in bits for the event \(E_k\): accepted criteria at scale \(k\) at a designated place–time. Under the counting measure \(s=\log_2(2^{16}/\lvert K\rvert)+r_k\), exact when \(r_k\) is computed and bracketed by K5 for all \(k\) otherwise.
- \(W_k=L_k^4\): the torus over one full period (T1); \(\log_2W_k=4k+16\).
- \(g_c(k)\): the dynamical gain of IR-3, with \(s_{\rm dir}=\sum\) over generations of \(2\lvert\cup_jR_j\rvert\). For D-gen it is K6's \(g\), \(r_{k-1}+r_k-r_{k-1,k}\) less the seed-bit correction.

### 5.2 Predicates and labels

Predicates, all evaluated and all reported for every candidate:

- **P0** every control and countercontrol of §4 behaves as stated.
- **NS** a lower bound \(\nu(E_k\text{ somewhere in }W_k)\ge\tfrac12\) holds for every tested \(k\) and for each \(L_k\in\{2^{k+3},2^{k+4},2^{k+5}\}\).
- **NR** \(s_c(k+1)-s_c(k)\le4\) for every consecutive tested pair, using exact values where computed and otherwise the upper bracket at \(k+1\) and the lower at \(k\). Here 4 bits is \(\log_2(W_{k+1}/W_k)\), so NR says the configuration does not become rarer relative to its own space–time window as the scale grows. NR does not depend on the constant in \(L_k\).
- **DIV** a completed paper proof, with its checks green, that \(s_c(k)-\log_2W_k\to\infty\) for all \(k\), or that \(E_k\) cannot occur, for the stated class.
- **RF** \(g_c(k)>16\) for every tested \(k\), at the accepted level.

Labels, by candidate type:

| Type | Candidates | Labels decided in this order |
| --- | --- | --- |
| Typicality | A (and B if a native law is found) | VOID if ¬P0; NATIVE-SOURCED if NS; NATIVE-WITH-RATE if ¬NS ∧ NR ∧ ¬DIV; OBSTRUCTED if DIV; otherwise INCONCLUSIVE |
| Formation | C-1, C-2, C-4 | VOID if ¬P0; NATIVE-SOURCED or NATIVE-WITH-RATE as for typicality, if a formation mechanism is found and its law is native; OBSTRUCTED if DIV (impossibility for the class); otherwise INCONCLUSIVE |
| Supply | D | VOID if ¬P0; RELOCATED-FURTHER if RF; OBSTRUCTED if \(g\le16\) is proved for all \(k\) (no relocation by this mechanism beyond the seed); otherwise INCONCLUSIVE, with exact \(g\) at tested \(k\) |

Overall L6 outcome: VOID if any executed candidate is VOID. Otherwise the highest per-candidate label in the order NATIVE-SOURCED, NATIVE-WITH-RATE, RELOCATED-FURTHER, OBSTRUCTED, INCONCLUSIVE, except that OBSTRUCTED is the overall label only if every executed candidate is OBSTRUCTED. A mix of OBSTRUCTED and INCONCLUSIVE gives INCONCLUSIVE overall, with each class obstruction reported. Unexecuted open hypotheses are listed with every outcome as the complement classes left open.

### 5.3 Reachability (calibrations run by the same decision code)

| Label | Construction that reaches it |
| --- | --- |
| NATIVE-SOURCED | Calibration: "the complete state on one fixed site equals a fixed target" under counting; \(s=2\) bits exactly (T2). Sites at one tick are independent, so \(\nu(\text{none of 8})=(3/4)^8<\tfrac12\) and NS holds. |
| NATIVE-WITH-RATE | Calibration: "the complete state on a fixed 32-site region equals a fixed target", level flag forced to accepted; \(s=64\) bits exactly for every \(k\) (T2). NS is false (\(64>\log_2W_k+1\) for \(k\le6\)), NR is true and there is no DIV. |
| RELOCATED-FURTHER | Calibration: translation rule (K6), \(g=2\lvert R\rvert>16\) for \(\lvert R\rvert\ge9\). |
| OBSTRUCTED | Calibration: event "zero on \(B^{(2^k)}\)", \(s=16\binom{2^k+3}{3}\), with DIV proved by the formula. |
| INCONCLUSIVE | Calibration: the K5 bracket at \(k=4\) with the paper proof withheld and rank not computed. |
| VOID | Calibration: the update with one neighbour dropped; round control C1 goes red. |

### 5.4 Claim level and first unsupported link per outcome

| Outcome | Claim level established | First unsupported link |
| --- | --- | --- |
| NATIVE-SOURCED (scoped) | (ii) and (iii) at probability at least ½ in \(W_k\), under the named native law and posit (iv); not (iv) Necessity | L7: locating the occurrence and the copy tick by native reads (constraint O) |
| NATIVE-WITH-RATE | (iii) at the stated rate \(2^{-s(k)}\) per place–time; (ii) only from typical precursors | L7, selection of occurrences for intended attempts by native reads |
| RELOCATED-FURTHER | (i) under IR for a smaller supplied input, with robustness \(2^{-s}\); not (ii) or (iii) | L6, with the supplied input restated (seed and \(r\)-bit environment constraint, shared across generations) |
| OBSTRUCTED (class) | negative for (ii) and (iii) on the stated class and law; (i) from #1735 unaffected; (iv) false for that law | L6, closed for the class; open for the listed hypotheses H-B, H-C3a, H-C3b and for C-4 if not executed |
| INCONCLUSIVE | #1735's (i) only | L6 UNSOURCED, unchanged |
| VOID | none | none decided |

Every conclusion states linearity (where used), the measure-selection posit (iv) and the torus scope. No conditional result is presented as physically established.

### 5.5 Which downstream claims need which level (from the corpus; open where not)

| Downstream claim | Level needed, as the corpus states it | Source |
| --- | --- | --- |
| O-RDY native readiness (#1147) | A producer that moves a ready marginal into place without an executed herald is *relocation*. Native classification therefore needs (ii) by a native producer, with any herald executed by the update. | #1147 Q8/Q9 owner answers |
| Sourced ready supply for record formation (MR★ §M.3 route (i)) | Either (iii) under a selection principle with a necessity assessment, or (i) under invariance over an admissible class with at least two inequivalent members, which is IR. | MR★ L1353–1366; PC-1 §4 |
| Emergent laws in Main | Taken as functions of \((\varphi,\text{partition},\mu_H)\) with \(\mu_H\) a realization datum, so (i) with the prior stated. Representation results do not by themselves derive the preparation. | Main Lemma 3 remarks |
| Physical measurement sourcing | Not determined from the records read. | open (§6 Q2) |
| Measurement independence, ledger item (xiv) | Copies of one seed are perfectly correlated, so they cannot serve as independent setting sources. Which level a sourced setting needs is not determined. | PLAN.md §11; open (§6 Q2) |

No claim read requires (iv).

***

## 6. Scope, limits, stops and open owner questions

**Scope.** The displayed update at \(q=2\) with linearity as an explicit local hypothesis (A, C-1, C-2, D). The counting measure on \((\mathbb Z/L_k)^3\), \(L_k=2^{k+4}\). Shell-uniform laws are a robustness check for A only (K2-sized tori). Rule Q for C-4 only, if routed here. Seed class \(2\times2\times2\). Accepted criteria exactly as in the round. Tested scales: \(k=2,3\) for ranks, all \(k\) only through paper proofs.

**Resource limits.** Local only. Each check finishes within ten minutes and 2 GB. Expected total under twenty minutes. K5 at \(k=4\) (about \(3.3\times10^4\) rows by \(4.8\times10^5\) columns) is attempted only within these limits; otherwise it is dropped and the drop reported. Nothing heavy, no CI dispatch.

**Stop conditions.** Any red control voids the affected verdicts (§A.29), and execution stops for that candidate. A provenance anomaly stops execution (§A.26). A step exceeding the limits stops, and a CI plan is proposed instead. A survey finding of a non-invariant native law, or of a corpus result contradicting Lemma N, stops execution and is reported to the owner before continuing.

**Not decided here.** L7 (access, locating, heralds) and L8 (setting control). Physical measurement sourcing. Any probability law for outcomes. Odd \(q\), \(q=2^{16}\) linear members, Q's breathers (#1461). Adoption of H-B, H-C3a or H-C3b. Any change to the posit ledger, including the measure-selection posit (iv).

**Open questions for the owner.**

1. **Q1 (routing).** Should C-4, maintained structures in Q (the frozen phase as record medium or shield), be executed here or left with #1461?
2. **Q2 (required level).** Which downstream claims, notably the physical measurement sourcing gate and setting sources for item (xiv), must be met at level (ii) or (iii), and which only at level (i) under IR?
3. **Q3 (premises).** Should H-B (a non-invariant native initial law, such as H-PH) or H-C3a/b (an open-boundary drive, an initial gradient) be opened as named hypotheses (§A.50 item 6)? Under Lemma N, (ii) or (iii) above the static value needs one of them.
4. **Q4 (weaker posit).** Is a search for a weaker alternative to measure selection (iv) in scope (§A.29 substratum rule; §A.50 item 2)? Every typicality verdict here rests on it.
5. **Q5 (proportionality).** If K1 confirms Lemma N, A's label follows from N and the K5 bracket (§7). Should execution then be limited to K1–K7 as controls, plus K6 as the one open measurement?

***

## 7. Self-check against the plan-review checklist

### 7.1 Arithmetic worked out at drafting (definitions only, not results)

\(\lvert B^{(r)}\rvert=8\binom{r+3}{3}\), verified by direct count for \(r\le6\). Seed-membership bits: \(\log_2(2^{16}/20)=11.68\) (G-full), \(\log_2(2^{16}/132)=8.96\) (G-cone). \(S_0\) is the round's ledger supply with three copies, \(2\lvert Z_k\rvert+11.68\).

| \(k\) | \(\tau_P\) | \(\lvert C^{(\tau_P)}\rvert\) | \(S_0\) (3 copies) | K5 bracket, 3 copies | \(S_0/\)upper | G-full, 2 copies | \(\log_2W_k\) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2 | 2 | 80 | 5 211.7 | [473.0, 489.0] | 10.7 | [123.7, 139.7] | 24 |
| 3 | 6 | 672 | 53 323.7 | [4 025.0, 4 041.0] | 13.2 | [123.7, 139.7] | 28 |
| 4 | 14 | 5 440 | 477 867.7 | [32 633, 32 649] | 14.6 | [123.7, 139.7] | 32 |
| 6 | 62 | 349 440 | 33 184 491.7 | [2 096 633, 2 096 649] | 15.8 | [123.7, 139.7] | 40 |

### 7.2 Checklist

**1. Test sensitivity.** Each decisive check has a construction on which it fails:

- K1: the nilpotent first-order rule, rank 0 at \(t=8\).
- K3: Q's period-4 site, which the search must find.
- K7: the masked fixture, rank 0 from outside the surface.
- K4: the masked fixture, a different sampled fraction.
- K5: the two-sided scorer check, a non-kernel environment must fail.
- K6: the translation calibration, a known nonzero gain.
- K8: \(h=0\).

N and the K5 bracket are theorems for bijective rules, so on the actual update they cannot fail unless the code or the rule is wrong. Their sensitivity is to code and rule errors, which the countercontrols exhibit. This is stated rather than presented as a test of the dynamics.

**2. Discriminability.** The typicality labels separate rates that are uniform in scale (NR) from rates that diverge from the window (DIV). The supply label separates a mechanism that amplifies supply across generations (\(g>16\)) from one whose supplied state encodes the answer (\(g\le16\)). The formation sub-candidates separate protection and emission (C-1, C-2) from drives (C-3, open). One limit, disclosed as a #1734-type hazard: by N, under any invariant law the typicality score \(\nu(E)\) does not depend on the mechanism at all. Typicality therefore cannot discriminate mechanisms. Discrimination among mechanisms rests only on the gain \(g\) (K6) and on the formation checks, and the plan does not use \(\nu(E)\) for that purpose.

**3. Non-predetermination.**

- *Predicted on paper.* For A at the accepted level, N with the K5 bracket gives \(s(k)\ge2\lvert\cup R_j\rvert-16\), which grows as \(2^{3k}\), against \(\log_2W_k=4k+16\). DIV, and hence OBSTRUCTED for A, follows from the dynamics' bijectivity and the accepted criterion P (fixed by the round, not by this plan). It does not follow from label order, score choice, background values or horizon, and NR's threshold is independent of the window constant. It is a prediction, disclosed here, and K1 and K5 check it.
- *Avoided by construction.* Comparing D with the round's \(S_0\) would force a reduction by definition, since \(Z_k\) is a causally sufficient region and the kernel condition is necessary and lies inside it (ratios 10.7 to 15.8 above). The plan therefore does not use \(S_0\) as the relocation comparator. RF uses the gain \(g\) over direct supply, which depends on the exact joint rank. The single-generation gain is bounded by \(16-11.68=4.3\) bits (G-full) or \(7.0\) (G-cone), which is below 16. RF can therefore hold only through multi-generation correlation, which K6 measures and nothing in the plan fixes.
- *Changed levels* would reduce supply by definition (fewer constraints), so they carry no label.
- *First-match hazard (#1738).* The labels are evaluated from predicates that are all computed and reported, and §5.3 shows each label reached by its calibration under the stated order. NS precedes NR, and the NR calibration has NS false. DIV excludes NR by definition, and both are reported.

**4. Satisfiability of validity conditions.**

- K1's expected rank holds because \(M\) is invertible (\(M^{-1}=PMP\)).
- K2 holds by T1 for powers of 2, and the \(L=6\) countercontrol asserts nothing forced.
- K3's countercontrol answer is the round's green C3.
- K4 needs rank at most 16 at G-site, so \(2^{20}\) samples resolve \(2^{-r}\) for every \(r\le16\). At \(r=16\) the expected count is 16, so the \(5\sigma\) band is wide but finite.
- K5's two-sided check is satisfiable: kernel elements exist whenever rank is below the column count, which holds since the columns number about \(2\lvert Z_k\rvert\gg r\).
- K6's calibration gives \(g=2\lvert R\rvert\) exactly, since the two readings are the same coordinates of the initial state.
- K7's masked fixture is bijective (\(v\) carries the inverse), so the bracket still holds while the annulus rank is 0.
- K8's control holds by the invariance of the frozen class shown in §3 C-4.
- \(L_k=2^{k+4}\) exceeds the configuration diameter at every tested \(k\).
- NS is not excluded by definition. Seed membership costs at least 8.96 bits, against \(\log_2W_k\ge24\), so NS fails only if the dynamics' ranks make \(s\) large.

***

## 8. Review, approvals and limits

1. One independent non-author review of this exact file, recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md) with its SHA-256.
2. A separate owner execution approval.
3. Execution by the designated writer, then one independent non-author review of the result.
4. Any merge needs its own owner decision.

No new premise is adopted, and no manuscript, Lean module, registry or AGENTS.md is changed. Physical measurement sourcing is **NOT PASSED**. Existing gates, suspensions and deferred statuses apply, including QX-4a and #1723.
