# EMERGENT-LIN (#1049): execution record

**Standing.** Execution of the approved plan. Model-written by the designated writer. Derivations are the writer's and are labelled [P-here] (paper derivation in this record). This record received the one independent result review that plan §13 requires before any landing request: ACCEPT WITH NITS, with the hand checks of every rendered verdict and a byte-identical replay of C1; §12 records the disposition of its findings. Nothing is adopted. No manuscript, Lean, premise or registry change, and no commit or GitHub write.

- **Plan executed.** `EL-PLAN.md` draft 1.1 on PR #1698 at `f072db0fa0e55b0a464adca5bb22790b8451447b` (sha256 `fe52312134ff0ce56a9cc04930aec20206107961dc89fc018ce0c7b4604f250b`, byte-identical to the reviewed text). The audit is `EL-AUDIT.md` at the same commit (sha256 `1a332ef0…`). Line references are to `main` at `29e3f44b`.
- **Authority.** Owner `amaybaum`, #1049 comment 7311650340 (2026-12-01), as relayed by the coordinator, quoted: "Execute EMERGENT-LIN at the reviewed plan, accepting the primary defect measure, provisional H-DITHER and H-ARCH, the NL-DEPTH boundary, Q5 and C1 after the paper derivations. Defer adding Q2R and XY-OR pending the NL-ENERGY review." Neither Q2R nor XY-OR is added.
- **Order.** Paper stage first, depth-first (P0, P1, P2-0, P2, P3, P3b, P5a, P7, P6, P4; P5b not attempted, §8). C1 ran after the paper stage (§10). No other computation.
- **Hypotheses carried** (plan §3): H-WIN (preparation about a uniform background, inside the window), H-READ (the readouts of plan §2.2; physical source NOT PASSED, A1-08), H-DITHER (provisional; Q4 only), H-ARCH (provisional; Q2-A only).

## 1. Summary of verdicts (paper stage)

| Question | Verdict (plan's vocabulary) | Hypotheses carried |
|-|-|-|
| Q1 | **NEGATIVE-SCOPED**: no scalar, centre-free, O_h-symmetric, nearest-neighbour (xiii) rule, linear or not, has exact normalized NL5 under a site readout with values in a lattice hℤ at d ≥ 2; exact closure on a box forces the rule to be integer-affine there | H-WIN (box about a stationary background), H-READ (R-SITE) |
| Q2-F | **NEGATIVE-FINITE-Q** (elaborating): for every rule, δ_abs ≥ 1/3 on 𝒫_smooth, so η ≥ ℓ²/(3A) ≥ 2ℓ²/(3q) inside the window; no rule has asymptotic AE under R-SITE at fixed q | H-WIN, H-READ |
| Q2-R | **REGIME-PROVED** for R_q, with explicit bounds inside the window; the extent of the window clause over the whole preparation class at fixed q is a named gap (§4) | H-WIN, H-READ |
| Q2-A | **POSITIVE-UNDER-H-ARCH**: RZ has AE(R-SITE) along any family with A/ℓ² → ∞ and T = ⌈ℓ√3⌉ | H-ARCH, H-WIN, H-READ; MS3 kept |
| Q2-C | **PROVED-POINTWISE**; extended to every d (§5) | H-READ |
| Q2-D | (⇒) recorded as near-definitional; (⇐) proved for any rule through the Duhamel lemma | H-READ |
| Q3 | **NOT-EMERGENT** for each of the three T_os members; class result: conditions (i)–(iv) of class T do not give NL5 | H-WIN or H-ARCH, H-READ |
| Q4a, Q4b | **Stopped: not executable as written** (§8). A definitional inconsistency in plan §2.6, introduced by the writer's R1 edit, makes the ME decision rule contradict the plan's own Q4a identity. Reported, not repaired | — |
| Q4c | no scaling statement proved; not reported as one (§8.3) | — |
| Q5a | **INCONCLUSIVE**, with a proved k = 0 obstruction for a massless A1-only branch on the six-link carrier (§9.1) | H-READ (R-MULTI) |
| Q5b | **DECIDED-ADMITS-NONLINEAR** for even q with 3 ∤ q (q = 2^16 included); empty over ℤ; **OPEN** for odd q (§9.2) | none beyond the class definition |

**Productivity (plan §5, fixed rule): GEM**, by items (i) (P1's integer-affine form), (ii) (Q2-R's explicit finite-q bounds for R_q, outside `AFF_*`, and Q2-A under H-ARCH) and (iv) (Q5b for even q). Item (iii) is met only formally by P2's general-d extension, which is thin (§5); it is not relied on. Q2-F and the one-step Hermite identity are elaborating.

## 2. P0: literature step

| Item | Checked | Use here |
|-|-|-|
| McKee and Smyth, "Integer symmetric matrices having all their eigenvalues in the interval [−2,2]", J. Algebra 317 (2007) 260–290 (arXiv 0705.3599); extends J. H. Smith's 1970 classification of cyclotomic {0,1} graphs | existence, scope and statement checked by web search (abstract and record); full text not read | background for Q5a; the §9.1 lemma does not depend on it |
| Gray and Stockham, "Dithered quantizers", IEEE Trans. Inf. Theory 39 (1993) 805–812; Schuchman (1964), cited there | existence checked; contents not read | background only; Q4a uses Hermite's identity, proved in §8 |
| Mori–Zwanzig, Koopman, FPUT, FHP lattice gases, Hedlund's factor maps, exact lumping | not re-read; [O] | background only; no proof here uses them |
| PR #1636 (Approximate LIFT, #914), report on its branch | read: a robust bit-recovery bound against a one-tick RMS real-wave defect, for the q = 2 linear tuple under Haar measure | no overlap with P3; it concerns a different readout (a bit) and a linear rule. Its RMS-defect notion is analogous to τ's norm |

## 3. Q1: exact emergence under the site readout (P1)

**Theorem 1 [P-here].** Let d ≥ 2. Let a scalar rule in the (xiii) form, x(t+1) = F(x(t)) − x(t−1) over ℤ/q, have each F_i depend only on the 2d nearest neighbours of i, invariantly under the neighbour permutations induced by O_h (centre-free, ledger (xi)). Let the readout be site-wise, φ_i = h·(r(x_i) − r(c_i)), where r is integer-valued and, on the box below, a unit change of x_i changes r(x_i) by exactly 1. Suppose that on a box B of amplitude A ≥ 1 (both slices within A readout units of a background c) the field obeys φ(t+1) = Lφ(t) − φ(t−1) exactly for one step, with L real and translation-invariant. Then:
1. for all i, k, the entry ℓ_ik is an integer; ℓ_ii = 0; ℓ_ik = 0 unless k ∼ i; and ℓ_ik = a for all k ∼ i, for one integer a. Consequently, on B, φ(t+1)_i = aΣ_{j∼i} φ_j(t) − φ_i(t−1): the rule is integer-affine on the box in readout coordinates;
2. L̂(0) = 2d·a. No L in the target set 𝒯 (which requires L̂(0) = 2) exists, since a = 1/d is not an integer.

*Proof.* Take two states in B that differ only by one readout unit h at site k of the current slice (possible since A ≥ 1). The exact law gives φ(t+1) − φ′(t+1) = hLe_k. Both outputs take values in hℤ, so (Le_k)_i ∈ ℤ for every i. The output at i reads x_i(t) not at all (centre-free) and reads no non-neighbour, so ℓ_ii = 0 and ℓ_ik = 0 for k ≁ i. O_h acts transitively on the 2d neighbours and fixes F_i's form; with translation invariance of L, ℓ_ik takes one value a on all neighbours. Then L̂(0) = Σ_k ℓ_ik = 2d·a. The massless, constant-preserving target needs L̂(0) = 2. □

- **d = 1 contrast.** a = 1 is an integer, and the exact linear rule x_{i−1} + x_{i+1} − x(t−1) is an exact massless wave on the window: control PC-2 holds.
- **Edge cases.** A readout with coarser increments (single-site changes move φ by g·h, g ≥ 2) gives gh·ℓ_ik ∈ hℤ, so ℓ_ik ∈ (1/g)ℤ; then a = 1/d is admissible when g is a multiple of d. Such a readout skips values: it is a relabelling of a coarser alphabet, and N3 or the lattice hypothesis governs it; the theorem does not cover it. A non-uniform background changes nothing: the argument compares states differing at one site and uses only translation invariance of L.
- **Verdict Q1: NEGATIVE-SCOPED** (class: scalar, centre-free, O_h-symmetric, nearest-neighbour (xiii) rules at d ≥ 2; readout R-SITE with the lattice hypothesis; nothing is said of other readouts). Hypotheses carried: H-WIN (the box about a stationary uniform background is H-WIN's preparation), H-READ. Controls: PC-1 (the real map, D ≡ 0 by definition), PC-2 (d = 1, above), PC-3 (α = 1 gives L̂(0) = 6; α ≡ 3⁻¹ mod 2^16 has |a| = 21845 ≥ q/4, no window: A5-PHYS §5.1), PC-4 (a site-wise relabelling breaks the lattice hypothesis; it is EE-RELABEL by N3), TC-1 and TC-2 (excluded by N2, N1) all give their known answers.

## 4. Q2: approximate emergence under the site readout (P2-0, P3)

**Lemma 2 (finite-q floor) [P-here].** For every rule, every integer site readout, every uniform background c, every A ≥ 1 and every ℓ ≥ 8: δ_abs(𝒫_smooth(c, A, ℓ)) ≥ 1/3 with L = (1/3)Σ_nn at d = 3.

*Proof.* D(1)_i = φ_i(2) + φ_i(0) − (1/3)Σ_{j∼i} φ_j(1) lies in ℤ − Σ/3. Take g_0 = g_1 = (3/(4A)) sin(x_1), admissible since every derivative is at most 3/(4A) ≤ 1. Then round(A g) takes values in {−1, 0, 1} and changes by at most 1 between axial neighbours (slope ≤ 3/(4ℓ) < 1). Where it first steps from 0 to 1 along axis 1, the last 0-site has axial neighbours 0 and 1 and four transverse neighbours 0: Σ = 1, so |D(1)_i| ≥ 1/3. □

- **Consequence (Q2-F).** η = δ_abs ℓ²/A ≥ ℓ²/(3A). Inside the window the amplitude satisfies A ≤ q/2, so η ≥ 2ℓ²/(3q) (≥ 4ℓ²/(3q) under the plan's A < q/4). At fixed q, η → ∞ as ℓ → ∞. **Verdict Q2-F: NEGATIVE-FINITE-Q** (elaborating). Carried: H-WIN, H-READ.

**Lemma 3 (Duhamel bound) [P-here].** Let L = (1/3)Σ_nn on a torus (ℤ/L_t)^3. For any field sequence φ with φ(0), φ(1) equal to those of the target evolution φ^lin, define D(t) = φ(t+1) − Lφ(t) + φ(t−1). Then for t ≥ 2, RMS_i |φ_i(t) − φ^lin_i(t)| ≤ Σ_{s=1}^{t−1} (t − s)·RMS(D(s)) ≤ δ_abs·t(t−1)/2. Hence τ(T) ≤ δ_abs T(T−1)/(2A).

*Proof.* e = φ − φ^lin has e(0) = e(1) = 0 and e(t+1) = Le(t) − e(t−1) + D(t). In each Fourier mode, L̂(k) = (2/3)Σ_j cos k_j ∈ [−2, 2]; write L̂ = 2cos ω. Then ê(t) = Σ_{s=1}^{t−1} U_{t−1−s}(cos ω) D̂(s), with U_n the Chebyshev polynomial of the second kind, |U_n(cos ω)| = |sin((n+1)ω)/sin ω| ≤ n + 1. Parseval and RMS(D) ≤ sup|D| give the claim. □ This holds for every rule and every trajectory, wrapped or not, since D absorbs everything; it also serves as a pipeline control in C1.

**Lemma 4 (stationarity) [P-here; property from UNIV-1 "Properties of RZ"].** In RZ, y(t+1) = G(Σ_nn y(t)) − y(t−1) with G(s) = ⌊(s+1)/3⌋, a state with equal slices y(t−1) = y(t) = y is a fixed point iff |Δ_lat y_i| ≤ 1 at every site, where Δ_lat y_i = Σ_{j∼i} y_j − 6y_i.

*Proof.* G(6y_i + Δ_i) = 2y_i + G(Δ_i), since 6y_i/3 is an integer. So y(t+1)_i = y_i + G(Δ_i). G(s) = 0 iff |s| ≤ 1 (UNIV-1). If every |Δ_i| ≤ 1, the next slice equals y and the state repeats forever; if some |Δ_i| ≥ 2, that site moves. □ R_q at c = q/2 inherits it while values stay in [0, q − 1] (UNIV-1 Lemma 2.1, one direction).

**Theorem 5 (R_q's regime, Q2-R) [P-here].** For R_q at q = 2ⁿ about c = q/2, on any preparation class and horizon whose trajectories stay in the window (|y| < q/2 at every site and time up to T):
1. δ_abs ≤ 1/3, with equality on 𝒫_smooth (Lemma 2); so η = ℓ²/(3A) exactly;
2. τ(T) ≤ T(T−1)/(6A) (Lemma 3);
3. the region R(q) contains every (A, ℓ, T) with ℓ² ≤ (3/10)A, T(T−1) ≤ (3/5)A and the window clause; there η ≤ 0.1 and τ ≤ 0.1;
4. lower edge: along any family with A/ℓ² ≤ M, η ≥ 1/(3M) (Lemma 2); and an equal-slice preparation with |Δ_lat y| ≤ 1 everywhere is frozen (Lemma 4) while the target moves.

- **Named gap.** The window clause is a condition on all trajectories from the class. Admissible preparations include independent slices (an O(A) initial velocity), whose fields grow up to about A·T, and an a priori sup-norm bound over the whole class needs ℓ∞ bounds on the lattice propagator, which are not available (review F9). Whether R(q) is nonempty as a class-level region at q = 2^16 is therefore not proved here. C1 checks the window on its instances only.
- **Verdict Q2-R: REGIME-PROVED** in the form stated (bounds 1–4 inside the window), with the window-extent gap named. Carried: H-WIN, H-READ. MS3 is kept; no credit.

**Theorem 6 (Q2-A, under H-ARCH) [P-here].** For RZ on ℤ-valued amplitudes on tori of side L_n carrying admissible periodic profiles, along any family with ℓ_n → ∞, A_n/ℓ_n² → ∞ and T_n = ⌈ℓ_n√3⌉: η_n = ℓ_n²/(3A_n) → 0 and τ(T_n) ≤ T_n(T_n − 1)/(6A_n) ≤ (ℓ_n² + ℓ_n/√3)/(2A_n) → 0. *Proof.* Lemmas 2 and 3 with δ_abs = 1/3; there is no window under H-ARCH. □
- **Verdict Q2-A: POSITIVE-UNDER-H-ARCH.** Carried: H-ARCH, H-WIN, H-READ. At finite q the same statement reads as Q2-R's bounds with the window clause, whose usable range grows with q (ℓ² ≤ 0.3A < 0.15q), against SM:94's alphabet-size hypothesis for this readout. MS3 is kept.

## 5. Q2-C and Q2-D (P2)

**Proposition 7 (pointwise characterization) [P-here; d = 3 hand-checked by the review].** With L = (1/d)Σ_nn on the site lattice and integer deviation response n(y) = F̃_i(c + y) − F̃_i(c), on 𝒫_box:
- d = 3: if |n(y) − Σ_j y_j/3| < 2/3 for every y in the box, then n(y) = ⌊(Σ_j y_j + 1)/3⌋ (R_q's deviation rule); the minimum achievable defect is 1/3. The background is automatically stationary (y = 0 forces F̃(c) − 2c ∈ ℤ with modulus < 2/3, so 0).
- general d: let m_d = ⌊d/2⌋/d, the largest distance from r/d to ℤ. For odd d, a defect below 1 − m_d = (d+1)/(2d) forces n(y) = the nearest integer to Σ/d, uniquely, and m_d is the minimum defect. For even d, the minimum defect is 1/2, attained with a free choice at the ties Σ ≡ d/2 mod d, so no uniqueness holds.

*Proof.* For each residue class of Σ mod d, the nearest integer is at distance ρ_r ≤ m_d and the next at 1 − ρ_r ≥ 1 − m_d. □
- **Verdict Q2-C: PROVED-POINTWISE.** It concerns values under this absolute criterion on the full box only and has no provenance consequence: MS3 and node N-b are not decided by it. The general-d extension formally meets productivity item (iii) but is a two-line residue argument; it is not relied on for the gem verdict.
- **Q2-D.** (⇒) AE along a family implies |n(y) − Σy/3| = o(A/ℓ²) on the states visited: this is the definition of η, recorded as near-definitional. (⇐) If a rule agrees with Σ/3 to o(A/ℓ²) on all visited states (in the window), then η → 0, and Lemma 3 gives τ(⌈ℓ√3⌉) → 0, so AE holds. Proved for any rule. Carried: H-READ (and H-WIN for the window).

## 6. Q3: the order-statistic class T_os (P3b)

**Lemma 8 [P-here].** Every T_os member F = x_(j) + x_(7−j) satisfies F(x + c·1) = F(x) + 2c on the window or under H-ARCH, so its uniform mode is massless (A5-FEAS F6 holds).

**Theorem 9 [P-here].** At c = q/2 inside the window, or under H-ARCH, each T_os member has η bounded below by a positive constant for all ℓ ≥ ℓ₀ and all A; none has AE(R-SITE).

*Proof.* Use the axis plane wave g_0 = g_1 = cos(x_1), admissible. With y = round(A g), the four transverse neighbours of every site equal its own value exactly. At a site where y_i lies weakly between its axial neighbours y_±, the six neighbour values sorted are y_−, y_i, y_i, y_i, y_i, y_+ (or reversed), so:
- j = 1 (max + min): F = y_+ + y_−, and D(1)_i = (2/3)Δ_1 y_i, with Δ_1 y_i = y_+ + y_− − 2y_i. On such sites the rule is the exact one-dimensional integer wave with coefficient 1, speed 1 against the target's 1/√3 (control SC-1's known answer);
- j = 2, 3: F = 2y_i, so D(1)_i = −(1/3)Δ_1 y_i; the field does not propagate.

Choose n with n/ℓ within 1/ℓ of π/3. There cos = 1/2 + O(1/ℓ) and sin ≥ 0.86 − O(1/ℓ). For A/ℓ ≥ 4 the axial values are strictly monotone, and Δ_1 y_i = −4A cos(n/ℓ) sin²(1/(2ℓ)) + ρ with |ρ| ≤ 2. So |Δ_1 y_i| ≥ A/(2ℓ²)(1 − O(1/ℓ)) − 2, and η ≥ c_j(1/2 − O(1/ℓ)) − 2c_j ℓ²/A, with c_1 = 2/3 and c_2 = c_3 = 1/3. Lemma 2 gives η ≥ ℓ²/(3A) as well. If ℓ²/A ≥ 1/10, the second bound gives η ≥ 1/30; otherwise the first gives η ≥ c_j(1/2 − 1/5) − O(1/ℓ) ≥ 1/10 − O(1/ℓ); and if A/ℓ < 4, ℓ²/A > ℓ/4 makes Lemma 2's bound large. □
- **Verdicts Q3:** x_(1) + x_(6): **NOT-EMERGENT**; x_(2) + x_(5): **NOT-EMERGENT**; x_(3) + x_(4): **NOT-EMERGENT**. **Class result:** translation covariance, monotone response, reflection covariance and O_h symmetry do not give NL5. The missing property is the isotropic, direction-independent second-order response, which R_q gets from the full neighbour sum. Carried: H-WIN (or H-ARCH), H-READ.

## 7. Controls (paper stage)

All paper known answers of plan §6 are reproduced: PC-1, PC-2, PC-3, PC-4, TC-1, TC-2 (§3); NC-1 (S1: a uniform shift A gives F-shift A, so λ + λ⁻¹ = 1 at k = 0 under any readout commuting with uniform shifts: gapped); NC-2 (X-NL: XOR of six equal values is 0: gapped); NC-3 (S4: with two neighbours at A and the rest at 0, n = A² against the target 2A/3, so η ≥ (A − 2/3)ℓ², unbounded in A); SC-1 (Theorem 9, j = 1); KA-1 (deviation identity from UNIV-1 Lemma 2.1; L̂(0) = 2; δ_abs = 1/3 by Theorem 5); LB-1 (Round H-A [K], cited); MC-2 (R_q at m = 1 is the site readout, defect 1/3). MC-1 belongs to Q4, which is stopped (§8). No control failed.

## 8. Q4: stopped as not executable as written

### 8.1 The inconsistency

- Plan §2.2 defines R-MEAN's field as φ_i(t) = E[X_i(t) ∣ coarse history up to t]/m − X_c/m, under the residual law the dynamics produces.
- Plan §2.6 defines ME by |φ(t+1) − Lφ(t) + φ(t−1)| ≤ ε_K "with φ the R-MEAN field", and states that a one-step statement about E[X(t+1) ∣ history] "transfers to φ(t+1) by the tower property".
- Plan Q4a records ME(m, uniform, 1) with ε₁ = 0 for 3 ∣ m.

These cannot all hold. φ(t+1) is conditioned on the realized coarse value z(t+1), which is not a function of the history up to t: under H-DITHER, X(t+1) = G(S) − m z(t−1) − ρ(t−1), and as ρ(t−1) runs over m consecutive values, X(t+1) runs over m consecutive integers, which occupy two coarse cells unless G(S) − m z(t−1) ≡ m − 1 mod m; S varies as well. So on some realizations |φ(t+1) − Lφ(t) + φ(t−1)| > 0, and the literal ME has ε₁ > 0, against Q4a. The tower property yields the identity for E[φ(t+1) ∣ history up to t], not for φ(t+1). The draft-1 text read "E[φ(t+1) ∣ coarse history] − Lφ(t) + φ(t−1)"; the writer's R1 edit dropped the outer conditional expectation. The defect is the writer's.

Under the literal reading, the per-realization fluctuation of φ(t+1) does not shrink as ℓ grows, so Q4's decision rule would return ME-NEGATIVE-SCOPED for a definitional reason only. Under the conditional-expectation reading the rule is coherent. Choosing a reading changes the plan's decision rule after approval, so the Q4a and Q4b verdicts are not rendered, and P5b is not attempted. This goes to the owner.

**Recommended reading (for the owner's decision).** Restoring only the outer conditional expectation, E[φ(t+1) ∣ z≤t] − Lφ(t) + φ(t−1), is sufficient at K = 1 but not for K ≥ 2.
- At K = 1, H-DITHER makes ρ(t−1) independent of z(t) given z(t−1), so φ(t−1) agrees with E[X(t−1) ∣ z≤t]/m, and ε₁ = 0.
- For K ≥ 2, φ(t−1) is conditioned on z≤t−1 only, while z(t) carries information about earlier residuals. The defect then contains a smoothing term, E[X(t−1) ∣ z≤t] − E[X(t−1) ∣ z≤t−1], which is not rounding error.
- The recommended reading therefore conditions every term on the same coarse history: ME is measured as E[X(t+1) − L X(t) + X(t−1) ∣ z≤t]/m. For R_q this equals E[r(S(t)) ∣ z≤t]/m, which is exactly the residual-law question of Q4b.

Q4 is not executed under any reading; it waits for the owner's decision.

### 8.2 Reading-independent results (stated, not verdicts)

**Proposition 10 (one step, in expectation) [EA, standard; P-here for the bound].** Under H-DITHER(m, uniform) on both initial slices, E[X(t+1) ∣ z(t), z(t−1)] = (1/3)E[Σ_nn X(t) ∣ z] − E[X(t−1) ∣ z] + E[r(S)], where r(s) = G(s) − s/3 ∈ {0, −1/3, +1/3} for s ≡ 0, 1, 2 mod 3.
- 3 ∣ m: each ρ_j mod 3 is uniform, so S mod 3 is uniform and E[r(S)] = 0 (Hermite's identity Σ_{r=0}^{2} ⌊(s + r)/3⌋ = s).
- 3 ∤ m: |E ω^{ρ_j}| = 1/m for ω = e^{2πi/3}, so |E ω^{S}| = m^{−6} and |P(S ≡ 2) − P(S ≡ 1)| ≤ (2/√3)m^{−6}; hence |E r(S)| ≤ (2/(3√3))m^{−6}, that is at most (2/(3√3))m^{−7} in coarse units (P5a).
- For the real linear update read at resolution m (MC-1), the identity holds with E[r] = 0 for any residual law, by linearity of expectation.

### 8.3 Q4c and P7

- **P7 (the real map under R-BLOCK(b)) [P-here, partial].** With the block law L_B = 2 + Δ_B/(3b²), which is O_h-equivariant, constant-preserving and stable on (bℤ)³, the block-averaged real evolution has defect D = O((b² − 1)A·‖∂⁴‖/ℓ⁴) per unit of initial data for C⁴ profiles; data with an O(A) initial velocity let the field grow linearly over T ≈ ℓ√3. In the RMS norm this gives η = O(b²/ℓ) for C⁴ data, → 0 as b²/ℓ → 0. Under the plan's C³ class the Taylor remainder is only O(bA/ℓ³) times the growth factor, and η is not shown to vanish; the sup-norm version needs ℓ∞ propagator bounds. Named gaps: C³ data; sup norm.
- **Q4c.** No scaling statement for R_q under R-BLOCK(b) is proved. The b^{−3/2} estimate is a statement in probability, while δ_abs is a supremum over 𝒫_res. For b = 2 and m ≥ 3, the residuals of the three private outside neighbours of each block site can set every S_i ≡ 2 mod 3, so the block average of the rounding term reaches 1/3; whether the linear-part defect can offset it was not analysed. Q4c is not reported as a scaling statement.

## 9. Q5

### 9.1 Q5a (N-a) (P6)

**Lemma 11 [P-here].** On the six-link carrier, with O_h acting by permutation of the six directions ±e_j, let a K = 6 centre-free rule be integer-linear on a window, with O_h-equivariant couplings. Then L̂(0) = Σ_e M_e lies in the commutant of the permutation representation, spanned by I, the opposite-pairing Q and the octahedron adjacency Adj = J − I − Q: L̂(0) = αI + γQ + βAdj with integers α, β, γ. Its eigenvalues are α + γ + 4β on A1, α + γ − 2β on E and α − γ on T1. If the spectrum lies in [−2, 2] and the A1 eigenvalue is 2, then β = 0, so the E eigenvalue is also 2.

*Proof.* The A1 condition gives α + γ = 2 − 4β, so the E eigenvalue is 2 − 6β, which lies in [−2, 2] only for β = 0. □
- **Deviation (action used).** Plan §4 names "the signed-permutation representation of the six-link carrier". Lemma 11 uses the unsigned permutation action of O_h on the six directions ±e_j, which is the action giving the (3, 2, 1) decomposition (SM:56, SM:114). A signed action has a different commutant, so Lemma 11 is stated for the unsigned action only and says nothing about a signed one.
- **Consequence.** A massless branch carried by A1 alone, the only one-dimensional irrep in the carrier (6 = A1 ⊕ E ⊕ T1), is impossible; masslessness on A1 brings E with it at k = 0. Whether the degenerate A1 ⊕ E branch, or a T1 branch (α − γ = 2), has a stable, quadratically isotropic massless mode for all k is not decided. K < 6 sub-carriers are not treated. The McKee–Smyth classification constrains L̂ at each k but was not needed for the lemma.
- **Verdict Q5a: INCONCLUSIVE**, with Lemma 11 as a scoped obstruction and the named gap (degenerate A1 ⊕ E and T1 branches; K < 6). Carried: H-READ (R-MULTI).

### 9.2 Q5b (COND) (P4)

- **Over ℤ: empty [P-here; review hand check].** The zero state gives Σ_i F_i(0) = 0, so F(0) = 0 by translation invariance. A single site of value A gives 6F({A, 0⁵}) = 2A, so F({A, 0⁵}) = A/3, which is not an integer at A = 1.
- **Over ℤ/q, q even, 3 ∤ q: admits nonlinear members [P-here].** Let α ≡ 3⁻¹ mod q, so 6α ≡ 2. For any function ψ: ℤ/q → {0, 1}, the rule F_i(x) = αΣ_{j∼i} x_j + (q/2)Σ_{j∼i} ψ(x_j) is scalar, O_h-symmetric, centre-free and nearest-neighbour, and Σ_i F_i(x) = 6αΣx + 3qΣψ ≡ 2Σ_i x_i on every torus of side ≥ 3. With ψ(v) = [v = 1], F(0) = 0 and the map v ↦ (q/2)[v = 1] is not additive (at v = 3 and v = −2 with q ≥ 8: q/2 ≠ 0), so F is neither additive nor affine. This includes q = 2^16.
- **Over ℤ/q, q odd, 3 ∤ q:** 6 is invertible and the torsion construction is unavailable; sums of single-site functions are forced to be constant. Whether pair or higher terms admit nonlinear members is not decided: **OPEN**.
- **Verdict Q5b: DECIDED-ADMITS-NONLINEAR** for even q with 3 ∤ q; **OPEN** for odd q. Exact conservation of Σ_i (x_i(t) − x_i(t−1)) does not select linearity at q = 2^16; it gives no candidate selection for #1049 criterion 1 there.

## 10. C1: regime map (instance support only)

### 10.1 What was run, and the instantiation choices fixed before the run

- **Script and output.** `c1_regime.py` (standard library only; 4 worker processes, results joined in a fixed order) and `c1_output.txt`.
- **Replay:** `python3 c1_regime.py > c1_output.txt`. Two runs gave byte-identical output.

| File | SHA-256 |
|-|-|
| `c1_regime.py` | `a508f7171e4d5d7fb5a163526eee13631b0cac03ec3f839bb3f3d66ca1861a92` |
| `c1_output.txt` | `d9656fd07d1fa02b0509668a9482cd7587559b72aee4f5a924a92c43da05de01` |

- **Size, as planned.** d = 3 torus of side 32 (32 768 sites); ℓ ∈ {8, 16}; A ∈ {2⁰, 2², …, 2¹²}; q = 2^16; T = ⌈2ℓ√3⌉ ∈ {28, 56}; 4 profiles; 9 rules (REAL, LIN α = 1, S1, X-NL, S4, R_q, the three T_os members). That is 504 cells and about 6.9 × 10⁸ site updates; the run took about 3.5 minutes on 4 cores.
- **Arithmetic.** Rules run in exact integers. δ_abs and η are exact rationals. φ^lin and τ use double precision, as the plan allows.
- **Instantiation 1 (profiles).** The plan names the four profiles but not their coefficients. On a torus of side 32, the longest periodic wave has lattice wave number k = 2π/32, which is c0 = 2πℓ/32 per unit of x = n/ℓ (c0 = π/2 at ℓ = 8, π at ℓ = 16). Under 𝒫_smooth's bound (every derivative of order ≤ 3 at most 1), the largest admissible coefficient is a = c0⁻³. That canonical maximum is used throughout:
  - P1: a·cos(k n₁), at rest (equal slices);
  - P2: the same axis wave travelling, with slice 1 at phase −ω, where cos ω = (2 + cos k)/3 (the target's dispersion);
  - P3: a·cos(k(n₁ + n₂ + n₃)), at rest;
  - P4: (a/2)·cos(k n₁) + (a/16)·cos(2k n₂), at rest.

  Rounding is to the nearest integer, ties to even.

  **Consequence.** Both ℓ values run the same lattice waveform, of wavelength 32 (k = 2π/32), at amplitude factors (2/π)³ ≈ 0.26 (ℓ = 8) and π⁻³ ≈ 0.032 (ℓ = 16). On a torus of side 32 with ℓ ≥ 8, 𝒫_smooth's derivative bound admits no unit-amplitude wave. C1's ℓ-dependence (for R_q, η = ℓ²/(3A)) is therefore a normalization effect only, not a wavelength effect, and C1's cells give no instance support for wavelength scaling. This is a sizing inconsistency in the plan's C1, which neither plan review caught. It changes no verdict, because C1 is instance support only and the wavelength statements rest on the paper proofs (Lemma 2, Theorems 5, 6 and 9).
- **Instantiation 2 (backgrounds).** R_q and the three T_os members run at c = q/2 with canonical representatives: that is R_q's recorded background, and the window that class T's condition (i) requires (the T_os members have no recorded background of their own). LIN, S1, X-NL and S4 run at their recorded background c = 0, with the centred readout.
- **Defined before the run.**
  - Vacuous cell: both prepared slices identically zero. Such a cell is excluded from regime counts (N1).
  - Window flag: R_q and T_os, a pre-reduction value outside [0, q − 1]; LIN and S4, a pre-reduction deviation outside [−q/2, q/2); S1 and X-NL, any negative deviation read by F (a crossing of the canonical boundary at 0).
  - Regime: not vacuous, no wrap, η ≤ 1/10 and τ ≤ 1/10.

### 10.2 Controls and instance checks (from the output)

| Check | Result |
|-|-|
| PC-1: REAL, δ = 0 and τ = 0 in every cell | PASS |
| Lemma 3 (pipeline control): τ ≤ δ_abs T(T−1)/(2A) in every cell, every rule | PASS |
| KA-1: R_q, δ_abs ∈ {0, 1/3} in every non-vacuous window cell; no R_q cell wraps | PASS |
| KA-1b (an instance check added by the writer before the run): δ = 1/3 in *every* non-vacuous R_q window cell | **FAIL**, see below |
| PC-3: LIN, no cell in regime | PASS |
| NC-1, NC-2, NC-3: S1, X-NL, S4, η > 1/10 in every non-vacuous cell | PASS (all three) |
| SC-1: S2 = T_os(1) on the axis waves P1 and P2, η > 1/10 and not in regime | PASS |
| Theorem 9 instance: on P1 and P2, every T_os member has δ_abs ≥ c_j·max|Δ₁y(1)| over sites weakly between their axial neighbours | PASS |
| Lemma 4 instance: R_q equal-slice data with |Δ_lat y| ≤ 1 stay frozen | PASS; 5 non-vacuous pinned cells (P1: ℓ = 8, A = 4, 16; ℓ = 16, A = 16, 64, 256), all frozen while the target moves (τ up to 0.41) |

**KA-1b.**
- *Where it fails.* It fails exactly in the cells with the diagonal profile P3, where R_q has δ = 0.
- *Why.* On a field depending only on s = n₁ + n₂ + n₃, the three forward neighbours share the value y(s + 1) and the three backward ones y(s − 1). So Σ = 3(y₊ + y₋) ≡ 0 mod 3, the rounding of R_q is exact, and D ≡ 0.
- *Status.* The check was stated per profile instance. The plan's KA-1 known answer is the class-level value δ_abs = 1/3 (Lemma 2), which is reproduced on P1, P2 and P4: there δ_abs = 1/3, never more. The script was not changed after the run.
- *Effect on verdicts.* KA-1 (plan) holds, and no verdict rests on KA-1b; nothing is voided.
- *Disclosure.* The failure is recorded here, not removed. It records a property of P3 that the writer did not anticipate.

### 10.3 Findings

- **R_q (Q2-R instance support).**
  - In every non-vacuous window cell on P1, P2 and P4, η = ℓ²/(3A) exactly (Theorem 5.1), and τ lies below the Lemma 3 bound.
  - Regime cells: P1, P2 and P4 at ℓ = 8 with A ∈ {256, 1024, 4096}, and at ℓ = 16 with A ∈ {1024, 4096}. Example: ℓ = 8, P1, A = 4096 gives η = 1/192 and τ = 6.8 × 10⁻⁴.
  - No R_q cell wraps, so each of these cells is an exact witness that Q2-R's region is nonempty for those trajectories at q = 2^16. The class-level window gap of §4 is not closed by instances.
  - Below the regime, η = 4/3 to 16/3; the pinned cells are frozen.
- **T_os (Q3 instance support).** On the axis waves no member enters the regime. The minimum η on P1 and P2 is 7/24 for x_(1) + x_(6), 1/3 for x_(2) + x_(5) and 1/8 for x_(3) + x_(4).
- **The diagonal sector is exactly linear for R_q and the T_os members (new, not a counterexample).** On P3, R_q and all three T_os members have δ = 0 and τ = 0 at every amplitude; all 11 non-vacuous P3 cells of each T_os member are "in regime". The reason is exact. On fields depending only on n₁ + n₂ + n₃, each site's neighbours take the value y₊ = y(s + 1) three times and y₋ = y(s − 1) three times. The sector is invariant under every translation-invariant rule. Exactness holds for every O_h-symmetric rule whose value on (y₊³, y₋³) is y₊ + y₋ = (1/3)Σ, which includes R_q's rounded third, max + min and the other symmetric pairs. It does not hold for every symmetric rule: S1, the maximum, gives max(y₊, y₋) and is not exact there.
  - This does not contradict Theorem 1: the sector fails N1, since its fields are not freely preparable.
  - It does not contradict Theorem 9: η is a supremum over 𝒫_smooth, which contains the axis waves.
  - It shows that per-profile measurements cannot discriminate these rules on that sector. It is an exact-emergence instance on a restricted, non-preparable sector, recorded as an observation and not as an EE verdict.
- **Negative controls.** LIN, S1, X-NL and S4 wrap in all 43 non-vacuous cells and have η > 1/10 throughout. Because every non-vacuous cell of these rules wraps at its recorded background c = 0, their η > 1/10 follows from the wrap, and PC-3 and NC-1 to NC-3 in C1 do not test η's power to discriminate. No verdict rests on them: their known answers are decided on paper (§7), and SC-1 is the discriminating control in C1.
- **Decision (plan §8).** C1 gives instance support for P3 and P3b and refutes neither: no cell contradicts Theorem 5, Lemma 3, Lemma 4 or Theorem 9. No verdict of §1 changes.

## 11. Record

- Work done: the paper derivations of §2 to §9, and C1 as sized in plan §8. No other computation.
- Not done:
  - Q4a and Q4b. They are stopped (§8.1). The coordinator will put the reading choice to the owner, with the writer's recommendation: ME on E[φ(t+1) ∣ history up to t], restoring the outer conditional expectation. The plan text is unchanged.
  - Q2R and XY-OR are not added (owner).
- Independent review: the plan §13 result review, ACCEPT WITH NITS (§12). It hand-checked the rendered verdicts and replayed C1 byte for byte; the [P-here] label marks the writer's derivations.
- Named gaps:
  - the class-level window clause of Q2-R at fixed q;
  - P7 under C³ data and in the sup norm;
  - Q5a's degenerate A1 ⊕ E and T1 branches, and K < 6;
  - Q5b for odd q.
- Off-`main` references: PR #1698 at `f072db0f` (the plan, provenance of authority); PR #1636's report (read at P0; provenance only); #1049 comment 7311650340 (authority). No conclusion rests on off-`main` content.

## 12. Result-review disposition

| Finding | Disposition | Where |
|-|-|-|
| E1 (moderate): C1's two ℓ values run the same lattice wavelength at different amplitude factors | stated: C1's ℓ-dependence is normalization only and gives no instance support for wavelength scaling; recorded as a plan sizing inconsistency; no verdict changes | §10.1 |
| E2 (moderate): the outer-expectation fix to Q4 is insufficient for K ≥ 2 | recommended reading recorded for the owner: every term conditioned on the same history, E[X(t+1) − L X(t) + X(t−1) ∣ z≤t]/m; Q4 not executed | §8.1 |
| E3 (minor): the LIN and negative controls pass through the wrap | stated: they do not test η's discrimination; SC-1 is the discriminating control; no verdict rests on them | §10.3 |
| E4 (minor): Lemma 11 uses the unsigned permutation action | recorded as a deviation from the plan's wording, with its scope; the Q5a verdict is unchanged | §9.1 |
| E5 (nit): Q1 should carry H-WIN | added in §1 and §3 | §1, §3 |
| E6 (nit): the standing line misstated the review position | corrected in the standing line and in §11 | header, §11 |
| E7 (nit): the diagonal-sector wording was too broad | narrowed to O_h-symmetric rules whose value on (y₊³, y₋³) is y₊ + y₋; S1 noted as not exact there | §10.3 |

No verdict changed. `c1_regime.py` and `c1_output.txt` are unchanged.

