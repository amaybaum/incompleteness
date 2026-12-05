# OI-CARD (#1037): can a complete observational law bound hidden capacity from above? — paper plan

**Standing.** This is a planning record for #1037. It was drafted under the owner decision of 2026-12-05 (`amaybaum`, #914 comment 7439048549): "#1037: technical law-level, cardinality and intervention questions." and "Also authorize preparation of a bounded #1037 paper-only plan investigating whether complete observational laws can establish an upper bound on underlying physical capacity. Execution follows independent plan acceptance. Establish the precise conditions under which the capacity asymmetry holds or fails, without assuming total microscopic finiteness or unrestricted hidden-state extensions. Reuse existing results and avoid duplicated work. No new physical premises, computations or manuscript changes. Use minimum-sufficient verification." The plan starts nothing; execution follows one independent acceptance of this plan at its exact published commit. It was written by a model and has not been reviewed. Writer: Claude (WP-2 writer).

**Goal link (§A.47).** #1037 (OI-CARD; Supporting, provisional). This work would decide, for each stated realization class, whether OI's complete observational law fixes an upper bound on hidden capacity, only a lower bound, or neither, and which hypothesis carries each verdict. It is not revised once results are in.

**Pin.** `main` at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (abbreviated `@M`).

***

## 1. Duplicate-scope check

### 1.1 #1037 itself

No #1037 unit has started; no OI-CARD record exists under `verification/` at `@M`, and #1037 has no comments. Its U1 (finite-record underdetermination; `∀K∃F_K` versus `∃F∀K`) and U3 (operational equivalence versus cardinality, relative to a declared interface) contain this question; U0, U2 (reversible undecidability), U4–U6 are outside this plan. The sibling #1634 plan (PR #1769, head `acba4596830ecdcfa11096856cf324dac4359af7`, §7 Stage 0) assigns its law-level rows D3/D4 and the no-upper-bound part of its Q2 to #1037 and keeps epistemic interpretation; this plan takes exactly those technical items and none of #1634's interpretation, knowability ladder or self-knowledge (Q3).

### 1.2 Existing results (reused, not repeated)

| Result | Site @M | Layer / status |
|---|---|---|
| Per-process capacity bound `m ≥ 2^{I*}` for deterministic-bijection realizations | `papers/Main.md:526`; (C3) `:78`; kernel `card_hidden_ge_two_pow_Istar`, `verification/lean-mathlib/OIBridge/C3Necessity.lean:117` | Kernel-checked for its finite statement; lower bound only |
| Finite-horizon process dilation, response-table form | `papers/Main.md:530-534` | Constructive paper proof; gives one realization with stated `|C_H|` (an upper bound on the *minimum*, not on every realization) |
| Passive scope; classical action-labelled comb (intervention dilation) | `papers/Main.md:492-494` | Constructive paper proof |
| Finite operational realization and gluing; capacity of the construction | `papers/Main.md:578-588`, scope `:596` | Paper theorem; "not a uniqueness theorem" (`:596`) |
| All-time: fixed finite realization has periodic law; rooted all-time classification | `papers/Main.md:654`; kernel `finiteRootedRealizable_iff_pper` | Forward and converse kernel witnesses named separately |
| Total cardinality left open by the axioms | `papers/Main.md:62`; posit ledger `:740` | Scope statement |
| Decoupled ancillary enlargement leaves every channel unchanged | `papers/Substratum.md:257` (Thm 24(iii)) | Exact algebra; completeness of generators open (#983) |
| Exact transfer across decoupled extensions of any cardinality | `papers/Substratum.md:268` (Corollary (iii)) | Paper |
| Passive predictive quotient fixed up to conjugacy by words to length `B`, given known bound `B` and full support; Hankel rank `= |Q|` | `papers/Substratum.md:331-333` (Prop 24.4) | Paper proof |
| Without a known bound: de Bruijn orders `k`, `k+1` agree through length `k` | `papers/Substratum.md:344` | Paper countermodel |
| Record fibres, swap model, pigeonhole limit | `papers/Substratum.md:348-361` (Prop 24.5) | Paper; core partly in Lean (`RecordFibreIdentification.lean`) |
| Fixed-carrier block-word rigidity | `papers/Substratum.md:280` (Prop 24.2) | Paper; same hidden index set assumed |
| `∼_obs`; Thm 24 (i),(iii) ⊂ `∼_obs`; converse open | `papers/Structure.md:618-637` | Proof sketch; converse open |
| Deep-sector cardinality gauge within `t ≤ nΔt` | `papers/GR.md:138` | Paper; under the GR §3.2 scope |
| Bohr-frequency completeness; D-gauge two-branch form | `papers/GR.md:166-176` | Paper; two-branch form conditional on H-BG |
| Finite cyclic register `F_q` and infinite stream `I_R` share complete logs through horizon `q`; first mismatch at `q+1`; no fixed finite permutation matches for all horizons | `verification/audits/foundations/a1-04-finite-infinite-discrimination/PROTOCOL.md@M:44-67` | Author paper comparison; one focused non-author review (ACCEPT WITH SCOPE LIMITS, PR #1331); owner questions open (#1330) |
| Infinite lattice `ℤ^3` and torus `(ℤ/8)^3`: equal three-read laws | `verification/audits/foundations/local-observer-infinite-lattice-1478-20261205/RESULT.md@M:3-35` | Paper result, one independent review; preservation pending |
| Count bound `|q(A)| ≤ K` | `verification/audits/foundations/epistemic-1634-20261128/REPORT.md@M:33` | Paper; preserved, not established |
| Passive minimal carrier `MinimalCarrier` = `S/∼_∞` (complete passive law) | `verification/lean-mathlib/OIBridge/PassiveQuotient.lean@M:133` | Kernel definition; census-registered |
| `ItinerarySeparating`: distinct states have distinct visible itineraries | `verification/lean-mathlib/OIBridge/DomainGlue.lean@M:144` | Kernel definition; census-registered |
| `ActionSeparating` (deterministic menu of permutations); `controlled_actionSeparating`: the controlled quotient is action-separating | `verification/lean-mathlib/OIBridge/ControlledQuotient.lean@M:185-190` | Kernel-checked; census-registered |
| `controlledMinimal_iff_actionSeparating`: controlled minimality ⇔ action separation, each direction proved separately (`constructor`, two branches) | `verification/lean-mathlib/OIBridge/ControlledQuotient.lean@M:210` | Kernel-checked, both directions; carrier finiteness not assumed |
| `controlledToPassive_surjective`: the controlled quotient refines the passive one; `intervention_separates_passive_fibre`: an intervention word can split a passive fibre | `verification/lean-mathlib/OIBridge/ControlledQuotient.lean@M:232-243` | Kernel-checked; census-registered |
| Corollary 9.8: the observer triple does not fix the realization; "non-minimal realizations introduce further enlargement freedom" | `papers/Structure.md:664` | Paper corollary |

### 1.3 Overlapping threads

| Thread | Overlap | Disposition here |
|---|---|---|
| #1330 / PR #1331 A1-04 | Finite versus infinite total carrier under a bounded budget | Cited as input; its bounded-window question is not reopened |
| #1478 / #1479 | Local lattice, finite window, infinite versus torus | Cited instance; Structure extension not touched |
| #1634 / PR #1769 | Interpretation of capacity results | Interpretation stays there |
| #1007, #1014, #1055 | Observer-relative finiteness; A1 recovery | Not touched |
| #983, #979 | Theorem 24 completeness | Not used as premise; stop if needed |
| #1216, #1064, #1602, #1723 | Finite precision, physical equivalence, geometric capacity, self-reference | Not touched (exact laws only) |

### 1.4 What remains

The lower-bound ingredients exist. The kernel already fixes the minimal carriers: the passive one (`MinimalCarrier`) and the controlled one, whose minimality is exactly `ActionSeparating` and which refines the passive one; Structure Corollary 9.8 records the enlargement freedom of non-minimal realizations. No record states, class by class, whether the *complete* law (all horizons, or all horizons and a declared intervention menu) bounds `κ_car` *from above* without a separation condition, nor separates the three targets of §2. That per-class table, with directional witnesses, is the residual; the cells that answer the owner's question are K5, K6, and K1-min and K4 without H-IC.

***

## 2. Question

A realization `R = (Ω, φ, μ, r, 𝓜)`: carrier `Ω` (finite or measurable infinite), update `φ`, preparation law `μ`, readout `r` to a finite alphabet, and intervention menu `𝓜` acting at the interface (`𝓜 = {id}` for passive). Its **complete law** `L_H(R)` is the joint law of all records, for every menu sequence, at every horizon in `H` (`H = {0..K}` or `H = ℕ`). For an admitted class `𝓡`, the fibre is `F(R) = {R' ∈ 𝓡 : L_H(R') = L_H(R)}`.

Three targets are kept apart:

- `κ_car(R) = |Ω|` (or `|C_H|`), the physical capacity;
- `κ_min(L) = min{κ_car(R') : R' ∈ F(R)}`, the minimal realization size (Main's bijective substratum is itself chosen as the minimal recurrent representative, `papers/Main.md:62`);
- `κ_pred(R) = |Q|`, the passive predictive quotient (or its menu-relative analogue).

Verdicts, per class and per `H`:

- **UPPER-BOUND**: `sup_{R'∈F(R)} κ_car(R') < ∞` for every `R` (or as stated);
- **LOWER-ONLY**: a nontrivial law-determined lower bound exists, and some fibre is unbounded above;
- **NONE**: no nontrivial bound in either direction;
- **OPEN**: neither established.

Quantifier discipline: "some realization has `κ_car ≤ X`" bounds `κ_min`, never `κ_car`; `∀K ∃F_K` is never read as `∃F ∀K`.

***

## 3. Admitted classes

Each class states every attribute. Total microscopic finiteness is never a blanket premise: finite carriers enter only as members, each without a common size ceiling unless the class says so. Unrestricted hidden-state extension is never a blanket premise: closure under decoupled extension is a stated attribute of a class.

| Class | Dynamics | Carrier | Known? | Horizon | Menu | Extension closure |
|---|---|---|---|---|---|---|
| K0 (sanity check) | Deterministic bijection | Finite | `φ, μ` known (Prop 24.5 setting) | Any | Passive | — (carrier given) |
| K1 | Deterministic bijection, full-support quotient prior | Finite, no bound | `φ, μ` unknown | `{0..K}`; `ℕ` | Passive | Closed under finite decoupled extension (Thm 24(iii) admits any cardinality; K1's members are finite) |
| K1-min | K1 ∩ H-IC(passive): members with `Q = Ω` (`ItinerarySeparating`) | Finite | Unknown | `{0..K}`; `ℕ` | Passive | Not closed |
| K2 | Deterministic bijection, hidden-prior channel | Finite or measurable infinite (REV) | Unknown | `{0..K}`; `ℕ` | Passive | Closed |
| K3 (comparison class, not an OI posit) | Stochastic or non-bijective hidden dynamics (HMM-type) | Finite or infinite | Unknown | `{0..K}`; `ℕ` | Passive | Closed |
| K4 | As K2 | As K2 | Unknown | `{0..K}`; `ℕ` | Finite classical menu at the interface (comb, `Main:494`) | Closed for factors the menu does not address |
| K5 | Local update fixed by the ledger (site factorization, fixed rule and range), product preparation, finite window readout | `ℤ^d` or tori of unknown side | Rule known, size unknown | `{0..K}`; `ℕ` | Passive | Not closed (no decoupled sites under a connected rule) |
| K6 | Local, rule unknown within a stated locality class | As K5 | Unknown | `{0..K}`; `ℕ` | Passive | To be determined in Stage 2 |

K5 and K6 are the intermediate, physically relevant classes the owner's condition asks for: hidden extensions are constrained by locality and by dynamics fixed in the ledger, not by a finiteness axiom. Every K1-min verdict is conditional on H-IC(passive).

***

## 4. Inputs

Only the §1.2 results, their stated hypotheses (full support, known bound `B`, REV, H-BD or the GR §3.2 scope, H-BG, site factorization (viii) of `papers/Main.md:740`), and standard mathematics may be used. Each use names its hypothesis, and the verdict carries it.

**H-IC** is an alias for existing kernel conditions, not a new name or a new physical premise: H-IC(passive) is `ItinerarySeparating` (`DomainGlue.lean@M:144`) and H-IC(menu) is `ActionSeparating` (`ControlledQuotient.lean@M:185`). It enters only as a labelled antecedent: as the defining condition of K1-min, and as the antecedent of conditional statements in K4. Every verdict that uses it is stated as conditional on it; it is not adopted, and an unconditional verdict resting on it is a stop (§8).

Verdicts that use the #1478 RESULT (preservation pending), the A1-04 protocol (owner questions open) or the #1634 report (not established) carry that status (§A.46 item 7).

***

## 5. Preregistered decision rule

For each class × horizon × target, and for each direction of any displayed equivalence:

1. **Already stated** at that scope in a §1.2 source → verdict as stated, with attribution (OVERLAP).
2. **Follows** by a written paper argument from §4 inputs → verdict UPPER-BOUND / LOWER-ONLY / NONE, with the argument.
3. **Counterexample**: a family in the class with equal `L_H` and unbounded `κ_car` (for `κ_pred` at horizon `{0..k}`, de Bruijn orders `k' ≥ k`) → not UPPER-BOUND; the family is exhibited, and every attribute it uses is in the class definition. A countermodel outside the class does not count.
4. **Needs** an unlisted hypothesis, a computation, Theorem 24 completeness, or another thread's scope → OPEN with the first missing step, and a stop where §8 says so.

Verdict text is written from these outcomes. Productivity test (§A.31): a cell is NEW only if it is strictly stronger than a restatement of Main:526, Substratum:268 or Prop 24.4 and either constrains a stated claim or exposes a hidden assumption; otherwise it is synthesis.

***

## 6. Controls

- **Preserved result (lower bound).** Reproduce Main:526 in K2 at `H = ℕ` with its hypotheses unchanged, for finite members only: Main:526 and `card_hidden_ge_two_pow_Istar` assume a finite hidden space (`Fintype H`); infinite members of K2 are outside this control. Failure voids every LOWER-ONLY verdict.
- **Countermodel.** The de Bruijn pair (Substratum:344) must come out as: K1-min at `{0..k}` gives no upper bound on `κ_pred`. Failure voids the horizon column.
- **Positive control (Stage 1).** K1-min at `H = ℕ`, through Prop 24.4's Hankel-rank clause, must give UPPER-BOUND on `κ_car` conditional on H-IC(passive); if that route fails, the plan records why rather than substituting another. K0 is a sanity check only (`κ_car` is given).
- **Extension control.** Thm 24(iii) / Corollary (iii) must make every extension-closed class at least non-UPPER-BOUND for `κ_car`.
- **Directional control (§A.34).** "Upper bound fails if the class is closed under law-preserving enlargement" and "upper bound holds if every member is minimal and minimal realizations are unique" are separate statements, each with its own witness. Neither is the converse of the other. No display of the form "upper bound iff no decoupled extension" is made, since its converse would be Theorem 24 completeness (open). An extension, uniqueness or density theorem never counts as a converse.
- **Quantifier control.** Main:530 and Main:578-588 bound `κ_min`; neither may be cited for `κ_car`.

***

## 7. Stages

- **Stage 1 — cheapest decisive step (paper, about one session).** Rows K0, K1, K1-min and K2 at both horizons, from §1.2 sources only, with the §6 controls. The `κ_car` cells of extension-closed classes follow from the definition of extension closure and are recorded as such, not as findings. The decisive cells are `κ_min` and `κ_pred`: whether the all-horizon Hankel rank (Prop 24.4) fixes `κ_pred` without a known bound `B`, under Prop 24.4's full-support-on-`Q` hypothesis stated explicitly (a rooted preparation is generally not full support, Substratum:344), against the de Bruijn family at finite horizons, and the K1-min positive control. Verdict per cell.
- **Stage 2 — intermediate classes.** K3, K5 and K6. For K5, check on paper whether A1-04's `F_q`/`I_R` family (fixed coupled rule, all horizons) separates sizes, and whether #1478's finite-window equality is horizon-limited, with the identity rule as the NONE control. For the ledger's selected update, record OPEN unless a paper argument from §1.2 settles it; deciding it by enumeration is a stop. For K6, determine from the ledger text whether a decoupled sublattice is admitted. For K3, compare with K2 (passive comparison class; HMM non-identifiability is attribution, Stage 4). Verdict per cell.
- **Stage 3 — interventions.** K4, building on `ControlledQuotient.lean` rather than re-deriving it: the controlled quotient refines the passive one (`controlledToPassive_surjective`), so the menu can only raise the law-determined lower bound (`intervention_separates_passive_fibre`); controlled minimality is `ActionSeparating` (`controlledMinimal_iff_actionSeparating`). The open cell is whether any upper bound on `κ_car` follows without H-IC(menu) for a finite interface menu on extension-closed members; the conditional statement under H-IC(menu) is then read from the kernel results. Verdict per cell.
- **Stage 4 — literature attribution (references to check, not claims).** Moore (1956) and Myhill–Nerode, on minimal automata; Kalman (1963) canonical decomposition and Ho–Kalman (1966), on minimal realization and the unobservable or unreachable part; Heller (1965), Petrie (1969), Ito–Amari–Kobayashi (1992), on hidden Markov realization and identifiability; positive-realization and nonnegative-rank results; Crutchfield–Young (1989) and Shalizi–Crutchfield (2001), on ε-machines as minimal, not maximal, predictive representations; Stinespring (1955) and the Kraus-rank minimum of dilations, on non-uniqueness of the environment; Rothenberg (1971), on identification. Prior art demotes NEW to synthesis.
- **Deliverable.** One report: the class × horizon × target table with each verdict's argument, hypothesis and attribution, and the precise conditions under which the asymmetry holds or fails. It receives its own independent review.

***

## 8. Stop conditions

- A needed premise outside §4, or H-IC used unconditionally → stop; owner (§A.50 item 6).
- A needed computation, enumeration or probe → stop; owner (the authorization excludes computation).
- An argument that requires Theorem 24 completeness (#983) or enters #1634's interpretation, #1723 or A1-04's bounded-budget question → stop; owner.
- A finding that contradicts a manuscript statement → record and report to the owner; no edit.
- A failed §6 control → verdicts of that stage void.

***

## 9. Non-goals

Manuscript edits; Lean work; computations; reversible undecidability (U2); finite-precision equivalence (#1216); physical record sourcing; adopting H-IC, A1 or any posit; interpretation of what an observer can know (#1634); empirical claims about the actual carrier.

***

## 10. Review

One independent non-author review of this plan at its exact published commit before Stage 1. The reviewer checks §1 for completeness against the corpus and the Issues, §3 for whether the classes meet the owner's condition, and §§5–6 for sufficiency and directionality. Execution after acceptance is paper-only; publication route and placement follow the owner's records.

***

## 11. Plan review

One independent non-author review of `807c31f1a14654bc52573ffda2c90e76eabad5b3` returned REVISE, with three blocking findings. This revision applies findings 1–10 of that review.

The confirmation pass on `215bcc2782960824b134b718f27d3d5d276b9831` returned ACCEPT WITH NITS; its one nit (Prop 24.4's full-support hypothesis in the decisive Stage 1 cell) is applied in the following revision.
