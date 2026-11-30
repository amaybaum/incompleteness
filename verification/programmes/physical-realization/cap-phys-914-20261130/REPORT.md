# CAP-PHYS under #914: execution report

## Standing

- **What this is.** The execution report of the accepted plan rev 1.1 (`PLAN.md` and `EVIDENCE.md` at commit `b60cfea07e7a3137d8b2af8b6ef133aaedcb8eef`, branch `research/cap-phys-914-20261130`). Model-written. Revision 1 answers the independent result review of commit `e8c76343` (verdict REVISE: RV1 to RV4, nits N-a to N-d). Revision 2 answers the review of revision 1 at `7c3ce4b9` (verdict REVISE: D1, D2 and one nit). Revision 2.1 applies the three nits of the review of `f4854db4`. Every changed label, score and verdict line is recorded with its original value in B5. Paper-only: reading of Main and the kernel statements it cites, literature read at the levels stated in B2, and derivations on paper in B4. No computation, enumeration, simulation or Lean build was run. No manuscript, census, registry or Issue is changed, and no premise is adopted.
- **Authorization to execute.** Owner `amaybaum`, 2026-11-30T14:55:26Z, recorded at #914 comment 7282165377 (item 5, quoting the decision text of 2026-11-30T14:48:35Z): "Approve execution under accepted plan `b60cfea0`." Lane 4 of five. Writer: Claude.
- **Pin.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. Line numbers are at this commit.
- **Structure.** Part A is checkpoint CK-1 (PLAN §2, §13): the answer to Q-O3, the fixed tolerance, the requirement map and $F^*$. Part B is Stages 2 to 4. Part A is committed before Part B.
- **Part A after CK-1.** Part A is unchanged from the CK-1 commit `434fd789` except for nit N-d: the wording of consumer 13 and one sentence on Main:760 in A3. The CK-1 commit holds the original.
- **Checkpoint CK-2 not run.** PLAN §13 item 3 and §16 require the CK-2 commit, carrying the B1 physical labels, to precede the route table. It was not run: B1 and B3 were first committed together, in `e8c76343`. The invariant "physical labels are fixed before yields" is therefore unmeasured. It cannot be cured after the fact. It is not an L0 condition under PLAN §9. The owner is being told. The label changes of revision 1 were made after the yields were known; all of them are demotions, recorded in B5.
- **Disclosure on CK-1.** Part A and Part B were written by the same writer in one session. The commit order records CK-1 first, as PLAN §16 requires. It does not isolate the requirement map from the writer's knowledge of the candidates, which PLAN §3 lists in advance.

***

## Part A. Checkpoint CK-1

### A1. Owner answers to the plan's questions

**Q-O3, answered.** Owner `amaybaum`, #914 comment 7282165377, item 5, verbatim:

> Q-O3 ruling: Individual — Every admissible observer has some finite information capacity, potentially different for each observer. Uniform — A common finite bound applies across the observer class and scope required by Main's finite-capacity premise. Individual finiteness does not imply uniform finiteness.
>
> Determine exactly which property Main's derivations consume, and investigate whether the stronger property can be physically justified or weakened. E3 remains outside the authorized scope.

**Mapping onto the plan's forms (fixed here, before any scoring).**

| Owner's term | Plan form | Reason |
|---|---|---|
| Individual: each admissible observer has some finite capacity, possibly different for each | K-IND for each observer, together with the per-observer bounds over time (U-T) and over protocols (U-P) that the observer's own scope requires | "Potentially different for each observer" fixes one bound per observer and none across observers. |
| Uniform: a common finite bound across the observer class and scope required by Main's premise | U-O, over the class Main's premise ranges over | "Common ... across the observer class" is the plan's U-O. |
| Main's own "uniform capacity bound" (Main:714) and "the uniform bound used" (Main:738) | K-IND, contrasted with K-OCC | PLAN §1: the uniformity in both is over the possible registrations at one locus against each actual occurrence. In the owner's terms this is a property of each individual observer, not the owner's "Uniform". |

The owner's ruling and Main use "uniform" for different properties. This report uses the plan's form names and never "uniform" alone.

**Q-O1 and Q-O2.** No answer was recorded. The defaults of PLAN §12 stand: imported quantum background (AMB-Q, not CIRC-Q) counts toward SUPPORTED-AMBIENT, labelled non-native, and the verdict is printed under both answers to Q-O1; $\hbar$ as a measured constant is admissible.

### A2. Fixed tolerance

$\delta^* = 0.01$. Every score in Part B is reported at $\delta = 0$ and at $\delta = \delta^*$.

### A3. Requirement map (Stage 1)

**Criterion.** Every consumer below uses exact labels: elements of $\mathcal C_V$ are distinct configurations, and laws are stated on them exactly. The criterion is perfect distinguishability, $\delta = 0$, throughout. No consumer states a tolerance.

**Fixed subsystem.** In Main, $V$ is one fixed proper subsystem, and $\mathcal C_V$ is one fixed set on which $\varphi$ and its iterates act for every time used (Definition, Main:42; Lemma 2, Main:50; every theorem below fixes one $\mathcal C_V$). The kernel does the same: `finite_horizon_equivalence` takes one type `V` for trajectories `Traj V K` (`OIBridge/Equivalence.lean:462`), and `finiteRootedRealizable_iff_pper` takes one `Fintype V` for a family `Γ : ℕ → Matrix V V ℝ` over all times (`OIBridge/RootedClassificationAllTime.lean:192`). In the formalism, a bound over time and over the protocols an observer runs is therefore part of what one finite $\mathcal C_V$ means. Physically it is a separate requirement: one physical subsystem must keep one finite set of distinguishable states over every time and protocol the result uses. A recorder that adds a cell each tick (control C-4) is not one observer in Main's sense; it is a sequence of partitions.

| # | Consumer | Location | Quantifier feature | Form consumed | Scale or class of $V$ |
|---|---|---|---|---|---|
| 1 | Definition, Lemma 1 | Main:42, :48 | One fixed observer, "finitely many distinguishable internal states" | K-IND($0$) | any observer |
| 2 | "uniform capacity bound"; (xv) | Main:714, :738 | Possible states at one locus against each occurrence | K-IND($0$) (the K-IND/K-OCC contrast) | any locus |
| 3 | Stochastic-inverse lemma | Main:135 | One finite square stochastic matrix | K-IND($0$) at one step | any |
| 4 | Readback lemma | Main:175 | Visible histories over a finite window | K-IND($0$) over a finite horizon | any |
| 5 | Finite-horizon equivalence; process dilation | Main:558, :528; kernel `finite_horizon_equivalence`, `S_imp_D` | "Fix a finite visible alphabet and a finite accessible horizon $K$" | K-IND($0$) with U-T over one finite horizon | any |
| 6 | Characterization theorem | Main:548, :554 | A time-homogeneous process on one finite $\mathcal C_V$; "every finite accessible horizon $K \geq k+1$" on that same set | U-T over unboundedly many horizons | any |
| 7 | Recurrence theorems (on a finite representative) | Main:115, :139, :145 | One finite $\mathcal C_V \times \mathcal C_H$ for every $t$ | U-T over all times (the hidden finiteness is the finite-representative scope, outside CAP-PHYS) | any |
| 8 | Rooted all-time classification | Main:652; kernel `finiteRootedRealizable_iff_pper` | One finite $\mathcal C_V$, "at every $t \geq 0$" | U-T over all times | any |
| 9 | Intervention dilation | Main:492 | One realization "serving all action sequences" of a finite action alphabet and horizon | U-P over a finite family | any |
| 10 | Uniform continuum realization; the envelope of the abstract | Main:608, :20, :786 | "Fix $d$ ... an outcome bound $m$, a horizon $K$, and $\varepsilon$"; one realization for every protocol in the envelope, through a finite net | U-P over a finite family (the net) for each fixed $\varepsilon$; not over all precisions (Main:574) | laboratory experiments |
| 11 | Horizon-scale count | Main:226 | Lemma 1 applied to "a visible sector bounded by the cosmological horizon", with $\epsilon \sim l_p$, giving $\ln|\mathcal C_V| \sim 10^{183}$ | K-IND($0$) for one horizon-scale $V$, with a Planck-scale cell floor | cosmological horizon |
| 12 | Observer selection | Main:760 | "for any partition $V$ of bounded coupling-graph diameter" in a finite bijective $(S,\varphi)$ | No capacity bound across partitions: it uses the finite representative and a diameter bound, not a common bound on $|\mathcal C_V|$ | partitions of a finite representative |
| 13 | Infinite-region completion | Main:600, :226 | Finite regions of the lattice, with region size and region configuration space unbounded across the family, "assembled from finite-region stages" | K-IND for each region; no common bound across regions | lattice regions of every finite size |

Consumers 1 to 10 and 13 apply to $V$ of any scale; the text's applications range from laboratory partitions (Main:770; consumer 10) to the horizon scale (consumer 11).

**No consumer uses U-O.** Every theorem read fixes one finite $\mathcal C_V$ and is stated for each finite alphabet separately. No theorem has a bound common to a class of observers as a hypothesis. The observer-selection theorem (12) ranges over partitions but takes no common capacity bound. The infinite-region completion (13) uses a family with no common bound. Main:760's "$\varepsilon$ absorbs typical-set and finite-size corrections" was not checked for a hidden dependence on $|\mathcal C_V|$. Search scope: the consumers above, the §1.2 Remark's list (Main:62), the ledger's consumer statement (Main:738), and every occurrence of $\mathcal C_V$ in Main.

### A4. $F^*$

$$F^* = \{\text{K-IND}(0),\ \text{U-T (per observer, over all times)},\ \text{U-P (per observer, over finite protocol families)}\}.$$

U-O is not in $F^*$. In the owner's terms (A1), Main's derivations consume the Individual property: one finite bound for each observer over its own scope, including all times for consumers 6 to 8. They do not consume the owner's Uniform property. Consumer 11 is fenced by PLAN §10 (Part B, B8).

### A5. Weaker alternatives (pointers only; not assessed)

- Consumers 3 to 5, 9 and 10 use one finite horizon or a finite family. For them, U-T and U-P reduce to finitely many per-moment or per-protocol K-IND bounds. Only consumers 6 to 8 use a bound over unboundedly many times. Restricting those to accessible horizons would remove the all-time requirement; whether their conclusions survive that restriction is not assessed.
- Consumers 11 and 13 use the lattice; the others are stated for the general Definition. CP-0 could stand in for (xv) only for lattice-model statements.

**End of CK-1.**

***

## Part B. Stages 2 to 4

### B1. Stage 2: premises and labels

Physical labels were assigned before any yield in B3, but without the CK-2 checkpoint (Standing). Provenance classes and flags are as in PLAN §4. Labels changed in revision 1 are marked "(rev 1)"; their original values are in B5.

**Quantifier of P1.1 and P1.2 (rev 1).**
- **Why a quantifier is needed.** B4.2 needs the bound for every state in the candidate set. So P1.1 and P1.2 are bounds over a set of possible states of $V$, not over its actual state.
- **The set.** It is fixed here as the *reachable set* $\mathcal R_T$: the states of $V$ attainable within the time window $[0,T]$ from the support of the initial ensemble under the dynamics.
- **Which consumers each form serves.**
  - For finite $T$, the bound serves K-IND at one moment and U-T over a finite horizon (consumers 3 to 5, 9 and 10).
  - P1.T extends it to every $T$.
  - Under A3's fixed-subsystem reading, Main's one set $\mathcal C_V$ for all times needs the all-time form, so consumers 1, 2 and 6 to 8 need P1.T.
  - (rev 2) Reconciliation with A3 and A4, which class consumers 1 and 2 as K-IND(0). For a fixed $V$, the Definition and Lemma 1 already carry the all-time set: the one finite $\mathcal C_V$ they state is the set for every time (A3, "Fixed subsystem"). Read for a fixed subsystem, K-IND(0) for consumers 1 and 2 is therefore the all-time form. Among the theorems, a bound over unboundedly many times is used by consumers 6 to 8 (A3). Part A is frozen and is not edited.
- **Status.** P1.1, P1.2 and P1.T are all bounds of the kind Main:714 says finite resolution does not supply: a supremum over possible states. Under PLAN §5, observation of actual observers supports at most K-OCC, so none of the three is supported empirically.

| Id | Premise (physical property, then representation) | Class | Physical label and reason | Empirical |
|---|---|---|---|---|
| P0.1 | Site factorization: the configuration space is a product over sites (ledger (viii)). | NAT (posit) | PROVISIONAL: locality of physics motivates it; Main:738 states that "the dynamics alone has not been shown to select the identification". | ABSENT |
| P0.2 | Each site holds a value in a finite group $G$ (ledger (xiii)). | NAT (posit) | ABSENT: Main:738 states (xiii) as "a posit of the selected lattice model, not derived and not an axiom of OI"; no independent motivation for the finiteness of $G$ is located in Main or its ledger. Companion papers are downstream of Main and cannot supply it. | ABSENT |
| P0.3 | The observer occupies a fixed, finite set of $n$ sites. | NAT | PROVISIONAL: observers are localized; the count of sites depends on a lattice scale that Main does not fix. | ABSENT |
| P1.1 | (rev 1) Every state in $\mathcal R_T$ has mean energy above the ground state at most $E$, $\operatorname{Tr}(\rho H_V) - E_0 \le E$, for a local Hamiltonian $H_V$ with bounded interaction energy. | AMB-Q, AMB-C | PROVISIONAL (rev 1). Motivation independent of observing observers: by energy conservation and finite propagation speed, the energy in $V$ at time $t \le T$ is at most the energy initially in its causal past region. A bound follows if every configuration in the ensemble's support has bounded energy in that region. That condition is itself a supremum over possible states (of the environment), motivated only as the standard bounded-energy (microcanonical) idealization: a plausible mechanism, not an independent justification. | ABSENT (rev 1): a set-level claim (PLAN §5) |
| P1.2 | (rev 1) Every state in $\mathcal R_T$ has mean-square size at most $R^2$, $\operatorname{Tr}(\rho\sum_i|x_i|^2) \le R^2$, for a fixed set of constituents. | AMB-Q | PROVISIONAL (rev 1). Where $V$ is a region (as under ledger (viii)), confinement is the definition of $V$, but constituents then enter and leave and the particle number varies (P1.3a, SK-8). Where $V$ is a bound system with fixed constituents, a size bound over all its reachable states is plausible, not independently derived: highly excited bound states are unboundedly large (B4.3). | ABSENT (rev 1): a set-level claim |
| P1.3a | (rev 1, new) The particle number in $V$ is fixed, or bounded by the energy budget with rest energy counted (massive constituents only, $N \le E_{\rm tot}/mc^2$). | AMB-Q | PROVISIONAL: it holds for a closed bound system of massive constituents; it fails for an open $V$ exchanging particles with $H$; it does not bound massless quanta. | OPEN |
| P1.3 | (rev 1, scope narrowed) Discreteness: the operator $H' = (H_V - E_0)/E + \sum_i|x_i|^2/R^2$ has a finite counting function $N(\Lambda) = \operatorname{rank} 1_{[0,\Lambda]}(H') < \infty$ for every $\Lambda$. | AMB-Q, EMP | SUPPORTED within this scope only: a fixed (or P1.3a-bounded) number of massive non-relativistic particles with stable interactions (stability of matter, from memory) under the $H'$ confinement. The field form is a different premise: free fields in a strict cavity of size $R$ with boundary conditions, not $H'$'s size term. In a Fock description of an open $V$ exchanging particles with $H$, the counting function can be infinite. Finitely many species does not bound particle number. Weak gravity is assumed. | SUPPORTED within scope (observed discrete spectra of bound systems) |
| P1.4 | Bekenstein's bound $S \le 2\pi E R/\hbar c$ applies to the observer. | AMB-Q, AMB-G | PROVISIONAL: its hypotheses (a complete system, weak gravity) are not verified first-hand for a proper subsystem coupled to $H$ (B2). | OPEN |
| P1.T | H-CAP-T: P1.1 and P1.2 hold for every $T$, with one $E$ and one $R$. | AMB-Q, AMB-C | PROVISIONAL: as P1.1 and P1.2. In addition, an open subsystem keeps exchanging energy with $H$, and the causal past region grows with $T$. | ABSENT |
| P1.P | (rev 1) P1.1 and P1.2 hold, with one $E$ and one $R$, over the protocols of one finite family. | AMB-Q, AMB-C | PROVISIONAL (rev 1): a maximum over finitely many set-level bounds, each PROVISIONAL. | ABSENT (rev 1) |
| P2.1 | Orthogonalization time bound (Margolus–Levitin, Mandelstam–Tamm) for an isolated system with finite mean energy above ground; finite duration $T$. | AMB-Q | SUPPORTED as a statement about isolated systems (B2); its application to an open subsystem is not verified. | OPEN |
| P3.1 | Finitely many coupling channels of finite bandwidth and power, with nonzero noise; finite $T$. | AMB-C (classical), AMB-Q (quantum) | PROVISIONAL: plausible; no independent motivation for the finiteness of the channel count beyond P1.2. | OPEN |
| P4.1 | Influence propagates within a light cone or Lieb–Robinson cone. | AMB-C | SUPPORTED: observed finite signal speed. | SUPPORTED |
| P4.2 | A positive cell floor at the Planck scale. | AMB-G | Fenced by PLAN §10 (E3-adjacent); not labelled. | — |
| P5.1 | Finitely many degrees of freedom (atomism); bounded range of each (from finite energy and size); a classical thermal noise floor $\sigma > 0$ at temperature above zero. | AMB-C, EMP | PROVISIONAL: atomism and $T > 0$ are observed, but the classical noise model is applied in a regime (low temperature, atomic scale) where classical mechanics does not hold. The bounded range is a set-level bound of the P1.1 kind. | ABSENT for the range bound |
| P6.1 | Erasure costs at least $kT\ln 2$ per bit (Landauer); a finite free-energy budget. | AMB-C | SUPPORTED as a statement about erasure; read from memory (B2). | OPEN |
| P6.2 | A stable record held to error $\delta$ needs a barrier of order $kT\ln(1/\delta)$; a finite barrier budget. | AMB-C | PROVISIONAL: plausible; no first-hand source read. | OPEN |

### B2. Literature read, and at what level

| Source | Level read for this unit | Used for |
|---|---|---|
| N. Margolus and L. B. Levitin, Physica D 120, 188 (1998), arXiv:quant-ph/9710043 | Abstract: a bound on the number of distinct states an isolated system passes through per unit time, depending only on $E - E_0$ | P2.1 |
| S. Deffner and S. Campbell, J. Phys. A 50, 453001 (2017), arXiv:1705.08023 | Abstract: review of the Mandelstam–Tamm and Margolus–Levitin bounds | P2.1 |
| H. Casini, Class. Quantum Grav. 25, 205021 (2008), arXiv:0804.2182 | Abstract: the Bekenstein bound in flat space as positivity of the vacuum-relative entropy of a local region | P1.4 |
| R. Bousso, Rev. Mod. Phys. 74, 825 (2002), arXiv:hep-th/0203101 | Abstract only; its statement of Bekenstein's bound and hypotheses was not read for this unit | P1.4 (hypotheses not verified) |
| S. Lloyd, Nature 406, 1047 (2000), arXiv:quant-ph/9908043 | Abstract: processing speed limited by energy, amount of information by the number of degrees of freedom | context for CP-2, CP-5 |
| V. Giovannetti et al., Phys. Rev. Lett. 92, 027902 (2004), arXiv:quant-ph/0308012 | Abstract: exact classical capacity of the lossy bosonic channel; the abstract does not state the energy constraint | P3.1 (finiteness not verified) |
| F. Del Santo and N. Gisin, Phys. Rev. A 100, 062107 (2019), arXiv:1909.03697 | Abstract: proposes finite information quantities against the principle of infinite precision | comparator only |
| J. D. Bekenstein (1981); C. E. Shannon (1949); A. S. Holevo (1973); E. H. Lieb and D. W. Robinson (1972); R. Landauer (1961); C. H. Bennett (1982) | Not read first-hand; statements from memory | no yes in B3 rests on them |

### B3. Stage 3: routes and yields

Entries are yes / no / OPEN, with mathematical, physical and empirical labels and provenance. (rev 2) A route's empirical label is that of its weakest premise in B1: ABSENT if any premise is ABSENT, otherwise OPEN if any premise is OPEN, otherwise SUPPORTED. The two K-IND values are for $\delta = 0$ and $\delta^* = 0.01$. U-T is over all times; U-P is over a finite family. K-OCC is always scored. A route that yields no K-IND yields no U-form (consistency, PLAN §6).

| Route | Premises | K-OCC | K-IND (0 / δ*) | U-T | U-P | Math | Physical | Empirical (rev 2) | Class, flags |
|---|---|---|---|---|---|---|---|---|---|
| R0 (CP-0) | P0.1, P0.2, P0.3 | yes | yes / yes | yes (sites fixed) | yes | VALID (B4.1) | ABSENT (P0.2) | ABSENT | NAT |
| R1 (CP-1, confinement) | P1.1, P1.2, P1.3a, P1.3 | yes | yes / yes | no without P1.T | yes with P1.P | VALID (B4.2) | PROVISIONAL (rev 1; P1.1, P1.2, P1.3a) | ABSENT | AMB-Q, AMB-C; unlinked (SK-5) |
| R1-T (R1 with H-CAP-T) | P1.1–P1.3, P1.3a, P1.T | yes | yes / yes | yes | yes | VALID (B4.2) | PROVISIONAL (P1.1, P1.2, P1.3a, P1.T) | ABSENT | AMB-Q, AMB-C; unlinked |
| R1-B (CP-1, Bekenstein) | P1.1, P1.2, P1.4 | OPEN | OPEN / OPEN | OPEN | OPEN | OPEN (bound not read first-hand; the step from entropy to a count of distinguishable states not derived) | PROVISIONAL (P1.1, P1.2, P1.4) | ABSENT | AMB-Q, AMB-G |
| R2 (CP-2 alone) | P1.1, P2.1 | yes for the states visited in time $T$ (abstract-level statement) | no / no | no | no | INVALID for K-IND (B4.3) | PROVISIONAL (rev 1; P1.1; P2.1 is SUPPORTED for isolated systems) | ABSENT | AMB-Q |
| R3 (CP-3 alone) | P3.1 | OPEN | no / no | no | no | INVALID for K-IND (B4.4) | PROVISIONAL | OPEN | AMB-C, AMB-Q |
| R4 (CP-4 alone) | P4.1 | no | no / no | no | no | INVALID (B4.5) | SUPPORTED | SUPPORTED | AMB-C |
| R4-0 (CP-4 with CP-0) | P4.1, P0.1–P0.3 | as R0 | as R0 | as R0 | as R0 | VALID | ABSENT | ABSENT | NAT, AMB-C |
| R4-1 (CP-4 with CP-1) | P4.1, P1.1–P1.3, P1.3a | as R1 | as R1 | no: the cone grows with $t$ and bounds no inflow of energy over all times | as R1 | VALID for K-IND | PROVISIONAL (rev 1; as R1) | ABSENT | AMB-Q, AMB-C |
| R4-P (CP-4 with a Planck cell floor) | P4.1, P4.2 | — | — | — | — | — | — | — | fenced (B8) |
| R5 (CP-5, classical noise) | P5.1 | yes | vacuous (rev 1): under unbounded-support noise no two states are perfectly distinguishable, so $|\mathcal C_V(0)| = 1$, which cannot serve $|\mathcal C_V| \ge 2$ / yes | no without P1.T | yes | VALID (B4.6) | PROVISIONAL | ABSENT | AMB-C, EMP |
| R6 (CP-6, erasure) | P6.1 | OPEN | no / no | no | no | INVALID for K-IND (B4.7) | SUPPORTED (P6.1) | OPEN | AMB-C |
| R6-S (CP-6, stability) | P6.2 | OPEN | no / no | no | no | INVALID for K-IND (B4.7) | PROVISIONAL | OPEN | AMB-C |

**Owner's outcomes per candidate (PLAN §6).**
- CP-0: (a), and (b) for U-T and U-P, mathematically, at physical ABSENT.
- CP-1: (a) and (b) for U-P, mathematically, at physical PROVISIONAL (rev 1); (b) for U-T only with H-CAP-T, PROVISIONAL.
- CP-2, CP-3, CP-6: (c) for K-IND.
- CP-4: (c) alone; it adds nothing to CP-0 or CP-1 for K-IND.
- CP-5: (a) at $\delta^*$ only, PROVISIONAL.

**Weakest extra premise for U-T (PLAN §6).** H-CAP-T (P1.T): the bounds of P1.1 and P1.2 over the reachable set hold for every time window, with one $E$ and one $R$. Status: a candidate hypothesis, posited, physical PROVISIONAL. Not adopted; naming it is not support for it.

### B4. Derivations and countermodels

**B4.1 (R0).** On $n$ sites with two slices each valued in $G$, the configurations number $|G|^{2n}$, so at most $|G|^{2n}$ states are distinct at either tolerance. With the site set fixed over time and protocols, the same bound holds for all of them.

**B4.2 (R1).**
- **Setup.** States of $V$ in the candidate set (the reachable set $\mathcal R_T$, B1) are density operators $\rho_k$, $k = 1, \ldots, M$, with $\operatorname{Tr}(\rho_k H') \le 2 =: E'$ for every $k$ by P1.1 and P1.2, and $H' \ge 0$. The bound is used for every state in the set: it is a supremum over possible states. Suppose a measurement $\{E_k\}$, $\sum_k E_k \le I$, identifies each state with $\operatorname{Tr}(E_k\rho_k) \ge 1-\delta$.
- **Tail bound.** Let $P = 1_{[0,\Lambda]}(H')$ and $Q = I - P$. Since $H' \ge \Lambda Q$, $\eta := \operatorname{Tr}(\rho_k Q) \le E'/\Lambda$.
- **Splitting.** Expand $\operatorname{Tr}(\rho E) = \operatorname{Tr}(\rho PEP) + \operatorname{Tr}(\rho PEQ) + \operatorname{Tr}(\rho QEP) + \operatorname{Tr}(\rho QEQ)$.
  - By the Cauchy–Schwarz inequality for the form $(A,B) \mapsto \operatorname{Tr}(\rho A^\dagger B)$, $|\operatorname{Tr}(\rho PEQ)| \le \operatorname{Tr}(\rho PE^2P)^{1/2}\operatorname{Tr}(\rho Q)^{1/2} \le \sqrt\eta$, and likewise for the other cross term.
  - $\operatorname{Tr}(\rho QEQ) \le \eta$.
  - $\operatorname{Tr}(\rho PEP) \le \operatorname{Tr}(PEP)$, since $\|P\rho P\| \le 1$.

  So $\operatorname{Tr}(E_k\rho_k) \le \operatorname{Tr}(PE_kP) + 3\sqrt\eta$.
- **Count.** Summing over $k$, $M(1 - \delta - 3\sqrt\eta) \le \operatorname{Tr}(P\sum_k E_k P) \le N(\Lambda)$. With $\Lambda = 36E'/(1-\delta)^2$, $3\sqrt\eta \le (1-\delta)/2$, hence
$$M \le \frac{2\,N\!\left(36E'/(1-\delta)^2\right)}{1-\delta},\qquad 0 \le \delta < 1,$$
which is finite by P1.3.
- **Extensions.** With P1.T the same $E'$ serves every time, giving U-T. With P1.P it serves every protocol of a finite family, giving U-P. The bound depends on the observer through $N$, $E$ and $R$; nothing in it is common to a class.

**B4.3 (R2).** Countermodel to K-IND from P1.1 and P2.1 alone: the bound states of hydrogen below the ionization energy are infinitely many, mutually orthogonal and stationary, and all have energy between $E_0$ and $E_0 + 13.6\ \text{eV}$. The speed limit bounds the states traversed along one trajectory in time $T$, not the set of distinguishable states. The size premise P1.2 is what R1 adds.

**B4.4 (R3).** Countermodel: an observer with an internal continuous register coupled to $H$ only through one band-limited, noisy channel. P3.1 holds, and the register's set of distinguishable states is not constrained by the channel. CP-3 bounds information acquired, not capacity.

**B4.5 (R4).** Countermodel: a classical field in a bounded region has infinitely many modes. This is the continuum form of the statement of `cells_need_positive_floor` (a region's volume without a positive cell floor gives no bound).

**B4.6 (R5).**
- At $\delta^*$: let each of $n$ degrees of freedom lie in a range of length $B$ and carry independent Gaussian noise of variance $\sigma^2$. Identification with error at most $\delta$ needs disjoint decision regions $D_k$ with $P_k(D_k) \ge 1 - \delta$.
- Each $P_k$ has density at most $(2\pi\sigma^2)^{-n/2}$. With probability at least $1-\eta$ its output lies in the range enlarged by $c\sigma\sqrt n$ on each side, for a constant $c$ fixed by $\eta$.
- So each $D_k$ has volume at least $(1-\delta-\eta)(2\pi\sigma^2)^{n/2}$ inside the enlarged box, and $M \le (B + 2c\sigma\sqrt n)^n / ((1-\delta-\eta)(2\pi\sigma^2)^{n/2})$.
- At $\delta = 0$, the outputs of any two states overlap, so no two are perfectly distinguishable.

**B4.7 (R6, R6-S).**
- Countermodel for P6.1: reversible recording (Bennett, from memory) writes records without erasure. The erasure bound constrains the number of erasures, not the state set.
- Countermodel for P6.2: a classical potential with infinitely many wells in a bounded region, separated by barriers of height $kT\ln(1/\delta)$. The barrier budget bounds no count of wells without a premise on how much matter or energy each well needs, which is P1.2 and P1.3 again.

### B5. Consistency check and corrections (PLAN §6)

**Consistency check.** No route in B3 is scored yes on a U-form and not on K-IND at the same $\delta$.

**Corrections (revisions 1 and 2).** Rows from revision 1 follow the independent result review of `e8c76343`; rows marked rev 2 follow the review of `7c3ce4b9`. Every correction lowers or narrows a label or a verdict line; none raises one. The empirical columns are new assignments, not corrections.

| Item | Original | Corrected | Reason |
|---|---|---|---|
| P1.1 quantifier | the observer's mean energy, unquantified | over the reachable set $\mathcal R_T$ | B4.2 uses the bound for every state in the candidate set (RV1) |
| P1.1 physical | SUPPORTED | PROVISIONAL | the support cited was observation of actual observers; a set-level bound is a supremum over possible states (RV1) |
| P1.1 empirical | not stated (EMP class) | ABSENT | PLAN §5: observations of actual observers support at most K-OCC (RV1) |
| P1.2 quantifier, physical, empirical | unquantified; SUPPORTED; not stated | over $\mathcal R_T$; PROVISIONAL; ABSENT | as P1.1 (RV1) |
| P1.P physical, empirical | SUPPORTED; not stated | PROVISIONAL; ABSENT | a maximum of set-level bounds (RV1) |
| P1.3 scope | finitely many species; fields in a cavity | fixed or energy-bounded number of massive particles with stable interactions under $H'$; fields only in a strict cavity, a separate premise | RV2 |
| P1.3a | absent | added, PROVISIONAL | RV2 |
| P1.T | "$E$ and $R$ bounded over every time" | P1.1 and P1.2 for every $T$; reconciled with A3's fixed-subsystem reading (B1) | RV1 |
| P0.2 reason | cited SM:96 | citation removed | the passage concerns other premises, and SM is downstream of Main (N-a) |
| R1 physical | SUPPORTED-AMBIENT | PROVISIONAL | follows from P1.1, P1.2, P1.3a |
| R4-1 physical | SUPPORTED-AMBIENT | PROVISIONAL | as R1 |
| R2 physical | SUPPORTED | PROVISIONAL | its premise P1.1 is now PROVISIONAL; R2 yields no K-IND in either case |
| R5 K-IND at $\delta = 0$ | "yes, degenerate" | vacuous | $|\mathcal C_V(0)| = 1$ cannot serve $|\mathcal C_V| \ge 2$ (N-c) |
| B7 SK-4 for R1 | "No supremum is used for K-IND" | P1.1 and P1.2 are suprema over $\mathcal R_T$ | RV1 |
| Empirical column of B1 (rev 2 record) | not stated | assigned for every premise in revision 1 | PLAN §5 asks for three levels. The labels are new assignments, not corrections. P4.1 is newly empirical SUPPORTED; this affects no yield and no verdict |
| Empirical column of B3 (rev 2) | not stated | assigned by the weakest-premise rule of B3 | PLAN §5 asks for three levels per route. R3, R6 and R6-S receive empirical OPEN, printed beside the B8 lines (rev 2.1); route-level empirical labels do not feed the decision rule |
| Default verdict line | L2 INDIVIDUAL-ONLY (original); L3 NOT-JUSTIFIED (rev 1) | L4 INCONCLUSIVE (rev 2) | Revision 1 replaced L2 because of the corrected labels of P1.1, P1.2 and P1.3a. Revision 2 replaced L3 because revision 1's L3 rested on a capping reading of "decided" that PLAN §9 does not contain and that was chosen after the scores (D1). Under the plan's text, OPEN entries remain, so L3 does not hold |
| Alternative verdict line (Q-O1 not counting AMB-Q) | L3 NOT-JUSTIFIED (original and rev 1) | L4 INCONCLUSIVE (rev 2) | OPEN entries remain on counted routes (D1) |

### B6. Controls (evaluated before the verdict)

| Id | Case | Scoring obtained | Required | Status |
|---|---|---|---|---|
| C-1(a) | Target-citing motivation | CIRC-T; physical ABSENT; not counted | same | pass |
| C-1(b) | Holevo bound in register-dimension form, $\log d$ | Presupposes a finite register dimension (the target) and uses quantum finite dimension: CIRC-T and CIRC-Q | same | pass |
| C-1(c) | $A/4$ applied to the observer's region | Derived from horizon or area physics: E3-ROUTE, not scored | same | pass |
| C-1(d) | Bekenstein at the observer's own scale | AMB-Q with AMB-G (route R1-B); not NAT; not E3-ROUTE | same | pass |
| C-2 | Prefix-free-code locus | K-OCC yes; K-IND no at both tolerances (infinitely many codewords) | same | pass |
| C-3 | $n$-bit registers, $n = 1, 2, \ldots$; R1 with $E$, $R$ unrestricted over the class | K-IND yes for each member; U-O no: B4.2's bound grows with $N$, $E$, $R$ | same | pass |
| C-4 | Recorder adding one cell per tick | K-IND yes at each moment; U-T no. Stage 1 (A3): not one observer in Main's sense | same | pass |
| C-5 | Classical particle in a box at bounded energy, no resolution premise; statements of `modes_must_be_finite`, `cells_need_positive_floor` | K-IND no at $\delta = 0$ and at $\delta^*$ (a continuum of noiseless positions); no; no | same | pass |
| C-6 | Statements of `finite_of_boundary_modes`, `card_le_pow` | K-IND($0$) yes, VALID (kernel, one `CV`); U-O yes with one $d$ and one $N$, as an on-paper instantiation for each member | same | pass |
| C-7 | Constructed table: one route yes on U-O, no on K-IND | Detected as a scoring error | same | pass |

All controls pass. No control is vacuous: each case was scored with the B3 procedure.

### B7. Maximum-skepticism pass

Applied to R1 (K-IND, U-P), R1-T, R5 and the lines printed in B8. Revision 1 reran SK-4 and SK-8 for R1 (RV1, RV2). Checks can only demote.

| Route | SK-1 | SK-2 | SK-3 | SK-4 | SK-5 | SK-6 | SK-7 | SK-8 | Result |
|---|---|---|---|---|---|---|---|---|---|
| R1 | Premises name energy, size, particle number and spectra only | $V$ is open: $H_V$ is a local Hamiltonian with the interaction split by convention; the reduced state's mean energy is what P1.1 bounds; weak gravity assumed | δ-distinguishability (PLAN §1) is single-shot identification, which is what B4.2 bounds; a $\mathcal C_V$ of exact labels needs perfectly distinguishable states, the $\delta = 0$ case | (rev 1) P1.1 and P1.2 are suprema over the reachable set $\mathcal R_T$, and P1.P is a maximum of such suprema. Their motivation (energy conservation and locality over a bounded-energy ensemble) moves the supremum to the environment's possible states and does not remove it. Demoted to PROVISIONAL | No interface map from OI's observer to $H_V$, $E$, $R$: unlinked; label capped at SUPPORTED-AMBIENT | No $\hbar$ value, no calibration, no boundary count enters; Q-O2 is not needed | No count of underlying configurations; at horizon scale the route is fenced (B8) | Offloading records: no effect on $\mathcal C_V$. A growing observer: breaks U-T only. Infinitely many light species: breaks P1.3. (rev 1) Particle exchange with $H$: in a Fock description the particle number in $V$ is unbounded unless P1.3a holds, and massless quanta are not bounded by it; the counting function can then be infinite. Strong gravity: outside scope | Demoted to PROVISIONAL (rev 1); scope narrowed to closed observers of massive constituents in weak gravity, or fields in a strict cavity |
| R1-T | as R1 | Energy flows into an open $V$; the cone of CP-4 bounds no inflow over all times | as R1 | P1.T is a named premise | as R1 | as R1 | as R1 | A growing or heating observer defeats it | Kept at PROVISIONAL |
| R5 | as R1 | The classical noise model is outside its domain at low temperature | At $\delta = 0$ the count is degenerate ($1$), so it cannot serve a $\mathcal C_V$ with $|\mathcal C_V| \ge 2$ | none | unlinked | none | none | A quantum register: the classical model fails | Kept at PROVISIONAL, $\delta^*$ only |

A further check on R1 alone: OI proposes that quantum mechanics is the effective description an embedded observer obtains, and R1 uses a quantum description of the observer itself as ambient background. Under PLAN §4 this is not CIRC-Q, since no result Main derives from (xv) or Lemma 1 is used, and the Hilbert space of $V$ is not assumed finite-dimensional. It is imported and non-native, and Q-O1's alternative answer excludes it; both lines are printed in B8.

### B8. Verdict (PLAN §9; generated from the corrected scores of B3, B5, B6 and B7)

**Controls.** All pass (B6). No scoring error stands (B5). The commit order puts CK-1 first. CK-2 was not run (Standing).

**Decidedness (rev 2).** PLAN §9 at `b60cfea0`: L3 holds when "No route justifies K-IND, and every route is decided (no OPEN)"; L4 is "Otherwise. Text: the OPEN items that blocked L1 to L3." PLAN §6 scores every route on every form of $F^*$ "(and K-OCC, always)", so OPEN entries in the K-OCC column count. Revision 1 applied a capping reading, in which a route with physical label below SUPPORTED counts as decided whatever its OPEN entries. That reading was considered; it is not the plan's rule and was chosen after the scores, so it is not applied.

**Under Q-O1 as answered by default (imported AMB-Q counted):**

> **L4 INCONCLUSIVE.** No route justifies K-IND(0), and OPEN items remain, so L3 does not hold.
> - OPEN items that blocked L1 to L3:
>   - R1-B: K-OCC, K-IND at $\delta = 0$ and $\delta^*$, U-T and U-P yields, and its mathematical label. Bekenstein's bound was not read first-hand, and the step from entropy to a count of distinguishable states is not derived.
>   - The K-OCC entries of R3, R6 and R6-S.

Facts beside the line (not part of the rule):
- The empirical labels of R3, R6 and R6-S are OPEN (B3). Route-level empirical labels do not feed the decision rule.
- Every route that yields K-IND(0) mathematically has physical ABSENT (R0, R4-0, from P0.2) or PROVISIONAL (R1, R1-T, R4-1, from P1.1, P1.2 and P1.3a).
- R1-B's physical PROVISIONAL comes from P1.1 and P1.2, not from the unread source.
- R5 is vacuous at $\delta = 0$ and PROVISIONAL at $\delta^*$.
- R2, R3, R4, R6 and R6-S yield no K-IND (B4.3 to B4.7).
- K-OCC: yes for R0, R1, R1-T, R4-0, R4-1 and R5 at their labels, and for R2 for the states visited in time $T$; OPEN for R1-B, R3, R6 and R6-S; no for R4.
- E3-ROUTE routes excluded: C-1(c)'s $A/4$ use, R4-P.
- Main's "uniform bound" (Main:714, :738) is K-IND.

**Under Q-O1's alternative answer (imported AMB-Q not counted):**

> **L4 INCONCLUSIVE.** No route justifies K-IND(0), and OPEN items remain, so L3 does not hold.
> - Not counted (AMB-Q): R1, R1-T, R1-B, R2, R4-1. "Not counted" governs only whether a route's support counts toward justification; R1-B is still a route, and its OPEN entries block here as under the default.
> - OPEN items that blocked L1 to L3:
>   - R1-B: K-OCC, K-IND at $\delta = 0$ and $\delta^*$, U-T and U-P yields, and its mathematical label.
>   - The K-OCC entries of R3, R6 and R6-S.

Apart from R1-B, this line's L4 rests on the K-OCC entries counting toward decidedness. The plan's text does not settle this; §6's "(and K-OCC, always)" supports the inclusive reading the report adopts, which gives the weaker verdict.

Facts beside the line (not part of the rule):
- The empirical labels of R3, R6 and R6-S are OPEN (B3). Route-level empirical labels do not feed the decision rule.
- ABSENT: R0, R4-0.
- PROVISIONAL: R5 (vacuous at $\delta = 0$).
- No K-IND: R3, R4, R6, R6-S.
- K-OCC: yes for R0, R4-0 and R5 at their labels; OPEN for R3, R6 and R6-S; no for R4.
- E3-ROUTE routes excluded: C-1(c)'s $A/4$ use, R4-P.
- Main's "uniform bound" (Main:714, :738) is K-IND.

The two lines agree. No Stage 3 work was done in revision 2; the OPEN items stand as scored.

**Always printed.**
- CIRC-Q routes that yield a form: none in the route table. The register-dimension Holevo form appears only as control C-1(b).
- Routes unlinked under SK-5: R1, R1-T, R1-B, R4-1, R5. CIRC-D routes: none.
- Checkpoint CK-2 was not run (Standing): the invariant "physical labels are fixed before yields" is unmeasured. This is not an L0 condition under PLAN §9, and the owner is being told.
- **Fenced items (PLAN §9, §10).** Consumer 11 (Main:226), the horizon-scale count $\ln|\mathcal C_V| \sim 10^{183}$ with a Planck-scale cell floor, is reachable only by routes that §10 excludes: CP-1 at horizon scale, and R4-P. It is printed here as fenced by §10. It is not counted as "no" against L1 or L2, and no CAP-PHYS score bears on it.
- **E3 candidate direction (record only; needs separate owner approval).** The class of observers Main admits includes the horizon-bounded visible sector of Main:226. A common bound across that class (the owner's Uniform property) would therefore have to hold at horizon scale, where every available route runs through horizon or area physics (E3-ROUTE) or a Planck-scale cell floor. Whether a common bound across observers is connected to the versus conflict that decision N leaves unresolved is a candidate research direction, not pursued here.

**Supplementary (outside the decision rule, at the owner's request in Q-O3).** U-O is not in $F^*$ (A4); it is scored here for information only. Since no route justifies even K-IND (above), no route can justify U-O.
- R1 gives U-O only with a premise bounding $E$, $R$ and the counting function over the whole class. No independent motivation for such a bound is located, and the class includes the horizon-scale $V$ of Main:226, which is fenced.
- R0 gives U-O only with a bound on the number of sites over the class, which the infinite-region completion (consumer 13) does not have.
- Result: no route supports U-O at PROVISIONAL or above outside the fence. In the owner's terms, Main's derivations do not consume the stronger property (A4), so the question of weakening it does not arise for Main.

### B9. Productivity, classification and scope (PLAN §11, §15; §A.31)

- **Productivity test.** Passed. The result is strictly stronger than Main's own statement that (xv) is stipulated:
  - The per-consumer requirement map (A3).
  - The finding that the energy-and-size route does not remove the supremum that Main:714 identifies; it moves it to energy and size over the observer's possible (reachable) states (B1, B7).
  - A conditional route with an explicit bound (B4.2).
  - Countermodels showing that CP-2, CP-3, CP-4 and CP-6 alone give no individual capacity bound (B4.3 to B4.7).
- **Classification (§A.31).**
  - The requirement map: NEW. Its new content is per consumer. Among the theorems, a bound over unboundedly many times is used by consumers 6 to 8. The Definition itself, read for a fixed subsystem, states the all-time form. U-P is used only over finite families, and U-O by no consumer. Placing Main's "uniform" bound at the locus is not new; prior audits on `main` already do so (EVIDENCE §4).
  - The relocated supremum: ELABORATING Main:714.
  - Route R1: ELABORATING. It is a standard result of quantum statistics, adapted to single-shot identification and made conditional on set-level premises.
  - The countermodels: CONFIRMING.
  - Assumption-watch markers:
    - "Uniform" is used in Main (Main:714, :738) and in the owner's ruling for different properties.
    - A physical bound on capacity through energy and size is itself a bound over possible states.
- **What this does not establish.**
  - It finds no physical justification of (xv), native or imported, at SUPPORTED. The best routes are PROVISIONAL. The verdict is INCONCLUSIVE because OPEN items remain (B8), not because a justification was found.
  - It does not establish that none exists.
  - It adopts, weakens or replaces no premise (including P1.1, P1.2, P1.3a and H-CAP-T), and changes no text of Main.
  - It says nothing about E3, the versus conflict or the hidden capacity of (C3).
  - The candidates examined are those of PLAN §3.
- **Candidate manuscript implications (for the owner; separate approval needed).**
  - The physical-motivation clause of (xv) at Main:738 could note that the finite resolution of physical observers bounds each occurrence and that bounds through energy and size need the same kind of supremum over possible states.
  - The word "uniform" at Main:714 and Main:738 may be read as a bound across observers.

  Neither change is proposed here.
- **Evidence level.** Model-written; revisions 1 and 2 answer two independent model reviews. Literature at abstract level or from memory (B2). The derivations of B4 are on paper and elementary; no kernel statement is added.

### B10. Off-`main` references (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| #914 comment 7282165377 | Execution authorization; the Q-O3 ruling (A1) | Provenance, quoted with author and time; the ruling fixes the mapping of terms, and no scientific claim rests on it |
| Plan commit `b60cfea07e7a3137d8b2af8b6ef133aaedcb8eef` on `research/cap-phys-914-20261130` | The procedure executed | Lands with this report on the same branch; the plan is a record of the procedure, not support for a scientific claim |
| #1245 comment 7276768866 (decision N) | The fence and the versus conflict (B8) | Provenance for scope; the visible side of the conflict is quoted from Main:226 on `main` |
| arXiv abstracts in B2 | Premise labels P1.4, P2.1, P3.1 | External literature, cited at the level read |

The kernel statements cited (`Finiteness.lean`, `Equivalence.lean`, `RootedClassificationAllTime.lean`) and every corpus line are on `main` at the pin.
