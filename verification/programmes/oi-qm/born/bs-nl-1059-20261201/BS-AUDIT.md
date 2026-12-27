# BS-NL (#1059, BORN-SEL part (b)): evidence audit for law selection by reversible nonlinear rules

**Standing.** Planning record, draft 2 (answers the independent review of draft 1; dispositions in `BS-PLAN.md` §15). Model-written; delta review pending. Source reading only: no computation, no
Lean, no commit, push or GitHub write, no manuscript or registry change, no premise adopted. It is the evidence
basis of `BS-PLAN.md`, beside it, and is reviewed with it.

**Base.** `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (2026-12-01, the merge of #1693 after the A5
retirement #1692). `Main:n`, `SM:n`, `Sub:n` are lines of `papers/Main.md`, `papers/SM.md` and
`papers/Substratum.md` at that commit.

**Goal link (§A.47).** #1059 (Foundational), part (b), the μ leg of O-OBSMU. The unit decides whether relaxing
A5 to a named conditional assumption opens a dynamical route to selecting the probability law that the exact
linear rule leaves open, or whether each route the corpus has examined is independent of linearity. The Born
exponent, part (a), stays deferred pending O1.

## 1. Authority, quoted

- **This unit.** #1059 comment 7311091315 (`amaybaum`, 2026-12-01T12:24:39Z), recording the owner's decision in
  the coordinating session: "Ok let's add another 4". The lane: "**BORN-SEL (#1059), part (b):** can the dynamics
  of a nonlinear rule select the probability law that the exact linear rule does not?" Conditions: "Each plan gets
  one independent review and then comes to the owner for execution approval; any computation is listed for
  separate approval. Independently justified provisional hypotheses are allowed under §A.29. OI–QM reconstruction
  keeps the highest priority."
- **Sibling staging.** #914 comment 7310538625 (`amaybaum`, 2026-12-01T12:01:54Z): "Allow independently justified
  provisional hypotheses under §A.29. Minimize verification and procedural complexity." It starts EMERGENT-LIN
  (#1049) and NL-DEPTH (#1010) planning and queues NL-ENERGY (#1049, with #1217).
- **Binding guidance for any Born-rule unit.** #1059 comment 7280438574 (`amaybaum`, 2026-11-30): "Justify why a
  particular probability law is physically selected, independently of its ability to reproduce quantum
  statistics." and "An independent prediction is not itself empirical confirmation. Likewise, mathematical
  consistency is not itself physical justification."
- **The owner's four questions** (#1059 comment 7272836483, 2026-11-30): whether OI constrains the admissible
  laws, uniquely selects one, selects the quadratic exponent, and whether law and exponent are connected; "Do not
  assume that product Haar is physically preferred merely because it is mathematically natural. Equally, do not
  assume that another law must be selected because product Haar obstructs quantum reconstruction."
- **Diffusivity ruling.** #914 comment 7284538982 (`amaybaum`, 2026-11-30T16:21:38Z): "No further diffusivity
  investigation is authorized." Its context is the native linear rule (MIX-PHYS). Whether it covers convergence
  questions for nonlinear rules is put to the owner (plan, OQ-1); the plan excludes them by default.

## 2. Writer ownership and conflicts

- #1059's planning block still names `writer-born` on #1082's branch for part (b), with the measure analysis
  paused and C-1 unfrozen and unrun. That entry is superseded as standing ownership by the reset recorded at #1059
  comment 6880247031, #1082 is closed without merging (#1059 comment 7024058669), and later part (b) units (BSM-1,
  BSM-2) ran on their own branches without touching it (#1059 comment 7272836483).
- **This unit:** writer Claude; proposed branch `research/bs-nl-1059-20261201` from `main`; proposed record
  directory `verification/programmes/oi-qm/reconstruction/bs-nl-1059-20261201/`. Neither exists on the remote
  (checked at the base). It does not read from, write to or resume `research/born-sel-b-measure-20261104`, the
  paused measure analysis, C-1, or the OQ-14 and CC-ORDER items.
- **No conflicting writer found.** Open pull requests under #1059 are #1677 (BSM-2) and #1675 (P8), each on its
  own branch; neither is touched. Since drafting, EMERGENT-LIN has branch `research/emergent-lin-1049-20261201`
  with draft PR #1698 (files only under `verification/programmes/substratum/emergent-lin-1049-20261201/`), and
  NL-DEPTH has `research/nl-depth-1010-20261201` with draft PR #1699 (files only under
  `verification/programmes/substratum/nl-depth-1010-20261201/`). NL-ENERGY has no branch. EMERGENT-LIN uses S1,
  X-NL and S4 as negative controls and S2 as a test object; no file is shared.
- **Recorded for the owner, not acted on:** #1059 comment 6880247031 also says "work already in flight continues
  with its recorded writer", so `writer-born` remains the recorded writer of the paused measure analysis and C-1,
  should either resume. This unit's isolation from those files, not the age of the entry, is what removes the
  conflict. The block's standing ownership for new (b) units is superseded; its maintenance is the owner's (no
  GitHub write is made here).

## 3. The question, separated

"Select the probability law" is read as in BSM-1 and QB-3: the law μ on the carrier's states (O-OBSMU's μ leg),
not the Born dictionary. Main keeps them apart: the Born form `p = |U|²` is "part of the definition of
`Q_fb`: the equivalence exhibits the Born form and does not select the quadratic exponent" (Main:18; also
Main:228, :290, :357). The plan addresses the owner's first two questions for nonlinear rules (does the dynamics
constrain, does it select uniquely); the exponent and the connection question are non-goals.

## 4. Evidence on `main`, with verified scope

Layers: [K] kernel; [P-main] paper result on `main` at the review standing its record states; [EC]/[N] exact or
numerical computation; [P-off] off `main` (provenance only); [O] external.

| # | Item | Where on `main` | What it establishes, and its scope | Layer / standing |
|-|-|-|-|-|
| E1 | A5 is a named conditional assumption; nonlinear updates are admissible | Main:370 (§3.3, coupling-graph paragraph); Sub:100; ledger Main:740 no longer lists A5; AGENTS.md §A.29 posit list | Results using linearity state it as a hypothesis; under A5, `G_φ^K = G_φ` for every non-empty `K`, so a state-dependent coupling graph needs a nonlinear update (Main:370) | [P] manuscript |
| E2 | Invariance alone does not select | `OIBridge/CanonicalMeasure.lean` (`invariance_does_not_select`, `counting_maximal_entropy`, `orbit_invariant_unique`); `OIBridge/StochasticInterface.lean` (`ensembleDetermined_of_transitive`, `phi_fixes_zero`, `ensemble_underdetermined`) | For a finite bijection: (⇐) a transitive map has a unique invariant law (`ensembleDetermined_of_transitive`); (⇒) a non-transitive map has two disjoint non-empty invariant finite sets (two of its orbits), whose uniform laws are distinct invariant laws, the bridge to `invariance_does_not_select` being this orbit decomposition, which is elementary and not in the kernel. Counting has maximal entropy among laws on a finite set; every additive rule fixes 0 | [K] for (⇐) and the counting and fixed-point facts; (⇒) [K] plus the stated bridge; `phi_fixes_zero` concerns additive rules only |
| E3 | Cycle structure of the exact linear rule | SM:296, *Remark (cycle structure of the exact linear rule)*; SM:294 | For prime `q = p`, `p ∤ L`, translation-invariant coupling: `F^{p(p^{2m}−1)} = I`, so the largest energy shell is not a single cycle, with more than `p^{2N−2m−2}` cycles; `F` conserves `E`, every `Q_B` and every `P_C`. Composite `q`, `p ∣ L` and non-translation-invariant couplings are outside the statement | [P-main], with exhaustive censuses [EC] in 91 cases |
| E4 | The rounded rule, numerically | SM:294 | `R_q`: no nonconstant polynomial invariant of degree ≤ 2 at the computed instances; in exact censuses (d = 3, L = 2, q = 2, 3; d = 1, L = 5, q = 3, 4) the largest cycle holds at most 1.9 % of phase space; chaos diagnostics. Chaos does not establish full-shell sampling (SM:294, :298) | [EC], [N] at the stated sizes |
| E5 | BSM-1 | `.../born-sel-measure-1059-20261130/REPORT.md`, `PRESERVATION.md` | For the linear rules on `main`: label (ii) on S-tor and S-inf (constrains without selecting); conditioning does not remove the dependence on the law (Q-W∞ (⇒)); at least `q` longest cycles on the torus (Q-E (e1)); Haar the unique stationary law under non-degenerate additive noise (Q-N1), with freshness H-IND failing by recurrence on finite carriers (Q-N2); every selector rests on a posit | [P-main], independent model review ACCEPT (PRESERVATION); arguments use linearity (character duality, invariant factors) |
| E6 | R1-INF | `verification/audits/foundations/r1-inf-20261119/RESULT.md` | For every injective CA on a full product: counting on `Per_L` is invariant (Lemma 1(a)); `β_A` is invariant (Lemma 1(c)); maximal entropy density among translation-invariant laws selects `β_A` (Lemma 2); invariant Gibbs laws of a nonzero interaction exist iff `F` conserves it (table, Kari–Taati 2015 Thm. 41) | [P-main], model review only (#1431), marked `*` in BSM-1; RESULT.md's own status line reads "A delta review of the revised head is required" (F11). Proposition 9 (without (G3)): `d = 1`, α a unit, the rule selects `β_A`; `d ≥ 2`, not unique (`m_H`); both proofs use the linear structure |
| E7 | QB-3 | `.../born-sel-b-measure-20261104/QB3-EVIDENCE.md` | The μ-form / μ-number classification; "OI has not yet been shown to derive the Born rule or select the physical probability measure" | [P-main] with its review record |
| E8 | Posit (iv) and the realization-datum reading | Main:60; Main:740 (iv), (v) | The measure selection is a maximal-entropy posit on a finite representative; the mixing hypothesis (v) is "the same open dynamical question as the typicality selection in (iv)" | [P] manuscript |
| E9 | Candidate nonlinear rules fixed before any check | `.../a5-feas-1049-20261130/A5-SELECTION-LIST.md`, `A5-SELECTION-RESULT.md`, `A5-FEAS-PLAN.md` §4b | S1–S5 defined with stated, unverified motivations; S1 selected, S2, S3 admissible, S4 excluded (D5, D7), S5 excluded (D2, D4); X-NL defined with motivations (m1)–(m4); `R_q` carries flag MS3 (built by rounding the linear formula) | [P-main], model-written; joint check recorded |
| E10 | Level transfer | `.../a5-feas-1049-20261130/CHECKPOINT-S4-C1.md` | Exact censuses at q = 4, 8: the linear, affine and polynomial (e2) site maps preserve every digit level; `R_q`, X-NL and S1 do not; level-preserving controls show no dependence of the mod-2 readout on deeper digits for t ≤ 6 | [EC], model-written, S6 review on `main` |
| E11 | Real conserved local quantities | `.../a5-feas-1049-20261130/CHECKPOINT-S4-C2.md`; `verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md` | Linear rule at d = 2, 3: no real conserved density of any finite range beyond constants and coboundaries (ENERGY-INV T2). `R_q`, X-NL, S1 and the linear control: ABSENT on 1×1×1 (n = 2, 3, 4) and 2×1×1 (n = 2, 3) windows at d = 3, L = 5 | [EA] reviewed; [EC] within the stated windows only |
| E12 | A5-PHYS and A5-FEAS verdicts | `.../a5-phys-1049-20261130/REPORT.md`; `.../a5-feas-1049-20261130/CHECKPOINT-S5.md` | No independent physical justification of fundamental linearity; `R_q` about the mid-alphabet background has the d = 3 wave as leading-order lift (MS3 flag); A5-FEAS verdict INCONCLUSIVE | [P-main], model review |
| E13 | Noise selection at q = 2 | `.../law-lift-914-20261130/REPORT.md` Q4 | With i.i.d. Bernoulli(ε) current-slice flips at (2, 1, 3), product Haar is the unique stationary law | [P-main] |

### The three items the request names

- **"MIX-PHYS E6: the Gaussianization / shell measure fails for the exact linear rule."** The record is off
  `main` (report r1.2 at `13929ede`, `research/mix-phys-914-20261130`; owner-accepted at #914 comment
  7284538982). On `main` the same fact is SM:296 (E3), proved for prime `q` with `p ∤ L`. MIX-PHYS states it at
  `q = 2^16` by a `Q_B` witness; that instance is support off `main`. **Finding F1** (§5).
- **"P8 refuted for the native LCA."** Off `main` (`research/p8-914-20261130`, head `91165c7b`, PR #1675):
  REFUTED-P8 for the literal Pivato–Yassawi condition at `V = E`, for `F` and every power; diffusivity of `F` at
  T undecided; "Refuting a sufficient condition does not refute the conclusion it would have established."
  Provenance only. The plan uses neither P8 nor diffusivity.
- **"The Born-rule records under #1059."** On `main`: BSM-1 (E5), QB-3 (E7). Off `main`: BSB and C-1
  (`research/born-sel-b-measure-20261104`, `29430f7b`), the #1173 probability-source assessment, BSM-2 (PR
  #1677, `0ff05200`: verdict INCONCLUSIVE, physical support for the P4 selector ABSENT, accepted by the owner at
  #1059 comment 7283687083). Provenance only.

## 5. Findings the plan must respect

- **F1. The linear known answer on `main` is the prime-`q` class.** SM:296 covers prime `q`, `p ∤ L`. The
  `q = 2^16` instance rests on MIX-PHYS, off `main`. It is recovered by a paper witness for every `n ≥ 4`,
  `n = 16` included (plan §8, note R-1): `u = 0`, `v = e₀` against `v = e₀ + 2^{⌈n/2⌉}e₁`, both with `E = 1`,
  with `Q_B` (`B = T₁ + T₁⁻¹`) equal to 0 and to `2^{⌈n/2⌉+1} ≢ 0`; it fails at `n = 2, 3`. No question of the
  plan uses shell splitting at `q = 2ⁿ`.
- **F2. Some selectors are already independent of linearity.** Counting is invariant and of maximal entropy
  for every finite bijection [K]; `β_A` is invariant for every injective CA and is the unique maximal-entropy-
  density law among translation-invariant laws, that is, under (G3) (E6, Lemma 2, Prop. 3). No rule in the class
  changes these. Without (G3) the maximal-entropy selector depends on the rule (R1-INF Prop. 9), so it stays a
  question (plan M3′).
- **F3. Invariance alone is expected to fail for the whole class.** E6 Lemma 1(a) makes counting on `Per_L`
  invariant on `Ω` for every injective CA, and it differs from `β_A`; on a torus, the states fixed by a
  translation form a proper non-empty invariant set for every translation-commuting rule. Neither corollary is
  stated on `main` for nonlinear rules (search, §7). Disclosed as an anticipated answer (plan Q1).
- **F4. Real conservation does not separate linear from nonlinear at d = 3 on the present record.** E11: none
  for the linear rule (any finite range) and none for `R_q`, X-NL, S1 within the windows tested. The Gibbs route
  separates them only where the linear rule has real conserved densities (d = 1, `α² ≡ 1`, R1-INF Prop. 6,
  BSM-1 K-GG), or if a nonlinear member is shown to have one (NL-ENERGY).
- **F5. Where the linear rule's failure is specific, it is mod-q or level-structural:** shell and cycle
  splitting (E3), non-unique longest cycles (E5 Q-E (e1)), level preservation (E10). These are the places a
  nonlinear rule can differ, and the plan tests them.
- **F6. Noise relocates the question** (E5 Q-N2; BSM-2 provenance). A nonlinear rule with level transfer (E10)
  may supply noise to the readout level from its own deeper digits. Such a selection would rest on the law of
  those digits; the plan tests whether it relocates, as Q-N2 did for external noise.
- **F7. The candidate motivations are stated, not verified** (E9). Their physical support level must be scored
  before any mathematics; BSM-2 disclosed that its physical-motivation checkpoint was not held as planned
  (#1059 comment 7283687083). The plan gates it.
- **F8. `R_q` and the declared order.** `R_q` carries MS3; S1, S2, S3 and `R_q` read the canonical
  representatives `0, …, q−1`, an order on `ℤ/q` that A5-PHYS PM6(6b) records as a declared choice. Any
  favourable cell for these members is flagged accordingly.
- **F9. Gauge-twisted translations.** A4 allows commutation with translations up to gauge (Sub:98). The
  class-level arguments of F3 use exact commutation; the plan states that scope.
- **F10. The record already separates three members from the linear rule at the readout level.** A5-FEAS
  CHECKPOINT-S4-C1 C1(ii) shows that the mod-2 readouts of `R_q`, X-NL and S1 depend on deeper digits at some
  `t ≥ 2`, while the linear rule's does not. The plan's M6 therefore differs from the linear rule for these members
  before any argument, and no "same as the linear rule" verdict can fire with them in the list.
- **F11. R1-INF awaits a delta review** of its revised head (its own status line). The plan re-checks the steps it
  uses (control K-R1) instead of relying on the citation.

## 6. Off-`main` references (§A.42 item 8, classified by reading each use)

| Reference | Used for | Classification |
|-|-|-|
| MIX-PHYS r1.2 `13929ede` | the `q = 2^16` instance of shell splitting | support off `main` (gap); the plan cites SM:296 for prime `q` and recovers `q = 2ⁿ` by K-LIN-2b before use |
| P8 `91165c7b` (PR #1675) | context only | provenance |
| BSM-2 rev 2 `0ff05200` (PR #1677) | the physical-motivation scoring format; the finding that the noise selector lacks physical support | provenance; every fact the plan uses is from E5 on `main` |
| BSB, C-1, OQ decisions (`29430f7b`) | none | provenance; not read into the plan |
| #1173 probability-source assessment | none | provenance |
| EMERGENT-LIN draft PR #1698 (H-DITHER) | coordination; the overlap of its H-DITHER with the plan's `𝒟⁺` | provenance; not used as support (§A.46 item 7) |
| NL-DEPTH draft PR #1699 (reference prior) | coordination | provenance; not used as support |
| Owner comments quoted in §1 | authority | quoted with author and time (§A.42 item 7) |

## 7. Corpus and literature search (§A.19)

Patterns searched over `papers/`, `book/` and `verification/` at the base: `MIX-PHYS`; `P8` with `refut`;
`Hedlund|Coven|Kari|Taati|Pivato`; `asymptotic randomi`; `not transitive|never transitive|single cycle on`;
translation-invariant states with `invariant|cycle`; `Roberts|Vivaldi`; `EMERGENT-LIN|NL-DEPTH`.

- Found and used: E3–E6, E9–E12 above; Kari–Taati and Hedlund only through R1-INF and ENERGY-INV.
- `asymptotic randomi` hits, all for the linear native rule and all recording it as open: C-ENV
  (`cenv-screen-20261127/REPORT.md:247`, `:311`; `PRESERVATION.md:81`, `:110`; it needs the Pivato–Yassawi
  hypotheses), LAW-LIFT (`REPORT.md:214`, `:217`, `:313`), O-ACC2 (`EVIDENCE.md:147`), and BSM-1 `EVIDENCE.md` E9
  (C-ENV Theorem 1(c): `F` conserves entropy density, and Cesàro limits from low-entropy product laws have
  density at least `h(μ₀)`). They bear on F6 and confirm that convergence stays out of scope.
- `verification/audits/manuscript/intro-corpus-audit-20261026/tracks/SC34-cycle-ergodicity/` records cycle
  censuses of the rounded bijection (largest cycle at most 1.86 %), consistent with E4.
- `Roberts|Vivaldi` matched only false positives (Robertson; Doplicher–Roberts).
- Not found stated: non-uniqueness of invariant laws for every translation-commuting nonlinear rule (F3); any
  measure, cycle-structure or readout-law result for X-NL, S1, S2, S3 or S4; cycle statistics of
  time-reversible maps over finite rings.
- External, to be read first-hand before use, cited here only as leads [O]: Hedlund (1969) and Coven–Paul
  (1974), invariance of the uniform Bernoulli law under surjective CA; Kari–Taati (2015) and Taati (2018) on
  conservation laws and equilibrium in reversible CA; Pivato's survey of CA ergodic theory, for the status of
  asymptotic randomization by nonlinear CA; Roberts–Vivaldi (2005) on period statistics of reversible maps over
  finite fields. EMERGENT-LIN and NL-DEPTH are named only in the owner's staging record.

## 8. What this audit does not establish

No result above is strengthened. F1–F11 are scoping findings for the plan. Nothing here selects a law, adopts a
rule, or changes any status in `papers/`, `book/`, the kernel or a record.
