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
    D_K ≥ 1 − |C|·2^{−K} (the K-ENT form at q = 1/2, r = 0). So F(c) < ∞ for every c, and 𝒰 = ∅.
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
| K-REM, continuum, ε > 0 | 𝒜_G, all finite c, K_O = 1; 𝒰 = ∅ (K-ENT form on W₃ repetitions, §1.3); F̄ = ∞ (Main:610); CL(0; c) fails at every finite c (Main:572, unboundedness imported [55]) | REMOVED-AT-FIXED-HORIZON | the same | green |
| K-REM, continuum, ε = 0 | F(c) = 1 at every finite c (Main:572, [55]); F^pp = F (r = 0); K_O = 1 finite | PERSISTS | the same | green |
| K-REM, finite net | erratum E2 | TARGET-CLASSICALIZED (at fixed horizon) | exact N(r_S)-state model, which the plan's known answer records | green |
| K-ENT | one fixed \|C\|, r_P + r_I < 1/2, ε ∈ [0, 1), passive W₂; F ≤ (log\|C\| + log(1/(1 − ε)))/log(1/m) + 1 < ∞ with m ≤ 1/2 + r_P + r_I < 1 (R§2.1); F^pp = F (RK-1.1(b)); OB-2 has no finite K_O | HIDDEN-BY-HORIZON, for every R including a deterministic first outcome (K_max = 0) | HIDDEN-BY-HORIZON under D | green |
| K-PAR | one fixed \|C\|, w ≥ 2, ρ = 2(r_P + r_I) < 1, ε < (1 − ρ)/2; F(c) ≤ 2·3^{\|C\|/3} (R§2.1, R§4.2); F^pp = F (RK-1.1(b)); no finite K_O | not uniform; HIDDEN-BY-HORIZON | not uniform under D^w, w ≥ 2 | green |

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
