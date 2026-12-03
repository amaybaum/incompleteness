# Finite-precision operational equivalence: result of the repair (execution of 02-REPAIR-PLAN)

**Records**

- **Plan.** `02-REPAIR-PLAN.md` accepted at `0b02eddb13a7e75907956f46d173c9a52bad4fc7`, SHA-256
  `f6b3acfd545d27a4940c5ac7608d98adb3cc4e0f7b2e21e0af8df7afdd3a7c97`. Its independent acceptance is recorded
  in `PLAN-REVIEWS.md` at `5d1ca0488a503523f661dd01aa0a472d5feef62c`. The plan is not changed by this
  execution.
- **Authority.** Owner `amaybaum`, 2026-12-03T04:09Z, #914 comment 7367335921: "#1738 — Finite precision:
  Prepare a plan revision correcting D1–D3. Preserve established results and rerun only affected cells.
  Execute after independent plan acceptance, without another owner approval, provided the scope remains
  unchanged." The acceptance records scope as unchanged.
- **Carried evidence, read byte-identical (§A.41).**
  - `PLAN.md` rev3: SHA-256 `370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3`, equal to
    its accepted blob at `f6ffd117`.
  - `RESULT.md`: SHA-256 `d60f978a8df3a19abdde78b494a7aafadeeebe3f800853a97ba5516342fe42bc`, equal to its
    accepted blob at `a3494669`.

  Both were re-hashed at the execution base `5d1ca048`. R§n cites RESULT.md §n. Neither file is edited.
- **Base.** Corpus readings are at `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`, as in PLAN rev3.
  `Main:n` is line n of `papers/Main.md` at `D`.
- **What was done.** Paper derivation and exact algebra only. No script, computation, enumeration or Lean
  build was run, and no literature was consulted.
- **Physical measurement sourcing remains NOT PASSED.** No resolution value is sourced or chosen.
- **Classification line:** consistency; bands unchanged (§A.23).

Labels: [K], [P-main], [P-rec], [EA], [L], [O] as in PLAN, and [PD] as in RESULT.md. The label rule is that
of 02-REPAIR-PLAN §1.1, written "§1.1" below. §n without a prefix refers to 02-REPAIR-PLAN.

***

## RK-1. Readings and controls under the repaired rule

### RK-1.1 Plan-time readings of 02-REPAIR-PLAN §2.2

**(a) The E2 lower bound holds for the per-protocol envelope. Re-derived: green [EA].**
- R§3.2's general lower bound fixes R, with its preparation differences α, β and its read vectors f, h. It
  then uses four constraints: f·α ≥ 1 − 2s, |f·β| ≤ 2s, h·β ≥ 1 − 2s and |h·α| ≤ 2s.
- Each constraint concerns one K = 1 protocol (one preparation and one read) and needs only that R's
  probability in that protocol lies within s of its nominal value.
- In g^pp, R is fixed outside the supremum and the envelope member M′_π may change with π. Every member
  of E_r^pp still gives each K = 1 probability within r_P + r_I of nominal (PLAN §3.2), so the four
  constraints hold with s = r_P + r_I + ε whenever g^pp(r, 1) ≤ ε.
- The rest of the argument (necessity of |f + h| + |f − h| ≤ 1, and the bound 1/|α + β| + 1/|α − β| ≥ 1/√2)
  is a statement about R alone.
- Hence g^pp(r, 1) > ε whenever r_P + r_I + ε < (2 − √2)/8, and F^pp = F = 1 there.

**(b) F^pp = F on passive W₂, under D and under D^w. Re-derived: green [EA].**
- Passive W₂ has exactly one protocol at each horizon K′.
- For fixed R and a fixed target law q, the K′-prefix record law of each side is the marginal of its K-law.
  Total variation does not increase under marginalization, so TV_{K′}(q) ≤ TV_K(q) for K′ ≤ K.
- Under D^w the same holds: a width-w observer of the K′-prefix is a width-w observer of the K-record that
  ignores the last K − K′ symbols, so its margin at K′ is at most the supremum at K.
- Then:
  - g(K; c) = inf_R min_q max_{K′≤K} TV_{K′}(q) = inf_R min_q TV_K(q);
  - g^pp(K; c) = inf_R max_{K′≤K} min_q TV_{K′}(q).
- The K′ = K term gives g^pp ≥ inf_R min_q TV_K(q) = g, and g^pp ≤ g holds in general. So g^pp = g at
  every K and c, and F^pp = F.
- Adaptive variants of W₂ are not covered.

### RK-1.2 Self-check errata recorded from the plan review

Neither erratum changes a rule of §1.1, a rerun cell or a control's expected answer.

- **E1, the K-ENT sensitivity flip (02-REPAIR-PLAN §5.2).** The plan states the flip at r_P + r_I ≥ 1/2. The
  K-ENT reading uses |q − 1/2| ≤ r_P + r_I as a bound, which need not be attained. Re-derived [EA]:
  - For pure states, trace distance is sin(Δ/2), with Δ the Bloch angle between them.
  - At r_I = 0, a preparation within r_P = 1/2 of X+ is at most 60° from x. Its Z-outcome probability is
    therefore at least (1 − cos 30°)/2 = (1 − sin 60°)/2 ≈ 0.067. A mixed state lies inside the ball and
    does no better.
  - |0⟩ lies at trace distance sin 45° = 1/√2 from X+.

  So the flip holds at r_P ≥ 1/√2 with r_I = 0. There, E_r contains the deterministic member with X+
  replaced by |0⟩. The constant-output carrier reproduces it exactly, so F = ∞ at the control's c and
  𝒰 = {c}. Its laws are those of one fixed finite carrier, so CL holds. The label is TARGET-CLASSICALIZED
  (uniform), not HIDDEN-BY-HORIZON.
- **E2, K-REM on a finite net (02-REPAIR-PLAN §5.2 and §5.3).** The plan labels it TARGET-CLASSICALIZED
  (uniform). Re-derived [EA]:
  - The net contains X+ and the Z read, so for each fixed finite carrier K repeated rounds give
    D_K ≥ 1 − |C|·2^{−K} (the K-ENT form at q = 1/2, r = 0). So F(c) < ∞ for every c, and 𝒰 = ∅. The
    argument needs only one preparation–effect pair whose outcome probability lies in (0, 1); with
    probability q it gives D_K ≥ 1 − |C|·max(q, 1 − q)^K.
  - Main:494 and the response-table extension at Main:530 give an exact finite realization at each finite
    horizon, so F̄ = ∞.
  - F is nondecreasing in c and finite at each c. So a schedule with F(c(K)) > K has c(K) unbounded, and
    it reaches a c with N(c) ≥ N(r_S). There the net's single-shot behaviour factors through N(r_S)
    states, so CL(0; c) holds.

  So every schedule has CL holding at some K, and the label is TARGET-CLASSICALIZED (at fixed horizon). This
  exercises the row that §5.3 recorded as having no control.

### RK-1.3 Controls under Q-DEF, evaluated under §1.1

The substantive content of every control is carried from R§2.1–§2.2 unchanged. Only the label is decided
here.

| Control | Inputs under §1.1 | Label | Known answer | Status |
|---|---|---|---|---|
| K-QM | 𝒦_O = ∅; D_∞ = 0 at its fixed capacity, so F = ∞ and 𝒰 = {c}; CL fails (𝒦_O empty) | REMOVED (uniform) | D_∞ = 0; not classicalized | green |
| CC-COH | r = 0, so E_0 = E_0^pp = {exact rotation} and F^pp = F; one capacity; d(1) = 0 gives F ≥ 2; d(K₀) ≥ 1/2 > ε gives F ≤ K₀ (R§2.1), for every ε ∈ [0, 1/2) | HIDDEN-BY-HORIZON, K_max = F − 1 ∈ [1, K₀ − 1] | HIDDEN-BY-HORIZON, never uniformly ε-equivalent for ε < 1/2 | green on all of [0, 1/2) |
| K-CAL | r_P = 0, r_I = 2 sin(π/48), ε ∈ [0, 0.0024); all protocols at K = 1, so F, F^pp ∈ {1, ∞}; g > 0.0193/8 > ε gives F = 1; g^pp = 0 gives F^pp = ∞ (R§2.1) | HIDDEN-BY-CALIBRATION | HIDDEN-BY-CALIBRATION at this r_I | green |
| K-REM, continuum, r = 0, ε > 0 | 𝒜_G, all finite c, K_O = 1; 𝒰 = ∅ (K-ENT form on W₃ repetitions, §1.3); F̄ = ∞ (Main:610); CL(0; c) fails at every finite c (Main:572, unboundedness imported [55]) | REMOVED-AT-FIXED-HORIZON | the same | green |
| K-REM, continuum, r = 0, ε = 0 | F(c) = 1 at every finite c (Main:572, [55]); F^pp = F (r = 0); K_O = 1 finite | PERSISTS | the same | green |
| K-REM, finite net | erratum E2 | TARGET-CLASSICALIZED (at fixed horizon) | exact N(r_S)-state model, which the plan's known answer records | green |
| K-REM, continuum, r > 0, r_P + r_I < 1/2, ε < 1 | E_r contains a member that rounds the continuum onto a finite net (R§2.2, reading (A); R§2.3, D3). That member is a finite-net model, so E2's argument applies to it with its net size in place of N(r_S): 𝒰 = ∅ (every member of E_r keeps outcome probabilities in [1/2 − r_P − r_I, 1/2 + r_P + r_I], so D_K ≥ 1 − |C|·m^K with m < 1, and ε < 1), F̄ = ∞ (exact finite-horizon realization of the member, Main:494, Main:530), and every schedule reaches a c where CL(r; c) holds | TARGET-CLASSICALIZED (at fixed horizon) | not part of the plan's known answer, which is stated at r = 0 | — (no expectation) |

| K-ENT | one fixed \|C\|, r_P + r_I < 1/2, ε ∈ [0, 1), passive W₂; F ≤ (log\|C\| + log(1/(1 − ε)))/log(1/m) + 1 < ∞ with m ≤ 1/2 + r_P + r_I < 1 (R§2.1); F^pp = F (RK-1.1(b)); OB-2 has no finite K_O | HIDDEN-BY-HORIZON, for every R including a deterministic first outcome (K_max = 0) | HIDDEN-BY-HORIZON under D | green |
| K-PAR | one fixed \|C\|, w ≥ 2, ρ = 2(r_P + r_I) < 1, ε < (1 − ρ)/2; F(c) ≤ 2·3^{\|C\|/3} (R§2.1, R§4.2); F^pp = F (RK-1.1(b)); no finite K_O | not uniform; HIDDEN-BY-HORIZON | not uniform under D^w, w ≥ 2 | green |

*The r = 0 qualifier on the two continuum rows and the r > 0 row were added after the result review. The
labels of the r = 0 rows and their status are unchanged.*

Controls without a label in their known answer (K-COH, K-TOY, K-R1, K-DIAG) are carried green from R§2.1–§2.2
and are not rerun.

**Sensitivity.** Each label check can fail. The flips of §5.2 were re-checked, with K-ENT's flip as corrected
by E1:
- K-CAL at r_I = 0 gives PERSISTS.
- CC-COH at p = 0, θ = π/4 gives PERSISTS.
- K-ENT at r_P ≥ 1/√2, r_I = 0 gives TARGET-CLASSICALIZED (uniform).

K-QM fails if CL held for an empty 𝒦_O, or if F < ∞ at D_∞ = 0. Neither holds.

**RK-1 outcome.** Every control is green under §1.1. Summary rule 1 cannot fire from a control failure, and
the voids recorded in R§2.3 (H-CAL, every CR-RH and every CR-UN cell) are lifted. This section is committed
before any cell is relabelled.

***

## RK-2. Cells, table and summary

Each cell applies §1.1 to content carried from RESULT.md. No derivation is added beyond RK-1.1 and the
applications of carried bounds written out in each cell. Scope is that of PLAN rev3: every negative is
scoped to its realization class and carrier constraint, its access, its witness family, its metric, the
resolution model of PLAN §3, and non-drifting, history-independent deviations. TARGET-CLASSICALIZED is never
counted as quantum operational equivalence. 𝒜_G results are representations from supplied data.

### RK-2.1 OB-1 (K_O = 1)

**C1, OB-1 / 𝒜_G / D / (C).** CL uses the carrier-free 𝒦_1 (§1.1). The cell assumes |C_V| ≥ 2.
- 𝒰 is not empty for every r ≥ 0 and ε ≥ 0. W₁ is a finite action-labelled family of horizon at most 3,
  so Main:494 gives a finite realization reproducing the exact W₁-laws at some finite c₀ (R§3.4). That
  realization's g is 0 at every K, and so is g at every r, since M ∈ E_r(M).
- CL holds wherever N(c) ≥ 4. M ∈ E_r(M), and M's W₁-laws are those of the four-state diagonal carrier
  (K-TOY, R§2.1, R§3.4), which embeds in 𝒞_diag on any N ≥ 4 states. K-TOY covers all of W₁, including
  the Hadamard: the swap (z, x) ↦ (x, z) on the four ontic states maps Z± ↔ X±, as the Hadamard does, and
  is a permutation of the carrier.
- At ε = 0, F(c) = ∞ means exact reproduction by a finite classical carrier of at most N(c) states, so CL
  holds at every c ∈ 𝒰 (§1.1, ε = 0 paragraph).
- At ε > 0, a capacity with N(c) < 4 can be admissible only when |C_V| ≤ 3.
  - For |C_V| = 2 it is c = 0, a two-state carrier. Its K = 1 laws are affine in one parameter, so
    R§3.1(a) gives g(r, 1; 0) > ε whenever r_P + r_I + ε < 1/4, and c = 0 ∉ 𝒰 there.
  - For |C_V| = 3 the three-state case is not decided by carried content.

**Label.**
- r = ε = 0: **TARGET-CLASSICALIZED (uniform)**, as a representation.
- Also TARGET-CLASSICALIZED (uniform) for every r and ε when |C_V| ≥ 4, and when |C_V| = 2 with
  r_P + r_I + ε < 1/4.
- OPEN otherwise. First unsupported link: whether a carrier with N(c) < 4 attains F = ∞ at that (r, ε)
  (mathematical).

**C2, OB-1 / 𝒜_a^free / D / (C).** r*₁ = 0 (K-TOY); coverage not decided. **Not targeted** (PLAN §7.1); no
label is printed.

**C3, OB-1 / 𝒜_a^DIM / D / (C).** 𝒦_1 at d = 2.
- **r_P + r_I + ε < 1/4.** R§3.1(a), (b) give g(r, 1) > ε for every member of the class. R§3.1 states that
  the bound holds protocol by protocol, so g^pp(r, 1) > ε as well. Hence F̄ = F̄^pp = 1, and K_O = 1 is
  finite.
- **Above that region,** F is not decided. Under structure rule (c) (conditional), R§3.1(c) gives
  g(r, 3) > ε, and so F̄ ≤ 3, whenever 22r_I + 9ε < 1/4. Whether F = F^pp, and which of the three
  non-removal labels holds, is not decided.
- **D2:** no removal is inferred at ε > 0 from r*₁. The r-form statements (r*₁ ≥ 1/4 in r_P + r_I; √2/4 on
  the preparation axis; [1/√2, ‖L_z − L_{(x+z)/√2}‖_⋄] on the instrument axis) are carried as content.

**Label.** **PERSISTS** for r_P + r_I + ε < 1/4. **OPEN** above, and OPEN (conditional on rule (c)) with
F̄ ≤ 3 where 22r_I + 9ε < 1/4. First unsupported link: the Q1-C r-form frontier (mathematical: a
diamond-norm optimization over qubit instruments), and rule (c) for T_R (input, δ-record F3).

**C4, OB-1 / 𝒦_1^E2 / D / (C).** R§3.2 gives g(r, 1) > ε whenever r_P + r_I + ε < (2 − √2)/8, and RK-1.1(a)
gives the same for g^pp. So F̄ = F̄^pp = 1. Above, the single-shot threshold lies in [(2 − √2)/8, 0.1376]
(exactly (2 − √2)/4 with preparations fixed at the target states), and sequences are not decided.

**Label.** **PERSISTS** for r_P + r_I + ε < (2 − √2)/8. **OPEN** above; sequences OPEN. First unsupported
links:
- the exact single-shot value over free preparations (mathematical);
- a statement on post-measurement states under E2's encoding (mathematical scope of E2).

### RK-2.2 OB-2 (no finite K_O)

**C5, OB-2 / any fixed finite carrier / D / (C).** One capacity per carrier, |C| = |C_V|·e^c.
- **r_P + r_I < 1/2.** K-ENT (R§2.1, R§4.1) gives F ≤ (log|C| + log(1/(1 − ε)))/log(1/m) + 1 < ∞, with
  m ≤ 1/2 + r_P + r_I. RK-1.1(b) gives F^pp = F, and OB-2 has no finite K_O.
- **r_P ≥ 1/√2, r_I = 0.** Erratum E1: E_r contains the deterministic member, and the constant-output
  carrier gives F = ∞ with CL holding.

**Label.**
- **HIDDEN-BY-HORIZON** for r_P + r_I < 1/2, with K_max = F − 1 ≤ (log|C| + log(1/(1 − ε)))/log(1/m).
- **TARGET-CLASSICALIZED (uniform)** at r_P ≥ 1/√2, r_I = 0. This rests on erratum E1, re-derived at
  RK-1.2.
- OPEN for the rest of r_P + r_I ≥ 1/2. First unsupported link: the extreme Z-outcome probability over
  E_r there (mathematical, exact algebra).

**C6, OB-2 / 𝒜_G / D / (C).** r_P + r_I < 1/2, ε ≥ 0.
- For each finite c, K-ENT gives F(c) < ∞, so 𝒰 = ∅.
- ε > 0: Main:610 gives c(K, ε) with F(c(K, ε)) > K, for adaptive protocols included, so F̄ = ∞.
- ε = 0, passive W₂: R§4.2's lower-bound carrier gives F̄ = ∞ (carried in 02-REPAIR-PLAN §3 with Q2b).
  - Its hidden sector holds s ∈ {0, 1}^K and a counter i ∈ ℤ_K, with φ(o, s, i) = (o ⊕ s_i, s, i + 1).
    The capacity is c(K) = ln(K·2^K) = K ln 2 + ln K.
  - Under the prior o = 0, s uniform, i = 0, the visible bits after steps 1, …, K are the prefix XORs of s.
    These are independent and fair, so the record law at every horizon K′ ≤ K is the nominal i.i.d. law
    with q = 1/2.
  - The nominal theory M lies in every E_r, so g(r, K; c(K)) = 0 ≤ ε, and F(c(K)) > K.
- CL fails at every c. Each member of E_r gives passive W₂ an i.i.d. record with outcome probability
  q ∈ [1/2 − r_P − r_I, 1/2 + r_P + r_I] ⊂ (0, 1), under one fixed M′ (H-CAL). Against it, every fixed
  finite carrier has D_K ≥ 1 − |C|m^K > 0 for large K (K-ENT), so no member's laws are those of one fixed
  finite carrier at every horizon.

The closure argument above does not use ε, so CL fails at ε = 0 as well.

**Label.** **REMOVED-AT-FIXED-HORIZON**, as a representation:
- at ε > 0 with c(K) linear in K and growing in 1/ε (Main:610; exact-arithmetic hypotheses);
- at ε = 0 for passive W₂ with c(K) = K ln 2 + ln K.

At ε = 0 W₂'s adaptive variants are not decided. First unsupported link: an exact finite-horizon realization
covering W₂'s adaptive variants (mathematical). For r_P + r_I ≥ 1/2 the cell is OPEN, since the K-ENT bound
behind 𝒰 = ∅ and the failure of CL is not carried there.

**C7, OB-2 / fixed carrier / D^w, w ≥ 2 / (C).** Passive W₂; ρ = 2(r_P + r_I) < 1, ε < (1 − ρ)/2.
- K-PAR gives F(c) ≤ 2·3^{|C_V|e^c/3} < ∞ (R§4.2).
- RK-1.1(b) gives F^pp = F, and OB-2 has no finite K_O.

**Label.** **HIDDEN-BY-HORIZON**, with max{K : K ln 2 + ln K ≤ c} ≤ K_max(ε, c, w) < 2·3^{|C_V|e^c/3}. The
interior of the K_max bracket is OPEN; the label does not depend on it. Adaptive variants are not covered.

**C8, OB-2 / fixed-basis passive records / (S).** Soundness quantity at the fixed dimension
d′ = |C_V|·|C_H|.
- R§4.3: U_φ reproduces the passive record law exactly at every horizon, so F = ∞ and 𝒰 contains the
  cell's capacity. The support is [K] at each K, with the K-independence of the witness read from the
  proof term [PD].
- CL_S holds by Main:560 (S ⇔ D ⇔ Q_fb): the fixed-basis Born laws of the assigned system are exactly the
  laws of a classical stochastic process on a finite carrier.

**Label.** **TARGET-CLASSICALIZED (uniform)** [K at each K; PD for uniformity in K]. Interventions (W₂'s
adaptive variants) are outside this cell.

### RK-2.3 OB-3 (K_O = 1)

**C9, OB-3 / 𝒜_G / D / (C), the K-REM cell, with 𝒦_3 at N(c) (§1.3).** The labels are those of RK-1.3:
- continuum, r = 0, ε > 0: **REMOVED-AT-FIXED-HORIZON**;
- continuum, r = 0, ε = 0: **PERSISTS**;
- continuum, r > 0 with r_P + r_I < 1/2 and ε < 1: **TARGET-CLASSICALIZED (at fixed horizon)**, by E2's argument applied to the member
  rounded onto a finite net (RK-1.3);
- finite r_S-net: **TARGET-CLASSICALIZED (at fixed horizon)**, by erratum E2.

These rest on Main:572's imported unboundedness [55] and on Main:610's exact-arithmetic hypotheses.

### RK-2.4 H-CAL

K-CAL is green under §1.1 (RK-1.3), so H-CAL is restored as a load-bearing hypothesis. Its support is
unchanged: consistent / UNDETERMINED / OPEN (PLAN §4). None of the carried bounds of R§3 uses it. C6's
closure argument uses it, in the form one M′ for all horizons.

### RK-2.5 Per-obstruction verdict table

Coverage (C) and soundness (S) are kept apart. The "PROVISIONAL-ON-INPUTS" column (PLAN §7.2) reads "no"
throughout: every deciding input is on `main`.

| Obstruction / class / metric | Dir. | Label (§1.1) | r*_O, thresholds, K_max, c(K) | Load-bearing hypotheses (support: math / phys / emp) |
|---|---|---|---|---|
| OB-1 / 𝒜_G / D | C | TARGET-CLASSICALIZED (uniform) at r = ε = 0, as a representation; likewise at every (r, ε) for \|C_V\| ≥ 4, and for \|C_V\| = 2 with r_P + r_I + ε < 1/4; OPEN otherwise | r* = 0, attained (K-TOY); exact realization at finite c (Main:494) | supplied quantum data (IMP-3) |
| OB-1 / 𝒜_a^free / D | C | not targeted | r*₁ = 0 (K-TOY) | — |
| OB-1 / 𝒜_a^DIM / D | C | PERSISTS for r_P + r_I + ε < 1/4; OPEN above; OPEN (conditional on rule (c)) with F̄ ≤ 3 where 22r_I + 9ε < 1/4 | s-form threshold 1/4, exact (single shot and all of W₁ without composition); r*₁ ≥ 1/4 (r_P + r_I), √2/4 on the preparation axis, [1/√2, ‖L_z − L_m‖_⋄] on the instrument axis; joint frontier OPEN | H-RES-P, H-RES-I, H-RES-M: consistent / PARTIAL / OPEN; H-CAL (RK-2.4); H-obs for the physical observer (open); ι-DIM (vacuous for the second-order update, R§1) |
| OB-1 / 𝒦_1^E2 / D | C | PERSISTS for r_P + r_I + ε < (2 − √2)/8; OPEN above; sequences OPEN | single-shot threshold in [(2 − √2)/8, 0.1376], exact value OPEN; (2 − √2)/4 exactly with preparations fixed at the target states | E2's hypotheses at E2's record status |
| OB-1 / 𝒜_a + ext. (b), (c) / D | C | OPEN (conditional), carried | — | extension inputs not supplied; C-a(sharp) undetermined |
| OB-1 / 𝒜_a / D | S | exact per family (N3); history level at its standing; not targeted, carried | — | product prior, ledger items as in N3 |
| OB-2 / any fixed finite carrier / D | C | HIDDEN-BY-HORIZON for r_P + r_I < 1/2; TARGET-CLASSICALIZED (uniform) at r_P ≥ 1/√2, r_I = 0; OPEN otherwise | K_max ≤ (log\|C\| + log(1/(1 − ε)))/log(1/m) | H-RES-P, H-RES-I (as above) |
| OB-2 / 𝒜_G / D | C | REMOVED-AT-FIXED-HORIZON (r_P + r_I < 1/2): ε > 0, and ε = 0 for passive W₂; as a representation. OPEN at ε = 0 for adaptive variants, and for r_P + r_I ≥ 1/2 | c(K) linear in K, growing in 1/ε (Main:610); c(K) = K ln 2 + ln K at ε = 0, passive (R§4.2) | supplied data; H-CAL |
| OB-2 / fixed carrier / D^w, w ≥ 2 | C | HIDDEN-BY-HORIZON (passive W₂, ε < (1 − ρ)/2) | max{K : K ln 2 + ln K ≤ c} ≤ K_max < 2·3^{\|C_V\|e^c/3}; interior OPEN; adaptive variants not covered | H-RES-O: consistent / ABSENT (rests on (xv)) / OPEN; H-RES-S likewise |
| OB-2 / fixed-basis passive records | S | TARGET-CLASSICALIZED (uniform) | d′ = \|C_V\|·\|C_H\|; [K] at each K, uniformity [PD] | none beyond the carrier |
| OB-3 / 𝒜_G / D | C | REMOVED-AT-FIXED-HORIZON (continuum, r = 0, ε > 0); PERSISTS (continuum, r = 0, ε = 0); TARGET-CLASSICALIZED at fixed horizon (finite net; continuum at r > 0 with r_P + r_I < 1/2, ε < 1) | N(c) = \|C_V\|·e^c (§1.3); N(r_S) finite at r_S > 0 | Main:572's imported unboundedness [55]; Main:610's hypotheses |

Capacity scaling is carried from R§5 unchanged.

### RK-2.6 Summary line (first match of PLAN §7.2)

1. **VOID: does not fire.**
   - Every control is green under §1.1 (RK-1.3).
   - RK-1 was committed before RK-2.
   - No resolution value or threshold was fixed after a cell it decides.
2. **CIRCULAR: does not fire.**
   - No quantum structure enters a hypothesis.
   - The one per-protocol fit (K-CAL) is labelled HIDDEN-BY-CALIBRATION, not consistent.
   - 𝒜_G cells (C1, C6, C9) are printed as representations.
   - C8's quantum assignment is the soundness conclusion, not a hypothesis.
3. **REMOVES (conditional): does not fire.** The Q1-ext cell is OPEN, not REMOVED.
4. **INCONCLUSIVE: fires.** These deciding cells stay OPEN:
   - Q1-C's joint r-form frontier;
   - Q1-E2's exact single-shot value and its sequences;
   - Q1-ext;
   - Q2b's interior.

   Q2-S is decided (C8). This is the outcome stated in advance in 02-REPAIR-PLAN §4.

**Summary label: INCONCLUSIVE.** The table, not the summary line, is the verdict.

## RK-2.7 First unsupported links

- **Verdict level (mathematical).** The first deciding open cell in PLAN §5.3's order is Q1-C. Its link is
  the r-form frontier off the preparation axis, a diamond-norm optimization over qubit instruments (a
  computation not authorized by PLAN §11). Under composition, structure rule (c) for T_R is an input (δ-record
  F3, open).
- **Q1-E2 (mathematical).**
  - The exact single-shot value over free preparations, between (2 − √2)/8 and 0.1376.
  - A statement on post-measurement states under E2's encoding, for sequences.
- **Q1-ext.** C-a(sharp) (mathematical) and the extension input (physical: not supplied).
- **Q2b (mathematical).** A generator fooling width-w observers with seed length o(K), from a first-hand
  source or derived here.
- **Non-deciding cells left OPEN in part.**
  - C1: N(c) < 4 carriers at ε > 0.
  - C5: r_P + r_I ≥ 1/2 off the E1 point.
  - C6: W₂'s adaptive variants at ε = 0, and r_P + r_I ≥ 1/2.

  Each is a mathematical link named in its cell.
- **Physical (separate).**
  - H-RES-P, H-RES-I and H-RES-M are PARTIAL physically.
  - H-RES-S and H-RES-O have no independent physical justification beyond (xv).
  - H-CAL is UNDETERMINED.
  - No resolution value is sourced; physical measurement sourcing remains NOT PASSED.

## RK-2.8 Input trace (§A.42 item 8)

| Reference | Used for | Class |
|---|---|---|
| #914 comment 7367335921 | authority for the repair and its execution | provenance |
| `02-REPAIR-PLAN.md` at `0b02eddb`, `PLAN-REVIEWS.md` at `5d1ca048` | rule, rerun list, acceptance | support in this directory (branch; lands with this record) |
| `RESULT.md` at `a3494669`, `PLAN.md` at `f6ffd117` | carried content and definitions | support in this directory (branch; lands with this record) |
| `papers/Main.md` at `D`: lines 494, 530, 560, 572, 610 | exact realizations, S ⇔ D ⇔ Q_fb, factorization obstruction, uniform continuum realization | support on `main` |
| `OIBridge/Equivalence.lean` at `D` (via R§4.3) | C8 | support on `main` [K] |
| δ-record, Lemma E2, AOP-INTERFACE-2 records at `D` (via R§3) | inputs at their standing | support on `main` |
| [55] (via Main:572) | imported unboundedness | imported by Main; not read here |

No input is upgraded. The plan, prior result and reviews this record uses are in its own directory on the
branch that lands it.

## RK-2.9 What this result does not establish

- It sources no physical resolution and does not decide on which side of any threshold physical apparatus
  lies.
- It derives no quantum structure; 𝒜_G results are representations from supplied data.
- It adopts no hypothesis, posit or extension input, changes no manuscript, and amends neither PLAN.md nor
  02-REPAIR-PLAN.md.
- It is a model-written paper result pending the independent result review the plan requires.
