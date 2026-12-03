# REV-DEP (#1741): plan for the reversibility dependency audit

**Standing.** Writer's plan, revision 2 (independent review fixes applied in revision 1; re-review fixes 1–4 and nits A–C applied in revision 2). Writer: the coordinating session. Planning only; it goes
to independent non-author review, and execution follows acceptance of the plan. Paper-only: no
premise, manuscript, Lean module, identifier, registry or posit-ledger change, no merge and no
GitHub write. One read-only computation is named (§7); no other is performed.

**Accountable Issue.** #1741.

**Authorization.** Owner `amaybaum`, #914 comment 7369522074 (2026-12-03), quoted in part:

> "Reversibility dependency audit. Find which OI results are independent of fundamental
> reversibility, which require it, and which hold under weaker conditions. Distinguish mathematical
> necessity, physical necessity and representational sufficiency, and examine finite-horizon versus
> all-time observational equivalence. … Reuse existing results and avoid unnecessary computation.
> The sourcing audit keeps its priority, and #1735 and #1736 stay on hold. No posit-ledger changes,
> retirement of reversibility, manuscript changes or merges."

Conditions recorded with it: the coordinating session is the writer, and execution follows
independent plan acceptance.

**Goal link (§A.47).** #1741, serving §A.29's rule that every substratum posit, reversibility
included, is a hypothesis kept only where observation forces it or a stated result needs it. The
audit decides, for each OI result that uses reversibility or a relative of it, which condition its
strongest proof needs and whether that need is mathematical, physical or representational, and it
decides whether the all-time obstruction is stated and scoped consistently with Main §3.4. It does
not decide whether reversibility is kept, weakened or retired (§A.50 items 2 and 6), and it is not
revised once results are in. It does not displace the sourcing audit, which keeps its priority.

**Base.** D = `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Line references
`Main:NN`, `Sub:NN`, `GR:NN` are to `papers/Main.md`, `papers/Substratum.md`, `papers/GR.md` at D.

## 1. Question and object

For each result R of the corpus that uses reversibility, bijectivity, injectivity or recurrence of
the substratum map `φ`: does R hold without that property, under a stated weaker property, or only
with it; and is the property's role in R a proof requirement, a fact forced by observation, or a
feature of a constructed representation? The object is the result as stated at its strongest
site, each direction of an equivalence taken separately (§A.34). The unit is the result, not the
line.

## 2. Inputs reused (on `main` at D)

- POSIT-MIN (#1480): `verification/audits/foundations/posit-min-1480-20261201/PM-RESULT.md`,
  §4.1 (clauses A2.1–A2.5 of determinism/bijection, their consumers, and which observation forces
  A2.2 and A2.3). Its consumer lists seed the census; its forced/not-forced findings are the
  physical-necessity input (§4), re-checked rather than inherited.
- A1-10 premise ladder: `verification/audits/foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`
  (recurrence and P-indivisibility premises, including the near-return condition (NR)).
- A1-09 dependency census: `verification/audits/foundations/a1-09-dependency-census/CENSUS.md`
  (finiteness consumers; used to separate finiteness from bijectivity, §6).
- The kernel modules under `verification/lean-mathlib/OIBridge/` cited in §3, and
  `verification/lean-manuscript-census.json` for which kernel identifiers the manuscripts cite.

The advisor's first-pass table and sketched obstruction (brief to this plan) are hypotheses to be
derived, not inputs. They are listed as H1–H13 in §3 so that each receives a verdict.

## 3. Census

**Search terms** (case-insensitive), over `papers/*.md`; and, for the mirror check of the
completeness check (iv) only, over `book/appendix-*.md`, `book/ch02-substratum.md`,
`book/ch19-open-problems.md` and their FULL mirror (§10.1):
`bijecti`, `reversib`, `injectiv`, `invertib`, `recurren`, `Poincar`, `permutation`,
`predecessor`, `information conserv`, `time-revers`, `microrevers`, `Liouville`, `period`,
`eventual image`, `(REV)`, `A2`.
The term `period` is expected to be noisy (periodic lattices, periodic boundary conditions,
oscillation periods, `periodic` in unrelated senses); its hits are triaged by context and each
non-use is marked as such under (i), not dropped.
Over `verification/lean*/**/*.lean`: `≃` on a carrier type, `Equiv.Perm`, `Function.Bijective`,
`Function.Injective`, `.symm`, `orderOf`, `minimalPeriod`, `IsPeriodicPt`, and the structures
`RootedRealization` (`CausalReadback.lean:178`), `Realization` (`HiddenMemory.lean:54`) and
`RevReal` (`Equivalence.lean:157`), each of which carries `step : _ ≃ _`.
Over `verification/**/*.md`: the same prose terms, restricted to records whose conclusions a paper
cites.

**Seed list** (from reading at D; the census may add, never silently drop):

Each row records its **object**: the substratum dynamics, a constructed realization, or the
reversible representative of Main:62. Rows whose statement is a question rather than a located
result are marked as question rows.

| ID | Result | Strongest site | Advisor hypothesis |
|---|---|---|---|
| H1 | Observational incompleteness of an embedded observer | Main:14, Main:22–28 | independent |
| H2 | S ⇒ D (finite-horizon realization) | Main:530, Main:560, `S_imp_D` | independent |
| H3 | D ⇒ Q_fb and Q_fb ⇒ S | `D_imp_Qfb`, `Qfb_imp_S` | independent |
| H4 | Existence of a unitary representation (permutation unitarity) | Main:272 | independent |
| H5 | History-dependent statistics (non-Markovianity from readback) | Main:175, Main:644 | independent |
| H6 | Unavoidable hidden predictive memory, clauses (a)–(c) | Main:618, Main:99, `unavoidable_hidden_predictive_memory` | independent |
| H7 | Hidden-memory capacity bound `m ≥ 2^{I*}` | Main:518, Main:526, `capacity_floor` | independent |
| H8 | "Operational information persistence" | to be located (§A.19); if the search finds no corpus statement, H8 is a question row classified against the definition of §10.2 | independent |
| H9 | Recovery of the complete past from the present | Main:66, Main:99 (bijective identity) | injectivity on histories |
| H10 | Global information preservation | Main:66 | injectivity |
| H11 | Return of every finite state | Main:123, Main:141 | bijectivity |
| H12 | Recurrence-scale P-indivisibility (one-step, history-readback, overlap-and-return forms) | Main:115–159, `RecurrenceHorizon.lean`, `RootedRecurrenceBridge.lean` | depends on return |
| H13 | Direct permutation-unitary representation of the actual dynamics | Main:272, Main:334 | bijectivity |
| R14 | C2-structural retention "by reversibility in every bijective realization" | Main:18, Main:76, Main:82, Main:184 | — |
| R15→ | All-time consolidation, forward: a fixed finite bijective realization with a fixed prior has an exactly periodic multi-time law; a family of rooted maps realized by one finite bijection and one shared prior satisfies `Γ_0 = I`, row-stochasticity and periodicity (PPer) | Main:654, `rootedMap_periodic`, `pper_of_finiteRootedRealizable` | sketched |
| R15← | All-time consolidation, converse: every PPer family is realized by one finite bijection and one shared prior (response-table construction) | Main:654, `pper_has_responseRealization`; assembled with R15→ in `finiteRootedRealizable_iff_pper` | — |
| R16 | Lemma 3 uniform invariant measure; doubly stochastic marginal | Main:56, Main:278 | — |
| R17 | Thermal rate ratio from microreversibility (`ΘφΘ = φ^{-1}`) | GR:68–70 | — |
| R18 | Bijectivity of every second-order update (ledger item (xiii)); a source row: bijectivity is its conclusion, via `leapEquiv`, not a hypothesis | Main:740 (xiii), `leapEquiv`, `a2_every_substratum` | — |
| R19 | Observer selection and the permutation Koopman operator | Main:760–762 (§4.6) | — |

**Completeness check.** The census is complete when (i) every paragraph of Main containing a
search-term hit is assigned to a census row or marked as non-use (comparison, definition, or
mention); (ii) every kernel identifier in `lean-manuscript-census.json` whose statement quantifies
over one of the three structures above, or takes a `≃`, `Bijective` or `Injective` hypothesis on
the dynamics, is assigned to a row; (iii) every consumer of A2.1–A2.5 in POSIT-MIN §4.1 and every
recurrence premise in the A1-10 ladder appears in a row; (iv) for companion papers and the book,
each hit is checked only for a statement stronger than the Main row it restates, which is recorded
as a finding, not a new row. A miss under (iii) voids the census until repaired. Main:654's open
questions are recorded with R15 and not classified: (a) exact all-time gluing for recurrent
families of multi-time laws, and (b) for a finite substratum, quantitative approximation of the
target on windows `t ≪ t_R` by one fixed substratum before its recurrence.

## 4. Classification and decision rule (fixed before execution)

**Menu of conditions**, fixed now; no condition is added after results are known. Each Wi records
its logical relation to bijectivity of `φ` on a finite carrier and to (REV) (A2.5, bimeasurable
bijection on a measurable carrier): **implied** by it, **equivalent** to it on that carrier, or
**incomparable** with it.

| Wi | Condition | Bijectivity, finite carrier | (REV) |
|---|---|---|---|
| W1 | injectivity of `φ` on the states reached by positive-probability histories | implied | implied |
| W2 | bijectivity on the eventual image `E`, with the initial support in `E` | implied (`E` is the whole carrier) | implied (`E` is the whole carrier) |
| W3 | preservation of the hidden prior or of the joint measure (not assuming injectivity) | incomparable: a bijection preserves the counting measure but not an arbitrary prior, and a non-injective map can preserve a measure that gives zero mass to the merged-away state | incomparable, for the same reasons |
| W4 | identity return or near-return (NR) of the rooted visible map family | implied (`φ^N = id`) | incomparable: on `X = V × ℤ` with hidden prior `ρ = δ₀`, `φ(v, h) = (σ_h(v), h + 1)`, `σ_0` a transposition of `V` and `σ_h = id` for `h ≠ 0`, is a bimeasurable bijection whose rooted map `Γ_t` is that transposition for every `t ≥ 1`, so there is no identity return or near-return; conversely W4 does not imply injectivity, since the collapse `φ(v, h) = (v, h₀)` has `Γ_t = I` for every `t` |
| W5 | retention of a specified record between its write and its readback (local preservation) | incomparable: global recoverability of the past is not local persistence of a record, since a bijection may move or re-encode it, and a non-injective map may keep it | incomparable, for the same reasons |
| W6 | injectivity on states carrying distinct registered records (A2.2) | implied | implied |
| W7 | surjectivity of `φ` | equivalent | implied |

The relations are checked at execution against the definitions, each by a one-line argument or
an explicit finite map, before any row is classified.

**Hypotheses on the actual dynamics** are the hypotheses on the dynamics that R quantifies over:
the substratum dynamics where R's object is the substratum, and the realization or representative
where R's object is a constructed realization or the reversible representative. Each row's
object is recorded (§3).

**Rule.** Each row R, at its strongest proof, receives exactly one class:

- **(a) independent:** a proof exists whose hypotheses on the actual dynamics include none of
  bijectivity, injectivity, surjectivity, W1–W7, or return (of microscopic states, or W4). A
  bijection that appears only in the conclusion, as a constructed object, does not count against
  (a).
- **(c) weaker condition:** not (a), and a proof exists from some Wi that bijectivity implies and
  that is not equivalent to it on R's carrier.
- **(c′) alternative condition:** not (a) or (c), and a proof exists from some Wi incomparable with
  bijectivity.
- **(b) requires bijectivity:** not (a), (c) or (c′), a proof exists from bijectivity, and either
  R with its remaining hypotheses implies bijectivity (on the relevant set), or an exhibited
  non-bijective model, in which R's remaining hypotheses hold and R fails, satisfies every Wi
  implied by bijectivity and not equivalent to it on R's carrier.
- **(e) requires a condition stronger than bijectivity (named):** not (a), (c), (c′) or (b), a
  proof exists from a named condition C that implies bijectivity and is not equivalent to it on
  R's carrier (for example time-reversal symmetry with a coarse-compatible involution,
  `ΘφΘ = φ^{-1}` and `Θ M_i = M_{θi}` (R17); the bare relation `ΘφΘ = φ^{-1}` holds for every
  permutation of a finite set), and an exhibited bijective model lacking C, in which R's remaining
  hypotheses hold, has R fail.
- **(d1) some condition necessary; minimal condition open:** not (a)–(c′), (b) or (e), and a
  counterexample to dropping bijectivity outright is exhibited.
- **(d2) undetermined:** otherwise, including "bijectivity sufficient, no counterexample found".

A sufficient condition found off the menu is recorded as a finding within (d2), not used to
reclassify.

**Flag.** Alongside its class, a row is flagged **statement stronger than its proof** where a
site states R more strongly than the proof it rests on supports. The flag is a finding for
propagation, not class (d2): the row is classified on what its proof establishes.

For (c) and (c′), the record also states whether R fails without any Wi (a counterexample) or whether
independence is open. A restriction of R to a smaller scope (for example to `E`) is recorded as a
separate variant row with its own class. Each proof is classified by layer: kernel-checked,
exact algebra, exhaustive finite computation, paper derivation, numerical, conjecture; the row
takes its weakest link. A reading-based finding that a proof does not use bijectivity is classed
at layer "paper derivation", not "kernel-checked", until a generalized kernel statement exists.
Each direction of an equivalence is a separate row.

**Role tag.** Each row also receives one or more of: **mathematical necessity** (R is (b) or
(e), or (c) or (c′) with a counterexample at the unconditioned level); **physical necessity**
(a clause forced by an observation the corpus records implies the condition R uses, for the same
object, POSIT-MIN AW-PM-1; judged from POSIT-MIN §4.1 and re-checked at its stated scope; every
condition of the forcing, for example "given ledger item (iv)", is carried into the tag);
**representational sufficiency** (reversibility enters only through a constructed reversible
representative, with no claim about nature's dynamics; the tag requires R's object to be a
constructed realization or the reversible representative); or **none**.

Pre-identified checks the rule must resolve, without presuming the answer:

- H2/H3 per direction: S ⇒ D concludes a bijection; the kernel route D ⇒ S passes through
  `D_imp_Qfb`, which uses the bijection to build a permutation unitary, while a visible marginal of
  any deterministic map is a stochastic law. Whether the equivalence's dependence on reversibility
  is only through class D's definition is to be settled.
- H6: the `Realization` structure carries `step : V × H ≃ V × H`; whether any proof in
  `HiddenMemory.lean` uses its inverse or injectivity (sum reindexing included) is to be read, not
  inferred from the absence of `.symm`. Main:99 already separates the bijective identity
  `I(X_{<t}; H_t | X_t) = H(X_{<t} | X_t)` from the non-injective canonical predictive quotient.
- H12: Main:133 and `pIndivisible_of_identity_return_of_overlap` state forms assuming W4 only;
  W4 is implied by bijectivity on a finite carrier but not by (REV), which bears on its class.
- R14: what retention property bijectivity gives (joint recoverability of the past from
  `(X_t, H_t)`, or persistence of a hidden record to readback), and whether the uses at Main:18,
  :76, :82, :184 need more than that property.
- R17: microreversibility is a time-reversal symmetry, stronger than bijectivity only through the
  coarse-compatibility of `Θ`; classify its dependence separately.

## 5. Recovery before necessity

For each row provisionally in (b), (e), (d1) or (d2): identify the minimal hypothesis the existing proof uses,
attempt a derivation from each applicable Wi, and record the strongest existing result, its
hypotheses, the attempted repair, the check performed and the remaining gap. Failure to weaken is
not necessity: necessity requires the implication or counterexample of §4's rule (b) or (e). Counterexamples are stated
as explicit finite maps checkable by hand; none requires computation.

## 6. Finite horizon versus all time

**Statement to verify.** Let `V` be finite and the dynamics a map `φ` of a carrier `X` with a
visible projection.

1. Finite `X`, `φ` bijective: `φ^L = id` for some `L ≥ 1`, so from any fixed prior every visible
   trajectory is periodic with period dividing `L`, and every multi-time visible law is exactly
   `L`-shift periodic. The target `0, 1, 1, 1, …` (as a deterministic law) is not periodic and has
   no exact all-time realization; every finite horizon of it has one (H2).
2. Finite `X`, `φ` arbitrary: `φ^{a+L} = φ^a` for some `a ≥ 0`, `L ≥ 1`, so every trajectory is
   eventually periodic and every multi-time visible law from a fixed prior is eventually
   `L`-shift periodic. The target is realized by `φ(0) = 1, φ(1) = 1` on `X = V`. The surviving
   obstruction is to targets that are not eventually periodic.
3. Infinite `X`, `φ` bijective: the shift `x ↦ x + 1` on `ℤ` with visible value `a(x)` for `x ≥ 0`
   realizes every deterministic visible sequence `a`.

So, for this target, the obstruction needs finiteness and bijectivity together (items 2 and 3).
In general finiteness alone excludes the targets that are not eventually periodic, and
bijectivity, or W2, tightens this to exact periodicity. The
execution checks (i) that Main:654, `rootedMap_periodic` and `pper_of_finiteRootedRealizable`
state item 1 (cited, not re-proved), and compares items 1–2 with Main:654's PPer characterization
(R15→, R15←) and with its eventually-periodic analogue for non-bijective finite maps; (ii) whether
the corpus states items 2 and 3, the eventually-periodic analogue, or the dependence above,
searched before any claim of absence (§A.19); (iii) whether any site attributes the all-time obstruction to finiteness alone or
to reversibility alone; (iv) consistency with Main §3.4's per-horizon scope and with the
observation, recorded as a question, that no finite-window record separates items 1–3 (POSIT-MIN
A2.5, "observationally idle"); (v) the link to H12: Main:654's open question (b), approximation
before recurrence on windows `t ≪ t_R`, and H12's recurrence-scale P-indivisibility are both
statements about the long-horizon behaviour at the recurrence scale, and the two rows' classes are
compared for consistency. Discrepancies are findings for propagation proposals, not edits.

## 7. Controls and the named computation

**Known-answer controls.** H11 (return of every state of a finite carrier) must classify (b):
bijectivity on a finite set gives return, and conversely return of every state implies injectivity
and hence bijectivity on that set, which meets rule (b)'s first prong; `φ(0) = 1, φ(1) = 1` shows
that dropping bijectivity outright fails. W7 does not make H11 (c), since it is equivalent to
bijectivity on a finite carrier. Its variant "every state of the initial support returns" must
classify (c) under W2 (on a finite carrier `φ` is a bijection of `E` for every map, so the
condition doing the work is the support in `E`; the variant "every state of `E` returns" holds for
every finite map and would classify (a)). H2 (S ⇒ D, finite-horizon representability; object a
constructed realization) must classify (a) with the tag representational sufficiency.

Two synthetic controls, checkable by hand:

- *(c′) control.* "If `φ` preserves the prior `μ` (W3), the visible law under `μ` is stationary"
  must classify (c′). It is not (a), and no implied Wi gives it: the swap of `{0, 1}` with
  visible identity and `μ = δ₀` is a bijection with a non-invariant prior and a non-stationary
  law. It holds for the non-injective `φ(0) = 1, φ(1) = 1` with `μ = δ₁`.
- *(e) control.* "With time-reversal-even cells (`Θ M_i = M_i`), `N_ij = N_ji`" must classify
  (e), with C the coarse-compatible time-reversal symmetry of R17. Under C the map
  `x ↦ Θφ(x)` is a bijection from `i → j` to `j → i` transitions. The bijective counterexample
  is the 3-cycle `1 → 2 → 3 → 1` with singleton cells: `N_12 = 1`, `N_21 = 0`; the involutions
  conjugating it to its inverse are transpositions such as `(2 3)`, none of which fixes the cells.

If any of the four controls classifies otherwise, every verdict is void.

**Plan-review checklist.**
- *Sensitivity:* the rule distinguishes the four controls, and the variant row of H11 shows it
  responds to scope; deleting bijectivity from H11's hypotheses moves it from proved to refuted.
- *Discriminability:* (b) and (c) are reached by the H11 pair, (a) by H2, (c′) and (e) by the
  two synthetic controls, and (d2) by any row with a bijective proof and no counterexample. (d1)
  has no known-answer control; it is reachable by construction (a counterexample to dropping
  bijectivity whose model violates an implied Wi not equivalent to bijectivity), and no class is
  preregistered for a non-control row.
- *Non-predetermination:* the controls' answers are readable in advance: H11's from Main:123,
  H2's from Main:530, Main:560 and `S_imp_D`, and the synthetic controls' from their stated maps; they test the rule, not the corpus. The advisor's table, the §4 pre-identified checks
  and §6's items are also known in advance and are disclosed as hypotheses. No class is
  preregistered for any non-control row.
- *Satisfiability:* every validity condition is checkable from `main` at D by reading proofs and
  writing finite counterexamples; none needs a build or data not on `main`.

**Named computation (C1).** A read-only static scan over the kernel modules cited in §3 listing,
per theorem, uses of `.symm`, `Equiv` lemmas (`Equiv.Perm` lemmas included, such as
`pow_card_eq_one`), `invFun`, `.bijective`, `.injective`, `.surjective`, `Function.Injective`,
the reindexing lemmas `Finset.sum_bij`, `Finset.sum_nbij`, `Fintype.sum_equiv`, `Equiv.sum_comp` and
`Finset.sum_map` (a bare `Finset.sum` match is not a hit), and flagging every `simp` in a
theorem whose context contains `≃`. Controls, run before the scan's output is used: a positive
control, which must flag `rootedMap_periodic` and `D_imp_Qfb`; and a negative control,
`tv_eq_one_sub_sum_min` (`RecurrenceHorizon.lean:48`), a theorem about two real rows on a finite
type with no `≃` in its statement, section variables or proof, which must not be flagged. If either fails, the scan is void. It is triage
for §4's reading, never a classification by itself. No Lean build is performed; a
generalization of a kernel structure from `≃` to a function, if the reading suggests one, is
recorded as a proposal and put to the owner.

**Invariants and checkpoints (§A.41).**

| Invariant | Checkpoint |
|---|---|
| The census adds rows and never silently drops one | completeness check, §3 |
| No Wi is added after results are known | diff of §4 against the accepted plan |
| The plan, its Goal link included, is not revised once results are in | the same diff, over the whole plan |
| Controls are green before any verdict | the four controls, §7 |
| C1's output is used only over green scan controls | C1 positive and negative controls, §7 |

## 8. Outputs and consequences

Outputs: the classified census table, the recovery notes of §5, the §6 verdict and a list of
propagation proposals for statements found stronger than their proofs. All are proposals. The
result may state what its classes would imply for posit-ledger item (iii) and for A2 in
`Sub:94` (for example, which results would survive replacing bijectivity by some Wi), but proposes
no ledger change: any such change is an owner decision (§A.50 items 2 and 6). Findings bearing on
the sourcing audit's use of R14 are reported to the owner and that audit's thread, not acted on.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #914 comment 7369522074 | authorization, quoted above | provenance (authority record) |
| #1741 | accountable Issue | provenance (planning) |
| #1735, #1736 | named as on hold in the authority | provenance; not used |
| Sourcing audit, Stage 1 (not located on `main` at D) | motivates the R14 check | provenance; the plan's R14 check rests on Main:18, :76, :82, :184 only |
| Advisor first-pass table and sketched obstruction | source of H1–H13 and §6 | provenance; hypotheses, each re-derived |
| #914 comment 7368655666 | definition against which H8 is classified | support off `main`, quoted with author and time in §10.2 (§A.42 item 7) |

## 10. Scope decisions by the designated writer

These are settled within the authorized scope, so the owner is not asked about them.

1. **Book.** Book chapters and FULL are checked only as mirrors, for overstatement (§3 (iv)). A full book census is outside the bounded scope.
2. **H8.** "Operational information persistence" takes the owner's definition at #914 comment 7368655666 (`amaybaum`, 2026-12-03T05:21:41Z). Excerpt: "Information persistence is the physical realizability of acquiring, transferring, storing and subsequently retrieving information through ordinary substratum dynamics, with sufficient fidelity and duration for its intended operational use. The information need not remain encoded in the same physical configuration throughout the process." H8 is classified against that definition. The §A.19 search records whether any corpus statement matches it.
3. **R14 findings.** A finding on R14 that bears on the sourcing audit is recorded in this result and cross-referenced on #914, the audit's accountable Issue.
4. **H6.** If the reading of H6 shows the bijection field unused, this is recorded as an observation. Any Lean generalization would be a separate unit and needs its own owner authorization.
