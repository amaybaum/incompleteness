# C-MENU: the procedures an embedded subsystem realizes under the native dynamics

Bounded paper-investigation plan under #914. Owner `amaybaum`, coordinating Claude session, received 2026-12-04, recorded at #914 comment 7422433149: "Prepare a bounded paper investigation into deriving the operational capabilities of embedded observers from existing dynamics and ordinary physical interactions." "Neither its necessity nor its sufficiency has been established." "Introduce no new foundational premises or manuscript changes." "Scientific execution requires separate approval."

**Goal link (§A.47).** #914, missing condition C-MENU, the highest immediate scientific priority: the condition every represented row of the observational-quotient audit lists. It decides which procedures the model class realizes and whether their quotient is classical-sufficient under each access class, not the Born law, composition or sourcing.

Paths are at `aa59e869`: `M` = `papers/Main.md`, `OB/` = `verification/lean-mathlib/OIBridge/`, `R/` = `verification/programmes/oi-qm/reconstruction/`; `Q/` = `R/contextuality-and-observational-quotient-914-20261204/` at branch commit `565fe33f`.

## Question

Fix a native model, an observer region $O$ and a system site $\Sigma$. The observer has no special capability: it interacts, acquires information, retains it in its own cells and uses it later. Which preparations, transformations, tests, adaptive, randomized and stopped policies, and record processing does it realize? And is there a physical access difference, justified from the dynamics, that separates a classical-sufficient quotient from one that is not?

## Known insufficiencies (not retested)

Observational incompleteness alone, classical hidden memory, reversibility, symmetry or stationarity alone, wave interference, and restricted access alone. Sources: every finite stochastic law is represented by $S\Leftrightarrow D\Leftrightarrow Q_{\mathrm{fb}}$ (`finite_horizon_equivalence`, `OB/Equivalence.lean` line 462), which `Q/02-OBSERVATIONAL-QUOTIENT-RESULT.md` classifies as represented, not derived; every fixed finite realization factors as $B=\Xi M$ (`M` line 572); restricted menus give non-simplex polytopes inside classical models (the #1721 square, `R/hobs-operational-purification-914-20261202/1-GEOMETRY.md` line 19); the frozen class is nonnegativity-bounded and sources no phase gate or dense control (`OB/FrozenSourcing.lean` lines 79 and 318).

## Model class (fixed in advance)

The rings of `Q/03-NATIVE-CONTEXTUALITY-REVISED-PLAN.md`: arm L, Main's $\mathbb F_2$ update (`M` line 298; ledger (xiii), `M` line 740) on rings $n=6,\dots,10$; arm N, the rounded rule with $q=4$ (`papers/SM.md` line 294) on rings $n=5,6,7$. $O$ is a contiguous block of one or two sites, $\Sigma$ is one site outside $O$, horizons are $t\le n$. Plan choice: rings instantiate (viii) and (xiii) in one dimension, not the simple-cubic graph of (x), which is outside §A.40 scale at $q=4$. Arm L is linear (A5, a named conditional, `M` line 370); arm N is the nonlinear candidate.

## Definitions and access classes

- **Observer region**: a set of sites under site factorization (viii) with finitely many internal states (Definition, `M` line 42; (xv)). Its complement is the hidden sector (Lemma 2).
- **Write**: a change to a cell's value other than the one the native update assigns. **Record**: $O$'s configuration at a readout tick (Lemma 1).
- **Realizable procedure**: the induced map, from initial laws to record laws, of a joint evolution under the native update in which writes, if any, are confined to $O$ (`M` line 370, "an intervention that reads and writes only region $A$"), followed by readout.
- **Class A (realizable by the subsystem).** No write after tick 0. The only freedom is the initial configuration of $O$ (its setting), taken independent of the rest of the state. The independence is sourced to measurement independence (xiv), which Main posits for the Bell analysis only; extending it here is a plan choice. Memory, adaptivity and stopping exist only as the native update implements them in $O$; randomness comes from native uniform cells (posit (iv)).
- **Class B (possible in principle).** Writes to $O$ at every tick as functions of $O$'s record history, with unbounded memory outside $S$: the receiver class $\mathcal C_t$ of `Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 15, the cone remark's intervention class. B contains A; its external memory is what a subsystem of the same size may lack. Plan choice; neither class was chosen for its expected outcome.
- **Preparations**: the posit-(iv) law conditioned on a record of a prior procedure of the same class, failures counted (preparation by selection); a finite list.
- **Quotient**: as in `Q/02-OBSERVATIONAL-QUOTIENT-PLAN.md` line 27.

Weaker alternatives, reported as subcases: $O$ of one site; preparations without selection.

## Deliverables, in order

1. **Realizable operations.** Per model and class, the exact menus $\mathcal M_A$, $\mathcal M_B$: record rows (open-loop words cover adaptive and randomized policies, Tzeng 1992), induced operations, preparations. For each audit capability, the policy classes in C-MENU, C-SHARP (finite precursor: two sharp, repeatable tests not jointly measurable), C-MIX (available weights and screening of the selector record), C-FIELD and C-LIMIT (finite precursor: compatibility of menus across $n$ below cone reach), one class: follows from existing premises; needs a named physical condition; excluded; or not expressible in a finite discrete-time class, with reason.
2. **Classical regime.** Tests fixed in advance, applied to each quotient, with no quantum benchmark: T1, the state space is a simplex; T2, all tests are jointly measurable; T3, the quotient is simplex-embeddable (exact linear program; Schmid, Selby, Wolfe, Kunjwal and Spekkens 2021, PRX Quantum, to be checked). Classical-sufficient means T3 holds. T3 is unchanged by convex closure, so it does not depend on C-MIX. A non-simplex but embeddable quotient is classical agreement with an epistemic restriction.
3. **Access difference.** Whether the A/B difference changes T3, or yields a temporal-correlation memory advantage (classical memory cost of the observed sequence statistics exceeding $O$'s state count; Budroni, Spee and collaborators, to be checked). Plan 02 in this directory, the native-mechanism reassessment, is the concrete test case.
4. **Reconstruction bridges.** For each, the physical property OI would need for the theorem to apply, stated against deliverables 1–3: Spekkens' toy theory (PRA 75, 032110, 2007; epistemic restriction) and contextuality (PRA 71, 052108, 2005); the stochastic–quantum correspondence (Barandes, `M` refs [11, 12]), already represented by $S\Leftrightarrow D\Leftrightarrow Q_{\mathrm{fb}}$ and not redone; Gleason–Busch, reused from `Q/02-OBSERVATIONAL-QUOTIENT-RESULT.md`; Chiribella, D'Ariano and Perinotti (PRA 84, 012311, 2011), with purification as tested in `R/hobs-operational-purification-914-20261202/`.
5. **Probability selection.** Listed only: which $\rho$ a preparation selects rests on posit (iv). Open questions, no claim: does a non-embeddable quotient make the revised contextuality test informative; is $\mathcal M$ on $O_1\cup O_2$ locally tomographic?

## Prior constraints (proof obligations)

- **Lemma Q** (`Q/01-NATIVE-CONTEXTUALITY-RESULT.md` line 17): in arm L every class-B record is a post-processing of the undisturbed read sequence $\lambda_t$.
- **Lemma W** (to be proved in the result): under A5, a class-A record is $A_tx_O+B_tx_{\bar O}$, so a setting only shifts the record; every class-A test is a post-processing of one master record.

If both pass review, T2 and T3 hold in arm L for both classes on paper; arm L then controls A5, and arm N is informative.

## Controls

- **Positive.** The #1721 $\mathcal M_0$ square (T1 fails, T3 holds) and $\mathcal M_1$ tetrahedron (T1 holds) are reproduced; every induced operation preserves nonnegative entries (`permTheory_nonnegBounded`); the arm L ranks and arm N reduction of `Q/01-NATIVE-CONTEXTUALITY-RESULT.md` are reproduced.
- **Negative.** The everywhere-available theory (`everywhereAvailable`, `OB/KrausSoundness.lean` line 197; `everywhereAvailable_not_validity`, `OB/PhysicalCharacterization.lean` line 331) is not reproduced: for each model the checker exhibits a member absent from $\mathcal M_A$ and $\mathcal M_B$. T3 reports Barrett's gbit (PRA 75, 032304, 2007) non-embeddable.
- **Relabeling.** The menu function takes a region as its only observer argument; menus of $O$ and of its translates and reflections agree after transport, consistent with Lemma S (`Q/03-NATIVE-CONTEXTUALITY-REVISED-PLAN.md` line 14).
- **Exactness.** Integer and rational arithmetic only.

| Invariant | Checkpoint |
|---|---|
| Native law, no external coin | K1: bijectivity per ring; randomness only from native cells |
| Writes confined to $O$; none after tick 0 in A | K2: per-step assertion outside $O$ |
| Exact arithmetic | K3: type check and import scan |
| Quotient and T1–T3 code sound | K4: positive and gbit controls |
| Reviewed reductions reproduced | K5: ranks, reduction runs |
| Frozen ceiling respected | K6: nonnegativity of induced operations |
| Not everywhere-available | K7: exhibited absent member per model |
| No observer privilege | K8: relabeling equality |
| Class, regions, preparations fixed first | K9: digest before T1–T3 |
| Lemmas Q, W proved | K10: non-author review |
| Verdict from data | K11: verdict text generated from T1–T3 records |

**Stop.** A red control voids the verdict. Nothing in the class is revised under this plan. An unreadable source stops the item needing it.

## Decision rule

- **Positive**: some model fails T3 under class A. Develop toward a quantum prediction under a new plan and owner decision.
- **Partial**: every class-A quotient satisfies T3, and some class-B quotient fails it. The single missing condition is the native implementation of class B's adaptive writes and memory by a subsystem of $O$'s size.
- **Negative**: T3 holds under both classes for the whole class. Record that C-MENU from native operations gives classical agreement on this class, a valid result.

The owner's Positive reads "non-simplex quotient"; the plan uses T3, since restricted access alone gives non-simplex classical quotients, and reports T1 beside it. No further investigation starts automatically.

## Proportionality

Paper only: definitions, Lemma W, capability classes, bridges. Computation: arm L ranks for up to $2^{20}$ states (seconds); arm N on reduced states up to $4^{10}$ (minutes per layout); the T3 linear program in exact rationals. T3 above quotient dimension about 20, and arm N at $n=7$, may need CI under separate authorization (§A.40).

## Scope

No premise adopted; no manuscript, posit-ledger, gate, hold or deferral change. A positive result covers only the model and access class. Physical measurement sourcing remains **NOT PASSED**.

## Further literature

Hardy, arXiv:quant-ph/0101012 (2001); von Neumann (1932); Busch, Lahti and Mittelstaedt, *The Quantum Theory of Measurement* (1991); Zurek, Nature Physics 5, 181 (2009); Coecke, Fritz and Spekkens, Inf. Comput. 250 (2016), to be checked; 't Hooft, *The Cellular Automaton Interpretation of Quantum Mechanics* (2016).
