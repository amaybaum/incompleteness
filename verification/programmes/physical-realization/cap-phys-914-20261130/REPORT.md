# CAP-PHYS under #914: execution report

## Standing

- **What this is.** The execution report of the accepted plan rev 1.1 (`PLAN.md` and `EVIDENCE.md` at commit `b60cfea07e7a3137d8b2af8b6ef133aaedcb8eef`, branch `research/cap-phys-914-20261130`). Model-written; not yet reviewed. Paper-only: reading of Main and the kernel statements it cites, literature read at the levels stated in B2, and derivations on paper in B4. No computation, enumeration, simulation or Lean build was run. No manuscript, census, registry or Issue is changed, and no premise is adopted.
- **Authorization to execute.** Owner `amaybaum`, 2026-11-30T14:55:26Z, recorded at #914 comment 7282165377 (item 5, quoting the decision text of 2026-11-30T14:48:35Z): "Approve execution under accepted plan `b60cfea0`." Lane 4 of five. Writer: Claude.
- **Pin.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. Line numbers are at this commit.
- **Structure.** Part A is checkpoint CK-1 (PLAN §2, §13): the answer to Q-O3, the fixed tolerance, the requirement map and $F^*$. Part B is Stages 2 to 4. Part A is committed before Part B.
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
| 13 | Infinite-region completion | Main:600, :226 | Finite regions of the lattice, with region size and alphabet unbounded across the family, "assembled from finite-region stages" | K-IND for each region; no common bound across regions | lattice regions of every finite size |

Consumers 1 to 10 and 13 apply to $V$ of any scale; the text's applications range from laboratory partitions (Main:770; consumer 10) to the horizon scale (consumer 11).

**No consumer uses U-O.** Every theorem read fixes one finite $\mathcal C_V$ and is stated for each finite alphabet separately. No theorem has a bound common to a class of observers as a hypothesis. The observer-selection theorem (12) ranges over partitions but takes no common capacity bound. The infinite-region completion (13) uses a family with no common bound. Search scope: the consumers above, the §1.2 Remark's list (Main:62), the ledger's consumer statement (Main:738), and every occurrence of $\mathcal C_V$ in Main.

### A4. $F^*$

$$F^* = \{\text{K-IND}(0),\ \text{U-T (per observer, over all times)},\ \text{U-P (per observer, over finite protocol families)}\}.$$

U-O is not in $F^*$. In the owner's terms (A1), Main's derivations consume the Individual property: one finite bound for each observer over its own scope, including all times for consumers 6 to 8. They do not consume the owner's Uniform property. Consumer 11 is fenced by PLAN §10 (Part B, B8).

### A5. Weaker alternatives (pointers only; not assessed)

- Consumers 3 to 5, 9 and 10 use one finite horizon or a finite family. For them, U-T and U-P reduce to finitely many per-moment or per-protocol K-IND bounds. Only consumers 6 to 8 use a bound over unboundedly many times. Restricting those to accessible horizons would remove the all-time requirement; whether their conclusions survive that restriction is not assessed.
- Consumers 11 and 13 use the lattice; the others are stated for the general Definition. CP-0 could stand in for (xv) only for lattice-model statements.

**End of CK-1.**
