# NL-ENERGY (#1049 with #1217): bounded research plan

**Standing.** Draft 1.1 (draft 1 plus the re-review nits N-1 to N-3; re-review verdict ACCEPT WITH NITS), for the owner's execution decision. Draft 0 received an
independent review with verdict REJECT, fixes text-only; §15 maps each finding to its change.
Model-written by the designated writer. Paper-first. Nothing here is run, adopted or authorized
beyond planning. The companion audit is `NE-AUDIT.md` (draft 1); its labels, line references
(`main` at `D` = `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`) and derivations W-1 to W-7 are used
unchanged.

## 0. Header

- **Authorization.** #1049 comment 7311092020 and #1217 comment 7311092695 (2026-12-01T12:24Z,
  `amaybaum`, coordinating session), quoted in the audit §1: planning only, Claude as writer, one
  independent review before the owner's execution approval, every computation listed for separate
  approval, independently justified provisional hypotheses allowed under §A.29. Minimal procedure:
  #914 comment 7310538625, "Minimize verification and procedural complexity."
- **Question (lane text).** "Can a reversible nonlinear rule carry a physically meaningful
  conserved energy, and can that energy select the complex structure without the linear wave
  lift?" The owner adds frequency and phase relations to "physically meaningful".
- **Goal link (§A.47).** Serves #1049 and #1217 (both Foundational). The unit decides, for the
  rules fixed in §4 and the criteria fixed in §2, (a) whether Main's posit class, with A5 withdrawn,
  admits a nonlinear reversible rule carrying an energy that meets the stated physical criteria,
  and (b) whether such an energy selects a complex structure without LIN and LIFT, and what it
  does at the null sector of NQ1 (#1211). It does not decide A5's status, adopt any premise or
  bear on the finite-horizon quantum representation. Execution is requested beside, not in place
  of, #914's ready units (OI–QM keeps the highest priority).
- **Writer.** Claude, as designated. EMERGENT-LIN and NL-DEPTH have the same writer on separate
  branches and files; no file is written by two units.
- **Default scope and the gated scope.** By default the unit studies the rules over finite
  alphabets (Q2R and the controls). Every step on the circle-group rule XY-OR uses the provisional
  hypothesis H-CIRC, which this plan scores as not independently justified (§3); those steps run
  only if the owner admits H-CIRC (owner question 1). They are marked **[gated: H-CIRC]**.
- **Proposed records, after approval only.** Branch `research/nl-energy-1049-20261201`; one guiding
  draft PR linked to #1049 and #1217 after the first scoped commit (§A.43); record directory
  `verification/programmes/substratum/nl-energy-1049-20261201/` with `PLAN.md`, `AUDIT.md`,
  `REPORT.md`, `REVIEWS.md`, and scripts only for computations approved under §8.

## 1. Starting point (audit §3, §5)

1. ENERGY-INV: the exact linear rule has no real finite-range additive conserved quantity beyond
   N at d = 2, 3 (class P); it covers that rule only.
2. COMPLEX-PHYS: at Λ-L, energy selects nothing (SEL-NONE against R- and H-descriptions; CX-OSC and
   N-OE); the selections are at Λ-C, modulo FP-2 or SF, and not supplied by OI's access.
3. COMPLEX-CARRIER-1: J_F is the unique ω-tamed complex structure commuting with the linear F
   (Theorem 1), conditional on LIN and LIFT; it fails on V_null (Proposition 3); exclusion needs
   stationarity and a quotient of static shifts (Proposition 5); for a nonlinear lift any J needs
   a chosen linearization, and the result depends on that choice (§4.6, Counterexample 10, open
   under H-PF-int).
4. A5 audit R9, R11: the wave form and the gauge chain need a supplied linear law; item 4 asks for
   a real conserved quantity of a candidate rule.
5. Writer's derivations (hand-checked by the plan review, to be re-derived): W-2 and, under a
   stated range restriction, W-1 give a negative answer to the strongest form of the second
   question; W-4 says Main's posit class contains a nonlinear rule with an exact local real energy
   (Q2R, q = 2), the ℤ/2 sector of an energy-reflection rule on U(1) (XY-OR) whose tangent map is
   the α = 1/d linear rule (W-5).

## 2. Definitions (fixed now)

### 2.1 Setting and scope conditions

- Sites ℤ^d or a torus (ℤ/L)^d with the multiset convention of SM:294; two-slice states
  s = (u, v) = (x(t−1), x(t)); the (xiii) form x(t+1) = F(x(t)) − x(t−1) over an abelian group 𝔾
  (ℤ/q, or U(1) under H-CIRC); centre-free (ledger (xi)), O_h-symmetric (E4). Such a map is a
  bijection for every F, and time reversal (u, v) ↦ (v, u) conjugates it to its inverse.
- **SC-NN (this unit's class restriction, not a ledger item).** F_i depends only on the six nearest
  neighbours, at every state. Ledger (x) fixes the nearest-neighbour range only for the reference
  class's graph G_φ^ref, and Main:370 allows a nonlinear rule a state-dependent graph; SC-NN is
  stronger and is carried by every result that uses it (W-1, P-2). All §4 rules satisfy it.
- **SC-LAT.** Results that need a triangle-free graph (W-1) hold on ℤ^d and on tori with L ≥ 4;
  results that need a bipartite graph (W-7, the decoupled copies, T4b(ii) exception (1)) hold on
  ℤ^d and on tori with even L. Q2R at d = 3 is non-trivial only for L ≥ 3 (audit W-4).
- **Observer-level linearity** (exact or approximate emergence of a linear law, readouts, target
  laws, preparation classes) is defined by EMERGENT-LIN (its plan §2, draft 1.1) and is used here
  unchanged where needed. This plan defines no observer-level linearity notion of its own.

### 2.2 Energy, conservation, locality

- **Density of range r, total, trivial densities, periodic families, Lemma P, conservation on all
  periodic configurations:** as ENERGY-INV PLAN §2.2, by reference (blob at `ea0c350b`, on
  `main`). Real-valued: values in ℝ, not ℤ/q.
- **Energy candidate.** A nontrivial real density whose total is conserved on every torus in the
  member's scope (T2). **Sector variant.** Conserved on a stated invariant set Γ only (as H-B's
  graph sector), labelled `-ON-Γ` and never merged with full-phase-space labels.
- **Near conservation** (bounded drift over a horizon) is reported, if at all, as numerical
  evidence and is never called an energy.
- **Locality.** Finite range r on two slices; on U(1), densities continuous in each argument.

### 2.3 Physical-meaning criteria (fixed now; evaluated only on an energy candidate)

T4a–T4d are ENERGY-INV's (PLAN §2.3, by reference), with T4d read for a nonlinear rule as
correspondence, at leading order in small two-slice differences, with SM:296's E at α = 1/d for
the rule's tangent map. Added here:

- **T4b(ii) exceptions, frozen before any result:** (1) on ℤ^d or even L, the split of one energy
  into the energies of the two decoupled bipartite copies of a second-order rule; (2) translation
  (momentum) charges; (3) the phase charge of T6. No other exception is admitted.
- **T4f, non-degeneracy.** The candidate is not, modulo trivial densities, a combination of
  number-type charges: site count, particle number or mass (as in H-B, where every particle has
  unit speed and kinetic energy equals mass), and momentum.
- **T6, phase relation.** A continuous 2π-periodic one-parameter group R_φ of maps that commutes
  with the rule, preserves the energy, is fixed by (rule, energy) up to orientation (not a chosen
  branch of an interpolation, Main:276), and on a set of states with nonempty interior (or the
  sector) acts so that the rule advances each R-orbit as a rotation R_ν. MET on an open set;
  `SECTOR-ONLY` if met only on a lower-dimensional invariant family (such as uniform states).
- **T5, frequency relation** (given T6). On every one-mode family (states whose R-orbit closure is
  a circle advanced by R_ν), energy E and phase charge N obey dE/dN = f(ν) for one function f,
  positive and increasing on the realized frequency band. Known answer for the linear lift:
  f(ν) = 2 sin ν (W-3; equivalently N-OE), increasing only on (0, π/2].
- T5 and T6 need a continuous carrier or a continuous observer-level description; on a finite
  alphabet they are NOT-EVALUATED unless a member's continuous version (§4, gated) supplies them.

### 2.4 Complex structures and selection

- **Kinds of J** (each label states its kind):
  - `LIN`: a linear map on the carrier, J² = −1, commuting with the rule;
  - `TAN`: J on the tangent space at an invariant set (fixed point, vacuum manifold), commuting with
    the tangent map: a derived linear structure, local in amplitude, and a chosen linearization in
    the sense of COMPLEX-CARRIER-1 §4.6;
  - `INT`: an element of the carrier's own symmetry group squaring to the group's "−1". On
    U(1) ⊂ ℂ it is z ↦ iz, which commutes with XY-OR; in z variables the step is
    z_i(t+1) = (h_i/|h_i|)² · conj z_i(t−1), antiholomorphic in the previous slice, so INT is a
    commuting group element on the torus, not a ℂ-linear structure for the step;
  - `KOOP`: a structure on observables (the Koopman or Λ-C level); not studied (Q4).
- **Taming.** ω(Jx, x) > 0 for x ≠ 0 with the standard ω, or with a stated invariant form ω′.
- **Energy criterion.** J commutes with the dynamics (or its tangent), and its orientation agrees
  with the phase advance of the dynamics where the energy increases with the phase charge
  (dE/dN > 0); for TAN this is Theorem 1's positive-energy orientation of the tangent map.
- **Selection.** SELECTED when the criterion singles out one J within the stated kind; and,
  following COMPLEX-PHYS, a criterion that holds identically for the real, complex and
  quaternionic descriptions selects nothing between them (SEL-NONE against that alternative).
- **Without the linear wave lift.** The construction uses neither LIN (global linearity of the rule
  or its lift) nor LIFT. TAN uses the rule's own derivative and is reported as `-TAN`: it is not
  counted as selection without linearization.

## 3. Hypotheses and scope conditions introduced for this unit (§A.29, "Introduce, then challenge")

None is a substratum posit, none is adopted, and each is carried into every conclusion that uses
it. Physical hypotheses start from the physical property, then the representation, then support at
three levels. Regularity and range conditions of a theorem are listed as scope conditions.

| Id | Physical property | Representation | Support: mathematical / physical / empirical | Status, use, challenge |
|-|-|-|-|-|
| H-CIRC | A site's local state is a phase: a continuous, periodic quantity with no smallest step | Site values in U(1) = ℝ/2πℤ, the compact abelian group containing every ℤ/q | Consistent; (xiii)'s form is defined on any abelian group / **Not independently justified** at the substratum: it departs from (xiii)'s finite-group clause, and OI's research target only allows a deeper dynamics that "need not be … finite" / None specific | Outside the authorization's "independently justified" provisional hypotheses as scored here. Used only if the owner admits it (owner question 1); every XY-OR step is gated on that answer. Without it the unit runs on Q2R and the controls |
| H-REFL | Each site's update leaves its interaction energy with its current neighbours unchanged (local, reversible energy exchange, as in microcanonical spin dynamics) | x_i(t+1) = 2Φ_i − x_i(t−1), reflection about the local field angle, with a single-harmonic pair energy (W-4) | Consistent (W-4) / Local energy conservation and time-reversal invariance are standard physical properties; the single harmonic is the lowest Fourier mode, and P-5 asks whether it is forced / General energy conservation is observed; no distinctive prediction is confirmed | A construction principle for the §4 candidates, not a posit; its ability to produce an energy is by construction and is not counted as physical justification; Q3 tests what is not built in. On ℤ/2 it needs no H-CIRC: Q2R is a literature rule with no parameter |

| Scope condition | Content | Used by |
|-|-|-|
| SC-NN | Global six-neighbour dependence (§2.1) | W-1, P-2 |
| SC-LAT | ℤ^d or L ≥ 4 (triangle-free); ℤ^d or even L (bipartite) | W-1, P-2; W-7, T4b(ii) exception (1) |
| SC-C3 | The drive is of class C³ on ℝ^N (a regularity condition of P-2, not a physical hypothesis); the piecewise case is a named gap | P-2 |

## 4. Rules (fixed now; no member is added, removed or adjusted after any result)

| Id | Rule | Independent motivation (stated before any test) | Role |
|-|-|-|-|
| LIN-q | Exact linear rule over ℤ/q (q = 2: drive h(n) = n mod 2) | Ledger (xiii) with additive F | Known-answer control (ENERGY-INV) |
| LIN-R | Real linear wave map, α = 1/d and abs(α) < 1/d | The linear lift | Known-answer control (COMPLEX-CARRIER Theorem 1, Propositions 3–5; N-OE) |
| HB | Round H-B lattice gas on its sector Γ | On record, kernel-checked | Definitional control for T4f and the sector variant |
| RELABEL | A site-wise non-affine relabelling of LIN-q (q ≥ 3) | — | Definitional control: must be flagged as a relabelling, not counted as a nonlinear rule |
| Q2R_d, d = 1, 2, 3 | x_i(t+1) = x_i(t−1) ⊕ [n_i(t) = d] over ℤ/2 | A literature rule (Pomeau 1984, Vichniac 1984) with no parameter; centre-free, nearest-neighbour, O_h-symmetric; H-REFL on ℤ/2 | d = 3: candidate inside Main's posit class (tori with even L ≥ 4, or ℤ³). d = 2: the literature case. d = 1: control (Q2R₁ = LIN at q = 2) |
| XY-OR_d, d = 1, 2, 3 **[gated: H-CIRC]** | x_i(t+1) = 2 arg Σ_{j∼i} e^{ix_j(t)} − x_i(t−1) on U(1); Φ := π/2 at zero field | H-REFL with the single-harmonic pair energy; no parameter. The zero-field convention was chosen knowing that it makes the ℤ/2 sector Q2R; energy conservation does not depend on it, non-triviality of that sector does (audit W-4) | Candidate under H-CIRC; d = 1 is a control (W-5: linear there) |

**Optional statistic, not a member (§8 C2).** TOT, the 128 totalistic centre-free drives
h: {0, …, 6} → ℤ/2 at d = 3. The two constant drives are degenerate (x(t+1) = c − x(t−1)) and are
excluded; the two parity drives are LIN or AFF and are labelled so; the remaining 124 nonaffine
drives are counted. It reports how many nonaffine drives in the class carry a degree-≤ 2 star
energy at the C1 windows, and where Q2R's count of independent densities falls in that
distribution. It changes no label, decision rule or headline, and it is not a guard against the
choice of Q2R.

The rounded rule R_q is excluded: its energy question belongs to Q-P3 (#873), and G3-W1 has
certified 47 classes. EMERGENT-LIN's members (T_os, FAIL, COND, MULTI) are not studied here.

## 5. Questions and decision rules (depth-first, in this order)

Every verdict is generated from the proofs or measurements named, only over green controls (§6),
and each verdict space includes UNDECIDED with the missing step named. A failed proof attempt is
recorded as UNDECIDED, never as a negative.

### Q1. Structural limits on a real carrier (paper)

- **P-1 (W-2).** Does a linear complex structure, commuting with a (xiii)-form map and tamed by ω,
  force the drive to be linear (no range or smoothness condition)? Extension P-1′: for every
  constant ω′ invariant under the map. Labels: PROVED (for the stated forms), REFUTED
  (counterexample), UNDECIDED.
- **P-2 (W-1).** Under SC-NN, (xi), SC-LAT (triangle-free) and SC-C3, does standard symplecticity
  force an affine drive, for scalar and K-component sites? Labels as P-1. A PROVED label is stated
  with SC-NN, never as a consequence of ledger (x).
- **P-3.** Confirm from the discrete-mechanics literature (Marsden–West) that a time-shift-invariant
  discrete Lagrangian yields no conserved energy by a Noether argument: CONFIRMED / NOT-CONFIRMED.
- **Consequence rule.** If P-1 is PROVED, every nonlinear member's `LIN` label is J-NONE (ω-tamed)
  without further work, and Q4 continues with TAN, INT and other forms only. If P-2 is PROVED, no
  nonlinear member satisfying its conditions is read as Hamiltonian for ω, and T6's phase charge is
  sought without a Noether route.

### Q2. Existence of an energy (paper first)

- **Q2R_d (and XY-OR_d, gated):** prove conservation of E (W-4), reversibility with the zero-field
  convention, and nontriviality modulo trivial densities, within SC-LAT. Labels per member: EXISTS
  (explicit, proved), EXISTS-ON-Γ, NOT-NONTRIVIAL (E is trivial; then the member is NONE-FOUND).
- **P-5 (hard to vary) [gated: H-CIRC].** Among smooth even pair energies W on U(1), does the
  reflection construction conserve energy for every neighbour configuration only for single-harmonic
  W (with m = 1 needed for a single-valued update)? PROVED / REFUTED / UNDECIDED. PROVED means
  H-REFL admits no adjustable variant within the class; REFUTED lists the variants, which are then
  out of scope (no member is added).

### Q3. Physical meaning (only on an energy found)

For each EXISTS member, evaluate T4a, T4b(i) and (ii), T4c, T4d, T4f, T6, T5, each MET / NOT-MET /
NOT-EVALUATED with its reason.
- T4a and T4c are automatic for a nontrivial finite-range density and are not counted as evidence.
- T4b(ii) is the discriminating test: further independent conserved densities beyond the frozen
  exceptions make it NOT-MET (the generalized-Gibbs ambiguity). On paper: identify the decoupled
  copies and attempt a proof of uniqueness in a stated class; computation C1 gives window evidence
  only, never a MET label.
- T4d: Q2R NOT-EVALUATED (no slowly varying states at q = 2), as ENERGY-INV's C-T4-1. XY-OR
  [gated]: W-6.
- T6, T5 [gated: H-CIRC]: test whether any R_φ beyond the global U(1) of each copy (W-7) meets the
  open-set requirement. The global shift advances only uniform states as rotations, so its expected
  label is SECTOR-ONLY; the test is whether a phase group on an open set exists at all (for example
  from invariant tori near the vacuum, reversible KAM: Sevryuk) or is excluded. On the uniform
  sector E(w) = −2dN cos w (W-7); T5 on an open set needs T6 MET there. Without H-CIRC, T5 and T6
  are NOT-EVALUATED for every member.

### Q4. Selection of J (paper)

- **Q4a (LIN):** from P-1, per nonlinear member.
- **Q4b (TAN) [gated: H-CIRC].** XY-OR_3 at an aligned vacuum has tangent map LIN-R at α = 1/d
  (W-5); the tangent energy (W-6) selects J_F off V_null by Theorem 1. This is a chosen
  linearization in the sense of COMPLEX-CARRIER-1 §4.6. Two choices are examined:
  - **Q4b-i, base point.** The exact global U(1) symmetry (W-7) makes every aligned vacuum
    equivalent, so the tangent J does not depend on which aligned vacuum is chosen. Label:
    BASE-POINT-REMOVED (proved by the symmetry) / NOT-REMOVED, stating which base points remain
    inequivalent (non-aligned stationary states, if any).
  - **Q4b-ii, dressing.** Does the conserved energy single out the bare tangent J over a dressed
    J′ for interacting stationary states (Counterexample 10), or does the answer again rest on
    H-PF-int? Labels: DRESSING-REMOVED (gem candidate, with proof) / DRESSING-REMAINS (H-PF-int
    carried) / UNDECIDED.
  - **Q4b-iii, null sector.** Do the exact symmetry orbits and the exact rotation solutions (W-7)
    account for all of V_null of the tangent map? Labels: NULL-ACCOUNTED (every direction of
    V_null is tangent to a symmetry orbit or to the uniform or per-copy rotation family),
    PARTIAL (name what remains), NOT-ACCOUNTED. These are physical motions of the rule; accounting
    for them is not excluding them. Proposition 5's exclusion (stationarity plus the quotient) and
    the unobservability of the shifts remain unit C's interface question and are not decided here.
- **Q4c (INT) [gated: H-CIRC].** Is the orientation of z ↦ iz selected by the energy? The
  conjugation x ↦ −x preserves rule and energy, so the expected answer is no (an analogue of
  COMPLEX-PHYS's transpose RT); the question is whether any further datum of (rule, energy) selects
  it. Labels: J-SEL-INT, AVAILABLE-ONLY (orientation unselected). Every INT label carries the flag
  RESTATES-FIELD (the structure is the carrier's, present because H-CIRC chose U(1)).
- **Q4d (C against H, optional; owner question 3) [gated: H-CIRC].** On a degenerate frequency
  eigenspace of XY-OR_3's tangent map, do the cubic terms of the rule commute with a right-H
  structure? COMPLEX-PHYS's AW-CPHYS-2 says the linear dynamics cannot exclude H. Labels:
  H-EXCLUDED-BY-NONLINEARITY / H-NOT-EXCLUDED / UNDECIDED, at TAN level only. Parked with a named
  gap if not reached.
- **KOOP** is not studied: COMPLEX-PHYS §6.3 (J_dyn available for any reversible map, undefined on
  ker A, which contains every conserved function) is the recorded answer, and the Λ-C continuous
  group question (COMPLEX-PHYS L-3) belongs to #914.

### Headline per member (first match)

1. **VOID**: a control it depends on failed.
2. **SCOPE-STOP**: a needed step is excluded (§12); stop and ask the owner. A gated step that is not
   admitted is not a scope stop: if H-CIRC is declined, the XY-OR members are labelled **NOT-RUN**
   and the unit continues on Q2R and the controls.
3. **CONFLICT**: a paper label contradicted by an exact computation; stop for review.
4. **ENERGY-AND-J**: EXISTS; T4a–T4d, T4f, T5, T6 MET; and a J SELECTED that is neither TAN nor
   flagged RESTATES-FIELD. Route (a), a LIN selection tamed by a non-standard invariant form (P-1′
   REFUTED), applies to no fixed member: LIN needs a vector-space carrier, whereas Q2R lives on ℤ/2,
   XY-OR on the torus U(1)^N, and LIN-R is a control. For the fixed members rung 4 is therefore
   reachable only through (b), an INT selection without the RESTATES-FIELD flag, which this plan does
   not expect; KOOP is excluded. Routed to the owner; not an
   identification and not adopted.
5. **ENERGY-AND-J-TAN**: as 4 with J selected at TAN only, stated with the Q4b-i, Q4b-ii and
   Q4b-iii labels.
6. **ENERGY-PHYSICAL-NO-PHASE**: EXISTS; T4a–T4d (or T4d NOT-EVALUATED with reason), T4b(ii) and
   T4f MET; T5 or T6 NOT-MET, SECTOR-ONLY or NOT-EVALUATED (each named). An INT selection flagged
   RESTATES-FIELD is reported beside this rung, never above it.
7. **ENERGY-MATHEMATICAL-ONLY**: EXISTS; T4b(ii) or T4f NOT-MET.
8. **NONE-FOUND** for the member, with the class searched.
9. **UNDECIDED**, the missing step named.

**Unit verdict.** The per-member headlines and the Q1 labels, stated together; no single sentence
summarizes them beyond what they say. "Positive" for the lane's first question means a member at
rung 4, 5 or 6; for the second question, rung 4 (rung 5 answers it only with linearization). Without
H-CIRC, Q2R can reach rung 6 at most, and the second question is answered only through Q1.

**Scope rule.** Every result is stated for its member, carrier, dimension, lattice (SC-LAT) and
hypotheses. A negative for these rules says nothing about other nonlinear rules; a positive for
Q2R says nothing about q > 2 except through XY-OR under H-CIRC.

**Productivity test (§A.31), fixed now.** A gem is: (a) P-1 or P-2 decided with proof, either way;
(b) a decided T4b(ii) label for Q2R_3, or a decided Q4b-ii or Q4b-iii label for XY-OR_3, with
proof; or (c) a hidden assumption exposed in a statement on `main`. Existence of an energy for Q2R
or XY-OR, and BASE-POINT-REMOVED (a direct consequence of the symmetry), are not gems by
themselves. Everything else is record-only; assumption-watch markers are recorded for
cross-propagation.

## 6. Controls (green before the labels they govern)

| Control | Known answer and source | Fails if | Voids |
|-|-|-|-|
| K-EINV | LIN-q at q = 2: T2 NONE-IN-CLASS at d = 2, 3 for every finite range (ENERGY-INV D1–D3), so the known answer for C1's own classes (degree-≤ 2 star densities; full functions on 2×1×1) is ABSENT. Read on C1's absence certificates. A presence found on a torus with L < 2r + 6 may be a wrap-around artefact (ENERGY-INV PLAN §4.2) and is CANDIDATE, confirmed or discarded on a larger torus before it counts | an absence certificate fails to be issued for LIN-q on a torus with L ≥ 2r + 6 (d = 2 at L = 8 and d = 3 at L = 8 for the range-1 star class), or a presence there is confirmed. If the d = 3, L = 8 runs are not approved, the d = 3 evidence is absence-only and every d = 3 presence stays CANDIDATE | every C1 and C2 label |
| K-Q2R | Q2R_3 conserves E (W-4, proved on paper first). Exact check: integer arithmetic on seeded random states (seed recorded), d = 3, L = 4 and L = 6, at least 10³ states each, 10² steps each. The same check applied to a broken variant (the drive h(n) = [n = 2]) must report a violation; if it reports none, the check cannot fail and K-Q2R is VOID-INEFFECTIVE | a Q2R state violates conservation, or the broken variant shows no violation | every Q2R label |
| K-D1 | Q2R₁ = LIN at q = 2 ([n = 1] = n mod 2); [gated] XY-OR_1 equals the linear α = 1 rule on U(1) off the zero-field set (W-5; 2 arg(e^{ix₁} + e^{ix₂}) = x₁ + x₂ mod 2π) | either identity fails on paper | Q2 and Q3 labels for the d ≥ 2 members of the same family (the rule has been misread) |
| K-CLIN | LIN-R: the per-mode relations agree with N-OE (COMPLEX-PHYS REPORT:478, on `main`: H = ½E(θ s⁻¹x, x) = θI with I = E/(2 sin θ)) and with Theorem 1's ω(J_F x, x) = E(s⁻¹x, x); the procedure returns J_F, SEL-NONE against H (AW-CPHYS-2), and INAPPLICABLE on V_null at α = 1/d (Proposition 3) | it "selects" J_F over the H-description, or returns J on V_null without a quotient | every Q4 label |
| K-HB | HB: mass and momentum are conserved on Γ only (`hexSubstratum_mass_not_conserved_off_sector`); T4f classifies them as number-type | the definitions call H-B's mass an energy | T4f and every `-ON-Γ` label |
| K-RELABEL | RELABEL is conjugate to LIN-q by a site-wise bijection | the definitions count it as a nonlinear energy-carrying rule | Q2 labels |

A control that fails, or that only restates the formula it checks, voids the labels it governs
(§A.21).

## 7. Paper work, in order

1. Sources read first-hand before first use (CK-C): Pomeau (J. Phys. A 17, 1984), Vichniac
   (Physica D 10, 1984), Herrmann (J. Stat. Phys. 45, 1986), Takesue (PRL 59, 1987; J. Stat. Phys.
   56, 1989), Marsden–West (Acta Numerica 10, 2001); if H-CIRC is admitted, also Creutz (Phys. Rev.
   D 36, 1987) on over-relaxation and Sevryuk (LNM 1211, 1986) or Lamb–Roberts (Physica D 112,
   1998) on reversible systems. Bibliographic details are confirmed at CK-C; no step rests on an
   unread source.
2. P-1, P-2, P-3 (Q1).
3. W-4 for Q2R and K-D1; [gated] P-5 and the identification of Q2R as XY-OR's ℤ/2 sector.
4. T4 on Q2R_3; the copies and the T4b(ii) uniqueness attempt; [gated] T4 on XY-OR_3 with W-6.
5. [gated] W-7, T6, T5 on XY-OR_3.
6. [gated] Q4b (i, ii, iii), Q4c; Q4d only if in scope.

Each step is pressure-tested at its weakest point before its label is assigned (§10).

## 8. Computation, stated separately for later approval (none is authorized by this plan)

| Id | Content | Size and cost | Layer |
|-|-|-|-|
| C1 | (a) K-Q2R: seeded random-state conservation check of Q2R_3 and its broken variant, d = 3, L = 4 (64 sites) and L = 6 (216 sites), 10³ states × 10² steps each. (b) Conserved-density certificate (ENERGY-INV's E1 method, rank mod a large prime, integer arithmetic) for Q2R_2, Q2R_3 and LIN-q (q = 2): multilinear densities of degree ≤ 2 on the two-slice star (14 binary variables, 106 unknowns) and full functions on 2×1×1 windows (16 unknowns); tori with even L, L = 4, 6 and 8 (d = 3), L = 4, 6, 8 (d = 2), at least 4 sampled equations per unknown. At d = 3, L = 8 (512 sites) is included for LIN-q and Q2R_3 so that K-EINV can fail at d = 3 (L ≥ 2r + 6 = 8 for the range-1 star class) and a Q2R_3 presence can be confirmed there rather than staying CANDIDATE; equations are sampled, states are not enumerated | Local, standard library, minutes (the d = 3, L = 8 runs sample equations only) | Exact; window evidence for T4b(ii), never promoted |
| C2 (optional statistic) | TOT: C1(b)'s star class for the 124 nonaffine totalistic drives at d = 3, L = 4, with the 2 parity drives as LIN or AFF and the 2 constant drives excluded | Local, minutes | Exact; a distribution only; no label depends on it |
| C3 [gated: H-CIRC] | XY-OR_3 on even L ≤ 16 (4096 sites), 10⁴ steps, three seeds: energy drift at round-off level as a check of the proof's implementation; shell-energy histograms for T4b(i) | Local, floating point, minutes | Numerical evidence only; it certifies nothing |
| C4 (optional) | Cycle census of Q2R_2 at L = 4 (16 sites, 2^32 two-slice states, or 2^16 per decoupled copy), by energy shell, for T4b(i) counting entropies. Q2R_3 has no exhaustively enumerable non-trivial torus (L = 2 is vacuous, L = 4 has 2^128 states) | Per-copy enumeration: 2^16 states, seconds; full enumeration: 2^32 states, about an hour locally in compiled code, so it is proposed only per copy | Exact |

No CI dispatch. Scripts would be committed before their outputs, with seeds and digests recorded.

## 9. Invariants and checkpoints (§A.41)

| Invariant | Checkpoint |
|-|-|
| Delta review applied; owner's execution decision and the answer on H-CIRC quoted with author and time | CK-A, before the first execution commit |
| Sources read before first use | CK-C, in the execution's first record |
| Controls of §6 green, committed before the labels they govern | CK-D, by commit order |
| Exact arithmetic for C1, C2, C4; C3 labelled numerical | CK-E, in the report |
| One independent non-author result review before any landing request | CK-H |

## 10. Disclosures and skepticism (§A.31)

- **Prior knowledge.** The writer derived W-1 to W-7 while drafting and knows the Q2R literature.
  The members were fixed knowing that they conserve an energy by construction; the tests that can
  fail are T4b(ii), T4f, T5, T6, P-5 and the Q4 labels, not existence.
- **Choices made with knowledge of the target.** The zero-field convention Φ := π/2 was chosen so
  that XY-OR's ℤ/2 sector is Q2R; only non-triviality of that sector depends on it. The global
  six-neighbour restriction SC-NN is this unit's, not the ledger's.
- **F1, "the posit class supports a nonlinear rule with an exact local energy".** Pressure: the
  energy is built in (H-REFL); q = 2 admits no frequency or correspondence test; T4b(ii) may fail
  (the copies are excepted in advance, any further invariant is not); Q2R at d = 3 is non-trivial
  only on L ≥ 3 and its copy structure needs even L.
- **F2, "XY-OR's tangent map is the α = 1/d rule".** Pressure: this is a statement about the
  derivative at a vacuum, not an observer-level law; whether small-gradient states stay small
  (U(1) fields in d ≥ 2 carry vortices and the zero-field set is singular) is EMERGENT-LIN's
  question and is not claimed here; H-CIRC is not independently justified; no finite-q member
  between 2 and ∞ conserves the energy exactly.
- **F3, "the null directions are exact symmetries".** Pressure: a symmetry of the dynamics is not
  an unobservability of the mode by an observer, and the rotation solutions are motions of the
  rule, not excluded states; hence the label NULL-ACCOUNTED, not an exclusion. The bounded
  rotations exist only on a compact carrier.
- **F4, "INT supplies J".** Pressure: it is the carrier's structure, present because H-CIRC chose
  U(1); it is not ℂ-linear for the step; its orientation is not fixed by the energy (expected).
- **F5, "U(1) removes the linearization choice".** Pressure: it removes the base-point choice among
  aligned vacua only; the dressing choice of Counterexample 10 is untouched by W-1 to W-7.
- **P-1 and P-2.** If they stand they are favourable to clarity and unfavourable to the lane's
  strongest reading; their weakest steps (the taming argument at u = 0; SC-NN, triangle-freeness
  and smoothness for P-2) are re-derived independently in the result review.
- **Fixed point.** Passes continue until three consecutive passes produce no NEW finding.

## 11. Coordination

| Thread | Boundary | What passes |
|-|-|-|
| #914 OI–QM (highest priority) | No induced theory, access, records or Λ-C group question | Q4 labels as inputs to KF-C; KOOP and L-3 stay there |
| EMERGENT-LIN (#1049; draft 1.1 on PR #1698, approved for execution with Q5 at c.7311650340; owns observer-level linearity definitions) | No emergence claim; W-5 is a tangent-map statement labelled TAN; Q5b (COND) stays with EMERGENT-LIN | Its §4 fixes members and admits none after a result, so adding Q2R or XY-OR needs an owner-authorized amendment of that plan; the owner deferred this pending the NL-ENERGY review. Any finding bearing on COND is reported there |
| NL-DEPTH (#1010) | Recursive levels and digit depth not touched | None expected |
| BORN-SEL (#1059, part (b)) | T4b's shell counting tests thermal role only and selects no measure | Any energy found, as a conserved quantity for its measure question |
| #1694 OI-GAUGE-UNIFICATION | Symmetries are used, not interpreted as gauge | [gated] XY-OR's U(1) per copy and its relation to SM:96's uniform translation gauge |
| #873 Q-P3, G3-W1 | R_q excluded; no gravitational coupling analysed (#1169 restriction) | Any energy passing T4, reported for H-count's counting step as input only |
| POSIT-MIN (#1480) | No posit classification here | P-1 and P-2's consumption of (xi), (xiii), SC-NN and SC-LAT, and the gap between SC-NN and ledger (x); H-CIRC's departure from (xiii)'s finite clause |
| #1217 / #1049 completed units, COMPLEX-PHYS, COMPLEX-CARRIER-1 §4.6, F-SLICE-HZM | Cited, not redone | Q4b against Proposition 5, Counterexample 10, H-PF-int and unit C's T1a, T2a |
| NL-HYD (#1071) | H-B used as a definitional control only | None |

## 12. Non-goals

- No change to A5, the posit ledger or any premise; H-CIRC and H-REFL are not adopted; no quantity
  is identified with physical energy.
- No manuscript, Lean, census or registry change; findings that bear on text (audit A-4, A-5) are
  recorded for a separately authorized unit.
- No energy search on R_q (Q-P3); no observer-level linearity claim (EMERGENT-LIN); no edit of
  EMERGENT-LIN's plan; no gravitational mechanism; no measure selection; no Λ-C or Koopman
  reconstruction.
- No rule beyond §4 and no tuning; no universal claim from these members.

## 13. Review, approval and stop conditions

- **Plan review.** Draft 0's independent review (REJECT, text-only) is applied here (§15); a delta
  review of the changed text follows; then the owner's execution decision and, separately, a
  decision on each computation.
- **Result review.** One independent non-author review before any landing request.
- **Stop conditions.** A failed control voids what §6 lists; a provenance anomaly stops all work
  (§A.26); a step that needs a new premise, a manuscript change or an unapproved computation stops and
  goes to the owner. A gated hypothesis not admitted stops nothing: its steps and members are
  NOT-RUN.
- **Owner questions.**
  1. Is H-CIRC admitted as a provisional hypothesis although this plan scores it as not
     independently justified? If not, every [gated] step is dropped and the unit runs on Q2R and
     the controls (the default).
  2. Are T4f, T5, T6, the frozen T4b(ii) exceptions and the scope conditions SC-NN, SC-LAT, SC-C3
     accepted as stated?
  3. Is Q4d in scope or parked?
  4. Which of C1–C4 are approved?
  5. Does Q-P3 keep R_q's energy question after A5's withdrawal?
  6. After this review: should EMERGENT-LIN's plan be amended to add Q2R or XY-OR (the owner's
     deferred decision at c.7311650340)?

## 14. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| #1049 c.7311092020, #1217 c.7311092695, #914 c.7310538625, #1049 c.7311650340 | Authorization, procedure, EMERGENT-LIN status | Provenance of authority |
| #873 c.7123396974 (Q-P3) | Exclusion of R_q | Provenance; no conclusion rests on it |
| EMERGENT-LIN plan draft 1.1, PR #1698 head `f072db0f` (not on `main`) | Definitions owner; §11 boundary | Provenance; its definitions are used only as that plan stands when the dependent step runs |
| External literature (§7 item 1) | Q2R history, discrete Noether, reversible systems, over-relaxation | External support, confirmed at CK-C before use |

## 15. Disposition of the review findings (draft 0 → draft 1; re-review nits → draft 1.1)

| Finding | Disposition | Where |
|-|-|-|
| 1 (blocker): K-Q2R and C4 vacuous at L = 2 | Accepted. K-Q2R is now the paper proof plus an exact check on seeded random states at d = 3, L = 4 and 6, with a broken variant (h(n) = [n = 2]) that must show a violation, or the control is VOID-INEFFECTIVE. C4 moves to Q2R_2 at L = 4 (per copy, 2^16 states; full 2^32 stated with its cost) and states that Q2R_3 has no enumerable non-trivial torus | §6 K-Q2R; §8 C1, C4; audit §5 W-4 |
| 2: W-1 uses more than (x); L = 3 triangles; bipartiteness | Accepted. SC-NN named as this unit's restriction and kept apart from ledger (x) (Main:370); SC-LAT scopes W-1/P-2 to ℤ^d or L ≥ 4 and W-7, the copies and T4b(ii) exception (1) to ℤ^d or even L | §2.1, §2.3, §3, Q1, §10; audit §4, §5, A-5 |
| 3: COMPLEX-CARRIER-1 §4.6 omitted | Accepted. Added to the audit with Counterexample 10 and H-PF-int; Q4b split into base point (removed by the U(1) symmetry, not a gem), dressing (open question, gem candidate) and null sector | Q4b; §10 F5; audit §3.3 |
| 4: NULL-EXCLUDED-BY-SYMMETRY | Accepted. Now NULL-ACCOUNTED / PARTIAL / NOT-ACCOUNTED; exclusion stays unit C's interface question | Q4b-iii; §10 F3 |
| 5: H-CIRC, H-SMOOTH, zero-field convention | Accepted. Q2R-only is the default; every XY-OR step is marked [gated: H-CIRC] and runs only on owner question 1; H-SMOOTH becomes the regularity condition SC-C3; the convention is disclosed with what depends on it | §0, §3, §4, §5, §7, §8, §10, §13 |
| 6: TOT is a statistic | Accepted. Moved out of the members and described as an optional statistic changing no label; constant drives excluded, parity drives labelled, 124 nonaffine drives counted | §4, §8 C2 |
| 7: rung 4 unreachable | Accepted. KOOP removed; an INT selection flagged RESTATES-FIELD cannot reach rung 4 and is reported beside rung 6; rung 4's two remaining routes are stated, with the expectation that neither is reached | §5 headline |
| 8: controls | Accepted. K-EINV's known answer ABSENT for C1's classes, absence certificates, wrap-around presences CANDIDATE; K-CLIN cites N-OE; K-D1 cites Q2R₁ = LIN | §6 |
| 9: coordination | Accepted. EMERGENT-LIN draft 1.1, approved with Q5; adding Q2R or XY-OR needs an amendment of that plan; the owner deferred it (c.7311650340, read and quoted) | §11, §13 question 6, §14; audit §1, §2, A-3 |
| 10: nits | Accepted. Ledger (iii) wording, (ii) absence and (x)'s scope corrected; A-4 anchored; the Pomeau hit reported; INT's meaning stated | §2.4; audit §4, A-4 |
| N-1 (re-review): K-EINV could fail only at d = 2 | Applied. C1(b) adds LIN-q and Q2R_3 at d = 3, L = 8, with sampled equations only; K-EINV's failure clause names d = 3, L = 8; if those runs are not approved, the d = 3 evidence is absence-only and d = 3 presences stay CANDIDATE | §6 K-EINV; §8 C1 |
| N-2 (re-review): rung 4 route (a) applies to no member | Applied. The headline states that route (a) needs a vector-space carrier and applies to no fixed member, so rung 4 is reachable only through route (b) | §5 headline |
| N-3 (re-review): SCOPE-STOP against the default | Applied. A gated step not admitted is not a scope stop; if H-CIRC is declined the XY-OR members are NOT-RUN and the unit continues; the stop conditions are aligned | §5 headline rung 2; §13 |
