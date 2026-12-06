# Lane 3 unit plan: BLOCK-TYP, do typical microstates give R_q a fixed-q block trace-out wave law in trajectory?

Planning only (owner, #914 comment 7461487579); nothing executed, adopted or authorized. Pin: `main` at `2f8544bb`.

## 1. Goal link (§A.47)

Serves #1049 (Foundational), comment 7306540086 ("whether linearity of the observable dynamics can be derived from nonlinear substratum dynamics"); #1169 Gate B, Coh-1, Dyn-1. Owner criterion: "Derive nontrivial observer-level amplitude mixing without assuming quantum kinematics or microscopic linearity." R_q is the rounded-linear member of the (xiii) update form, flagged MS3 (EL-PLAN §4 ROUND row, "earns no credit (MS3 kept)"; BS-PLAN rule table, "credited only with the flag"), so a positive result for R_q does not meet the clause "without microscopic linearity". Its contribution to the criterion is the necessary-condition side: Step 1 records that per-step block defects cannot vanish at fixed q for any rule; the unit decides whether, for R_q under block trace-out, typical microstates nevertheless track a wave law in trajectory at fixed q, or an unbounded alphabet is necessary for that too. No outcome is expected.

## 2. Question

Objects: the (xiii) update form x(t+1) = F(x(t)) − x(t−1) over ℤ/q (`papers/Main.md` §4.5 item (xiii); kernel `ruleDynamics`, `OIBridge/SecondOrderDrive.lean`); R_q and its integer form RZ, G(s) = ⌊(s+1)/3⌋; R-BLOCK(b), φ_I = b^{−d}Σ_{i∈B_I}(X_i − X_c); the target set 𝒯; 𝒫_smooth with amplitude A and wavelength ℓ; δ_abs, η = δ_abs·ℓ²/A (sup norm), and τ(T) = sup_{t≤T} RMS_i|φ_i − φ_i^lin|/A, root mean square over sites (`verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md` §§2.2–2.6; EL-RESULT §§3–4).

**Target (T).** At d = 3, fixed q (q = 2^16 the named member), R_q under R-BLOCK(b), C⁴ profiles, families b, ℓ → ∞ with b²/ℓ → 0 inside the H-WIN window: under μ_w (§5), does τ(⌈ℓ√3⌉) tend to 0 in μ_w-probability? The per-step measure η^RMS (η with RMS over sites in place of the supremum) is bounded below along every such family by corollary (Q) of Step 1, so Lemma 3 gives no bound, and a positive answer needs cancellation over time of the block defects D(s) in its Duhamel sum. Decisive form: do the block defects, quantized in steps of b^{−3} and including the residuals r(S_i) = G(S_i) − S_i/3, cancel over the horizon?

## 3. Starting point (settled, not repeated)

- EL-RESULT: Theorem 1; Lemmas 2 (δ_abs ≥ 1/3), 3 (Duhamel, RMS), 4 (frozen states of RZ); Theorems 5, 6, 9; Q5b (§9.2, nonlinear conserving rules, even q, 3 ∤ q); Q4c open, residuals 1/3 at b = 2, and P7, η = O(b²/ℓ) in RMS for C⁴ data, gaps C³ and sup norm (§8.3).
- **Exact block laws, corollary of Theorem 1.** Integer block sums make an exact law's stencil m integer; |M̂| ≤ 2 and Parseval give Σ m_n² ≤ 4; nonzero O_h orbits in ℤ³ have size ≥ 6; so m = 2δ₀, no propagation. Scope: scalar block-sum readouts, translation- and O_h-invariant second-order laws, N1; not R-MULTI or higher-order laws.
- EL-Q4-RESULT (review ACCEPT): R-MEAN at fixed m negative; an initial H-DITHER law fails to persist after one update (§5.1) and the second-update residual is bounded below (§5.2). `papers/Computation.md` §4.7 (`carrier_lower_rate`): carrier growth of order √K. #1236 paused (comment 6873565446).

## 4. Preserved results (controls)

PC-1 to PC-3; KA-1; NC-1 to NC-3; EL Lemmas 2–4, Theorems 1, 5, 6, 9 (at b = 1); EL-Q4 bounds; P7; §4.7. A contradiction is a stop.

## 5. Hypotheses (none is a premise; no ledger item changes)

- **H-WIN, H-READ** (EL-PLAN §3), unchanged; H-READ's physical source has not passed (A1-08).
- **H-TYP_w**, for (T) only; a member of the H-DITHER family of initial laws on sub-resolution structure (EL-PLAN §3, H-DITHER row; EL-REVIEW F1). Physical property: a preparation fixes the coarse record and small disturbances away from the alphabet boundary, nothing finer. Form: μ_w is uniform on pairs of slices x ∈ (ℤ/q)^Λ whose block sums equal ⌊b^d φ_I + 1/2⌋ for the profile and whose site deviations satisfy |x_i − X_c − φ_I| ≤ w, with w ≥ 1 fixed, independent of q, inside H-WIN. "η^RMS → 0 in μ_w-probability" means μ_w(η^RMS > θ) → 0 for every θ > 0. Support: mathematical, well defined; physical, none known (F1: Main §4.5 item (iv) selects a stationary measure, not a law at each step); empirical, none.
- No alphabet family, H-ARCH or quantum kinematics.

## 6. Decision rule (preregistered, for (T) only)

- **(T) positive, for R_q:** a proof that τ(⌈ℓ√3⌉) → 0 in probability under μ_w pushed forward by R_q, by cancellation over time of the block defects in Lemma 3's Duhamel sum, with the P7 linear-part term o(A/ℓ²) in RMS, passing both controls below. Establishes, for R_q, a fixed-q real-amplitude wave law at trajectory level for typical microstates in RMS, conditional on H-WIN, H-READ, H-TYP_w, MS3 kept; not a per-step law (excluded by (Q)), the nonlinearity clause, sup norm or C³ data.
- **(T) negative, for R_q:** a proof that, with μ_w-probability bounded away from 0, the Duhamel sum has RMS at least cA at T = ⌈ℓ√3⌉ along every family, from a component of the block defects that does not cancel over time (a profile-correlated part, as for block sums that do not accelerate where the target does, or a fluctuating part whose Step 1 scaling is not o(A)). Then for R_q with block-sum readouts a growing alphabet is necessary for typical states at trajectory level too.
- **Undecided, for R_q:** named gap.

Controls. (a) Known-answer: the argument, applied to a surrogate with independent residuals of the same marginal, returns the accumulation Step 1's scaling gives for independent residuals. (b) Rule-side: applied to biased rounding G′(s) = ⌊s/3⌋ under the same μ_w, it must not give τ(⌈ℓ√3⌉) → 0 in μ_w-probability (η^RMS → 0 is excluded for every rule by (Q)); if it does, the measure carries the result, which is void. G′'s residual is nonpositive and vanishes only at S ≡ 0 (mod 3), so it detects a μ_w concentrated there; measure-driven cancellation of unbiased fluctuations is covered by control (a). A positive result names the property of G that the surrogate and G′ lack. A favourable branch gets the §A.31 adversarial pass (R_q must not beat P7's rate). Verdict text comes from the proofs, each line carrying its hypotheses.

Adopting an alphabet family touches SM:94 and ledger item (xiii), needing owner approval under §A.50 items 2 and 6 at plan, freeze and execution; this unit adopts none.

## 7. Method

Not Lean-first: (Q) and (W) are short corollaries, under the §A.47 item 5 bar; (T) is a probabilistic estimate with unknown mechanism. A closed cancellation lemma from Step 2 would become the Lean target, its shape fixed by amendment.

- **Step 0 (literature).** Block-averaged quantization error; correlation decay for rounded linear maps.
- **Step 1 (first decisive check, paper).** Scaling (§A.16). Write up, as corollaries, not verdicts: **(Q)** for every rule and microstate, D_I(t) ∈ b^{−3}ℤ − s_I, with n_I the integer block sums and s_I = Δ_B n_I(t)/(3b⁵) for L_B; if |Δ_B n_I(t)| < 3b²/2 at every block, then |D_I(t)| ≥ |s_I|; for prepared block sums of a 𝒫_smooth profile with b ≥ 3, b³A above a profile constant and b³A/ℓ² small, η^RMS ≥ c > 0 at t = 1, so per-step η^RMS → 0 under R-BLOCK needs b³A/ℓ² bounded away from 0, and with b²/ℓ → 0 needs A ≫ ℓ^{1/2}, hence q_n → ∞, for every rule. **(W) for R_q:** residue-patterned microstates y ≡ (2,0,0)[i₁ mod 3] have Σ_nn y ≡ 2 (mod 3), so r = +1/3 at every site for every b; on a torus the linear part of D sums to zero over blocks (fluxes telescope, L̂_B(0) = 2), so the block mean of D is exactly 1/3 and its RMS and supremum are at least 1/3. Then, for (T), split the Duhamel sum into the profile-correlated part of D (quantization and P7's term) and the fluctuating part (block averages of r(S_i) and boundary flux), and state the scaling of τ that each forces over T = ⌈ℓ√3⌉, before Step 2.
- **Step 2 (paper).** Precondition: EL-Q4-RESULT §5.1–5.2 non-persistence is addressed, the argument using the pushed-forward law, not μ_w at each step. Compute the correlations of r(S_i) and their propagation by Lemma 3; decide whether conservation or G's mod-3 structure beats central-limit cancellation. Run both controls.
- **Step 3 (optional).** One bounded computation of τ and η^RMS at q = 2^16, b ∈ {2, 4, 8}, for separate owner approval, by the unit's designated writer; illustrative only.
- **Stops.** A failed control; a contradiction with §4; a need for a new premise.

## 8. Scope

Only R_q (MS3), except corollary (Q), which holds for every rule under block-sum readouts and per-step defects. No claim on other readouts, R-MULTI, higher-order laws, odd q, sup norm, C³ data, or the physical source of block readouts or H-TYP_w. A positive (T) gives a real classical wave, as Theorem 6 does under H-ARCH; its gain is fixed-q robustness, not complex structure (#1217) or a Born law (#1059). Negatives exclude only the stated readout, rule and preparation class. Follow-on, not in this unit: the same question for the nonlinear conserving rules of Q5b (even q, 3 ∤ q) or class T.

## 9. Resources and roles

One designated writer, standing for Steps 0–3 (designation needed); one independent non-author result review. Paper work unless Step 2 yields a Lean target; ordinary CI; no new tooling.

## 10. Open risks; the hidden assumption most likely wrong

Likeliest wrong: that the block sum is the relevant trace-out; a nonlinear block readout escapes both arguments, moving the question to H-READ (A1-08). Second: for w ≥ 2 residue-patterned witnesses are in μ_w's support but rare; a positive (T) may hold because μ_w gives them vanishing weight, so H-TYP_w, physically unsupported, carries it, and worst-case states are untouched. Third: H-DITHER-type laws do not persist (EL-Q4 §5.1), so one-step cancellation may not reach the horizon.

Readiness: blocked: owner execution authorization and writer designation.
