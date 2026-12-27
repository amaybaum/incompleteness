**REV-OBS (#1741) independent result review. Verdict: ACCEPT WITH FIXES.**

Branch `research/rev-obs-1741-20261206` at head `6aa2730297416f901a105addf79628dca3da25b9`. I made no writes to the repository or GitHub. Working files are under `[local path redacted]` (`rv-revobs/`, `rv-revobs-src/`, `rv-revobs-olean/`, `rv-enum.out`, `rv-revobs-probe/redprobe.py`).

No defect found affects a kernel verdict. The fixes below correct how some results are cited and add two scope statements.

## What I checked

**1. The recipe reproduces.**
- **Digests:** all seven SHA-256 values in RESULT §1 match.
- **Imported modules:** the REV-FR and REV-MIN record directories at `6aa273` are tree-identical to `6944afc7d` and `98fe7c7e`. The OIBridge sources are byte-identical to the built environment I used.
- **Lean:** `lake env` hung on a lock in this shared environment. I compiled the five files in the recipe's order with `lean -R … -o …` and `LEAN_PATH` set to the built Mathlib and OIBridge libraries, which is equivalent.
  - Every file exited 0 with no error and no warning.
  - Both `.out` files are byte-identical to the committed ones.
  - There are 101 axiom lines (86, 6, 3, 1 and 5, as RESULT states). Every one is within `propext`, `Classical.choice`, `Quot.sound`.
  - There is no `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by` or `opaque`.
  - `decide` appears only on finite named-model statements and `Fin 2` facts.
- **Enumeration:** `python3 -I obs_enum.py` exited 0 in 147 s and its output is byte-identical to `comp/obs_enum.out`.
  - Every count line has first stationarity failure equal to first no-match, so the P3 claim holds.
  - The conjecture's support counts add up: 44,112 + 2,804 = 46,916 full-support members.
- **Plan and authorization:** `PLAN.md` equals the plan text of comment 7465277643. The authorization comments 7465349404 and #914/7465349038 are by `amaybaum`, at the times quoted.

**2. Lean statements against the prose.** They match. Hypotheses checked: uniform prior on both sides, the same `τ`, every finite nonempty `H'` (universe-polymorphic, or `Type`), bijective letters for the necessity lemma, and `K = d+1 ≥ 1` in `passive_iff`. `passive_iff` is a single kernel theorem that proves both directions, so §A.34 is met. The §5.3 iff needs a citation fix (F5).

**3. Classification.**
- Every "separated exactly" verdict rests on a theorem proved for all carrier sizes: `not_matches_of_not_statCond` for the probe and the six-state map, and `couplingCond_of_matches` for `fc`.
- Every "indistinguishable" verdict rests on a construction valid for every `K`: `six_passive_matches` and `hidMerge_indistinguishable`.
- `fc` in `𝔈_reset` is correctly recorded as "no match within |H'| ≤ 4", not as a separation.

**4. Main.** §3.4's comb result is cited as known, not rendered as a verdict, and is consistent with Main.

**5. Controls.** The enumeration's controls are computed from the map definitions, independently of the kernel, and are non-vacuous. Separately from those controls, I found one passage of Main §1.2 that needs an owner question (F4).

**6. Posit ledger.** No change to the posit ledger is proposed. §8 item 7 defers any change to the owner under §A.50.

**7. Hygiene.** `chk.py RESULT.md` returns OK. The §10 trace classifies REV-FR and REV-MIN as support off `main`, landing only with or after them, which is correct. Two rows are missing (F7).

## Findings, ranked

**F1 (high). With Red added, the intervened bound is untested, and my probe points the other way.** RESULT's claim that the families force FI∞ ∧ W4 and nothing stronger rests only on the hidden merge, which fails Red. I re-ran the record's own enumeration functions for full-support members with |H| ≤ 3, keeping those that satisfy stationarity for K ≤ 3 (`redprobe.py`, a discovery aid only):
- In both `𝔈_perm` and `𝔈_reset`, every member that also satisfies Red is bijective: 642 members, none non-bijective.
- The 1,482 non-bijective members that pass all fail Red.
- So, within this bound, intervened agreement together with Red may force G. The six-state map shows this cannot hold passively.

Replacements:
- **§5.3**
  - Old: `So agreement with a reversible description in `𝔈_perm`, `𝔈_reset` or the passive family at every horizon forces FI∞ ∧ W4 and no stronger menu condition. The first step is paper; the other two are kernel.`
  - New: `So agreement with a reversible description in `𝔈_perm`, `𝔈_reset` or the passive family at every horizon forces FI∞ ∧ W4 and no stronger menu condition. The countermodel fails Red; whether agreement in `𝔈_perm` or `𝔈_reset` together with Red forces G is open (§8). The first step is paper; the other two are kernel.`
- **§7**
  - Old: `What the families force on the menu is FI∞ ∧ W4, the same as NR.`
  - New: `What the families force on the menu is FI∞ ∧ W4, the same as NR. This rests on the hidden merge, which fails Red. With Red the bound is not established: passively the six-state map holds it at FI∞ ∧ W4, but one intervention separates that map, and whether intervened agreement with Red forces G is open (§8).`
- **§8, new item 8:** `8. Whether agreement in `𝔈_perm` or `𝔈_reset` at every horizon, together with Red, forces G. The hidden merge, the countermodel of §5.3, fails Red.`
  - Optional: the writer re-derives the 642 / 1,482 tally under their own trail as an enumeration column and quotes it as a discovery datum. My run is not evidence for the record.

**F2 (medium). The six-state separations each use two experiments, not one.** `StatCond` compares the word `a::w` with its suffix `w`, and the suffix is not a prefix here. For `𝔈_reset`, there is no single-word alternative.
- **§5.2 table, `𝔈_perm` cell**
  - Old: `separated exactly at `K = 2` by (step, flip, step); matched at `K = 1``
  - New: `separated exactly at `K = 2` by (step, flip, step) with (flip, step); matched at `K = 1``
- **§5.2 table, `𝔈_reset` cell**
  - Old: `separated exactly at `K = 2` by (step, reset to `0`, step); matched at `K = 1``
  - New: `separated exactly at `K = 2` by (step, reset to `0`, step) with (reset to `0`, step); matched at `K = 1``
- **§5.2, verdict bullet**
  - Old: `- The `𝔈_perm` experiment (step, flip, step) at horizon 2 separates the six-state map from every reversible description (`six_not_statCond_perm`). The `𝔈_reset` experiment (step, reset to `0`, step) at horizon 2 separates the six-state map from every reversible description (`six_not_statCond_reset`).`
  - New: `- The `𝔈_perm` experiments (step, flip, step) and (flip, step) at horizon 2 together separate the six-state map from every reversible description (`six_not_statCond_perm`, `not_matches_of_not_statCond`). The marginal of (step, flip, step) alone is not doubly stochastic (`six_marginal_not_doublyStochastic`), against the necessity lemma; that this word alone separates needs the paper step that matched records have equal marginals. The `𝔈_reset` experiments (step, reset to `0`, step) and (reset to `0`, step) at horizon 2 together separate the six-state map from every reversible description (`six_not_statCond_reset`, `not_matches_of_not_statCond`).`

**F3 (medium). The FI∞ countermodel for E2_K with return does not use the uniform prior.** `chain K` is `deltaRealization … 0`, a point-mass prior, so S ≠ H. Also, `w4_fi_of_e2K_return` assumes only the return.
- **§5.1**
  - Old: `It also gives FI_s for `s` up to the return time; it does not force FI∞ (`chain K`).`
  - New: `It also gives FI_s for `s` up to the return time (`w4_fi_of_e2K_return` uses the return alone); it does not force FI∞ (`chain K`, whose prior is the point mass at one hidden value, so `S ≠ H`; under the uniform prior with full support this sharpness is not decided here).`
- **§3 row**
  - Old: `| REV-MIN's `chain K`: E2_K, `Γ_1 = 1`, ¬FI_{K+1}, ¬FI∞ | `chain_e2K` |`
  - New: `| REV-MIN's `chain K` (prior `δ_0`, `S ≠ H`), `K ≥ 1`: E2_K, `Γ_1 = 1`, ¬FI_{K+1}, ¬FI∞ | `chain_e2K` |`

**F4 (low-medium). An owner question on Main §1.2.**
- Append to §8 item 7: ` Question for the owner: Main §1.2's empirical prong states that a hidden-sector merge whose successor configurations differ visibly breaks the double stochasticity of the marginalized process "at some step order". The six-state map (E2, Red, Rec, full support) keeps every passive marginal doubly stochastic (`six_map_eq`, `e1_of_e2`) and breaks double stochasticity only under the intervened order (step, flip, step) (`six_marginal_not_doublyStochastic`), so the sentence holds when its step orders include visible interventions, not for passive orders alone.`

**F5 (low). The §5.3 converse cites the wrong theorem.**
- Old: `(`passive_all_horizons`; the converse by `statCond_of_bijective`)`
- New: `(`passive_all_horizons` with `record_passive_eq` and `matches_of_records_eq`; the converse by `statCond_of_matches`)`

**F6 (low). §4.2 scope: the tree condition is computed for full support only.**
- Old: `and none has `N(K)` without `T(K)` (no such count line is printed)`
- New: `and no full-support member has `N(K)` without `T(K)` (`T(K)` is computed for `S = H` only; no such count line is printed)`

**F7 (low). Two §10 rows are missing, and the Standing line misdescribes PLAN.md.**
- **§10, add row:** `| the discovery scripts that found `fc` (§9), not part of this record | discovery of `fc` | provenance: `fc`'s properties are kernel-checked (`fc_counts`, `fc_not_couplingCond`, `fc_statCond_two`) and recomputed by `comp/obs_enum.py` |`
- **§10, name the brief's path**
  - Old: `| `papers/Main.md` §1.2, §3.4; the reversibility-consequences brief |`
  - New: `| `papers/Main.md` §1.2, §3.4; the reversibility-consequences brief (`verification/programmes/oi-qm/reconstruction/three-plan-reviews-914-20261203/03-REVERSIBILITY-CONSEQUENCES-RESULT.md`, row R20b) |`
- **Standing line**
  - Old: `(the text of #1741 comment 7465277643, posted 2026-12-06T21:28:34Z)`
  - New: `(the plan text of #1741 comment 7465277643, posted 2026-12-06T21:28:34Z, without that comment's opening summary paragraph and attribution footer)`

**F8 (cosmetic). The §3 prose omits the `[Nonempty H]` hypothesis that the Lean statements carry.**
- §3 "Exact separation" row: after `` `¬ StatCond F τ K` `` add ``(`H` nonempty)``.

## Not findings

- **Recipe:** the `lake env` stall was a lock in this shared environment, not a defect in the recipe.
- **E2 decision procedure:** the `cs == 1` branch in `obs_enum.py` would divide by zero if reached. That case is impossible when `q1 ≠ 0`, and it was not reached.

## Files

- `[local path redacted]` (the reviewed record)
- `[local path redacted]` (my enumeration run)
- `[local path redacted]` (the F1 probe)