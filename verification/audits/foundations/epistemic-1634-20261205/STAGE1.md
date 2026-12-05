# OI-EPISTEMIC-1 (#1634): Stage 1 result, D1–D2 rows and Q2

**Standing.** This is the Stage 1 result of the plan `verification/audits/foundations/epistemic-1634-20261205/PLAN.md@acba4596830ecdcfa11096856cf324dac4359af7` (§7, lines 133). It runs under the owner decision of 2026-12-05 (`amaybaum`, #914 comment 7439048549): "Authorize paper-only Stage 1 of #1634 after independent plan acceptance, with Claude as writer and #1769 as the guiding PR." The same decision assigns scope: "#1634: epistemic interpretation and synthesis. #1037: technical law-level, cardinality and intervention questions. #1723: remains deferred." It also directs: "Reuse existing results and avoid duplicated work. No new physical premises, computations or manuscript changes. Use minimum-sufficient verification." The result is paper-only. It was written by a model. One independent non-author review is recorded in §6; this revision applies its findings. It adopts no premise, runs no computation and proposes no manuscript edit. Stages 2 and 3 are not run.

**Goal link (§A.47).** #1634. This stage decides which D1–D2 cells of the knowability ladder, and which part of Q2, are already answered on `main`, and so whether #1634 narrows to Q3, closes, or yields a new result.

**Pin.** Every source is read at `main` `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (the plan's pin). Citations give path@sha:line.

**Hypotheses used.** Only the plan's §3 table: K-PASS, K-FIN, K-BND, K-SUPP, K-KNOW, K-REAL. Statuses are those the plan records. The D1/D2 cells are split into a known-`P` column (K-KNOW) and an unknown-`P` column.

***

## 1. Controls

A failed control voids the verdicts that depend on it. All controls below pass.

| Control | Check performed | Result |
|---|---|---|
| **Preserved: Prop 24.5(i), (ii)** | Statements and proofs re-read: `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:348-357`. Cells 1–5 cite them unchanged. | Pass |
| **Preserved: #1634 report** | Both instance directions and both uniform directions re-read: `verification/audits/foundations/epistemic-1634-20261128/REPORT.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:25-31`. Cells cite them unchanged. Evidence level: preserved, not established (`.../PRESERVATION.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:22`). | Pass |
| **Preserved: Prop 24.4 under K-BND** | `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:331-342`, with its known bound `B` on both quotient-state counts and full-support quotient prior. | Pass |
| **Preserved: Theorem 24(i)/(iii)** | Channel invariance and its proof: `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:253,257-262,266`. | Pass |
| **Preserved: Main:526** | `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:526`; kernel `card_hidden_ge_two_pow_Istar`, `verification/lean-mathlib/OIBridge/C3Necessity.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:117`. The Lean realization carries an arbitrary joint law, finite `H`, and a finite-horizon future. | Pass |
| **Preserved: `S ⇔ D ⇔ Q_fb`** | `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:564-566`; kernel `finite_horizon_equivalence`, `verification/lean-mathlib/OIBridge/Equivalence.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:462`. No cell uses it beyond its statement. | Pass |
| **Positive: swap model** | `φ(v,h)=(h,v)` (`papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:78`). The state at time 1 is `(X_1,X_0)`, so the two-reading fibre is a singleton and the Prop 24.5(i) criterion identifies it (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:359`). Kernel witness `swap_two_records_injective`, `verification/lean-mathlib/OIBridge/RecordFibreIdentification.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:95`. | Pass |
| **Positive: shifted-bit store** | `m+1` readings identify all `2^m` hidden states (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:359`). This is consistent with Prop 24.5(ii): `L=N−1` is an upper bound, and `m+1 ≤ 2^{m+1}−1`. | Pass |
| **Positive: decoupled spectator** | Gives non-singleton passive classes (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:361`). By 24.5(ii) every record is then ambiguous about the initial state. Targets constant on the classes stay identified. | Pass |
| **Negative: decoupled extension, cardinality** | Known-`P` column: K-KNOW fixes `Ω`, so the control applies only to the unknown-`P` column. There, compare `Ω` with `Ω×A` (`|A|≥2`), dynamics `P×id_A`, readout `r∘pr_Ω`, law `μ⊗u_A`. Every record of `(s,a)` equals the record of `s`, so cardinality is not identified at D1. The readout is `r∘pr_Ω` and the law is a product, so each word event of the extension is the corresponding event of `Ω` times `A`, with mass `u_A(A)=1` times the original. The word laws are equal at every length, and cardinality is not identified at D2. No cell asserts that it is. (D3 is #1037's.) | Pass |
| **Negative: delayed revival** | `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:453`. The family has `T^{(1)}=I` and is P-indivisible; the constant process `X_t=X_0` has `T^{(1)}=I` and is P-divisible. So `T^{(1)}` does not identify P-indivisibility, and no cell claims it does. | Pass |
| **Negative: latch** | `REPORT.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:50-52`. With the record fixed, a certified setting identifies `h` and an unresolved setting does not at `o=1`. Every cell below states its admitted class explicitly, which keeps this premise dependence visible. | Pass |
| **Negative: de Bruijn (D2/D3 boundary)** | `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:344`. Full-support uniform laws on binary de Bruijn cycles of orders `k` and `k+1` have quotients of sizes `2^k` and `2^{k+1}`. Their laws agree through length `k` and differ later. With `B ≥ 2^{k+1}`, Prop 24.4 separates them at length `B`. Without K-BND no fixed length suffices. Cells 8, 9 and 13 therefore carry K-BND. | Pass |
| **Quantifier** | No cell states `∃F∀K`. The de Bruijn family is a `∀K∃F_K` statement, and cell 6b's underdetermination question is handed to #1037 U1 without a quantifier claim. | Pass |
| **Directional (§A.34)** | Each "iff" below names a witness for each direction. A uniqueness clause is not used as a converse: Prop 24.4's "unique conjugacy" gives uniqueness, and cell 8 supplies the converse by its own argument. | Pass |

***

## 2. Per-cell table

Abbreviations: **S** = `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`; **R** = `verification/audits/foundations/epistemic-1634-20261128/REPORT.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`; **RF** = `verification/lean-mathlib/OIBridge/RecordFibreIdentification.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`. Data level D1 is one retained positive-probability word; D2 is the exact passive word law through length `L`. Layers: K = kernel-checked; P = paper proof; X = bounded exact computation; Rv = paper proof with independent model review, preserved, not established.

| # | Cell (level / column / target) | Admitted class | Independent relation | → support (layer) | ← support (layer) | Inherited status | Verdict |
|---|---|---|---|---|---|---|---|
| 1 | D1 / known `P` / any `q(S_0)` | Supported `s∈A` under K-PASS, K-KNOW | Fibre `F_w` | S:350, proof S:354-355 (P); RF:35 set-theoretic core (K, census "kernel-only"); bounded controls in `verification/audits/manuscript/hidden-state-identifiability-20261028/` (X) | Same | none | OVERLAP |
| 2 | D1 / known `P` / initial, current, current hidden state | as 1, plus `r=π_V` for the hidden clause | Singleton fibre | S:350, S:355 (P); RF:46, RF:63, RF:78 (K) | Same | none | OVERLAP |
| 3 | D1 / known `P` / uniform recovery over all records | as 1 | `q` factors through `π|_A` | R:29 (Rv) | R:31 (Rv) | Rv evidence level | OVERLAP |
| 4 | D1 / known `P` / "every record ambiguous"; saturation length `L=max(1,N−1)` | as 1 | Restricted full future-trace classes | S:351, S:357 "classes of size at least two make every such fibre non-singleton" (P) | S:357 "conversely a singleton full class yields a singleton length-`L` fibre" (P) | Lean excludes the `N−1` bound (RF header) | OVERLAP |
| 5 | D1 / known `P` / complete-case target with `R` record values | as 1 | Count bound (one direction, no iff) | S:361; R:33 (P; Rv) | not claimed | none | OVERLAP |
| 6a | D1 / unknown `P` / generic exact recovery | Cases `(model, state)`, the model varying (R:11,13) | Fibre in the joint case set | R:25-27 (Rv) | R:25-27 (Rv) | Rv; target must have one meaning across models (R:11) | OVERLAP |
| 6b | D1 / unknown `P`, no size bound / which hidden or future targets fail for every finite word | K-FIN without K-BND | — | — | — | — | STOP-SCOPE |
| 7 | D2 / known `P` / any target | Under K-KNOW the model class is a singleton | Trivial | Every model-level target is constant on a one-element class. The law records the ensemble, not the realized run, so it adds nothing for state-level targets beyond D1 (P, two lines) | Same | none | SYNTHESIS |
| 8 | D2 / unknown `P` / predictive quotient | `𝒜_B`: finite passive models (K-PASS, K-FIN), full-support quotient prior (K-SUPP), `|Q|≤B` known (K-BND) | Readout- and prior-preserving conjugacy of predictive quotients | Law through `B` ⇒ unique conjugacy: S:331, S:335 (P; X, 768 four-state cases, S:346) | Argument below (P) | K-SUPP excludes a single rooted preparation `δ_v⊗μ_H` (S:344) | SYNTHESIS |
| 9 | D2 / unknown `P` / targets that are functions of the quotient model | `𝒜_B` | Invariance under quotient conjugacy | From cell 8 → (P) | From cell 8 ←: every conjugate model lies in `𝒜_B` with the same law (P) | as 8 | SYNTHESIS |
| 10a | D2 / unknown `P` / microscopic cycle structure in invisible fibres | K-PASS, K-FIN | — (non-identification) | S:344 "Invisible fibres can also have different microscopic cycle structures" (P) | n/a | none | OVERLAP |
| 10b | D2 / unknown `P` / `|Ω|`, `|C_H|` | K-PASS, K-FIN | — | Control observation only (§1) | — | — | STOP-SCOPE |
| 11 | D2 / unknown `P` / D2 class versus `G_sub` orbit | `𝒜_B`, `r=π_V`, uniform hidden prior | `G_sub` orbit | Thm 24(i), (iii) ⊂ D2 class: argument below (P) | D2 class ⊂ orbit: Theorem 24 completeness, open (S:276) | Completeness open; `∼` is coherent-channel equality, a different data object (S:249) | STOP-SCOPE |
| 12 | D2 / unknown `P` / D2 class versus `∼_obs` | — | `∼_obs` (Def 9.3) | Not attempted | Converse open (`papers/Structure.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:633`) | Prop 9.5 is a proof sketch (`papers/Structure.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:631`); no formal map exists | STOP-SCOPE |
| 13 | D2 + one D1 word / unknown `P` / current predictive (quotient) state of the realized run | `𝒜_B`; the word is produced by the same model as the law (the joint case set of R:11) | Singleton fibre in `Q` | Argument below (P) | Same | as 8 | SYNTHESIS |

### Arguments for the SYNTHESIS cells

**Cell 8, ← (conjugate quotients ⇒ equal laws at every length).** A passive word event `{r(P^jS_0)=w_j, j<k}` is a union of future-trace classes, and the quotient readout, dynamics and prior are the induced ones. So the original model and its quotient have the same word law; the proof of Prop 24.4 uses this in quotient coordinates ("these reproduce passive cylinder probabilities", S:337). A bijection `h:Q→Q'` with `h P̄ = P̄' h`, `r̄' h = r̄` and `μ̄' = h_*μ̄` maps each cylinder of `Q` onto the corresponding cylinder of `Q'` with equal mass. Within `𝒜_B` the D2 class at `L=B` is therefore exactly the conjugacy class, and it coincides with equality at every length. This is a restatement. Prop 24.3's length bound `n+m−1` (S:306, S:314), here `2B−1`, already makes equality through length `2B−1` equivalent to equality at all lengths. Length `B` follows from Prop 24.4 together with the converse above. Productivity test (§4): fails. The verdict is SYNTHESIS, not GEM.

**Cell 9.** Cell 9 is cell 8 read for targets. A target defined on quotient models is identified at D2 exactly when it is invariant under the conjugacy, because the conjugacy class lies in `𝒜_B` and shares the law. Examples are `|Q|`, the cycle type of `P̄`, the readout sequence on each cycle, and `μ̄` up to the conjugacy. The test fails: this is the content of Prop 24.4.

**Cell 11, → only.** Under family (i), hidden relabelling applied identically in every fibre, the conjugated model is isomorphic to the original by the relabelling. That map preserves `π_V` and the uniform hidden prior, so it induces a conjugacy of quotients and, by cell 8 ←, equal laws. A fibre-dependent relabelling does the same for the passive word law, although it does not preserve the coherent channels (S:253). Family (iii) is taken as Theorem 24(iii) states it: any bijection `ψ` of `A` and any normalized `σ_A` or `α` (S:257, S:262), restricted here to finite `A`. The §1 control's direct argument then applies with `μ⊗α` in place of `μ⊗u_A` and `P×ψ` in place of `P×id_A`, since the visible coordinate does not depend on `a`. An infinite `A` leaves K-FIN and `𝒜_B`. The converse is Theorem 24 completeness (#983). It is also not clear that the passive word law and the coherent-channel relation `∼` are comparable, since `∼` is strictly finer than population data (S:249) and the passive law is coarser still. The first missing step is a stated comparison between `∼` and passive word-law equality, followed by completeness. Both lie outside #1634 under Stage 0.

**Cell 13.** By Prop 24.4 the law fixes `(Q,P̄,r̄,μ̄)` up to a unique conjugacy, so quotient states carry a common meaning across the admitted models. Prop 24.5 then applies to the known quotient model, whose support is all of `Q` by K-SUPP. On `Q` the full future-trace classes are singletons, so by 24.5(ii) every word of length at least `max(1,B−1)` has a singleton fibre in `Q`. The current quotient state is identified (24.5(i), current-state clause). Microscopic states inside a non-singleton future-trace class are not identified (cell 10a; S:361). The composition is direct from the two propositions, which S:361 already places side by side. Productivity test: fails, so the verdict is SYNTHESIS.

**Stops recorded.**
- *6b:* the first missing step is a sourced admitted class of unknown finite models with a target that has the same meaning across carriers, together with the no-bound underdetermination argument. This is #1037 U1.
- *10b:* cardinality is #1037 U3 under Stage 0. The input this cell hands on to #1037 is the §1 control "Negative: decoupled extension, cardinality" (equal records and equal word laws for `Ω` and `Ω×A`). It is not adopted here.
- *12:* the first missing step is an explicit formal map from a classical passive model with a multi-time law to a triple `(H_V, A_V, Φ)`. Def 9.3 (`papers/Structure.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:618-619`) intertwines one channel's Heisenberg dual and does not fix a multi-time reading.

***

## 3. Q2 (interpretation only; technical content assigned to #1037)

**Lower bound: identified.** Fix an exact passive law on a finite horizon. Let `I*_K` be the largest conditional past–future information over that horizon, a function of the law alone. Every K-REAL realization with finite `C_H` has `|C_H| ≥ 2^{I*_K}`. The bound follows from `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:526` (and `:78`, "for any realization") by data processing (`:520-524`). The kernel proves it for every finite horizon `L` and an arbitrary joint law (`C3Necessity.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:80,117`). The predicate is therefore true on the whole admitted class, which is the plan's definition of "knowable". This reading relabels a stated necessity result. Verdict: OVERLAP, at layers P and K. Scope: K-REAL, finite `C_H`, `r=π_V`. The bound is not claimed to be tight.

**No upper bound: open, assigned to #1037.** The claim that no predicate `|C_H| ≤ N` is identified from an exact finite-horizon passive law is not asserted here. As an open #1037 question it carries these conditions:
- **K-REAL.** The realization class is deterministic-bijection realizations read through the hidden-prior channel. This includes the measurable hidden carriers of `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:338`.
- **Decoupled extensions.** Existing support is Theorem 24(iii) and Corollary (iii) (S:257-262, S:268). They are stated for the fixed-interface channel family and rooted population laws, not for the multi-time passive word law, and they exclude unnormalizable factors (S:262).
- **Coupled extensions.** Transfer holds only within a window of `n` steps, under H-BD (approximate: `papers/GR.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:122,132`) or under (D1)–(D5) of GR Appendix B (exact, for a deep sector of any cardinality: `papers/GR.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:132-134`).

GR:138 (`papers/GR.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:138`) states the gauge status of deep-sector cardinality for `T_ij(t)` on `[0,nΔt]`, which is one-time rooted data. It should not be read as covering the multi-time word law. This is a scope observation and does not contradict any manuscript text. The cheapest input for #1037 is the §1 decoupled-product observation at the word-law level.

***

## 4. Verdict summary

| Verdict | Count | Cells |
|---|---|---|
| OVERLAP | 8 | 1, 2, 3, 4, 5, 6a, 10a, Q2 lower bound |
| SYNTHESIS | 4 | 7, 8, 9, 13 (all fail the productivity test) |
| GEM | 0 | — |
| STOP-SCOPE | 5 | 6b, 10b (#1037 U1/U3), 11 (#983), 12 (no formal map), Q2 upper bound (#1037, by assignment) |
| REFUTED | 0 | — |

The controls pass, and no finding contradicts a manuscript statement.

***

## 5. Implication under the plan

The plan's narrowing condition (§7, Stage 1) requires every D1–D2 cell and Q2 to come out OVERLAP. That condition is not met. No cell yields a GEM, but four cells are SYNTHESIS and five are STOP-SCOPE. The four SYNTHESIS cells (7, 8, 9, 13) are the assembled ladder, which plan §1.4 names as the one part of #1634 not already covered. Every STOP-SCOPE item belongs, under the Stage 0 assignment, to #1037 (U1, U3, Q2 upper bound) or to #983 (Theorem 24 completeness), or needs a formal map that the plan does not authorize.

What remains of #1634 under the plan is therefore:
- **Stage 3 attribution for cells 7, 8, 9 and 13.** Plan §7 applies Stage 3 to SYNTHESIS cells, and the attributions form part of the plan's deliverable.
- **Q3 (Stage 2).** This is a scoped reconciliation of GR:364's Wolpert/Breuer assertion with the completed #1723 comparison, and of Breuer's restriction against instance versus uniform identification. It needs a separate owner authorization, together with confirmation of Q3's placement in #1634 rather than #1723 (plan §7, Stage 0 note).

Closing #1634 without Stage 3 is the owner's choice, not a consequence of the plan. Whatever the owner decides, the hand-offs are:
- 6b and the cardinality items (10b and the Q2 upper bound, with their conditions) to #1037;
- the converse direction of cell 11 to #983.

***

## 6. Review

One independent non-author review of `7aede5bdf66899c5ad2edb4469d7360cce04d986` returned CONFIRMED WITH CORRECTIONS. It confirmed all 17 classifications and the verdict counts. This revision applies its findings 1–5:
1. the implication under the plan (§5);
2. the length citations in cell 8;
3. the direct argument in the decoupled-extension control;
4. the statement of family (iii) in cell 11;
5. the named input of cell 10b.
