# C-MENU: the procedures an embedded subsystem realizes under the native dynamics

Bounded paper plan under #914. Owner `amaybaum`, coordinating Claude session, received by 2026-12-04 19:49 UTC, recorded at #914 comment 7422433149: "Prepare a bounded paper investigation into deriving the operational capabilities of embedded observers from existing dynamics and ordinary physical interactions." "Neither its necessity nor its sufficiency has been established." "Introduce no new foundational premises or manuscript changes." "Scientific execution requires separate approval."

**Goal link (§A.47).** #914, missing condition C-MENU, the highest immediate scientific priority ("Give C-MENU the highest immediate scientific priority.", same instruction). It decides which procedures the model class realizes and whether their quotient is classical-sufficient per access class; not the Born law, composition or sourcing.

At `aa59e869`: `M` = `papers/Main.md`, `OB/` = `verification/lean-mathlib/OIBridge/`, `R/` = `verification/programmes/oi-qm/reconstruction/`; `Q/` = `R/contextuality-and-observational-quotient-914-20261204/` at `565fe33f`.

## Question

Given a native model, an observer region $O$ and a system site $\Sigma$, which preparations, transformations, tests, adaptive, randomized and stopped policies, and record processing does $O$ realize? The observer has no special capability: it interacts, acquires, retains and uses information. Does a physical access difference, justified from the dynamics, separate a classical-sufficient quotient from one that is not?

## Known insufficiencies (not retested)

Observational incompleteness alone, classical hidden memory, reversibility, symmetry or stationarity alone, wave interference, and restricted access alone (for a non-simplex quotient, T1). Sources: $S\Leftrightarrow D\Leftrightarrow Q_{\mathrm{fb}}$ (`OB/Equivalence.lean` line 462), represented, not derived (`Q/02-OBSERVATIONAL-QUOTIENT-RESULT.md`); $B=\Xi M$ (`M` line 572); the #1721 square (`R/hobs-operational-purification-914-20261202/1-GEOMETRY.md` line 19); the frozen ceiling (`OB/FrozenSourcing.lean` lines 79 and 318).

## Model class (fixed in advance)

Arm L: Main's $\mathbb F_2$ update (`M` line 298; ledger (xiii)), linear under A5 (`M` line 370), on one control ring $n=8$. Arm N: the one-dimensional rounded rule $(p_x,c_x)\mapsto(c_x,\ (\lfloor(c_{x-1}+c_{x+1}+1)/2\rfloor-p_x)\bmod 4)$, as defined in `Q/check_native_contextuality.py` lines 356–357, with bijectivity on all $4^{10}$ ring states confirmed at `Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 19, which also gives its receiver reduction, on rings $n=5,6,7$. It is a candidate rule outside Main's ledger, not the update Main posits (`M` line 298). An arm N result covers that rule only. $O$ is a contiguous block of one or two sites, $\Sigma$ one site outside $O$, horizons $t\le n$. Plan choice: one-dimensional rings, not the simple-cubic graph of (x), which exceeds §A.40 scale at $q=4$.

## Definitions and access classes

- **Observer region**: sites under (viii) with finitely many internal states (Definition, `M` line 42; (xv)); its complement is the hidden sector (Lemma 2).
- **Write**: a change to a cell's value other than the one the native update assigns. **Record**: $O$'s configuration at a readout tick (Lemma 1).
- **Class A (native).** The setting is a condition on $O$'s initial configuration under the posit-(iv) law, so it is independent of the complement under that law. No ledger item is extended. Results are conditional on posit (iv) for the initial law. Weaker alternative, reported as a subcase: a setting correlated with the complement through a prior native evolution, that is, a prepared state. "No writes after tick 0" describes class A's protocol, not a limit on observers: memory, adaptivity and stopping are what the native update implements in $O$; randomness comes from native uniform cells.
- **Enlarged region (derived comparison, fixed in advance).** Class A applied to $O\cup M$, with $M$ the contiguous one-site block adjacent to $O$ on the side away from $\Sigma$, and $\Sigma\notin O\cup M$ as the cone requires. This is native adaptation carried out by the dynamics.
- **Class B: external-control envelope (not a native capability).** Writes to $O$ at every tick as functions of $O$'s record history, with unbounded memory external to the modeled system: the receiver class $\mathcal C_t$ of `Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 15. Main defines no write capability. Line 370 bounds what such an intervention can change. B ⊇ A, since the null write and an overwrite at tick 0 realize every class-A setting. A conclusion resting only on the envelope is not a C-MENU derivation.
- **Preparations**: physically realized mixing only, that is, selection on records. The list is every record value of every procedure of the same class with horizon $\le h_0=2$, and the unconditioned law, with failures counted. Mathematically constructed mixtures are not preparations. The rule is digested at K9.
- **Quotient**: `Q/02-OBSERVATIONAL-QUOTIENT-PLAN.md` line 27.

T3 is not monotone across fragments. A smaller effect set creates more operational equivalences among preparations, so T3 for B does not imply T3 for A. Both classes, and the enlarged region, are therefore computed. A further weaker alternative, reported as a subcase: $O$ of one site.

## Deliverables, in order

1. **Realizable operations.** Per model and class, the exact menus: record rows (open-loop words cover adaptive and randomized policies: `Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 15; Tzeng 1992), induced operations, preparations. Each audit capability gets one class: follows from existing premises; needs a named physical condition; excluded; or not expressible in a finite discrete-time class. The fourth class is permitted only for C-FIELD and C-LIMIT, each with its finite precursor; never for C-MENU, C-SHARP or C-MIX. Precursors: C-SHARP, two sharp repeatable tests not jointly measurable; C-MIX, available weights and selector screening; C-LIMIT, menu compatibility across $n$ below cone reach; C-FIELD, not addressed on rings.
2. **Classical regime.** Tests fixed in advance, no quantum benchmark: T1, the state space is a simplex; T2, all tests are jointly measurable; T3, the quotient is simplex-embeddable, equivalent to a generalized-noncontextual model (Schmid, Selby, Wolfe, Kunjwal and Spekkens, PRX Quantum 2, 010331, 2021). T3 is decided by the LP of Selby, Wolfe, Schmid, Sainz, Kunjwal and Spekkens, PRL 132, 050202 (2024), reusing its method, with the verdict an exact rational certificate: a feasible embedding, or a Farkas dual checked in $\mathbb Q$. A floating solver may only propose one. The quotient's dimension is at most the preparation list's size, so the problem is finite. T3 failure excludes a generalized-noncontextual model for that prepare-measure fragment, not every classical hidden-variable model (Pusey, del Rio and Meyer, arXiv:1904.08699, to be checked; Selby et al., PRA 107, 062203, 2023, to be checked).
3. **Access difference.** Whether A, the enlarged region and B differ on T3, or show a temporal-correlation memory advantage: classical memory cost of the sequence statistics exceeding the quotient's operational (GPT) dimension (Budroni, Fagundes and Kleinmann, NJP 21, 093018, 2019, to be checked). Plan 02 here, the native-mechanism reassessment, is the concrete test case.
4. **Reconstruction bridges.** The physical property OI would need for each theorem to apply: Spekkens' toy theory (PRA 75, 032110, 2007; epistemic restriction) and contextuality (PRA 71, 052108, 2005); the stochastic–quantum correspondence (Barandes, `M` refs [11, 12]), already represented and not redone; Gleason–Busch (Busch, PRL 91, 120403, 2003), reused from `Q/02-OBSERVATIONAL-QUOTIENT-RESULT.md`; Chiribella, D'Ariano and Perinotti (PRA 84, 012311, 2011), with purification as tested in H-OBS (`R/hobs-operational-purification-914-20261202/`).
5. **Probability selection.** Listed only: which $\rho$ a preparation selects rests on posit (iv). Composition (local tomography on $O_1\cup O_2$) is an open question, no claim.

## Prior constraints (proof obligations)

- **Lemma Q** (`Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 17): in arm L every class-B record is a post-processing of the undisturbed read sequence $\lambda_t$.
- **Lemma W** (to be proved in the result): under A5, a class-A record is $A_tx_O+B_tx_{\bar O}$, so a setting only shifts the record; every class-A test is a post-processing of one master record.

If both pass review, arm L is classical for every class on paper and serves as a control.

## Controls

- **Positive.** Reproduce the #1721 $\mathcal M_0$ square (T1 fails, T3 holds) and $\mathcal M_1$ tetrahedron (T1 holds), nonnegativity of every induced operation (`permTheory_nonnegBounded`), and the arm L ranks at $n=8$ and arm N reduction of `Q/01-NATIVE-CONTEXTUALITY-RESULT.md`.
- **Countercontrol.** T3 reports Barrett's gbit (PRA 75, 032304, 2007) non-embeddable, with a Farkas certificate.
- **Relabeling.** The menu function takes only a region as observer argument; menus of $O$ and its translates and reflections agree after transport (cf. Lemma S, `Q/03-NATIVE-CONTEXTUALITY-REVISED-PLAN.md` line 14).
- **Exactness.** Integer and rational arithmetic only; every T3 verdict rests on a certificate checked in $\mathbb Q$.

| Invariant | Checkpoint |
|---|---|
| Native law, no external coin | K1: bijectivity per ring; randomness only from native cells |
| Writes confined to $O$; none after tick 0 in A | K2: per-step assertion |
| Quotient, T1–T3, exactness | K4: positive and gbit controls; certificates in $\mathbb Q$ |
| Reviewed reductions, frozen ceiling | K5: ranks, reductions, nonnegativity |
| No observer privilege | K8: relabeling equality |
| Class, regions, preparation rule fixed first | K9: digest before T1–T3 |
| Lemmas Q, W proved | K10: non-author review |
| Verdict from data | K11: verdict text generated from T1–T3 records |

**Stop.** A red control voids the verdict. Nothing in the class is revised; an unreadable source stops its item.

## Decision rule

- **Positive**: some model fails T3 under class A. Develop toward a quantum prediction under a new plan and owner decision. A class-A failure of T3 is reported as non-embeddability of the accessible fragment, together with whether the envelope's quotient (and the enlarged region's) is embeddable. It is not reported as non-classicality of the dynamics. A positive arm N result would not by itself show that nonlinearity is responsible; that needs the access comparison within the same rule.
- **Partial**: every class-A quotient satisfies T3 and some envelope quotient fails it. The missing condition is a native realization of the failing envelope procedure by class A on a region of bounded size, tested on the enlarged region.
- **Negative**: T3 holds under every class for the whole class. C-MENU from native operations gives classical agreement, a valid result, covering only this rule class, $|O|\le2$, $n\le7$ (arm N) and the stated preparation rule. Arm L is classical by Lemmas Q and W, so the Negative rests on arm N. Neither necessity nor sufficiency of C-MENU is decided.
- **Incomplete**: layouts without a computed T3 are listed; the verdict covers computed layouts only.

The owner's Positive reads "non-simplex quotient"; the plan uses T3, since restricted access alone gives non-simplex classical quotients, and reports T1 beside it. Nothing further starts automatically.

## Proportionality

Paper only: definitions, Lemma W, capability classes, bridges. Computation: arm L at $n=8$ (seconds); arm N on reduced states up to $4^{10}$ (minutes per layout); exact T3 certificates. T3 above dimension about 20, and arm N at $n=7$, may need CI under separate authorization (§A.40).

## Scope

No premise adopted; no manuscript, posit-ledger, gate, hold or deferral change. A positive result covers only its model and access class. Physical measurement sourcing remains **NOT PASSED**.

## Further literature

Hardy, arXiv:quant-ph/0101012 (2001); von Neumann (1932); Busch, Lahti and Mittelstaedt (1991); Zurek, Nature Physics 5, 181 (2009); 't Hooft (2016).
