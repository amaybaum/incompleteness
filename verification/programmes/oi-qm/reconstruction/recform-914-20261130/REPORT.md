# RECFORM-1 report: record components of the native rule under target-independent initial laws (rev 1)

**Standing.**
- Stage 2 of RECFORM-1: paper-only scoring of the plan's §4 statements R0–R5 and RG under §§1–3. Controls run first, and the §7 rule is applied as preregistered. R6 is out of scope: A3-READ routes row B, and no owner gate decision is recorded.
- Plan: `verification/programmes/oi-qm/reconstruction/recform-914-20261130/PLAN.md` and `EVIDENCE.md` at `679c20a1`, branch `research/recform-914-20261130`. Repository sources are cited at `main` `73341899`.
- Authorization: owner `amaybaum`, 2026-11-30, #914 comment 7276608775: "Approved: execute #1662 at `4b400a70` with the three non-blocking wording fixes. Maintain the execution cap of three and keep G3 queued."
- Rev 1 answers the independent review of rev 0 at `24dbc8ea` (REVISE: four required changes and nits). The verdict is unchanged.
- Required change 4 follows owner guidance (`amaybaum`, 2026-11-30, relayed by the coordinating session; a GitHub record is to be cited at landing): W3 is kept as preregistered, the star write is scored under it, its weakness is recorded only as an assumption-watch marker, and no replacement criterion is proposed.
- Status: a model-written paper derivation awaiting independent non-author review.
  - No computation, enumeration, simulation or Lean was used; all arithmetic is by hand.
  - No premise is adopted, and no manuscript is changed.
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

**INCONCLUSIVE (line 9). A3 undecided (row B); R6 out of scope.**

The first OPEN step is **IL-2 at T: the write W at the robust grade for `p ∈ (p*, 1 − p*) ∖ {1/2}`**, with `p* = (1 − y*)/2 ∈ (0.2400, 0.2405)`. Here `y* ∈ (0.519, 0.520)` is the smaller root of `y − y⁶ = 1/2`.
- On that range W is neither achieved nor excluded, so line 5 is neither met nor excluded.
- H, R and N are OPEN at every value for every class.

Decided:
- **Exact write.** W at the exact grade is NOT-ACHIEVED for every admitted law whose window marginals have full support (Theorem E1):
  - Haar and the N-law;
  - A2 at `L` above the diameter of the finite set of sites the proof uses;
  - IL-2, IL-3 and IL-4, at T and G.
  
  A2 at small `L` is undecided; it fails the tuning test regardless.
- **Robust write.** W at the robust grade is ACHIEVED for IL-2 at T, at write tick 0, for every `p` with `|1 − 2p| ≥ y*`. It is ACHIEVED for IL-3 at T whenever one side meets that bound (Prop. W2). Its consumption condition W3 is met only through a self-excluding marker bit `r*`, which plays no part in the copy. Without that marker, W3 fails (§4).
- **Resource P.** P is NOT-ACHIEVED for IL-2 and its IL-4 trajectories at every `p` and both tuples, with the trajectory's start read as `t = 0`.
  - The whole-window readiness never rises above its starting value (Theorem P1).
  - At the achieved writes, P's label is INHERITED.
- **Two-tick retention.** With the identity register function, every achieved write is retained for two ticks in the noise-free rule. The source also still recovers `S` at tick 2, so H's clause "outlives its source" cannot be met before tick 3 (Lemma H0).
- **Persistence class.** Not determined (H OPEN). "Reliable" is not printed, and no reusable recording mechanism is claimed.

Every positive found is a write at the instant of a posited low-entropy start.
- It draws on that start both for its readiness and for suppressing noise at the source.
- Its ready event is, up to W0's excess, a prepared cylinder (C2).
- By C5 it is mirrored by an equal write into the past.
- It is relocation class and is not sourced.

## 1. Controls (evaluated first; any failure voids)

All controls reproduce their known answers. Each was re-derived [PD] from the definitions and the cited records.

| Control | Check | Result |
|---|---|---|
| C1 | **Haar:** every cylinder event has excess 0, so W0 fails for every `Rdy`. P is ABSENT, W is NOT-ACHIEVED, and H, R and N are not scored. **N-selected law:** it is Haar by O-ACC2 T4 (`o-acc2-914-20261130/REPORT.md:113-125`); steps 1–6 were re-checked. **A2:** for `L` above the diameter of `W`, the sites of `W` are distinct mod `L`. Under the uniform law on `Per_L`, coordinates at distinct residues are independent and uniform, for each slice. So `W`'s two-slice marginal is uniform (T2 ⇐, `REPORT.md:93-103`) and W0 fails. Small `L` is undecided, so A2 fails the tuning test | Green. Lines 2–3 cannot fire |
| C2 | A target-prepared law names a protocol window, so it fails TI-1 and TI-3. Clause 0 outputs RELOCATION-TO-INITIAL-CONDITION (TARGET-PREPARED), and the law does not enter the headline | Green |
| C3 | Uses the O-ACC2 G0 coordinates (`REPORT.md:133-145`): forward `p_{z+1} = a_z + c_z`, `c_{z+1} = b_z + p_z`; backward `c_z = p_{z+1} + a_z`. **Rev 0 construction:** `(X_1, Y_1) = (a_0 + c_0, b_0 + p_0)` is independent of `c_0`. `Z_1 = c_0 + b_1` is robust at `1 − p_b ≥ 3/4`. `{b_5 = 0}` has excess `1/2 − p_b`. Confirmed. **Rev 1:** `Z_0 = b_0 + p_0 + a_{−1}`, with `a_{−1}` fair and independent of `(p_0, c_0, a_z, b_z : z ≥ 0)`. So the source half fails, and `{b_5 = 0}` is not operative. Clause 0 outputs UNADMITTED | Green |
| C3′ | The sure event has excess 0. P is ABSENT; W, H, R and N are not scored | Green |
| C4b | At `ε = 1/2` the new slice is uniform and independent of the past (O-ACC2 C8 at `REPORT.md:259`; BSM-1 K-½ at `born-sel-measure-1059-20261130/REPORT.md:84`). So W2's register half fails and W is NOT-ACHIEVED | Green. Used in R5 |
| C4a | Taati requires noise that is "strictly positive … for every a, b ∈ Σ" (A3-READ §4). Current-slice noise on `(ℤ/2)²` takes only two of the four values | Not applied (hypothesis NOT-MET) |
| C5 | `RφR(X, Y) = (AX − Y, X) = φ⁻¹(X, Y)` [EA]. IL-2 is `R`-invariant at `t = 0`, so `µ_{−t} = R_*µ_t`. The write of Prop. W2 has a mirrored write into `x(−2)` with identical scores | Green |
| C6 | IL-3 at `p₁ = p₂` is IL-2. Every IL-3 argument here is a placement inside one half-space, so it reduces to the IL-2 argument | Consistent |
| C7 | MR-1 Lemma R (`measurement-record-formation/preregistration.md:177-179`) re-checked: a register-only reset would not be injective | Green. N is not reached |

Line 1 (VOID) does not fire.

## 2. R0: RP is well defined

- Every object of §1 is a finite function of a two-slice state on a finite window at a finite tick, so it is a cylinder function.
- Conditional probabilities given `Rdy` or `¬Rdy` are defined whenever that event has positive probability.
- If `µ(Rdy) = 0`, W0 fails. If `µ(¬Rdy) = 0`, the plan's convention makes `Rdy` non-operative.
- `µ_t` exists for every integer `t`, since `φ` is a homeomorphism.
- The reduction to O-ACC's readout holds by definition, and the sure event has excess 0.

This holds at T and G. [PD]

## 3. Lemmas

**Lemma F (full support).** [PD] Let `µ₀` be IL-2 or IL-3 at any tuple, and let `t ∈ ℤ`. Then under `µ_t` the law of the two-slice state on any finite set of sites charges every value.

*Proof.* That state is a linear image of finitely many time-0 bits. The image map is onto, because `φ^t` is a bijection. A product of Bernoulli laws with parameters in `(0,1)` charges every point, so its image does too. ∎

The same holds for Haar, for every IL-4 law, and for A2 at `L` above the diameter of the set of sites. In the last case, the coordinates at sites distinct mod `L` are independent and uniform.

**Flip symmetry.** [EA] The flip `F₁(X, Y) = (X + 1, Y + 1)` commutes with `φ` at `q = 2`, since `A1 = 0`. It sends Bernoulli(`p`) to Bernoulli(`1 − p`), so every verdict at `p` equals the verdict at `1 − p`. Below, `ε := 1 − 2p` with `0 < ε < 1`.

## 4. Write (W)

**Theorem E1 (no exact two-sided copy).** [PD] Let `µ` be a law whose two-slice marginal at `t_w` on the finite set `R_S ∪ W ∪ N(R_S ∪ R_M)` has full support. Then every admissible protocol fails W2 at the exact grade. This covers:
- Haar and the N-law;
- A2 at `L` above that set's diameter;
- IL-2, IL-3 and IL-4, at T and G (Lemma F).

A2 at smaller `L` is not covered and is undecided.

*Proof.* Write:
- `u = x(t_w−1)|R_S` and `v = x(t_w)|R_S`;
- `w` for the two-slice state on `W`;
- `o` for the current values `x(t_w)` at the neighbours of `R_S ∪ R_M` that lie outside `R_S ∪ W`. These include any sites in `R_O` or `R_X`.

Because `A` has no self-coupling:
- the register's new slice `ρ` is a function of `(v, w, o)`, since its old slice is part of `w`;
- the source's new slice is `σ = −u + λ(v, w, o)`.

Suppose `S = s(u, v) = h(ρ) = g(σ)` almost surely on `Rdy`. By full support, these identities hold at every point with `w ∈ Rdy`.
- Fix `(v, w, o)` and let `u` vary over all values. Then `h(ρ)` is fixed, so `s(·, v)` is constant.
- Then `g` is constant on everything, so `S` is constant on `Rdy`. This contradicts non-degeneracy. ∎

The reason is structural: the source's own old slice enters its new slice, and no register's new slice can see that old slice.

**Prop. W2 (robust write: IL-2, T, `t_w = 0`, `|ε| ≥ y*`).** [PD; HA bracketing the roots]

*Construction: the star protocol `Π(m, K)`.*
- Centres `k_1, …, k_m` at pairwise sup-distance at least 10.
- For each centre `k`:
  - `B(k) = {k ± e_i}`;
  - the register sites are `r = k + 2s`, with `j(r) = k + s`;
  - each register site has exhaust neighbours `E(r) = N(r) ∖ {j(r)}`.
- Windows:
  - `R_S = ∪ ({k} ∪ B(k))`;
  - `R_M` = the `6m` register sites;
  - `R_E = ∪ E(r) ∪ Z`, where `Z` holds `K` further sites at distance at least 3 from every other window;
  - `R_X = ∅`.
  - The windows are disjoint, checked coordinatewise.
- `S` is the parity of `x(0)` over all B sites.
- `rdy = 1` exactly when all of the following hold:
  - `x(−1)_r = 0` on `R_M`;
  - `x(0)_e = 0` on `R_E`;
  - `x(0)_{r*} = 1` at one fixed register site `r*`.
- `m` is the identity.

*Checks.* Under IL-2 at `t = 0` all bits are independent Bernoulli(`p`). Write `y = ε^m`.
- **W1.** `S` is independent of the `W` state.
- **Non-degeneracy.** `Pr(S = 1 | Rdy) = (1 − y⁶)/2`, and `p₀ = (1 + y⁶)/2`.
- **W2, register half (exact).** On `Rdy`, `x(1)_r = x(0)_{j(r)}`, so `Σ_r x(1)_r = S`.
- **W2, source half (robust).**
  - The XOR decoder: `x(1)_k = x(−1)_k + S_k`, where `S_k` is the parity over `B(k)`. So `Σ_k x(1)_k = S + Σ_k x(−1)_k`, which succeeds with probability `(1 + y)/2`.
  - This decoder is optimal. Given `Rdy`, the B-site new slices `x(1)_j` depend only on `x(−1)_j`, `x(0)_k`, `x(0)_{r(j)}` and the edge sites adjacent to `j`. These bits are disjoint from `(x(0)_B, x(−1)_K)`, so the B-site new slices carry nothing about `S` or `x(1)_K`.
  - The posterior bias of `S_k` given `x(1)_k = o` has sign `(−1)^o`, since `ε > ε⁶`. So the MAP decoder of the parity is the XOR decoder.
  - The robust bar `max{3/4, p₀ + 1/4}` therefore holds exactly when `y ≥ 1/2` and `f(y) := y − y⁶ ≥ 1/2`.
- **The roots of `f(y) = 1/2`.** [HA]
  - `f(0.519) = 0.499457`, `f(0.520) = 0.500229`, `f(0.832) = 0.500305` and `f(0.833) = 0.498904`.
  - `f` is concave (`f″ = −30y⁴`). So `f ≥ 1/2` exactly on `[y*, y**]`, with `y* ∈ (0.519, 0.520)` and `y** ∈ (0.832, 0.833)`.
  - On that interval `y ≥ 1/2`, and `y⁶ ≤ 0.833⁶ = 0.334 ≤ 1/2`, so non-degeneracy holds.
- **Choice of `m`.**
  - If `ε ∈ [y*, y**]`, take `m = 1`.
  - If `ε > y**`, let `m ≥ 2` be least with `ε^m ≤ y**`. Then `ε^m > y** ε > y**² > 0.69 > y*`.
  - If `ε < y*`, every `m` gives `y ≤ ε < y*`. So **the star family fails for every `0 < |ε| < y*`**, by the optimality above.
- **W0.** The excess is `p(1−p)^{36m+K} − 2^{−(36m+K+1)}`. It is positive iff `2p(2(1−p))^{36m+K} > 1`. With `K = 0` this holds for every `p ∈ [2^{−36}, 1/2)`. Smaller `p` needs some `K₁ > 0`, which exists because `2(1−p) > 1`. `Δ` is this excess.
- **W3.** Consumption: at tick 1 the old slice at `r*` is `x(0)_{r*} = 1 ≠ 0`, so `Rdy` cannot hold at tick 1. Location: on `Rdy` the `R_M` state at 0 is `(0, x(0)|R_M)`, and `x(0)|R_M` is the old slice of the `R_M` state at tick 1.
- **Operativeness (P).**
  - Each `ρ_r = v_{j(r)} + N_r`, where the `N_r` are independent with `Pr(N_r = 1) = η = (1−ε⁶)/2`.
  - So `D(ρ) := Pr(S=0, ρ) − Pr(S=1, ρ) = Π_r c(ρ_r)`, with `c(0) = (1−p) r₀` and `c(1) = p r₁`.
  - Here `r₀ = (ε+ε⁶)/(1+ε) > 0` and `r₁ = (ε−ε⁶)/(1−ε) > 0` [EA].
  - On `Rdy`, `ρ = v_B`. So the gap on `¬Rdy` is at least `Pr(v_B = ρ)[min(r₀, r₁)^{6m} − p(1−p)^{36m+K}]`, which is at least 0 for `K ≥ K₂(p, m)`.
  - Then the MAP decoder on `¬Rdy` is constant, and its success is `p₀(¬Rdy)`. ∎

So W is **ACHIEVED at the robust grade**, with an operative `Rdy`, for `|ε| ≥ y*`. By flip symmetry the same holds for `p ≥ 1 − p*`. `Δ` depends on `p`, as §2 permits.

**Maximum skepticism on this favourable branch (§A.31).**
- **The start supplies the resource.** The write happens at the instant of the posited start. It uses that start's low entropy twice: the ready event is "many zeros", typical only because `p` is small, and the source half succeeds only because the source's own old bit is predictable for the same reason.
- **W3 is met by a self-excluding marker.** Consumption holds only because `Rdy` contains the clause `x(−1)_{r*} = 0`, `x(0)_{r*} = 1`. Any event that pins (old 0, current 1) at one site cannot hold on two consecutive ticks. The bit `x(0)_{r*}` plays no part in the copy: it enters only the new slices of `j(r*)` and `E(r*)`, which no decoder uses.
- **Without the marker, W3 fails.** [PD] Let `Rdy′` be `Rdy` without the `r*` clause. Given `Rdy′` at 0, the bits not fixed by it remain independent Bernoulli(`p`).
  - Each `x(1)_e = x(−1)_e + c_e`, with `x(−1)_e` fresh and `c_e` linear in other bits. So `Pr(all x(1)_e = 0 | ·) = 2^{−30m−K} Σ_{T⊆R_E} ε^{|T|} E(−1)^{Σ_{e∈T} c_e}`.
  - Every term is at least 0, since each character mean is a positive power of `ε`, and the empty set contributes 1.
  - So `Pr(Rdy′ at 1 | Rdy′ at 0) ≥ (1−p)^{6m} 2^{−30m−K} > 2^{−36m−K} = Haar(Rdy′)`.
- **The ready event is a prepared cylinder.** At `t_w = 0`, scoring "conditional on `Rdy`" scores a Bernoulli law conditioned on a ready cylinder of the register and exhaust. That is C2's prepared start, except that W0 requires the cylinder to have excess over Haar, and every all-zero cylinder has excess when `p < 1/2`.
- **No arrow.** By C5 the mirrored protocol writes into `x(−2)` with identical scores, so the positive carries no arrow (`papers/Substratum.md:407`).
- **Correlation exclusion is only partial.** The positive meets the plan's criteria as preregistered, and its W1 and two-sided new-slice copy are the parts of the criteria that exclude C3's correlation. Its excess and consumption carry no content beyond the start and the marker, so the criteria do not distinguish it from a write into a prepared register.
- **Scope.** It shows mathematical possibility only.

**Assumption-watch marker on the plan's W3 (NEW, record only).** As preregistered, W3 compares the same `Rdy` one tick later. It does not require that the consumed part of `Rdy` be the part the copy uses. A self-excluding marker bit, which takes no part in the copy, therefore meets it, and the consumption it certifies has no informational content. This is a recorded weakness of the criterion. W3 is applied here exactly as preregistered, and the star write is scored under it as it stands. This report proposes no replacement criterion. Owner guidance (`amaybaum`, 2026-11-30, relayed by the coordinating session): "Do not retrospectively strengthen W3 to exclude the favourable example. Preserve the original criterion and document its weakness. Any improved criterion should be justified independently before a subsequent investigation."

**Middle range (OPEN; the named step).**
- For `0 < |ε| < y*`, the star family fails (above).
- No other protocol is exhibited, and no obstruction covering all protocols is established. Writes at `t_w ≥ 1`, where `Rdy` can condition on the source's old slice through `W`'s new slice, are unexamined.
- The component exceeds §10's budget of about 2 pages for this class and is OPEN.
- Near `p = 1/2`, W0 holds at any positive excess, so the question there is only the W2 bar.

**IL-3 at T.** At `t_w = 0`, the star protocol placed at distance at least 3 from the interface sees one half's Bernoulli law. So W is ACHIEVED whenever `max_i |1 − 2p_i| ≥ y*`. Otherwise W is OPEN. Exact W is NOT-ACHIEVED (E1).

**IL-4 at T.** Writes at global `t_w ≥ 1` are not constructed, so robust W is OPEN. Exact W is NOT-ACHIEVED (E1).

## 5. Resource production (P), R4

**Theorem P1.** [PD] For IL-2 at any tuple, every finite `W` and every `t ∈ ℤ`: `D_t(W) ≤ D_0(W) = 2|W|(1 − h(p))` bits.

*Proof.* `D_t = 2|W| − H(L_t X)`, where `L_t` maps onto `𝔽₂^{2|W|}`. Choose an invertible block `L₁`, so that `L_t X = L₁X₁ + L₂X₂` with `X₁ ⫫ X₂`. Then `H(L_t X) ≥ H(L₁X₁) = 2|W| h(p)`. ∎

**Consequences.**
- `x(1)_n` has bias `ε^{2d+1} ≠ ε`, so `µ₀` is not invariant [EA], and MAINTAINED is excluded.
- PRODUCED is excluded by P1.
- **So P is NOT-ACHIEVED for IL-2 at every `p`, at T and G, and on IL-4 laws along IL-2 trajectories.**
  - This reads the plan's `t = 0` as the start of the trajectory. That reading fits §1's `µ_t = φ^t_* µ₀`, IL-4's "inherits its start's label" and R4's wording, and it is the less favourable reading.
  - Under the alternative, an IL-4 law taken as its own start, P1 does not decide PRODUCED. A return of readiness along the trajectory would then count as production. That case is not examined.
- The label is INHERITED at Prop. W2's writes. Elsewhere it is ABSENT or INHERITED, undecided.

**R4.**
- Along IL-2 trajectories P is only INHERITED, never PRODUCED.
- Along IL-3 trajectories it is OPEN. P1 needs a single parameter, and transport across the interface can raise readiness.
- At G transport does raise it [EA]. Take `p₂ = 1/2` and `W = {z₀, z₀+1}` in the right half. Then `D_0(W) = 0`, while `(−1)^{x(t)_{z₀} + x(t−1)_{z₀+1}} = (−1)^{x(0)_{z₀−t} + x(−1)_{z₀−t+1}}` has mean `(1−2p₁)² ≠ 0` for `t ≥ z₀ + 2`.
- At T this is neither shown nor excluded.

**Assumption-watch marker on PRODUCED (NEW, record only).** The PRODUCED label compares whole-window readiness with its value at `t = 0`. It would credit as "produced" the transport of start-supplied low entropy across an IL-3 interface, as at G. The plan would then print "P ACHIEVED" for transported start entropy. Any PRODUCED under a POSITED-START law therefore carries a transport caveat in the component table (§8). Line 5's text "PRODUCED from the start" keeps such a case in relocation class.

## 6. Hold (H), Read (R), Renewal (N)

**Lemma H0.** [PD]
- With `m` the identity, `M_{t_w+1}` and `M_{t_w+2}` both contain `x(t_w+1)|R_M`, so `τ_g ≥ 2`.
- For every protocol, the source's two-slice state at ticks `t_w+1` and `t_w+2` contains `x(t_w+1)|R_S`, which recovers `S` at grade `g`. That is above baseline: `p₀ + 1/4` for robust recovery, and `1 > p₀` for exact recovery.
- So "outlives its source" cannot hold before tick 3, and H requires `τ_g ≥ 3`. ∎

**H: OPEN** at every value, for every class and both tuples.
- Named step: a protocol whose register recovers `S` at every tick up to some `τ ≥ 3` while the source drops to baseline at some tick in `[3, τ]`, or an obstruction.
- For the star protocol, `x(3)|R_M` mixes `x(1)|R_M` with `x(2)` on the register's neighbours, including noisy B sites. The tick-3 analysis exceeds §10's budget.
- Persistence class: not determined.

**R: OPEN** at every value.
- R presupposes W at the same protocol, with `τ ≤ τ_g`.
- The reader's old slice lies outside `W`, so `Rdy` cannot fix it. It enters the reader as fresh Bernoulli(`p`) noise, the same obstruction the source half meets.
- A candidate [C] interleaves stars on a `3·D₃` lattice, so that each reader site has six register neighbours. Its boundary, its effect on W2 and Rd2–Rd4 are not checked.
- Named step: a protocol meeting Rd1–Rd4 at some `p` where W holds, or an obstruction.

**N: OPEN.** It presupposes H and R in cycle 1, both OPEN. Two points are recorded, not argued:
- RENEW-∞'s uniform excess across cycles bears on the A3 question.
- P1 does not cover laws conditioned on earlier cycles.

**IL-1 (R1).** As in C1.

## 7. R5 and RG

**R5.** The positives are the robust writes of Prop. W2, and IL-3 at the same placements. Under `N_ν` (current-slice flips, probability `ν`):
- The source-half decoder succeeds with probability `(1 + y(1−2ν)^m)/2`, and the register half with `(1 + (1−2ν)^{6m})/2`.
- For every `|ε| > y*`, choose `m` with `y` in the open interval `(y*, y**)`. Such an `m` exists, by the choice-of-`m` argument with `m + 1` used if `ε^m = y**`. The bars then hold for all `ν ≤ ν₀(p) > 0` [PD].
- At `|ε| = y*` exactly, the bar holds with equality and fails for every `ν > 0` within this family.
- W0, W1 and W3 concern the state at tick 0 and are unaffected. Operativeness under noise is not checked.
- At `ν = 1/2` W fails (C4b).
- C4a is not applied.
- H is not achieved, so "reliable" is not printed. The text says "retained two ticks in the noise-free rule, with the identity register function".

**RG.**
- Exact W: NOT-ACHIEVED (E1).
- Robust W: the star family fails at G, since a centre has two neighbours and `y − y² ≤ 1/4 < 1/2`. Other designs, including mover transport, are OPEN.
- P: NOT-ACHIEVED for IL-2 (P1 holds at every `d`). For IL-3, transport raises `D` (§5), and P is OPEN.
- H, R and N: OPEN.

## 8. Component table

**8a. Verdicts under the tuning test.** One row per law class and tuple, no merged cells. These are the verdicts the rule uses.

| Class | Tuple | Origin | P | W | H | R | N |
|---|---|---|---|---|---|---|---|
| IL-1 Haar / N-law | T | SELECTED | ABSENT | NOT-ACH | not scored | not scored | not scored |
| IL-1 A2 | T | SELECTED | fails tuning | fails tuning | not scored | not scored | not scored |
| IL-2 | T | POSITED-START | NOT-ACH | OPEN | OPEN | OPEN | OPEN |
| IL-3 | T | POSITED-START | OPEN | OPEN | OPEN | OPEN | OPEN |
| IL-4 of IL-2 | T | POSITED-START | NOT-ACH | OPEN | OPEN | OPEN | OPEN |
| IL-4 of IL-3 | T | POSITED-START | OPEN | OPEN | OPEN | OPEN | OPEN |
| IL-2 | G | POSITED-START | NOT-ACH | OPEN | OPEN | OPEN | OPEN |
| IL-3 | G | POSITED-START | OPEN (transport caveat) | OPEN | OPEN | OPEN | OPEN |
| IL-4 of IL-2 | G | POSITED-START | NOT-ACH | OPEN | OPEN | OPEN | OPEN |
| IL-4 of IL-3 | G | POSITED-START | OPEN (transport caveat) | OPEN | OPEN | OPEN | OPEN |

**8b. Per-parameter diagnostics.** These are not tuning-test verdicts.

| Class | Tuple | Parameter values | P | W | H | R | N |
|---|---|---|---|---|---|---|---|
| IL-1 A2 | T | `L` above the window diameter | ABSENT | NOT-ACH (W0) | not scored | not scored | not scored |
| IL-1 A2 | T | smaller `L` | undecided | undecided | not scored | not scored | not scored |
| IL-2 | T | `|1−2p| ≥ y*` | NOT-ACH, label INHERITED | robust ACH (`t_w = 0`, W3 by marker); exact NOT-ACH | OPEN (τ ≥ 2 with identity `m`; source keeps `S` at tick 2) | OPEN | OPEN |
| IL-2 | T | `0 < |1−2p| < y*` | NOT-ACH, label undecided | robust OPEN (star family fails); exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-3 | T | `max_i |1−2p_i| ≥ y*` | OPEN; label INHERITED at the `t_w = 0` write | robust ACH (`t_w = 0`, W3 by marker); exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-3 | T | `max_i |1−2p_i| < y*` | OPEN | robust OPEN; exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-4 of IL-2 | T | all | NOT-ACH | robust OPEN; exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-4 of IL-3 | T | all | OPEN | robust OPEN; exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-2 | G | all | NOT-ACH | robust OPEN (star family fails); exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-3 | G | `p₂ = 1/2`, some `W` | `D` rises by transport; no write, P OPEN | robust OPEN; exact NOT-ACH | OPEN | OPEN | OPEN |
| IL-A3 | — | — | R6 out of scope (row B) | — | — | — | — |

Clause 0 outputs:
- C2's target-prepared law: RELOCATION-TO-INITIAL-CONDITION (TARGET-PREPARED).
- The C3 Gibbs-probe member: UNADMITTED.

## 9. Rule application (§7), line by line

1. **VOID:** no control failed. Not matched.
2. **Lines 2–3:** only through IL-1, which C1 closes. Excluded.
3. **Line 4:** IL-A3 is not in 𝓛 (row B; no gate decision). Excluded.
4. **Line 5:** RELOCATION needs W, H and R under the tuning test for a POSITED-START class.
   - For IL-2 at T, W is OPEN at `0 < |ε| < y*`, and H and R are OPEN at every value.
   - For IL-3 and IL-4 the same holds.
   - **Neither met nor excluded, so the rule stops at line 9.**

**Generated verdict text.** "INCONCLUSIVE; A3 undecided (row B), R6 out of scope. First OPEN step: IL-2 at T, write at the robust grade for p ∈ (p*, 1 − p*), p ≠ 1/2, p* = (1 − y*)/2 ≈ 0.240. Decided components:
- P: not achieved for IL-2 and its trajectories at every p, at T and G (readiness never rises above the start); label inherited at the achieved writes.
- W, exact grade: not achieved for any admitted law with full-support marginals, at T and G; A2 at small L undecided.
- W, robust grade: achieved for IL-2 at T at |1−2p| ≥ y* at write tick 0, and for IL-3 at T when one side meets that bound. Its consumption is met only by a self-excluding marker.
- H, R and N: open.
- Persistence class: not determined; with the identity register function every achieved write is retained two ticks in the noise-free rule.
- Renewal: open.
- Every achieved component is relocation class, supplied by the posited start; nothing is sourced; no reusable recording mechanism is claimed; operational realization not established."

## 10. Invariant-to-checkpoint results (§12)

| Invariant | Result |
|---|---|
| Unchanged rule, coefficients, carrier | Held. Every substitution uses `x(t+1) = A x(t) − x(t−1)`, `A = Σ_j (T_j + T_j⁻¹)` at T and G (`papers/SM.md:296`, `:298`) |
| IL fixed before any argument | Held. Plan §3 is applied unchanged |
| IL independent of the target | Held. TI-1 and TI-3 re-applied; C2 green |
| Four components scored separately | Held in rev 1. §8a and §8b have one row per class and tuple, separate P, W, H, R and N columns, and no merged cells. Rev 0 reported this as held without the table; that is corrected |
| P scores only an operative `Rdy` used by a write | Held. INHERITED is tied to Prop. W2's write and its operativeness checks. P1 is a NOT-ACHIEVED proof that needs no write |
| Correlation scores nothing | Held. C3 and C3′ green. The W3-marker limitation is disclosed in §4 |
| `τ_g` contiguous | Held. Ticks 1 and 2 are stated, with identity `m`; nothing beyond is claimed |
| `Δ` quantifier | Held. Pointwise in `p`, with its value given |
| "Reusable" and "reliable" | Neither is printed as a claim; both appear only in negations |
| Relocation never reported as sourced | Held. Origins in §8a; lines 2–4 excluded |
| Control answers independent of the statements | Held. Each cites a record on `main`, a definition or a substitution |
| Controls before verdicts | Held (§1 before §§4–9) |
| Tuning test applied | Held. §8a is separate from §8b, and no line is matched on per-value results |
| A3-READ reading-only, within its limit | Held. A hypothesis table, no proof; one remark beyond reading scope is labelled and routes nothing; about 4 pages |
| Argument within size limits | About 11 pages. Each component over budget is OPEN with its step named: H, R, middle-range W, IL-3 P |
| No computation or Lean | Held |
| No off-`main` proof imported | Held (§12) |
| A3 status carried | Held. Row B, printed in the headline |
| No new postulate adopted | Held |

## 11. What this report does not establish

This report does not establish any of the following:
- **Records and mechanisms.** Any sourced record, reusable mechanism, operational realization, executing selector or embedded read. O-ACC stays UNSOURCED / NOT PASSED, and O-INS stays blocked.
- **Hold, read or renewal.** Any hold beyond the rule's two-tick retention, any read, or any renewal.
- **Consumption with content.** Any consumption of readiness by the copy itself: W3 is met by a marker (§4).
- **A middle-range negative.** That no robust write exists for `0 < |1−2p| < y*`, at any tick or for IL-4. The star family's failure there, and at G, concerns that family only.
- **An explanation of the start.** The positive writes relocate the resource to IL-2 and IL-3, which stay posited; #1112 is unchanged.
- **Production by the dynamics.** P1 excludes it along IL-2 trajectories. For IL-3 the only rise found is transport, at G.
- **A2 at small `L`.**
- **Other questions.** Anything on A3 beyond A3-READ's routing; anything beyond T, G, the noise model `N` and the IL list; anything quantum; any temperature.
- **Status on `main`.** It is author work awaiting independent review (§A.46).

## 12. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| PLAN.md and EVIDENCE.md at `679c20a1` | All criteria and the decision rule | Support off `main`; a gap until the plan lands with or before this report |
| A3-READ (this unit) | Row B; C4a | Support off `main`; lands with this report |
| Independent review of rev 0 at `24dbc8ea` | The rev 1 corrections | Provenance; each correction re-derived here |
| #914 comment 7276608775 | Authority | Provenance, quoted with author and date |
| Owner safeguard and R1 guard (relayed) | Four-component scoring; relocation labels | Provenance; GitHub records to be cited at landing |
| Rev 0 plan-review construction | C3 | Provenance; re-derived here |
| arXiv full texts | C4a; A3 | External literature, confirmed online |
| Owner guidance on W3 (`amaybaum`, 2026-11-30, relayed) | §4 W3 marker; Standing | Provenance of authority; GitHub record to be cited at landing |

Records on `main` used as support, each re-derived where a verdict uses it:
- O-ACC2 G0, T2 and T4, and its C8 row;
- BSM-1 K-½;
- MR-1 Lemma R;
- `papers/SM.md:296`, `:298`;
- `papers/Substratum.md:58`, `:407` (context only).
