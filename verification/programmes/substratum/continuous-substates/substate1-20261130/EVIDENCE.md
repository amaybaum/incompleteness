# ROOTED-INF under #1007: evidence review (rev 2)

**Standing.** Evidence review for the next bounded paper-only SUBSTATE-1 unit. Authorization: owner `amaybaum`, #1007 c.7273092244 (2026-11-30T08:35:19Z): "Once O-ACC receives independent acceptance, start #1007 without another approval cycle", with the conditions quoted there (bounded, paper-only, Claude as writer, reuse of existing evidence and a prior-results search, independent plan acceptance before the argument, independent result review; no computation, new physical postulate, manuscript change or automatic merge). Intended branch `research/substate1-1007-20261130`, directory `verification/programmes/substratum/continuous-substates/substate1-20261130/`. Base: `main` at `bfb66ac35435cb89bcb898167a103d3132d641a9` (2026-11-30, the O-P2G merge). This file contains no argument; the plan is `PLAN.md` beside it. Rev 1 answered the independent plan review of `b9bb9a7f` (REVISE); rev 2 applies the non-blocking nits of the re-review of `e2c01b02`. The item maps supplied to the reviewers are provenance and are not part of this record.

**Method.** Read-only. `git show`, `git grep`, `git ls-tree`, `git log` on the pinned `main`, and on commit `9a5b82ce` (PR #1653 head) for the O-ACC successor; GitHub read through the REST API (issues #1007, #1055 and their comments; PRs #1361, #1653). No computation, no search for examples. External sources: bibliographic records and abstracts only.

**Layer labels.** [K] kernel-checked statement on `main`; [P-main] paper argument on `main` with model review (preserved records noted); [O] standard external result; [off] content not on `main` (provenance only, §A.42 item 8).

## 1. What `main` establishes about observer-relative finiteness on infinite or continuous carriers

| # | Item (scope) | Layer | Verbatim source (at `bfb66ac3`) |
|---|---|---|---|
| E1 | Finite visible configuration space, from the finite-capacity clause; no physical cutoff implied | paper, stipulated clause | `papers/Main.md:48`: "*The finite-capacity clause of the observer definition makes the visible configuration space $\mathcal{C}_V$ finite.*" |
| E2 | The total carrier's cardinality is left open; the bijective representative is constructed only for finite systems | paper | `papers/Main.md:46`: "No restriction is imposed on its cardinality; $S$ may be finite or infinite."; `Main.md:62`: "no construction is given for an infinite $S$." |
| E3 | Decoupled deep factor of any cardinality is invisible at a fixed interface; coupled deep sectors excluded | paper | `Main.md:62`: "the cardinality of such a deep sector is unobservable at the fixed visible/hidden interface. A deep sector that the dynamics couples to the remaining degrees of freedom is outside that statement" |
| E4 | Near-return corollary: P-indivisibility on a measurable hidden carrier with a shared probability prior, under (NR), not adopted | paper (Main) | `Main.md:133`: "*Let $\mathcal{C}_V$ be finite … let $\rho$ be a probability on a measurable space $H$, shared by every root …*" |
| E5 | Overlap-and-return in matrix form needs only a row-stochastic $\Gamma_s$ and $\Gamma_n=I$ | [K] | `Main.md:145-147`, kernel `pIndivisible_of_identity_return_of_overlap` (`OIBridge/RecurrenceHorizon.lean`) |
| E6 | All-time rooted class for **finite** hidden carriers: realizable ⇔ $\Gamma_0=I$, row-stochastic, periodic (`PPer`); prior need not have full support | [K] | `Main.md:652`; `finiteRootedRealizable_iff_pper` (`OIBridge/RootedClassificationAllTime.lean`) |
| E7 | Full-support separation, finite carriers: two roots sent deterministically to one value forbid a full-support finite realization | prose theorem in a frozen record | `verification/programmes/oi-qm/track-i/arc-b-rooted-classification/result.md:113-121` ("Full support forces … `step^t` carries `2|H|` states into `|H|`") |
| E8 | ENNReal ratio identity: measured $\Gamma=I$ iff the visible-change event is null, positive finite cell masses | [K] | README of the continuous-substates directory, "Formal and operational dependency status"; `OIBridge.ObservableMeasureReturn` |
| E9 | Infinite carriers escape periodicity: Bernoulli shift ($\Gamma_t=J/2$), pointwise-periodic C−2, rotation; "No asserted universal infinite-carrier all-time classification" | [P-main] (reviewed records) | `verification/audits/foundations/a1-10-recurrence-premises/PREMISE-LADDER.md:64` (row F16), §3 controls C−1, C−2; `rec1-recurrence-normalized-20261116/REC-1.md:260-289` (Prop. 3.3) |
| E10 | No finite prefix decides periodicity: a prefix extends periodically with period $K+1$ | [P-main] on [K] | `PREMISE-LADDER.md`, §6 item 6 |
| E11 | Under an invariant product law with uniform visible marginal, every $\Gamma_t$ is doubly stochastic (L3); fails under $\mathrm{Unif}(V)\otimes\delta_0$ | [P-main]: independent re-review ACCEPT WITH NITS at `8d39e5e9` (#1431 c.7025386849, 2026-11-19T23:42:09Z) and delta CONFIRMED at `ae72e9d4` (#1431 c.7025429258, 2026-11-19T23:44:30Z), which is the version on `main` | `verification/audits/foundations/r1-inf-20261119/RESULT.md:268-279` (Lemma 8). Finding: the record's own status line (`RESULT.md:3-8`) still reads "A delta review of the revised head is required"; it is stale relative to the two review comments |
| E12 | Stationary laws have an infinite reversible realization (Kolmogorov extension, shift); root-conditioning caveat for the shared-prior convention | [P-main] | `a1-p12-common-carrier-20261119/A1-P12-GLUE-1.md:194-200` |
| E13 | O-P2G: on standard Borel copy-form bijections the exact two-tick recovery obstruction holds under a measure-class hypothesis H-eq; topological full support does not suffice (D4); the quantitative A′ bounds need the exact law (D5) | [P-main], preserved under §A.46 item 8: plan review REVISE at `99d5e9a0`, re-review ACCEPT-WITH-NITS at `fbb742d1`, result review at `acd0b8de`, result re-check ACCEPT at `cebc8364` (review history in #1650 c.7272082023, 2026-11-30T07:45:08Z); the REPORT's own standing line on `main` still says an independent result review is required before any use; independent verification beyond model review outstanding | `verification/programmes/oi-qm/reconstruction/o-p2g-914-20261130/REPORT.md` §§2–6, §9 ("The infinite-carrier replacement of 'full support' is a measure-class condition (H-eq, or the weaker H-ac), not a topological one (D4).") |
| E14 | O-P2G Lemma 2b: if $m'\sim m$ and $\psi_*m\sim m$ for a bimeasurable bijection, then $\psi_*m'\sim m$; iterates propagate the class | [P-main] | `o-p2g-914-20261130/REPORT.md` §3.1 |
| E15 | LAW-LIFT: the exact LIFT obstruction depends on the probability law | [P-main], preserved | `law-lift-914-20261130/REPORT.md` §0 ("Q1c (law leg) | **LAW-DEPENDENT**") |
| E16 | O-ACC successor: for invariant laws the value channel is closed exactly when consecutive slices are independent (both directions) | [off] (PR #1653 head `9a5b82ce`, independently accepted per #1007 c.7273092244; not on `main`) | `o-acc2-914-20261130/REPORT.md` at `9a5b82ce`, §1 S1⇐, S1⇒ |
| E17 | Infinite-XOR: reversible uncountable carrier, one visible bit, C4 memory, rooted family P-divisible for all time | paper, not independently reviewed on `main` | `verification/programmes/substratum/continuous-substates/infinite-xor-counterexample.md`; README of that directory, "Paper proofs not independently reviewed on `main`" |

**Pattern across E13–E16 (provenance-weighted).** Exact obstructions resting on null sets (O-P2G D1/D2) are measure-class statements; quantitative statements (O-P2G D5), the LIFT obstruction (LAW-LIFT) and the value channel (O-ACC successor, off `main`) depend on the law itself. No record on `main` applies this class/law split to the rooted family $(\Gamma_t)$ at the visible/hidden interface.

## 2. #1007 required follow-throughs (owner decision 2026-10-30)

| Follow-through | State at `bfb66ac3` | Classification |
|---|---|---|
| #1009 proofs / measure controls | PR closed unmerged 2026-11-08 (c.6719788955); files on `main` byte-identical from `8af2d904`; proofs not independently reviewed on `main` (directory README); NC-1 definition rejected; Q1 working definition adopted, Q7 and Q3–Q6, Q8 open (c.6719791533) | open (carried on #1007) |
| LA-GAP | Landed as #1111, `WIP / UNVERIFIED`; remaining checks (P1–P6a, PC-1, PC-2) are computations not covered by c.6642603567 | blocked (needs computation authorization) |
| #1016 finite-horizon / all-time countercontrol | PR closed; `BOUNDARY-CONTROLS.md` and its probe on `main`; finite-horizon versus all-time divergence recorded; ladder F9/F16 and E10 record the all-time distinction | done at research-record level; universal infinite-carrier all-time classification open (E9) |
| #872 continuum and projective consistency | Issue open | open |
| #866 / #914 physical instruments | Issues open; physical measurement sourcing NOT PASSED (#1055 assessment) | open |
| #1003 / #983 link and action sourcing | #1003 closed; #983 open; unified sourcing BLOCKED (directory README) | blocked |
| #1014 interface / horizon entropy | Issue open | open |
| #1015 manuscript dependency audit | Issue open | open |

## 3. #1055 five-family table (reused, not repeated)

Source: `verification/audits/foundations/a1-necessity-20261117/ASSESSMENT.md` §2 (independent review ACCEPT WITH SCOPE LIMITS; landed by #1361, merge `5704fc48`).
- **Recurrence P-indivisibility:** "Mathematical recovery without total A1 under named inputs; physical claim conditional/open." The matrix obstruction needs finite $V$, not finite hidden cardinality.
- **P8 observer selection:** P8-M mathematically conditional; full physical P8 open.
- **P12(b) observer reconstruction:** narrow implications A1-independent; full physical P12(b) conditional/open; A1 redundant inside A4's finite torus.
- **GR:58 / P7 shell and state:** conditional mathematical replacements; physical calibration open.
- **Remaining typicality:** application conditional/open.
- Disposition (§3): "No row earns physical recovery under a weaker independently justified premise."

None of the five rows classifies the rooted family's all-time class on infinite carriers or the class/law status of the finite separation results; the A1-REMAINDER record (`a1-remainder-20261119/REMAINDER.md`, writer's record whose status line asks for a delta review) lists M10 (all-time classification) as needing no replacement "for the theorem" and its physical reading as residue R2.

## 4. Earliest unresolved, paper-decidable question

Candidates considered, in dependency order from the interface definition:
1. **Rooted all-time class on infinite carriers** (ladder F16 open; Main's classification finite-only; E6, E9). Decidable on paper by an explicit construction and an elementary necessity argument. O-P2G bears directly: its Lemma 2b and its D4 finding ("full support is the wrong transfer") can be tested on the rooted interface, where the finite full-support separation (E7) is the counting statement in question. **Selected.**
2. Bijectivity recovery on infinite carriers (REMAINDER R3): the owner-adopted alternative (reversibility posit) already covers it; low decision value.
3. Measure selection on infinite carriers (REMAINDER R1): belongs to BORN-SEL (#1059); excluded.
4. Near-return for the selected update (NR-1): treated; open beyond its class; not decidable cheaply.
5. Area law / σ (GR, #1014) and Theorem 23 (O-A4): outside a bounded paper unit at this base.

Selected question (`PLAN.md`): at a finite interface with a shared hidden prior and a Borel bijection, what does finiteness of the hidden carrier contribute to the observable one-time rooted family $(\Gamma_t)$ when no condition beyond bijectivity is imposed on prior or update, and which replacement hypothesis (measure class versus exact law) restores which finite-carrier constraint.

## 5. §A.19 internal novelty search

- **Scope:** `papers/`, `book/`, `verification/` at `origin/main` `bfb66ac3`; the O-ACC successor directory at `9a5b82ce`; #1007 and #1055 bodies and comments. Run 2026-11-30, 08:38–08:47 UTC.
- **Patterns (case-insensitive `git grep -E`):** `hilbert hotel|non-?singular|quasi-?invariant|khintchine|herglotz|bochner|natural extension|rokhlin|every row-stochastic|any row-stochastic|arbitrary rooted|infinite[- ]carrier.*(PPer|periodic)|PPer.*infinite`; `full-support separation|fullSupport|full_support|doubly stochastic`; `all-time gluing|kolmogorov extension|every stochastic process|any stochastic process|exact all-time realiz`; `zero column|column sum|column-positiv` (23 files); `purely atomic|atomic path|countable (hidden )?carrier` (12 files); `deterministic collision|two rows .*point mass` (2 files); `class[- ]invarian|measure[- ]class` (21 files); `infinite-carrier all-time classification|universal infinite-carrier` (1 file).
- **Rev 1 addition (2026-11-30, 08:56 UTC), for statement T3b (permutation rigidity under a nonsingular update):** patterns `permutation rigidity|rigid permutation` (0 files), `Γ_\{?t\+s\}? ?= ?Γ_t|Gamma_\{t\+s\}` (0), `nonsingular.{0,80}(rooted|Γ)|(rooted|Γ).{0,80}nonsingular` (0), `one permutation time|permutation at (one|some) (positive )?time` (0), same scope. Nearest prior: Main §2.3 Scope ("if every $\Gamma_s$ is a permutation, $\Gamma_s^{-1}\Gamma_t$ is a stochastic divisor"), finite periodicity [K] `rootedMap_periodic`, and REC-1 (RIG) and Prop. 3.2 (rigidity as convergence $\Gamma_{n_k}\to I$ under an invariant law), none of which states exact propagation of a permutation time under a nonsingular update.
- **Findings.** Prior corpus for each planned item: the finite classification (E6), the finite separation (E7), the prefix extension (E10), L3 under an invariant product law (E11), the non-periodic infinite controls (E9, E17), the stationary-law realization (E12), the per-window finite realization with a clock carrying the trajectory record (`Main.md:564`, kernel `S_imp_D`, initial law correlating hidden and visible coordinates), and O-P2G's propagation lemma (E14). Not found on `main`: a classification of rooted families realizable on infinite carriers with a root-independent prior; an all-time realization of arbitrary root-indexed process families with a root-independent prior on a reversible carrier; any statement of column positivity under a nonsingular update; any infinite-carrier test of the full-support separation; any statement that rooted P-divisibility is, or is not, a measure-class property of the hidden prior. The R1-INF countercontrol (`RESULT.md:489-490`, column sums `0` under $\delta_0$) is consistent with the planned C2 and is not a statement about nonsingular updates.

## 6. External literature search (bibliographic records and abstracts only)

Run 2026-11-30, 08:47–08:55 UTC, through a general web search. Each source is used only for the statement named.

| Topic | Source | Statement used |
|---|---|---|
| Deterministic realization of stochastic processes (nearest external prior for T1⇒) | C. Werndl, "Are deterministic descriptions and indeterministic descriptions observationally equivalent?", Stud. Hist. Phil. Mod. Phys. 40 (2009) (arXiv 1310.1615; LSE eprint 31094) | Abstract: every stochastic process has an observationally equivalent measure-theoretic deterministic system. Closest external prior for plan item T1; its root-independent prior and reversibility are not claimed from it |
| Same, continuous time | C. Werndl, Eur. J. Phil. Sci. 1 (2011), doi 10.1007/s13194-010-0011-5 | Context only |
| Finite-time realizations with an ancilla | Egri et al., cited in `Main.md:564` as [64] (Props. 13, 16) | As stated in Main: finitely many times, not reversible; Prop. 16 uses a fixed ancilla law independent of the system's initial state, the nearest prior for T1⇒'s root-independent prior |
| Inverse limits of finite systems | arXiv math/0701899 (measurable dynamics on profinite groups); arXiv 1807.08043 ("Dynamics and eigenvalues in dimension zero") | Abstract-level: a compact zero-dimensional system is an inverse limit of finite systems; context for finite-resolution readouts; not used as support |
| Equivalence of product measures | S. Kakutani, "On equivalence of infinite product measures", Ann. Math. 49 (1948) 214–224, doi 10.2307/1969123 | Dichotomy (equivalent or singular); the plan uses only the elementary case of finitely many changed coordinates, re-proved |
| Nonsingular transformations | J. Aaronson, *An Introduction to Infinite Ergodic Theory*, AMS SURV 50 (1997); Danilenko–Silva, arXiv 0803.2424 | Definition of a nonsingular map; context |
| Natural extension | Rokhlin's natural extension (survey pointer, arXiv 1108.5721) | Context only; not used |
| Randomization | O. Kallenberg, *Foundations of Modern Probability*, randomization lemma (Lemma 2.22 in the edition cited by arXiv 1810.01837) | A probability on a standard Borel space is the image of Lebesgue measure on [0,1] under a Borel map |

No source found states the rooted-family classification of `PLAN.md` T2 or the class/law statements T3–T6. Absence in a short search is not evidence of novelty beyond the corpus; the external labels in `PLAN.md` are set accordingly. T3b (added at rev 1) was not searched externally; its "new" label is relative to the corpus only.

## 7. Off-`main` references (§A.42 item 8)

- #1007 and #1055 comments and planning blocks: provenance (authorization, scope, follow-through state); no claim uses their content as support.
- PR #1653 / `9a5b82ce` (O-ACC successor): provenance only; the plan uses no statement of it as a premise (E16 is context for the class/law pattern).
- PR #1009 branch `research/substate-1` and PR #1016: provenance; their retained content on `main` is cited from `main`.
