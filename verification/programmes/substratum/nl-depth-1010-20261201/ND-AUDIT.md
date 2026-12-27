# NL-DEPTH (#1010): evidence audit for the planning unit, draft 2

## 0. Standing

- **What this is.** The source audit for the NL-DEPTH plan (`ND-PLAN.md`). Model-written. Draft 1 was independently
  reviewed with the plan (REJECT, revise and resubmit); §6 lists the audit corrections. It adopts no premise, changes no
  manuscript, and authorizes nothing.
- **Pin.** `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (2026-12-01). Every item marked "on `main`" was read at
  this commit. `AGENTS.md` was read at the same commit; its §A.29 "Introduce, then challenge" paragraph there includes the
  three support levels (mathematical, physical, empirical) and the rule that a physical assumption is stated as a physical
  property before its mathematical representation.
- **Authorization.** `amaybaum`, #1010 comment 7310540086 (2026-12-01T12:01:57Z), quoted: "Start EMERGENT-LIN (#1049) and
  NL-DEPTH (#1010) planning in parallel, with Claude as the designated writer, subject to existing writer-ownership
  checks." and "For NL-DEPTH, investigate whether interactions between recursive substratum levels can physically explain
  effective linearity, memory, coherence or information protection." and "Obtain one independent review per plan before
  presenting them for execution approval." and "Allow independently justified provisional hypotheses under §A.29.
  Minimize verification and procedural complexity." and "OI–QM reconstruction remains the highest scientific priority."
- **Writer-ownership check.** #1010's planning block records PR #1011's branch as its last write target; #1011 is closed
  unmerged (#1010 comment 6632344224). No open pull request at the pin names #1010, SUBSTATE-2 or a recursive-substate
  branch. The open PRs #1271 and #1274 (INTERVENE-1 / SUBSTATE-BRIDGE-1) write other paths. No conflicting writer was found.
- **Layer tags.** [K] kernel-checked; [EA] exact algebra; [EC] exhaustive finite computation; [P] paper derivation;
  [O] external literature. Review status is stated separately for each item.

## 1. What is established on `main` about recursive levels

### 1.1 Records of #1010 (SUBSTATE-2)

Paths below are under `verification/programmes/substratum/recursive-substates/`.

| Item | Statement as proved | Layer | Review status |
|-|-|-|-|
| Model A (`README.md`, `recursive_controls.py`) | 2-adic odometer `T(x) = x + 1` on ℤ₂, lowest-bit readout: deeper digits do not affect the readout; Γ₂ = I, Γ₁ a permutation, no recurrence-based P-indivisibility | [EC] depths 1–9; [P] | author-reported independent review; reviewer identity unresolved (#1010 c.6632344224) |
| Model B1 | `b₀ ↦ b₀ ⊕ b_m` for one fixed m: Γ₁ uniform, Γ₂ = I, rooted P-indivisible, one bit of I(X₀; X₂ \| X₁); only level m is accessed | [EC] 256 states per m ∈ {1,2,3,5,7}; [P] | as above |
| Model B2 | bi-infinite Bernoulli shift, coordinate-0 readout: successively deeper coordinates, Γ_t uniform for t > 0, no positive common visible return; finite cyclic approximations return at their length | [EC] cycle lengths 3–9; [P] | as above |
| Model C | four oriented links in (ℤ/2ⁿ)⁴ with compatible reductions and vertex gauge addition: non-flat gauge-invariant holonomy exists; the link translation preserves product Haar and is covariant; neither Σw nor Σw² is selected | [EC] levels 1–4 (65 536 states at level 4); [P] | as above |
| Compactness lemma (`ANALYSIS.md`) | a continuous map from a compact inverse limit of finite discrete spaces to a finite discrete alphabet factors through a finite stage; with continuous T, each finite horizon has a finite depth bound N(K) | [P] (standard); not formalized | not independently reviewed on `main` |
| `OIBridge.RecursiveFiniteFactor` (`verification/lean-mathlib/`) | finite-family depth aggregation; one depth bound for all times given an explicitly supplied common exact period; a static-predicate-controlled flip is an involution | [K], conditional on supplied factorization and period | kernel-only in the census; builds in CI |
| FIXED-SCALE-1 (`fixed-scale-skew/`) | `T(a,r,c) = (a ⊕ r ⊕ c₀, r, Sc)` with product-fair prior, readout (a, c₀): Γ_t = J₄/4 for t ≥ 1 (P-divisible), I(O_{t−1}; O_{t+1} \| O_t) = 1 bit, no common exact visible return; matched iid four-symbol shift agrees on every rooted two-time map, three-record TV distance 1/2 | [P] infinite model; [EC] tapes 3–9, matched control 3–7 | author-reported re-review ACCEPT at `c811e876`; reviewer identity unresolved |
| NATIVE-PADIC-1 (`native-padic-bridge/`) | for the integer-coefficient two-slice wave rule (any integer or 2-adic α), reduction mod 2^m commutes with every forward and inverse step; deeper digits never reach a fixed low-m readout; each fixed low-m factor has an exact common return, with no single period for all m; a non-native reversible bit1-to-bit0 kick breaks the reduction property | [EA]; [EC] 9 344 checks; [K] coefficient 1 only (`NativePadicReduction`; the inverse property of `waveUnstep` is not proved) | as FIXED-SCALE-1 |
| F2-1 (`f2-1-coherence-sourcing/`) | run 1 INCONCLUSIVE (void); run 2 INCONCLUSIVE (gap) for the thirteen screened rules; not a no-go. G★ item 2 of frozen A★ is refuted in part (ones-fixing class, kernel theorems in `PC1Controls`) | frozen records; [K] for the G★ correction | run-2 review author-reported |

### 1.2 Level preservation (A5-FEAS, #1049)

Paths under `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/`.

- **F1 (`A5-DEPENDENCY-AUDIT.md` §4.2; `CHECKPOINT-S5.md` §3) [EA], independently reviewed; [EC] at q = 4, 8.** A site map
  transfers deeper-digit information to a coarse readout exactly when it fails to preserve the digit levels, equivalently
  when it is not 1-Lipschitz for the 2-adic metric. Every additive, affine and integer-coefficient polynomial site map
  preserves the levels (integer coefficients, not integer values: x(x − 1)/2 fails). Linearity over the group whose
  quotients define the levels is sufficient for preservation when the levels are a fully invariant filtration; it is not
  necessary, and for product-coordinate levels it is not sufficient (B1, B2, FIXED-SCALE-1 are 𝔽₂-linear and transfer).
  The deciding property is whether the dynamics is a morphism of the level structure the readout uses: a property of the
  pair (dynamics, readout), reported as an observation, not proposed as a principle (§4.4).
- **W1 [EA], [EC].** The rounded rule R_q, x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q on representatives 0…q−1 (SM:294–298),
  sends a deeper digit to the low-digit readout in one step, at every level and every q = 2ⁿ. The dependence rests on the
  ordered representatives.
- **C1 (`CHECKPOINT-S4-C1.md`) [EC].** At q = 4, d = 3, L = 15, the ball family (4⁷ initial states): the linear (α = 3⁻¹,
  α = 1), affine and e2 polynomial rules show no multi-step downward dependence (0 non-constant classes, t ≤ 6); R_q, X-NL
  and S1 do, at odd t only (S1 none at t = 5). Source of the odd-t pattern not identified.
- **C2 (`CHECKPOINT-S4-C2.md`) [EC].** Access (TV criterion, threshold 0.1, matched control 0): R_q passes (143/1024 from
  t = 3, 371/2048 from t = 5); X-NL does not (≤ 1/16, scrambling-dominated); S1 does not (45/512). EL for R_q is present but
  flagged (MS3), and "EL's source in R_q is its linear leading part" (§3, qualification 2). R_q also shows SL (569 confined states,
  control 0). Real local conserved density: absent at every tested cell for all members and the control (F7).
- **RF void.** The record-formation test defined at C1 had a vacuous persistence clause (history TV is non-decreasing in t)
  and a non-discriminating C4 clause (the control already has 1 bit of memory). RF is not established for any member.
- **C3 (`CHECKPOINT-S4-C3.md`) [EA]/[P], not reviewed.** A family with cross-level transfer is not a projective system, so
  it defines no dynamics on ℤ₂^Λ as a limit; R_q's family extends at most to the archimedean integer limit RZ; EL is
  undefined (not false) on ℤ₂ under the present bridge readings; uncountability plays no role in the finite statement.
  Open: whether a continuous, non-compatible map on the profinite limit carries both an amplitude-type linear regime and
  cross-level coupling.
- **F3 (candidate).** "Deeper level" has two notions in the corpus: digit depth (profinite) and amplitude scale
  (archimedean). A model seeking both cross-level coupling and effective linearity must state which it uses.
- **§4.3 case table.** "Recursive uncountable nonlinear with cross-level interactions": no native construction on record;
  SLL open; "SUBSTATE-NL is deferred". NL-DEPTH is the first unit authorized on this case.
- **Verdict.** A5-FEAS returned INCONCLUSIVE on its own question (S5 §1).

### 1.3 The A5 outcome in the manuscripts

- `papers/Substratum.md` §3.1, (A5): "The update map is linear; for the alphabet ℤ/q this is equivalent to additivity of
  the update. A5 is a named conditional assumption, not a universal condition on the substratum: the results that use it
  state it as a hypothesis, and nonlinear updates are admissible." The Stage 2 dependency "[SM §4.1] Center independence +
  isotropy + A5 → wave equation" stands as a conditional input.
- `papers/Main.md` §3.3 (line 370): under A5, the coupling graph is state-independent; "a graph that differs between state
  classes requires a non-linear update". The posit ledger (line 740) lists A5 only through "(x) implies the bound of (ix) for
  G_φ^ref, and, under A5, for G_φ"; no ledger item asserts linearity. Ledger item (v), the hidden-sector mixing hypothesis,
  takes its numerical motivation from the rounded candidate of SM §4.2.
- Amendment AM-3 of the retirement (commit `36bd8890`, owner #1049 c.7305525683) keeps A5's definition as a named
  conditional assumption. The retirement execution record is
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-retire-1049-20261201/EXECUTION-RECORD.md`.
- Consequence for NL-DEPTH: a nonlinear site map is admissible; the linear lattice results (Main §3.2 Level two coherence,
  NATIVE-PADIC-1, Main:370) hold for the linear rule and are not transferred to a nonlinear one without proof.

### 1.4 Continuum sub-states (SUBSTATE-1, #1007 and #1014)

- `verification/programmes/substratum/continuous-substates/README.md` item 3 [P], not independently reviewed: on ℝ/ℤ the
  coarse digit is the most significant and carries from finer digits reach it, so sub-states influence the visible cell;
  on ℤ_p the coarse digit is the least significant and carries move only upward, so under congruence-compatible ℤ_p-linear
  dynamics higher digits cannot influence a lowest-digit readout. The free 1-D wave map's non-recurring part is unipotent
  (item 2). This is the archimedean/profinite contrast of F3, for one linear rule on two level structures.
- **Scope of the unipotence fact.** It is stated for the 1-D ring only. For the d = 3 rule with α = 1, the k = 0 mode obeys
  x(t+1) = 6x(t) − x(t−1), with λ = 3 ± 2√2, and modes near k = 0 have |L̂(k)| > 2, so the torus map has hyperbolic modes;
  A5-PHYS §5.1 records the same instability ("|λ| = 3 + 2√2 for a′ = 1, d = 3"). On ℝ/ℤ only integer stencils act, so the
  normalized α = 1/d of SM §4.1 has no ℝ/ℤ lift.
- **Worst-case depth on ℝ/ℤ.** For any update that adds site values, the top digit of a sum depends on the lowest digit of
  the truncation through a carry chain (x_{i−1} = 0.011…1, x_{i+1} = 2^{−N} give 0.100…0), so a worst-case
  factorization depth saturates at the first step. Digit readouts are not continuous on ℝ/ℤ, and ℝ/ℤ is not a profinite
  limit with these levels, so the compactness lemma of §1.1 does not apply there. Depth on ℝ/ℤ is meaningful only in a
  typical (prior-weighted) sense.
- `verification/programmes/substratum/substate1-1014-20261130/RESULT.md` (a sibling of `continuous-substates/`, not inside
  it; independent result review ACCEPT-WITH-NITS at `074cb7db`): NG-R, on the ℝ/ℤ lift of
  the wave map with a two-cell readout, every F-invariant energy of the stated additive class has constant visible part
  unless the visible cell evolves with no hidden influence; H-HAAR-SHELL and H-ACC REJECTED; H-DEC PARTIAL; under Haar
  measure the entropy of a k-bit readout of a continuum mode is k bits, unbounded in k.
- `verification/programmes/substratum/continuous-substates/substate1-20261130/` (ROOTED-INF) [P]: with bijectivity and a root-independent prior only, infinite hidden carriers
  realize the rooted families characterized there, dynamics-agnostic.

### 1.5 OI definitions the plan must use (`papers/Main.md`)

- **Memory.** (C4) history readback; the readback gap M_k = I(X_{<k}; X_{k+1} \| X_k); (C2) in two forms, C2-structural
  (a written record persists to readback; supplied by reversibility in every bijective realization) and C2-slow (τ_S ≪ τ_B);
  (C3) capacity log₂\|𝒞_H\| ≥ I*. Persistence alone does not supply (C4); in-window routing is also required (§1.3).
- **P-indivisibility and recurrence.** §2.3: a non-permutation Γ_s with an exact common return forces rooted-family
  P-indivisibility; rooted P-divisibility and memory are distinct (FIXED-SCALE-1).
- **Coherence.** §3.2 "Level two (specific, proved)": non-entanglement-breaking one-step coherence of the visible channel
  of the linear lattice realization under w < κ (Corollary 1, F₂ update, hidden sector initially uncorrelated and maximally
  mixed). Line 328: "Coherence preservation is a property of this realization, not an additional structural condition";
  (C1)–(C4) neither contain nor imply it; the swap dilation is entanglement-breaking. "Level three": coherent preparation and
  noncommuting interventions, supplied only by the five operational completion conditions of §3.4, none of which bare finite
  OI provides.
- **Information protection.** No definition in `papers/` (the only hits for "information protection", "protected record",
  "protected information" and "error-correct" there are holographic-code remarks in Structure:1089 and Substratum:243).
  The verification records do define one (§1.6): M-INACC-1's PROT-D and PROT-B, from QA's Lemma Q(iii). The plan adopts
  them for passive readouts and adds a separate sense, protection of coarse readouts from sub-resolution perturbations.
- **Representation equivalence.** §1.3 theorem statement (1) and (3): S ⇔ D ⇔ Q_fb on every finite horizon, and every
  finite stochastic law has a finite reversible realization. Consequence for controls: any finite-horizon visible law
  produced by a level model is also produced by some finite classical register model.

### 1.6 Related records bearing on the plan

- **SUBSTATE-BRIDGE-1 preserved results**
  (`verification/programmes/oi-qm/reconstruction/intervene-substate-results-20261113/NEW-RESULTS.md`; preservation
  establishes no claim): L1, site-fibred substates add no edge to G_φ; L4, an additive update's graph is state-independent on
  any abelian site groups; Q1, an infinite hidden carrier does not enlarge the induced operation class beyond a finite
  register; E2 single-POVM lemma; SLL (a non-site-fibred hidden factor such as a level-n variable of a block of 2ⁿ sites)
  open; N1 notes that such factors conflict with ledger item (viii).
- **M-INACC-1 and QA (protection; on `main`).** QA's Lemma Q
  (`verification/programmes/oi-qm/reconstruction/quarter-phase-native-20261107/DESIGN.md`, Node 6) [P]: for a symmetric
  coupling (k_ij = k_ji, k_ii = 0) and the linear step u′ = Ku − v, v′ = u over 𝔽₂, Q(u, v) = Σ u_i v_i is conserved, the
  form Q* of a transported functional is preserved, and (iii) under its preparation and registration premises P1 and P2
  every functional on active cells the observer can determine has Q* = 0. M-INACC-1
  (`verification/programmes/oi-qm/reconstruction/minacc-1-20261108/`; DESIGN §4.1) defines PROT-D(Π): for every protocol
  of a class Π, every tick and every record branch of positive probability, no linear functional on active cells with
  Q* = 1 is determined; PROT-B(Π): none is biased. Its result (`RESULT.md`; WIP / UNVERIFIED, model review only) is negative
  for the symmetric state-dependent gated rule G_σ under nonlinear transport, in both classes Π_A and Π_B: "No class is
  without an exposure"; "Composites cannot restore protection"; PROT-R is void because its linear-limit control is red.
  The scope is q = 2, spatial hidden cells, interventional protocols; nothing there concerns level towers.
- **#914 O-ACC/O-REC (off `main`, provenance only).** Branch `research/accrec-914-20261201`: Part A S-AFF (an affine map
  never makes a probe difference depend on a block) and S-COPY (copy-form bijections with Haar-class-preserving fibres hold no
  exact current-slice record at two consecutive ticks under a prior equivalent to product Haar; rests on O-P2G, model review
  only); Part B under AM1 NEGATIVE-SCOPED for the listed placements. The owner's #914 diagnostic of the failure is a
  separate unit (#914 c.7310538625).

## 2. What #1010's preregistered models and controls demand

| # | Demand (#1010 body) | Met on `main`? | Consequence for NL-DEPTH |
|-|-|-|-|
| D1 | Compactness → finite-stage factor; one finite bound over all times given a common exact period; Lean formalization of the assembly, compactness marked as an unproved bridge | assembly [K]; compactness [P] only | NL-DEPTH uses the lemma; it states it as [P] and does not call it formalized |
| D2 | Exact finite-word/joint statistics, one pinned hidden prior, invertibility, readback distinction, no reuse of inaccessible registers by definition | met for A, B1, B2, C, FIXED-SCALE-1, NATIVE-PADIC-1 | every NL-DEPTH law is computed from one pinned prior with invertibility checked |
| D3 | Profinite towers are totally disconnected; no continuous surjection onto connected U(1)/SU(2); solenoids are a separate class | stated (README) | no gauge-group claim from any level tower |
| D4 | Self-similar topology ≠ log-periodic signature; a signature needs a scale transformation, a nonzero coefficient and an independent prediction | stated; no signature on record | non-goal |
| D5 | Keep separate: finite visible resolution, finite discreteness scale, finite-horizon S⇔D⇔Q_fb, C4/readback, bounded area-law entropy, H-link/H-cust/A6, Bell/operational F2, gauge-action sourcing | stated | NL-DEPTH targets C4/readback, Level-two coherence and access only; the others are non-goals |
| D6 | A payoff cannot be "infinite sub-states remove a finite-cardinality obstruction"; it must survive classical, postselection and gauge-action countercontrols | FIXED-SCALE-1 has the classical countercontrol; no postselection or gauge-action countercontrol is defined in a reusable form | NL-DEPTH defines all three before any test (plan §6) |
| D7 | Stop: arbitrary scale-to-scale couplings or observer gates → REVISE/UNSOURCED | — | adopted as a label (plan §5) |
| D8 | Model B: no single fixed m accesses all levels | B1 at fixed m; B2/FIXED-SCALE-1 for all depths, non-native | the native analogue of the B2 property is an open question (plan Q3) |
| D9 | Model C: tower consistency, link prior, flat-gradient negative, Wilson vs squared, quantum-observation sourcing gate | met at levels 1–4 except sourcing | used as the gauge-action countercontrol fixture only |
| D10 | Next source test (FIXED-SCALE-1 section): can actual OI microdynamics implement a compatible level shift and persistent record with public observability while excluding a matched classical reference on a nonclassical or action-selecting experiment | not met | NL-DEPTH asks the level-interaction part; record formation stays with #914 |

## 3. What remains open

| Item | Status | Home |
|-|-|-|
| A native rule with cross-level interaction on a recursive (infinite-depth) carrier | none on record (§4.3 case table) | NL-DEPTH Q1 |
| Which level notion (digit / amplitude / product) a native interaction uses, and whether it has a limit | F3 candidate; C3 partial | NL-DEPTH Q1 |
| Growth of typical backflow depth with time for native rules on the amplitude carrier (worst-case depth saturates at once) | not on record | NL-DEPTH Q1, Q5 |
| Whether level interaction is the source of any effective linearity | C2 §3: R_q's EL is from its linear leading part; no positive mechanism on record | linearity itself: EMERGENT-LIN; attribution only: NL-DEPTH Q2a |
| Depth-attributable memory in a native rule; native unbounded-depth access with no common return | non-native only (B2, FIXED-SCALE-1) | NL-DEPTH Q3 |
| Level-two coherence for nonlinear or depth-hidden realizations | proved for the linear F₂ realization only (Main §3.2) | NL-DEPTH Q4 |
| Information protection | PROT-D/PROT-B defined for interventional protocols at q = 2 (M-INACC-1), negative for G_σ; no passive or level-tower form; no protection rate for sub-resolution noise | NL-DEPTH Q5 (PROT-D/PROT-B for passive readouts; typical-depth rate) |
| Persistent record formation, physical retention | RF void (A5-FEAS); #914 NEGATIVE-SCOPED (off `main`); #1032 open | #914, #1032 |
| F2 coherence sourcing, operational instruments | INCONCLUSIVE (gap); open | #914 |
| Compactness lemma in Lean; `waveUnstep` inverse property; infinite FIXED-SCALE-1 law in Lean | open | #1010 (not this unit) |
| Durable independent re-review of SUBSTATE-2 / F2-1 | open; blocks promotion | #1010 (not this unit) |
| SLL / hierarchical hidden factors | open | #1234 (NL-BELL), #1271 |
| Gauge-action selection | open (#1003) | #1694, #1003 |

## 4. Negative-claim search record (§A.19)

Each "not on record" or "no definition" statement above rests on these searches of `papers/`, `book/` and
`verification/` at the pin, followed by reading the hits:

- "information protection", "protected record", "protected information", "error-correct": in `papers/`, holographic
  remarks only; in `verification/`, M-INACC-1's DESIGN.md:89 ("hidden-information protection of QA") and its PROT-D and
  PROT-B, read in full for §1.6. Draft 1 reported the `papers/` result as if it covered `verification/`; corrected.
- "dither", "sub-resolution", "protection horizon": 0 files.
- "level interaction", "cross-level": 7 and 10 files; all in the A5-FEAS, theorem5-premise-ledger and SUBSTATE records read
  above; none states a native recursive interacting construction.
- "effective linearity", "emergent linearity": 10 and 3 files, all within the A5 programme and its bridge readings.
- "Lyapunov": hits in `papers/main_repro/` state that R_q's separation slopes are window-dependent diagnostics, not Lyapunov
  exponents; no backflow-rate result.
- "carry"/"carries" with digit or level: the SUBSTATE-1 README item 3 and A5-FEAS (m3); no rate statement.
- "SUBSTATE-NL": the A5-FEAS deferral notes only. "NL-DEPTH", "EMERGENT-LIN": 0 files.

## 5. Off-`main` references (§A.42 item 8)

| Reference | Used for | Class |
|-|-|-|
| #1010 comments 6632344224, 7310540086 | authorization, handoff record | provenance and authorization |
| Branch `research/substate-2-recursive-20261030` (closed PR #1011) | not read for any claim; its landed files are on `main` | provenance |
| Branch `research/accrec-914-20261201` (PR #1696) | coordination with #914 only; no NL-DEPTH claim uses its content | provenance |
| #914 comments 7309075191, 7310538625 | coordination | provenance |
| Commit `c811e876` and #1011 comment 6543745746 (author-reported re-review of FIXED-SCALE-1 and NATIVE-PADIC-1), cited through the on-`main` records | review status of those records only; no NL-DEPTH claim uses the review | provenance |
| #1198 review comments cited by M-INACC-1's RESULT.md | review status of M-INACC-1 only | provenance |
| EMERGENT-LIN's draft plan (not on GitHub at drafting) | the boundary in the plan's §9 and the definitions adopted by reference | coordination; the adopted definitions take effect only as frozen there |

No claim in this audit rests on content that is not on `main`.

## 6. Corrections in draft 2 (review findings)

| Finding | Correction |
|-|-|
| G1 | §1.4: worst-case depth saturates at once on ℝ/ℤ for adding rules; compactness does not apply there; §3 row restated for typical depth |
| G2 | §1.4: unipotence is a 1-D fact; the d = 3, α = 1 rule has hyperbolic modes (λ = 3 ± 2√2); α = 1/d has no ℝ/ℤ lift |
| G3 | §1.5, §1.6, §3, §4: M-INACC-1's PROT-D and PROT-B and QA's Lemma Q(iii) recorded with their status and negatives; the search record corrected |
| G4 | §3: the linearity row split between EMERGENT-LIN (linearity) and NL-DEPTH (attribution only) |
| G7 | §1.4: full path of `substate1-1014-20261130`; §5: `c811e876`, #1011 comment 6543745746 and the other provenance items added |
