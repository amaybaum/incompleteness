# Phase and complex amplitudes: the Gaussian rung on the real lift — plan

**Standing.** Paper-only research plan under #914 decision 5, lane "quantum phase and
complex-amplitude sourcing" (stage 2; native preparation and probability selection keep the higher
priority). It executes nothing, adopts no premise, changes no manuscript, Lean module or registry,
and requests no merge. Execution needs one independent non-author acceptance of this exact file
(recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)) and then a separate owner execution approval.
Physical measurement sourcing is **NOT PASSED** and is not tested here.
[Owner decision, #914 comment 7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656)

**Owner framing, quoted from the lane instruction.** Even with individual detection events
explained, OI must explain why quantum mechanics uses complex amplitudes, relative phase and
noncommuting transformations; coordinate the existing G4-SOURCE (#1052) and COMPLEX-CARRIER
(#1217) investigations. "Reuse established mathematical results wherever their hypotheses are
satisfied. Avoid duplicating existing proofs." "Check for completed or overlapping work before
starting." "Look for common mechanisms and transferable mathematical results. We want convergence
toward one physical explanation of quantum mechanics, not independently tailored models." "No
further scope expansion."

**Goal link (§A.47).** OI–QM reconstruction (#914, highest priority), through #1217 (Foundational)
and #1052 (High). The unit decides, for one construction under existing dynamics, whether the
symplectic structure of the reversible linear second-order update, read through a stated
observer access, *selects* a complex structure, makes relative phase a resource in the observer's
records and realizes noncommuting transformations with complementarity — or only admits a complex
representation — and where the first unsupported link lies beyond that. It moves no #914 row by
itself and is not revised once results are in.

Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Every repository link
below is pinned to `D`; `[D]/path#Lx` abbreviates
`https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/path#Lx`.

***

## 1. Reconciliation of existing work

Read-only reconciliation of #1052 and #1217 with their comments, #914 comments through
2026-12-02 21:50 UTC, the records on `main` at `D`, the open pull requests and the remote branch
list. Searches of `papers/`, `book/` and `verification/` covered G4-SOURCE, COMPLEX-CARRIER,
"complex structure", "relative phase", symplectic, U(1), noncommut-, Weil, Spekkens, epistemic
restriction, discrete Wigner and Liouville.

### 1.1 Established within stated scope

| Record | Scoped result | Construction and layer |
| --- | --- | --- |
| Phase-source audit, [`[D]/verification/audits/foundations/phase-source-audit.md#L236-L307`] | Every operation the manuscripts state the observer performs lies in a class whose isometries fix the all-ones ray; the generated theory lacks `PhasesAvailable`. The phase intervention is a stipulation. The sourcing of a relative-phase intervention as a physical principle "is not taken up and stays open" (L318–L330). | Configuration carrier, permutation access; kernel (`OIBridge/PhaseSource.lean`). |
| C5 discovery and polarization closure, [`c5-discovery-audit.md#L228-L320`], [`polarization-closure-audit.md`] | A Weil polarization map (observer reads the position half of the per-site phase space) yields a non-configuration-level class with the quarter phase at every level under the relabelling closure, and no layer flow (countability up to scalar). The corpus does not supply the map (test 8, T6). | Two-valued alphabet; kernel (`OIBridge/C5Discovery.lean`, `PolarizationClosure.lean`). |
| COMPLEX-CARRIER-1 r2, [`complex-carrier-20261126/REPORT-r2.md#L93-L130`], [PRESERVATION](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/PRESERVATION.md#L36-L68) | Theorem 1: on the real lift, a complex structure commuting with F and tamed by ω exists iff E is positive definite, and is then unique, J_F = D(−D²)^(−1/2); J_F is compatible with ω and ω(J_F x, y) = E(s(A)⁻¹x, y). Proposition 3: J fails on the null sector at α = 1/d. Proposition 7: F-stationary second moments are J-Hermitian off the null sector. | Real lift, conditional on LIN and LIFT; paper, partially verified (model review). |
| COMPLEX-PHYS, [`complex-phys-1217-20261130/REPORT.md#L341-L491`], [PRESERVATION](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/PRESERVATION.md#L9-L16) | SELECTED-MODULO: energy observability (published theorem) and, under SF, local tomography with same-theory composition select complex over real and quaternionic QT. At Λ-L, J_F is available and no candidate selects it: reversible oscillation is SEL-NONE (it holds for real, complex and quaternionic descriptions alike); the phase clause is not independent (interference barred by I-1) and its Λ-L reading is representation only. Neither selecting principle is supplied by the present access. | Paper and published theorems; model-reviewed. |
| G4-SOURCE first tier, [`g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md#L28-L66`] | A real generator exists exactly for even permutations; its spectrum is symmetric about zero, so (G2) fails for n ≥ 3 and (G4) for n ≥ 4 (B-REAL). The branches agree on the integer-tick menu; a supplied fractional-time read separates them. Route Q2(c), "a positive-frequency complex structure J", is deferred ([`G4-PLAN.md#L91-L94`]). | Configuration-level generators; paper, independently reviewed; landed. This is the earlier G4-SOURCE plan: accepted for its first tier (P1, P3, P5), executed, preserved on `main`; Q2 and K1–K3 deferred. |
| MR★ S-L7, [`measurement-record-formation/amendments/MR-star.md#L603-L618`] | Current-slice readouts at one time are isotropic for the update's bracket; two consecutive current-slice reads of one site are a conjugate pair (bracket 1). Which slices the access reads is not fixed by the sources. | Linear second-order update; paper, conditional on the access. |
| Apparatus-1, [`apparatus-1-20261107/DESIGN.md#L277-L310`], [`#L955-L1068`] | Under posited access SA-1 (reciprocal native coupling; per-edge arming P3; terminal registration; half-known ready cells) and E-iso, the epistemic restriction holds and survives retention; the record law is the Spekkens toy bit. The quarter phase needs an 8-point carrier or a further premise; no finite carrier induces an irrational rotation with exact statistics (Niven argument, §5.3). Open: the odd-q case, a continuum rung, and the native derivation of the SA-1 clauses. | Finite q = 2; paper. |
| Quarter phase, native, [`quarter-phase-native-20261107/DESIGN.md#L22-L80`] with [PROOF-RECOVERY](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/quarter-phase-native-20261107/PROOF-RECOVERY.md) | Center-free native couplings on a bipartite graph preserve a two-sector Lagrangian grading: at most two native reads disturb each other, and non-adaptive native processes admit no encoded quarter phase. One non-bipartite coupling (NNB) is a minimal sufficient departure. | Finite q = 2; paper, model-reviewed recovery. |
| NL-ENERGY, [`substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md#L106-L121`] | A finite discrete carrier admits no nontrivial continuous circle action; a formal complex permutation representation selects no physical complex structure. | Q2R and discrete carriers; paper. |
| Two-path interference, [`two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md#L5-L30`] | In a stipulated real oscillator network, packaging z = ωq + ip (a single-mode J), the port energy fractions are (1 ± cos φ)/2 under a calibrated delay; port energies alone cannot give exclusive events. | Conditional spring fixture, not the native update; paper. |
| Main §3.2, [`papers/Main.md#L266-L330`] | Permutation unitarity; the q = 2 second-order update gives a visible channel in Clifford-conjugated Weyl normal form (symplectic structure over F₂); diagonal preservation for permutation dilations. | Main; proofs in Main. |
| SM Lemma 1c(iii), [`papers/SM.md#L252`] | The companion realization takes the current field visible and the retarded register hidden. | SM (downstream of Main); classical visible σ-algebra, no Weil action. |

### 1.2 Excluded, and for which construction

- Relative phase, as an all-level quarter-phase intervention, for every ones-fixing access class, which includes all stated access on the configuration carrier (kernel).
- Continuous phase groups and irrational rotations with exact statistics on every finite carrier (apparatus-1 §5.3; NL-ENERGY §4).
- The quarter phase for non-adaptive native processes at q = 2 on bipartite coupling graphs (quarter-phase-native).
- Selection of complex structure by reversible oscillation alone, at Λ-L (COMPLEX-PHYS CX-OSC).

### 1.3 Open, and owned elsewhere (not duplicated)

- Physical principles selecting complex QT and their availability: COMPLEX-PHYS open rows (#1217).
- The null sector, H-ZM and H-top: COMPLEX-CARRIER open nodes and unit C (#1217).
- Nonlinear energy and complex structure: NL-ENERGY (#1049), under the owner's gate that phase comparisons proceed only after physical coupling qualification (#914 comment 7319857495).
- Native preparation (#1735), probability selection (#1736), detection–erasure (#1733), H-Bell (#1734).
- Non-monomial transformations and native non-DIO instruments on the configuration carrier: OPRES, I3-SOURCE, QOPS-P4, NATIVE-NONDIO (draft PRs #1511, #1508, #1524, #1544; unreviewed, context only under §A.46 item 7).

### 1.4 Gap found by the reconciliation

All negatives above concern finite or configuration-level carriers, where no continuous phase can
exist. The one continuum carrier OI states — the real lift of the linear update, which carries the
unique J_F — has never been examined with an observer access: COMPLEX-CARRIER fixed J_F from
(F, ω) alone, COMPLEX-PHYS found no selector at Λ-L, and apparatus-1 names a continuum rung as
open. The epistemic-restriction mechanism that apparatus-1 established at q = 2 has a published
continuum counterpart: Liouville mechanics with a classical uncertainty restriction reproduces
Gaussian quantum mechanics operationally (Bartlett, Rudolph and Spekkens, arXiv:1111.5057;
corpus reading so far: abstract only). No record tests whether OI's real lift with a stated access
realizes it, whether the stationary maximal-knowledge state of the dynamics selects J_F, or what
that rung yields for phase and noncommutation.

***

## 2. Choice of investigation

**Criterion, fixed before choosing.** A candidate is admissible only if (S1) it is not decided on
`main` or owned by an open thread; (S2) one mechanism bears on all three owner targets (complex
structure, relative phase, noncommuting transformations); (S3) it reuses results whose hypotheses
can be checked, introducing no ingredient beyond named conditional hypotheses; (S4) each outcome
is informative and transfers to at least two other lanes; (S5) it is decidable on paper with exact
algebra at bounded size.

| Candidate | S1 | S2 | S3 | S4 | S5 | Disposition |
| --- | --- | --- | --- | --- | --- | --- |
| Does the update's symplectic pair supply J with J² = −1? | no: Theorem 1 | partly | yes | — | yes | not chosen; consumed as input |
| A principle selecting complex QT | no: COMPLEX-PHYS | no | yes | yes | yes | not chosen |
| Weil polarization map at q = 2 | no: C5, polarization closure | yes | yes | yes | yes | not chosen; consumed as input |
| Odd-q stabilizer rung | yes | partly: phases discrete only | yes | weak | yes | not chosen: cannot reach continuous phase |
| G4 Q2(c) alone | yes | no: spectral only | yes | yes | yes | not chosen; included as a consequence (K-DR) |
| Native two-path on the update alone | yes | no: needs a J and an access first | no: native preparation open (#1735) | yes | partly | not chosen; included as K-PH |
| Q2R energy selecting J | no: NL-ENERGY, gated | — | — | — | — | not chosen |
| **Gaussian rung: real lift + stated access + stationary maximal-knowledge preparation** | yes | yes | yes, with named hypotheses | yes (§10) | yes | **chosen** |

The choice tests the owner's suggested question in the form the reconciliation leaves open: not
whether J exists (it does, conditionally), but whether an observer access preserves and selects it,
as opposed to J being representable only.

***

## 3. Construction and named hypotheses

**Dynamics (existing, no new ingredient).** The real lift of the linear second-order update,
F(u, v) = (v, Av − u) with A symmetric, symplectic form ω, conserved energy E, as in
COMPLEX-CARRIER §1. Carriers: T (finite torus, abs(αμ) < 1/d, or V_rest at α = 1/d) and Z (with
H-top where COMPLEX-CARRIER needs it).

**Access and preparation, as named conditional hypotheses.** Each is stated first as the physical
property it describes, with its support recorded at the mathematical, physical and empirical
levels in the result (§A.29, "Introduce, then challenge"). None is adopted; its ability to produce a
quantum-like result is not physical support. Every conclusion carries every hypothesis it uses.

| Id | Physical property | Status at `D` |
| --- | --- | --- |
| LIN | The update and its lift are linear. | Explicit local hypothesis, as the A5 withdrawal permits. |
| LIFT | The real lift exists as the observer-level carrier. | Open (COMPLEX-CARRIER). |
| H-ACC | The observer acquires records only as linear current-slice functionals at single ticks, written into ready record cells through steps of the same update (continuum form of SA-1(a), (b), with SA-1(a′) arming and E-iso carried as apparatus-1 states them). | Posited (apparatus-1); single-time isotropy proved conditionally (S-L7). |
| H-RESTRICT | Every ready cell, the observer's own included, is known at most up to a classical uncertainty bound of scale κ > 0: its law is a Gaussian whose covariance σ satisfies σ + (iκ/2)Ω ≥ 0 (continuum form of SA-1(c)). | Posited; the continuum counterpart of half-known ready cells. |
| H-STAT | A stationary maximal-knowledge preparation of the carrier is available to the observer. | Unsourced; native preparation is #1735's question. |

κ is never fitted. A conclusion that depends on its value is reported as such (control CT-SCALE).

***

## 4. Questions and separately decided criteria

Each criterion has its own verdict. A question starts only once its predecessors have a recorded
verdict. Depth-first order: K-J, K-PH, K-NC, K-DR, K-FB.

**K-J. Complex structure.** Under LIN, LIFT and H-RESTRICT, are the F-stationary
maximal-knowledge (pure) Gaussian laws in one-to-one correspondence with complex structures that
commute with F and are compatible with ω, via J_σ = (2/κ)·Ωσ up to the sign convention fixed in
the result? Is the stationary pure law unique, with J_σ = J_F by Theorem 1, κ-independent and with
the sign fixed by taming? What happens on the null sector?
- *SELECTED:* unique, equal to J_F, κ-independent, sign fixed; scope stated per carrier.
- *FAMILY:* more than one stationary pure law (the case and its parameters named).
- *NONE:* no stationary pure law on the stated sector.
- *UNDECIDED:* the gap named.

**K-PH. Relative phase as a resource.** Under H-ACC, H-RESTRICT and H-STAT, for a preparation
displaced from the stationary law along two modes, does the law of the observer's records at an
integer tick n depend on the relative phase n(θ₁ − θ₂) in a way that no substratum gauge
transformation or global phase removes (distinctions D1–D3 of the phase-source audit)? Is the set
of integer-tick relative phases dense in the circle for a stated fixture, so that every phase is
accessible to any finite precision without fractional-time access? (Fixture §6, F3; density by a
Niven-type irrationality argument as in apparatus-1 §5.3.)
- *ACCESSIBLE:* phase-dependent record law, not removable by D1–D3, and dense integer-tick phases.
- *DISCRETE-ONLY:* phase-dependent but confined to a finite set.
- *NOT-ACCESSIBLE:* the record law is phase-independent, or the dependence is removable by D1–D3.
- *UNDECIDED.*

**K-NC. Noncommuting transformations and complementarity.** Under the same hypotheses: (a) do the
transformations generated by available native segments form a non-abelian group of symplectic
maps that is not a permutation of a configuration basis? (b) Are there two native reads with
nonzero bracket such that registering one, through H-ACC with an H-RESTRICT record cell,
randomizes the statistics of the other (reciprocal backaction), and is the restriction preserved
under every admitted coupling and retention (the continuum counterpart of apparatus-1 Lemma 3)?
- *COMPLEMENTARY:* (a) and (b) hold.
- *CLASSICAL-NONCOMMUTING:* (a) holds, (b) fails: noncommuting maps with jointly knowable reads.
- *ABSENT:* (a) fails.
- *UNDECIDED.*

**K-DR. Derived versus representable.** Decided item by item:
- (a) *No free choice.* Is every structure used in K-J to K-NC fixed by (F, ω, H-ACC,
  H-RESTRICT, H-STAT), with no parameter or sign chosen to fit? PASS or FAIL.
- (b) *A consequence beyond the construction.* (i) The F-generator in J_F-complex form has
  spectrum in (0, π) per mode, not symmetric about zero, so the B-REAL obstruction of G4 Q1(a)
  does not apply to this field-level object; whether it transfers to O1 or O2 is not decided here.
  (ii) The Hermitian form that J_F makes positive is ω(J_F x, x) = E(s(A)⁻¹x, x): the action
  (energy over frequency), not the energy, so weights read off this form and weights read off
  energy differ at unequal frequencies. Each item: STATED-AND-CHECKED or FAIL.
- (c) *Selection over real and quaternionic descriptions.* On single-system records, does the
  construction select the complex description over a real description of doubled dimension and
  over a quaternionic one (COMPLEX-PHYS three-fold way)? On composites, does the restricted
  theory's native composition (direct sum of phase spaces) satisfy local tomography? Verdicts:
  SELECTS, DOES-NOT-SELECT, or OPEN. A transfer of COMPLEX-PHYS's finite-dimensional CX-COMP
  verdict to this infinite-dimensional theory is not assumed; if needed it is the named gap.

**K-FB. Fragment boundary and first unsupported link.** Using the published theorems confirmed
against their text (§5), state the operational fragment the construction reaches (expected class:
Gaussian, with a nonnegative phase-space representation and no Bell violation), and name, in the
order of §8, the first link the construction does not support for (i) single-event phase
statistics such as the cos² law, (ii) Bell violation and contextuality, and (iii) the energy read
whose absence makes COMPLEX-PHYS's CX-EOBS "not supplied". The unit records whether (i) and
(iii) need the same missing element. Verdict: the boundary with its theorem, and the link named;
or UNDECIDED.

***

## 5. Reused results, with hypotheses checked

Each row is used only where its hypotheses hold; a row whose hypotheses fail at a step voids that
step, not the unit. Rows marked *to confirm* are confirmed against the full text before use;
unconfirmed sources are not used, and missing access is not evidence of anything.

| Result | Hypotheses | Check here |
| --- | --- | --- |
| COMPLEX-CARRIER Theorem 1, Proposition 3, Proposition 7 | LIN, LIFT, A symmetric; E > 0 for Theorem 1 | Carriers and α ranges of §3; null sector routed to CT-NULL. Cited, not re-proved. |
| Pure Gaussian states ↔ compatible complex structures (standard symplectic linear algebra; e.g. Gosson, *Symplectic Geometry and Quantum Mechanics*, 2006) | finite-dimensional symplectic space; σ + (iκ/2)Ω ≥ 0 saturated | Applied mode by mode on T; on Z only on spectral subspaces where Theorem 1Z applies. *To confirm.* |
| Bartlett–Rudolph–Spekkens, arXiv:1111.5057 | continuous phase space; quadratic Hamiltonians; Gaussian states under the classical uncertainty principle; quadrature measurements | Each hypothesis matched to F, H-RESTRICT and H-ACC; a mismatch is recorded, not repaired. *To confirm.* |
| Mari–Eisert, arXiv:1208.3660 (nonnegative Wigner functions and efficient classical simulation) | positive Wigner states, operations and measurements | Used in K-FB only. *To confirm.* |
| Stueckelberg's real-QT construction; Renou et al., *Nature* 600, 625 (2021) | single systems; network composition | K-DR(c) and CT-REAL. *To confirm.* |
| MR★ S-L7; apparatus-1 Lemma 3 and §5.3; quarter-phase-native Lemma G1 | as stated in those records | Reused definitions and finite-carrier results; continuum statements are derived here, not inherited. |
| Phase-source kernel results; C5 and polarization closure | configuration carrier; stated access | Classification of CT-REP and CT-GAUGE only. |

***

## 6. Fixtures

- **F1.** One site, A = a ∈ (−2, 2): a single real mode; J_F, the stationary pure law and the
  two-path packaging z = ωq + ip compared directly.
- **F2.** Two sites, symmetric 2×2 A with distinct eigenvalues in (−2, 2): two modes, the minimal
  carrier for a relative phase and for a non-abelian group of native segments.
- **F3.** Ring d = 1, L = 5, A = α·(adjacency) with α = 2/5: eigenvalues 2α cos(2πk/5); for one
  mode pair, 2cos(θ₁ − θ₂)'s algebraic-integer test decides irrationality of (θ₁ − θ₂)/π by hand.
- **F4.** T at α = 1/d (null sector), for CT-NULL.
- **F5.** The q = 2 finite carrier of Main §3.2, for CT-FIN.

All checks are by hand or exact symbolic algebra written in the result. Any script is listed for
separate approval and is not run under this plan.

***

## 7. Controls

Controls are recorded before any verdict. A failed control voids the verdicts it guards.

| Id | Guards | Fixture or comparator | Fails when |
| --- | --- | --- | --- |
| CT-POS | K-J correspondence | F1: the stationary pure law of a single oscillator and its known complex structure | the stated correspondence gives a structure other than J_F, or a κ-dependent one |
| CT-NULL | K-J scope | F4 | a stationary pure law or J is claimed on the null sector (contradicting Proposition 3) |
| CT-REAL | K-DR(c), K-PH | real description of doubled dimension of the same F1/F2 records | selection of complex over real is inferred from fringe dependence or from single-system records alone |
| CT-REP | K-DR | configuration carrier, U_φ with its formal complex embedding | its complex structure is credited as a source of relative phase (contradicting the phase-source kernel) |
| CT-CLASS | K-NC(b) | access reading both slices of a cell | the restriction is reported as holding, or complementarity as present |
| CT-POINT | K-NC(b), H-RESTRICT | one ready cell with both slots known | closure of the restriction is reported as surviving (it must break, showing H-RESTRICT is load-bearing) |
| CT-CC3 | K-NC | MR★ CC3: noncommuting classical permutations with jointly readable variables | it is classified COMPLEMENTARY |
| CT-GAUGE | K-PH, K-J | global phase; substratum gauge; J ↦ −J | a global phase or gauge is counted as relative phase, or both ±J are accepted where E > 0 |
| CT-FIN | K-PH | F5 | the argument yields a dense phase set or a continuous phase group on a finite carrier (contradicting apparatus-1 §5.3 and NL-ENERGY §4) |
| CT-BELL | K-FB | Main's Bell ceiling for screened wings; the Gaussian fragment | any step implies a CHSH value above 2 from this construction alone |
| CT-SCALE | K-J, K-DR(a) | κ ↦ λκ | J or any verdict changes with κ |

***

## 8. Outcome classes and first unsupported link

**Overall outcome**, generated from the criterion verdicts and the control record, never from
expectation:
- **FRAGMENT-SELECTED (conditional).** K-J SELECTED, K-PH ACCESSIBLE, K-NC COMPLEMENTARY,
  K-DR(a) and (b) pass, every control green. Reported with LIN, LIFT, H-ACC, H-RESTRICT and H-STAT,
  the fragment named by K-FB, and K-DR(c) as found.
- **REPRESENTABLE-ONLY.** J_F exists, but K-J is FAMILY or NONE on the stated sector, or K-PH is
  NOT-ACCESSIBLE, or K-DR(a) fails: a complex description is available and is not selected by the
  construction.
- **OBSTRUCTED (scoped).** A proved failure for the stated construction (for example the
  restriction is not closed under admitted native couplings, or the integer-tick phase set is
  discrete on the fixtures), stated for that construction only.
- **INCONCLUSIVE.** Any other combination; the decisive open step is named.

No outcome is reported as a derivation of quantum mechanics, of complex QT for OI, or of physical
measurement. A negative outcome is not extended to other accesses, carriers or nonlinear rules.

**First unsupported link**, reported with every outcome, in this order: (L1) LIN; (L2) LIFT;
(L3) H-ACC, including arming and E-iso; (L4) H-RESTRICT on every ready cell; (L5) H-STAT, native
stationary preparation; (L6) persistence of retained records under the free update; (L7) a
non-Gaussian element (an energy-resolving read or a nonlinear coupling); (L8) the event law.

***

## 9. Execution steps (after acceptance and owner approval)

1. **P0.** Confirm the inputs at `D` (Theorem 1 statement and hypotheses; S-L7 bracket for this
   update; apparatus-1 clause texts) and the *to confirm* sources of §5. Record controls CT-POS,
   CT-NULL, CT-FIN and CT-REP first.
2. **P1 (K-J).** Correspondence and uniqueness by two routes: via Theorem 1's Krein-form argument,
   and via purity of the stationary law mode by mode. A favourable verdict needs both (§A.31).
3. **P2 (K-PH).** Record law of displaced stationary preparations on F2; D1–D3 classification;
   density on F3.
4. **P3 (K-NC).** Generated group on F2; reciprocal backaction and closure; CT-CLASS, CT-POINT,
   CT-CC3.
5. **P4 (K-DR)** with CT-REAL, CT-GAUGE, CT-SCALE. **P5 (K-FB)** with CT-BELL.
6. **Result.** `RESULT.md` in this directory: verdict lines generated from the criterion table,
   the control record, the hypothesis table with support levels, the first unsupported link, the
   evidence layer of each step, and the §A.42 item 8 trace.

**Stopping rule.** Stop at the first voiding control failure, or when every criterion has a
verdict, or at a step needing an ingredient outside §3, which is then named as the gap.

***

## 10. Transfer to other lanes (recorded for coordination; nothing here is a result)

| Lane | What this unit's outcome would supply or constrain |
| --- | --- |
| G4-SOURCE (#1052) | K-DR(b)(i) decides the spectral symmetry of the positive-frequency field-level generator, the object of deferred route Q2(c); the map to O1 or O2 stays G4's. |
| COMPLEX-CARRIER, COMPLEX-PHYS (#1217) | K-J tests whether an access with a stationary restricted preparation selects J_F where reversible oscillation alone did not; K-DR(c) and K-FB(iii) bear on CX-COMP's and CX-EOBS's "not supplied" rows. |
| Native readiness (#1735) | K-J and K-NC state what a stationary maximal-knowledge preparation must be; CT-FIN fixes what a q = 2 producer cannot supply for phase. |
| Probability selection (#1736) | K-DR(b)(ii) distinguishes action-weighted from energy-weighted dose laws at unequal frequencies; K-FB(i) states whether the single-event cos² law needs a non-Gaussian element. |
| Detection–erasure (#1733) | K-NC(b) gives the continuum counterpart of symplectic marking backaction (MR★ CC4) used in marker protocols. |
| H-Bell (#1734) | CT-BELL and K-FB(ii) confirm that this rung supplies no Bell violation by itself. |
| Two-path interference | Replaces the stipulated spring packaging z = ωq + ip by J_F of the native lift, if K-J is SELECTED. |

***

## 11. Invariant → checkpoint table (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| No premise adopted (§A.50 items 2, 6) | The result's hypothesis table labels each of §3 as posited, open or explicit local hypothesis; reviewer checks no conclusion drops one. |
| Reused results within their hypotheses | §5 table completed row by row in P0 before use. |
| Verdicts only over green controls | Verdict lines are written after the control record and cite it; any red control voids the guarded verdicts. |
| Favourable branches double-checked (§A.31) | P1 two routes; reviewer checks both are present before SELECTED. |
| κ not fitted | CT-SCALE. |
| Paper only; no manuscript, Lean or registry change | The execution diff touches only this directory. |
| Links pinned to `D`; neutral register | Grep of the result for unpinned repository links and for the §A.32/§A.33 phrase families before review. |
| Physical measurement sourcing not claimed | The result states NOT PASSED; reviewer checks no verdict implies it. |

***

## 12. Review and authority

- One independent non-author review of this exact plan, recorded in PLAN-REVIEWS.md with the file's
  SHA-256; then a separate owner execution approval.
- One independent non-author review of the result before it is reported as accepted.
- Any computation, merge or premise adoption needs its own owner decision. Writer: the designated writer of
  #914 comment 7359862656; branch `research/phase-complex-amplitudes-914-20261202`.

## 13. Owner question

- **OQ-1.** The NL-ENERGY lane instruction (#914 comment 7319857495) gates "phase and
  complex-structure comparisons" on qualification of physical coupling and observable operations.
  This plan works on the linear update's real lift with access stated as named hypotheses, not on
  Q2R. Does that gate apply to this lane's execution?

[`[D]/verification/audits/foundations/phase-source-audit.md#L236-L307`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/foundations/phase-source-audit.md#L236-L307
[`c5-discovery-audit.md#L228-L320`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/foundations/c5-discovery-audit.md#L228-L320
[`polarization-closure-audit.md`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/audits/foundations/polarization-closure-audit.md
[`complex-carrier-20261126/REPORT-r2.md#L93-L130`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L93-L130
[`complex-phys-1217-20261130/REPORT.md#L341-L491`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L341-L491
[`g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md#L28-L66`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md#L28-L66
[`G4-PLAN.md#L91-L94`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L91-L94
[`measurement-record-formation/amendments/MR-star.md#L603-L618`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L603-L618
[`apparatus-1-20261107/DESIGN.md#L277-L310`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L277-L310
[`#L955-L1068`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L955-L1068
[`quarter-phase-native-20261107/DESIGN.md#L22-L80`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/quarter-phase-native-20261107/DESIGN.md#L22-L80
[`substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md#L106-L121`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md#L106-L121
[`two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md#L5-L30`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md#L5-L30
[`papers/Main.md#L266-L330`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L266-L330
[`papers/SM.md#L252`]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L252
