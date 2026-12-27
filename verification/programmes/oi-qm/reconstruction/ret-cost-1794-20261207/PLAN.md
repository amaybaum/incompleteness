# Unit plan RET-COST (L1, #1794, #1147): what does an embedded record cost to keep?

Planning only; nothing is executed, adopted or authorized. Pin: `main` at `2f8544bbd`.

## 1. Goal link (§A.47)

Serves #914 through #1794, question Q2 (limits from embedding). The unit decides what retention costs when the holder evolves under the same update as its surroundings, not whether a record exists.

## 2. Question

A holder R must keep a decodable record of a target T's initial state at every time of a window W (decoder may depend on the time): the record must be readable whenever access falls in W. Owner direction 4 (#914 c.7465056591) requires retention only until access; for a single access time the cost can be zero (`ring_half_turn`: c*({qL/2}) = 0), so c*(W) prices the reader's latitude over the access time, not recorded measurement as such. Record notion: MEAS-REC's M2(w), with W = [s, s+w] and f the identity on T. Everything outside T, the holder's own initial state included, is the medium Z with law ρ; the target is uniform and independent of ρ. What is the least departure c*(W) = min D(ρ), D(ρ) = log|Z| − H(ρ), and how does it grow with |W|? D is the relative entropy of ρ to the canonical uniform measure of ledger item (iv) and Main Lemma 3; ρ is a preparation prior (Main §1.2 Remark), not (iv)'s invariant law. c*(W) = ∞ when no law works; on finite carriers this holds once W reaches a multiple of the period (`no_eternal_record`). On an infinite carrier, Z is the medium in ⋃_{t∈W} ball(R, t). Only zero-error retention is treated. Arranged configurations are admissible: "A native measurement or preparation may use a specifically arranged initial configuration and apparatus, including a prepared recording mechanism" (#914 c.7463632907, amaybaum, 2026-12-06T19:42:33Z); the question is how much arrangement retention needs.

General Lean statement: for any maps g_t : T × Z → R (bijectivity unused), R records T₀ at every t ∈ W under u_T ⊗ ρ iff supp ρ is W-compatible (g_t(a, z) ≠ g_t(b, z′) whenever a ≠ b, z, z′ ∈ supp ρ, t ∈ W); hence c*(W) = log|Z| − log α_W with α_W the largest W-compatible set, attained by the uniform law on it.

## 3. Starting point (on `main`)

SM §4.1.2–4.1.3 Lean records (`cone_budget`, `relEnt_marg_le`, `retained_copies_cost`, `leap_cheb`, `ring_window_fwd`, `ring_window_bwd`); `entropy_le_log_card` (`OIBridge.FiniteEntropy`); Substratum Prop. 24.5 (passive readings, no physical storage).

Planning and review probes (exploratory, not verdicts; rerun under controls in §10): selected ring rule, one-site holder, antipodal target, exact ranks over ℤ/q. The target block is invertible exactly on [L/2+1, qL−L/2−1] (q ≤ 7, L ≤ 16); the cost rises about one coordinate per step, saturates at L (of 2L − 2) and drops near the half-turn time; on a long ring standing in for the line it is |W|+1 coordinates before any wrap.

## 4. Literature (§A.19; brief search, not exhaustive)

Breuer (1995), Wolpert (2001, 2008), Szangolies (2018) and Fankhauser, Gonda and De les Coves (arXiv 2406.17581, 2024; *Synthese*, 2025: a Spekkens-type horizon from deterministic laws) bound what an embedded agent can know, not what keeping a record costs. Landauer and Bennett treat a static register as free; α_W is a zero-error confusability quantity (Shannon 1956). Noiseless subsystems (Knill–Laflamme–Viola 2000) and information-preserving structures (Blume-Kohout, Ng, Poulin & Viola, PRL 100, 030501, 2008) characterize preserved information as invariant subsystems, the quantum analogue of H-CAGE; RC3 is compared with them before any novelty claim.

## 5. Hypotheses (tested, not adopted, not premises)

**H-RC (running cost).** Physical property: under one local reversible update a kept record is continually mixed with incoming signals, so keeping it readable needs a fixed environment growing with the duration. Form: on an infinite carrier, c*(W) ≥ (|W| − k) log q, k fixed by holder and target sizes. Support: mathematical unknown; physical plausible (finite-speed mixing); empirical none.

**H-CAGE (necessity).** Physical property: retention is cheap only inside a bounded closed substructure. Form: on an infinite carrier, sup over feasible W of c*(W) < ∞ with feasible windows of unbounded length, for some holder, iff a finite region with a fixed boundary class is mapped into itself ('fixed boundary class' defined before execution). Support: mathematical open; physical motivated; empirical none.

## 6. Posit ledger

No entry changes. Selected-rule results are conditional on items (viii), (x), (xiii).

## 7. Targets (Lean first; paper and computation for discovery only)

- **RC1** (control-grade lemma, from `relEnt_ge_of_support`, `relEnt_condUnif`, `holdsRecord_iff_fibre`). The §2 characterization with tightness; monotone in W; c*(W) ≤ log|Z ∩ ⋃_{t∈W} ball(R,t)| when feasible. No-slack corollary: if |R| = |T| and each g_t(·, z) is bijective, compatible sets are the subsets of the classes of z ↦ (g_t(·, z))_{t∈W}, and α_W is the largest class.
- **RC2 (additive, over a field).** No-slack, with every A_t (t ∈ W) invertible (else c* = ∞): c*(W) = rank(B_W) log q, B_W the stacked medium-to-holder blocks. With slack: prove or refute that an affine set attains α_W.
- **RC3 (general growth).** Counterexamples first (coupled-pair swaps, finite-field breathers, q = 2); then H-CAGE or its sharpest correct form: a necessary-and-sufficient condition or a sharp bound under a named hypothesis.
- **RC4 (selected rule, via `leap_cheb`).** On the ring (L even, q odd, antipodal one-site target, W ⊆ [L/2+1, qL−L/2−1], T* = qL/2): prove or refute c*(W)/log q = min(L, |W|−1) if T* ∈ W, else min(L, |W|+1, max_{t∈W}|t−T*|) (reviewer probe: 0 mismatches in 9,840 windows, q ≤ 7, L ≤ 12; exploratory); c*(W) = ∞ outside that run. On the line: c*(W) = (|W|+1) log q from the first invertible time (probe: d ≤ 3, q = 3, 5).
- **RC5 (slack).** Do extra holder sites reduce the running cost boundedly, or remove it?

## 8. Controls

Green before any verdict: K-ID (uncoupled site: cost 0 for every W); K-SHIFT (pure shift: target block loses rank after |R| steps); K-BRUTE (L = 4, q = 3: α_W, computed by grouping all medium configurations under the integer update with no matrix algebra, equals q^{dim ker B_W}; plus one slack instance solved by exact maximum-independent-set search); K-HT (c*({qL/2}) = 0 and c*([qL/2, qL/2+n−1]) = (n−1) log q for n ≤ L, from `ring_half_turn`); K-SM (reproduces `ring_window_fwd`'s window); K-PER (M^{qL} = 1); K-CONE (c*(W) never exceeds log of the medium size in ⋃_{t∈W} ball(R,t)); K-REPLAY (byte-identical reruns). GEN: an embedded cage shows bounded cost.

## 9. Decision rule (preregistered)

Verdicts are generated over green controls.

- RC1, RC2: `proved`, `refuted` or `OPEN` (strongest proved weakening stated).
- RC4, ring formula: `proved`, `refuted` or `OPEN`.
- RC4, line: `RUN` (kernel proof of growth ≥ one coordinate per step, every no-slack |R| = |T| ≤ 2); `BOUNDED` (exact witness of bounded cost over unbounded windows); `OPEN`.
- RC3: `NS` if both directions of H-CAGE, or of a corrected equivalence, are kernel-witnessed (§A.34); `ONE-WAY` (the proved direction stated alone); `COUNTER` (kernel counterexample); `OPEN`.
- RC5: `ABSORBS`, `BOUNDED-RELIEF` or `OPEN`, same standard.

Templates: "Under [rule] on [carrier], keeping a [|T|]-site record in [|R|] sites over W costs [expression] ([layer])." / "Bounded-cost retention exists for [witness]."

## 10. First cheap check

Rerun the probes under K-ID, K-HT, K-PER and K-BRUTE; compile RC1's only-if direction in Lean.

## 11. Method

Lean RC1–RC2, RC4; exact ranks for patterns; RC3 counterexample search; RC5; one independent non-author review.

## 12. Stops

A failed control; a provenance anomaly (§A.26); RC1 refuted; a premise change needed; the §15 limit.

## 13. Scope

Finite fields; uniform independent target; rings and the line; departure as the resource. Boundaries: MEAS-REC decides whether a record exists and its span σ for given arrangements (σ is c*'s inverse; T1's kernel, if landed, is reused, not reproved); HMT decides formation; #1032 O-RET's P2-G and THEOREM-N give the zero-departure negative, and RET-COST does not reopen O-RET's source-gated scope (owner to confirm no conflict with #1032's 'no further retention research is activated'). Excluded: correlated targets; record existence (MEAS-EXIST, MEAS-REC); COPY-1, DIST-1, REV-MIN/REV-OBS, FINCAP-MIN, Born and Bell questions.

## 14. Off-`main` dependencies (§A.42 item 8)

HMT (`d1ba2697`) and MEAS-EXIST (`a19d9842`): provenance only. Every reused theorem is on `main`. #914 c.7463632907 (amaybaum, 2026-12-06T19:42:33Z) is quoted for admissibility of arranged configurations; `no_eternal_record` and `ring_half_turn` are on `main` (`ObsFoundRecord.lean`).

## 15. Resources

One writer, research branch, a few CPU-hours; no dispatch, no merge.

## 16. Assumption most likely wrong

That the no-slack holder is representative: spare holder coordinates may absorb incoming signals (RC5), making retention cost memory size rather than departure.
