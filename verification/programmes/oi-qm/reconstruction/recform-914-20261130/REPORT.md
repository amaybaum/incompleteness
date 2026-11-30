# RECFORM-1 report: record components of the native rule under target-independent initial laws

**Standing.**
- Stage 2 of RECFORM-1: paper-only scoring of the plan's §4 statements R0–R5 and RG under §§1–3. Controls run first, and the §7 rule is applied as preregistered. R6 is out of scope: A3-READ routes row B, and no owner gate decision is recorded.
- Plan: `verification/programmes/oi-qm/reconstruction/recform-914-20261130/PLAN.md` and `EVIDENCE.md` at `679c20a1`, branch `research/recform-914-20261130`. Repository sources are cited at `main` `73341899`.
- Authorization: owner `amaybaum`, 2026-11-30, #914 comment 7276608775: "Approved: execute #1662 at `4b400a70` with the three non-blocking wording fixes. Maintain the execution cap of three and keep G3 queued."
- Status: a model-written paper derivation awaiting independent non-author review.
  - No computation, enumeration, simulation or Lean was used; all arithmetic is by hand.
  - No premise is adopted and no manuscript is changed.
  - Nothing here is established on `main`.
- Evidence labels:
  - **[EA]** exact algebra;
  - **[PD]** paper derivation;
  - **[HA]** hand arithmetic at stated values;
  - **[C]** conjecture;
  - **[O]** external literature.
- Literature confirmed online is listed in A3-READ's Standing. Cited from memory, not re-read here:
  - elementary entropy facts (conditioning does not increase entropy);
  - the Fourier uniqueness of measures on compact abelian groups;
  - Rovelli 2022 and Wolpert–Kipper 2024, which are quoted only through EVIDENCE §5.

## 0. Verdict

**INCONCLUSIVE (line 9).** The first OPEN step is **IL-2 at T: the write W at the robust grade for `p ∈ (0.235, 0.765) ∖ {1/2}`**. W at those values is neither achieved nor excluded, so line 5 is neither met nor excluded. H, R and N are OPEN at every value for every class.

Decided:
- **Exact write.** NOT-ACHIEVED for every law in 𝓛, at T and G (Theorem E1).
- **Robust write.** ACHIEVED for IL-2 at T, at write tick 0, for every `p` with `|1 − 2p| ≥ 0.53`. ACHIEVED for IL-3 at T whenever one side meets that bound (Prop. W2).
- **Resource P.** NOT-ACHIEVED for IL-2 and its IL-4 trajectories at every `p` and both tuples.
  - The whole-window readiness never rises above its value at the start (Theorem P1). So P is never PRODUCED, and it is never MAINTAINED.
  - At the achieved writes, P's label is INHERITED.
- **Two-tick memory.** Every achieved write persists two ticks in the noise-free rule, in the register and in the source. So H's clause "outlives its source" cannot be met before tick 3 (Lemma H0).
- **A3.** Undecided: routing row B, and R6 is out of scope.
- **Persistence class.** Not determined, because H is OPEN. "Reliable" is not printed, and no reusable recording mechanism is claimed.

Every positive found is a write at the instant of a posited low-entropy start:
- it draws on that start both for its readiness and for suppressing noise at the source;
- by C5 it is mirrored by an equal write into the past;
- it is relocation class, not sourced.

## 1. Controls (evaluated first; any failure voids)

All controls reproduce their known answers. Each was re-derived [PD] from the definitions and the cited records.

| Control | Check | Result |
|---|---|---|
| C1 | **Haar:** every cylinder event has excess 0, so W0 fails for every `Rdy`. P is ABSENT, W is NOT-ACHIEVED, and H, R and N are not scored. **N-selected law:** it is Haar by O-ACC2 T4 (`o-acc2-914-20261130/REPORT.md:113-125`); its steps 1–6 were re-checked. **A2:** for `L` larger than the diameter of `W`, the sites of `W` are distinct mod `L`. Under the uniform law on `Per_L`, coordinates at distinct residues are independent and uniform, for each slice. So `W`'s two-slice marginal is uniform (T2 ⇐, `REPORT.md:93-103`) and W0 fails. Small `L` is undecided, so A2 fails the tuning test | Green. Lines 2–3 cannot fire |
| C2 | A target-prepared law names a protocol window, so it fails TI-1 and TI-3. Clause 0 outputs RELOCATION-TO-INITIAL-CONDITION (TARGET-PREPARED) | Green |
| C3 | Uses O-ACC2 G0 coordinates (`REPORT.md:133-145`). **Rev 0 construction:** `(X_1, Y_1) = (a_0+c_0, b_0+p_0)` is independent of `c_0`. `Z_1 = c_0 + b_1` is robust at `1 − p_b ≥ 3/4`. The excess of `{b_5=0}` is `1/2 − p_b`. Confirmed. **Rev 1:** `Z_0 = b_0 + p_0 + a_{−1}`, where `a_{−1}` is fair and independent of everything that determines `S`, `Rdy`, the `W` state and `Z_1`. So the source half fails, and `{b_5=0}` is not operative. Clause 0 outputs UNADMITTED | Green |
| C3′ | The sure event has excess 0. P is ABSENT; W, H, R and N are not scored | Green |
| C4b | At `ε = 1/2` the new slice is uniform and independent of the past (O-ACC2 C8 at `REPORT.md:259`; BSM-1 K-½ at `born-sel-measure-1059-20261130/REPORT.md:84`). W is NOT-ACHIEVED | Green |
| C4a | Taati requires noise that is "strictly positive … for every a, b ∈ Σ". Current-slice noise on `(ℤ/2)²` is supported on `{0}×ℤ/2` | Not applied (hypothesis NOT-MET) |
| C5 | `RφR(X,Y) = (AX − Y, X) = φ⁻¹(X,Y)` [EA]. IL-2 is `R`-invariant, so `µ_{−t} = R_*µ_t`. The write of Prop. W2 has a mirrored write into `x(−2)` with identical scores | Green |
| C6 | IL-3 at `p₁ = p₂` is IL-2. Every IL-3 argument here is a placement inside one half-space, so it reduces to the IL-2 argument | Consistent |
| C7 | MR-1 Lemma R (`measurement-record-formation/preregistration.md:177-179`) re-checked: a register-only reset would not be injective | Green; N not reached |

Line 1 does not fire.

## 2. R0: RP is well defined

- Every object in §1 is a finite function of a two-slice state on a finite window at a finite tick, so it is a cylinder function.
- Conditional probabilities given `Rdy` or `¬Rdy` are defined whenever that event has positive probability.
- If `µ(Rdy) = 0`, W0 fails. If `µ(¬Rdy) = 0`, the plan's convention makes `Rdy` non-operative.
- `µ_t` exists for every integer `t`, since `φ` is a homeomorphism.
- The reduction to O-ACC's readout holds by definition, and the sure event has excess 0.

This holds at T and G. [PD]

## 3. Lemmas

**Lemma F (full support).** [PD] For IL-2 or IL-3 at any tuple and any `t ∈ ℤ`, the law of the two-slice state on any finite set of sites under `µ_t` charges every value.
- That state is a linear function of finitely many time-0 bits.
- The map from those bits onto the window is onto, because `φ^t` is a bijection.
- A product of Bernoulli laws with parameters in `(0,1)` charges every point, so its image does too.

The same holds for Haar and for every IL-4 law.

**Flip symmetry.** [EA] `F₁(X,Y) = (X+1, Y+1)` commutes with `φ` at `q = 2`, since `A1 = 0`. It sends Bernoulli(`p`) to Bernoulli(`1−p`), so every verdict at `p` equals the verdict at `1 − p`. Below, `ε := 1 − 2p` with `0 < ε < 1`.

## 4. Write (W)

**Theorem E1 (no exact two-sided copy).** [PD] For every law whose finite-window marginals have full support, in particular every law in 𝓛 at T and G, every admissible protocol fails W2 at the exact grade.

*Proof.* Write `u = x(t_w−1)|R_S` and `v = x(t_w)|R_S`. Let `w` be the `W` state, and `o` the current values at neighbours of `R_S ∪ R_M` that lie in no window.
- `A` has no self-coupling, so the register's new slice `ρ` is a function of `(v, w, o)`.
- The source's new slice is `σ = −u + λ(v, w, o)`.
- Suppose `S = s(u,v) = h(ρ) = g(σ)` almost surely on `Rdy`. By full support these identities hold at every point with `w ∈ Rdy`.
- Fix `(v, w, o)` and let `u` vary over all values. Then `h(ρ)` is fixed, so `s(·, v)` is constant.
- Then `g` is constant on all of its domain, so `S` is constant on `Rdy`. This contradicts non-degeneracy. ∎

The source's own old slice enters its new slice, and no register's new slice can see that old slice.

**Prop. W2 (robust write: IL-2, T, `t_w = 0`, `|ε| ≥ 0.53`).** [PD; HA at two endpoints]

*Construction: the star protocol `Π(m, K)`.*
- Centres `k_1, …, k_m` at pairwise sup-distance at least 10.
- For each centre `k`: `B(k) = {k ± e_i}`. Register sites are `r = k + 2s`, with `j(r) = k + s`. Each register site has exhaust neighbours `E(r) = N(r) ∖ {j(r)}`.
- Windows:
  - `R_S = ∪({k} ∪ B(k))`;
  - `R_M` = the `6m` register sites;
  - `R_E = ∪ E(r) ∪ Z`, where `Z` holds `K` further isolated sites;
  - `R_X = ∅`.
  - The windows are disjoint, checked coordinatewise.
- `S` = the parity of `x(0)` over all B sites.
- `rdy = 1` exactly when all of the following hold:
  - `x(−1)_r = 0` on `R_M`;
  - `x(0)_e = 0` on `R_E`;
  - `x(0)_{r*} = 1` at one fixed register site `r*`.
- `m` is the identity.

*Checks.*
- **W1.** `S` is independent of the `W` state, since the windows are disjoint and the start is a product law.
- **Non-degeneracy.** With `y = ε^m`, `Pr(S = 1 | Rdy) = (1 − y⁶)/2`, and `p₀ = (1 + y⁶)/2`.
- **W2, register half (exact).** On `Rdy`, `x(1)_r = x(0)_{j(r)}`, so `Σ_r x(1)_r = S`.
- **W2, source half (robust).** `x(1)_k = x(−1)_k + Σ_{B(k)} x(0)`, so `Σ_k x(1)_k = S + Σ_k x(−1)_k`. This decoder succeeds with probability `(1+y)/2`. The bar `max{3/4, p₀ + 1/4}` holds exactly when `y ≥ 1/2` and `y − y⁶ ≥ 1/2`.
- **Choice of `m`.** `y − y⁶` is concave on `[0.53, 0.83]`, with value `0.507836` at 0.53 and `0.503060` at 0.83 [HA]. For `ε ≥ 0.53`, take `m` minimal with `ε^m ≤ 0.83`; then `y ∈ [0.53, 0.83]`.
- **W0.** The excess `p(1−p)^{36m+K} − 2^{−(36m+K+1)}` is positive for `K ≥ K₁(p, m)`, since `2(1−p) > 1`. `Δ` is this value.
- **W3.** At tick 1 the old slice at `r*` is 1, so consumption has probability 0. Location is immediate.
- **Operativeness.**
  - Each `ρ_r = v_{j(r)} + N_r`, where the `N_r` are independent with `Pr(N_r = 1) = η = (1−ε⁶)/2`.
  - So `D(ρ) := Pr(S=0, ρ) − Pr(S=1, ρ) = Π_r c(ρ_r)`, with `c(0) = (1−p)r₀` and `c(1) = p r₁`.
  - Here `r₀ = (ε+ε⁶)/(1+ε) > 0` and `r₁ = (ε−ε⁶)/(1−ε) > 0` [EA].
  - On `Rdy`, `ρ = v_B`. So the gap on `¬Rdy` is at least `Pr(v_B = ρ)[min(r₀, r₁)^{6m} − p(1−p)^{36m+K}]`, which is at least 0 for `K ≥ K₂`.
  - The MAP decoder on `¬Rdy` is then constant, and its success is `p₀(¬Rdy)`. ∎

So W is **ACHIEVED at the robust grade**, with an operative `Rdy`. By flip symmetry the same holds for `p ≥ 0.765`.

**Skepticism on this favourable branch (§A.31).**
- The write happens at the posited start, and it uses that start's low entropy twice: for the ready event and for the predictable source bit.
- For `|ε| < 0.53` the same family fails.
- C5 gives an equal write into the past, so the positive has no arrow (`papers/Substratum.md:407`).
- It is not a correlation: the event structure that C3 shows excludes correlations is present.
- It shows mathematical possibility only.

**Middle range (OPEN; the named step).** For `0 < |ε| < 0.53` no robust write is exhibited and none is excluded. Diagnostic [EA]:
- Under exact Haar, `S = v_a + u_b v_c` reaches the bar with equality: `Pr = 3/4` on both sides.
- Under IL-2 near `p = 1/2`, W0 is free, so W turns on first-order corrections in `ε`.
- For this family at `p < 1/2`, meeting the bar needs `2p²(1−p) ≥ 1/4`, which fails.
- Writes at `t_w ≥ 1` are unexamined.

**IL-3 at T.** At `t_w = 0`, the star protocol placed inside one half-space gives W ACHIEVED whenever `max_i |1 − 2p_i| ≥ 0.53`. Otherwise W is OPEN. Exact W is NOT-ACHIEVED (E1).

**IL-4 at T.** Writes at global `t_w ≥ 1` are not constructed, so robust W is OPEN. Exact W is NOT-ACHIEVED (E1).

## 5. Resource production (P), R4

**Theorem P1.** [PD] For IL-2 at any tuple, every finite `W` and every `t ∈ ℤ`: `D_t(W) ≤ D_0(W) = 2|W|(1 − h(p))` bits.

*Proof.* `D_t = 2|W| − H(L_t X)`, where `L_t` is onto `𝔽₂^{2|W|}`. Choose an invertible block `L₁`, so that `L_t X = L₁X₁ + L₂X₂` with `X₁ ⫫ X₂`. Then `H(L_t X) ≥ H(L₁X₁) = 2|W| h(p)`. ∎

Consequences:
- `x(1)_n` has bias `ε^{2d+1} ≠ ε`, so `µ₀` is not invariant [EA], and MAINTAINED is excluded.
- PRODUCED is excluded by P1.
- **So P is NOT-ACHIEVED for IL-2 at every `p`, at T and G, and on IL-4 laws along IL-2 trajectories.** This reads the plan's `t = 0` as the start of the trajectory.
- The label is INHERITED at Prop. W2's writes. Elsewhere it is ABSENT or INHERITED, undecided.

**R4.**
- Along IL-2 trajectories P is only INHERITED, never PRODUCED.
- Along IL-3 trajectories it is OPEN. P1 needs a single parameter, and transport across the interface can raise readiness.
- At G it does [EA]. Take `p₂ = 1/2` and `W = {z₀, z₀+1}` in the right half. Then `D_0(W) = 0`, while the character `(−1)^{x(t)_{z₀} + x(t−1)_{z₀+1}} = (−1)^{x(0)_{z₀−t} + x(−1)_{z₀−t+1}}` has mean `(1−2p₁)² ≠ 0` for `t ≥ z₀ + 2`.
- At T this is neither shown nor excluded.

**Assumption-watch marker (NEW, recorded only).** The PRODUCED label would credit low entropy carried across the interface by transport. Line 5's text keeps such a case in relocation class, but a reviewer should weigh it.

## 6. Hold (H), Read (R), Renewal (N)

**Lemma H0.** [PD]
- With `m` the identity, `M_{t_w+1}` and `M_{t_w+2}` both contain `x(t_w+1)|R_M`, so `τ_g ≥ 2`.
- The source's two-slice state at ticks `t_w+1` and `t_w+2` contains `x(t_w+1)|R_S`, which recovers `S` above baseline.
- So "outlives its source" cannot hold before tick 3. ∎

**H: OPEN** at every value, for every class and both tuples.
- Named step: a protocol that recovers `S` at every tick up to some `τ ≥ 3` while the source has dropped to baseline by then, or an obstruction.
- The tick-3 analysis of the star protocol exceeds §10's budget.
- Persistence class: not determined.

**R: OPEN.**
- The reader's old slice is outside `W`, so it enters the reader as fresh Bernoulli(`p`) noise. This is the same obstruction the source half faces.
- A candidate [C] is a `3·D₃` interleaving of stars and readers. It is unchecked: its boundary, its effect on W2, and Rd2–Rd4.
- Named step: a protocol meeting Rd1–Rd4 at some `p` where W holds, or an obstruction.

**N: OPEN.** It presupposes H and R. Recorded, not argued:
- RENEW-∞'s uniform excess across cycles bears on the A3 question.
- P1 does not cover laws conditioned on earlier cycles.

**IL-1 (R1).** As in C1.

## 7. R5 and RG

**R5.**
- Under current-slice noise `N_ν`, the source half succeeds with probability `(1 + y(1−2ν)^m)/2` and the register half with `(1 + (1−2ν)^{6m})/2`.
- Both bars hold for `ν ≤ ν₀(p) > 0`, because the inequalities are strict. W0, W1 and W3 are unaffected. Operativeness under noise was not checked.
- W fails at `ν = 1/2` (C4b).
- C4a is not applied.
- H is not achieved, so "reliable" is not printed. The text says "retained two ticks in the noise-free rule".

**RG.**
- Exact W: NOT-ACHIEVED (E1).
- Robust W: the star family fails at G, since a centre has two neighbours and `y − y² ≤ 1/4`. Other designs are OPEN.
- P: NOT-ACHIEVED for IL-2; OPEN for IL-3.
- H, R, N: OPEN.

## 8. Component table

The same table as in the summary above.

Clause 0 outputs:
- C2's target-prepared law: TARGET-PREPARED.
- The C3 Gibbs-probe member: UNADMITTED.

## 9. Rule application

1. VOID: not matched.
2. Lines 2–3: excluded by C1.
3. Line 4: excluded, since IL-A3 is not in 𝓛.
4. Line 5: W is OPEN in the middle range, and H and R are OPEN everywhere. The line is neither met nor excluded, so the rule stops at line 9.

The generated verdict text is the verdict line in the summary above.

## 10. §12 invariant-to-checkpoint results

All held:
- **Rule.** Every substitution uses `x(t+1) = A x(t) − x(t−1)` (`papers/SM.md:296`, `:298`).
- **Initial-law list.** IL is unchanged, and TI-1 and TI-3 were re-applied.
- **Component table.** It has separate columns and no merged cells.
- **P scoring.**
  - The INHERITED label is tied to Prop. W2's write and its operativeness checks.
  - P1 needs no write.
- **Correlations.** No verdict cites a correlation.
- **Persistence.** `τ_g` is stated contiguously only up to tick 2.
- **Quantifier.** `Δ` is pointwise in `p`.
- **Banned words.** "Reusable" and "reliable" appear only negated.
- **Sourcing.** Relocation is never reported as sourced.
- **Controls.**
  - Their answers cite records on `main`, definitions or substitutions.
  - They were evaluated before the verdicts.
- **Tuning test.** It was applied, with per-value results kept separate.
- **A3-READ.** It contains a table and no proof, about 4 pages.
- **Length.** The argument is about 10 pages, and every component over budget is OPEN with its step named.
- **Method.** No computation or Lean.
- **Imports.** No off-`main` proof was imported.
- **A3 state.** Carried as row B.
- **Postulates.** None adopted.

## 11. Does not establish

This report does not establish any of the following:
- **Records and mechanisms.** Any sourced record, reusable mechanism, operational realization, hold beyond two ticks, read, or renewal.
- **A middle-range negative.** That no robust write exists for `0 < |1−2p| < 0.53`, at any tick or for IL-4.
- **A general negative from the star family.** That family's failures concern it alone.
- **The source of the start.** Its explanation: #1112 is unchanged.
- **Production by the dynamics.**
- **Other questions.** Anything on A3 beyond the routing, anything beyond T, G, the noise model `N` and the IL list, anything quantum, or any temperature.
- **Status on `main`.** Anything on `main`: this is author work awaiting review.

## 12. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| PLAN.md and EVIDENCE.md at `679c20a1` | All criteria and the decision rule | Support off `main`; a gap until the plan lands with or before this report |
| A3-READ | Row B; C4a | Support off `main`; lands with this report |
| #914 comment 7276608775 | Authority | Provenance, quoted |
| Owner safeguard and R1 guard (relayed) | Four-component scoring; relocation labels | Provenance; GitHub records to be cited at landing |
| Rev 0 review construction | C3 | Provenance; re-derived here |
| arXiv full texts | C4a; A3 | External literature, confirmed online |

Records on `main` used as support, each re-derived where a verdict uses it:
- O-ACC2 G0, T2 and T4, and its C8 row;
- BSM-1 K-½;
- MR-1 Lemma R;
- `papers/SM.md:296`, `:298`;
- `papers/Substratum.md:58`, `:407` (context only).
