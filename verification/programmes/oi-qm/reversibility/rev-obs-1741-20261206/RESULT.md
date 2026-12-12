# REV-OBS: what the cited observational input forces on the information-preservation menu (#1741)

**Standing.** A research record on branch `research/rev-obs-1741-20261206`, started at REV-MIN's head `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` and landed on `main` with its predecessor and successor records by the REV-INTEG integration (#1741). It executes the unit plan `PLAN.md` (the plan text of #1741 comment 7465277643, posted 2026-12-06T21:28:34Z, without that comment's opening summary paragraph and attribution footer) under the owner's approval, recorded at #1741 comment 7465349404 (`amaybaum`, 2026-12-06T21:33:27Z) and #914 comment 7465349038 (`amaybaum`, 2026-12-06T21:33:26Z), answer "Execute (Recommended)": "Run as posted: Lean necessity lemma first, then P1 characterization, P2, P3; enumeration only as discovery aid; one independent result review." No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. One independent non-author result review, of head `6aa2730297416f901a105addf79628dca3da25b9`, returned ACCEPT WITH FIXES; its fixes F1–F8 are applied at `02d0f066929e579c8353a649d6b5b658d5162da6`, and the review record is `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`).

**Support from REV-FR and REV-MIN (§A.42 item 8).** This record imports REV-MIN's `ForwardOrder.lean` and `ForwardChannel.lean` (`FIAt`, `FIInfty`, `W4`, `fiAt_of_w4`, the `chain` countermodel) and REV-FR's `ForwardRootedReturn.lean` (`ForwardRootedRealization`, `forwardRootedMap`, `ReturnsOnSupport`, FR-1, FR-3, `toForward`). Both rest on predecessor records: REV-FR on `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59`, REV-MIN on `research/rev-min-1741-20261206` at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`. That support is on `main`: REV-FR and REV-MIN land with this record in the REV-INTEG integration (#1741).

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a posit is kept only where observation forces it or a stated result needs it. REV-MIN settled the second clause on its menu (only C5 needs bijectivity). This unit decides the first clause for the input that Main §1.2 and ledger item (iii) cite for bijectivity, and whether an experiment in an explicitly defined family separates a finite irreversible update from every reversible description. It does not decide whether (iii) is kept.

**Base.** `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`, with REV-FR's record at `6944afc7d96158f105254bc2f5eb9b2617385b59` and REV-MIN's at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`.

**Files.**

| File | Content |
|-|-|
| `lean/InterventionNecessity.lean` | experiment layer; necessity lemma; stationarity condition; named models; passive conditions and controls; specializations |
| `lean/InterventionRealization.lean` | sufficiency (response trees); passive characterization; all horizons; visible-factor updates; coupling invariant and its countermodel |
| `lean/InterventionNecessity.out`, `lean/InterventionRealization.out` | compiler output of the recipe (axiom lines) |
| `comp/obs_enum.py`, `comp/obs_enum.out` | exact enumeration (discovery aid and controls) and its output |
| `PLAN.md` | the executed plan |
| `RESULT.md` | this record |

## 1. Recipe

Lean, from `verification/lean-mathlib`, with the pinned Mathlib (`v4.33.0`) and the imported `OIBridge` modules built as in REV-MIN's recipe. The five files lie outside the Lake project, so CI does not build them; each is compiled to an `.olean` in a temporary directory that the next one reads:

```
OUT=$(mktemp -d)
FR=../programmes/oi-qm/reversibility/rev-fr-1741-20261206
RM=../programmes/oi-qm/reversibility/rev-min-1741-20261206/lean
RO=../programmes/oi-qm/reversibility/rev-obs-1741-20261206/lean
for f in "$FR ForwardRootedReturn" "$RM ForwardChannel" "$RM ForwardOrder" \
         "$RO InterventionNecessity" "$RO InterventionRealization"; do
  set -- $f
  lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R $1 -o $OUT/$2.olean $1/$2.lean"
done
```

Expected: exit status 0 for each; no error and no warning; the output of the last two equal to `lean/InterventionNecessity.out` and `lean/InterventionRealization.out`; no `sorry`, `admit`, `native_decide` or `axiom` declaration in either file; every `#print axioms` line within `propext`, `Classical.choice`, `Quot.sound`.

Exact enumeration, from `comp/`:

```
python3 -I obs_enum.py
```

Expected: exit status 0 and output equal to `comp/obs_enum.out`, whose last line reads `VERDICT: every control holds; controls green`.

**Outcome.** Both files: exit status 0, no error, no warning. `InterventionNecessity.lean` 1040 lines (68 `#print axioms` lines), `InterventionRealization.lean` 559 lines (33). Of the 101 axiom lines, 86 read `[propext, Classical.choice, Quot.sound]`, 6 `[propext, Quot.sound]`, 3 `[propext]`, 1 (`run_bijective`) `[Classical.choice, Quot.sound]`, and 5 report no axioms. `decide` is used only on finite statements about the named models and on `Fin 2` equalities. The enumeration took 151 s.

SHA-256:

```
330d6a41ea5d34d9904fae25c12cbadb0ccb32f77771cf58a02daf5077557215  PLAN.md
924aee75d1b7263526008c940ea93605b2815a1dbbcd2d075e48df9c15440592  lean/InterventionNecessity.lean
a8554a4bcd936dba849031181bebf46f8385b44a087b59d7cd7bbad8a2bc474d  lean/InterventionRealization.lean
00ef8a52ad4acbf9cfe822e5271fa99c242e9ff9bdc36136c3e4fbac5e574650  lean/InterventionNecessity.out
f0170517361b0ed9530b6711141ec793742236da018a46848f2a893638fcb12e  lean/InterventionRealization.out
6b412278b1216c9063aaf2e4926f3cc8ea2f6b81a264aafb7122c91d67f7575e  comp/obs_enum.py
30405cb0b0a79f38071c50691682b4ad747bb7deb08b1ba17e09d0778ce7add2  comp/obs_enum.out
```

## 2. Setting

Finite `V`, `H`, an update `F : V × H → V × H`, the uniform prior on `H`. An intervention alphabet `A` acts on the visible coordinate by `τ : A → V → V`. An experiment of horizon `K` is a root `x`, a word `a_1 … a_K` and the record `X_0 = x, X_1, …, X_K`, where `z_k = F(τ_{a_k}(z_{k−1}.1), z_{k−1}.2)` (`run`, `record`). `cnt F τ w x r` counts the hidden values with record `r`; `law = cnt / |H|`. A reversible description is a bijection `φ` of a finite nonempty `V × H'` with the uniform prior on `H'`, read under the same `τ`; `Matches F φ τ K` is equality of the laws for every word of length at most `K`, every root and every record. On `V = Fin 2`: `𝔈_perm` is `permτ` (`0` the identity, `1` the flip); `𝔈_reset` is `resetτ` (`0` the identity, `1` and `2` the writes of `0` and `1`); the passive family is the single identity letter (`idτ`). `Γ_t` is REV-FR's `forwardRootedMap` of `uniformReal F`, which equals the visible marginal `marg (F^[t])` (`uniformReal_map`).

**Stationarity condition** `StatCond F τ K`: for every letter `a` with `τ a` bijective and every word `a :: w` of length at most `K`,

`∑_x cnt F τ (a :: w) x (x :: y :: u) = cnt F τ w y (y :: u)` for all `y`, `u`.

It says that the uniform ensemble, permuted and then stepped, is again the uniform ensemble as far as every later record can tell.

**Coupling condition** `CouplingCond F` (`|V| = 2`, `𝔈_perm`, horizon 2): with `p = law [id, id] x [x, y, 0]`, `q = law [id, flip] x [x, y, 0]` and `T = law [id] x [x, y]`, `lo_y = ∑_x max(0, p + q − T)` and `hi_y = ∑_x min(p, q)` bound the probability that a hidden state reached at `y` responds `0` to both the identity and the flip; the condition is `lo_0 ≤ hi_1 ∧ lo_1 ≤ hi_0`.

## 3. Results

Layer: kernel-checked for every row (finite carriers).

| Statement | Hypotheses | Kernel theorem |
|-|-|-|
| Necessity lemma: every intervened visible marginal of a uniform-prior bijection is doubly stochastic | `φ` a bijection of any finite `V × H'`; every letter of the word bijective | `intervened_marginal_doublyStochastic` |
| Stationarity holds for every bijection | `φ` a bijection; any `τ`, `K` | `statCond_of_bijective` (`sum_cnt_cons_bijective`) |
| Necessity of stationarity | `F` matched at horizon `K` by some bijection of any finite nonempty `V × H'` | `statCond_of_matches` |
| Exact separation | `¬ StatCond F τ K` (`H` nonempty) ⇒ no bijection of any finite nonempty `V × H'` matches `F` at `K` | `not_matches_of_not_statCond` |
| Sufficiency through response trees | the depth-`d` response trees of `F z` and of `z` are equidistributed over `V × H` ⇒ a bijection of the same `V × H` has `F`'s records pointwise for every word of length at most `d + 1`, any `τ` (permutations or writes) | `exists_perm_of_tree` (`exists_perm_records_eq`) |
| Passive characterization | `K ≥ 1`: matched passively at `K` by a bijection of some finite carrier ⟺ `StatCond F idτ K` ⟺ a bijection of the same `V × H` has `F`'s passive records pointwise up to `K` | `passive_iff` |
| Passive, all horizons | `StatCond F idτ K` for every `K` ⇒ one bijection of `V × H` has `F`'s visible trajectory from every state at every time | `passive_all_horizons` |
| Trees, all horizons | the tree condition at every depth ⇒ one bijection has `F`'s records for every word | `tree_all_horizons` |
| Visible-factor updates | `(F z).1 = f z.1`, `f` a bijection of `V` ⇒ `f × id` has `F`'s records for every alphabet and every word | `visible_factor_indistinguishable` |
| Coupling invariant | every bijection of `Fin 2 × H`, `H` finite nonempty | `couplingCond_of_bijective` |
| Necessity of the coupling invariant | `F` matched in `𝔈_perm` at horizon 2 by a bijection of any finite nonempty `Fin 2 × H'` | `couplingCond_of_matches` |
| Stationarity is not sufficient in `𝔈_perm` | `fc` satisfies `StatCond fc permτ 2`, is matched at horizon 1, and no bijection of any finite nonempty `Fin 2 × H'` matches it at horizon 2 | `statCond_not_sufficient`, `fc_matches_one` |

`fc` on `Fin 2 × Fin 4`: `(0,0),(0,3) ↦ (1,0)`, `(0,1),(0,2) ↦ (0,3)`, `(1,0),(1,1) ↦ (1,2)`, `(1,2),(1,3) ↦ (0,1)`. Its intervals in counts out of 4 are `[0,0]` at `y = 0` and `[2,2]` at `y = 1`, so `lo_1 = 1/2 > 0 = hi_0` (`fc_counts`, `fc_not_couplingCond`). Its `Γ_1` is `J/2`.

**Passive conditions (plan §2).**

| Statement | Kernel theorem |
|-|-|
| G ⇒ E1 | `e1_of_bijective` |
| E2 ⇒ E1 (a unistochastic matrix is doubly stochastic) | `e1_of_e2`, `unistochastic_mem` |
| T5 threshold: diagonal of `Γ_n` above `1 − p(h)` for every prepared `h` ⇒ `Γ_n = 1` | `rooted_one_of_diag_close` |
| NR ⇒ FI∞ ∧ W4 | `fiInfty_w4_of_nr` |
| E2_K with a return `Γ_n = 1`, `1 ≤ n ≤ K` ⇒ W4 and FI_s for `s ≤ n` | `w4_fi_of_e2K_return` |
| Probe `F(x,h) = g(h)`: E1 with full support, ¬FI_1, ¬FI∞, ¬W2s, ¬G, ¬W4, ¬E2 | `probe_e1_facts` |
| Hidden merge `(x,h) ↦ (x,a)`: E2, NR, FI∞, W4, Rec, full support; ¬G, ¬W2s, ¬Red | `hidMerge_facts` |
| Six-state map: E2, Red, Rec, full support; ¬G, ¬W2s | `six_e2_red_rec` |
| REV-MIN's `chain K` (prior `δ_0`, `S ≠ H`), `K ≥ 1`: E2_K, `Γ_1 = 1`, ¬FI_{K+1}, ¬FI∞ | `chain_e2K` |

E2 for the swap and the six-state map uses the reflection `[[s, r], [r, −s]]` with `s = r = √(1/2)` and `s = √(1/3)`, `r = √(2/3)` respectively (`refl_mem_unitary`, `e2_of_involution`).

## 4. Controls

### 4.1 Kernel controls (plan §6)

| Control | Kernel theorem | Result |
|-|-|-|
| G ⇒ E1 | `e1_of_bijective` | holds |
| swap `(x,h) ↦ (h,x)` ⇒ E2 with the Hadamard reflection | `swap_e2` | holds |
| constant map fails E1 | `const_not_e1` | holds |
| `Γ_t = J/2`, `t = 1, 2, 3`, fails E2 | `not_unitary_halves` | holds |
| necessity lemma for the swap under every word of `𝔈_perm` | `swap_intervened_doublyStochastic` | holds |
| six-state map fails the lemma at `K = 2`, marginal `[[1,0],[2/3,1/3]]` under (step, flip, step) | `six_marginal_counts`, `six_marginal_not_doublyStochastic` | holds |
| restriction to bijections through `toForward`: E1 on `CausalReadback.rootedMap` | `rootedMap_uniform_doublyStochastic` | holds |
| restriction to bijections through `toForward`: NR from FR-1 | `nr_of_bijective` | holds |

No REV-MIN or REV-FR result is contradicted: no imported declaration is changed, and the specializations agree with the bijective layer.

### 4.2 Exact enumeration

`comp/obs_enum.py` enumerates every map on `|V| = 2`, `|H| ∈ {1, 2, 3}`, and every nonempty support `S` with the uniform prior on `S` (327,364 members), and computes from the map definitions, in integer and `fractions.Fraction` arithmetic, the passive columns and the `𝔈_perm`, `𝔈_reset` and passive statistics to `K ≤ 3` against every bijection with `|H'| ≤ 4`. Controls C1–C7 are listed in the script's docstring. Output (exit status 0), selected lines:

```
|H|=1 members=4
|H|=2 members=768
|H|=3 members=326592
fc perm: (K, N(K), least matching |H'| or None) = [(1, True, 2), (2, True, None), (3, True, None)]
fc reset: (K, N(K), least matching |H'| or None) = [(1, True, 2), (2, True, None), (3, True, None)]
fc passive: (K, N(K), least matching |H'| or None) = [(1, True, 2), (2, True, 2), (3, True, 2)]
sample |H|=4, E_perm, K=2, (N(2) and Coup, match within |H'|<=4): {(False, False): 19465, (True, True): 535}
six-state intervened marginal (id, flip), scaled by 12: [[12, 0], [8, 4]]
count ('passive', 'first N failure', 1, 'first no-match', 1) 189958
count ('passive', 'first N failure', 2, 'first no-match', 2) 86020
count ('passive', 'first N failure', 3, 'first no-match', 3) 11120
count ('passive', 'first N failure', None, 'first no-match', None) 40266
count ('perm', 'S=H and N(K) for K<=3', 'Red', False, 'G', False) 1482
count ('perm', 'S=H and N(K) for K<=3', 'Red', False, 'G', True) 104
count ('perm', 'S=H and N(K) for K<=3', 'Red', True, 'G', True) 642
count ('perm', 'first N failure', 1, 'first no-match', 1) 189958
count ('perm', 'first N failure', 2, 'first no-match', 2) 102792
count ('perm', 'first N failure', 3, 'first no-match', 3) 7416
count ('perm', 'first N failure', None, 'first no-match', None) 27198
count ('perm', 2, 'N and Coup', False, 'match', False) 44112
count ('perm', 2, 'N and Coup', True, 'match', True) 2804
C1=pass
C1-E1=pass
C2=pass
C3=pass
C4=pass
C5=pass
C7=pass
C6 six_state=pass
C6 probe=pass
C6 swap=pass
C6 constant=pass
C6 hidden_merge=pass
C6 coupling_fc=pass
VERDICT: every control holds; controls green
```

The `𝔈_reset` counts equal the `𝔈_perm` counts line for line. No member has `N(K)` without a match within `|H'| ≤ 4`, and no full-support member has `N(K)` without `T(K)` (`T(K)` is computed for `S = H` only; no such count line is printed). Every enumerated verdict agrees with the kernel statements it shadows (C3, C4, C5, C6, C7). Layer: exhaustive exact finite computation for `|H| ≤ 3`; the `|H| = 4` line is a seeded sample of 20,000 maps, exact per map, and is not a control.

## 5. Verdicts (generated from §3 and §4)

Decision rule (`PLAN.md` §7). Measured: exit status 0 for all five files; every axiom line within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`; the controls of §4.1 hold; the enumeration exits 0 with every control green. The controls are green. Menu order as REV-MIN: G ⇒ W2s ⇒ FI∞, W4; FI∞ ⇒ FI_t ⇒ G0; FI∞ and W4 incomparable.

### 5.1 Passive conditions

- **E1:** E1 forces G0 and no stronger menu condition (the probe satisfies E1 with full support and falsifies FI_1, hence every FI_t, FI∞, W2s and G, and W4).
- **E2:** label A (plan §5, paper: `Γ_t` takes finitely many values and is eventually periodic, so NR holds and `Γ_n = 1` for some `n ≥ 1`, then O5) gives E2 ⇒ FI∞ ∧ W4; it is cited, not rendered as a verdict. Kernel sharpness: the hidden merge satisfies E2 with full support and falsifies W2s and G.
- **E2_K with return:** E2_K with return forces W4 and no stronger menu condition (the hidden merge falsifies W2s and G). It also gives FI_s for `s` up to the return time (`w4_fi_of_e2K_return` uses the return alone); it does not force FI∞ (`chain K`, whose prior is the point mass at one hidden value, so `S ≠ H`; under the uniform prior with full support this sharpness is not decided here).
- **NR:** NR forces FI∞ ∧ W4 and no stronger menu condition (the hidden merge falsifies W2s and G).
- **E2 ∧ Red ∧ Rec:** the forcing of FI∞ ∧ W4 is label A, cited. Kernel sharpness: the six-state map satisfies E2, Red and Rec with full support and falsifies W2s and G.

No passive condition reaches "forces bijectivity".

### 5.2 P1 and P3, per update and family

| Update | `𝔈_perm` | `𝔈_reset` | passive |
|-|-|-|-|
| probe | separated exactly at `K = 2`; matched at `K = 1` | separated exactly at `K = 2`; matched at `K = 1` | separated exactly at `K = 2`; matched at `K = 1` |
| six-state map | separated exactly at `K = 2` by (step, flip, step) with (flip, step); matched at `K = 1` | separated exactly at `K = 2` by (step, reset to `0`, step) with (reset to `0`, step); matched at `K = 1` | indistinguishable at every horizon |
| hidden merge | indistinguishable at every horizon | indistinguishable at every horizon | indistinguishable at every horizon |
| `fc` | separated exactly at `K = 2` by the pair (step, step), (step, flip, step); matched at `K = 1` | no match within `|H'| ≤ 4` at `K = 2` (`N(2)` holds); matched at `K = 1` | matched at `K ≤ 3` within `|H'| = 2` (enumeration) |

Verdict text, per row:

- The `𝔈_perm`, `𝔈_reset` and passive experiment (step, step) at horizon 2 separates the probe from every reversible description (`probe_not_statCond`, any alphabet with a bijective letter; `probe_matches_one`). Minimal: horizon 2, no intervention.
- The `𝔈_perm` experiments (step, flip, step) and (flip, step) at horizon 2 together separate the six-state map from every reversible description (`six_not_statCond_perm`, `not_matches_of_not_statCond`). The marginal of (step, flip, step) alone is not doubly stochastic (`six_marginal_not_doublyStochastic`), against the necessity lemma; that this word alone separates needs the paper step that matched records have equal marginals. The `𝔈_reset` experiments (step, reset to `0`, step) and (reset to `0`, step) at horizon 2 together separate the six-state map from every reversible description (`six_not_statCond_reset`, `not_matches_of_not_statCond`). Minimal: horizon 2 (`six_matches_one`), one intervention (the passive word does not separate, `six_passive_matches`).
- No experiment in `𝔈_perm`, `𝔈_reset` or the passive family of finite horizon separates the hidden merge from a reversible description (`hidMerge_indistinguishable`).
- The `𝔈_perm` experiments (step, step) and (step, flip, step) at horizon 2 together separate `fc` from every reversible description (`statCond_not_sufficient`), although `fc` satisfies the stationarity condition at horizon 2. Minimal: horizon 2 (`fc_matches_one`).
- No reversible description with `|H'| ≤ 4` matches `fc` in `𝔈_reset` at horizon 2; whether a larger one does is open.
- The swap is a bijection and is matched by itself in every family.

The characterization question of P1 (plan §5): the necessity lemma is not the operative invariant. The stationarity condition is necessary for every carrier size and strictly stronger (the probe passes the lemma in every family, since its output ignores `x` and every intervened marginal is `J/2`, and fails stationarity). It is exact for passive experiments (`passive_iff`), and in every family it agrees with matching within `|H'| ≤ 4` on every enumerated member (`|H| ≤ 3`, `K ≤ 3`). It is not sufficient in `𝔈_perm` (`fc`), and the coupling invariant is a further necessary condition. The response-tree condition is sufficient in every family. The general characterization in `𝔈_perm` and `𝔈_reset` is undecided; the strongest proved necessary conditions are stationarity at every horizon and, at `|V| = 2`, horizon 2, `𝔈_perm`, the coupling invariant.

Conjecture (enumeration only): at `|V| = 2`, horizon 2, `𝔈_perm`, stationarity together with the coupling invariant is equivalent to a match. Support: exact agreement on all 46,916 full-support members with `|H| ≤ 3`, where stationarity alone already agrees, and on 20,000 sampled maps with `|H| = 4`; matches are searched only within `|H'| ≤ 4`.

P3 for the enumerated population: in each family the first horizon at which stationarity fails equals the first horizon with no match within `|H'| ≤ 4`, for every member. At horizon 1 every family has the same separating power (189,958 members; for the identity letter the condition at `K = 1` is the double stochasticity of `Γ_1`, paper). Interventions separate more members than passive experiments at horizon 2 (102,792 against 86,020), and fewer members pass every test to horizon 3 (27,198 against 40,266).

### 5.3 P2

- **Finite carriers, passive.** One bijection of `V × H` reproduces `F`'s passive statistics at every horizon iff `F` satisfies the stationarity condition at every horizon (`passive_all_horizons` with `record_passive_eq` and `matches_of_records_eq`; the converse by `statCond_of_matches`). Layer: kernel.
- **Finite carriers, interventions.** The response-tree condition at every depth gives one bijection for every word (`tree_all_horizons`); visible-factor updates, the hidden merge among them, are indistinguishable at every horizon in every family (`visible_factor_indistinguishable`). Whether stationarity at every horizon with the coupling-type invariants gives one bijection for every horizon is open. Layer: kernel for the stated implications.
- **Measurable carriers (paper).** The stationarity identity uses only that `z ↦ φ(τ_a z.1, z.2)` preserves the product of counting measure on `V` and the prior on `H'`. It therefore holds for every measure-preserving invertible `φ` of `V × H'` with a probability prior on `H'` common to all roots, so the probe and the six-state map are separated from those descriptions as well, by the same experiments. The Bernoulli shift matches the probe's rooted populations `Γ_t = J/2` at every `t`, but not its joint records.
- **Consequence for the menu (paper, from kernel parts).** If a bijection matches `F` passively at every horizon, then `Γ^F_t = Γ^φ_t` for every `t` (the record laws determine their last-step marginals); `φ` satisfies NR (`nr_of_bijective`), so `F` satisfies NR, hence FI∞ ∧ W4 (`fiInfty_w4_of_nr`). The hidden merge is matched in every family at every horizon and falsifies W2s and G. So agreement with a reversible description in `𝔈_perm`, `𝔈_reset` or the passive family at every horizon forces FI∞ ∧ W4 and no stronger menu condition. The countermodel fails Red; whether agreement in `𝔈_perm` or `𝔈_reset` together with Red forces G is open (§8). The first step is paper; the other two are kernel.

### 5.4 Unit verdict

In the stated forms, the cited observational input forces at most FI∞ ∧ W4; C5's surplus over FI∞ ∧ W4 is not forced by it.

Intervened statistics separate some irreversible updates that every passive statistic leaves indistinguishable (the six-state map), and some that pass the necessity lemma (the probe, `fc`). They never separate an update whose visible output is a bijective function of the visible input alone (the hidden merge), so no experiment in these families forces bijectivity on `V × H`. Nothing is claimed for coherent-level statistics, for interventions outside `𝔈_perm` and `𝔈_reset`, or for nature's dynamics. A kernel theorem certifies the implication, not the physical standing of E2, Red or the experiment families.

## 6. Physical reading

The stationarity condition is a test an experimenter can run with the uniform ensemble: prepare each root, apply a visible permutation, let one step act, and record; then prepare each observed value as a fresh root and run the rest of the word. A reversible description with the uniform prior predicts that the root-summed records of the first experiment equal the records of the second. An update that loses visible information (the probe forgets `x`; the six-state map merges two hidden values at one root) changes the ensemble after one step, and a later record detects it. A merge confined to the hidden sector leaves every visible record unchanged and is invisible to every experiment in these families. The separation depends on the uniform prior on the reversible side, which is the scope ledger (iii) cites (E1); under Main §3.4's comb, where the reversible description chooses its own prior and instruments, every finite `F` is indistinguishable at every finite horizon.

## 7. Classification (§A.31)

**NEW.** The plan treated marginal double stochasticity as the necessity side of P1 and the probe as a live test case. The operative invariant is the stationarity of the uniform measure under the joint record, which is strictly stronger, separates the probe passively at horizon 2, and is itself insufficient once interventions enter, because a bijection constrains how one hidden state responds to different interventions (the coupling invariant), which no single word's statistics show. Hidden assumption exposed: that "statistics" means rooted populations `Γ_t`. The plan's matching claims for the probe (the rotation bijection for `t < 2n`, the Bernoulli shift for every `t`) hold for `Γ_t` only; the experiments of plan §5 record the full trajectory, and the joint law separates the probe.

Pressure test of the favourable reading (that intervened statistics constrain reversibility). The separations need the reversible description to carry the uniform prior and to apply the same visible map; with its own prior and instruments (`𝔈_comb`) every separation disappears, and with the same maps the hidden merge is never separated. What the families force on the menu is FI∞ ∧ W4, the same as NR. This rests on the hidden merge, which fails Red. With Red the bound is not established: passively the six-state map holds it at FI∞ ∧ W4, but one intervention separates that map, and whether intervened agreement with Red forces G is open (§8).

Assumption-watch marker: a statement that a reversible description "matches" an irreversible update states whether it matches the rooted populations `Γ_t`, the passive trajectory law, or the intervened comb, and under which prior. The reversibility-consequences brief's one-step counting argument concerns `Γ_1`; Main §3.4 concerns the comb with a realization-chosen prior.

## 8. Open items

1. The general characterization of P1 in `𝔈_perm` and `𝔈_reset`; the conjecture of §5.2 at `|V| = 2`, horizon 2, `𝔈_perm`.
2. Whether a reversible description with `|H'| > 4` matches `fc` in `𝔈_reset` at horizon 2.
3. P2 with interventions: whether stationarity at every horizon with coupling-type invariants gives one bijection for every horizon.
4. A kernel form of E2 ⇒ NR (label A), and of the step "passive matching at every horizon ⇒ equal `Γ_t`" of §5.3.
5. The measurable-carrier part of P2 is paper.
6. Landing depends on REV-FR's and REV-MIN's integration (Standing). Any change to ledger item (iii) is a separate owner decision under §A.50 items 2 and 6; this record proposes none. Question for the owner: Main §1.2's empirical prong states that a hidden-sector merge whose successor configurations differ visibly breaks the double stochasticity of the marginalized process "at some step order". The six-state map (E2, Red, Rec, full support) keeps every passive marginal doubly stochastic (`six_map_eq`, `e1_of_e2`) and breaks double stochasticity only under the intervened order (step, flip, step) (`six_marginal_not_doublyStochastic`), so the sentence holds when its step orders include visible interventions, not for passive orders alone.
7. Whether agreement in `𝔈_perm` or `𝔈_reset` at every horizon, together with Red, forces G. The hidden merge, the countermodel of §5.3, fails Red. Discovery datum (exhaustive finite enumeration, not a theorem; matching is tested only through stationarity): among the full-support members with `|H| ≤ 3` that satisfy the stationarity condition for every `K ≤ 3`, in `𝔈_perm` and likewise in `𝔈_reset`, the 642 that satisfy Red are all bijective, and the 1,482 non-bijective ones all fail Red (a further 104 bijective members fail Red).

## 9. Deviations from the plan

- *Probe.* Plan §5 names the probe as passing the necessity lemma and as the live test case. It passes the lemma in every family but fails the stationarity condition at horizon 2 with the passive word, so it is separated exactly in every family; plan §3's matching statements for it hold for `Γ_t`, not for the joint records that plan §5's experiments include (§7).
- *Family definitions.* On `V = Fin 2`, `𝔈_perm` is the alphabet {identity, flip} (every permutation of `V`) and `𝔈_reset` is {identity, write `0`, write `1`}: the identity letter is included in both as the passive letter, and the writes are the constant maps. The flip is not in `𝔈_reset`.
- *Swap.* The plan's swap is read as `(x,h) ↦ (h,x)` on `Fin 2 × Fin 2`.
- *Two modules.* `InterventionNecessity.lean` (1040 lines) and `InterventionRealization.lean` (559 lines), in this record's `lean/` directory, importing REV-MIN's and REV-FR's modules by file.
- *Added results.* The stationarity condition, the response-tree sufficiency, the passive characterization, the all-horizon forms, the visible-factor theorem, the coupling invariant and `fc` go beyond the plan's named targets; they answer its characterization question.
- *Specialization controls.* The intervened statistics have no existing kernel statement; restriction to bijections is checked as `statCond_of_bijective` and enumeration control C1, and the passive conditions through `toForward` (`rootedMap_uniform_doublyStochastic`, `nr_of_bijective`).
- *Enumeration.* Columns N(K), T(K) and Coup, control C7, the `fc` lines, the `|H| = 4` sample and the tally by Red and G of full-support members stationary to `K = 3` (§8 item 7) are added to the plan's columns. `fc` was found with the reviewer's discovery scripts and then checked here; those scripts are not part of this record.
- *Stop rule.* P1's general characterization is undecided after this writer session; the stop rule's two-session limit is not reached. The strongest proved necessary conditions and the resolved test case are recorded (§5.2).

## 10. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #1741 comment 7465349404, #914 comment 7465349038 | authorization | provenance; quoted in Standing |
| #1741 comment 7465277643 | decision rule, targets, controls | support on `main` once this record lands: `PLAN.md` carries the plan's text |
| #1741 comments 7465023386, 7465056971, 7465079917, 7464460748 | cited by `PLAN.md` (directions) | provenance |
| REV-FR record, `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59`: `ForwardRootedRealization`, `forwardRootedMap` and `_toForward`, `_zero`, `ReturnsOnSupport`, `returnsOnSupport_toForward`, `fr1_support_return`, `supportReturnTime`, FR-3 | passive layer, specializations, `nr_of_bijective`, imported module | support off `main`: a gap until REV-FR lands; this record lands only with or after it |
| REV-MIN record, `research/rev-min-1741-20261206` at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`: `FIAt`, `FIInfty`, `W4`, `fiAt_of_w4`, `chain`, menu order | passive verdicts, `chain_e2K`, imported modules | support off `main`: a gap until REV-MIN lands; this record lands only with or after it |
| `OIBridge` modules imported through REV-FR and REV-MIN (`CausalReadback` and the rooted modules) | kernel dependencies | support on `main` |
| `papers/Main.md` §1.2, §3.4; the reversibility-consequences brief (`verification/programmes/oi-qm/reconstruction/three-plan-reviews-914-20261203/03-REVERSIBILITY-CONSEQUENCES-RESULT.md`, row R20b) | comparison statements (§6, §7) | support on `main` |
| Mathlib `v4.33.0` (`Mathlib.Analysis.Convex.DoublyStochasticMatrix`) | proof tools | pinned dependency |
