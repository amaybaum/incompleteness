# NL-ENERGY (#1049 with #1217): starting-point audit

**Standing.** Draft 1, companion to `NE-PLAN.md` draft 1. Draft 0 received an independent review
with verdict REJECT, fixes text-only; draft 1 applies them, and §7 maps each finding to its change.
Model-written by the designated writer for a delta review and then the owner's execution decision.
Read-only: source reading on `main` and GitHub reads only; no computation, commit, push or GitHub
write. Nothing here is established on `main` (§A.46 item 1), and no premise is adopted, weakened or
proposed (§A.50 item 6).

- **Snapshot `D`.** `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (merge of #1693,
  2026-12-01). `Main:n`, `SM:n`, `GR:n` are lines of `papers/Main.md`, `papers/SM.md`,
  `papers/GR.md` at `D`. AGENTS.md is read at `D`: §A.29 no longer lists linearity (A5) among the
  substratum posits, and "Introduce, then challenge" carries the physical-first requirement with
  three support levels (mathematical, physical, empirical).
- **Labels.** [P] read on `main` at `D`; [K] kernel-checked statement read on `main`; [G] GitHub
  record read through the REST API; [W] the writer's derivation, hand-checked by the independent
  plan review and still to be re-derived in execution before any label uses it.

## 1. Authority and writer

- **Owner authorization** [G]: #1049 comment 7311092020 and #1217 comment 7311092695 (both
  2026-12-01T12:24Z, posted from `amaybaum` by the coordinating session). The owner's own words
  quoted there are "Ok let's add another 4". The lane text, quoted from the record: "NL-ENERGY
  (#1049 with #1217), including the COMPLEX-CARRIER question: can a reversible nonlinear rule
  carry a physically meaningful conserved energy, and can that energy select the complex
  structure without the linear wave lift?" Conditions in the same record: planning only, Claude as
  writer; "Each plan gets one independent review and then comes to the owner for execution
  approval; any computation is listed for separate approval. Independently justified provisional
  hypotheses are allowed under §A.29. OI–QM reconstruction keeps the highest priority."
- **Antecedent** [G]: #914 comment 7310538625 (2026-12-01T12:01:54Z) queues NL-ENERGY "(#1049,
  with #1217)" and carries the owner's "Allow independently justified provisional hypotheses
  under §A.29. Minimize verification and procedural complexity." The plan's minimal procedure
  rests on that sentence.
- **Later owner decision** [G]: #1049 comment 7311650340 (2026-12-01T12:47:26Z), owner's words:
  "Execute EMERGENT-LIN at the reviewed plan, accepting … Q5 and C1 after the paper derivations.
  Defer adding Q2R and XY-OR pending the NL-ENERGY review."
- **Finding A-1 (record form).** The lane definitions are the coordinator's text; the owner's
  quoted words are only the go-ahead. Nothing in this plan relies on a reading broader than the
  lane text (§A.51: no permission inferred beyond the instruction).

## 2. The Issues, their planning blocks and the neighbouring units [G]

| Issue | Planning block at read time (2026-12-01) | Observation |
|-|-|-|
| #1049 "Linear vs affine microscopic dynamics: what selects A5?" | Tier Foundational, ready. Authorization: "execution (paper-only), two units of the next research wave, shared with #1217 (#1169 c.7189139613 item 2): unit A, the Theorem 5 premise ledger; unit C, physical sourcing of H-ZM and the SM:811 energy". Writers `writer-t5-ledger`, `writer-hzm-energy` on 26 Nov branches | Stale. Units A and C are complete and preserved on `main` (`verification/programmes/oi-qm/reconstruction/theorem5-premise-ledger-20261126/`, `verification/programmes/substratum/hzm-energy-sourcing-20261126/`, accepted at #1169 c.7190274734); their branches are absent from `origin`. The block does not record the A5 feasibility verdict, A5's withdrawal (#1049 c.7302596688), the retirement (#1049 c.7306540086), EMERGENT-LIN or NL-ENERGY. The body's "A5 remains an explicit assumption of OI's selected lattice model" is superseded: A5 is a named conditional assumption, not a premise (Main:370, Main:740; c.7306540086) |
| #1217 "COMPLEX-CARRIER-1 …" | Tier Foundational (owner-confirmed), ready; the same two 26 Nov units and writers | Stale in the same way; it also does not record COMPLEX-PHYS (#1683, accepted at #914 c.7287788745, preserved on `main`) |

- **Writer conflict: none.** The 26 Nov units have landed and no longer write; NL-ENERGY is a new
  unit on a new branch with its own files. Updating either block is planning maintenance for the
  coordinator or owner (§A.45 rule 3), not for this unit, which makes no GitHub write.
- **Content overlaps (resolved in the plan by exclusion):**
  - **Q-P3 (#873 c.7123396974, paper-only planning, writer "to be named")** owns the conserved
    real energy of "the selected d = 3 rule (the rounded bijection of `SM:294`)". G3-W1
    (`verification/programmes/gravity/drafts/g3-w1-20261120/RESULT.md`) certifies 47 classes
    trivial for R_q. NL-ENERGY makes no energy search on R_q.
  - **EMERGENT-LIN** is draft 1.1 on PR #1698 (head `f072db0f`), re-review ACCEPT WITH NITS, and
    approved for execution with Q5 (c.7311650340). Its §4 fixes its members now and admits none
    after a result; its non-goals include "No conserved-energy search (NL-ENERGY)". Its Q5b (exact
    conservation of the flux Σ(x(t) − x(t−1)), class COND) therefore stays with EMERGENT-LIN.
    Adding Q2R or XY-OR to EMERGENT-LIN needs an owner-authorized amendment of that plan; the owner
    deferred it pending this review.
  - **Unit C (T3, SM:811 energy)** decided the linear-lift energy's positivity status; NL-ENERGY
    cites it and does not redo it.

## 3. The four starting items, checked against their scope on `main` (§A.19)

### 3.1 ENERGY-INV (#873)

Record: `verification/programmes/gravity/energy-inv-873-20261130/` (VERDICT-S5.md, PRESERVATION.md);
owner-accepted at `cc826415` (#873 c.7289372272) [P].

- **What it proves.** For the exact linear rule F(u, v) = (v, Av − u), A = αΣ_j(T_j + T_j⁻¹),
  nearest-neighbour, α a unit mod q, at d = 3 (class P) and d = 2: no real-valued density of any
  finite range on the full phase space, translation-invariant or periodic under a finite-index
  sublattice, has a total conserved on all tori beyond constants and coboundaries (T2
  NONE-IN-CLASS; headline MOD-Q-ONLY). Mod-q invariants E, Q_B, P_C exist with mod-q currents (T1).
  The d = 1, α² ≡ 1 control class is EXISTS-MATHEMATICAL-ONLY (many independent invariants; T4b
  not met).
- **Scope, as the record states it.** "It is not a general impossibility" (VERDICT-S5 §3). Out of
  scope: unbounded range, sector-only invariants, other couplings, α not a unit, other site
  identifications, the rounded rule, d = 1 with α² ≢ 1.
- **Check of the brief's wording.** "No finite-range additive energy exists for the exact linear
  rule in 2D and 3D nearest-neighbour; it covers only that rule": correct, with the qualifiers
  *real-valued*, *beyond the site count*, *α a unit mod q*, *on the full phase space*. Mod-q
  invariants do exist.
- **Use here.** The known answer for the plan's control K-EINV, and the source of the T1–T4
  vocabulary, which ENERGY-INV offered as a shared standard (its PLAN §8).

### 3.2 COMPLEX-PHYS (#1217)

Record: `verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/` (REPORT.md §11,
PRESERVATION.md); accepted by the owner at `b5cd7e72` (#914 c.7287788745) [P].

- **Verdict.** SELECTED-MODULO at Λ-C, three-fold way: observability of energy (Σ_EOBS, a
  published theorem, set eligible at PARTIAL through finite dimension FP-2) and local tomography
  with same-theory composition (Σ_COMP, modulo SF). At Λ-L (OI's lift), J_F is available
  (Theorem 1) and no frozen candidate selects it. CX-OSC is SEL-NONE by K-OSC (c) (REPORT:357): a
  clause built from (F, ω, E) holds identically for the real, complex and quaternionic
  descriptions. Node N-OE (REPORT:478) gives H = ½E(θ(A)s(A)⁻¹x, x), so the Λ-L reading of
  energy observability has the same content as CX-OSC and is also SEL-NONE. Neither selecting
  principle is supplied by the present access (CX-EOBS NOT-SUPPLIED; CX-COMP OPEN).
- **Markers.** AW-CPHYS-1: OI's lift supplies only a dynamics-defined complex structure, undefined
  on its null sector; AW-CPHYS-2: at Λ-L no clause built from the dynamics excludes the
  quaternionic description, because F and e^{tΘ} lie in G_H (REPORT:309).
- **Check of the brief's wording.** "J is selected only under additional assumptions": correct;
  sharper: at Λ-L energy selects nothing over the alternatives (SEL-NONE), and the only selections
  are at Λ-C, modulo FP-2 or SF, and not supplied by OI's present access.

### 3.3 #1217 and COMPLEX-CARRIER-1: J from the real lift

Record: `verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md` [P].

- **Theorem 1 (finite carrier, A symmetric).** E positive definite ⇔ a complex structure J commuting
  with F and tamed by ω exists; then J = J_F = (1 − A²/4)^{−1/2}(F − A/2), unique. Uniqueness needs
  F-commutation and taming by ω with its sign (§2.3); positivity of E is not an extra hypothesis.
- **Proposition 3.** No such J on the null sector V_null = V_0 ⊕ V_π at α = 1/d. **Proposition 5.**
  Excluding V_null needs the stationarity constraint w = 0 and the quotient of the static E-null
  subspace (declaring constant and staggered static shifts unobservable).
- **§4.6, "Interacting (nonlinear) case: named gap".** Quoted: "For a nonlinear lift … there is no
  dynamics-defined J without a chosen linearization. Counterexample 10 shows that the result
  depends on that choice." Counterexample 10 (§4.4): for a state stationary under a dressed map
  F′ with frequency θ′ ≠ θ, the bare J_θ does not survive (the stabilizer in the bare U(n_b) is
  O(n_b)), and the alternative, the dressed J′ = ⊕_b J_{θ_b}, is unique for F′ but changes the
  symmetry. The named open hypothesis is **H-PF-int**: "the interacting stationary state's
  two-point function is stationary under one custodially scalar linear map, whose J is used." §4.7
  lists the interacting case as open under H-PF-int.
- **Conditions table (§5).** LIN: "The lift is linear, by A5 or by the lift-level linearity of
  POSIT-MIN D1(b) (SM:224, SM:240)", a conditional input on every result; LIFT: "Not claimed";
  b = 0 is not needed for Theorems 1, 1Z or Counterexample 10.
- **Check of the brief's wording.** "J comes from the real lift of the wave dynamics, which is now
  A5-conditional": correct but incomplete. J is conditional on LIN, which A5 supplies (A5 is now a
  named conditional assumption, Main:370) or which an observer-level linear law supplies (the
  closure posit the A5 audit's F1 names; EMERGENT-LIN's NL5). LIFT is a further condition. For a
  nonlinear rule, §4.6 adds that any J needs a chosen linearization. A5's withdrawal makes LIN an
  open input, not a false one.
- **Bearing on the plan.** The plan's TAN route (a J from the tangent map at an aligned vacuum of
  XY-OR) is a chosen linearization in §4.6's sense. Two choices are distinct:
  - the **base point**: which vacuum, and which linear map about it;
  - the **dressing**: bare tangent frequencies against the effective frequencies under which an
    interacting state is stationary (Counterexample 10).
  XY-OR's exact global U(1) symmetry makes every aligned vacuum equivalent (W-7), which removes the
  base-point choice among aligned vacua by symmetry. Nothing in W-1 to W-7 bears on the dressing
  choice; whether the conserved energy removes it, or the result again depends on H-PF-int, is a
  plan question (Q4b-ii), not a finding here.

### 3.4 The A5 dependency audit, rows R9 and R11

Record: `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/
A5-DEPENDENCY-AUDIT.md` [P] (frozen; the A5 retirement at `c38d3162` changed manuscripts only).

- **R9.** The wave-form lemma (SM:224) and Substratum's Stage 2(b): A5 enters directly, selecting
  f = αΣx_j; label I (no substratum-level selection for non-affine rules); under the bridge the
  scalar linear members do not supply α = 1/d either (A5-PHYS §5.1, AW-A5PHYS-1). At `D`, SM:224
  states the lemma for "the center-free isotropic linear rule" and SM:240 states A5 as a hypothesis
  of the selected model.
- **R11.** The multi-component update and gauge chain: label N — "for a non-affine rule no
  derivation of the observer-level linear multi-component update or of su(3) ⊕ su(2) ⊕ u(1) is on
  record"; finding F1: the observer-level route consumes an exact memoryless second-order linear
  closure (emergent physical linearity), not Koopman linearity.
- **Relevance.** Both rows mark where a nonlinear rule would have to supply the wave form and its
  normalization. The audit's open item 3 asks for "a non-affine rule, not defined as a rounding of
  the linear rule, that reproduces the d = 3 massless isotropic wave at leading order under the
  declared bridge rule"; its item 4 (statistical and thermodynamic layer) asks for "a proof, for
  the candidate rule, of a real conserved quantity and of the mixing or shell-sampling property its
  consumers need". NL-ENERGY bears on item 4, and on item 3 only through the tangent-map statement
  W-5. Item 3 is EMERGENT-LIN's.

## 4. Other material on `main` the plan rests on or must not duplicate

| Source | Content used | Label |
|-|-|-|
| Main:740 (posit ledger) | (xiii) second-order form over a finite abelian group with each F_i reading finitely many sites; (x) the nearest-neighbour range, stated for the coupling graph G_φ^ref of the reference vacuum/uniform state class only; (xi) centre independence, second clause "the update at a site contains no explicit copy of that site's present value"; (iii) the record-preservation and eventual-image arguments that ground injectivity (Lemma 3), with REV (φ a bimeasurable bijection) as the alternative a reader may adopt. The ledger's numbering has no (ii) and no (vii); (vii) (linearity) was removed by the retirement | [P] |
| Main:370 | A5 is "a named conditional assumption"; for a class of states K the graph G_φ^K may differ between classes, and "a graph that differs between state classes requires a non-linear update". So (x) does not restrict a nonlinear rule's dependence at states outside the reference class | [P] |
| Main:276 | A continuous one-parameter interpolation of a finite permutation is additional structure; the depth-two update supplies a continuous path with no group law or generator (`driveQ_isContinuousPath`) | [P], [K] |
| SM:294, SM:298 | R_q: "Nor is exact energy conservation shown"; real energy drifts 3.6 × 10⁻³ over 400 steps; no degree-≤ 2 invariant over F_3 in the cases computed. SM:294 also fixes the multiset convention on small tori (a neighbour met twice is counted twice) | [P] |
| SM:296 (Remark) | E, Q_B, P_C of the exact rule; cycle bound F^{p(p^{2m}−1)} = I | [P] |
| G3-W1, G3-HOM, R1-INF | R_q: 47 classes certified trivial; d = 1 movers; E's integer lift | [P] |
| HexLatticeGas.lean (round H-B) | A nonlinear second-order rule in the kernel's interface (fails A5, satisfies A1–A4) conserving mass and momentum exactly, but only on the graph sector Γ; off Γ mass is not conserved (`hexSubstratum_mass_not_conserved_off_sector`); all particles have unit speed, so kinetic energy is mass | [K] |
| Unit C REPORT-r3 | T3: linear-lift E positive definite only on constraint slices; T1a, T2a (constant and staggered static shift invariance) contradicted at the substratum interface, unsourced or conditionally sourced at the observer | [P] |
| A5 retirement record | No proof, Lean statement or identifier changed; "Open, not part of this unit: whether linearity of the observable dynamics can be derived from nonlinear substratum dynamics" | [P], [G] |

**Search (§A.19).** `git grep` over `papers/`, `book/` and `verification/` at `D` for `Q2R`,
`Vichniac`, `Creutz`, `Marsden`, `overrelax`, `over-relaxation`, `XY model`: no hits. `Takesue`
and `Hattori`: only ENERGY-INV's and G3-HOM's bibliographies, marked unread (publisher refusal) or
unused. `Pomeau`: one hit, `verification/programmes/hydrodynamics/PROGRAMME.md:49`, citing
Frisch–Hasslacher–Pomeau, a lattice gas, not Q2R. No record on `main` discusses energy-conserving
nonlinear second-order rules of Q2R type or the energy-reflection construction.

## 5. Writer's preliminary derivations [W]

Each was hand-checked by the independent plan review under its stated assumptions; each is re-derived
in execution before a label uses it. They fix the order of work, not the verdicts; the plan's
decision rules admit the opposite of each.

- **W-1 (symplecticity forces affinity).** On ℝ^N with the standard form ω = Σ du_i ∧ dv_i, the
  map (u, v) ↦ (v, G(v) − u) is symplectic iff DG is symmetric everywhere, i.e. G = ∇Φ. Centre
  independence gives ∂²Φ/∂v_i² = 0. If G_i depends on v_j only for j adjacent to i **at every
  state** (a global range restriction, stronger than ledger (x), which constrains only the
  reference class; see Main:370), then ∂²Φ/∂v_i∂v_j = 0 for non-adjacent i ≠ j. On a
  triangle-free graph every third derivative then vanishes, so Φ is quadratic and G affine, for a
  C³ drive. The simple-cubic graph is triangle-free on ℤ^d and on tori with L ≥ 4; an L = 3 torus
  has triangles (three sites along one axis) and is excluded. The same argument applies to
  K-component sites when centre independence covers the whole site vector. Consequence, if it
  stands: under the global six-neighbour restriction, (xi) and (xiii), on ℤ^d or L ≥ 4, a
  nonlinear C³ drive is never Hamiltonian for the standard ω.
- **W-2 (a tamed linear commuting J forces a linear drive).** Let J = [[a, b], [c, d]] be linear on
  (u, v) with J² = −1, commuting with (u, v) ↦ (v, G(v) − u) for an arbitrary function G. The
  first component gives bG(v) = (c + b)u + (d − a)v for all u, v, so c = −b and bG is linear.
  Taming by ω at x = (0, v) gives ω(Jx, x) = v·bv > 0, so b is invertible and G is linear
  (homogeneous). If b = 0, then J = diag(a, a), a² = −1, G is a-equivariant, and ω(Jx, x) = 0 at
  u = 0: never tamed. No range or smoothness assumption is used. Consequence, if it stands: no
  complex structure that is linear on the carrier, commutes with a nonlinear (xiii) map and is
  tamed by ω exists; "J without the linear wave lift" must be nonlinear, tangent, or tamed by
  another form.
- **W-3 (per-mode linear relations).** For one mode (f = [[0, 1], [−1, 2cos θ]]) the orbit E = const
  is an ellipse of area πE/sin θ, so the action is I = E/(2 sin θ): E = 2 sin θ · I. The charge of
  the phase flow e^{φJ_F} is I; the generator of the interpolating flow is H = θI, which is N-OE's
  H = ½E(θ s⁻¹ x, x) (COMPLEX-PHYS REPORT:478, on `main`). The local energy is therefore not the
  generator; per unit phase charge it carries 2 sin θ, increasing only on θ ∈ (0, π/2].
- **W-4 (energy reflection).** Let the alphabet be the circle group U(1) = ℝ/2πℤ, h_i(t) =
  Σ_{j∼i} e^{ix_j(t)} = R_i e^{iΦ_i}, and x_i(t+1) = 2Φ_i(t) − x_i(t−1), with a fixed convention for
  Φ_i where R_i = 0. This is the (xiii) form with drive F_i = 2Φ_i, centre-free, nearest-neighbour,
  O_h-symmetric. The local energy e_i(y) = −Σ_{j∼i} cos(y − x_j(t)) = −R_i cos(y − Φ_i) is symmetric
  about Φ_i, so E(t) = −Σ_i Σ_{j∼i} cos(x_i(t−1) − x_j(t)) is exactly conserved: a real density of
  range 1 on two slices. At zero field e_i ≡ 0, so conservation holds for every convention.
  - **The convention decides non-triviality, not conservation.** With Φ := π/2 at zero field, the
    subgroup {0, π} ≅ ℤ/2 is invariant and the rule restricts there to Q2R (Pomeau 1984;
    Vichniac 1984): since h = 2d − 2n with n the number of neighbours equal to 1 (in {0, 1}
    coordinates), 2Φ = π iff n = d and 0 otherwise, so x_i(t+1) = x_i(t−1) ⊕ [n_i(t) = d], the
    (xiii) form over ℤ/2 with drive h(n) = [n = d], inside Main's posit class at d = 3. With
    Φ := 0 the same sector is x(t+1) = x(t−1). The convention π/2 was chosen knowing that it
    yields Q2R (disclosed under §A.31).
  - **Q2R is vacuous on the L = 2 torus.** Under SM:294's multiset convention each of the three
    distinct neighbours is counted twice, so n is even and [n = 3] ≡ 0: the rule is
    x(t+1) = x(t−1). Reading each neighbour once gives a different rule. Q2R at d = 3 is
    non-trivial only for L ≥ 3, and its bipartite structure needs even L (L ≥ 4).
- **W-5 (tangent map).** About an aligned state x ≡ c, Φ_i = c + mean_{j∼i}(x_j − c) + O(|x − c|³),
  so the tangent map is the exact linear rule at α = 1/d. At d = 1, 2Φ_i = x_{i−1} + x_{i+1} mod 2π
  exactly off the zero-field set, independent of the branch: the rule is the linear α = 1 rule on
  U(1) there. Q2R at d = 1 is likewise LIN at q = 2 ([n = 1] = n mod 2). Nonlinearity starts at
  d = 2. (The linear rule with α = 1/d is not itself defined on U(1) for d ≥ 2, since
  multiplication by 1/d is not an endomorphism of the circle group.)
- **W-6 (correspondence).** For small two-slice differences, E = −2dN + d·E_lin + O(|Δ|⁴), with
  E_lin = u·u + v·v − (1/d)u·Σ_nn v, SM:296's E at α = 1/d.
- **W-7 (exact symmetries and the null directions; ℤ^d or even L).** The uniform shift x ↦ x + c
  commutes with the rule and preserves E on every lattice. On a bipartite lattice (ℤ^d, or a torus
  with even L) the rule splits into two copies that do not interact, each reading only itself; the
  time-alternating staggered shift x_i(t) ↦ x_i(t) + (−1)^{i+t}c, and more generally an independent
  shift of each copy, then also commute with the rule and preserve E. These are the static
  directions of V_0 and V_π of the tangent map. Uniform rotations x_i(t) = c + wt, and per-copy
  rotations x_i(t) = c_k + w_k t on copy k = (i + t) mod 2, are exact bounded solutions;
  E = −2dN cos w for a uniform rotation. These are physical motions of the rule, not excluded
  directions. Unit C's T1a and T2a are invariances of an interface or readout; these are
  symmetries of the dynamics, a different statement.

## 6. Findings for the owner (no action taken)

- **A-1.** The authorization record quotes the owner's go-ahead only; the lane text is the
  coordinator's (§1).
- **A-2.** The planning blocks of #1049 and #1217 are stale (§2).
- **A-3.** Content overlaps with Q-P3 (R_q energy) and EMERGENT-LIN (Q5b, which stays there, and any
  leading-order linear law of a new rule) are resolved in the plan by exclusion. Adding Q2R or XY-OR
  to EMERGENT-LIN would need an owner-authorized amendment of its plan; the owner deferred it
  pending this review (c.7311650340).
- **A-4.** The corpus states that the dynamics it studies supplies no real conserved energy:
  ENERGY-INV's headline MOD-Q-ONLY for the exact linear rule, within its stated scope (§3.1), and
  SM:294's "Nor is exact energy conservation shown" for R_q. If W-4 stands, these are statements
  about those rules only: Main's posit class itself admits, at d = 3 and q = 2, a nonlinear rule
  with an exact local real energy (Q2R). This is a known literature result, new only relative to
  the corpus, and it says nothing yet about physical meaning. No manuscript change is proposed.
- **A-5.** W-1's range hypothesis is not a ledger item. Ledger (x) restricts the coupling graph on
  the reference class only, and Main:370 states that a nonlinear update can have a
  state-dependent graph. Any use of W-1 carries the global six-neighbour restriction as a named
  scope condition.

## 7. Disposition of the review findings (draft 0 → draft 1)

| Finding | Disposition | Where |
|-|-|-|
| 1 (blocker): K-Q2R and C4 vacuous at L = 2 | Accepted. The L = 2 vacuity is recorded; K-Q2R becomes the paper proof plus an exact check on seeded random states at d = 3, L = 4 and 6, with a deliberately broken variant that must fail; C4 moves to Q2R_2 at L = 4, enumerated per decoupled copy (2^16 states; full 2^32 with its cost stated), and Q2R_3 is stated to have no enumerable non-trivial torus | Audit §5 W-4; plan §6 K-Q2R, §8 C1, C4 |
| 2: W-1 uses more than (x); L = 3 has triangles; bipartiteness | Accepted. The global six-neighbour reading is named as this unit's scope condition SC-NN, not attributed to (x); W-1 is scoped to ℤ^d and L ≥ 4; W-7 and T4b(ii) exception (1) to ℤ^d and even L | Audit §4, §5 W-1, W-7, A-5; plan §2.1, §2.3, Q1 |
| 3: COMPLEX-CARRIER-1 §4.6 omitted | Accepted. §4.6, Counterexample 10 and H-PF-int added; Q4b split into base-point and dressing choices, with the U(1) answer stated for the first and left as a question for the second | Audit §3.3; plan Q4b |
| 4: NULL-EXCLUDED-BY-SYMMETRY overclaims | Accepted. Renamed NULL-ACCOUNTED / PARTIAL / NOT-ACCOUNTED; exclusion stays unit C's interface question | Plan Q4b, §10 |
| 5: H-CIRC not independently justified; H-SMOOTH; zero-field convention | Accepted. Q2R-only is the default; every XY-OR step is gated on owner question 1; H-SMOOTH becomes the regularity condition SC-C3 of P-2; the convention is disclosed as chosen with knowledge of the target, with only non-triviality depending on it | Audit §5 W-4; plan §3, §4, §5, §10, §13 |
| 6: TOT is a statistic | Accepted. Presented as an optional statistic with no effect on labels; the two constant drives are excluded as degenerate and the two parity drives (n mod 2 and its complement) are labelled LIN or AFF, leaving 124 nonaffine members, each count reported separately | Plan §4, §8 C2 |
| 7: rung 4 unreachable | Accepted. KOOP removed from rung 4; an INT selection carrying the RESTATES-FIELD flag cannot reach it (as in COMPLEX-PHYS); rung 4 is kept for a LIN selection tamed by a non-standard invariant form (P-1′ REFUTED) or an unflagged INT selection, and the plan states that it is reachable only through those branches | Plan §5 headline |
| 8: controls | Accepted. K-EINV's known answer is ABSENT for C1's own classes, read on absence certificates, a presence at L < 2r + 6 treated as CANDIDATE; K-CLIN cites N-OE on `main`; K-D1 cites the Q2R₁ = LIN reduction | Plan §6 |
| 9: coordination moved | Accepted. EMERGENT-LIN draft 1.1, approved for execution with Q5; the offer of Q2R and XY-OR needs an amendment of that plan; the owner deferred it | Audit §1, §2, A-3; plan §11, §13, §14 |
| 10: nits | Accepted. Ledger (iii) wording corrected, (ii) noted absent, (x)'s scope stated; A-4 anchored; the Pomeau hit reported; INT's meaning stated | Audit §4, A-4; plan §2.4 |
| Re-review N-1 to N-3 (ACCEPT WITH NITS) | Applied in the plan only (draft 1.1): d = 3, L = 8 sampled runs for K-EINV and Q2R_3, or absence-only d = 3 evidence; rung 4 route (a) applies to no fixed member; XY-OR members NOT-RUN, not a scope stop, if H-CIRC is declined. No audit text changes | Plan §5, §6, §8, §13, §15 |
