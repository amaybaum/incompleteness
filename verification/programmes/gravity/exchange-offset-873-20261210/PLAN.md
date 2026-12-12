# Uniform native offsets and the readable characteristic exchange on the F3 reference ring (#873)

**Status.** Revision 1, answering the independent plan review (ACCEPT WITH REQUIRED CHANGES,
`gravity-REVIEW.md`). The prior text is `gravity.v0.md`. Paper-only. Execution needs a separate
owner decision (#873 c.7576725623: "The adjacent-record successor needs its own execution
decision"). No premise is adopted, and no manuscript changes. G3-B stays open, G3-C stays gated, and
**physical measurement sourcing remains NOT PASSED.**

**Goal link (§A.47).** #873, G3-A (physical energy, selection obligation SEL), with a G3-C-facing
control. On the one reference ring where signed characteristic transport is established, the work
decides three things: whether the offset-blind conserved single-mover densities register the
prepared exchange; whether they see a localized offset; and whether an embedded observer's declared
record can separate the exchange from a uniform native offset. It decides no G3 label, no SEL
discharge and nothing about Λ.

**Accountable Issue.** #873. Physical-stop items stay with #914.

**Bases.** `main` at `38e8460358ac91c4408cd7b5dde82321aad001bb` (line numbers at this base). The
latest result is on `preserve/gravity-flavour-neutrino-873-1293-20261210` at
`5cbbb949fb097e7f8af046340f1733cbf1b7b9e0`, which is not on `main`. §4 restates the content this
plan uses, so the plan is self-contained, and the branch is cited as provenance. If the branch lands
on `main` before execution, the executor re-pins to it.

## Revision 1

- **B1.** The rule is restated on subspaces Sil, Vnull and Dec of the blind space 𝒲 (§6).
  UNDECIDED is relative to the label being checked. R-COUPLED comes before it. Rule 7 requires
  collision pairs. The O-V blocks, offsets, cuts and update step are frozen (§4, §5), and C6 tests
  every block.
- **B2.** Blindness is defined on representatives: a class is blind if it has a blind
  representative, and K-TRIV is applied to that representative. A flux anchor convention is fixed
  for w-value windows (§2).
- **B3.** S3 and S4 become replays of results already on `main` (A5-LINEAR-AFFINE §3.3.1 and §5
  item 2; A2-ii-iii-RESULT §1.4; CRITERIA-REV1 item (b)). The open content and most of the budget
  move to S5–S7. The 𝒜_C annotation now points the right way (§6, readout statement).
- **B4.** The coupling claim is restated as the shift-invariance test, with linearity stated as a
  conditional model assumption. Offset entry through the linear record map is handled in S7 (§2).
- **N1.** GR line numbers are corrected (§6.2 starts at :342, the distinction is at :356, "Common
  offsets" is at :582), and the Wolpert attribution to GR is dropped.
- **N2.** #1783 c.7443138984 item 4 is added. O-U is not read as vacuum or as slowly varying.
- **N3.** C4 now covers O-K.
- **N4.** Planted positive and negative controls (P1–P3) replace C3 as the countercontrol.
- **N5.** The lift is written ⟨·⟩. The mover width is converted to ENERGY-INV's site width.
- **N6.** O-V is defined in (p,c), and its edges in (r,ℓ) are derived in S2.

***

## 2. Question

The ring has 32 sites over 𝔽₃ with the rule `p' = c`, `c'_j = c_{j−1} + c_{j+1} − p_j`. Its
characteristic fields are `r_j = c_j − p_{j+1}` and `ℓ_j = c_j − p_{j−1}`, which translate exactly:
`r'_j = r_{j−1}` and `ℓ'_j = ℓ_{j+1}`.

**Windows and widths.** A mover window of width w (w ∈ {1, 2}) is w consecutive values of one mover
m ∈ {r, ℓ}. One mover value reads two adjacent sites of (p, c), so mover width w equals ENERGY-INV's
site width w + 1. The stop "width > 2" in §8 refers to mover width.

**Densities.** 𝒮_w is the space of real densities G(m_j, …, m_{j+w−1}).

**Flux convention (fixed).**
- An r-window is assigned to its last site, j + w − 1. Its rightward flux across cut k | k+1 is
  G_r(r_{k−w+1}, …, r_k).
- An ℓ-window is assigned to its first site, j. Its leftward flux across k | k+1 is
  G_ℓ(ℓ_{k+1}, …, ℓ_{k+w}).
- The signed rightward flux is F_k = G_r(·) − G_ℓ(·). At w = 1 with G = n this is the latest
  result's F_k = n(r_k) − n(ℓ_{k+1}).

**Offsets and relative flux.** A uniform native offset B is superposed on a prepared state s by
field addition. The relative flux is `Φ_k[s; B] := F_k[s + B] − F_k[B]`.

**Blindness (defined on representatives).** A density G is blind to an offset class if
`Φ_k[s; B] = Φ_k[s; 0]` for every s, every k and every B in the class. A class modulo constants and
coboundaries counts as blind if it has a blind representative. The blind space 𝒲 is the span of the
blind O-U representatives of nontrivial classes in 𝒮₁ ⊕ 𝒮₂.

> **Q.** (i) Which elements of 𝒲 register the prepared exchange at the fixed cuts? (ii) Which see a
> localized offset? (iii) Which are a fixed function of the observer's declared record plus stated
> extra ideal cut-0 pairs, when the uniform offset is unknown? (iv) Is the same true for the
> relative exchange of the transported count `H = Σ n(r_j) + n(ℓ_j)`?

**What is already known (replayed, not open).**
- At w = 1 the blind functions are constants (A3-T torsion form).
- At w = 2 the blind functions are exactly f(m_{j+1} − m_j), the 𝒜_C-diagonal class of
  A5-LINEAR-AFFINE §3.3.1 and §5 item 2. This class contains the domain-wall counter, which is
  recorded as having no energetic content in A2-ii-iii-RESULT §1.4 and CRITERIA-REV1 item (b).
- So dim 𝒲 = 4, two per mover.
- H is O-U-coupled, with witness x = −u: `n(0) − n(u) = −1`, while `n(−u) − n(0) = 1`. H is blind
  to O-K and to O-λ.

**Coupling statement.**
- Linearity of the ring rule is a conditional model assumption (#873 c.7441359325). Under it the
  excitation dynamics superpose, `(s+B)' − B' = s'`, so any offset dependence of a relative flux
  comes from the readout map.
- That dependence occurs exactly when the readout is not translation-covariant along the offset:
  `G(x+B) − G(B) ≠ G(x) − G(0)`. Nonlinearity of G is necessary but not sufficient, since every
  element of 𝒲 is nonlinear.
- In S7 the offset also enters through the linear record map, because every declared pair, the
  observer's own holder pairs included, shifts by B.
- Transport is therefore a property of the dynamics: every local G translates with flux G. Offset
  sensitivity is a property of the readout.

**Why this is the highest-yield next question.** The latest result left open the native separation
of the exchange from a uniform background and what the observer's record can determine about that
background. This plan decides both on paper. Neither needs a new premise, and neither waits on the
native-loading stop. The ring gives a concrete case of the distinction between representational and
physical offsets (GR:356, :582; GRAV-SRC): O-λ changes no configuration, while O-U and O-K are native
trajectory changes with zero net flux.

## 3. Prior results and what is ruled out

- **Signed transport, collision and adjacent decoder:** `GRAVITY-EXCHANGE-NEXT-RESULT.md` and its
  review in `verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/`
  on the branch at `5cbbb949`. Reused only as replay C1.
- **Ring layout and declared record:** `…/observer-sourcing-results-914-20261209/COMMON-F3-INTERFACE-NEXT-RESULT.md`
  (`main`).
- **First physical stop:** `…/NATIVE-COMMON-LOADING-NEXT-RESULT.md` (`main`). Not reopened.
- **d = 1 control class:** EXISTS; T4b NOT-MET; T4d MET at q = 5, 7 and NOT-EVALUATED at q = 2;
  headline EXISTS-MATHEMATICAL-ONLY. For d ≥ 2, NONE-IN-CLASS.
  `verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md` §2–§3. Nothing found
  here transfers to d ≥ 2.
- **Blind class and torsion:**
  - `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` §3.3.1, §5
    item 2 and §6 Q1. Owner decision #1049 c.6624263637: 𝒜_abs is the baseline and 𝒜_C is
    conditional.
  - `verification/programmes/gravity/g3-abc-873-20261205/A2v-A3-RESULT.md` (A3-T, V2),
    `A2-ii-iii-RESULT.md` §1.4 and `CRITERIA-REV1.md` (SEL; item (b)).
- **A2(ii):** not decided here. Owner decisions: #873 c.7441887622, and the later selection
  "C-every, with a fixed microscopic rule" at #1783 c.7443138984 item 4. O-U coincides with the
  C-some reading's Σ (uniform cycles). This plan gives O-U no vacuum or slowly-varying
  interpretation.
- **Continuum offsets:** `verification/programmes/gravity/grav-src-873-20261205/RESULT.md`
  (per-region exclusion CIRCULAR, λN ZERO-CHOICE, CC-FILTER OVER-DECOUPLES), `G3-COUPLING-FEASIBILITY.md`,
  and `papers/GR.md` §6.2 (:342, :356) and §8.3 (:582). Not reopened.
- **Ruled out by scope:**
  - collision-routing and scale-dependent studies;
  - the C-EMG screen (frozen at `7a67098b`);
  - Q2R;
  - affine rule offsets b ≠ 0 (named, not tested).

## 4. Inputs and premises

| Input | Status | Source |
| --- | --- | --- |
| Ring rule; 32 sites; 𝔽₃; donors J = {−8,−6,−4,−2,2,4,6,8}, d ∈ {0,1}⁸; stocks k_−(e_{−5} − e_{−7}), k_+(e_5 − e_7), k_± ∈ 𝔽₃; blank lag at cut 0; declared contact pairs (cuts 0, 2, 3, 4 at ±5) and target pairs (cuts 8, 10 at site 0) | reference construction (supplied preparation; physical loading open) | COMMON-F3-INTERFACE-NEXT-RESULT (`main`) |
| Linearity of the ring rule | conditional model assumption (A5 retired as a universal posit, #1049, #1692) | #873 c.7441359325 |
| H, F_k, continuity | reviewed paper result, off `main` | GRAVITY-EXCHANGE-NEXT-RESULT (`5cbbb949`) |
| d = 1 EXISTS class; T4 criteria | model-reviewed | ENERGY-INV VERDICT-S5; PLAN §2.3 |
| E-a…E-e, K-TRIV, SEL, carry clause | accepted criteria | g3-abc PLAN §4.1; CRITERIA-REV1 |
| 𝒜_abs as baseline; 𝒜_C conditional | owner decision | #1049 c.6624263637 |

**Offset classes (frozen; none may be added).**
- **O-λ:** ρ → ρ + λ. Representational.
- **O-K:** the kernel of (p,c) ↦ (r,ℓ). The executor derives it. Review cross-check: the staggered
  family p = (a,b,a,b,…), c = (b,a,…), of dimension 2.
- **O-U:** spatially uniform native backgrounds admitted by the image constraints. The executor
  derives them. Review cross-check: r = ℓ = u, u ∈ 𝔽₃, from uniform (p,c) = (a,b) with u = b − a.
- **O-V (control only):** p_j = a and c_j = b for j ∈ V, and 0 elsewhere, for every (a,b) ≠ (0,0).
  Two blocks: V₁ = [−7, −3] and V₂ = [−8, −2]. The (r,ℓ) values at the block edges are derived in
  S2, not assumed.

**Frozen read points.**
- Cuts K = {−7|−6, −6|−5, −5|−4}.
- O-V edge cuts: V₁ at −8|−7 and −3|−2; V₂ at −9|−8 and −2|−1.
- All fluxes are read on the update from cut 0 to cut 1.
- Reviewed preparations, R4: the latest result's four rows. The reflected donor (load at 6) is a
  control.
- S7 support: d ∈ {0,1}⁸, k_± ∈ 𝔽₃, times every O-U offset and every O-K offset.

**No new premise is adopted.** Offset-blindness is motivated by G3-C. CRITERIA-REV1 §1 route (b)
and STAGE0 §6 therefore bar it from discharging SEL or serving as a selection criterion. The result
records which SEL basis elements are blind and nothing more.

## 5. Method (order fixed)

**Replay (budget ≤ 20 min).**
- **S1.** Translation laws, continuity and the four-row table at B = 0 (C1).
- **S2.** Derive the kernel and image of (p,c) ↦ (r,ℓ) on the 32-ring. Derive O-K and O-U and show
  each is a native orbit. Check superposition (C2). Derive the (r,ℓ) edge values of O-V on V₁ and
  V₂.
- **S3.** Re-derive 𝒲 on representatives under the §2 convention: w = 1 constant; w = 2 equal to
  f(Δm). Apply K-TRIV to each representative (C5). Run the planted controls P1–P3. Cite A5-LINEAR-AFFINE
  §3.3.1 and A2-ii-iii-RESULT §1.4 as prior.
- **S4.** Check the identity H = Σ ⟨r_j⟩² + ⟨ℓ_j⟩² for the symmetric lift ⟨·⟩ ∈ {−1, 0, 1}.
  Record H's inherited T4b status and its SEL record. T4d at q = 3 is evaluated only if it takes one
  paragraph; otherwise it is NOT-EVALUATED. Record H-COUPLED for O-U and H-BLIND for O-K and O-λ,
  with the witness.

**Open content (budget ≥ 60 min).**
- **S5. Registration.** For a basis of 𝒲, compute Φ_k at the three cuts in K on R4, plus the
  reflected donor control, for every O-U and O-K offset. Determine Sil.
- **S6. Localized offset.** For a basis of 𝒲, compare F_k[s + O-V] with F_k[s] at the O-V edge
  cuts and at K, for V₁ and V₂, every (a,b) ≠ (0,0), and s ∈ {blank row, stock-only row}. Report the
  absolute flux F_k[O-V] as well. Determine Vnull.
- **S7. Readability.**
  - **(a)** For a basis of 𝒲 \ (Sil ∪ Vnull): find the minimal set A of added cut-0 pairs among
    sites −8…−3 such that a fixed decoder of the declared record plus A determines Φ on the S7
    support. Dec is computed as the intersection, over record-collision pairs, of the kernels of the
    linear functionals G ↦ Φ_G(s₁) − Φ_G(s₂). A collision on the full set {−8…−3} also refutes
    every subset.
  - **(b)** For H, the same question for Φ₋₆[s; B] with B unknown in O-U and in O-K. The answer is a
    decoder (H-SUBTRACTABLE) or a collision pair (H-COLLISION).
  - **(c)** State which offset parameters (u and the O-K parameters) the declared record plus A
    determines under 𝒜_abs and under 𝒜_C. The holder pairs shift with B.
- **S8. Classical comparator.** Repeat S3 on the real-alphabet ring with ½(r² + ℓ²) and its w = 2
  extensions. Record the background cross term and which densities are blind (C8).
- **S9. Pressure tests and productivity (§A.31).** Apply maximum skepticism to "a blind density is a
  vacuum-decoupled energy". State the novelty note.

## 6. Preregistered decision rule

The blind space 𝒲 has three linear subspaces:
- **Sil:** elements whose Φ_k is equal across R4 at every cut in K, for every O-U and O-K offset.
- **Vnull:** elements with F_k[s + O-V] = F_k[s] at every O-V edge cut, for both blocks, every
  (a,b) and both preparations.
- **Dec:** elements whose S7 Φ is a fixed function of the declared record plus the minimal A.

Labels, first match:

1. **VOID:** a control in §7 fails or is vacuous.
2. **R-COUPLED:** 𝒲 = {0}. This needs S3 only, and the replay is expected not to give it.
3. **UNDECIDED:** the step that the first otherwise-applicable label below needs is not completed
   with proof within the cap: S5 for rule 4, S5 and S6 for rule 5, S7 for rules 6 and 7. The gap is
   named.
4. **R-BLIND-SILENT:** 𝒲 = Sil.
5. **R-BLIND-OVER:** 𝒲 ≠ Sil and 𝒲 ⊆ Sil ∪ Vnull.
6. **R-BLIND-READABLE:** Dec ⊄ Sil ∪ Vnull. The label states A.
7. **R-BLIND-UNREADABLE:** Dec ⊆ Sil ∪ Vnull, shown by exhibited record-collision pairs on the full
   set {−8…−3} whose functionals cut 𝒲 down to Sil ∪ Vnull. Without such pairs, the outcome is
   UNDECIDED.

**Separate items, not first-match.**
- H-BLIND or H-COUPLED for each offset class (from S4).
- H-SUBTRACTABLE or H-COLLISION (from S7(b)).

**Readout statement.** Existence and registration of blind elements are stated under 𝒜_abs. A
statement that the observer's accessible exchange is limited to offset-blind content, or that the
record cannot determine u, is conditional on 𝒜_C (A5-LINEAR-AFFINE §6 Q1). S7(c) states the
offset parameters that can be determined under each.

Verdict text is generated from the derivations. No expected values are preregistered beyond the
replayed S3 facts.

## 7. Controls

| Control | Protects | Pass condition |
| --- | --- | --- |
| C1 replay | all | S1 reproduces the latest four-row table and continuity at B = 0 |
| C2 superposition | all | for each O-K, O-U and O-V offset, s + B evolves to s' + B' pointwise |
| P1 planted negative | S3, S4 | H fails O-U blindness at the witness x = −u |
| P2 planted positive | S3 | S3's procedure finds n(m_{j+1} − m_j) blind |
| P3 planted negative | S3 | S3's procedure finds n(m_j)·n(m_{j+1}) coupled |
| C4 trivial offsets | all | O-λ and O-K change no element's flux. Blindness only to O-λ or O-K does not count as blindness |
| C5 K-TRIV | rules 4–7 | every blind representative is shown not to be a constant plus a coboundary |
| C6 localized offset | rules 5–7 | S6 is completed for both V₁ and V₂, every (a,b) ≠ (0,0), and both preparations, at the frozen cuts |
| C7 reflected donor | S5, S7 | a load at 6 moves the contact signal east and leaves the targets and cut-0 stock pairs as in the latest result |
| C8 comparator | interpretation | S8 completed. An 𝔽₃ fact that also holds over ℝ is labelled alphabet-independent |
| C9 exact cross-check (only if the execution decision names it) | S3, S5, S6 | local windows (≤ 6 sites) times all offsets, exact arithmetic, agrees with the paper. Otherwise recorded NOT-RUN |

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint |
| --- | --- |
| No premise adopted; linearity used only as the conditional model assumption | Review checks §4 against the Main posit ledger and every use of C2 |
| Blindness never discharges SEL and never yields a G3-B or G3-C label | Review checks the labels and the SEL record against CRITERIA-REV1 §1 |
| Offset classes, blocks, cuts and update step are those of §4 | Review compares the result's S2 and S6 with §4 |
| Rule applied as frozen, first match, with label-relative UNDECIDED | Review walks §6 |
| Controls green before any label | Control table at the head of the result; any red control makes the result VOID |
| Ideal pairs carry no physical-access claim | Review checks the S7 text; native loading stays the first stop |
| No file changes outside the deliverable directory | Diff of the result commit |
| Budget split respected | Result header gives the replay and open-content times, and C9 run or NOT-RUN |

## 8. Scope and stops

**R-BLIND-READABLE would establish** the following, for this ring only and conditional on
linearity. Stated under 𝒜_abs, a nontrivial blind density exists that registers the prepared
exchange, sees localized offsets, and is decodable from named ideal pairs.

**It would not establish:**
- a physical energy (E-g open, SEL open; the carry clause applies, and the blind class contains the
  domain-wall counter recorded as having no energetic content);
- any statement for d ≥ 2;
- vacuum decoupling, or any G3-C label;
- that k = 0 content is vacuum rather than homogeneous matter;
- physical access to any pair.

**R-BLIND-SILENT or R-BLIND-OVER would establish** that, on this ring, uniform-offset blindness at
mover width ≤ 2 does not yield a registering density, or a localized-offset-sensitive one, at the
frozen read points. It would not establish this for wider windows or other classes.

**Stops.** Stop and report to the owner if any of the following occurs:
- C1 or C2 fails;
- an offset class, block or read point not in §4 is needed;
- a lift, branch or selection principle is needed;
- mover width > 2 is needed;
- enumeration beyond C9 is needed;
- the A2(ii) limit question is reached;
- native loading, timing or a retained adjacent read would have to be physically available.

**Productivity test (fixed now).** The result is a gem iff S5–S7 yield a fact that cannot be
derived directly from A3-T, C3 or A5-LINEAR-AFFINE §3.3.1, and that constrains H, 𝒲 or the SEL
record, or exposes a hidden assumption. Either of these alone is CONFIRMING: H-COUPLED, or "blind
elements are difference functions".

## 9. Budget

- Executor: 90 minutes of paper work, one writer. Replay S1–S4 takes at most 20 minutes; S5–S7 take
  at least 60.
- Compute: none required. The optional C9 runs (exact arithmetic, under a minute) only if the
  execution decision names it. No CI, no dispatch.
- One independent non-author result review.

## 10. Deliverables

Directory: `verification/programmes/gravity/exchange-offset-873-20261210/` (§A.36).
- `PLAN.md` and `PLAN-REVIEW.md`;
- `RESULT.md`, with controls, labels, derivations, pressure tests and the §A.42 item 8 trace;
- `RESULT-REVIEW.md`;
- `checks/offset_flux_check.py` with its output digest, only if C9 is authorized.

Landing is a separate owner decision (§A.46 item 8, §A.50 item 1).
