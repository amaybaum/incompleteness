# NL-DEPTH (#1010): interactions between recursive substratum levels. Plan, draft 2.1

## 0. Standing

- **What this is.** A bounded research plan, drafted for the designated writer. Model-written; not frozen. Draft 1 was
  reviewed independently (verdict REJECT, revise and resubmit; findings G1–G7 and the EMERGENT-LIN overlap note). Draft 2
  answers every finding; §14 maps each finding to its change. Under §A.41 a re-review may be confined to the diff from
  draft 1. The evidence base is `ND-AUDIT.md` (same directory), pinned to `main` at
  `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`.
- **Authorization.** `amaybaum`, #1010 comment 7310540086 (2026-12-01T12:01:57Z), quoted: "For NL-DEPTH, investigate
  whether interactions between recursive substratum levels can physically explain effective linearity, memory, coherence
  or information protection." Planning only, Claude the designated writer; "Obtain one independent review per plan before
  presenting them for execution approval"; "Allow independently justified provisional hypotheses under §A.29. Minimize
  verification and procedural complexity."; "OI–QM reconstruction remains the highest scientific priority."
- **Not authorized by this plan or its authorization.** Execution, freezing (§A.50 item 5), any computation, adopting or
  changing a premise (§A.50 item 6), manuscript, ledger, Lean or census edits, workflow dispatch, merge.
- **Goal link (§A.47).** Item served: #1010 (SUBSTATE-2), under #914 (OI ↔ QM gate, highest priority) and #1049. The unit
  decides, for a fixed list of rules and level structures, whether interaction between levels is the source of memory in
  the OI sense, of Level-two coherence or of protection of information, or only coexists with them, or is absent; for
  effective linearity it decides only whether level interaction is the source of a linearity that EMERGENT-LIN establishes.
  It names no expected outcome. It does not decide O-ACC, O-REC, F2 or any gauge question. Running it beside higher-tier
  #914 work rests on the owner's recorded parallel-start decision above.
- **Review plan (§A.41).** Writer: Claude (designated). Independent review of draft 1 done; review of draft 2's diff; then
  the owner's freeze and execution decision. One independent result review at the end. No further cycles unless a review
  returns REVISE.

## 1. Scope in one paragraph

The corpus has three positive cross-level models, all non-native (B1, B2, FIXED-SCALE-1), one native level-preserving
negative (NATIVE-PADIC-1), one native nonlinear rule that transfers deep digits to the coarse readout (R_q, W1), and the
criterion that level preservation, not linearity, decides deep-to-coarse transfer for digit levels (A5-FEAS F1). The same
linear rule preserves levels on ℤ_p and does not on ℝ/ℤ, because carries run from coarse to fine digits on ℤ_p and from fine
to coarse on ℝ/ℤ (SUBSTATE-1 README item 3). The corpus's protection notion is M-INACC-1's PROT-D and PROT-B (protection of
hidden functionals from determination and bias), with recorded negatives under nonlinear transport. NL-DEPTH asks, for the
owner's four targets, whether level interaction explains the target on a stated rule and level structure, under controls
that separate level interaction from microscopic linearity, from spatial hiding, from classical register memory and from
postselection. Linearity targets belong to EMERGENT-LIN; level-structure targets belong here (§9). Paper proofs come first;
the computations in §8 are listed for separate approval.

## 2. Definitions (fixed at freeze)

Throughout: sites Λ (a finite torus or ℤ^d); each site carries a previous and a current value (ledger item (xiii), the
second-order form x(t+1) = F(x(t)) − x(t−1)) in a site carrier X; φ is the one-step map on configurations; a prior μ is
pinned before any law is computed. Readouts are finite-valued, read on a finite site set R.

**D-LEV (level structure).** A family of surjective group homomorphisms π_m : X → X_m (m ≥ 0), with π_m = p_{n,m} ∘ π_n for
n ≥ m, applied site-wise; on L-amp π_m is a cell map, not a homomorphism. "Level m" means the information in π_m; "coarse"
means small m; "deep" means large m. Three instances are used and no other:
- **L-dig (profinite digits).** X = ℤ_p or its truncation ℤ/pⁿ; π_m = reduction mod p^m; the coarse level is the least
  significant digits.
- **L-amp (archimedean amplitude).** X = ℝ/ℤ, or its exact subgroup (2^{−n}ℤ)/ℤ ≅ ℤ/2ⁿ; π_m(x) = ⌊2^m x⌋ mod 2^m; the coarse
  level is the most significant digits. π_m is not continuous on ℝ/ℤ, and ℝ/ℤ is not a profinite limit with these levels,
  so the compactness lemma does not apply on L-amp.
- **L-prod (product coordinates).** X = ∏_k Y_k; π_m = projection onto the first m coordinates (B1, B2, FIXED-SCALE-1).

A level structure is part of the model, not of the rule: the same φ is studied on more than one structure where both are
defined (§4).

**D-LI (level interaction).** For a readout π_m on R and horizon t, two depth notions are fixed.
- *Worst-case backflow depth* d_R(m, t): the least n ≥ m such that π_m^R ∘ φ^t factors through the level-n initial
  configuration (on the graph cone of R; Main:370); ∞ if none. Used on L-dig and L-prod, where it is finite for each t
  when φ is continuous (compactness lemma, `ND-AUDIT.md` §1.1, [P]). On L-amp it saturates at t = 1 for every rule whose
  update adds site values: a carry chain from the lowest digit of the truncation reaches the top digit (for example
  x_{i−1} = 0.011…1 and x_{i+1} = 2^{−N} give a sum 0.100…0), so d_R(m, 1) = N on (2^{−N}ℤ)/ℤ and ∞ on ℝ/ℤ. This is
  recorded as known answer K-SAT (§6) and decides nothing.
- *Typical backflow depth* d^μ_R(m, t; δ), used on every structure: the least n ≥ m such that replacing the levels ≥ n of the
  initial state by an independent draw from μ's conditional law given the levels < n changes π_m^R ∘ φ^t with μ-probability
  at most δ, and does so for every n′ ≥ n as well (so that a downward scan from the finest level stops at the first
  failure). **δ = 1/16, fixed now.** It is defined for the reference prior of §3 on finite truncations and, by the same
  formula, on ℝ/ℤ with Haar measure. On the truncation (2^{−N}ℤ)/ℤ it is written d^μ_N; d^μ_N = N (no level below N
  meets the bound) is *saturated*. On L-dig for a level-preserving rule, d^μ_R(m, t; δ) = m for every t.
- *Level-preserving*: d_R(m, 1) = m for every m and R (L-dig, L-prod); on L-amp no adding rule is level-preserving (K-SAT),
  and the typical depth carries the content.
- *Level interaction* means backflow at some (m, t). Coarse-to-deep transfer (carries on ℤ_p) is recorded but is not level
  interaction in this plan, since every additive rule on ℤ_p has it.

Three grades, kept apart as A5-FEAS kept them (owner's distinctions recorded in `CHECKPOINT-S4-C1.md`):
- *transfer*: backflow exists;
- *access*: for a stated deep variable D (a function of levels ≥ n of the initial state), the total variation between the
  laws of the readout history given D = 0 and D = 1 exceeds 0.1 at some t ≤ T and exceeds the matched control's value
  (the A5-FEAS C2 criterion, reused unchanged);
- *record*: not a target here (§10); record formation is #914's.

**D-EL (effective linearity).** Adopted by reference, unconditionally: EMERGENT-LIN's definitions of exact emergence EE,
approximate emergence AE with the dynamical defect ratio η and trajectory error τ, and mean emergence ME (EMERGENT-LIN plan
§2.5–§2.6, as approved, with any correction approved there). NL-DEPTH defines no linearity notion of its own and computes no linearity measure. Linearity is
undefined on L-dig in both plans (A5-FEAS C3 Step 3).

**D-MEM (memory).** Main's notions, unchanged:
- the readback gap M_k = I(X_{<k}; X_{k+1} | X_k) of the visible process under μ (C4 at order k);
- no common exact visible return (NCR): no t > 0 with Γ_t = I;
- unbounded-depth access: for every n there are a deep variable D of levels ≥ n and a time t at which the access criterion
  holds for D; equivalently, in the typical measure, sup_t d^μ_R(m, t; δ) = ∞ with access attained.

*Depth-isolated readout.* To separate depth from space, on a finite torus the readout is the full level-m configuration
(both slices) of every site, so that the hidden sector seen by the observer is the deep levels only. On ℤ^d the same is
done on the graph cone of R over the horizon (Main:370). A two-cell readout used for D-COH is a function of this readout
and is named with it. Depth-attributable memory is ΔM_k = M_k(φ) − M_k(φ₀) on the depth-isolated readout, with φ₀ the
matched control (§7, E2).

**D-COH (coherence).** Main §3.2 Level two, unchanged: for a finite truncation with hidden factor H of size h and the hidden
input maximally mixed, the one-step visible channel Φ(ρ) = Tr_H[U(ρ ⊗ I/h)U†], U the permutation unitary of φ, is not
entanglement-breaking. For a two-cell readout the Choi state is 2 ⊗ 2, where the Peres–Horodecki criterion decides
separability exactly; for larger visible alphabets a positive partial transpose is necessary only, and a PPT result there is
INCONCLUSIVE unless a separable decomposition is exhibited. Statements are made per truncation; any statement about the
infinite carrier needs a paper proof (Main's measurable-carrier corollary is the model). Operational (Level three)
coherence and F2 are excluded. Coherence is a property of a realization, not a structural condition (Main:328).

**D-PROT (information protection).** Two senses, kept apart.
- **PROT-H (hidden information protected from the observer).** The corpus's notion, adopted from M-INACC-1
  (`verification/programmes/oi-qm/reconstruction/minacc-1-20261108/DESIGN.md` §4.1, from QA's Lemma Q(iii)): PROT-D, no
  readout history in any record branch of positive probability determines the hidden functional; PROT-B, no such history
  biases it. NL-DEPTH applies them to passive readouts only (no protocol class, no preparation, registration or refill),
  with the hidden functional a function of the levels ≥ n of the initial state:
  - **PROT-D-lev(n, T):** no readout history up to T determines it in any branch of positive probability;
  - **PROT-B-lev(n, T):** its conditional law given every readout history up to T equals its prior law.
  PROT-B-lev for every functional of levels ≥ n is the negation of access at every TV threshold; for a level-preserving rule
  it holds trivially, by inaccessibility. The non-trivial form is *selective* protection, as in Lemma Q(iii): an
  interacting rule under which a stated class of deep functionals is protected while other deep functionals are accessed.
- **PROT-C (coarse information protected from sub-resolution noise).** The protection horizon
  τ^μ_R(m, n; δ) = sup{T : replacing the levels ≥ n as in D-LI changes the readout history (π_m^R ∘ φ^t)_{t ≤ T} with
  μ-probability at most δ}. It is the typical-depth form of draft 1's horizon; the worst-case form is 0 on L-amp for every
  adding rule (K-SAT) and is not used there. By definition τ^μ is the first T at which d^μ exceeds n, up to the difference
  between one time and a history; "interaction ⟺ finite horizon" is an identity, not a result. The content of PROT-C is the
  growth law of d^μ with t.
- The quantum-code sense of protection is not used.

## 3. Hypotheses

- **No new hypothesis is proposed at plan time.**
- **Reference prior, stated and not adopted.** Product uniform measure on every finite truncation (Haar on compact
  carriers). Support levels (§A.29): mathematical, consistent and invariant under every bijection used; physical, it is the
  maximal-entropy selection of ledger item (iv) on finite representatives, and no more for continuum carriers, where
  H-HAAR-SHELL was rejected (#1014); empirical, none. Every result states that it holds under this prior; a result that
  needs a singular prior (a background pin such as R_q's c = q/2 or #914's H-RDY) is reported under CC-POST (§6). The
  typical depth d^μ and PROT-C depend on this prior by construction, and every statement of them carries it.
- **The L-amp carrier N2 (§4).** The physical property it describes is that a site value is a continuous quantity of which
  observation resolves finitely many leading digits, the SUBSTATE-1 continuum sub-state hypothesis already on record
  (#1007, #1014). Support levels: mathematical, consistent; physical, motivated by finite observational resolution, no
  mechanism; empirical, none. NL-DEPTH uses it as a test structure and does not propose it as a premise. Only integer
  stencils act on ℝ/ℤ; the normalized coefficient α = 1/d of SM §4.1 is not an endomorphism of ℝ/ℤ, so N2 uses α = 1. This
  scope limit is recorded as a finding to report (§5 Q1).
- **If execution finds that a positive outcome needs a new assumption,** the writer stops that branch, states the assumption
  as a physical property first, gives its three support levels, its dependents and its independent consequence, and puts
  it to the owner (§A.29 "Introduce, then challenge"; §A.50 item 6). Its ability to produce the target is not counted as
  physical support.

## 4. Candidate rules and test structures (fixed now)

Each motivation below was recorded before this unit and refers to none of the four targets.

| Id | Rule | Level structures | Source and motivation | Role |
|-|-|-|-|-|
| N1 | integer-coefficient two-slice wave rule, α = 1 (NATIVE-PADIC-1's reference rule), d = 3 | L-dig | the native linear rule (SM §4.1; Main §3.2) | native, level-preserving: matched control for the linear rule |
| N2 | the same rule, d = 3 | L-amp | same rule; L-amp is SUBSTATE-1's real-type carrier (§3) | native rule, interacting by carries; isolates the level structure as the only change from N1. Paper only (spectral form); no computation at d = 3 |
| N2-1D | the 1-D ring form u(t+1)(i) = u(t)(i−1) + u(t)(i+1) − u(t−1)(i) | L-dig and L-amp | SUBSTATE-1's free 1-D wave map | reduced-dimension analogue: results are MODEL-ONLY (§7). Its k = 0 mode is parabolic, unlike N2's |
| N3 | R_q, x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod 2ⁿ on representatives 0…2ⁿ−1, d = 3 | L-dig and L-amp readouts of the same truncation | SM:294–298; the numerical motivation of ledger item (v); transfer by W1 | native nonlinear, interacting |
| N4a | X-NL (A5-FEAS §4b) | L-dig | properties m1–m4, fixed there | non-affine, interacting, scrambling-dominated (C2) |
| N4b | S1, neighbour maximum (A5-SELECTION-RESULT) | L-dig | selection criteria D1–D7, fixed there | non-affine, interacting |
| P1 | e2, the pairwise neighbour-product sum in (xiii) form (A5-SELECTION-LIST S4) | L-dig | integer-coefficient polynomial | nonlinear and level-preserving: matched control that is nonlinear without interaction |
| Z0 | single-site (xiii) map x(t+1) = a·x(t) − x(t−1), a ∈ {0, 1, 2, 3} | L-dig and L-amp | the d = 0 reduction of the (xiii) form; a = 0, 1 finite order (4 and 6), a = 2 parabolic, a = 3 hyperbolic with λ = (3 + √5)/2 | isolating control: depth with no space; known-answer and rate control only, never a candidate |
| M-A, M-B1, M-B2, M-FS | models A, B1, B2 and FIXED-SCALE-1 with its matched iid shift | L-dig / L-prod | #1010, on `main` | non-native references: positive and negative known answers, classical countercontrol fixture |
| M-C | model C | link tower over L-dig | #1010, on `main` | gauge-action countercontrol fixture only |

**Excluded, with reason.**
- Hierarchical or block-level hidden factors (a level-n variable shared by a block of 2ⁿ sites; SUBSTATE-BRIDGE-1 N1, SLL):
  they conflict with ledger item (viii) and belong to NL-BELL (#1234) and #1271.
- Any rule built for this unit to produce a target (§A.29; owner, #1049 OQ-6: "selected according to independently
  motivated physical properties, rather than because it reproduces a desired equation").
- Anharmonic continuum couplings and other new interaction terms: each would be a new substratum posit and would need the
  Layer-0 test first.
- Families with one chosen coupling depth m per target (#1010 model B's warning): admitted only as the non-native B1 fixture.
- M-INACC-1's gated rule G_σ and its protocol classes: they are interventional and spatial; NL-DEPTH cites their result and
  does not re-run them.

**Native** means N1, N2, N3: rules the corpus already states for the substratum. N2-1D, X-NL and S1 are admissible test
members whose positives are MODEL-ONLY. Z0 and the M-fixtures are not candidates.

## 5. Questions

Each question admits a positive, a negative and an inconclusive outcome. Where the writer holds a prior expectation it is
disclosed and is not scored. Paper work answers each question first; §8 lists the computations that would decide what
paper work leaves open.

**Q0 (prerequisite, paper).** Write the compactness lemma and the finite-horizon depth bound with full hypotheses (the
`ANALYSIS.md` proof, checked; L-dig and L-prod only), and the elementary channel formula for D-COH:
Φ(|i⟩⟨i′|) = h⁻¹ Σ_η [H(i, η) = H(i′, η)] |V(i, η)⟩⟨V(i′, η)|, where φ(i, η) = (V(i, η), H(i, η)). Both are used, not
targets. Q0 also proves Lemma RED (§8), used only by Stage 2. Directional (§A.34): each is stated one way, and no
converse is used.

**Q1 (classification of interaction).** For each pair (rule, level structure) in §4: is it level-preserving (L-dig, L-prod)
in the worst-case sense; how does the typical depth d^μ_R(m, t; δ) grow with t (bounded, O(log t), O(t), with the rate
stated); and does the rule define a dynamics on the inverse limit (L-dig), on ℝ/ℤ (L-amp) or neither?
- *Positive:* a proved classification entry not on `main`, in particular a typical-depth growth law for N2, N2-1D or N3.
- *Negative:* a proved obstruction (for example, no limit dynamics).
- *Inconclusive:* an entry left open, stated as such.
- *Disclosed expectations (not scored).*
  - N1: level-preserving (on `main`).
  - N2 at d = 3: the k = 0 mode obeys x(t+1) = 6x(t) − x(t−1), with λ = 3 ± 2√2, and the modes near k = 0 have
    |L̂(k)| > 2, so the torus map has hyperbolic modes; typical depth is expected to grow linearly in t at about
    log₂(3 + 2√2) ≈ 2.54 bits per step, like Z0 with a = 3 (A5-PHYS §5.1 records the same instability). Settled on paper in
    Stage 1 from the spectral form; no computation at d = 3.
  - N2-1D: L̂(k) = 2 cos k ∈ [−2, 2], so no mode is hyperbolic; the non-recurring part is unipotent (SUBSTATE-1 item 2), and
    typical depth might grow like log₂ t. A conjecture, not a result.
  - Z0: a = 0, 1 bounded; a = 2 logarithmic; a = 3 linear at rate log₂ λ.
  - N3: no profinite limit (C3, on `main`); its typical depth on L-amp readouts is open.

**Q2 (effective linearity: attribution only).** EMERGENT-LIN owns every question whose target is linearity, including
mean-linearity under sub-resolution structure (its Q4, H-DITHER, ME). NL-DEPTH keeps one question:
- Q2a. Where EMERGENT-LIN establishes EE, AE or ME for a rule in §4 (in particular its W-2 result for R_q), is that
  linearity attributable to the rule's level interaction, or does it hold equally for the matched level-preserving control
  (P1, N1)? Answered from EMERGENT-LIN's records by reading, with no NL-DEPTH computation.
- *Attribution rule (fixed).* Linearity found on a carrier whose full update is linear (N2, N2-1D, or the real linear
  update) is inherited from microscopic linearity and is labelled COEXISTS, not EXPLAINS (E2 in §7). An EXPLAINS label for
  effective linearity requires a rule that is nonlinear on its full carrier and EMERGENT-LIN's result for it.
- *Disclosed expectation.* No attributable part (A5-FEAS C2 §3, qualification 2: "EL's source in R_q is its linear leading
  part").

**Q3 (memory).** On depth-isolated readouts:
- Q3a. Is ΔM_k > 0 for N2-1D and N3 (k ≤ 4), with N1 (or the L-dig form of N2-1D) and P1 as matched controls? (Disclosed:
  a level-preserving rule gives M_k = 0, its coarse factor being deterministic, as in NATIVE-PADIC-1.) For N2 at d = 3 the
  question is answered on paper only.
- Q3b. Does any native candidate have NCR together with unbounded-depth access, the property B2 and FIXED-SCALE-1 have
  non-natively? Candidates: N2 (infinite carrier, interacting). N3 has no infinite limit on L-dig (C3), and its L-amp limit
  RZ is non-compact, where the reference prior does not exist; this is recorded, not worked around.
- Q3c. Does any memory found survive CC-CLASS in its proof-only form (§6), or is it reproduced by a matched finite
  classical register?
- *Cross-link.* EMERGENT-LIN's stationarity lemma for R_q (pinned configurations in RZ are fixed points) is a candidate
  storage mechanism at small amplitude; NL-DEPTH cites it when it lands and does not compute it.
- *Disclosed expectation.* Q3a positive for N2-1D on L-amp (carries make the coarse step non-deterministic); every
  computed figure CLASSICAL (§6).

**Q4 (Level-two coherence).** For two-cell readouts of finite truncations (Z0, N2-1D, N3 at small sizes), is the one-step
channel non-entanglement-breaking? The readouts are fixed now: for Z0, the level-1 bit of the current slice, the hidden
sector being the previous slice and the deep levels; for N2-1D and N3, the level-1 bit of one site's current slice, the
hidden sector being everything else. The comparison that isolates depth is the same readout on the level-preserving control
(the L-dig form of N2-1D for N2-1D; P1 and N1 for N3), where only spatial and previous-slice hiding remain. Does the answer
differ between the interacting rule and its level-preserving control? Q0's formula gives the paper route: coherence between
i and i′ survives in proportion to the hidden inputs on which the two hidden outputs coincide.
- *Positive:* an interacting rule gives a non-EB channel where its matched control gives an EB one.
- *Negative:* no interacting rule does, or the dependence runs the other way (interaction makes the channel EB).
- *Inconclusive:* no difference decided within the sizes allowed.
- *Disclosed expectation.* None.

**Q5 (protection).**
- Q5a (PROT-C rate). For N1, N2, N2-1D, N3 and Z0: the growth of τ^μ_R(m, n; δ) with the depth gap n − m (the inverse of
  Q1's typical-depth law). Positive: a native interacting rule protects coarse information to depth n for a time that grows
  faster than linearly in n − m. Negative: only linearly, as the hyperbolic Z0 control. Inconclusive: open.
  *Disclosed expectation.* N1: τ^μ = ∞ (on `main`). N2 at d = 3: linear in n − m (hyperbolic, Q1). N2-1D: possibly
  exponential in n − m if its logarithmic conjecture holds; this is the only candidate on the list for coexistence of
  interaction and protection, it is a reduced-dimension analogue (MODEL-ONLY), and §A.31's favourable-branch scrutiny applies
  to it.
- Q5b (PROT-H, selective protection). For N2, N2-1D and N3: is there a non-trivial class of functionals of the levels ≥ n
  that satisfies PROT-D-lev and PROT-B-lev at every T while some other functional of the levels ≥ n is accessed? The model
  is Lemma Q(iii): a conserved form that splits functionals into protected and determinable ones. Candidate forms are the
  conserved quadratic forms of the linear rule (SM:296 Remark: E, Q_B, P_C). They are conserved over ℤ/q, hence on the finite
  L-amp truncation (2^{−N}ℤ)/ℤ ≅ ℤ/2^N, and are not well defined on ℝ/ℤ (x² is not invariant under x ↦ x + 1); Q5b's
  statements are made on finite truncations only. Positive: a proved selective
  class. Negative: every deep functional of positive variance is accessed at some T, or none is (no selectivity). Recorded
  negatives bearing on the nonlinear half: M-INACC-1 found, for the gated rule G_σ under nonlinear transport, an exposure in
  every class ("No class is without an exposure"; "Composites cannot restore protection"), a result with model review only
  that NL-DEPTH cites and does not extend. *Disclosed expectation.* None.

## 6. Controls and countercontrols

**Known-answer controls.** Each must return its stated answer before any label in its part is assigned. A failure voids that
part (VOID), keeps the failed control and its output, and is put to the owner; the plan is not repaired in place.

| Id | Control | Known answer | Source |
|-|-|-|-|
| K-LP | worst-case level preservation of N1, P1, the affine rule on L-dig; non-preservation of N3, X-NL, S1 | as stated | A5-FEAS C1 [EC], on `main` |
| K-SAT | worst-case depth on L-amp for N2-1D and Z0 (a ≠ 0) at t = 1 | d_R(m, 1) = N on (2^{−N}ℤ)/ℤ (carry chain) | elementary; review G1 |
| K-ND | N1 (and the L-dig form of N2-1D), depth-isolated low-digit readout | M_k = 0 for every k; exact common return; d^μ = m for every t | NATIVE-PADIC-1 |
| K-B1 | model B1 at depth m | M = 1 bit; access at depth m only | #1010 model B1 |
| K-FS | FIXED-SCALE-1 against its matched iid shift | three-record TV 1/2; equal rooted two-time maps | FIXED-SCALE-1 |
| K-COH+ | Main Corollary 1 instance with w < κ | not entanglement-breaking | Main §3.2 |
| K-COH− | the swap φ(v, h) = (h, v) | entanglement-breaking | Main:328, :360 |
| K-GRID | exactness of the L-amp truncation: (2^{−n}ℤ/ℤ)^Λ is invariant under integer-coefficient maps, and the uniform measure on it is invariant under each bijection used | holds | elementary (§A.21) |
| K-SYM | negation ν(x) = −x commutes with N1, N2, N2-1D and Z0, so the joint law of the configuration under the reference prior is ν-invariant. On L-dig the readout transforms as c ↦ −c mod p^m exactly. On L-amp, ⌊2^m(−x)⌋ = −⌊2^m x⌋ − 1 + [2^m x ∈ ℤ] mod 2^m, so the readout law is symmetric under c ↦ −c − 1 mod 2^m up to the boundary event {2^m x ∈ ℤ}, of Haar measure 0 on ℝ/ℤ and probability 2^{m−n} per site on the grid; the control compares the two laws with this correction computed exactly | holds | elementary (§A.21 sign control) |

**Non-vacuity (lessons of A5-FEAS RF and SUBSTATE-1 H-ACC).** Before freeze, every criterion in §7 is given one example on
which it passes and one on which it fails, both distinct objects, from records on `main` or from elementary facts:

| Criterion | Passes on | Fails on |
|-|-|-|
| worst-case backflow (L-dig) | N3 (W1) | N1 |
| typical depth grows with t | Z0, a = 3 (hyperbolic) | N1 (d^μ = m) |
| access (TV) | N3, 371/2048 | X-NL, ≤ 1/16 |
| ΔM_k > 0 | B1 against model A | P1 against N1 (both level-preserving: ΔM_k = 0 − 0) |
| NCR | B2, FIXED-SCALE-1 | model A, N1 low-m factor |
| non-EB (D-COH) | K-COH+ | K-COH− |
| finite PROT-C horizon | Z0, a = 3 | N1 |
| PROT-B-lev | N1 (deep functionals inaccessible) | N3 (access 371/2048) |
| PROT-D-lev | N1 | model B1 (b_m determined from two readouts) |

A criterion with no failing example is removed or reformulated before freeze. No persistence clause based on a quantity
that is monotone in t by construction is used to test persistence (A5-FEAS RF); PROT-C's history-based horizon is a
threshold crossing, not a persistence test.

**Countercontrols (#1010's three, defined now).**
- **CC-CLASS (classical).** On any finite truncation, a bounded classical reversible register reproduces every figure the
  level model produces (Main's reverse finite realization, §1.3 (3)). **Every CC-CLASS label obtained from a computation is
  therefore CLASSICAL by construction, and is not a finding.** The only other label, DEPTH-RESOURCE, comes from a proof: that
  no local classical register model with a per-site register of size bounded uniformly in the horizon reproduces the figure
  at every horizon (the candidate case is unbounded-depth access with NCR). FIXED-SCALE-1's matched iid shift is the
  calibration fixture (K-FS). A CLASSICAL label bars any claim of nonclassical content for that figure.
- **CC-POST (postselection).** Every law is computed under the pinned prior with no conditioning on future readouts and no
  discarded runs. A figure that needs conditioning on an event (an amplitude window, a background pin, a readiness pattern)
  is reported with the event, its prior probability and the unconditioned value. A figure present only under conditioning
  is labelled POSTSELECTED and earns no EXPLAINS. Any EMERGENT-LIN linearity result used in Q2a that lives at R_q's
  background c = q/2 with small deviations is a singular-prior result (compare #914 S-COPY's scope) and CC-POST applies to it.
- **CC-GAUGE (gauge action).** No NL-DEPTH outcome is stated as gauge, Yang–Mills or action content. Any statement that
  touches link variables uses fixture M-C and must distinguish S_W, S_W² and the action-free Haar-preserving translation;
  if it does not, it is labelled ACTION-UNSELECTED (#1003, #1010 model C). The writer expects not to invoke it; it guards
  against a reading of level towers as gauge structure.

## 7. Decision rules (fixed at freeze)

**Per pair (candidate, target),** with target ∈ {EL, MEM, COH, PROT}:
- **E1 presence:** the target holds under the pinned prior and readout, by proof or exact computation (for EL, by
  EMERGENT-LIN's record).
- **E2 attribution:** it fails, or holds strictly more weakly by the stated measure, on the matched control that differs
  only by removing level interaction (the L-dig form for N2 and N2-1D; P1 and N1 for N3; model A for B1; the L-dig form for
  Z0), and it is not inherited from microscopic linearity (EL) or from spatial hiding (MEM; depth-isolated readouts only).
- **E3 sourcing:** the rule is one of §4's rules with its recorded motivation, and no coupling depth, threshold,
  coefficient or window was chosen after any outcome was seen.
- **E4 countercontrols:** CC-POST not POSTSELECTED; CC-GAUGE not invoked or passed; CC-CLASS reported (CLASSICAL or
  DEPTH-RESOURCE), and its label carried into the statement.

Labels, first matching row:

| Label | Condition |
|-|-|
| VOID | a known-answer control of the part failed |
| UNSOURCED | E1 and E2 hold but E3 fails (#1010 stop: chosen scale-to-scale coupling or gate) |
| POSTSELECTED | E1 holds only under conditioning (CC-POST) |
| EXPLAINS | E1–E4 hold |
| COEXISTS | E1 holds and E2 fails |
| ABSENT | E1 fails, by proof or exact computation, within the stated sizes |
| INCONCLUSIVE | otherwise |

EXPLAINS on N2-1D, X-NL, S1 or a fixture is reported as MODEL-ONLY. Every EXPLAINS carries its CC-CLASS label; "EXPLAINS,
CLASSICAL" is a classical explanation, stated as such.

**Per target:** POSITIVE-NATIVE if some native candidate (N1, N2, N3) has EXPLAINS; NEGATIVE-SCOPED if every native
candidate is ABSENT or COEXISTS with its evidence complete; INCONCLUSIVE otherwise. NEGATIVE-SCOPED concerns the listed rules
and level structures only; it is not a no-go for nonlinear or recursive dynamics (§A.29; "Bridge and no-go scope").

**Unit verdict:** the four target labels, reported side by side. No aggregate across targets.

**Productivity (§A.31), fixed now.** A result is a gem only if it is strictly stronger than a restatement of D-LI or D-PROT
(the identity "interaction ⟺ finite PROT-C horizon", K-SAT and "level-preserving ⟹ PROT-B-lev" do not count) and either
constrains a candidate or exposes a hidden assumption; candidates are a proved typical-depth growth law, a proved selective
protection class or its refutation, a proved coherence difference, or an attribution that reverses an existing reading.
Otherwise the result is recorded as a non-gem. Every result favourable to the framework gets a named adversarial check
before it is accepted: for N2-1D's protection rate, a direct search for a fast-growth counterexample among the ring sizes
of §8; for a selective protection class, an explicit attempt to determine a protected functional from two-time readouts.

**Verdict text** is generated from the labels and the measurements, over green controls only.

## 8. Order of work and computations

**Stage 1, paper (within the planning authorization's paper scope once execution is approved).**
1. Q0 written out.
2. Q1 for every pair; N2 at d = 3 settled from its spectral form (hyperbolic modes, typical-depth rate); the N2-1D
   conjecture attempted (unipotent part).
3. Q2a by reading EMERGENT-LIN's records once they exist.
4. Q4 by Q0's formula, on paper, for Z0 and for the depth-isolated partition of N2-1D in general form.
5. Q5a as a corollary of Q1; Q5b on paper from the conserved forms of the linear rule.
6. Checkpoint: labels that paper work settles, with the open entries listed. If paper work settles every entry, no
   computation is requested.

**Stage 2, computation (each item needs the owner's separate approval; none is run before).** Exact integer arithmetic;
Python standard library and numpy integer arrays; one script and one JSON output per item; a stated replay command (§A.42);
no new verification tooling, no CI dispatch, no Lean. Controls run first in each script.

*Typical depth in Stage 2.* Paper work (Stage 1) is the primary route to d^μ for the linear rules. A direct enumeration costs
|X| × |deep part| pairs (for N2-1D at L = 3, N = 4 and n = 1, 2⁴²), so d^μ is computed only for Z0 and only through the
following reduction, proved on paper in Stage 1 before any use (Lemma RED). For linear φ on the truncation, write the state
as x = c + r with c in the coarse subgroup C_n = (2^{−n}ℤ/ℤ)^S and r the deep part (representatives in [0, 2^{−n}) per
coordinate); under the reference prior c and r are independent and uniform. φ^t maps C_n onto itself, so φ^t c is uniform on
C_n and independent of (r, r′). Given (r, r′), the coordinates of φ^t c are independent, and whether coordinate j's level-m
cell changes when φ^t r is replaced by φ^t r′ is an interval count over 2^{n−m} values of c_j, computed in closed form. The
resampling probability is the average over (r, r′) of 1 − Π_j (1 − p_j(r, r′)), at cost |deep part|² × |S| instead of
|X| × |deep part|. A known-answer control, K-RED, checks the reduction against brute-force enumeration on Z0 for N ≤ 6 and
every n before any reduced value is used.

*Saturation rule and resolvable window.* For each truncation N, the downward scan over n = N − 1, N − 2, …, N − g
(g ≤ 5 for Z0) reports one of three results: *exact* d^μ_N, if the bound fails at some scanned n; *saturated*, if it fails
at n = N − 1 (d^μ_N = N); *unresolved*, "d^μ_N ≤ N − g", if it holds through the scan. Only exact values that agree for two
consecutive scanned truncations N are growth data; saturated and unresolved values are never reported as growth. Each
size resolves the times t at which an exact, stable value occurs: with N ≤ 16 and m ≤ 2, only d^μ ≤ 15 can be exact. The
writer's estimate, not scored, is t ≤ 5 for Z0 with a = 3 and the whole horizon t ≤ 12 for a ≤ 2; the computation reports the
window it actually resolves.

| Item | Decides | Size bound |
|-|-|-|
| C-Z0 | Q1, Q3a, Q5a for Z0: worst-case d on L-dig, M_k (k ≤ 4) and Γ_t returns on ℤ/2^N under L-dig and L-amp readouts, m ∈ {1, 2}; d^μ_N(m, t; 1/16) on L-amp through Lemma RED with K-RED | worst-case, M_k, returns: a ∈ {0,1,2,3}, N ≤ 10, t ≤ 12, ≤ 2²⁰ states per (a, N), about 10⁸ integer operations. d^μ: N ∈ {8, 10, 12, 14, 16}, scan depth g ≤ 5, so at most about 1.1·2²⁰ deep pairs × 2 coordinates per (a, t, m, N), and about 5·10⁸ vectorized integer operations in all. K-RED: N ≤ 6, negligible |
| C-N2-1D | Q3a for N2-1D on the ring (M_k on the depth-isolated readout, with its L-dig form as control), worst-case d on L-dig and Γ_t returns. d^μ is not computed here: Lemma RED's cost, the squared size of the deep part, is 2^{12(N−n)} at L = 3, allows a scan depth of 2 bits at most, which cannot resolve d^μ; Q1 growth and Q5a for N2-1D are Stage 1 (paper) only | L = 3 with N ≤ 4 (≤ 2²⁴ states), L = 4 with N ≤ 2 (2¹⁶), t ≤ 8; about 2·10⁸ operations |
| C-COH | Q4 on two-cell readouts: exact rational 4×4 Choi matrices, Peres–Horodecki | the C-Z0 models with n ≤ 6 and C-N2-1D with L = 3, n ≤ 3; negligible |
| C-N3 | Q3a only: ΔM_k for N3 against P1 and N1 on the depth-isolated readout. d^μ is not computed: the ball family is not the reference product prior under which §2 defines it, and N3 is nonlinear, so Lemma RED does not apply. Every figure is stated as conditional on the ball family (CC-POST) | q = 4, d = 3, A5-FEAS's ball family (4⁷ initial ball states), torus L = 9, t ≤ 4; at most A5-FEAS C1's own load. No linearity quantity is computed |

Estimated total: about one hour on one core. If any item exceeds twice its stated bound, it stops and the partial state is
reported (§A.40). Finite results are stated for their sizes only; a universal statement needs a proof.

**Stage 3.** Labels and verdict text generated from Stage 1–2 records. **Stage 4.** One independent result review; then the
owner.

**Stops.**
- A known-answer control fails: that part is VOID; continue the other parts only if they are independent of it.
- A positive outcome needs a coupling depth, threshold or prior chosen after an outcome: UNSOURCED; stop that branch.
- A positive outcome needs a new assumption: stop that branch and put it to the owner (§3).
- Any step outside §4's rule list, §2's definitions or §8's sizes: stop and ask.
- A provenance anomaly in the work area: §A.26.

## 9. Coordination

| Thread | Shared ground | Rule |
|-|-|-|
| EMERGENT-LIN (#1049), planned in parallel | linearity; R_q; sub-resolution residues | The boundary is by target, not by level notion: **EMERGENT-LIN owns every linearity target** (EE, AE, ME; mean-linearity under sub-resolution structure, H-DITHER, its Q4 and its computation C3, and C1's regime map); **NL-DEPTH owns backflow, memory, coherence and protection on L-dig, L-amp and L-prod**. NL-DEPTH's D-EL adopts EMERGENT-LIN §2.5–§2.6 by reference; its EL target keeps only Q2a (attribution), answered from EMERGENT-LIN's records. No computation appears in both plans. EMERGENT-LIN's stationarity lemma for R_q is cited by NL-DEPTH Q3 and Q5 when it lands, not recomputed. Draft-1 Q2b and its part of C-N3 have moved to EMERGENT-LIN Q4. |
| #914 (OI ↔ QM gate; O-ACC/O-REC and the record-failure diagnostic) | memory, persistence, coherence | Record formation, retention and F2/operational coherence are #914's. NL-DEPTH uses C4's M_k, the access criterion and Level-two coherence only, and computes no record (R1, R2, DS, WRITE-HOLD). S-COPY (model review only) is cited as bearing on exact records for copy-form rules under Haar-class priors, which NL-DEPTH does not test. Any NL-DEPTH finding that bears on the diagnostic (for example a protection rate) is passed to #914 as an input, not as O-REC evidence. |
| #1169 records (M-INACC-1, QA) | protection notion | PROT-D and PROT-B are adopted from M-INACC-1 for passive readouts; M-INACC-1's interventional classes and G_σ are not re-run; its negatives are cited with their model-review status. |
| #1694 (OI-GAUGE-UNIFICATION) | relabelling of hidden levels; Theorem 24 freedoms; model C | NL-DEPTH makes no gauge or equivalence-structure claim; CC-GAUGE guards this. Any observation that level relabellings act as hidden-sector freedoms is passed to #1694. |
| #1032 (O-RET) | retention | NL-DEPTH's protection rates are classical-model statements, offered to #1032 as inputs only. |
| #1007 / #1014 (SUBSTATE-1) | the L-amp carrier, Haar prior, k-bit leakage | NL-DEPTH adopts none of H-DEC, H-HAAR-SHELL or H-ACC; it claims no finite boundary entropy. |
| #1234 (NL-BELL), #1271 | hierarchical hidden factors, SLL | excluded here (§4). |
| #1010 own obligations | Lean bridges, durable re-review of SUBSTATE-2 | not in NL-DEPTH's scope; NL-DEPTH does not promote any SUBSTATE-2 result. |

## 10. Non-goals

- Any linearity measure or linearity result (EMERGENT-LIN's).
- Quantum emergence, coherent instruments, F2, Bell or operational contextuality from level structure.
- Gauge groups, Yang–Mills or Wilson actions from level towers; continuous gauge groups from profinite towers.
- Physical fractal space, log-periodic signatures, discrete-scale invariance predictions.
- Finite boundary entropy, area laws, GR or energy-shell questions (NL-ENERGY, GRAV-PHYS).
- Record formation and physical retention (#914, #1032); interventional protection (M-INACC-1's protocol classes).
- A 2-adic notion of effective linearity.
- Selecting the substratum's level structure, alphabet or carrier, or proposing any rule as the substratum's.
- Lean formalization, new verification tooling, manuscript or ledger edits.
- Promotion of any SUBSTATE-2, A5-FEAS or M-INACC-1 result.

## 11. Invariant-to-checkpoint table (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
|-|-|
| definitions and rule list unchanged after freeze | diff of this file against the frozen blob at each stage commit |
| controls before labels | each script's output lists control results first; Stage 3 reads them |
| one pinned prior per law, δ = 1/16 | each JSON output records the prior, its parameters and δ |
| no computation beyond §8 sizes | each script asserts its size bounds and records them |
| no linearity quantity computed | each script's output lists the quantities computed; Stage 3 checks none is a linearity measure |
| no conditioning without report | each figure's JSON entry carries its conditioning event and probability, or "none" |
| verdict generated from labels | Stage 3 verdict text quotes the label table it was generated from |

## 12. Records and landing

- Proposed branch `research/nl-depth-1010-20261201`, guiding draft PR opened after the first scoped commit, linked to #1010
  (§A.43). Directory `verification/programmes/substratum/recursive-substates/nl-depth-1010-20261201/` (§A.36).
- Landing, if any, is a separate owner decision under §A.46 item 8.
- Off-`main` references are traced before freeze and before landing (§A.42 item 8); at drafting, none supports a claim.

## 13. Owner questions

- **OQ-1.** Approve §2's definitions, in particular the typical depth d^μ with δ = 1/16 on L-amp, the two protection senses
  (PROT-H adopted from M-INACC-1 for passive readouts; PROT-C as a typical-depth horizon) and the restriction of coherence to
  Main's Level two.
- **OQ-2.** Approve N2 (the native rule on the L-amp carrier, paper only at d = 3) and N2-1D (the 1-D analogue, MODEL-ONLY)
  as test structures without adopting the continuum carrier.
- **OQ-3.** Approve the §8 computations, or only Stage 1; Stage 2 items may be approved one at a time.
- **OQ-4.** Confirm the boundary with EMERGENT-LIN: linearity targets there, level-structure targets here, and NL-DEPTH's
  D-EL adopted from EMERGENT-LIN §2.5–§2.6 by reference.

## 14. Review disposition (draft 1 → draft 2)

| Finding | Disposition | Where |
|-|-|-|
| G1 worst-case depth saturates at t = 1 on L-amp | Accepted. Worst-case depth kept for L-dig and L-prod; typical depth d^μ(m, t; δ), δ = 1/16, defined under the pinned prior and used for growth and PROT-C on every structure; saturation recorded as known answer K-SAT; Q1, Q3b, Q5a and the non-vacuity table restated in d^μ; compactness lemma confined to L-dig/L-prod | §2 D-LI, D-MEM, D-PROT; §5 Q1, Q3b, Q5a; §6 K-SAT and table; §8 |
| G2 N2 at d = 3 is hyperbolic | Accepted. Expectation corrected (λ = 3 ± 2√2, linear growth at ≈ 2.54 bits per step); N2 at d = 3 is paper-only, settled from its spectral form; the 1-D ring split out as N2-1D (parabolic, MODEL-ONLY) and named as the only candidate for coexistence of interaction and protection; α = 1/d not acting on ℝ/ℤ recorded as a scope limit | §3; §4; §5 Q1, Q5a; §8 |
| G3 protection is defined on `main` (M-INACC-1 PROT-D, PROT-B) | Accepted. PROT-D and PROT-B adopted for passive readouts as PROT-D-lev and PROT-B-lev (sense PROT-H), with selective protection after Lemma Q(iii) as Q5b; M-INACC-1's negatives cited with their status; draft 1's horizon kept as PROT-C. Audit §1.5, §3, §4 corrected | §2 D-PROT; §5 Q5b; §6 table; §9; audit |
| G4 duplication with EMERGENT-LIN | Accepted, with the overlap note's boundary. Q2b moved to EMERGENT-LIN Q4; D-EL adopts EMERGENT-LIN §2.5–§2.6 by reference, unconditionally; EL-MEAN removed; C-N3 re-scoped to memory and typical depth, no linearity quantity | §2 D-EL; §5 Q2; §8 C-N3; §9; §10; §11 |
| G5 non-vacuity: ΔM fail example; CC-CLASS by construction | Accepted. Fail example P1 against N1; CC-CLASS states that every computed label is CLASSICAL by construction and DEPTH-RESOURCE comes from proof only | §6 |
| G6 K-SYM readout transform on L-amp | Accepted. Readout transform c ↦ −c − 1 with the boundary event stated and corrected exactly | §6 K-SYM |
| G7 records | Accepted. `substate1-1014-20261130` path given in full; `c811e876` and #1011 comment 6543745746 added to the off-`main` table | audit §1.4, §5 |
| Overlap note: EMERGENT-LIN's stationarity lemma | Cited as a cross-link for Q3 and Q5, not computed | §5 Q3; §9 |
| Re-review S1: Stage 2 cannot measure d^μ as sized | Accepted. Saturation rule (exact / saturated / unresolved; growth data only from exact values stable across two truncations) and resolvable windows stated; d^μ computed only for Z0, through the paper reduction Lemma RED for linear rules (pair sum factorized over coordinates) with brute-force control K-RED, and its size recomputed; d^μ dropped from C-N2-1D (paper only) and from C-N3 (wrong prior, nonlinear). D-LI's d^μ gains the monotone clause the downward scan needs | §2 D-LI; §8 |
| Re-review S2: EMERGENT-LIN C2 cited | Accepted. The row now cites its C3 and C1's regime map | §9 |
| Re-review S3: Q5b's quadratic forms on ℝ/ℤ | Accepted. Q5b's forms are stated on finite truncations only | §5 Q5b |
| Re-review S4: "as frozen there" | Accepted. "As approved, with any correction approved there" | §2 D-EL |
