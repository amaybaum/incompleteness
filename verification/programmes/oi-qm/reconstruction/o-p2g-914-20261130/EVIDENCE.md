# O-P2G under #914: evidence review before the plan

Read-only review at `main` `f076f4c2` and #914 as read on 2026-11-30 (body and all comments through c.7271276925). Off-`main` items below are provenance, not support on `main` (§A.42 items 2 and 8).

## 1. The verified claim, verbatim

Source: #914 c.6563955678 (account `amaybaum`, 2026-11-01T21:12:26Z), "F2 paper lanes record, 1 of 6: P2-G note (verbatim; sha256 prefix `0b4432b57245f3b8`)", §1:

> **Setting.** `S = X × Y` finite; `φ : S → S` a bijection of copy form `φ(x,y) = (y, F(x,y))` (this forces `X = Y` as sets). Prior `μ` on `S`, initial state `s₀ ~ μ`, `(x_t, y_t) := φ^t(s₀)`. H-cur readout at tick `t`: `R_t = ρ_t(y_t)` with `ρ_t : Y → O_t` fixed for each `t` (the case `ρ_t(y) = y|_{V_t}`, `V_t` a function of `t` only, included), single time, no retention. `f : S → Z` is **exactly recovered at `t`** iff some `g` has `f(s) = g(R_t(s))` for `μ`-a.e. `s`; **nontrivial** = non-constant on `supp μ`.
>
> **Claim E (exact; one direction, §A.34).** If `supp μ = S`, no nontrivial `f` is exactly recovered at two consecutive ticks `t, t+1` (any `t ∈ ℤ`). Contrapositive read: exact two-tick H-cur recovery ⇒ `supp μ_t ≠ S` (readiness). The converse is not claimed and is tested only as a refusal (control iv-b).

Its §5 verdict: "**Exact (Claim E): VERIFIED.** Scope: finite `S`; any copy-form bijection `φ(x,y) = (y, F(x,y))`; any full-support prior; H-cur with any readout that is a fixed function of the current slice at each tick (any `V_t` depending on `t` only, coarsenings included); any consecutive pair of ticks. One direction only: exact two-tick recovery ⇒ `supp μ_t ≠ S`."

Independent review: #914 c.6563965955 (2026-11-01T21:13:20Z, sha256 prefix `1804d50cec0d1a6b`): "**Exact (Claim E): CONFIRMED-WITH-CORRECTIONS.** **Approximate (Claim A refuted): CONFIRMED-WITH-CORRECTIONS.** **Uniform-prior bounds (A′): CONFIRMED-WITH-CORRECTIONS.** No correction changes a verdict"; final check "**Verdict: ACCEPT once (a)–(c) are applied.**" Summary record: #914 c.6563940598.

## 2. What is established, and at which layer

| Item | Content | Layer | Where |
|---|---|---|---|
| Claim E | finite `S`, copy-form bijection, full support, current-slice single-time readouts, consecutive ticks; one direction | paper proof with one independent model review | Issue comments only (off `main`) |
| Sharper form | nontrivial recovery ⇒ every `x`-set at fixed `y` proper; necessary, not sufficient | paper proof found after preregistration, independently reviewed | same |
| Exact criterion | recovery ⟺ `f` constant on components of "same `R_t` or same `R_{t+1}`" (both directions, definitional) | paper | same |
| A′ | uniform prior: `R_t ⫫ R_{t+1}`; `τ₀ ≤ δ_t + δ_{t+1} + min(δ_t, δ_{t+1})`; `H(f) ≤ H(f\|R_t) + H(f\|R_{t+1})` | paper proof found after preregistration, independently reviewed | same |
| Instances | K1 (any additive `A`), rule h, SM ring rule are copy-form bijections on finite carriers | paper | same; SM ring rule text at `papers/SM.md:112` on `main` |

No kernel (Lean) or exact-algebra layer: a search of `verification/lean-mathlib/OIBridge/` and `verification/lean/` found no copy-form recovery theorem. Hand checks in the note and the review are labelled illustrations. On `main`, P2-G appears only as cited scope (`o-ret-routes-20261103/SOURCES.md:30–32`, `DESIGN-PULSE.md:147` Observation K, `phaseB-negative/THEOREM-N.md:151,547`, `classical-retention-20261107/LEAD.md:82`, `o-acc-native-record-20261117/O-ACC.md:49,73,198,215`, `round-k1-rdy-1`), each recording it as provenance, not as a proof on `main`. The p2-min-20261127 directory concerns P2-MIN (Lemma U, time-slab bound) and does not contain or extend P2-G.

## 3. What is refuted

Claim A (prior-uniform approximate analogue under full support) is refuted for every `δ > 0`, under misclassification, conditional entropy and TV (coupling reading), by the K1 `q = 2` one-site ε-family (c.6563955678 §4; confirmed c.6563965955 §4, HR4). Layer: paper, independently reviewed; off `main`.

## 4. What remains open

- The almost-everywhere version for infinite lattices (`ℤ^d`) and non-discrete alphabets (`ℝ/ℤ`) (c.6563955678 §5). The note's sufficient condition ("same null sets") and the review's weaker one (`law(y_{t+1}) ≪ F(·,y)_*μ_t(·|y)` "for one `y`" in the full-measure set; c.6563965955 §7) are unproved sketches. A condition at one `y` is not well-posed under a.e.-defined conditional laws; the plan uses a positive-measure form.
- Whether topological full support suffices on infinite carriers (not addressed in the record).
- A′ beyond the finite uniform prior; approximate recovery under any non-uniform prior.
- Adaptive readouts, H-2s, retention, non-copy-form and non-bijective rules: outside scope by the record's own list.

## 5. Conflicts with the planning row (#914 c.7270669930)

1. **Wording item.** The row says the wording item is "undecided". #914 c.6566997020 (2026-11-02, account `amaybaum`, "Coordinating-session disposition") reads: "**P2-G matrix corrigendum:** replace “two-tick” with **“two consecutive ticks, finite S”** … apply this correction in the next controlled matrix revision." The wording is decided there and unapplied; the row should say so. The owner confirms which reading holds.
2. **Open scope.** The row names infinite lattices; the record also names non-discrete alphabets (`ℝ/ℤ`). The plan covers both.
3. **P2's reach.** The review (C3) states P2's scope "includes `ℤ^d` with Haar for steps 2–4 (P2:35, 107–108)", while the K1-PERS-1 summary (#914 c.6562546850) and matrix row P-16 (c.6563412926) state finite `ℤ/q`. P2's text is off `main`. The plan does not use P2 on `ℤ^d`.
4. **Authorization.** The owner's 2026-11-30 authorization for O-P2G is not in #914 as read; the latest planning entry reads "not authorized". It needs recording with author and time before the argument (§A.45 rule 3).

## 6. Novelty search (§A.19)

**Scope.** `main` at `f076f4c2`: `papers/`, `book/`, all of `verification/` (Markdown, JSON, Python, Lean, including `verification/lean-mathlib/OIBridge/` and `verification/lean/`), via `git grep`. GitHub: #914 body and all 111 comments; bodies and comments of #1169, #1074, #1032, #1009, #1031, #866; repository Issue and pull-request search. Research branches `recon-inf-p2a-20261121`, `oiqm-unbounded-p2-20261121`, `native-univ-p2-20261121` spot-checked.

**Patterns.** `P2-G|P2G`; `copy[- ]?form|copyForm`; `almost[- ]everywhere`; `two consecutive ticks`; `K_t \+ K_\{t\+1\}|S_Σ`; in OIBridge `∀ᵐ|ae_|MeasureTheory|haar`, `recover`, `consecutive`; `infinite configuration space|replace counting|Stage 3`; `absolutely continuous|≪`; `product (Haar|Bernoulli|uniform)`. Issue/PR search: `"P2-G"`, `P2G`, `"almost-everywhere" "copy-form"`, `"copy-form" "Haar"`.

**Found.** P2-G record and its citations (§2); THEOREM-N's finite binary copy-form lemmas (`ℤ/N`); R1-INF Lemma 1 (`verification/audits/foundations/r1-inf-20261119/RESULT.md:83`: product uniform law invariant under injective CA on infinite carriers; a writer's research record awaiting delta review); A1-programme a.e. recurrence material (unrelated statement); #1169 c.7068447675 ("P2-B — Stage 3: Replace counting", a planning item on normalized measures on infinite configuration spaces); #1009 comments on torus Haar (unrelated statement).

**Not found.** Any statement or proof of P2-G's exact claim for standard Borel or infinite-lattice carriers; any measure-class replacement of full support (H-ac, H-eq); any statement that topological full support fails to suffice; A′ on infinite lattices. These are "new" only in the sense of not found in the searched record.
