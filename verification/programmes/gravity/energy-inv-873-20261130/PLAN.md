# ENERGY-INV (#873): real additive invariants of the exact linear rule (plan, rev0)

## 0. Standing

- **Unit.** ENERGY-INV, lightweight planning. Accountable Issue #873.
- **Writer.** The designated plan writer of the lane that #873 c.7287260174 assigns to ENERGY-INV. The coordinating session commits the files.
- **Reviewers.** An independent non-author plan review (S0), then a separate owner execution approval (S1). The result review (S6) is by a reviewer uninvolved in the writing.
- **Authority.** Owner `amaybaum`, recorded at #873 c.7287260174 (2026-11-30T18:03:09Z), quoted from the owner's words in that record:
  - "Authorize lightweight planning for ENERGY-INV and LAT-EXP, with independent plan review and separate execution approval."
  - "E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force."
- **Scope**, as the same record restates it from the owner's earlier message: "Whether the exact linear rule has a nontrivial, real-valued, additive conserved quantity beyond the site count. It distinguishes conservation modulo the alphabet size, a real-valued conserved energy, and a physically meaningful local energy current. It is coordinated with Q-P3 (rounded rule) without duplicating it. A conserved quantity is not identified with physical energy merely because it is mathematically available." (The earlier message itself is not in a readable record; OQ-1.)
- **Origin.** GRAV-PHYS (accepted at `17cef481`, off `main`; provenance) recorded a §A.47 item 4 gap: whether the exact linear rule has a real-valued additive conserved invariant beyond N is needed by its Q-H (exact rule) and by H-COV's source for that rule, and no active item serves it. Q-P3 (#873 c.7123396974) covers the rounded rule only.
- **What this plan does not do.**
  - It authorizes no execution. Execution needs a separate owner approval.
  - It adopts no premise and identifies no quantity with physical energy (§A.50 item 6).
  - It makes no manuscript, Lean or registry change.
  - It analyses no gravitational coupling mechanism (§6).
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. Line numbers are at D.
- **Method.** Paper derivation first. Bounded exact computation is an option for execution (§4.2), reported as a separate evidence layer.

## 1. Goal link (§A.47)

- **Item served.** #873 (tier high, provisional; not an owner ranking). It closes the §A.47 item 4 gap that GRAV-PHYS reported for the exact rule.
- **What the work decides, for GRAV-PHYS's Q-H (exact rule).** Whether the exact linear rule supplies a real-valued additive conserved quantity beyond N that could stand as the shell energy E of GR:58's counting step. If the class tested has none, that step's energy cannot be supplied by an additive invariant of the exact rule in that class, and the clause keeps its imported status. If one exists, Q-H (exact rule) becomes decidable against T4.
- **What the work decides, for H-COV's source (exact rule).** Whether a configuration-dependent, real, additive, locally conserved quantity exists beyond λN. ENERGY-INV supplies this input; it does not apply GRAV-PHYS's ladder or decide H-COV.
- It does not decide which quantity, if any, is physical energy (T4 states criteria; identification goes to the owner).

## 2. Object and definitions

### 2.1 The rule

- **Exact linear rule.** On the torus G = (ℤ/L)^d, phase-space state (u, v) = (x(t−1), x(t)) with values in ℤ/qℤ, F(u, v) = (v, Av − u), A = α Σ_j (T_j + T_j⁻¹) (SM:296). This is ledger items (vii) and (xiii) with the nearest-neighbour range (x) (Main:738); Main:298 is its instance q = 2, α = 1 (signs agree mod 2).
- **Target class P.** d = 3, nearest-neighbour A, α a unit mod q (this covers α = 1, and α = 1/3 where 3 is invertible mod q). Prime q first; composite q as stated in D4.
- **Comparison classes** (controls, §5): d = 1 with α² ≡ 1 (known movers, R1-INF Prop. 6 and G3-HOM §1.2 on `main`); d = 2, which the paper route covers with P.
- **Out of class** (named, not tested): couplings that are not translation-invariant or not nearest-neighbour; α not a unit; the rounded rule (Q-P3).

### 2.2 Densities and triviality

- A **density of range r** is a function ρ: ((ℤ/qℤ)²)^W → ℝ on the window W = {0, …, r}^d. Its total on the torus is Q_ρ(s) = Σ_{x∈G} ρ(s|_{x+W}).
- **Periodic densities.** A family (ρ_y) indexed by a finite-index sublattice Γ′ of translations (site-dependent with period Γ′). Included in the class (D1′).
- **Trivial densities.** Constants (multiples of N) plus coboundaries Σ_j (g_j∘σ_j − g_j) with g_j of range r. Their totals are constant on every torus. The trivial space at each window is constructed explicitly, not assumed (G3-W1 needed an amendment for the d = 3 trivial space).
- **Uniformity.** A conservation statement for range r must hold on every torus with L ≥ L₀(r). A function constant on the cycles of F on one torus is conserved there but is not a density of fixed range; such quantities are outside every tier (G3-HOM §1.2: existence is trivial; locality is the content).

### 2.3 The three tiers and T4

**T1, invariants mod q.** A density with values in ℤ/qℤ whose total is conserved mod q on every torus with L ≥ L₀.
- Known on `main`: E, Q_B (B symmetric translation-invariant) and P_C (C antisymmetric translation-invariant), SM:296.
- Questions: (a) the inventory of T1 densities of polynomial degree ≤ 2 in (u, v); (b) whether each has a ℤ/qℤ-valued local current.
- Definition note, to be hand-checked at S4: cos(2πE/q) is a real conserved function, but it is a product of local factors, not a sum. And the integer lift of a sum differs from the sum of lifts by kq with k configuration-dependent (GRAV-PHYS R2.0, restated from SM:296). So T1 alone gives no T2 quantity.

**T2, real additive conserved quantities.** A real density ρ of range r, or a Γ′-periodic family, with Q_ρ∘F = Q_ρ on every torus with L ≥ L₀(r), and ρ not trivial.
- The space of T2 densities at range r is reported modulo the trivial space.

**T3, a local current.** For a T2 density ρ: a flux J = (J_1, …, J_d), each J_j a function of a finite window of (u, v), with ρ_x(F s) − ρ_x(s) = −Σ_j [J_{j,x}(s) − J_{j,x−e_j}(s)] at every site of every torus with L ≥ L₀ and for every state.
- The range of J is reported, and its non-uniqueness (divergence-free additions) is stated.
- If T2 has only trivial densities, T3 is VACUOUS for the class (N has zero flux).

**T4, physical-energy identification criteria (fixed here; evaluated only on a T2 density).** Each criterion is MET, NOT-MET or NOT-EVALUATED. No criterion is met by mathematical availability.
- **T4a, configuration dependence.** For some region V there are two states with the same site count whose restricted totals differ. This is the substratum-side precondition of GRAV-PHYS's C-REL criterion (a source that carries no configuration-dependent energy is flagged). The gravitational coupling itself is not evaluated (§6).
- **T4b, thermal role.** On the tori of the class, the shells of fixed value Q_ρ = E have counting entropies s(E), and β = s′(E) (finite difference) is non-constant over an extensive range of E. Uniqueness clause: up to the C-ZERO freedom μQ_ρ + λN, ρ is the only nontrivial T2 density at its range, or it is selected among them by T4d. If several independent T2 densities remain and nothing stated here selects one (the generalized-Gibbs ambiguity), T4b is NOT-MET.
- **T4c, additivity under composition.** For disjoint regions A and B, the total on A ∪ B equals the sum of the totals up to a boundary term bounded by c·|∂A ∩ ∂B| with c independent of the state; for two non-interacting copies the totals add exactly.
- **T4d, correspondence.** At α = 1/d, on states without alphabet-boundary crossings that vary slowly on the lattice scale, ρ agrees with μ times the real wave energy density of SM:296's E, plus λ and a coboundary, to leading order in the gradient expansion.
- **T4e, interface only (AW-E).** Whether the candidate has a nonconstant visible part that coexists with hidden influence on V. This comes from SUBSTATE-1's unreviewed marker AW-E (branch head `074cb7db`, provenance). It is reported and is not a gate for any label (OQ-5).

## 3. Questions

- **Q1 (T1).** Inventory and local currents of the degree ≤ 2 mod-q invariants for class P.
- **Q2 (T2).** For class P: is there a nontrivial real density of some finite range, translation-invariant or Γ′-periodic?
- **Q3 (T3).** For each T2 density found: does a finite-range current exist?
- **Q4 (T4).** For each T2 density found: which of T4a–T4d are met; T4e reported.
- **Q5 (scope edges, optional).** d = 1 with α² ≢ 1; composite q where D4 does not close.

## 4. Methods

### 4.1 Paper derivation (primary)

Literature on conserved quantities of cellular automata is read first-hand before it is used (§9, CK-C). Candidates: Hattori and Takesue 1991; Pivato 2002; Kari and Taati 2015; Formenti, Kari and Taati 2011; Takesue 1987 (EVIDENCE §5). No step rests on an unread source.

- **D1, character reduction.** Expand ρ in characters of ((ℤ/qℤ)²)^W. F acts on characters through its dual F̂, and a translation acts by a monomial. Planned statement: the nontrivial T2 densities of range r correspond to finitely supported dual patterns κ ≠ 0 whose F̂-orbit modulo translations is finite and stays within range r, which gives F̂^n κ = x^y κ for some n ≥ 1 and y ∈ ℤ^d. Steps to be written and checked:
  - real against complex coefficients;
  - the uniform L ≥ L₀(r) condition against wrap-around at small L;
  - the identification of the trivial space with the vanishing translation-sums (in every dimension, against G3-W1's d = 3 trivial-space amendment).
- **D1′, periodic densities.** The same reduction with translations restricted to Γ′. The relation F̂^n κ = x^y κ stays in the same Laurent ring R², with y ∈ Γ′.
- **D2, monomial eigenvalues.** For prime q, R = F_q[x^{±1}] is a domain, so F̂^n κ = x^y κ needs a unit root of t² − D_n(X)t + 1. The monomial-count step of C-ENV (Proposition 4.1 and Corollary 1.2, REPORT.md Node 4, on `main`) excludes this for d ≥ 2 and α a unit. That record is model-reviewed only (its PRESERVATION.md §3). ENERGY-INV re-derives the step independently, by hand, and does not cite it as established (§A.46 item 7).
- **D3, assembly.** If D1, D1′ and D2 close, Q2 for class P is decided for every finite range, with the scope of §2.1.
- **D4, composite q.** Planned route: CRT splits q into prime powers. For a character of order p^j with finite orbit, p^{j−1}κ is a nonzero order-p character with the same relation over F_p. This needs α a unit mod every p dividing q. If the route fails, composite q is labelled UNDECIDED.
- **D5, T1 currents.** Bilinear algebra for E, Q_B and P_C over ℤ/qℤ.
- **T3 and T4 derivations** run only for a T2 density that is found.

### 4.2 Bounded exact computation (option for execution, if approved)

- **E1, enumeration of conserved densities.** Unknowns: the values of ρ on the window. Each sampled state s on a torus gives one linear equation Q_ρ(F s) − Q_ρ(s) = 0 with integer coefficients.
  - Every true T2 density satisfies every equation, so the solution space contains the true space.
  - The trivial generators are built explicitly and checked to satisfy every equation exactly.
  - Ranks are computed modulo a fixed large prime P; a rank mod P is a lower bound for the rank over ℚ. If the rank mod P of the equations plus the rank mod P of the trivial generators equals the number of unknowns, the solution space over ℚ equals the trivial span. This certifies, exactly, that no nontrivial density exists at that window (**NONE-AT-RANGE-r**).
  - A larger solution space is a CANDIDATE only. It is confirmed by exhaustive conservation on every state for several L, or by proof. No floating point is used anywhere.
- **Bounds.**
  - d = 1: q ∈ {2, 3, 5}; windows of 1 to 3 sites (q = 5 up to 2); L from w + 3 to w + 6.
  - d = 2: q ∈ {2, 3}; windows 1×1, 2×1 and 2×2 (q = 3 up to 2×1); L ∈ {5, 6}.
  - d = 3: q ∈ {2, 3, 5}, window 1; q = 2 also 2×1×1 and 2×2×1; L = 5.
  - α ∈ {1, 1/d where it exists, q − 1}.
  - Sampled states: at least four times the number of unknowns per (class, window, L), seeded and recorded. Exhaustive where q^{2N} ≤ 4·10⁶.
  - Total cost: local, standard library, minutes. No CI dispatch.
- **E1 is independent of D1–D2.** It does not use characters, so agreement is a cross-check. A NONE-AT-RANGE-r result is never promoted to NONE-IN-CLASS without D3.
- **E2, flux solve** (only for a T2 density found). A linear system for J of range r + 1 over ℚ, exact.

## 5. Controls (green before any label)

| Control | Known answer and its source | Pass condition |
|---|---|---|
| C-N | The constant density (N) and the coboundaries are conserved | The trivial span is recovered with its stated dimension |
| C-POS-1 (in family) | d = 1, α² ≡ 1: the movers a_z = u_z − αv_{z+1} and b_z = u_{z+1} − αv_z satisfy a′_z = αa_{z−1} and b′_z = αb_{z+1}, so every function of a alone, or of b alone, that is invariant under multiplication by α is a T2 density. Two-line substitution; R1-INF Prop. 6; G3-HOM §1.2 | D1 returns these orbits; E1 returns G3-HOM's counts (q = 2: 0, 2 and 4 at w = 1, 2, 3; q = 3: 4 at w = 2) |
| C-POS-2 (toy) | Rule 184 conserves the particle number with flux J_i = x_i(1 − x_{i+1}) | E1 finds exactly one nontrivial density at w = 2; E2 finds a current |
| C-POS-3 (toy) | A lattice translation conserves every density | E1 returns the full space |
| C-NEG-1 (hand) | d = 1, q = 2, α = 1, w = 1: no nontrivial single-site density. Hand derivation at S3 from states with one nonzero site; agrees with G3-HOM | E1 and D1 both return none |
| C-NEG-2 | A seeded bijection of the same state set with no locality | E1 returns none at w ≤ 2 |
| C-MOD | E, Q_B and P_C are conserved mod q for symmetric A (SM:296); the asymmetric coupling (Av)_i = v_{i+1} at d = 1, q = 2, L = 3 violates E's conservation | Both reproduced |
| C-LIFT | The integer value of E is not conserved at d = 1, q = 3, L = 5, with witness u = 0, v = (0, 0, 2, 0, 2), E from 8 to 5 (G3-HOM §1.2). At d = 1, q = 2, α = 1, 2E = N_L + N_R as integers | Both reproduced |
| C-T4 (calibration) | d = 1, q = 2, α = 1: E is a T2 density, but the class carries extensively many independent T2 densities (G3-HOM §1.2) | The T4 rule returns T4b NOT-MET there, so EXISTS-MATHEMATICAL-ONLY for that class |
| C-D2 (method) | D2's argument must return the d = 1, α² ≡ 1 eigenvalues αx^{±1} | Reproduced |

A control that fails, or that only restates the formula it checks, voids every label that depends on it (§A.21).

## 6. Exclusions

- **E3.** Closed under decision N. No step uses E3 as a premise, bounds a configuration count, zero-point sum or mode count by an E3 count or entropy, or selects or reopens an E3 reading. T4b's shell entropies are counts on finite tori of the rule, used only to test thermal role. A node that would need more stops as E3-BLOCKED.
- **H-GROW.** Excluded. Site creation is not considered.
- **The #1169 restriction.** No gravitational-mechanism question is investigated. T4a evaluates configuration dependence on the substratum side only; how a candidate would couple to gravity is not analysed (OQ-3).
- **Premises.** None is adopted, weakened or replaced (§A.50 item 6). A density that passes T4 is reported as a candidate, never identified with physical energy.
- **No duplication.** Q-P3, G3-W1, G3-HCOUNT and GRAV-PHYS are not redone (§8).

## 7. Labels and ladder

**Tier labels, per class and generated from the node results:**
- T1: PRESENT{list} or ABSENT; currents CURRENT-mod-q / NO-CURRENT / UNDECIDED per invariant.
- T2: EXISTS (an explicit density, proved conserved); NONE-IN-CLASS (proved for every finite range in the stated class); NONE-AT-RANGE-r (E1 certificate, computational layer); CANDIDATE (E1 surplus, unproved); UNDECIDED.
- T3: CURRENT-EXISTS (explicit J, range stated); NO-CURRENT-IN-CLASS; VACUOUS; UNDECIDED.
- T4: per criterion MET, NOT-MET or NOT-EVALUATED.

**Headline per class** (first match):
1. **VOID**: a control it depends on failed.
2. **SCOPE-STOP**: a needed step is excluded (§6). Stop and put it to the owner.
3. **CONFLICT**: D3 and E1 disagree within their common scope. Reported as UNDECIDED with the conflict, and the unit stops for review.
4. **EXISTS-PHYSICAL-CANDIDATE**: T2 EXISTS, T3 CURRENT-EXISTS, and T4a–T4d MET. Routed to the owner; not an identification.
5. **EXISTS-MATHEMATICAL-ONLY**: T2 EXISTS, and some T4 criterion or T3 is not met (each named).
6. **MOD-Q-ONLY**: T2 NONE-IN-CLASS and T1 PRESENT.
7. **NONE-IN-CLASS**: T2 NONE-IN-CLASS and T1 ABSENT.
8. **UNDECIDED**: anything else, with the missing step named (for example, only NONE-AT-RANGE-r, or a CANDIDATE unproved).

**Scope rule.** Every negative is stated for the class, ranges, periodicity, q and α actually covered. NONE-IN-CLASS for the exact rule says nothing about the rounded rule, other couplings, quasi-local densities with unbounded range, or quantities conserved only on a sector. It is not a general impossibility.

**§A.31 pressure test.** A favourable reading for the framework (any EXISTS label) and the NONE-IN-CLASS label for P both receive it at the weakest steps: D1's trivial-space identification, the uniform-L condition and the real-coefficient step. On failure the ladder is rerun with the finding.

**Productivity test (§A.31), fixed now.** A gem is a decided T2 label for class P (either way, with proof), or a hidden assumption exposed in a statement on `main`. Anything else is record-only. Assumption-watch markers found are recorded for cross-propagation.

## 8. Coordination with Q-P3 and siblings

- **Q-P3** (#873 c.7123396974; rounded rule; planning-only). ENERGY-INV does not study the rounded rule, does not extend or redo G3-W1's 47 classes or G3-HCOUNT, and does not touch `papers/GR.md`.
- **Interface.**
  - ENERGY-INV's labels for the exact rule are an input Q-P3 may cite. Q-P3 decides what, if anything, it infers for the rounded rule. The character method of D1–D2 needs linearity and does not apply to the rounded rule.
  - The T4 criteria are offered as a shared standard stated in advance. They bind Q-P3 only if its plan adopts them.
  - E1 code is not shared with Q-P3 without that unit's own authorization.
  - If both units find candidates, neither identifies either with physical energy.
- **GRAV-PHYS.** Closed. ENERGY-INV returns its labels to Q-H (exact rule) and H-COV's source as inputs. It does not apply GRAV-PHYS's ladder.
- **LAT-EXP.** No overlap: ENERGY-INV makes no statement about expansion.
- **SUBSTATE-1.** AW-E (unreviewed) is reported under T4e only.

## 9. Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Independent plan acceptance; separate owner execution approval | CK-A, S0 and S1: the review verdict and the owner's approval quoted with author and time |
| Plan frozen; cited lines unchanged | CK-B, S2: accepted commit and SHA-256 recorded; cited lines compared with D; a changed line triggers amendment and re-review |
| Sources before first use | CK-C, S2: literature read first-hand and C-ENV Node 4 re-derived, committed strictly before the first commit that uses them |
| Controls green before labels | CK-D, S3: §5 controls committed in a separate earlier commit, checked by ancestry |
| Exactness | CK-E, S4: E1 uses integer and mod-P arithmetic only; seeds, P and sample counts recorded; trivial generators checked to satisfy every equation |
| No adoption; exclusions held | CK-F, S5: no identification or adoption text; every node checked against §6 |
| Off-`main` trace | CK-G, S5 and before landing: EVIDENCE §4 rerun |
| Independent result review | CK-H, S6; owner acceptance at S7 |

Stages: S0 plan review; S1 execution approval; S2 re-pin and sources; S3 controls; S4 derivations (D1, D1′, D2, D3, then D4 and D5) and, if approved, E1 and E2; S5 labels and headline; S6 result review; S7 owner acceptance. A checkpoint not met in form is recorded as unmet; a substitute check needs owner approval (§A.41).

**Stop rule.** The unit stops when every class in §2.1 has a headline and the productivity test has been applied. It stops early on VOID, SCOPE-STOP or CONFLICT, or when the local computation budget of §4.2 is reached, and reports the partial state.

## 10. Feasibility, stated in advance (not results)

- D2's monomial-count step exists on `main` in a neighbouring form (C-ENV Node 4). If D1 closes as planned, Q2 for class P is expected to be decidable on paper for every finite range. The direction is not assumed: the ladder is applied to what S4 derives.
- E1 is expected to be cheap at the stated bounds, and to agree with G3-HOM in d = 1.
- The weakest planned step is D1's identification of the trivial space in d ≥ 2.

## 11. Owner questions (each with a proposed default)

- **OQ-1, scope wording.** The owner's earlier message is not in a readable record; #873 c.7287260174 restates it. Default: the plan works from that restatement.
- **OQ-2, classes.** Default: d = 3 is the target; d = 2 is covered by the same derivation; d = 1 serves as controls only; Q5 is pursued only where D4 reaches it at no extra cost.
- **OQ-3, #1169.** Is T4a, evaluated on the substratum side only with no gravitational coupling analysed, within the general restriction? Default: yes.
- **OQ-4, computation.** Should the execution approval include E1 and E2 at the bounds of §4.2? Default: yes; local, minutes, no CI dispatch.
- **OQ-5, AW-E.** Default: T4e is report-only until SUBSTATE-1's result review is accepted.
- **OQ-6, home.** Default: `verification/programmes/gravity/energy-inv-873-20261130/` on branch `research/energy-inv-873-20261130`, beside its origin.
- **OQ-7, a corpus tension.** G3-HOM §1.2 (on `main`) records that SM:292's "conserves E below only modulo q" fails at d = 1, q = 2, α = 1. Default: ENERGY-INV re-checks it under C-LIFT and reports it to the owner; any manuscript correction is a separate unit.
