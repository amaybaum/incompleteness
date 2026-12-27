# Unit plan FINCAP-4: the action-labelled comb on an arbitrary visible carrier

Planning only. Base: FINCAP-3, branch `research/fincap3-914-20261207` at `42b3bf5329f0d7f634d9acf9b82cc5e5fc625e79`. Finite `H` appears only in realizations exhibited or as the class of a necessity result.

## 1. Goal link (§A.47)

Serves #914 under the owner objective "Minimum foundational assumptions" (#914 comment 7483395021, table "The next major research objectives") and the direction at #914 comment 7483830948 ("Keep Lean-driven discovery as the default and avoid expanding verification infrastructure"), and the owner direction at #914 comment 7484049883 (`amaybaum`, 2026-12-07), which ranks the general characterization above routine formalization. The unit decides at kernel level which observer-side finiteness Main's intervention dilation at horizon `K` needs in place of a finite visible carrier. It does not decide whether (xv) is kept.

## 2. The missing step

Main §3.4 (at `main` `3bc7a92607d793196d4be94d2a38f09d34bff0d4`) states the intervention dilation for a finite action alphabet and a finite-horizon action-labelled family: one bijection `φ`, bijections `I_a`, one fixed prior `μ_H`, alternating `I_{a_k}` then `φ`, reproducing every conditional for every action sequence, with history and action ledgers. Main gives a general constructive paper proof for a finite visible carrier, checked in exact arithmetic on two instances (`intervention_probes.py`, `n_V = |A| = K = 2`; the Leggett–Garg comb of `lg_comb_probes.py`). No kernel identifier proves it on any carrier. `MonoidalCompletion.lean`'s "intervention dilation" is the quantum instrument dilation `finiteInstrument_of_ancillaControl`. `combFold`, `classicalComb_blind_to_correlation`, `ControlledQuotient` and `CombRealization` concern given realizations, not existence. The unit separates three layers: (L-paper) Main's existing construction; (L-kernel) its first kernel formalization, D1 at `Fintype V`; (L-discovery) D1 on an arbitrary `V` and the necessity side (D2, D-iff, D4, D5, the countermodels), which locate the minimal finiteness conditions. L-discovery is the priority. `S_imp_D` allows an initial law correlating visible and hidden coordinates. FINCAP-3's `n4a` proves the case `K = 1` on any visible carrier under WF. The step from one slot to `K` slots, where the response coordinate is indexed by histories `(x_{≤k}, a_{≤k})` and injectivity rests on the ledgers, is not kernel-checked on any carrier, finite or not.

## 3. Conditions, fixed in advance

Visible carrier `V` of any cardinality, finite action alphabet `A`, horizon `K`, initial law `P_0`, conditionals `T_k(x_{≤k}, a_{≤k}) ∈ Law(V)`. For `a ∈ A^K` the comb law is `P_a(x_0, …, x_K) = P_0(x_0) Π_k T_k(x_{≤k}, a_{≤k})(x_{k+1})`.

- **FV** (finite visible carrier): `V` finite. This is the form of (xv) used here.
- **FS** (finite starting set): `supp P_0` finite.
- **FHs** (finite history support per start): for each `x_0 ∈ supp P_0` and each `a ∈ A^K`, the root-conditional comb law has finite support.
- **FHid** (finite hidden carrier): `H` finite. This is a property of the realization, never a hypothesis.
- **WF-comb** := every `P_a` has finite support. This is equivalent to FS ∧ FHs because `A^K` is finite. Under FS, per-start support and support across all starts coincide. FV ⟹ FS ∧ FHs. The formal definition is "every `P_a` has finite support". The window form is a lemma (`wfc_window`): a positive-probability context extends to a positive-probability trajectory. It is budgeted inside D1's 380 lines. One realization predicate, `combReal`, is defined once: the visible trajectory law under `P_0 ⊗ μ`, as a `tsum` over `V × H`. D1, D2, D4 and CC1–CC4 all use it.
- **FD.** Physical meaning: the observer's response to its history takes finitely many distinct forms. Formal: the set of conditionals at positive-probability contexts is finite.
- **RB (root bound).** Physical meaning: from one visible start, finitely many records, uniformly over starts. Formal: some `N` bounds the support of every root-conditional comb law.

Each is a theorem condition, not a posit (§A.29); physically, WF-comb is motivated by finitely many outcomes per run; it is a theorem condition, and no physical or empirical support is claimed for it here.

## 4. Reuse

From `main` (`verification/lean-mathlib`, tree `01399f47`, identical at FINCAP-3's base and at `3bc7a926`): `exists_perm_extending`, `finite_horizon_equivalence`, `Traj`, `RevRealizable`. From FINCAP-2: `transport`, `transport_apply`. From FINCAP-3: `WF`, `vtraj`, `transport_pow`, `step1`, `prod_marg`, `n4a` (its response-table and ledger pattern), `n4b`, `r1n_k1`, `pg_law`, `wf_push`, `grev_wf`, `n2`. From FINCAP-MIN: `geom`, `geom_law`. Nothing is re-proved that these supply. Literature: classical combs (Chiribella, D'Ariano and Perinotti 2009); the randomization (noise-outsourcing) lemma, Kallenberg, *Foundations of Modern Probability*, for the response-table idea.

## 5. Targets, in execution order

| Id | Physical meaning, then statement | Form |
|---|---|---|
| D1 | An embedded observer choosing actions over `K` steps sees records generated by one reversible substratum with one fixed hidden prior, whatever the visible carrier. On any `V`, finite `A`, any `K`, under WF-comb: finite `H`, `φ`, `I_a` permutations of `V × H`, a law `μ` on `H`, with, for every `a ∈ A^K` and trajectory `τ`, the law of the visible trajectory of `φ I_{a_{K-1}} ⋯ φ I_{a_0}` under `P_0 ⊗ μ` equal to `P_a(τ)`. Construction: Main's, on the window, completed by `exists_perm_extending`, transported into `V × H` by the identity extension. The Lean statement is fixed now: `∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H)) (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧ ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ`. Its parts: one prior that does not depend on `a` or `x_0`; one update; a common intervention family that does not depend on time; exact equality. | Free (of (xv)) |
| D2 | Finitely many records per run are needed when the start is finitely supported. A realization with finite `H` and finitely supported `P_0` gives WF-comb (finite images, as `grev_wf`). | Necessary |
| D-iff | D1 and D2 combined: given FS, an FHid realization exists exactly when FHs. FV is replaced by FS ∧ FHs. FS is not necessary (ℤ translation), so with infinitely many starts the characterization is not decided here. Witness per direction (§A.34): D1 (⇐), D2 (⇒). | NS |
| D3 | FD does not suffice. Within finitely supported `P_0` it is necessary, since D2 gives WF-comb and WF-comb gives FD; it fails to be necessary only for full-support `P_0` (the ℤ translation). FD does not give a realization (one action, `δ_0`, geometric conditional: reuse `n4b`). | Insufficient |
| D4 | With infinitely many starts the condition is per start, and not that alone. Finite `H`, any `P_0`: RB with `N = |H|` is necessary (image of `μ`'s support per root and action sequence); RB is insufficient (`V = ℕ`, `P_0` of full support, every conditional `δ_0`, `K = 1`: injectivity fails on the fibre of `0`). | Necessary; Insufficient |
| D5 | With infinitely many starts, finitely many starts can share each record. Bounded fan-in (BF): for every FHid realization, every `a`, `k` and `y`, at most `|H|` starts reach `x_k = y` with positive probability (injectivity of the step). In addition, every root-conditional probability is a subset sum of `μ`. The `δ_0` family violates BF; the ℤ translation satisfies it. Cap 40. | Necessary |
| N2f | The readback bound needs a finite record set, not a finite sample space. `n2`'s conclusion for a finitely supported law on an infinite sample space, by restriction to the support. | Free |

Sharpness countermodels, beside the verdicts: the geometric family (WF-comb fails, no finite-`H` realization); the translation on `ℤ` with `P_0` of full support and `I_a` the identity (realizable with `H` a point, WF-comb and FD both fail), which bounds D2 and D-iff to finitely supported initial laws.

Main's statement is a specialization control (C3): D1 at `Fintype V` gives the theorem of §3.4 with `S = V × H` finite; D1 at `K = 1` gives `n4a`'s conclusion; D1 at `|A| = 1` and `Fintype V` gives `RevRealizable P` for the comb law `P` of the given `(P_0, T)`, with initial law `P_0 ⊗ μ`. Without a disintegration lemma this does not re-derive `S_imp_D` for every `Stochastic P`, and that is not claimed.

Not targeted, and left open: W's rooted-map corollary (a restatement of `w_perm`, below §A.31's productivity bar) and whether FCR follows from a condition in Main (no Lean-shaped first step).

## 6. Decision rule (preregistered)

`comp/verdicts.py` generates verdicts from exit statuses and `#print axioms` lines only (§A.44), over green C0–C4 and CC0–CC5. Invariant→checkpoint (§A.41): each control below; each verdict → its §5 witness; nothing else is asserted.

- **NS.** One named witness per direction: "X holds exactly when <condition>, within <class>."
- **Free.** No finiteness of `V` or `H` assumed: "X does not read (xv); it reads <observer condition>."
- **Necessary.** Kernel countermodel or implication: "<condition> is necessary for X within <class>" (not that X holds only under it).
- **Insufficient.** Countermodel: "<condition> does not suffice for X within <class>" (nothing about what is necessary).
- **Undecided.** None of these; every unreached target.
- **Interpretation line**, fixed map: D1, D2, D-iff, N2f → observer-side, window (WF-comb); D3 → observer-side, number of response forms (insufficient; necessary within finitely supported `P_0`); D4 → observer-side, per root (RB), relative to finite-H realizations; D5 → observer-side, fan-in across starts; the characterization with infinitely many starts stays open.
- **Productivity (§A.31).** Productive iff D-iff is kernel-checked (L-discovery), or D1 at form (i) together with D4 or D5. D1 at `Fintype V` alone (L-kernel) is ELABORATING: a formalization of an existing paper proof. D3, N2f and forms (iii) and (iv) are ELABORATING.

## 7. Controls (each can fail)

- C0: the record file builds, exit 0, no error.
- C1: no `sorry`, `admit` or `native_decide` in the record file.
- C2: every printed axiom set within `propext`, `Classical.choice`, `Quot.sound`.
- C3: the three specializations of §5 build as stated, against the kernel's and FINCAP-3's own identifiers. C3(0): the record file contains `example : <the statement above, written out> := D1 …`, which must build. C3(iv): from D1, for every `k < K` and every positive-probability context `c = (x_{≤k}, a_{≤k})`, the realized conditional of `X_{k+1}` equals `T_k c` for every extension of `a_{≤k}` (consistency across overlapping histories). C3(i)–(iii) are stated through C3(0)'s quantifier order.
- C4: FINCAP-MIN's, FINCAP-2's and FINCAP-3's files build, clean axioms.
- CC0 (non-vacuity): (a) D1's hypotheses hold for `V = ℕ`, `A = Bool`, `K = 2`, with history-dependent conditionals that are not Markov, and D1's conclusion applied to that instance returns a stated exact value of one `P_a(τ)`; (b) the data of CC1–CC3 and D4 satisfy the law conditions (`HasSum … 1`, nonnegativity). CC1 and CC3 are witness checks of D3 and D4, not independent controls. The reserve remains at 100 lines. If CC0 does not fit, it takes priority over N2f, which becomes unreached and Undecided.
- CC1: the geometric family fails WF-comb and has no finite-`H` realization.
- CC2: the `ℤ` translation is realizable, fails WF-comb and fails FD.
- CC3: the `δ_0` family satisfies RB with `N = 1` and has no finite-`H` realization.
- CC4: the finite alphabet is load-bearing. With `V = Bool`, `A = ℕ` and pairwise distinct laws, D1's conclusion fails (`n4c_ctr`, through the projection of the `K`-step law onto the first slot); the projection lemma must build and agree with `step1`.
- CC5 (mutation): a copy with D1's proof replaced by `sorry` must build, `sorryAx` must appear in the `#print axioms` lines of exactly the set fixed now in `comp/verdicts.py` (D1, D-iff, C3(i), C3(ii), C3(iii), C3(iv) and CC0(a)), and in no other line; C1 and C2 must then turn red and every verdict be void. A copy that fails to build, or in which `sorryAx` appears elsewhere or nowhere, makes CC5 red.

## 8. Method, budget, stops

Lean first (§A.47 item 5). **First check:** D1 at `K = 2` on a finite window type, before transport; if the ledger injectivity exceeds its cap, D1 is recorded at the first proved form in this fixed order: (i) arbitrary `V`, all `K`; (ii) `Fintype V`, all `K`; (iii) arbitrary `V`, `K = 2`; (iv) `Fintype V`, `K = 2`. D-iff is decided only at (i). Otherwise it is Undecided, and the Free verdict is issued only at (i) or (iii), for the `K` proved.

**Line budget** (`wc -l`, fixed now, each a cap): D1 380; D2 with D-iff 60; D3 20; D4 80; D5 40; N2f 40; reserve 100 (header, C3, CC0–CC4, `#print axioms`). Total at most 720; the hard stop is 800. Unreached targets are Undecided. At any stop, every lemma that has been kernel-checked stays in `lean/FinCap4.lean` with its own verdict. The `sorry`d or unfinished remainder is removed, not kept. Posit (xv) is unchanged whatever the outcome. Any proposal on it waits for the dependency analysis and goes to the owner (§A.50 items 2 and 6); order fixed; the reserve is not spent on targets.

**Hard stops:** the record's Lean file above 800 lines (`wc -l`); any axiom beyond `propext`, `Classical.choice`, `Quot.sound`; `sorry`, `admit` or `native_decide`; a failed control; free disk below 500 MB (measured before each build); a contradiction with a FINCAP-MIN, FINCAP-2 or FINCAP-3 verdict or with Main (recorded, not fitted); any step outside the authorization.

## 9. Resources and authority

Lean only via `flock <lock-dir>/lean.lock lake env lean <file>`; no Mathlib download; Python under `nice`. One writer; one independent non-author result review; no workflow dispatch; no merge; no premise change; posit (xv) unchanged (§A.50 item 6); Main not edited. Execution needs a recorded owner decision; any proposal on (xv) goes to the owner under §A.50 items 2 and 6 and §A.29.

Record: `verification/audits/foundations/fincap4-914-20261207/` (`PLAN.md`, `RESULT.md`, `lean/FinCap4.lean`, `comp/verdicts.py`) on branch `research/fincap4-914-20261207` from `42b3bf53`. Accountable Issue #914.

## 10. Off-`main` references (§A.42 item 8)

| Reference | Used by | Classification |
|---|---|---|
| FINCAP-MIN, `research/fincap-min-914-20261206` at `c3181af1` | C4; D3, CC1 (`geom`, `geom_law`) | Support off `main`: a gap, closed only by landing with or after it |
| FINCAP-2, `research/fincap2-914-20261207` at `cbd4a023` | C4; D1 (`transport`, `transport_apply`) | Support off `main`: as above |
| FINCAP-3, `research/fincap3-914-20261207` at `42b3bf53` | C3, C4; D1 (`WF`, `vtraj`, `transport_pow`, `step1`, `prod_marg`), D2 (`wf_push`, `grev_wf`), D3 (`n4b`, `r1n_k1`, `pg_law`), CC4 (`n4c_ctr`), N2f (`n2`) | Support off `main`: as above; this branch descends from it |
| Main §3.4 and OIBridge at `3bc7a926` | Statement of D1; C3; `exists_perm_extending`, `finite_horizon_equivalence` | Support on `main` (the base carries `main` at `2f8544bb`; §3.4 and the OIBridge tree are identical at both) |
| #914 comments 7483395021, 7483830948, 7484049883, 7483334608 | Goal link, directions, predecessor results | Provenance |

Risk: D1's ledger injectivity over `K` slots has no kernel predecessor and may exceed its cap.
