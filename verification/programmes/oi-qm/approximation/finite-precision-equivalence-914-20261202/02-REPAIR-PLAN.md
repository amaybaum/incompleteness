# Finite-precision operational equivalence: repair plan for D1–D3 (revision of PLAN rev3, §5.2 and §5.1 only)

This file revises PLAN.md rev3 (`f6ffd117a385818427485d72ba74c5ac2eef906d`, SHA-256
`370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3`), which stays unchanged as the plan that was
executed. It corrects the three plan defects disclosed in RESULT.md at `a3494669` (SHA-256
`d60f978a8df3a19abdde78b494a7aafadeeebe3f800853a97ba5516342fe42bc`, accepted at `9e807182`), §2.3, and
nothing else. RESULT.md stays unchanged. Every provision of PLAN rev3 not replaced below stays in force.

## 0. Standing

- **Authority.** Owner `amaybaum`, 2026-12-03T04:09Z, #914 comment 7367335921: "#1738 — Finite precision:
  Prepare a plan revision correcting D1–D3. Preserve established results and rerun only affected cells.
  Execute after independent plan acceptance, without another owner approval, provided the scope remains
  unchanged." The same record: "Minimize verification and procedural complexity. Reuse established evidence
  wherever applicable." The earlier execution record, #914 comment 7366688339 (2026-12-03T03:33:13Z), keeps
  time-drifting and history-dependent deviations out of scope.
- **Scope unchanged.** The questions (PLAN §5.3), realization classes (§3.5), witness families and
  obstructions (§5.1), envelopes and metrics (§3), hypotheses (§4), controls and their known answers (§6),
  and the exclusion of drifting and history-dependent deviations are those of PLAN rev3. No premise,
  hypothesis, question or class is added.
- **Goal link (§A.47).** #1216 Level B and #914's OI–QM target, as PLAN rev3 states. The repair decides
  whether the cells rev3 left void receive labels from a rule that does not pre-empt them. It is a
  correction of a disclosed plan defect.
- **Base.** `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94` for all corpus readings, as in rev3. Evidence
  reused is RESULT.md at `a3494669`, cited as R§n.
- **Writer, review, landing.** Writer: the coordinating session's designated executor. One independent
  non-author review of this file before execution; one independent non-author review of the rerun result,
  with one delta check if needed (§A.41: cycles fixed in advance). Landing as PLAN rev3 states (PR #1738,
  separate owner approval for merge).
- **Paper-only.** No computation, enumeration or Lean build, as PLAN §11.

***

## 1. Corrections

### 1.1 D1: the label rule (replaces PLAN §5.2's first-match order and its PERSISTS clause)

**Defect (R§2.3).** First-match order put PERSISTS, defined at a fixed base horizon K_O, before
HIDDEN-BY-HORIZON and HIDDEN-BY-CALIBRATION. K-CAL (all protocols at K_O = 1) could never reach
HIDDEN-BY-CALIBRATION, and CC-COH (K_O = 2, agreement at K = 1) was forced to PERSISTS for ε < sin²(2θ)/2.

**Quantities.** For a cell with realization class 𝒜_O, witness family W_O, resolution r, tolerance ε and
capacity bound c, with g_O and g_O^pp as defined in PLAN §5.2 (unchanged):

- F(c) = min{K ≥ 1 : g_O(r, K; c) > ε}, and F(c) = ∞ if there is none;
- F^pp(c) = the same with g_O^pp.

g_O and g_O^pp are nondecreasing in K (a supremum over |π| ≤ K) and nonincreasing in c (an infimum over
cap ≤ c), and g_O^pp ≤ g_O. So F and F^pp are nondecreasing in c and F^pp(c) ≥ F(c). K_max(ε, r, c) =
F(c) − 1.

**Admissible c.** A cell states its capacity range. A cell at one capacity bound (a single-theory control
under Q-DEF, K-ENT, K-PAR, a "fixed finite carrier" cell) has that c only. A cell whose class has unbounded
capacity (𝒜_G) ranges over all finite c. Write F̄ = sup F(c) and F̄^pp = sup F^pp(c) over the admissible c.
For a cell with several admissible c, comparisons of F̄ and F̄^pp compare these suprema, so F̄^pp > F̄ is the
limit in c of PLAN §5.2's condition.

**Closure predicate.** For a coverage (C) cell, CL(r; c) holds iff E_r(M) contains a theory whose W_O-laws
lie in 𝒦_O, where 𝒦_O is taken at carrier size N(c) = |C_V|·e^c when its carrier size is not fixed by
§5.1. This applies to 𝒦_3 (§1.3) and to 𝒦_1 for the OB-1 / 𝒜_G and OB-1 / 𝒜_a^free cells, where CL uses
the W₁-laws of theories in 𝒞_diag on N(c) states, without the d = 2 carrier constraint. This is the reading
rev3 already applies in §5.1 (the 𝒜_G / 𝒜_a^free split) and §7.1 (r* = 0 attained by the four-state diagonal
carrier, K-TOY). For OB-1 / 𝒜_a^DIM and 𝒦_1^E2, 𝒦_1 stays at d = 2. For a soundness (S) cell, CL_S(c)
holds iff the W_O-laws of the assigned quantum system Q_{N′} lie in 𝒦_O^S, the laws of a classical
stochastic process on a finite carrier. For passive fixed-basis records, Main:560 (S ⇔ D ⇔ Q_fb) gives that
the fixed-basis Born laws of Q_{N′} are exactly such laws, so CL_S holds there. The classicalization
threshold r*_O of PLAN §5.2 is the boundary of CL and is printed as content; the labels use CL pointwise.

**Removal sets.** Let 𝒰 = {admissible c : F(c) = ∞}. A capacity schedule is a map K ↦ c(K) into the
admissible c with F(c(K)) > K for every K. Schedules exist iff F̄ = ∞.

**Labels (each cell takes the unique label whose condition holds).**

| Label | Condition |
|---|---|
| REMOVED (uniform) | some c ∈ 𝒰 has CL(r; c) failing |
| TARGET-CLASSICALIZED (uniform) | 𝒰 ≠ ∅ and CL(r; c) holds for every c ∈ 𝒰. Not counted as quantum operational equivalence |
| REMOVED-AT-FIXED-HORIZON | 𝒰 = ∅, F̄ = ∞, and some schedule has CL(r; c(K)) failing for every K; that c(K) and, per c, K_max(ε, r, c) are printed (PLAN's "printed with the fixed-horizon cell") |
| TARGET-CLASSICALIZED (at fixed horizon) | 𝒰 = ∅, F̄ = ∞, and every schedule has CL(r; c(K)) holding for some K. Not counted as quantum operational equivalence |
| PERSISTS | F̄ < ∞, F̄ = F̄^pp = 1, and O has a finite base horizon K_O (§5.1) |
| HIDDEN-BY-HORIZON | F̄ < ∞ and F̄ = F̄^pp ≥ 2; or F̄ = F̄^pp = 1 and O has no finite K_O. K_max = F̄ − 1 ≥ 0 is printed |
| HIDDEN-BY-CALIBRATION | F̄ < ∞ and F̄^pp > F̄ |
| OPEN | a quantity the condition needs is not decided; the first unsupported link is printed (PLAN §8) |

For a (S) cell, CL_S(c) replaces CL(r; c) in the four removal rows.

**Partition.** The conditions are mutually exclusive and, when F, F^pp and CL are decided, exhaustive.
- The four removal rows need F̄ = ∞ and the last three need F̄ < ∞.
- Among the removal rows, the uniform forms need 𝒰 ≠ ∅ and the fixed-horizon forms need 𝒰 = ∅. With
  𝒰 = ∅ and F̄ = ∞, F(c) < ∞ for every c while sup F = ∞, so schedules exist.
- Within each pair, REMOVED needs a witness with CL failing and TARGET-CLASSICALIZED needs that no such
  witness exists. Removal without classicalization thus takes precedence through the conditions
  themselves, not through an order.
- Among the last three, F̄^pp ≥ F̄ ≥ 1 leaves the cases F̄^pp > F̄, F̄^pp = F̄ = 1 and F̄^pp = F̄ ≥ 2. The
  middle case is split by whether O has a finite K_O.

No order among labels is used. HIDDEN-BY-CALIBRATION holds iff g^pp(K) ≤ ε < g(K) for some K: if such a K
exists then F ≤ K < F^pp; conversely K = F serves. This is PLAN §5.2's condition.

PLAN §2's "first matching label" reads "the unique matching label". rev3's restriction that PERSISTS
"applies only to obstructions with a finite K_O" is kept. K_O enters the rule only through that restriction:
OB-1 (K_O = 1), OB-3 (K_O = 1) and the single-theory controls with a stated horizon (CC-COH: K_O = 2; K-CAL:
K_O = 1) have a finite K_O, and OB-2 has none (PLAN §5.1). Under a D^w criterion, F and F^pp are computed
with the D^w margin in place of TV. The rows "with r < r*_O" of rev3's REMOVED labels are replaced by the
pointwise CL test above.

**At ε = 0 removal implies closure for these classes.** If F(c) = ∞ at ε = 0, some R of capacity at most c
reproduces a member of E_r(M) exactly on W_O. R's laws are then the laws of a finite classical carrier of
at most N(c) states, so they lie in 𝒦_O at N(c) whenever 𝒦_O contains all such laws. This holds for 𝒦_3 and
for the carrier-free 𝒦_1 above, and then CL(r; c) holds. It does not hold for 𝒦_1 at d = 2, which is why
𝒜_a^DIM keeps the constraint.

### 1.2 D2: removal relative to r*_O (replaces the sentence of PLAN §5.2 and its use in §7.1)

**Defect (R§2.3).** "For a realization class contained in 𝒦_O, no removal occurs below r*_O" holds at
ε = 0 only. With ε > 0 a law in 𝒦_O can lie within ε of an envelope member outside 𝒦_O.

**Replacement.** "For a realization class contained in 𝒦_O, at ε = 0 removal at r implies CL(r; c). At
ε > 0 no removal status is inferred from the position of r relative to r*_O; it is decided from F and
F^pp through a bound stated in the cell, such as an s-form bound." In PLAN §7.1, the OB-1/𝒜_a^DIM sentence
"At and above r*₁, removal is possible only through classicalization" reads: "Removal at (r, ε), where it
holds, is labelled TARGET-CLASSICALIZED if CL(r) holds and REMOVED otherwise (§1.1)."

### 1.3 D3: the carrier size N in 𝒦_3 (replaces 𝒦_3's entry in PLAN §5.1)

**Defect (R§2.3).** "N-state nonnegative factorizations" left N free. With N unrestricted, every r > 0
envelope contains a member that rounds the continuum onto a finite net, so r*_3 = 0, and K-REM's known
answer REMOVED-AT-FIXED-HORIZON is unreachable.

**Replacement.** 𝒦_3 at capacity bound c is the set of single-shot behaviour matrices B = ΞM that factor
through N(c) = |C_V|·e^c ontic states (Main:572's factorization, N the realization's own carrier size). CL for
OB-3 is evaluated with this 𝒦_3, so it depends on c. Horizon-K protocols of W_3 are K single-shot rounds in
one history, by PLAN §3.1 ("Repetitions, statistics and omitted intermediate reads are longer or different
protocols"). This is a reading of §3.1, which rev3 already applies to every witness family, not a new
definition.

***

## 2. What is rerun

Each rerun applies the label rule of §1.1, with D2 and D3 where named, to content carried under §3. No new
derivation is needed except the two plan-time readings of §2.2.

### 2.1 Rerun list

| Id | Cell (R§5 table row; also R§3.4, R§4.5) | Defects | Rerun |
|---|---|---|---|
| C1 | OB-1 / 𝒜_G / D / (C) | D1 | label from R§3.4 content, CL with carrier-free 𝒦_1 (§1.1) |
| C2 | OB-1 / 𝒜_a^free / D / (C) | D1 | re-print as not targeted; no label (PLAN §7.1) |
| C3 | OB-1 / 𝒜_a^DIM / D / (C) | D1, D2 | label from R§3.1; F^pp from R§3.1's per-protocol statement |
| C4 | OB-1 / 𝒦_1^E2 / D / (C) | D1, D2 | label from R§3.2; F^pp by reading §2.2(a) |
| C5 | OB-2 / fixed finite carrier / D / (C) | D1 | label from R§2.1 (K-ENT) and R§4.1; F^pp by reading §2.2(b) |
| C6 | OB-2 / 𝒜_G / D / (C) | D1 | label from Main:610 and R§4.5 |
| C7 | OB-2 / fixed carrier / D^w, w ≥ 2 / (C) | D1 | label from R§4.2; F^pp by reading §2.2(b) |
| C8 | OB-2 / fixed-basis passive records / (S) | D1 (CR-UN) | label from R§4.3 with CL_S (§1.1); expected TARGET-CLASSICALIZED (uniform) |
| C9 | OB-3 / 𝒜_G / D / (C), the K-REM cell | D1, D3 | label from R§2.2's K-REM content under §1.3 |
| K | Controls under Q-DEF with a label in their known answer: K-QM, CC-COH, K-CAL, K-REM, K-ENT, K-PAR | D1, D3 | label check under §1.1 (§5 below gives the plan-time check) |
| H | H-CAL's standing as a load-bearing hypothesis | D1 | restored iff K-CAL is green |
| S | Summary line (PLAN §7.2) and verdict-level first unsupported link (R§6) | D1 | recomputed (§4) |

**Not rerun.** OB-1 extensions (b), (c) (OPEN, conditional; OPEN does not depend on label order); OB-1 / 𝒜_a /
(S) (not targeted); Q0 (R§1); controls without a label component (K-COH, K-TOY, K-R1, K-DIAG; R§2.1–§2.2);
Q-TRANS (R§4.4, unlabelled).

### 2.2 Plan-time readings for the rerun [EA], re-derived at RK-1 before use

- **(a) The E2 lower bound holds for the per-protocol envelope.** R§3.2's bound uses only that each K = 1
  probability lies within s of nominal and that the class's own preparations and reads are fixed. A
  per-protocol envelope member changes the target side for each protocol, but every probability stays within
  r_P + r_I of nominal, so the bound s ≥ (2 − √2)/8 applies to g^pp. Hence F^pp = F = 1 when
  r_P + r_I + ε < (2 − √2)/8.
- **(b) F^pp = F on passive W₂, under D and under D^w.** Passive W₂ has one protocol at each horizon, and the
  K′-prefix law is a marginal of the K-law, so for fixed R and q, TV_{K′}(q) ≤ TV_K(q) for K′ ≤ K. The same
  holds for D^w, since an observer of the prefix is an observer of the full record that ignores the rest.
  Hence g(K; c) = inf_R min_q max_{K′≤K} TV_{K′}(q) = inf_R min_q TV_K(q), and
  g^pp(K; c) = inf_R max_{K′≤K} min_q TV_{K′}(q). The K′ = K term gives g^pp ≥ inf_R min_q TV_K(q), and
  monotonicity gives g^pp ≤ g, so the two are equal. Adaptive variants of W₂ are not covered, as in R§4.2.

A failed re-derivation leaves the cell it serves OPEN.

***

## 3. Established results carried over unchanged

Each is reused by reference to RESULT.md at `a3494669`, not repeated. None depends on the label order (D1),
on the "no removal below r*_O" sentence (D2) or on 𝒦_3 (D3). Each is a statement about g, g^pp, s-form
thresholds, laws or kernel witnesses, defined by PLAN §3 and §5.2's formula for g, which the repair does not
change. R§2.3 used the D2 sentence only at ε = 0, where it holds.

| Result | R§ | Why it is unaffected |
|---|---|---|
| Q1-C: exact s-form threshold 1/4 at K = 1 and over all of W₁ without composition | §3.1(a), (b) | a bound on per-probability deviations of 𝒦_1-laws; no label, no r*_O, no 𝒦_3. It holds protocol by protocol (R§3.1, last paragraph) |
| composition bound: g(r, 3) > ε whenever 22r_I + 9ε < 1/4, any r_P; no composing member for r_I < 1/88 | §3.1(c) | a bound on g conditional on rule (c); no label |
| r*₁ = √2/4 on the preparation axis, and the instrument-axis bracket | §3.1(d) | a statement about CL on the r_I = 0 and r_P = 0 axes at ε = 0, where D2's sentence holds; 𝒦_1 is fixed at d = 2, so D3 does not touch it |
| Q1-E2: (2 − √2)/8 ≤ s* ≤ 0.1376; (2 − √2)/4 exactly for fixed preparations; sequences OPEN | §3.2 | per-probability bounds on 𝒦_1^E2-laws; no label |
| K-CAL: CHSH > 2.0193 over the consistent envelope, g > 0.0024, g^pp = 0 | §2.1 | a bound on the envelope and two values of g; the label is decided anew in K |
| Q2b: max{K : K ln 2 + ln K ≤ c} ≤ K_max(ε, c, w) < 2·3^{|C_V|e^c/3} for passive W₂, w ≥ 2, ε < (1 − ρ)/2 | §4.2 | bounds on F(c) − 1; no label |
| Q2-S: uniform exact reproduction of passive fixed-basis records by U_φ, d′ = |C_V||C_H|; [K] at each K plus a [PD] reading of the witness | §4.3 | a kernel statement and its witness; the label is decided anew in C8 |

Also reused without change: the plan-time readings K-R1, K-ENT, K-PAR, CC-COH, K-COH, K-TOY (R§2.1); Q0
(R§1); Q1-ext (R§3.3); Q-TRANS (R§4.4). Under §A.41, reuse rests on byte identity: RESULT.md is read at
`a3494669`, and PLAN rev3 at `f6ffd117` is unchanged.

***

## 4. Summary rule and combination

**Summary rule.** PLAN §7.2's five rules, in their stated order, unchanged in content:
1. VOID: a control fails or is vacuous under §1.1; RK-1 is missing; or a value is fixed after a cell it decides.
2. CIRCULAR.
3. REMOVES (conditional).
4. INCONCLUSIVE: a deciding cell (Q1-C, Q1-E2, Q1-ext, Q2b, Q2-S) stays OPEN.
5. DEFERS AND CLASSICALIZES.

The order among summary rules is retained. It was not part of D1, which concerned cell labels.

**Combination.** The table of PLAN §7.2 is regenerated:
- each rerun cell C1–C9 carries its new label beside its carried content;
- every other cell is copied from R§5 with its content and status, and with "void (D1)" removed where
  RK-1 is green;
- deciding cells keep the decided or open status of their carried content. The rerun adds no derivation
  to Q1-C's frontier, to Q1-E2's exact general value or its sequences, to Q1-ext or to Q2b's interior, so
  these enter with their carried status;
- the summary rule is applied to the regenerated table.

The verdict is the table.

**Expected outcome.** Several deciding cells are carried as OPEN: Q1-C's joint frontier, Q1-E2's exact
general value and its sequences, Q1-ext and Q2b's interior. Summary rule 4 (INCONCLUSIVE) is therefore
expected to fire unless rule 1 (VOID) does. This is stated in advance and does not fix any cell label.

***

## 5. Self-check (owner checklist), with arithmetic

Fixed parameters used below are those the controls state; ε ranges are those in which the control's stated
condition is certified.

### 5.1 Satisfiability: every label-bearing control reaches its known answer under §1.1

- **K-CAL** (r_P = 0, r_I = 2 sin(π/48) ≈ 0.1308, ε ∈ [0, 0.0024), K_O = 1). All protocols have K = 1,
  so F, F^pp ∈ {1, ∞}. g > 0.0193/8 = 0.0024125 > ε gives F = 1; g^pp = 0 ≤ ε gives F^pp = ∞ (R§2.1).
  There is one capacity (the fixed local model), so F̄ = 1 < ∞ and F̄^pp = ∞ > F̄: **HIDDEN-BY-CALIBRATION**,
  the known answer. The K_O restriction plays no part, since F̄^pp ≠ F̄.
- **CC-COH** (θ = π/(2K₀), integer K₀ ≥ 2, r = 0, ε ∈ [0, 1/2), K_O = 2). d(1) = 0 ≤ ε gives F ≥ 2. At
  K₀, sin²(K₀θ) = 1 and the classical value is (1 − cos^{K₀}(π/K₀))/2 ≤ 1/2, so d(K₀) ≥ 1/2 > ε and
  F ≤ K₀. E_0^pp = E_0 = {exact rotation}, so F^pp = F. Hence F̄ = F̄^pp ∈ [2, K₀]: **HIDDEN-BY-HORIZON**
  for every ε < 1/2, including ε < sin²(2θ)/2. The K_O restriction plays no part, since F̄ ≥ 2.
  - Worked case K₀ = 2 (θ = π/4): d(2) = sin²(π/2) − (1 − cos²(π/2))/2 = 1 − 1/2 = 1/2 = sin²(2θ)/2. So
    rev3 forced PERSISTS on all of [0, 1/2); here F = 2 and K_max = 1, which is HIDDEN-BY-HORIZON.
  - Here K counts tick-and-read steps. If ticks and the final read are counted as separate protocol steps,
    the failure falls at step K₀ + 1 and F ∈ [3, K₀ + 1]. The label is the same.
- **K-QM** (𝒦_O = ∅). D_∞ = 0, so F = ∞ at its fixed (K-independent) capacity and 𝒰 = {c}. CL fails
  because 𝒦_O is empty: **REMOVED (uniform)**.
- **K-REM** under §1.3 (𝒜_G, c over all finite values, K_O = 1).
  - Continuum at ε > 0. For each finite c, K repeated rounds of "prepare X+, read Z" give
    D_K ≥ 1 − |C|·2^{−K} (K-ENT form at q = 1/2, r = 0), so F(c) ≤ ⌊log₂(|C|/(1 − ε))⌋ + 1 < ∞ and 𝒰 = ∅.
    Main:610 gives F(c(K, ε)) > K, so F̄ = ∞ and schedules exist. CL(0; c) fails for every finite c,
    since the continuum single-shot behaviour has no N-state factorization for any finite N (Main:572,
    unboundedness imported [55]). So every schedule has CL failing at every K:
    **REMOVED-AT-FIXED-HORIZON**.
  - Continuum at ε = 0. g(0, 1; c) > 0 for every finite c (same source), so F(c) = 1, and E_0^pp = E_0
    gives F^pp = F. With F̄ = F̄^pp = 1 and K_O = 1 finite: **PERSISTS**. Both are the known answers.
- **K-ENT** (one fixed |C|, r_P + r_I < 1/2, ε ∈ [0, 1), passive W₂; OB-2, no finite K_O). K-ENT gives
  F ≤ (log|C| + log(1/(1 − ε)))/log(1/m) + 1 < ∞, with m = 1/2 + r_P + r_I < 1. §2.2(b) gives F^pp = F.
  - If F̄ ≥ 2, the label is HIDDEN-BY-HORIZON.
  - If F̄ = 1, which includes an R with a deterministic first outcome, where D₁ ≥ 1 − m > ε, the label is
    also HIDDEN-BY-HORIZON, with K_max = 0, because OB-2 has no finite K_O.

  So the label is **HIDDEN-BY-HORIZON** for every R and capacity in the control's range, the known answer.
- **K-PAR** (one fixed |C|, w ≥ 2, ρ = 2(r_P + r_I) < 1, ε < (1 − ρ)/2; OB-2). Each R fails its parity test
  at 2·ord(φ_R) ≤ 2·3^{|C|/3}, uniformly over priors. Since g(K; c) takes the supremum over |π| ≤ K,
  F(c) ≤ 2·3^{|C|/3} < ∞, so the class is **not uniform**, the known answer. F^pp = F by §2.2(b), and
  OB-2 has no finite K_O, so the label is HIDDEN-BY-HORIZON whatever F̄ is.

### 5.2 Test sensitivity: each rerun check can fail

Changing a fixed input changes the label, so each check discriminates between its known answer and another
label:

- **K-CAL at r_I = 0.** Both envelopes are {exact singlet}, so g = g^pp ≥ (2√2 − 2)/8 > 0.8284/8 > 0.1035.
  For ε < 0.1035, F = F^pp = 1 with K_O = 1: PERSISTS, not HIDDEN-BY-CALIBRATION.
- **CC-COH with flip probability p ≠ sin²θ.** Take p = 0 at θ = π/4: d(1) = sin²(π/4) = 1/2 > ε, so
  F = F^pp = 1 with K_O = 2 finite: PERSISTS.
- **K-REM on a finite net.** At r_S > 0, r = ε = 0, a finite-carrier R reproduces the net behaviour exactly
  at some finite c, so 𝒰 ≠ ∅. By the ε = 0 paragraph of §1.1, CL(0; c) holds at every c ∈ 𝒰. So the label
  is TARGET-CLASSICALIZED (uniform), not REMOVED-AT-FIXED-HORIZON.
- **K-ENT with r_P + r_I ≥ 1/2.** Within E_r, an outcome probability can move from 1/2 to 0 or 1, so E_r
  contains a deterministic member. The constant-output carrier reproduces it exactly, so F = ∞ at the
  control's c and 𝒰 = {c}. That carrier is one fixed finite carrier, so its laws lie in 𝒦_2 and CL(r; c)
  holds. The label is TARGET-CLASSICALIZED (uniform), not HIDDEN-BY-HORIZON.
- **K-QM.** The check fails if a definition rejects exact QM, for example if CL held for an empty 𝒦_O or if
  F < ∞ for D_∞ = 0. Neither holds under §1.1.
- **Cells C1–C9.** Each label is computed from F, F^pp and CL, and each of these can take more than one
  value as the parameters vary. For example, for C3 F = 1 when r_P + r_I + ε < 1/4, and F is undecided
  above, so the cell is OPEN there.

### 5.3 Discriminability: every label is reachable and labels are disjoint

Disjointness is shown in §1.1 (Partition). Each label is attained:

| Label | Where it is attained |
|---|---|
| REMOVED (uniform) | K-QM |
| REMOVED-AT-FIXED-HORIZON | K-REM, continuum, ε > 0 |
| TARGET-CLASSICALIZED (uniform) | K-REM finite net; K-ENT at r_P + r_I ≥ 1/2 (§5.2); OB-1 / 𝒜_G at r = ε = 0 (R§3.4) |
| PERSISTS | K-REM, continuum, ε = 0; C3 for s < 1/4 |
| HIDDEN-BY-HORIZON | CC-COH; K-ENT |
| HIDDEN-BY-CALIBRATION | K-CAL |
| OPEN | C3 for s ≥ 1/4 |

For OB-1 / 𝒜_G at r = ε = 0, R§3.4 gives an exact representation on the four-state diagonal carrier
(K-TOY), so 𝒰 ≠ ∅. By the ε = 0 paragraph of §1.1, carrier-free CL(0; c) holds at every c ∈ 𝒰. At ε > 0 the
C1 label is decided at RK-2 from the carried content, and it is OPEN if CL at the capacities in 𝒰 is not
decided.

TARGET-CLASSICALIZED at fixed horizon has no control. It is reachable by the definitions, but no planned
cell is expected to produce it. C8 is expected to give TARGET-CLASSICALIZED (uniform) through CL_S: R§4.3
gives exact reproduction at every horizon at fixed d′, so 𝒰 ≠ ∅, and Main:560 gives CL_S.

### 5.4 Non-predetermination: no label is forced by precedence, horizon or definitions

- **Precedence.** The label conditions partition the decided cases (§1.1), so every ordering of the table
  gives the same label. The D1 failure mode, an earlier row matching where a later row's condition also
  holds, cannot occur. The precedence of removal without classicalization over target classicalization is
  part of the row conditions, not of an order.
- **Horizon.** No label is evaluated at a horizon fixed in advance. PERSISTS needs failure at the first
  horizon in both envelopes (F̄ = F̄^pp = 1) for an obstruction with a finite K_O. The value of K_O does not
  enter, so CC-COH's K_O = 2 no longer decides its label. OB-2 has no finite K_O, so first-horizon failure
  there is a horizon statement (K_max = 0), as rev3 required, and K-ENT stays green. Witness length limits
  only which values F can take: F ∈ {1, ∞} for K-CAL, and F ∈ {1, 2, 3, ∞} for W₁. These limits are
  properties of the witness family and do not exclude any label that the family's protocols could exhibit.
- **Definitions.**
  - CL is pointwise in (r, c), so TARGET-CLASSICALIZED is neither vacuous (as for K-QM under a cross-r
    criterion) nor forced below r*_O at ε > 0 (D2).
  - 𝒦_3's N is tied to the realization (D3), so r*_3 is not identically 0 and REMOVED-AT-FIXED-HORIZON is
    reachable for OB-3.
  - 𝒦_1 keeps d = 2 for 𝒜_a^DIM, so C3's PERSISTS is not converted into classicalization by the carrier
    reading.
  - CL_S is defined for (S) cells, so C8 is not left without a label.

***

## 6. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| Corrections, rerun list, carried list and self-check fixed before any rerun | RK-0: the accepted commit of this file |
| §2.2's readings re-derived; every label-bearing control re-evaluated under §1.1 before any cell label | RK-1, committed before RK-2 |
| C1–C9 labelled; table regenerated; summary rule applied; carried results cited by R§ and not altered | RK-2 |
| Carried evidence read byte-identical | RK-1 records the SHA-256 of RESULT.md at `a3494669` and of PLAN.md at `f6ffd117` |
| No input upgraded; every off-`main` reference traced (§A.42 item 8) | RK-2's input table |

A missing RK-1 fires summary rule 1.

**Deliverable.** One result file in this directory (`03-REPAIR-RESULT.md`), with RK-1 and RK-2 as separate
commits. RESULT.md and PLAN.md are not edited.

## 7. Limits and stop conditions

- PLAN rev3's stop conditions apply.
- A rerun that would need a new derivation beyond §2.2 records the cell as OPEN and names the derivation;
  it does not perform it.
- A change to any question, class, witness, envelope, hypothesis or control expectation is a scope change;
  it stops the rerun and is put to the owner, whose approval this plan does not replace.
- Physical measurement sourcing remains NOT PASSED. No resolution value is sourced, and no premise is
  adopted.
