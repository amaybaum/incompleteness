# BSM-2 under #1059: evidence review for the plan

**Standing.** Revision 2 (answers the delta check of revision 1 at `cd3c74ab`, REVISE, A1, A2, B and nits a–d; revision 1 answered the plan review of `9e26b9e6`). Evidence review for a bounded paper-only planning unit under #1059, part (b).
Planning authorized by the owner at #1059 comment 7280044403 (`amaybaum`, 2026-11-30T13:34:38Z);
execution is not authorized and needs a separate owner approval. Writer: Claude. Branch
`research/bsm2-1059-20261130`; directory `verification/programmes/oi-qm/reconstruction/bsm2-1059-20261130/`.
Drafting snapshot `D`: `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`, the parent of the plan's first commit. Every `file:line` below is at
`D` unless stated. Read-only: no computation, no enumeration, no Lean, no edit to any record, Issue or
manuscript, and no premise adopted. P8 is not entered.

**Layers.** [K] kernel theorem on `main`. [P-main] paper proof in a record on `main`, with the review
standing that record states. [P-off] paper proof off `main`, used as provenance or a comparison target
and re-derived before any use (§A.42 item 8). [O] external literature, bibliographic record only, used
only for the statement named. [Def] a definition or posit, not a result. [Plan] a planning record (an
Issue comment), which proves nothing. A `*` marks a cell resting on R1-INF, whose review standing is
model review (#1431 c.7025386849, c.7025429258) and whose layer O-ACC2 and BSM-1 record differently
(§6 item 2).

## 1. What is established on `main` about the zero-noise selector P4

| # | Statement (scope) | Layer | Source |
|---|---|---|---|
| E1 | BSM-1's selector P4: "zero-noise limits of stationary laws of `X ↦ FX + (ξ, 0)`, `ξ` i.i.d. over sites and ticks with single-site law `ν` on `𝔽_q`, not a point mass"; motivation recorded as "generic perturbation respecting A5's additive structure; criterion N generalized"; class "beyond dynamics (external noise)". Test T (T1 targets, T2 free choices, T3 readiness), with P4's free choices listed as "noise class, single-site law `ν`, the choice to perturb the current slice only, and the independence hypothesis H-IND" | [Def] | `born-sel-measure-1059-20261130/PLAN.md` §2, §3 |
| E2 | BSM-1 Q-N1: for every prime `q`, `α ≠ 0`, `d ≥ 1` and non-degenerate `ν`, product Haar is the unique stationary law of the P4 chain (existence and uniqueness separately; character recursion with `M(0, b′) = (b′, 0)` and `ρ = max_{c≠0} |ν̂(c)| < 1`); the same argument on S-tor; noise on the previous slice or on both slices also gives Haar | [P-main], preserved with independent model review; "independent mathematical verification beyond model review is outstanding" | `born-sel-measure-1059-20261130/REPORT.md` §5; `PRESERVATION.md` (status table) |
| E3 | BSM-1 Q-N2: under `X_{t+1} = FX_t + (BY_t, 0)` with `B` a continuous homomorphism and `Y_t` independent of the past (H-IND), the kernel is convolution by `ζ = B_*η`; (⇐) if `sup_{a≠0} |ζ̂(a)| < 1`, Haar is the unique stationary law; countercase `ζ = δ₀`, every invariant law is stationary; the converse is not proved. H-IND fails no later than the recurrence time on a finite closed bijective carrier; on infinite carriers exact freshness needs an incoming supply, which `papers/Substratum.md:58` leaves unsettled. "P4 therefore moves the measure question to the environment's law and to H-IND. It does not remove it" | [P-main], as E2 | `REPORT.md` §5 |
| E4 | BSM-1 K-RS: under reset noise (a current site set to 0 with probability `ε`), Haar is not stationary for `ε > 0`; "the zero-noise limit is not decided and enters no verdict" | [P-main], as E2 | `REPORT.md` §1 |
| E5 | BSM-1 Q-T for P4: T1 and T3 pass; T2 **INCONCLUSIVE**: `ν` passes (every non-degenerate `ν` gives Haar), slice passes, "noise class: fixed by A5 only under H-IND, and H-IND is fixed by no record on `main`"; "the verdict for non-additive classes is undetermined (K-RS)". Open step: "a record or argument fixing H-IND, or the verdict for non-additive classes". Physical status as recorded: "an external-noise criterion, with H-IND" | [P-main], as E2 | `REPORT.md` §6 |
| E6 | BSM-1 outcome: label (ii) on S-inf (`d = 3` and `d = 1`) and S-tor: "The dynamics constrains the admissible laws to `Inv_⟨F⟩` without selecting one"; C-P = SEL-T; terminal statement "no independently justified unique selection within the list". Q-AG: on S-inf every selector gives Haar; on S-tor P4 gives counting, agreeing with P2, while P2∘P5 over `Erg_⟨F⟩` has at least `q` maximizers, none of them counting. §9: the agreement on Haar "has one source", the shared group structure of the carrier, "not a physical selection" | [P-main], as E2 | `REPORT.md` §0, §3, §7, §9 |
| E7 | O-ACC2 criterion N: "`μ` meets N if it is a weak-* limit, as `ε → 0`, of stationary laws of `N_ε ∘ φ`", with `N_ε` flipping each current-slice site independently with probability `ε` at `q = 2` | [Def] | `o-acc2-914-20261130/PLAN.md:43-44` |
| E8 | O-ACC2 T4: for every `d ≥ 1`, `q = 2`, `α = 1`, `ε ∈ (0, 1)`, product Haar is the unique stationary law of `N_ε ∘ φ`; "the only law meeting N is product Haar". C8: at `ε = 1/2` two steps send any law to Haar. G5: every Gibbs-probe member other than `(1/2, 1/2)` is FINE-TUNED under N. Scope: "noise models other than N" untouched | [P-main], preserved with independent model review | `o-acc2-914-20261130/REPORT.md:113-125`, `:259`, `:216`, `:294`; `PRESERVATION.md:41` |
| E9 | O-ACC2 S1⇐: for every `d`, `q`, `α` and every `μ ∈ Inv` with independent consecutive slices, no admissible previous-slice readout gains information from the next field beyond its address (¬VR-stat). T1: product Haar has independent slices, so ¬VR-stat. S1⇒: dependent slices give VR-stat, "a stationary two-time correlation of the law ... not a record written, held or read" | [P-main], as E8 | `REPORT.md:60-66`, `:75-87`, `:91` |
| E10 | LAW-LIFT Q4: under i.i.d. symmetric current-slice flips at `(2,1,3)`, "product Haar is the unique stationary law, and the zero-noise limit is Haar"; fine-tuning stated "with respect to i.i.d. symmetric current-slice flips. Other noise is not covered". Unique stationarity of additive CA under independent site noise is recorded as standard for first-order rules (Toom et al.; Lebowitz–Maes–Speer; pointers not re-read) | [P-main] | `law-lift-914-20261130/REPORT.md:237-242`, `:325-327` |
| E11 | Kernel: invariant laws are constant on orbits; invariance does not select for a non-transitive bijection; every A5 rule fixes 0; transitive maps determine the ensemble | [K] | `verification/lean-mathlib/OIBridge/CanonicalMeasure.lean:242` `invariance_does_not_select`, `:227` `counting_maximal_entropy` (≤ only); `StochasticInterface.lean:89` `phi_fixes_zero`, `:38` `ensembleDetermined_of_transitive` |
| E12 | R1-INF Lemma 2 (maximal-entropy translation-invariant law is Haar), Prop. 3 (P-ED under (G3) selects Haar, "relocates the uniform posit rather than deriving it"), Lemma 4 (Haar ergodic and mixing for the selected update), Prop. 9 (without (G3): `d = 1` selects Haar; `d ≥ 2` has the second rule-invariant law `m_H` of full upper entropy density) | [P-main] * | `verification/audits/foundations/r1-inf-20261119/RESULT.md` (as quoted in BSM-1 `EVIDENCE.md` row E8) |
| E13 | cenv-screen D1 R3: "entropy density is conserved by the native rule and is not lowered in weak limits" | [P-main] | `cenv-screen-20261127/PRESERVATION.md:75` |
| E14 | Main's ledger: (iv) measure selection, "a standard but substantive epistemic postulate, not derived"; (v) hidden mixing, "the same open dynamical question as the typicality selection in (iv), one conditional wearing two hats"; (vii) A5; (xiv) measurement independence, "a posit about the initial condition, not derived". The measure as a realization datum | [Def] | `papers/Main.md:738`, `:60` |
| E15 | Substratum: "whether such an incoming supply is excluded is not settled"; "the direction in which coarse-grained entropy increases rests on a low-entropy or product boundary condition, not on the rule" | [Def] / [P-main] | `papers/Substratum.md:58` |
| E16 | Main's deterministic-bijection results and posits that a per-tick external noise would touch: ledger (xvi) composition, "the update over `t` ticks followed by `s` ticks being the update over `t+s`, so that the evolution is the iterate `φ^t` of one map"; the falsifiability statement, "the hidden sector is a classical substratum — a deterministic bijection"; Lemma (permutation unitarity); the readback lemma (accessible conditional memory from readback) and Lemma (fast bath erases readback); (C2) memory persistence and (C4) history readback, and the role of (C2)–(C4) | [Def] (xvi); [P-main] lemmas | `papers/Main.md:738` (xvi), `:732`, `:272`, `:175`, `:167`, `:76`, `:80`, `:182` |
| E17 | NR-1 Lemma 2.1: under its hypotheses `F` is a bimeasurable bijection preserving Haar | [P-main] | `verification/audits/foundations/nr1-near-return-20261116/NR-1.md:148` |

**Summary.** Within BSM-1's own noise class (additive, i.i.d. over sites and ticks, any non-degenerate
`ν`, any slice), the universality question is already answered on `main` at the layer of E2: every
stationary law at every positive noise level is product Haar, so every zero-noise limit is Haar. What is
not decided on `main`: noise outside that class (non-additive, spatially dependent, temporally dependent,
state-degenerate); the status of the order of limits; any physical meaning or motivation for P4's
features; T2; how the selected law relates to record formation; and what P4 predicts beyond selecting
Haar.

## 2. Inputs off `main` (provenance; re-derived before any use)

| # | Statement | Layer | Where | Standing |
|---|---|---|---|---|
| F1 | RECFORM-2 SF-1: H-PH(2, `p`) is the local limit, on fixed windows, of product Haar conditioned on a one-site frequency macrostate at one tick; "a reformulation of H-PH, not an elimination: the posit relocates to the macrostate condition". SF-2: the same with a selected location. SF-3 at T: CONDITIONAL-ON-P8, which #914 c.7280723092 restates as conditional on diffusivity of `F` at T (undecided) | [P-off] | branch `research/recform2-914-20261130` at `6796a9c360996a577eae4396797f90a84dc192f2`, `REPORT.md` §5 (PR #1673, open, not merged) | Owner accepted the reviewed result, #914 c.7279706105 (2026-11-30T13:20:36Z); model-written and model-reviewed |
| F2 | RECFORM-2 entropy-density finding (R4): by cenv-screen D1 R3 the native rule conserves the entropy density of translation-invariant laws, so H-PH(2)'s per-site deficit `2(1 − h(p))` holds at every tick; the epoch-specific content of "low-entropy initial condition" is the one-tick product form. Assumption-watch: the phrase conflates a conserved density deficit with an epoch-specific absence of correlations | [P-off] | as F1, `REPORT.md` §2 | as F1 |
| F3 | RECFORM-2 physical-motivation scheme: independence tests I-1 to I-4; score order NOT-INDEPENDENT, NOT-SELECTING, INDEPENDENT-UNLINKED, LINKED; per-feature physical levels; verdict INCONCLUSIVE (line 7); support "mathematical CONSISTENT-ONLY; physical F-1 PROVISIONAL, F-2 ABSENT, F-3 PROVISIONAL (formal reading), F-4 ABSENT, F-5 ABSENT; empirical OPEN" | [P-off] | as F1, `REPORT.md` §0, §2 | as F1 |
| F4 | RECFORM-1: E1 (no exact two-sided write for any law with full-support window marginals, including Haar and the N-law), P1 (record budget along IL-2), C4b (`ν = 1/2` kills writes), C5 (R-mirror), Prop. W2 (a robust write at `|1 − 2p| ≥ y*`) | [P-off] | rev 1 at `9ee5726e` | Owner accepted results, #914 c.7277927374 |
| F5 | O-ACC2 provenance only: plan acceptance and review comments on PR #1653 | provenance | PR #1653 | The report itself is on `main` (E8, E9) |

## 3. Planning and owner records used (prove nothing)

| # | Content used | Source |
|---|---|---|
| G1 | Authorization (verbatim, five items, "Apply the amended §A.29 physical-first methodology", "BSM-2 execution requires separate approval"; the execution cap, three lanes there, is five lanes from #914 c.7280723092) | #1059 c.7280044403 (`amaybaum`, 2026-11-30T13:34:38Z) |
| G2 | Ranking: BSM-2 third; U3 scope ("H-P4 is introduced as a named hypothesis ... decide whether the zero-noise limit exists and equals product Haar on S-inf (d = 3, and d = 1 as contrast), and settle test T"; "Rejection. Dependence on ν"; "Pairing it with AW-PASS-1 must be explicit"); row T3 of the per-thread table; AW-PASS-1 ("A Born-measure route through Haar and a record route therefore need different laws ... Neither selection may silently assume the other") | #914 c.7278145390 (owner decision record, 2026-11-30T12:14:04Z) |
| G3 | Physical-first methodology ("Physical meaning → Physical motivation → Mathematical formulation → Derivation → Independent testing → Assumption reduction"; "An independent prediction is not itself empirical confirmation. Likewise, mathematical consistency is not itself physical justification") | #914 c.7278823197 (2026-11-30T12:42:58Z); AGENTS.md §A.29 "Introduce, then challenge" at `D` |
| G4 | Posit review: (iv) ranks first for weakest physical justification relative to load; scored S / Pa (weak) / A | #914 c.7279708462 (2026-11-30T13:20:42Z) |
| G5 | Cross-thread opportunity, recorded and not started: H-PH, posit (iv) and posit (xiv) "might eventually be explained by a common physical principle. Sharing a classification does not establish that they share a physical origin" | #914 c.7279706105 (2026-11-30T13:20:36Z) |
| G6 | P8 guidance: distinguish proving P8, refuting P8 and establishing convergence independently of P8; E-ENUM unauthorized; finite enumeration is not proof | #914 c.7280089613 (2026-11-30T13:36:30Z) |
| G7 | Owner guidance on the Born rule: "Born-rule selection: Justify why a particular probability law is physically selected, independently of its ability to reproduce quantum statistics." The record states that it binds BSM-2 planning and authorizes no execution | #1059 c.7280438574 (`amaybaum`, 2026-11-30T13:50:18Z) |
| G8 | Owner direction, as relayed by the coordinating session with the plan review: "Continue BSM-2 planning in parallel, emphasizing physical justification rather than mathematical selection alone." Execution remains unapproved | Owner `amaybaum`, 2026-11-30T13:57:22Z, recorded at #1059 c.7280840874 (§A.42 item 7) |
| G9 | P8 execution status, as relayed by the coordinating session: literal P8 is refuted at `V = E` (Theorem R); the one-sided route P8⁺, which suffices for diffusivity of `F` at T, is undecided, and so is diffusivity | Owner acceptance of the P8 result recorded at #914 c.7280723092; report on draft PR #1675, off `main`; provenance only, not support |

## 4. Internal novelty search (§A.19)

**Scope.** `git grep -i -E` over `papers/`, `book/` and `verification/` at `D`, run 2026-11-30 (UTC).

| Pattern | Relevant hits |
|---|---|
| `zero-noise\|stochastic stab` | BSM-1, LAW-LIFT and O-ACC2 only |
| `SRB\|Kifer\|random perturbation` | O-ACC2 `EVIDENCE.md:182`, `:196` (Kifer 1988, "zero-noise limits as a selection criterion for physical invariant measures. Criterion N is this notion"); other hits are binary or unrelated |
| `multiplicative noise\|reset noise\|correlated noise\|spatially correlated\|frozen noise` | BSM-1 (K-RS); an unrelated measurement-invasiveness citation; book uses unrelated to substratum noise |
| `noise class` | BSM-1 only |
| `doubly stochastic (noise\|kernel)\|random permutation noise` | none |
| `H-IND` (exact case) | BSM-1, and an unrelated hypothesis of the same name in the INTERVENE records (§6 item 3) |

**Not found in the searched record:** a verdict for P4 under any non-additive noise class, under spatially
or temporally dependent noise, or under state-degenerate (zero-preserving) kernels; any physical-meaning
statement for P4 stated before its mathematics; any statement of the order of limits as a load-bearing
feature; any comparison of entropy-density conservation (E13) with its behaviour under P4's noise.

## 5. External literature (bibliographic, not read for this review)

Each source is named only as a reading target for execution, for the statement given. None supports any
cell of the plan. Entries marked "from memory" need their bibliographic record confirmed before use.

| Source | Statement to be checked | Bears on |
|---|---|---|
| Y. Kifer, *Random Perturbations of Dynamical Systems*, Birkhäuser (1988) (as recorded in O-ACC2 `EVIDENCE.md:196`) | Zero-noise limits of stationary measures as a selection criterion; dependence or independence on the noise form | PM candidates M1s and M1g; universality |
| L.-S. Young, "What are SRB measures, and which dynamical systems have them?", J. Stat. Phys. 108 (2002) 733–754, doi:10.1023/A:1019762724717 (bibliographic record confirmed through Crossref on 2026-11-30; content not read) | Stochastic stability as a physical-relevance criterion for invariant measures of deterministic systems | M1s, M1g |
| S. Taati (2021); I. Marcovici, M. Sablik, S. Taati (2019) (as recorded in BSM-1 `EVIDENCE.md` §5) | Noisy reversible CA forget initial conditions; ergodicity of noisy CA by coupling, entropy and Fourier methods | NC-D1, NC-D2 |
| A. Toom et al.; J. L. Lebowitz, C. Maes, E. R. Speer (pointers recorded in LAW-LIFT `REPORT.md:325-327`, not re-read) | Ergodicity of probabilistic cellular automata with independent site noise | NC-A to NC-C |
| F. Ledrappier, "Un champ markovien peut être d'entropie nulle et mélangeant", C. R. Acad. Sci. Paris Sér. A 287 (1978) (from memory) | A mixing shift-invariant algebraic field on `𝔽₂^{ℤ²}` (Haar measure of a closed subgroup cut out by a local linear relation) | U-B candidate countercase |
| S. Goldstein, J. L. Lebowitz, R. Tumulka, N. Zanghì, "Canonical typicality" (2006) (as recorded in BSM-1 `EVIDENCE.md` §5) | Quantum typicality statement | Countercontrol K-TGT only (a target, never support) |

## 6. Findings and conflicts with the record (no edit made)

1. **Universality within BSM-1's class is pre-decided.** E2 answers, for every non-degenerate `ν`, the
   question the authorization's second item states in its narrowest reading. O-ACC2 T4 covers `q = 2`,
   `α = 1`, Bernoulli flips; BSM-1 Q-N1 covers every prime `q`, `α ≠ 0`, every non-degenerate `ν`, every
   slice. BSM-2's universality content must therefore lie outside that class or be an independent re-check;
   the plan says so in advance (PLAN §4).
2. **Layer disagreement on R1-INF.** BSM-1 treats R1-INF as [P-main] with model review (`*`); O-ACC2
   treats it as "not [P-main]" and re-derives what it uses. BSM-2 re-derives any R1-INF step a verdict
   uses, or cites it with `*` for context only.
3. **Name collision.** "H-IND" names BSM-1's freshness hypothesis (environment input independent of the
   past) and, separately, hypothesis H11 of the INTERVENE records (a procedure's kernel on degrees of
   freedom outside the carrier). BSM-2 writes "H-IND (BSM-1)" wherever ambiguity could arise.
4. **Owner guidance G7 is recorded** at #1059 c.7280438574 (`amaybaum`, 2026-11-30T13:50:18Z) and binds
   this plan. G8 is recorded at #1059 c.7280840874.
5. **Off-`main` support.** F1 to F4 are on branches; RECFORM-2's PR #1673 is open. Any BSM-2 result that
   preserves or uses them cites support off `main` (§A.42 item 8); PLAN §15 states how the gap closes.
6. **AW-PASS-1 versus SF-1.** AW-PASS-1 states that a Haar route and a record route "need different laws";
   F1 reformulates the record resource as Haar conditioned on a macrostate event. These are compatible
   readings (two laws, or one law and a conditioning event), and neither is established as the
   physically correct one. The plan poses the question (PLAN §6) and assumes neither.
7. **External noise retracts (xvi).** Per-tick noise from outside the substratum (reading E-ext) makes the
   evolution a random composition rather than the iterate `φ^t` of one map, retracting ledger (xvi) and
   putting at risk Main's deterministic-bijection results (E16). Under E-ext, H-P4 is a Layer-0 revision.
8. **E-int needs per-site hidden degrees of freedom for bulk noise.** Under nearest-neighbour A5, a spatial
   complement of a region couples to it only at its boundary, so the induced noise has `ζ̂(a) = 1` for every
   `a` supported in the interior and Q-N2's sufficient condition fails. Bulk per-site noise needs a hidden
   degree of freedom at each site; fresh noise from such a sector is in tension with (C2) memory persistence
   and the readback lemma (E16).
9. **R1-INF header.** Its status line still asks for a delta review (as BSM-1 `EVIDENCE.md` row E8 notes);
   unchanged here.
