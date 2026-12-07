# Unit plan FINCAP-5: the finite-hidden-carrier comb with infinitely many starts (#914)

Planning only. Owner direction (`amaybaum`, #914 comment 7487438236, item 5, FINCAP-4): "Characterization for infinitely many starting states: Approve successor planning"; "Prioritize the dependency analysis." "Do not change posit (xv) yet." FINCAP-DEP has priority for the writer and the Lean lock; FINCAP-5 does not displace it (§A.47 item 2).

## 1. Goal link (§A.47)

Serves #914 under the owner objective "Minimum foundational assumptions" (#914 comment 7483395021). FINCAP-4 characterized, within finitely supported initial laws (FS), when Main's intervention dilation has a finite-`H` realization (D-iff), and left the case of infinitely many starts open. This unit decides, at kernel level, whether an observer-side condition on the comb alone characterizes finite-`H` realizability with no restriction on the initial law. It does not decide whether (xv) is kept; its outcome is an input to FINCAP-DEP's row for the intervention dilation.

## 2. Overlap check

| Unit | Relation |
|---|---|
| FINCAP-4 (`963217de`) | Reused unchanged: `combLaw`, `combReal`, `CombRealizable`, `d1`, `d2`, `d_iff`, `RB`, `d4_nec`, `d4_ins`, `d5`, `cc2`. D5 gives BF and subset sums of `μ`; D4 shows RB insufficient; `cc2` shows FS not necessary |
| FINCAP-3 (`42b3bf53`) | `n4a`'s response-table pattern; `n4c_ctr` |
| FINCAP-DEP (planned beside this unit) | Consumer I9, and at `\|A\| = 1` the positive half of FINCAP-DEP's L3 (rows I6, I7); FINCAP-DEP does not wait for this unit |
| CTRL-COH successor, "infinite carrier without point-mass preparations" (#865) | Shared object, not a shared target. BF and VF are stated through start-conditioned (root-conditional) quantities, and with `P_0` of full support `CombRealizable` requires one `(φ, I, μ)` to realize the comb from every point-mass start. Whether those quantities are accessible to an observer that cannot prepare individual microscopic configurations (owner ruling, #914 comment 7487438236, item 5) is that successor's question and is not decided here. The interpretation line says "start-conditioned". The overlapping unit is CTRL-COH-3 (`cyc33/PLAN-CTRLCOH3.md`, planned); it is read before freeze and any shared definition is reconciled then |
| Literature | Noise outsourcing (Kallenberg, *Foundations of Modern Probability*); classical combs (Chiribella, D'Ariano and Perinotti 2009); extension of a partial injection to a bijection, Mathlib `Cardinal.extend_function` |

## 3. Conditions, fixed in advance

Setting as FINCAP-4: any visible carrier `V`, finite action alphabet `A`, horizon `K`, `P_0` a law on `V` of any support, conditionals `T_k` laws. The root-conditional value of `(x_0, a, τ)`, for `x_0 ∈ supp P_0` and `τ 0 = x_0`, is `combLaw P0 T a τ / P_0(x_0)`.

- **BF (bounded fan-in).** Physical meaning: conditioned on each start, each record at each step can have been reached from at most boundedly many starting states. Formal (Lean, fixed now): `def BF (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (N : ℕ) : Prop := ∀ (a : Fin K → A) (k : Fin (K + 1)) (y : V) (X : Finset V), (∀ x ∈ X, ∃ τ : Traj V K, τ 0 = x ∧ τ k = y ∧ combLaw P0 T a τ ≠ 0) → X.card ≤ N` (D5's hypothesis form).
- **VF (finitely many response values).** Physical meaning: the observer's record probabilities, conditioned on the start, take finitely many values. Formal (Lean, fixed now): `def VF (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) : Prop := {r : ℝ | ∃ (x : V) (a : Fin K → A) (τ : Traj V K), P0 x ≠ 0 ∧ τ 0 = x ∧ r = combLaw P0 T a τ / P0 x}.Finite`.
- **RB** as in FINCAP-4.

Each is a theorem condition, not a posit (§A.29); no physical or empirical support is claimed for either. Paper relations, to be kernel-checked as controls: VF ⇒ RB (with `v` the least positive value, `N = ⌊1/v⌋`); FS ∧ FHs ⇒ BF ∧ VF.

## 4. Targets

| Id | Statement | Form |
|---|---|---|
| F5-nec | A finite-`H` realization gives BF (`N = |H|`) and VF (at most `2^|H|` values). From `d5`. | Necessary |
| F5-suf | BF ∧ VF give a finite-`H` realization in Main's form: one `φ`, one time-independent family `I_a`, one prior `μ`, exact equality for every `a` and `τ`, on any `V`. | Sufficient |
| F5-iff | F5-nec and F5-suf combined, under `IsLaw P0`, `∀ c, IsLaw (T c)`, `[Fintype A]`: `CombRealizable K P0 T ↔ (∃ N, BF K P0 T N) ∧ VF K P0 T`. Witness per direction (§A.34): F5-nec (⇒), F5-suf (⇐). | NS |

The Lean statement of F5-suf is fixed now: the conclusion of `d1` (FINCAP-4 plan §5) with WF-comb replaced by `BF K P0 T N ∧ VF K P0 T`.

**Construction (paper outline, a hypothesis to be tested, not a result).** If `V` is finite, `d1` applies. If `V` is infinite: VF bounds the conditional probabilities to a finite set `R`, so one finite noise law `ν` whose refinement points include every cumulative sum of at most `RB`-many elements of `R` realizes every conditional by a pushforward; the per-slot conditionals at positive-probability contexts take finitely many values, because each prefix marginal is a sum of at most `⌊1/v⌋` elements of `R`, `v` the least positive element; the noise is `ν^⊗K`. The hidden state carries the noise, a slot clock, an action register, a fibre label and one spare bit. BF bounds each fibre over `y` at slot `k`, across starts, noise values and action prefixes, by a finite number, so a finite label makes the step injective on reached states. The spare bit makes both complements of cardinality `#V`, and `Cardinal.extend_function` extends the partial injection to `φ`.

Fallback order, fixed now, if F5-suf exceeds its cap: (i) any `V`, all `K`; (ii) any `V`, `K = 1`. F5-iff is decided only at (i).

## 5. Decision rule (preregistered)

`comp/verdicts.py` reads exit statuses and `#print axioms` lines only (§A.44), over green C0–C4 and CC1–CC5:

- **PROVED:** F5-nec and F5-suf at (i) kernel-checked. "A finite-`H` realization of the comb exists exactly when BF ∧ VF, on any visible carrier, any `P_0`, finite `A`, any `K`." Witnesses `f5_nec` (⇒), `f5_suf` (⇐).
- **PROVED-PARTIAL:** F5-nec, and F5-suf at (ii) only. "BF ∧ VF is necessary; it suffices at `K = 1`." The iff stays open.
- **REFUTED:** a kernel-checked comb satisfying BF ∧ VF with no finite-`H` realization. "BF ∧ VF does not suffice." The characterization stays open; a revised conjecture is a new unit, not fitted here.
- **OPEN:** none of the above. Each checked half is printed: F5-nec as "BF ∧ VF is necessary"; F5-suf at (i) as "BF ∧ VF suffices"; F5-suf at (ii) as "BF ∧ VF suffices at `K = 1`".
- **Independently of the above, when CC3 is green:** "RB ∧ BF does not suffice for a finite-`H` realization of the comb (RB with `N = 2`, BF with `N = 1`, VF fails)." Witness `cc3`, which states RB, BF, ¬VF and non-realizability.

"Necessary" and "Insufficient" carry FINCAP-4's meanings. Productivity (§A.31): productive iff PROVED, or PROVED-PARTIAL, or CC3's line printed (it decides FINCAP-4's open item on RB ∧ BF); F5-nec alone is CONFIRMING (a corollary of `d5`). Interpretation line: observer-side, start-conditioned fan-in and response values (BF ∧ VF); accessibility without point-mass preparations not assessed.

## 6. Controls (each can fail)

- **C0:** the record file builds, exit 0. **C1:** no `sorry`, `admit`, `native_decide`. **C2:** every axiom set within `propext`, `Classical.choice`, `Quot.sound`.
- **C3 (specialization):** (a) FS ∧ FHs ⇒ BF ∧ VF, so F5-iff agrees with `d_iff` within FS; (b) VF ⇒ RB, so F5-iff agrees with `d4_nec`. (c) FS ∧ VF ⇒ FHs, through (b) and RB ⇒ FHs, so that within FS both directions of F5-iff agree with `d_iff`. The identifiers of C3 are `c3a`, `c3b`, `c3c`, none of which uses `f5_suf`.
- **C4:** FINCAP-MIN, -2, -3 and -4 files build with clean axioms.
- **CC1 (non-vacuity beyond FS):** (a) the `ℤ` translation (`cc2`) satisfies BF ∧ VF; (b) `V = ℤ`, `P_0 = zP0` (full support), `K = 1`, `T(x)` uniform on `{2x, 2x+1}`: BF and VF hold, and F5-suf applied returns a realization with the stated value `zP0(x)/2` at one trajectory. Under fallback (ii) CC1(b) is at `K = 1` already.
- **CC2 (BF load-bearing):** the `δ_0` family of `d4_ins` satisfies VF, fails BF, has no realization.
- **CC3 (VF load-bearing; RB ∧ BF insufficient):** `V = ℕ`, `P_0 = geom`, `K = 1`, `T(x) = Bern(1/(x+2))` on `{2x, 2x+1}`: RB holds with `N = 2`, BF holds with `N = 1`, VF fails, and there is no finite-`H` realization (through F5-nec). Kernel statement `cc3`.
- **CC5 (mutation):** a copy with F5-suf's proof replaced by `sorry` must build, and `sorryAx` must appear in exactly the printed lines of `{f5_suf, f5_iff, cc1b}` at form (i), or of `{f5_suf_k1, cc1b}` at fallback (ii); C1 and C2 must then turn red. Any other pattern makes CC5 red.

## 7. Hard stops

The record's Lean file above 750 lines (`wc -l`); any axiom beyond the three; `sorry`, `admit` or `native_decide` in the record file; a failed control; a contradiction with a FINCAP-MIN, -2, -3 or -4 verdict or with Main, recorded and not fitted; free disk below 500 MB, measured before each build (below 250 MB, preserve progress and suspend; §A.40; 1.9 GB free at drafting); a §A.49 mismatch; peak resident memory above 6 GB; a Lean invocation over 20 minutes, or more than 30 invocations; any step outside the approval. At a stop, every kernel-checked lemma stays with its verdict; unfinished remainders are removed.

## 8. Method and resources

Lean first (§A.47 item 5). First check: F5-nec and C3(b), which are short, then F5-suf at `K = 1` on `ℕ` before the general `K`. Line caps (`wc -l`): F5-nec 40; F5-suf 450; F5-iff 15; C3, CC1–CC3 and the `#print axioms` block 150; total 655. Lean only as `flock <lock-dir>/lean.lock lake env lean <file>`, one process at a time, about 6 GB peak, against the existing build; no Mathlib download, `lake update` or new `lake build`. Python under `nice`, `python3 -I`. Time limit: 2 working days of wall time from approval; then the open targets are Undecided. One writer; one independent non-author result review. No workflow dispatch, no merge, no premise change; Main not edited.

Record: `verification/audits/foundations/fincap5-914-20261207/` (`PLAN.md`, `RESULT.md`, `lean/FinCap5.lean`, `lean/FinCap5.out`, `comp/verdicts.py`, with SHA-256 digests), on branch `research/fincap5-914-20261207` from the FINCAP-4 head `963217ded7e8949364b56aa2cde669aa129d69db`. Accountable Issue #914.

**Execution needs owner approval.**

## 9. §A.42 item 8 trace

| Reference | Used by | Classification |
|---|---|---|
| FINCAP-4, `research/fincap4-914-20261207` at `963217de` | F5-nec (`d5`), C3, CC1(a) (`cc2`), CC2 (`d4_ins`), C4; definitions | Support off `main`: a gap, closed only by landing with or after FINCAP-4; this branch descends from it |
| FINCAP-3 `42b3bf53`, FINCAP-2 `cbd4a023`, FINCAP-MIN `c3181af1` | C4; `geom`, `pt`, `transport` through FINCAP-4 | Support off `main`: as above |
| `main` `3bc7a926`: OIBridge (`Traj`, `exists_perm_extending`), Mathlib (`Cardinal.extend_function`); the branch's base `2f8544bb` is an ancestor of it, with the same `verification/lean-mathlib` tree (`01399f47`) | F5-suf | Support on `main` |
| #914 comments 7487438236, 7483395021 | direction, goal link | Provenance |
