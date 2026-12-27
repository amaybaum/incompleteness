# BORN-SEL measure selection (#1059): evidence review

**Standing.** Revision 1 (answers the plan review of `363a2faf`, REVISE, R1–R8 and nits). Evidence review for a bounded paper-only unit under #1059, authorized by the owner at
#1059 comment 7272836483 (`amaybaum`, 2026-11-30T08:22:51Z). Writer: Claude. Branch
`research/born-sel-measure-1059-20261130`; directory
`verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/`. Drafting snapshot `D`:
`main` at `bfb66ac35435cb89bcb898167a103d3132d641a9`. Every `file:line` below is at `D` unless stated.
Read-only: no computation, no Lean, no edit to any record, Issue or manuscript, and no premise adopted.
The prior writer's branch (`research/born-sel-b-measure-20261104`, head `29430f7b`), its paused C-1
decisions and the #1173 assessment are read as prior evidence and are not modified.

**Layers.** [K] kernel theorem on `main`. [P-main] paper proof in a record on `main`, with the review
status that record states. [P-off] paper proof off `main` (branch or Issue comment); provenance or a
comparison target, re-derived before any use (§A.42 item 8). [O] external literature, bibliographic
record read only, used only for the statement named. [Def] a definition or posit, not a result.

## 1. What is established on `main` about measure selection

| # | Statement (scope) | Layer | Source, verbatim where quoted |
|---|---|---|---|
| E1 | On a finite reversible representative, each finite cycle carries a unique invariant law, the uniform one; the counting measure is selected among invariant laws by maximal entropy, "a selection principle, not uniqueness from invariance alone" | [P-main] Main; kernel for parts (E2) | `papers/Main.md:56` (Lemma 3) |
| E2 | Invariant laws are constant on orbits; transitive φ fixes the law; two disjoint nonempty forward-invariant sets give two invariant laws; counting maximizes entropy (`≤` only); every A5 linear rule and the wave substratum are non-transitive | [K] | `CanonicalMeasure.lean:178` `orbit_invariant_unique`, `:227` `counting_maximal_entropy`, `:242` `invariance_does_not_select`; `StochasticInterface.lean:38` `ensembleDetermined_of_transitive`, `:89` `phi_fixes_zero` (every A5 rule fixes 0), `:118` `ensemble_underdetermined`, `:191` `waveSubstratum_stochastic_interface_gap` (all under `verification/lean-mathlib/OIBridge/`) |
| E3 | Posit (iv): "a maximal-entropy principle ('the maximal-entropy invariant measure compatible with the observer's records') on a finite representative — a standard but substantive epistemic postulate, not derived" | [Def] posit | `papers/Main.md:738` |
| E4 | The measure is also a realization datum: "the emergent law is a function of (φ, partition, μ_H)"; "the counting measure is the default, not a constraint on representations" | [Def] | `papers/Main.md:60` |
| E5 | "on the orbit of the actual microstate, the uniform measure is the unique φ-invariant measure; the selection among orbits is fixed by maximal entropy compatible with the observer's records" | [P-main] first clause; [Def] second | `papers/Main.md:62` |
| E6 | μ-form / μ-number, clause by clause. (a) For every law μ on finite `S`, the finite-horizon law lies in `Q_fb`, and `S ⇔ D ⇔ Q_fb` holds for every finite-horizon law. (b) For every μ the construction uses the same permutation unitary, basis and readout, only the initial weights changing: "This is a reading of the proof, not a stated theorem". (c) The unitary's entries are 0 or 1, "so the recovered table is the same for `|U|^p` at every `p > 0`". (d) The numbers change with μ (two-state swap; CE-8); "No derivation of a selection is established, and the physical selection is open" | (a) [K] (`D_imp_Qfb`, `Equivalence.lean:294`; `finite_horizon_equivalence`, `:462`); (b) [P-main]; (c) [P-main] (Main:566, check 6); (d) [P-main]; independent ACCEPT of the landed text | `born-sel-b-measure-20261104/QB3-EVIDENCE.md:47-63`; `QB3-EVIDENCE-REVIEW.md`; `papers/Main.md:566` |
| E7 | NR-1 (Haar): product Haar "posited for this check as the natural infinite-volume law"; Prop. 4.3: the cubic-torus counting laws converge to Haar on every cylinder | [Def] + [P-main] | `verification/audits/foundations/nr1-near-return-20261116/NR-1.md:103`, `:313` |
| E8 | R1-INF. Lemma 2: among translation-invariant laws `h(μ) ≤ log|A|` with equality iff `μ = β_A`. Prop. 3 (P-ED): under (G3) translation and rule invariance and (G4) entropy density, exactly one law is selected, Haar, for every injective CA; "it relocates the uniform posit rather than deriving it". Lemma 4: for the selected update, q prime, α ≠ 0, Haar is ergodic and mixing. Prop. 5: maximal entropy of F as a ℤ-action selects Haar in d = 1 and fails in d ≥ 2 (infinite entropy). Prop. 6: Gibbs/DLR; in d = 1 a `2(q−1)`-parameter family of invariant laws at fixed conserved mover densities; Kari–Taati conservation criterion. Prop. 7: μ-O and μ-R collapse to μ-G under Haar; "maximal entropy compatible with the records" is ill-posed without a reference law and with one is the conditional law, "a preparation, not an invariant law". Prop. 9: without (G3), d = 1 selects Haar; d ≥ 2 has a second rule-invariant law `m_H` of full upper entropy density | [P-main], model-reviewed: REVISE at `229112b8` (#1431 c.7025214238); re-review ACCEPT WITH NITS of the delta to `8d39e5e9` (#1431 c.7025386849); delta confirmation CONFIRMED at `ae72e9d4` (#1431 c.7025429258), which is the last commit to `RESULT.md` on `main`. The file's header still reads "A delta review of the revised head is required"; that line is stale relative to the cited reviews | `verification/audits/foundations/r1-inf-20261119/RESULT.md:101`, `:114`, `:137`, `:175`, `:212`, `:246`, `:280` |
| E9 | C-ENV. Theorem 1(c): for d ≥ 2 every closed subgroup invariant under F and translations is the whole space or has Haar entropy density 0. R1/K2: item (iv) in A1-free form gives Haar. R3: F conserves entropy density; Cesàro limits from low-entropy product laws have density ≥ h(μ₀); asymptotic randomization for this rule is OPEN | [P-main], model-reviewed | `cenv-screen-20261127/REPORT.md:114`, `:172`, `:241-248` |
| E10 | P2-MIN. Q0 = (G) generated from a qualifying law, or (S) "selected by a principle stated independently of the gaps, with its free choices fixed by something other than the gaps"; tuning test "failed if some admissible value of x's free parameter yields ¬g". Ruling on constrained maximal entropy: "Maximal entropy at a fixed mean of a conserved quadratic Q gives covariance ∝ Q⁻¹ ... Choosing g_J is the vacuum choice, which is target-motivated, and the scale c is free" (Q0 (S) fails). K4: product Haar passes Q0 by (S) through item (iv) in A1-free form. The low-entropy condition is "unselected" | [P-main], model-reviewed | `p2-min-20261127/PLAN.md:62-63`, `:75-76`; `REPORT-r2.md:90-93`, `:192-193`, `:314-315` |
| E11 | LAW-LIFT. Q0 closed list A1 (product Haar), A2 (cubic-torus counting laws, tuning over L), A3 (Cesàro limits from Bernoulli laws, "unselected initial condition"), with exclusions. Q4: under i.i.d. symmetric current-slice flips at (2,1,3), "product Haar is the unique stationary law, and the zero-noise limit is Haar"; bounded to that noise. Exhibits invariant ergodic non-Haar laws `μ_{K_σ}` and K-stag (uniform on `{(c,c+1),(c+1,c)}`, `c_j = j₁+j₂+j₃ mod 2`), both failing Q0 | [P-main], plan ACCEPT, report REJECT then ACCEPT-WITH-NITS on revision | `law-lift-914-20261130/PLAN.md` (Q0 section), `REPORT.md:81-103`, `:237-242`; `PRESERVATION.md` |
| E12 | O-P2G. Claim E is a **finite-carrier** claim (full support excludes exact two-tick recovery; contrapositive "exact two-tick H-cur recovery ⇒ supp μ_t ≠ S (readiness)"); its proof is held in Issue comments only (#914 c.6563955678, c.6563965955) and is reproduced on `main` at statement level as control C1. On `main`, the infinite-carrier form needs H-ac (D1) or H-eq (D2); D4 shows that topological full support does not suffice. Readiness priors (C5, C6) recover by construction; §A.31 test: a prior "chosen with knowledge of F and of the target" | D1–D5: [P-main], preserved with independent model review (plan ACCEPT-WITH-NITS at `fbb742d1`, report ACCEPT at `cebc8364`); Claim E: [P-off] (Issue comments, one model review) | `o-p2g-914-20261130/PRESERVATION.md` (result table; review history; status table); `EVIDENCE.md:11`; `PLAN.md:37-38`; `REPORT.md:83` |
| E13 | natprep-1 U1–U4: untuned supply = translation and point-group invariant (U1), product (U2), unconditioned (U3), positive result on an open set of single-site laws (U4). "U2 counts every non-product stationary law as tuned" | [Def] criterion | `natprep-1-20261119/RESULT.md:51-56`, `:128-146` |
| E14 | #1173 assessment: "invariance alone selects the global weights" is false in general; finite uniform resources with deterministic readout give rational weights only; no physical factory or preparation law is sourced | [P-main], independent ACCEPT | `oi-qm-ext-1/probability-source-assessment.md:113-141` |
| E15 | OA-1 types μ-O (derived, unique invariant on the actual orbit), μ-G (posited), μ-R (posited, item (iv)) | [P-main] | `oa-1-20261112/OA-1-REPORT-r5.md:99-107` |

**Prior evidence off `main` (provenance; re-derived before use).** #1082 branch head `29430f7b`,
`BORNSEL-B-MEASURE.md`: Lemma N2.1 (invariant laws are orbit mixtures `μ_w`; entropy `H(w) + Σ w_O log|O|`),
Lemmas G and G2 (no invariant law gives a time-varying record probability 1 with the actual state in
its support), Lemma A/A2/A3 (cycle-horizon frequencies equal α; α = β iff transitive; conditioning
weights `∝ w_O |O∩A_r|/|O|`), Lemma U (every rational prior is conditioned counting). Verdict there:
"No branch is physically selected by a current OI premise beyond the stipulation of posit (iv)"; the
fork reduces to the reading of probability and the conditioning event. Independent ACCEPT at #1082
c.6711668163 (model review). The OQ decision table r6 and C-1 draft r9 are not used. O-ACC successor
plan at `e8e8cd45` (branch `research/o-acc2-914-20261130`, PR #1653, open, head `9a5b82ce`) is read
for its criteria only: 𝒬 = LAW-LIFT's Q0, and N = zero-noise stochastic stability (`PLAN.md:35-44`);
its T4 states that N selects only Haar for q = 2, α = 1, every d. It is off `main` (provenance).

**Summary of the established position.**
- Invariance under the dynamics constrains (it excludes non-invariant laws) and does not select
  except for transitive φ [K]. The native finite representatives and the native infinite rule are not
  transitive [K; E8 Lemma 4].
- Every unique selection on record is made by a principle beyond the dynamics: maximal entropy
  (posit (iv); P-ED, which needs translation invariance in d ≥ 2), the torus-counting limit (which
  inherits the finite counting selection), or zero-noise stability under one stated noise. All of
  these select Haar or counting. The records state that each is a posit or a criterion, not a
  derivation (E3, E7, E8 Prop. 3, E11).
- Within the `Q_fb` construction on finite carriers, the Born form holds for every law [K], and the
  construction's unitary is the same 0/1 permutation for every law, so the recovered table is the same
  for every exponent `p > 0` [P-main: a reading of the kernel proof, E6 (b)–(c)]. In that scope no law
  choice bears on the exponent.

## 2. The four owner questions against BORN-SRC-1

BORN-SRC-1 (#914 c.6567852459, verbatim records c.6567870091 and c.6567879365; base `02009693`).

| Owner question | BORN-SRC-1 obligation | Fork branches | Owner questions that bear | What blocks it |
|---|---|---|---|---|
| Q-A: does OI constrain the admissible laws? | (b) | α, β, γ, δ, ε | O3 (name β or formalize γ) | Nothing for a paper analysis; (b) is `ready`. O3 is not decided here; γ is read as BSB's readings, of which γ-c reduces to β-conditioning |
| Q-B: does it uniquely select one? | (b), "Architecture ⇒ unique μ" | branch choice itself | O3 | As Q-A. Any manuscript statement about γ waits on O3 |
| Q-C: does it select the exponent 2? | (a), and (d) as one route to it | none: by E6 the exponent is invisible under every branch | O1 (formal target for (d): (d′) modulus-only dense readout, or Gleason/Busch noncontextuality); O5 (BORN-1 as a cited scope remark) | (a) and (d) are `blocked: owner questions` (O1) in the #1059 planning block. A record about (a) needs O1 first (BORN-SRC-1 §6) |
| Q-D: are law and exponent independent or connected? | (a) × (b), and (d2) "a probability assignment under (b)'s measure" | all | O1 | Direction "law ⇒ exponent" within the `Q_fb` construction is recorded by E6 (b)–(c) [P-main]: no law bears on it there. Direction "exponent or context-independence ⇒ law" needs (d1)–(d4), and (d1) is a case of (c), blocked on O-INS |

## 3. Independence criteria on `main`, and where they disagree

| Criterion | Source | What passes | Parameter rule | Non-product laws |
|---|---|---|---|---|
| P2-MIN Q0 (G)/(S) + tuning test | E10 | generated from a qualifying law, or selected by a gap-independent principle with free choices fixed independently | fails if **some** admissible value gives ¬g (universal) | admissible if (G) or (S) holds |
| LAW-LIFT Q0 | E11 | membership of a closed list A1–A3, every entry with a stated physical reason | P2-MIN's tuning test, plus a component rule (choosing one ergodic component is a free choice) | admitted through A2 or A3 |
| natprep-1 U1–U4 | E13 | symmetric, product, unconditioned, positive on an **open set** of parameters | open-set robustness (existential neighbourhood) | all tuned by U2 |
| N (stochastic stability) | E11 Q4; O-ACC2 plan (off `main`) | weak-* limits of stationary laws of one stated noise chain | none; the noise model is fixed by the record | only if stationary under the noise |

Disagreements, stated:
- **Universal versus open-set tuning.** P2-MIN fails a family if any admissible value fails; U4 passes
  a result that holds on an open set. A family that works on an open set but not everywhere passes U4
  and fails P2-MIN.
- **Non-product laws.** U2 excludes them all; LAW-LIFT admits the A2 torus laws (non-product, finite
  support per period) and A3 limits.
- **Membership versus principle.** LAW-LIFT's Q0 is a closed list; P2-MIN's (S) is an open test of
  any stated principle. A principle not on the list fails LAW-LIFT's Q0 and may pass P2-MIN's (S).
- **N fixes a noise model by citation, not by a test.** Its verdict is relative to that model
  (LAW-LIFT bounds Q4 to "i.i.d. symmetric current-slice flips"). No record on `main` tests whether
  the choice of noise class is itself target-independent.
- **Invariance.** LAW-LIFT records the owner's position that invariance alone is "necessary but not
  physical"; C-ENV/P2-MIN pass Haar through item (iv), "the maximal-entropy **invariant** measure", so
  invariance enters as a clause of the passing principle (P2-MIN REPORT-r2:105-107).

## 4. Internal novelty search (§A.19)

**Scope.** `git grep -i -E` over `papers/`, `book/` and `verification/` (including
`verification/lean-mathlib/`) at `bfb66ac3`; Issue #1059 body and all 28 comments; #914 comments
6567852459, 6567870091, 6567879365 and 7270573248; #1082 branch head `29430f7b`; O-ACC successor plan
at `e8e8cd45`. Run 2026-11-30 (UTC).

| Pattern | Files | Relevant hits, with attribution |
|---|---|---|
| `longest (cycle\|orbit)\|maximal period\|maximum period` | 2 | a C probe's printed "Longest cycle"; a manuscript-audit row on Landau's bound. Neither selects a law by orbit length |
| `ergodic decomposition\|extremal invariant\|ergodic component` | 8 | A1-REMAINDER L2 "μ-O as an ergodic component of a declared invariant law" (`a1-remainder-20261119/REMAINDER.md:61`, `:113`, `:158`); LAW-LIFT's component rule; phase-1 r2 remark on non-extremal laws. None states maximal entropy restricted to ergodic laws |
| `washes? out\|prior[- ]washout\|independent of the ... prior\|prior-independen` | 4 | `verification/README.md:651` and a probe comment: permutation matrices are prior-independent. No characterization of when conditioning removes prior dependence |
| `unique stationary\|unique invariant (law\|measure)` | 13 | LAW-LIFT Q4 (flip noise, (2,1,3)); `CycleFibreHull.lean:369` (transitive carrier); OA-1 / r1-l8 μ-O |
| `additive noise\|convolution (noise\|kernel)\|noise class` | 0 | none |
| `stochastic stability\|zero-noise` | 2 | LAW-LIFT plan and report only |
| `Pivato\|Yassawi\|Miyamoto\|Sobottka` | (C-ENV, phase 1, LAW-LIFT) | Pivato–Yassawi cited for asymptotic randomization, applicability open |
| `Furstenberg\|Rudolph\|Einsiedler\|measure rigidity` | many | only Pusey–Barrett–Rudolph; no measure-rigidity citation |
| `Jaynes` | 5 | #1173 assessment cites Jaynes 1957; others are Jaynes–Cummings |
| `Toom\|Lebowitz\|probabilistic cellular` | 8 | LAW-LIFT §9 pointer to Toom et al. and Lebowitz–Maes–Speer (not re-read); others unrelated |
| `Gleason\|frame function` | 4 | Main [54] (orphan, BORN-SRC-1 F6); measurement-record-formation amendments |
| `Logiurato\|Smerzi\|Aaronson\|Masanes\|Galley` | 25 | BORN-SRC-1, #1173 assessment and records citing them for (a) |
| `Zurek\|envariance\|Deutsch.Wallace` | 5 | measurement-record-formation amendments only |
| `KMS\|Gibbs state\|DLR` | many | R1-INF Prop. 6 (Gibbs/DLR, d = 1); SM/GR unrelated uses |
| `typicality` | many | R1-INF Prop. 7; OA-1; Main posit (v) "typicality selection in (iv)" |

**Not found in the searched record** ("new" only in that sense): maximal entropy among ergodic laws
on a finite representative; the comparison of "ergodic first" with "maximal entropy first"; a
characterization of prior washout under conditioning on one-time window events; Haar uniqueness under
general additive noise for q prime, α ≠ 0 (only q = 2, α = 1 on `main`), which is new to the corpus
only, the noisy reversible-CA literature of §5 covering it in substance; the reduction of
stochastic stability under linearly induced noise to the environment's law.

## 5. External literature (bibliographic records only)

Each source is used only for the statement named. Full texts were not read in this review.

| Source | Statement used | Bears on |
|---|---|---|
| S. Taati, "Reversible cellular automata in presence of noise rapidly forget everything", arXiv:2105.00725 (AUTOMATA 2021, OASIcs) | Abstract: reversible surjective CA with positive additive noise forget the initial configuration exponentially fast | P4 for additive noise |
| I. Marcovici, M. Sablik, S. Taati, "Ergodicity of some classes of cellular automata subject to noise", Electron. J. Probab. 24 (2019), paper 41; arXiv:1712.05500 | Ergodicity of noisy CA by coupling, entropy and Fourier methods; for surjective CA the uniform Bernoulli law is invariant | P4 |
| M. Pivato, R. Yassawi, "Limit measures for affine cellular automata", Ergodic Theory Dynam. Systems (2002); arXiv:math/0108082 | Nontrivial linear CA on (ℤ/p)^{ℤ^D} are diffusive and send harmonically mixing measures to Haar | P3, A3 (applicability to the second-order rule open, E9) |
| M. Pivato, R. Yassawi, arXiv:math/0306136 (sofic shifts) and arXiv:math/0210232 | Randomization needs full support in known conditions; long-range order can block it | P3 |
| B. Host, A. Maass, S. Martínez, "Uniform Bernoulli measure in dynamics of permutative cellular automata with algebraic local rules", Discrete Contin. Dyn. Syst. 9 (2003) 1423–1446; M. Sablik, "Measure rigidity for algebraic bipermutative cellular automata", Ergodic Theory Dynam. Systems 27 (2007) 1965–1990, arXiv:math/0510564; M. Pivato, "Invariant measures for bipermutative cellular automata", arXiv:math/0306211 | Measure rigidity: Haar is characterized among (F, shift)-invariant laws under added hypotheses (entropy, ergodicity); periodic-orbit laws are also invariant | P1, P5 |
| J. Kari, S. Taati, "Statistical mechanics of surjective cellular automata", J. Stat. Phys. 160 (2015) 1198–1243 | Shift-invariant Gibbs measures of a Hamiltonian are mapped onto themselves iff the CA conserves it; strongly transitive CA have no invariant Gibbs measure other than uniform Bernoulli | P2 constrained forms, Gibbs/KMS |
| E. T. Jaynes, "Information theory and statistical mechanics", Phys. Rev. 106 (1957) 620 (as recorded in the #1173 assessment) | Maximal entropy under stated constraints gives the exponential family | P2 |
| S. Goldstein, J. L. Lebowitz, R. Tumulka, N. Zanghì, "Canonical typicality", Phys. Rev. Lett. 96 (2006) 050403, arXiv:cond-mat/0511091 | Reduced states of most wave functions in an energy shell are canonical | typicality (quantum, ambient: context only) |
| A. M. Gleason, J. Math. Mech. 6 (1957) 885; P. Busch, Phys. Rev. Lett. 91 (2003) 120403, arXiv:quant-ph/9909073 | Noncontextual probability on projectors (dim ≥ 3) or on all effects is given by a density operator | exponent unit (d) |
| F. Logiurato, A. Smerzi, "Born rule and noncontextual probability", arXiv:1202.2728 | Born rule from noncontextual probability of |c|² | exponent unit (a), as BORN-SRC-1 |
| S. Aaronson, quant-ph/0401062; L. Masanes, T. D. Galley, M. P. Müller, Nat. Commun. (2019), arXiv:1811.11060 | Only the 2-norm admits nontrivial linear norm-preserving maps; measurement postulates operationally redundant given quantum structure | exponent unit (a), as recorded on `main` |

## 6. Conflicts with the planning record (no edit made)

1. The #1059 planning block still names `writer-born` and #1082 for part (b) and records the measure
   analysis as paused. The owner reset (#1059 c.6880247031) superseded standing writer assignments, and
   c.7272836483 authorizes this distinct unit. The block has not been updated to record it.
2. The owner's question Q-C (exponent) is inside the 2026-11-30 authorization, while the planning
   block marks (a) and (d) `blocked: owner questions` (O1). This plan defers Q-C to a later unit and
   treats O1 as still open.
3. NQ-1059 (the 2026-11-09 exponent re-assessment) was folded into #1211/#1217 NQ1 (c.6742191078). An
   exponent unit must check that record first.
4. The block's status sources cite `Main.md:20` and `:288` at `4759d27b`; at `D` the same text is at
   `:18` and `:290`.
5. R1-INF's header says a delta review is required. The reviews on #1431 (c.7025386849, ACCEPT WITH
   NITS; c.7025429258, CONFIRMED at `ae72e9d4`, the version on `main`) supply it; the header line is
   stale. Its standing is model review, not independent mathematical verification.
6. LAW-LIFT's F-B (AW-HAAR, #914 c.7270573248) is recorded as unverified; this unit does not test it.
7. The owner's direction admits "observer formation or physical preparation selects the relevant
   law". Three mechanisms are kept apart: (a) conditioning an existing law on an observer or
   preparation event, the only one this unit tests; (b) physical selection of the law through observer
   formation by an independently justified mechanism, legitimate, open and untested here; (c)
   readiness, where a law is preferred because it produces the observers or records needed, which is
   circular. Only (c) is excluded, and only by the readiness clause. Testing (a) does not exhaust
   observer-related selection.
