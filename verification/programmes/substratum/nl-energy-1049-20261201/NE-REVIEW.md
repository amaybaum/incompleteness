# NE-REVIEW: independent review of NE-AUDIT.md and NE-PLAN.md (NL-ENERGY, #1049 with #1217), draft 0

**Reviewer.** Independent; wrote none of the reviewed files. Read-only: no commit, push or GitHub write. GitHub reads were GET calls only. The only computations were hand checks of stated claims.
**Inputs.** `NE-AUDIT.md` (draft 0, 221 lines) and `NE-PLAN.md` (draft 0, 370 lines). `main` at `29e3f44b`. AGENTS.md was read from `main`. EMERGENT-LIN was read at PR #1698 head `f072db0f`.
**Authority checked.** #1049 c.7311092020 and #1217 c.7311092695, both 2026-12-01T12:24:41–42Z, posted from `amaybaum`. Both quote "Ok let's add another 4" and allow planning only, one review and independently justified provisional hypotheses. #914 c.7310538625 asks for minimal procedure.

## Verdict: REJECT (revise; text-only, and a delta review is enough)

The audit is accurate on every anchor checked, with one significant omission (finding 3). I re-derived the writer's derivations W-1 to W-7 by hand. Each is correct under its stated assumptions, and each is labelled [W], unreviewed and not used as established. The plan is well scoped and paper-first, and its question and decision spaces are sound.

Two defects block it:
- the Q2R control and census at L = 2 are vacuous (finding 1);
- the structural result P-2/W-1 is attributed to ledger (x), but rests on a hypothesis stronger than (x) (finding 2).

Several labels also need narrowing.

## Findings

### 1. BLOCKER: K-Q2R and C4 at L = 2 are vacuous (plan §6, §8)
- **Evidence.** On the L = 2 torus each of the three distinct neighbours of a site is read twice, the multiset convention of SM:294 that BS-NL also uses. So `n_i ∈ {0, 2, 4, 6}` is always even, and `[n_i = d] = [n_i = 3]` is identically 0.
  - Q2R₃ at L = 2 is therefore `x(t+1) = x(t−1)`.
  - Its "energy" `−Σ cos(x_i(t−1) − x_j(t))` is conserved for any drive `h ≡ 0`, by the symmetry of adjacency.
  - K-Q2R cannot fail. C4's census is a census of a period-≤ 2 map.
- **If neighbours are instead read once**, `[n = 3]` becomes "all three neighbours are 1". That is a different rule from Q2R₃, so the control would test the wrong rule.
- **Exhaustive checks elsewhere are out of reach.** d = 3 at L ≥ 3 is `≥ 2^{54}` states.
- **Fix.**
  - Replace K-Q2R by the paper proof plus an exact check on states drawn at random (stated seed) on L = 4 or 6.
  - Or use d = 2 at L = 4, which is `2^{32}` states and is costly, so state that cost.
  - Drop C4 at L = 2, or move it to a size at which `[n = d]` can fire.

### 2. MAJOR: P-2/W-1 assume more than ledger (x), and fail on L = 3 tori (audit §5 W-1; plan §1.5, §2.1, Q1)
- **The derivation holds.** I checked W-1:
  - With `D = [[0, I], [−I, DG]]`, `DᵀΩD = [[0, I], [−I, DG − DGᵀ]]`, so the map is symplectic iff DG is symmetric, that is, G = ∇Φ on ℝ^N.
  - Centre independence gives `Φ_ii = 0`. Range gives `Φ_ij = 0` for i, j not adjacent.
  - On a triangle-free graph every third derivative `Φ_ijk` has a repeated index or a non-adjacent pair, so it vanishes. Φ is then quadratic and G affine (C³). This is correct.
- **(x) is weaker than what W-1 uses.** Ledger (x) (Main:740) fixes the nearest-neighbour range only "on the reference vacuum/uniform state class", that is, for `G_φ^ref`. Main:370 states that a state-dependent graph is exactly what a nonlinear update can have. W-1 needs `∂G_i/∂v_j = 0` for non-adjacent i, j at every state, a global range restriction.
- **Wrong attribution.** Plan §2.1 ("F_i reads the six nearest neighbours only (ledger (x), (xi))") and the consequence "within (x), (xi) and (xiii) … never Hamiltonian" attribute that restriction to the ledger.
- **L = 3 tori.** The periodic cubic lattice of side 3 (allowed: Sub:98 gives "side at least 3") contains triangles, the three sites along one axis. So "triangle-free" covers ℤ^d and tori with L ≥ 4 only.
- **Bipartiteness.** The same point applies to W-7 and to T4b(ii) exception (1). The staggered shift and the "two decoupled bipartite copies" need a bipartite graph, so even L on tori.
- **Fix.**
  - State the global six-neighbour reading as this unit's class restriction (a named scope condition), not as (x).
  - Scope W-1 to ℤ^d and L ≥ 4, and W-7 and exception (1) to ℤ^d and even L.

### 3. MAJOR: the audit omits COMPLEX-CARRIER-1 §4.6, which bears directly on the second question and on Q4b (audit §3.3)
- **What §4.6 says.** REPORT-r2 §4.6 ("Interacting (nonlinear) case: named gap"): "For a nonlinear lift … there is no dynamics-defined J without a chosen linearization. Counterexample 10 shows that the result depends on that choice." It names the open hypothesis H-PF-int.
- **Why it matters.** Q4b's TAN route is exactly such a linearization, at an aligned vacuum of XY-OR₃.
- **What the plan must state.**
  - Q4b is a chosen linearization in the sense of §4.6.
  - Whether the exact U(1) symmetry (all aligned vacua `c` equivalent, W-7) removes the choice dependence of Counterexample 10. This would be a gem candidate.
  - Its relation to H-PF-int.
- **Otherwise accurate.** I confirmed the rest of §3.3: Theorem 1 iff and uniqueness, `J_F = (1 − A²/4)^{−1/2}(F − A/2)`, Propositions 3 and 5, LIN "by A5 or by the lift-level linearity of POSIT-MIN D1(b)", and LIFT "Not claimed".

### 4. MAJOR: Q4b's label NULL-EXCLUDED-BY-SYMMETRY claims exclusion where the dynamics gives only symmetry (plan Q4b; §A.34 and claim/evidence)
- **Evidence.** Proposition 5 requires exclusion: stationarity `w = 0` plus a quotient of the static shifts. W-7 shows:
  - the static V₀ and V_π directions are exact symmetry orbits;
  - the drift directions are exact, bounded, periodic uniform or per-copy rotations.

  These are physical motions of the nonlinear rule, not excluded ones. "Symmetry ⇒ quotient" is the necessary-to-sufficient step that the plan's own disclosure F3 warns against.
- **Hand check of the drift directions.** With per-copy rotations, `x_i(t) = c_k + w_k t` on copy `k = (i + t) mod 2`, an exact solution holds because each copy reads only itself.
- **Fix.** Rename the label to NULL-ACCOUNTED (symmetry orbits plus rotation sector), with PARTIAL and NOT-ACCOUNTED. State that exclusion remains unit C's interface question.

### 5. MEDIUM: H-CIRC is not independently justified by the plan's own scoring; the zero-field convention is chosen to reach Q2R (plan §3, §4)
- **H-CIRC.** It is stated physical-first with three levels: physical "Not independently justified", empirical none. The authorization allows "independently justified provisional hypotheses". So by the writer's own scoring, XY-OR's use of H-CIRC is outside the authorization until the owner answers OQ-1.
  - Make Q2R-only the default.
  - Gate every XY-OR step (K-D1, W-5 to W-7, T5, T6, Q4b to Q4d) on that answer.
- **H-SMOOTH.** It is a regularity condition of a theorem, not a physical hypothesis. List it as a scope condition of P-2.
- **H-REFL.** It is correctly physical-first. The plan correctly says the energy is built in and does not count as justification.
- **Zero-field convention.** `Φ := π/2` at zero field is fixed "so that the ℤ/2 sector is Q2R". Energy conservation does not depend on the convention (at `R_i = 0`, `e_i ≡ 0`), but whether the rule is trivial does. With `Φ := 0`, the ℤ/2 sector becomes `x(t+1) = x(t−1)`. Disclose this as a choice made with knowledge of the target, under §A.31, and state that only non-triviality depends on it.
- **Q2R's motivation.** It is otherwise independent: a literature rule with no parameter, centre-free, nearest-neighbour and O_h-symmetric. I checked its ℤ/2 reduction by hand:
  - `h = 2d − 2n`, so `F = π` iff `n = d`, and 0 otherwise;
  - so `x(t+1) = x(t−1) ⊕ [n = d]`.

  At d = 1, `[n = 1] = n mod 2`, so Q2R₁ is LIN at q = 2. This agrees with W-5, and K-D1 could cite it.

### 6. MEDIUM: the 128-drive sweep is a statistic, not a guard (plan §4 TOT, §8 C2)
- **No effect on labels.** TOT feeds no question, decision rule or headline ("class statistics only"), and the members are fixed beforehand. It cannot change any label, so it cannot guard against selecting Q2R because it is known.
- **Degenerate drives.** It also includes drives such as `h ≡ 0`, which gives `x(t+1) = x(t−1)`, and `h ≡ 1`. Their many trivial conserved densities will inflate the count.
- **Fix.**
  - Either frozen use: for example, report Q2R's T4b(ii) rank against the class distribution.
  - Or call it what it is: an optional statistic, with the degenerate drives excluded or labelled.
- **Count verified.** `2^7 = 128` totalistic centre-free drives.

### 7. MEDIUM: headline rung 4 is unreachable as written (plan §5, Headline)
- Rung 4 requires a J of kind LIN, INT or KOOP SELECTED:
  - **KOOP** is "not studied";
  - **LIN** is closed by P-1 if PROVED;
  - **INT** carries the FLAG RESTATES-FIELD (the carrier's i exists because H-CIRC chose U(1)), and the plan expects its orientation to be unselected.
- Remove KOOP from rung 4, and decide whether an INT selection flagged RESTATES-FIELD can reach rung 4. Following COMPLEX-PHYS, it should not.
- Otherwise the outcome space is fine: positive (rungs 4–6), negative (7–8) and undecided (9). A failed proof is recorded as UNDECIDED, not as a negative.

### 8. LOW: controls
- **K-EINV.**
  - It names ENERGY-INV's windows (1×1×1, 2×1×1, 2×2×1, L = 5). C1 uses star or 2×1×1 classes on L = 4–6.
  - T2 NONE-IN-CLASS covers every finite range, so the known answer is ABSENT for C1's own classes. State it that way.
  - At L < 2r + 6, wrap-around can produce spurious solutions (ENERGY-INV PLAN §4.2), and with them a false K-EINV failure. Read K-EINV on absence certificates and treat a presence as CANDIDATE.
  - K-EINV can fail, and that is genuine.
- **K-CLIN** can fail ("selects J_F over the H-description"). It is the required quaternionic non-selection check and matches AW-CPHYS-2. It cites W-3 (unreviewed) for its per-mode known answer. Cite COMPLEX-PHYS N-OE on `main` instead; it is equivalent: `H = ½E θ s⁻¹ = θ·E/(2 sin θ) = θI`.
- **K-D1** re-derives a paper identity, which I checked: `2 arg(e^{ix₁} + e^{ix₂}) = x₁ + x₂ mod 2π`, branch-independent. It is weak, but adequate as a check on how the rule is read.
- **K-HB, K-RELABEL.** These are definitional. The kernel name `hexSubstratum_mass_not_conserved_off_sector` exists on `main`.

### 9. LOW: coordination facts have moved since drafting (audit §2, plan §11, §14)
- **EMERGENT-LIN** is now draft 1.1 on PR #1698, not draft 0. Its re-review was ACCEPT WITH NITS. Its §4 admits no member after a result and fixes members "now".
  - The offer of XY-OR and Q2R (plan §11, OQ-3) therefore needs a revision of EL before its freeze. Say so.
  - Q5b ("if NL-ENERGY starts first, Q5b is handed to it"; EL-PLAN :366) stays with EMERGENT-LIN. EMERGENT-LIN's authorization (12:01Z) precedes NL-ENERGY's (12:24Z). The plan's proposal is consistent with this.
- **Q-P3 (#873 c.7123396974)** is stated for "the selected d = 3 rule (the rounded bijection)". The plan's exclusion of `R_q` and OQ-6 are correct.
- **#1049 and #1217 planning blocks.** Units A and C are on `main` at the paths named. That the blocks are stale is a correct finding.

### 10. NIT: audit details
- **Ledger items.**
  - Item (iii) in Main:740 is "record-preservation … ground injectivity", not "bijectivity".
  - (x)'s scope is the reference class (finding 2).
  - (ii) is also absent.
  - "Item (vii) … is removed" is accurate: no (vii) appears.
- **A-4's "corpus statement"** that no real conserved energy is supplied should be anchored: ENERGY-INV's headline and scope; SM:294 "Nor is exact energy conservation shown".
- **Search.** `Pomeau` has one hit: Frisch–Hasslacher–Pomeau in `verification/programmes/hydrodynamics/PROGRAMME.md:49`, a lattice gas and not Q2R. Report it.
- **Q4c.** `z ↦ iz` commutes with XY-OR. In `z` variables the rule is `z_i(t+1) = (h_i/|h_i|)² · conj z_i(t−1)`, and the two factors of `−1` and `−i` combine to `i`. The rule is antiholomorphic in its previous-slice argument, so "complex structure" here means a commuting group element on a torus, not a ℂ-linear structure for the step. Say so where INT is defined.

## Hand checks of the writer's derivations (all [W]; none used as established)

| Item | Check | Result |
|-|-|-|
| W-1 | `DᵀΩD` computation; third derivatives on a triangle-free graph | Correct under global range and C³. Hypothesis issues in finding 2 |
| W-2 | `J∘φ = φ∘J`, first component: `av + bG(v) − bu = cu + dv`, so `c = −b` and `bG = (d − a)v`. Taming at `(0, v)`: `ω(Jx, x) = v·bv > 0`, so `b` is invertible and G is linear homogeneous. Either sign convention of ω leaves `b` invertible | Correct for a general linear J on ℝ^{2N} and any G |
| W-3 | Ellipse `u² + v² − 2cos θ uv = E` has area `πE/sin θ`, so `I = E/(2 sin θ)`, `dE/dI = 2 sin θ`, and `H = θI`. Agrees with COMPLEX-PHYS N-OE | Correct |
| W-4 | `e_i(y) = −R_i cos(y − Φ_i)` is preserved under reflection. Reindexing `Σ_i Σ_{j∼i}` gives `E(t+1) = E(t)`. Zero field is harmless. Reduction to Q2R checked (finding 5) | Correct, exact. The Q2R energy is from the literature (Pomeau; Vichniac), still to be read first-hand at CK-C |
| W-5 | `Φ = c + mean δ + O(δ³)`: no second-order term, since Im has none and the second-order part of Re enters at third order. At d = 1 the identity is exact, independent of branch | Correct |
| W-6 | `−Σcos Δ = −2dN + ½Σ(u_i − v_j)² + O(Δ⁴) = −2dN + d·E_lin(α = 1/d)` | Correct |
| W-7 | Uniform shift; time-alternating staggered shift (needs a bipartite graph); uniform rotation with `E = −2dN cos w`; per-copy rotations exact | Correct; scope in finding 2 |

## Confirmed without finding

- **ENERGY-INV qualifiers**:
  - real-valued;
  - beyond constants and coboundaries ("beyond the site count");
  - α a unit mod q;
  - full phase space, every finite range, periodic families;
  - d = 2 and d = 3 class P;
  - "not a general impossibility" (VERDICT-S5:82);
  - the d = 1, `α² ≡ 1` class EXISTS-MATHEMATICAL-ONLY;
  - accepted at #873 c.7289372272.
- **COMPLEX-PHYS**:
  - SELECTED-MODULO at Λ-C;
  - CX-OSC SEL-NONE by K-OSC (c) (REPORT:357);
  - N-OE `H = ½E(θ s⁻¹ x, x)` with "the same content" (REPORT:478);
  - CX-EOBS NOT-SUPPLIED, CX-COMP OPEN;
  - AW-CPHYS-1 and AW-CPHYS-2 (`F, e^{tΘ} ∈ G_H`, REPORT:309);
  - accepted at #914 c.7287788745;
  - the audit's sharpening, "energy selects nothing at Λ-L", is correct.
- **#1217's J dependence.** LIN and LIFT as conditional inputs on every result (REPORT-r2 §5), and b = 0 not needed for Theorem 1 (finding 3 adds §4.6).
- **A5 audit**:
  - R9 label I, with the A5-PHYS α = 1/d qualification;
  - R11 label N, with its quoted text;
  - F1;
  - open items 3 and 4, both quoted verbatim.
- **Main:276, Main:370.** The two A5 commits are on `main` (#1049 c.7302596688 withdrawal; c.7306540086 retirement, merge `29e3f44b`).
- **Negative claims re-searched at `D`** over `papers`, `book` and `verification`:
  - Q2R, Vichniac, Creutz, Marsden, over-relaxation and "XY model": no hits;
  - Takesue and Hattori: only ENERGY-INV and G3-HOM, unread or unused;
  - "Nothing on main mentions Q2R" is **confirmed**;
  - no Ising or microcanonical CA record (Complexity.md hits unrelated).
- **Sizes**:
  - C1 star class: 14 binary variables, `1 + 14 + 91 = 106` unknowns;
  - 2×1×1: `2^4 = 16` unknowns;
  - `2^{16}` at L = 2 is right numerically, but vacuous (finding 1).
- **Questions and rules.** Q1–Q4 each admit positive, negative and undecided outcomes. Decision rules and the frozen T4b(ii) exceptions are fixed in advance. Q-P3 owns `R_q`. The off-`main` references (§14) are provenance, with the EL definitions gated until acceptance.
- **Proportionality.** Paper-first, four small computations listed separately, five checkpoints. Acceptable.

## Required for acceptance

Findings 1–7 must be fixed. Findings 8–10 are nits. A delta review of the changed text is enough.

## Re-review (delta): NE-PLAN.md draft 1 and NE-AUDIT.md draft 1

**Scope.** This delta review covers findings 1–10 only, against the draft-1 text, plan §15 and audit §7. The same limits apply: read-only, GitHub GET only, hand checks only. New owner record read: #1049 c.7311650340 (2026-12-01T12:47:26Z). It says EMERGENT-LIN executes, and adding Q2R and XY-OR is deferred "pending the NL-ENERGY review". The plan quotes this correctly.

### Verdict: ACCEPT WITH NITS

Every finding is resolved in substance. Three small new nits follow; none blocks the owner's execution decision.

### Findings 1–10, checked

| # | Status | Evidence in draft 1 |
|-|-|-|
| 1 | **Resolved** | See "K-Q2R can fail at L = 4 and 6" below. C4 moves to Q2R₂ at L = 4. Per decoupled copy it has 2^16 states: 8 sites per slice, two slices, which checks. The full 2^32 is costed. "Q2R₃ has no enumerable non-trivial torus" is correct, since L = 3 already gives 2^54 states |
| 2 | **Resolved** | See "SC-NN and SC-LAT" below |
| 3 | **Resolved** | The audit quotes §4.6 and records Counterexample 10 and H-PF-int. Q4b is split three ways: (i) base point; (ii) dressing, the open gem candidate that carries H-PF-int; (iii) null sector. BASE-POINT-REMOVED holds: the uniform shift is a translation on U(1)^N, which conjugates the tangent maps at aligned vacua to one another with identity derivative. It is correctly not a gem, and F5 limits it to the base point |
| 4 | **Resolved** | NULL-ACCOUNTED / PARTIAL / NOT-ACCOUNTED, defined by tangency to symmetry orbits or rotation families. The text states "accounting for them is not excluding them", and exclusion stays with unit C |
| 5 | **Resolved** | See "XY-OR is gated on H-CIRC" below. H-SMOOTH is now the regularity condition SC-C3. The zero-field convention is disclosed in §4 and §10, with only non-triviality depending on it, which is correct |
| 6 | **Resolved** | TOT is an optional statistic that changes no label. The constant drives `x(t+1) = c − x(t−1)` are excluded, and the two parity drives are labelled LIN or AFF. 128 − 4 = 124 nonaffine is correct: the only symmetric affine Boolean functions of six bits are the constants and parity |
| 7 | **Resolved** | KOOP is out of rung 4, and an INT selection flagged RESTATES-FIELD sits beside rung 6, never above it. The two remaining routes are stated as not expected (nit N-2) |
| 8 | **Resolved** | K-EINV reads absence certificates and treats wrap-around presences as CANDIDATE (nit N-1). K-CLIN cites N-OE (REPORT:478) on `main`. K-D1 cites Q2R₁ = LIN (`[n = 1] = n mod 2` for n ∈ {0, 1, 2}, which checks) |
| 9 | **Resolved** | EMERGENT-LIN draft 1.1 is approved for execution, and adding Q2R or XY-OR needs an owner-authorized amendment. The deferral at c.7311650340 is quoted, and Q5b stays with EMERGENT-LIN |
| 10 | **Resolved** | Ledger (iii), (ii) and (x) are worded correctly. A-4 is anchored. The Pomeau hit is reported as Frisch–Hasslacher–Pomeau, a lattice gas. INT is defined as a commuting group element, not a ℂ-linear structure |

### K-Q2R can fail at L = 4 and 6

- **Q2R can flip.** For L ≥ 3 the six neighbours of a site are distinct, so `n ∈ {0, …, 6}` and `[n = 3]` can fire. Q2R₃ is non-trivial at L = 4 and 6.
- **The broken variant breaks conservation.** `h(n) = [n = 2]` flips where the local field is `2d − 2n = 2 ≠ 0`. A reflection about a nonzero field does not preserve `e_i`, so random states will show violations. The check therefore has a known failing case.
- **The VOID-INEFFECTIVE clause** covers the case where the check could not fail anyway.
- **Arithmetic.** The energy `Σ ±1` is an integer, so the check is exact.

### SC-NN and SC-LAT hold

- **SC-NN.** It is stated as this unit's class restriction (global six-neighbour dependence), kept apart from ledger (x) and Main:370, and carried by W-1 and P-2. P-2 is to be stated "with SC-NN, never as a consequence of ledger (x)". All §4 rules satisfy it. Audit A-5 records the gap for POSIT-MIN.
- **SC-LAT.**
  - Triangle-free means ℤ^d or L ≥ 4; bipartite means ℤ^d or even L.
  - Each is attached to its users: W-1 and P-2; W-7, the copies and T4b(ii) exception (1).
  - Q2R₃ is a candidate on ℤ³ or even L ≥ 4.
  - C1(b) and C3 use even L only.

### XY-OR is gated on H-CIRC

- **The default is Q2R only.** The following are marked [gated: H-CIRC]:
  - the XY-OR member;
  - P-5;
  - T5 and T6;
  - Q4b to Q4d;
  - the XY-OR half of K-D1;
  - C3;
  - the H-CIRC-only sources.
- **Recording.** CK-A records the owner's H-CIRC answer, and owner question 1 states the fallback.
- **What stays ungated.** P-1 and P-2 are statements about ℝ^N, so they are correctly ungated.
- **The plan's own conclusion.** It states that without H-CIRC, Q2R reaches rung 6 at most and the second question is answered only through Q1.

### New nits (text-only)

- **N-1 (low). K-EINV can fail only at d = 2.** Its failure clause needs a torus with `L ≥ 2r + 6`, which is 8 for the range-1 star class. C1(b) runs d = 3 only at L = 4 and 6, so the clause can fire only at d = 2 (L = 8), and the method is never tested at d = 3, where Q2R₃'s labels live.
  - Every Q2R₃ presence at d = 3 can likewise only be CANDIDATE.
  - Fix: add LIN-q and Q2R₃ at d = 3, L = 8. The run samples equations and does not enumerate states, so it stays cheap. Otherwise state that the d = 3 evidence is absence-only.
- **N-2 (nit). Rung 4 route (a) applies to no member.** A "LIN" J is a linear map on a vector-space carrier. XY-OR lives on the torus U(1)^N and Q2R on ℤ/2, and LIN-R is a control. State that rung 4 is unreachable for the fixed members except through (b).
- **N-3 (nit). SCOPE-STOP contradicts the default.** Rung 2 fires when a step is "gated and not admitted; stop and ask the owner". The default instead drops gated steps and runs on Q2R. If H-CIRC is declined, the XY-OR members should be NOT-RUN, not a scope stop that halts the unit.
