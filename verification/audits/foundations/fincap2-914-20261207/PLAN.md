# Unit plan FINCAP-2: what finite capacity is necessary for, and whose capacity

Planning only. Base: `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`. Predecessor: FINCAP-MIN, branch `research/fincap-min-914-20261206` at `c3181af1cf145ac374a03f1ac131d28785b0b46d` (record `verification/audits/foundations/fincap-min-914-20261206/`, results #914 comment 7465009514). This plan changes nothing and proposes no posit-ledger change.

## 1. Goal link (§A.47)

Serves #914 under the owner directions at #914 comments 7465078572 and 7465392532 (Lean-driven discovery: necessary and sufficient conditions, removal of unnecessary hypotheses, sharp bounds, complete classifications, constructive existence and impossibility) and 7465056591, section 3 ("focus on what follows necessarily from embedded observation, rather than imposing restrictions on what an observer or measuring apparatus must look like"). For T1, T2, T3, T5 and T6b it decides which finiteness each result needs, and whether it is the observer's (posit (xv), FC1) or the hidden sector's and coupling's. It does not decide whether (xv) is kept.

## 2. Why this successor

FINCAP-MIN's menu collapsed (L0, L1) to FC1 or (xv) on the roots, left three results undecided, and its rooted countermodels all have infinite visible carriers. Exposed question: is the finiteness each result consumes the observer's or the substratum's? Exploratory paper checks (not results):

- **T1.** For stochastic `A`, `B` on any carrier with `AB = I`, `A`'s row supports are disjoint, so column sums 1 make `A` a permutation. For a bijection `φ` of `V × H`, `H` finite, the uniform-hidden `P_t(x,y) = |{h : π_V φ^t(x,h) = y}|/|H|` has column sums `|φ^{-t}({y} × H)|/|H| = 1`.
- **T3.** `M_t ≤ H(X_{t+1} | X_t) ≤ log₂|V|`, and `M_t ≤ log₂|H|`; the partial swap on a common `k`-element block gives `M_1 = log₂ k`, `k = min(|V|,|H|)` (exact scratch probe `fincap2probe/probe.py`: equality at five pairs).
- **T2.** The readback proof uses Pinsker and no visible finiteness; binary examples suggest, in floating point (same probe), that the constant is asymptotically sharp.
- **T6b.** On `Bool × ℤ`, `φ(x,h) = (x ⊕ [h = 0], h + 1)` with prior `δ_0` has `Γ_t = swap` for `t ≥ 1` and `Γ_0 = I`: aperiodic, with (xv) true.

If these hold, the finite-recurrence classification follows from finite total substratum, the stochastic-inverse step holds without (xv) for the uniform-hidden matrices of a bijection with finite H, but not under a general hidden prior (N1d), and memory is bounded by the smaller of two capacities. This unit tests that reading of the owner's embedded-observation direction.

## 3. §A.19 search and literature

Corpus: `EquivalenceChain.isPermMatrix_of_stochastic_inverse` (finite carrier); FINCAP-MIN's `t1_two_sided`, `t1_one_sided_fails`, `t6b_fails`, `t4_fails_fc3e`; `HiddenMemory.capacity_floor` (`Fintype`, `Equiv` step); `FiniteEntropy` (no Pinsker); `RootedClassification.rootedMap_periodic` (`Fintype H`). None gives a column-stochastic T1, an infinite-hidden rooted countermodel, an attained capacity bound or a readback lemma. Main's (xv) entry states that finite resolution "bounds each occurrence but does not by itself give the uniform bound used".

Literature: the finite stochastic-inverse lemma is classical; infinite doubly stochastic matrices: Birkhoff's problem 111 (Kendall, Isbell). Pinsker's constant is sharp as `δ → 0` (Fedotov, Harremoës and Topsøe 2003). Pinsker is absent from the pinned Mathlib.

## 4. Lean targets

Arbitrary types, finitely supported laws; record-local file, `lean` v4.33.0 against built OIBridge and Mathlib.

| Id | Statement | Hypotheses removed |
|---|---|---|
| G0 | Entropy and CMI of a finitely supported joint law on arbitrary types equal those of its restriction to the finite support subtype | `Fintype` on every alphabet |
| N1 (T1) | Stochastic `A`, `B` on any carrier, `AB = I`: `A` is a permutation ⇔ every column of `A` sums to 1 ⇔ `BA = I` (BA = I ⇒ permutation: `t1_two_sided`, reused; column sums ⇒ permutation and permutation ⇒ BA = I: new). N1b: for `φ` a bijection of `V × H`, `H` finite, `V` arbitrary, each uniform-hidden `P_t` is column-stochastic, so N1 applies. N1c: every one-sided pair on `V` is a permutation ⇔ `V` finite. N1d: on `ℕ × Bool` the bijection `(n,0) ↦ (n+1,0)`, `(0,1) ↦ (0,0)`, `(n+1,1) ↦ (n,1)` under prior `δ_0` has `P_1` the shift, a non-permutation with a stochastic right inverse. | (xv) replaced by column-stochasticity, supplied by bijectivity, finite `H` and the uniform hidden prior; N1d shows the prior cannot be dropped |
| N2 (T2) | Readback: arbitrary `Hist`, `V`, gap `δ` at weights `≥ p₀`: `I ≥ p₀δ²/ln 2`. Fallback N2q: `δ > 0 ⇒ I > 0` | `Fintype V`, `Fintype Hist` |
| N3 (T3) | Any deterministic `step : V × H → V × H`: `M_t ≤ log₂|V|` when `V` is finite and `M_t ≤ log₂|H|` when `H` is finite; each bound attained whenever the smaller of `|V|`, `|H|` is finite (partial swap); for `V`, `H` both infinite, `M_t` exceeds every bound | bijectivity; `Fintype V`, `Fintype Hist`; one of the two capacities |
| N4 (T5) | (a) one-step comb (`K = 1`) for a finite action alphabet on arbitrary `V` has a finite realization; (b) FC1 necessary: S4 with one action has none (reuses `t4_fails_fc3e`); (c) a family on `A = ℕ` with infinitely many distinct one-step laws has no finite realization | `Fintype V` at `K = 1` |
| N5 (T6b) | Rooted realization generalized to arbitrary nonempty `H` with finitely supported prior: every realization on `V × H` has a periodic rooted family ⇔ `V` finite and (`H` finite or `|V| ≤ 1`) (⇐: generalized `rootedMap_periodic` and the case `|V| ≤ 1`; ⇒: an embedded ℤ-counter for infinite `V`, the `Bool × ℤ` flip for finite `V` with `|V| ≥ 2` and infinite `H`) | separates (xv) from hidden finiteness |

Stretch, within the line bound: N2's sharpness; N4's full `K`-step comb.

## 5. Controls and countercontrols

- C0–C2 as in FINCAP-MIN: build exit 0; no `sorry`, `admit`, `native_decide`; axioms within `propext`, `Classical.choice`, `Quot.sound`.
- C3 specialization: N1 at `Fintype` yields `isPermMatrix_of_stochastic_inverse`'s conclusion; N3 at `Fintype` with `Equiv` yields `memory R ≤ logb 2 (card H)`, the composite of `capacity_floor`'s two inequalities; N5 at `Fintype H` agrees with `rootedMap_periodic`.
- C4: FINCAP-MIN's file, from its branch at `c3181af1`, builds with clean axioms (read-only reuse of the §3 identifiers and `geom_law`).
- Countercontrols: the shift satisfies `AB = I` and fails column-stochasticity and N1's right side; the partial swap's `M_1` must equal `log₂ k`; the `Bool × ℤ` flip fails periodicity while `Finite V` holds; N1d must give a non-permutation with a stochastic right inverse under finite H and a bijection, and the same φ under the uniform prior must give a column-stochastic P_1.

## 6. Decision rule (preregistered)

`comp/verdicts.py` generates verdicts from build exit status and `#print axioms` output, only over green C0–C4. Invariant→checkpoint (§A.41): clean build and axioms → C0–C2; agreement with existing kernel results → C3–C4; each verdict → its §4 theorem or countermodel; nothing else is asserted.

- **NS.** Each direction kernel-checked by the witness §4 names for it (§A.34): "X holds exactly when <condition>." For N1, N5.
- **Free.** Proved with no finiteness on the named alphabet: "X does not read (xv) in <setting>."
- **Sharp bound.** Bound proved and attained by a kernel witness: "X's bound <b> is attained." N2 reports "asymptotically sharp" only if a kernel family of witnesses reaches every ratio above 1; otherwise undecided.
- **Necessary.** Countermodel kernel-checked: "<hypothesis> is necessary for X within <class>."
- **Weakened.** Only a fallback (N2q, N4(a)) proved: "X's qualitative form does not read (xv); the quantitative form is undecided."
- **Undecided.** None of these.
- **Interpretation line**, generated from the verdicts by a fixed map, descriptive only: N1/N1b → hidden-side (uniform prior, finite `H`, bijection); N1c, N4 → observer-side ((xv) or FC1); N1d → prior-dependent; N2 → none; N3 → either capacity; N5 → total-substratum.
- **Productivity (§A.31).** Productive iff N1 with N1b, N3's attainment, or N5's separation is kernel-checked (none is in the corpus, §3); otherwise confirming.

## 7. Method, first check, stops

Lean-first: state each target with its weakest plausible hypotheses; failed proof attempts produce countermodels.

**First check (could change the plan):** N5's countermodel and N1's column-stochastic direction, about 80 lines, then G0, N3, the N1 remainder, N5, N2, N4. If N1's column sums ⇒ permutation fails for a reason the paper check missed, the T1 reading reverts to FINCAP-MIN's and the unit narrows to N2, N3, N5.

**Stops:** a failed control; a contradiction with a FINCAP-MIN kernel verdict or with Main (recorded as a refuted reading, not fitted); Pinsker over 250 lines (fall back to N2q); over 700 lines; any step outside authorization.

## 8. Scope, dependencies and authority

Exact laws only; nothing is claimed off the stated settings. Off-`main` references (§A.42 item 8): FINCAP-MIN at `c3181af1` is support off `main` for C4 and every verdict reusing its results, a gap closed only by landing with or after it; CAP-PHYS (`21d74d62`) and #1802 are provenance only. The scratch probe supports no verdict.

Record: `verification/audits/foundations/fincap2-914-20261207/` on a research branch from the base; files PLAN.md, RESULT.md, lean/, comp/verdicts.py.

Accountable Issue: #914. Authority: planning only; execution needs a recorded owner decision. No posit change is proposed. Whether (xv) should be restated as a hidden-side or total-substratum condition is a question for the owner under §A.50 item 6, which would face §A.29's Layer-0 test; this unit does not answer it.

## 9. Resources and risks

One writer; one independent non-author reviewer of statements and specializations; 450–700 Lean lines; ordinary CI only.

Main's consumers apply the lemma under a general hidden prior (Main lines 60, 141, 143 at the base); they are covered by N1 only at the uniform prior, and N1d records the boundary. G0 may need more glue against `FiniteEntropy`'s `Fintype` sample space than estimated.
