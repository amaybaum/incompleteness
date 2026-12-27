# REV-RED: does reducedness with intervened agreement force bijectivity? (#1741)

**Standing.** A research record on branch `research/rev-red-1741-20261207`, started at REV-OBS's head `cc82efdcbcba86034b88e9763451846feceb9b76` and landed on `main` with its predecessor and successor records by the REV-INTEG integration (#1741). It executes the unit plan `PLAN.md` (the plan text of #1741 comment 7474056604, posted 2026-12-07T06:38:42Z by `amaybaum`, without that comment's opening summary paragraphs and attribution footer) under the owner's decision recorded at #1741 comment 7474463363 (`amaybaum`, 2026-12-07T06:59:17Z) and #914 comment 7474462773 (`amaybaum`, 2026-12-07T06:59:15Z), answer "Execute (Recommended)": "Run as posted on a research branch from REV-OBS's head, Lean-first, one independent result review, no merge, no posit or Main change." No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. One independent non-author result review was made at `3a989f730c435a50a3a3f0800d817ba75c1d0119`, verdict ACCEPT WITH FIXES; its fixes 1–6 are applied at `2ac7986f765d852fc538364405b8f24c578d58f9`, and the review record is `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`).

**Support from REV-OBS, REV-MIN and REV-FR (§A.42 item 8).** This record imports REV-OBS's `InterventionNecessity.lean` and `InterventionRealization.lean` (among them `run`, `record`, `law`, `cnt`, `Matches`, `StatCond`, `tree`, `uniformReal`, Red, Rec, E2, `permτ`, `resetτ`, `idτ`, `statCond_of_matches`, `statCond_not_sufficient`, `fc`, `six`, `hidMerge`, `swapF`, `visible_sim`, `marg_id`, `normSq_one`) and, through them, REV-MIN's and REV-FR's modules (`fr3_full_support`, `ReturnsOnSupport`). All three rest on predecessor records: REV-OBS on `research/rev-obs-1741-20261206` at `cc82efdcbcba86034b88e9763451846feceb9b76`, REV-MIN on `research/rev-min-1741-20261206` at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`, REV-FR on `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59`. That support is on `main`: REV-OBS, REV-MIN and REV-FR land with this record in the REV-INTEG integration (#1741).

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a posit is kept only where observation forces it. REV-OBS left one route by which the cited input could still force bijectivity (G): intervened agreement together with Red (its §8 item 7). This unit decides that route. It does not decide whether ledger item (iii) is kept.

**Base.** `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`, with REV-FR's, REV-MIN's and REV-OBS's records at the commits above.

**Files.**

| File | Content |
|-|-|
| `lean/ReducedAgreement.lean` | L1 transient-merge sufficiency; L2 countermodel `fr`; L3 one-step condition; L4 response-tree characterization, refinement bound, tree-separation from Red; controls |
| `lean/ReducedAgreement.out` | compiler output of the recipe (axiom lines) |
| `comp/red_enum.py`, `comp/red_enum.out` | exact enumeration (controls R1–R5, L3, L4s, CS, named models) and its output |
| `comp/red_sweep.c` | C helper for the 8^8 sweep at `|H| = 4`, compiled and run by `red_enum.py` |
| `PLAN.md` | the executed plan |
| `RESULT.md` | this record |

## 1. Recipe

Lean, from `verification/lean-mathlib`, with the pinned Mathlib (`v4.33.0`) and the imported `OIBridge` modules built as in REV-MIN's recipe. REV-OBS's recipe, extended by one file; the six files lie outside the Lake project, so CI does not build them:

```
OUT=$(mktemp -d)
B=../programmes/oi-qm/reversibility
FR=$B/rev-fr-1741-20261206
RM=$B/rev-min-1741-20261206/lean
RO=$B/rev-obs-1741-20261206/lean
RR=$B/rev-red-1741-20261207/lean
for f in "$FR ForwardRootedReturn" "$RM ForwardChannel" "$RM ForwardOrder" \
         "$RO InterventionNecessity" "$RO InterventionRealization" "$RR ReducedAgreement"; do
  set -- $f
  lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R $1 -o $OUT/$2.olean $1/$2.lean"
done
```

Expected: exit status 0 for each; no error and no warning; the outputs of `InterventionNecessity` and `InterventionRealization` equal to REV-OBS's `.out` files and that of `ReducedAgreement` equal to `lean/ReducedAgreement.out`; no `sorry`, `admit`, `native_decide` or `axiom` declaration in `ReducedAgreement.lean`; every `#print axioms` line within `propext`, `Classical.choice`, `Quot.sound`.

Exact enumeration, from `comp/` (needs a C compiler as `cc`):

```
python3 -I red_enum.py
```

Expected: exit status 0 and output equal to `comp/red_enum.out`, whose last line reads `VERDICT: every control holds; controls green`.

**Outcome.** All six files: exit status 0, no error, no warning; REV-OBS's two outputs are reproduced byte for byte. `ReducedAgreement.lean` has 817 lines and 60 `#print axioms` lines: 51 read `[propext, Classical.choice, Quot.sound]`, 3 `[propext, Quot.sound]`, 3 `[propext]`, 1 (`tree_eq_of_merge`) `[Quot.sound]`, and 2 (`pt_stable`, `run_replicate`) report no axioms. `decide` is used only on finite statements about the named models on `Fin 2 × Fin 3`, `Fin 2 × Fin 4` and `Fin 2 × Fin 2`. The enumeration took 4 min 40 s, of which the C sweep about 53 s.

SHA-256:

```
ba507dce14334dc26188f16778462bbd8ad971b8724f51c25972e75954a31813  PLAN.md
b10de113276c58931ed46508b5cee2260b77e0d83c5588c70b938b6177a9357d  lean/ReducedAgreement.lean
ae21219721182446b44f277da45337d21a900f395e20381236103d282197c21c  lean/ReducedAgreement.out
fbd9b9f39eef6f4a48200d8a127f0180099f05295878b4c2c67731c9732a5bbb  comp/red_enum.py
abed44b4f7498972533eedffd971aa714276d209b2bee9e6e2c9ec5e2629b348  comp/red_sweep.c
f01659d8236c7450a8801418e73ccf80983fd91ec791d1af3a3824871b97e1e6  comp/red_enum.out
```

## 2. Setting

As REV-OBS §2: finite `V`, `H`, an update `F` of `V × H`, the uniform prior on `H`, an alphabet acting on the visible coordinate by `τ`; `Matches F φ τ K` is equality of the record laws of `F` and of a bijection `φ` of a finite `V × H'` (uniform prior on `H'`) for every word of length at most `K`, every root and every record. Families `𝔈_perm`, `𝔈_reset` and passive as there. Red: distinct hidden values have different passive visible trajectories from some root. G: `F` is bijective.

- **TM** (transient merge), for a finite `H_E ⊆ H`: `H_E` is nonempty; the image of `F` is `V × H_E`; `F` is injective on `V × H_E`; and for every root `x`, letter `a` and state `z'`, `|H_E| · #{h ∈ H : F(τ_a x, h) = z'} = |H| · #{h ∈ H_E : F(τ_a x, h) = z'}` (the one-step state law from the uniform prior on `H` equals that from the uniform prior on `H_E`).
- **S1** (one-step condition): for every visible `y`, letter `b` and state `z'`, `#{z : (F z).1 = y ∧ F(τ_b y, (F z).2) = z'} = #{h : F(τ_b y, h) = z'}`.
- **TreeStat** at depth `d`: the depth-`d` response trees (`tree`, the visible value after every word of length at most `d`) of `F z` and of `z` are equidistributed over `V × H`. **TreeSep** at depth `d`: distinct states have distinct depth-`d` response trees.

`fr` on `Fin 2 × Fin 4`: `(0,0),(0,3) ↦ (0,2)`, `(0,1),(0,2) ↦ (1,2)`, `(1,0),(1,1) ↦ (1,0)`, `(1,2),(1,3) ↦ (0,0)`. Its image is `Fin 2 × {0, 2}`, on which it is the bijection `(0,0) → (0,2) → (1,2) → (0,0)`, `(1,0) → (1,0)`.

## 3. Results

Layer: kernel-checked for every row (finite carriers).

| Statement | Hypotheses | Kernel theorem |
|-|-|-|
| L1: the restriction of `F` to `V × H_E` is a bijection that reproduces `F`'s record laws for every word | finite `V`, `H`; any `τ`; TM | `matches_of_transient` (`restrPerm`, `restr_bijective`, `record_restr`) |
| L2: `fr` satisfies Red, Rec, E2, full support, ¬G, ¬W2s, TM with `H_E = {0, 2}` in `𝔈_perm`, `𝔈_reset` and passive, TreeSep at depth 8 in `𝔈_perm` and `𝔈_reset`, and is matched by its restriction (`|H'| = 2`) at every horizon in all three families | — | `fr_reduced_agreement` (`fr_facts`, `fr_e2`, `fr_tm_perm`, `fr_tm_reset`, `fr_tm_passive`, `fr_treeSep_perm`, `fr_treeSep_reset`, `fr_matches`) |
| L2: Red with agreement with one uniform-prior bijection at every horizon in the three families does not imply G on `Fin 2 × Fin 4` | — | `not_red_matches_imp_bijective` |
| L2, horizon-dependent bijection, `𝔈_perm` | — | `not_red_forall_exists_matches_imp_bijective` |
| L3: S1 ⇒ `StatCond` at every horizon | any `τ`; finite `V`, `H` | `statCond_all_of_oneStep` |
| L3: `fc` satisfies S1 in the three families, hence `StatCond` at every horizon in each; Red; ¬G; no uniform-prior bijection of any finite nonempty `Fin 2 × H'` matches it in `𝔈_perm` at horizon 2 | — | `fc_s1`, `fc_red`, `statCond_all_not_sufficient` |
| L4 (⇒): a bijection satisfies TreeStat at every depth | any `τ`, `d` | `treeStat_of_bijective`, `treeStat_of_bijective'` |
| L4 (⇐): TreeSep ∧ TreeStat ⇒ G | finite `V`, `H`; any `τ`, `d` | `bijective_of_treeStat_treeSep` |
| L4: under TreeSep, G ⟺ TreeStat | finite `V`, `H`; any `τ`, `d` | `bijective_iff_treeStat` ((⇒) `treeStat_of_bijective'`, (⇐) `bijective_of_treeStat_treeSep`) |
| Refinement bound: passive visible trajectories that agree up to time `|V × H| − 1` agree at every time | finite `V`, `H` | `pt_all_of_card` (`exists_stable`, `stable_of_count_eq`, `pt_stable`) |
| Tree-separation from Red: Red, a letter acting as the identity, and every visible value reaching every other by one letter ⇒ TreeSep at depth `|V| · |H|` | finite `V`, `H` nonempty | `treeSep_of_red`; applied to `fr` in `𝔈_perm`: `fr_treeSep_of_red` |

E2 for `fr` uses `U = [[1+i, 1+i], [−1+i, 1−i]] / 2`, a unitary with `U³ = −1` and every entry of `U` and `U²` of squared modulus `1/2` (`frU_unitary`, `frU_cube`, `frU_normSq`), against `Γ_t = J/2` for `t ≢ 0 (mod 3)` and `Γ_t = 1` otherwise, obtained through the bijective partner `frP` with the same visible trajectories (`fr_visible_eq`, `frP_three`).

## 4. Controls

### 4.1 Kernel controls (plan §7)

| Control | Kernel theorem | Result |
|-|-|-|
| L1 specialization: a bijection satisfies TM with `H_E = H`, and the restriction is `F` | `tm_of_bijective`, `restr_univ`, `swap_tm` | holds |
| TM fails on `fc` and on the six-state map, for every `H_E` and every alphabet | `fc_not_tm`, `six_not_tm` | holds |
| Countercontrol: `fc` unmatched at `K = 2` in `𝔈_perm` | `statCond_not_sufficient` (REV-OBS) | holds |
| The swap satisfies TreeStat and TreeSep at depth 8 (`𝔈_perm`) | `swap_tree` | holds |
| The hidden merge satisfies TreeStat at every depth and fails TreeSep and G | `hidMerge_tree` | holds |
| `fr` fails TreeStat at depth 8 in `𝔈_perm` and `𝔈_reset`, so it does not contradict L4 (⇐) | `fr_not_treeStat` | holds |
| The six-state map (Red) and `fr` (Red) fail TreeSep passively at every depth | `six_fr_not_treeSep_passive`, `six_red` | holds |

No REV-OBS, REV-MIN or REV-FR statement is contradicted: no imported declaration is changed, and REV-OBS's outputs are reproduced byte for byte.

### 4.2 Exact enumeration

`comp/red_enum.py` computes every quantity from the map definitions in integer and `fractions.Fraction` arithmetic; `comp/red_sweep.c` sweeps all 8^8 maps of `Fin 2 × Fin 4` in integer arithmetic, and every table hit it reports as a match is confirmed by recomputing the stored bijection's statistics and comparing them exactly. Output (exit status 0), selected lines:

```
R1 perm: |H|<=3, S=H, N(K) for K<=3, by (Red, G): [((False, False), 1482), ((False, True), 104), ((True, False), 0), ((True, True), 642)]
R1 reset: |H|<=3, S=H, N(K) for K<=3, by (Red, G): [((False, False), 1482), ((False, True), 104), ((True, False), 0), ((True, True), 642)]
R3 TM members built, |H|=4, by |H_E|: [(1, 8), (2, 576), (4, 40320)]
R3 non-bijective TM members matched by the restriction for words of length <= 5 in perm, reset, passive: 594
R3 non-bijective TM members by (|H|, Red): [((2, False), 4), ((3, False), 6), ((4, False), 392), ((4, True), 192)]
R3 fr matched by its restriction (|H'| = 2) for every word of length <= 12 in perm, reset, passive: True
R3 |H|=6 TM members built, by (|H_E|, Red, G): [((2, False, False), 12960), ((3, False, False), 414720), ((3, True, False), 103680)]
C sweep: N(1) and N(2) in E_perm 421376
C sweep: candidates (N(1), N(2), Red, not G, Coup) 191856
C sweep: candidates matched within |H'|<=4, E_perm, K=3: 11136 (least |H'| 1..4: 0 192 0 10944; with TM 192)
C sweep: candidates matched within |H'|<=4, E_perm, K=4: 192 (least |H'| 1..4: 0 192 0 0; with TM 192)
C sweep: candidates matched within |H'|<=4, E_perm, K=5: 192 (least |H'| 1..4: 0 192 0 0; with TM 192)
C sweep: TM members 40904 (|H_E| = 1..4: 8 576 0 40320)
C sweep: TM candidates 192; TM candidates matched at K=5 in both families 192
C sweep: E_perm: TreeSep and TreeStat at depth 8 37440; of them not bijective 0
C sweep: Red maps 10441728; Red maps not tree-separated at depth 8: E_perm 0, E_reset 0
C sweep: matched candidates failing the stationarity condition at the matched horizon 0
CS sample of 167772 maps (seed 1): mismatches 0
R1=pass
R2=pass
R3=pass
R4=pass
R5=pass
L3=pass
L4s=pass
CS=pass
NM fr=pass
NM fc=pass
NM six_state=pass
NM swap=pass
NM hidden_merge=pass
VERDICT: every control holds; controls green
```

The `𝔈_reset` lines of the C sweep equal the `𝔈_perm` lines. R1 reproduces REV-OBS's tally (642, 1,482, 104) in both families. The plan §3 counts are reproduced: 421,376 maps satisfy the stationarity condition at `K ≤ 2` in `𝔈_perm`; 191,856 of them are Red, ¬G and satisfy the coupling condition; of these all are matched within `|H'| ≤ 4` at `K = 2`, 11,136 at `K = 3`, and 192 at `K = 4` and `K = 5`, in both families; the 192 are exactly the TM members among them, each with least matching `|H'| = 2`. Layer: exhaustive exact finite computation (`|H| ≤ 4`; `|H| = 6` for the constructed TM members); the matching counts are within `|H'| ≤ 4`.

## 5. Verdicts (generated from §3 and §4)

Decision rule (`PLAN.md` §8). Measured: exit status 0 for all six files; every axiom line within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`; the controls of §4.1 hold; the enumeration exits 0 with every control green. The controls are green.

- **L1 ∧ L2 proved.** In `𝔈_perm`, `𝔈_reset` and the passive family, agreement with a uniform-prior reversible description at every horizon, with Red, Rec and full support, does not force bijectivity (`fr` on `Fin 2 × Fin 4`). With REV-OBS §5.3 (one step paper), it forces FI∞ ∧ W4 and no stronger menu condition. Layers of the second sentence: the step from agreement at every horizon to equal `Γ_t` is paper (REV-OBS §5.3); NR of the bijection and NR ⇒ FI∞ ∧ W4 are kernel (REV-OBS, REV-MIN); "no stronger" is `fr`'s ¬W2s and ¬G (`fr_facts`, kernel) with REV-MIN's menu order.
- **L2's matching kernel-closed.** The enumeration-only template of plan §8 is not used: `fr`'s agreement at every horizon is a kernel theorem (`fr_matches`). The enumeration confirms it independently for every word of length at most 12 in the three families (R3).
- **L3 proved.** The stationarity condition at every horizon, in every family, does not imply agreement at horizon 2 in `𝔈_perm` (`fc`, Red, ¬G). That Red with stationarity at every horizon does not force bijectivity follows from L2 with `statCond_of_matches` (and directly from `statCond_all_not_sufficient`, since `fc` is Red and not bijective).
- **L4, both witnesses.** Under tree-separation, bijectivity is equivalent to response-tree stationarity ((⇒) `treeStat_of_bijective'`, (⇐) `bijective_of_treeStat_treeSep`).
- **Q forced.** Its condition (the countermodel collapses and a proof of Red ∧ agreement ⇒ G closes) is not met: the countermodel is kernel-checked. The forcing statement is not rendered (§9).
- **L5** (horizon bound) is not attempted; the Paz bound `|V|(|H| + |H'|) = 12` is context for R3's horizon and is used in no verdict.

Answer to the plan's question, in its scope (finite carriers, full support, uniform prior on both sides, the three families): Red with agreement with a uniform-prior bijection at every horizon does not force G; Red with the stationarity condition at every horizon does not force G.

## 6. What Lean exposed

1. **An identity letter is needed for `treeSep_of_red`.** Red speaks of passive trajectories; to reach them inside an intervened word after the first letter has moved the visible value to Red's root, the proof continues with a letter acting as the identity. The plan's statement names only visible transitivity. The kernel theorem carries the identity letter as a hypothesis (`he`); the statement without it is not decided here. Letter `0` acts as the identity in both `𝔈_perm` and `𝔈_reset`, so the added hypothesis holds in both intervened families; no verdict uses `treeSep_of_red` (`fr`'s tree-separation is `treeSep_of_words`).
2. **L1 uses less than TM.** The proof of `matches_of_transient` uses that `H_E` is nonempty, that the image lies in `V × H_E`, injectivity on `V × H_E`, and the law condition. The clause that every point of `V × H_E` is in the image is not used. TM is kept as the plan defines it.
3. **The refinement bound is depth `|V × H| − 1`.** `pt_all_of_card` shows that passive trajectories agreeing up to time `|V × H| − 1` agree at every time (number of distinct trajectory prefixes strictly increases until it stabilizes, and is at most `|V × H|`). The tree depth used by `treeSep_of_red` is at most `|V × H| − 1`; it is stated at `|V| · |H|` as planned.
4. **The gap between separation and bijectivity is response-tree stationarity.** `fr` is tree-separated in `𝔈_perm` and `𝔈_reset` already by words of length at most 1, and every hidden distinction is visible at the first step from one root or the other; it is matched at every horizon and fails TreeStat. So agreement at every horizon does not imply TreeStat, and tree-separation (every state, transient ones included, has its own response tree) does not close the gap.
5. **A size bound for Red transient merges (paper, from the definitions).** Under TM every state after one step lies in `V × H_E`, so the passive trajectory of `(x, h)` is fixed by `F(x, h)`, which takes at most `|H_E|` values for each root (the law condition at the identity letter makes the values of `F(x, ·)` on `H` those on `H_E`). Red makes `h ↦ (F(x, h))_x` injective, so Red ∧ TM ⇒ `|H| ≤ |H_E|^{|V|}`. The enumeration agrees: at `|H| = 6` no TM member with `|H_E| = 2` is Red (`6 > 2²`), while 103,680 with `|H_E| = 3` are.

## 7. Classification (§A.31)

**NEW.** REV-OBS §8 item 7 left open whether intervened agreement together with Red forces G. It does not, by a kernel countermodel, and the mechanism is general (L1): a transient merge whose image is a product `V × H_E`, on which `F` is a bijection, with balanced one-step weights, is indistinguishable at every horizon from its restriction in every family in which it satisfies TM (passive TM implies TM for every alphabet). Hidden assumption exposed, suggested by REV-OBS's 642-member datum at |H| ≤ 3: that reducedness, which requires every prepared hidden distinction to be visibly expressed, excludes a redundant hidden carrier. Red constrains whether distinctions are expressed, not whether they persist; `fr` expresses every distinction at the first step and then contracts onto a carrier of half the size.

Pressure test of the reading that removes this route to G. (a) `|H| = 4` artifact, `|H_E|` forced to 2: no; TM members built at `|H| = 6` include 103,680 Red ones with `|H_E| = 3`. (b) Exploiting Red's restriction to initial distinctions: `fr` also satisfies TreeSep at depth 8 in `𝔈_perm` and `𝔈_reset`, so every state has its own response tree. (c) Finite horizon: the agreement is a kernel theorem at every horizon, with one bijection for all horizons and all three families. (d) Prior: the matching description carries the uniform prior on its own carrier and the same visible maps, the scope that ledger item (iii) cites.

Comparison (no Main change proposed): Main §1.2's Remark restricts the removability prong to the eventual image and asks for a measure-preserving correspondence for its statistics. Under TM the image is the eventual image and the law condition is a sufficient form of that correspondence; with full support, requiring every prepared state to lie in the image gives G on a finite carrier.

Assumption-watch marker: a statement that reducedness or Red forces a minimal or bijective carrier states whether it concerns the expression of distinctions or their persistence; Red bounds `|H|` by `|H_E|^{|V|}` under TM, not by `|H_E|` (§6 item 5, paper).

## 8. Open items

1. Whether minimality of the carrier among matching descriptions, with agreement at every horizon, forces G. `fr` is matched with `|H'| = 2 < 4`. Discovery datum (exhaustive finite computation, within `|H'| ≤ 4`): at `|H| = 4` every candidate matched at `K = 5` has least matching `|H'| = 2`.
2. Whether TM is necessary for agreement at every horizon of a non-bijective Red map. Discovery datum: at `|H| = 4` the 192 candidates matched at `K = 4` and `K = 5` within `|H'| ≤ 4` are exactly the TM candidates.
3. `treeSep_of_red` without an identity letter (§6 item 1).
4. L5, the horizon bound `Matches` at `K ≥ |V|(|H| + |H'|)` ⇒ `Matches` at every `K`, is not attempted.
5. REV-OBS §8 items 1–6 are unchanged by this record; item 7 is answered by §5.
6. Landing depends on REV-FR's, REV-MIN's and REV-OBS's integration (Standing). Any change to ledger item (iii) is a separate owner decision under §A.50 items 2 and 6; this record proposes none.

## 9. Discrepancies with the plan

- *Q-forced template.* Plan §8's last bullet reads "if the countermodel collapses and a proof … closes, the text is 'forces bijectivity …'. Otherwise the result is Undecided." Its condition is not met. Read literally, "otherwise" would label the result Undecided although the L1 ∧ L2 bullet fires with a negative verdict. The record renders the L1 ∧ L2 verdict and does not render the forcing statement; it does not apply the label Undecided to Q.
- *`treeSep_of_red`.* Proved with an added hypothesis, a letter acting as the identity (§6 item 1); the plan's statement without it is open (§8 item 3).
- *TM clauses.* TM is defined with all of the plan's clauses; L1 does not use the image-covering clause (§6 item 2).
- *Six-state map, passive.* Plan §6 names a `decide` check of the failure of TreeSep at depth 6; it is proved at every depth from the merge `six (0,0) = six (0,1)` (`six_fr_not_treeSep_passive`), together with the same for `fr`.
- *`fr` tree-separation at depth 8.* Checked by `decide` on witness words of length at most 1 and lifted to depth 8 by the length bound (`treeSep_of_words`).
- *¬W2s.* Obtained from ¬G (by `decide`) through REV-FR's `fr3_full_support`, as REV-OBS does for the six-state map.
- *S1's image count.* The plan's parenthesis (the image has `|H|` points over each `y`) is proved inside `statCond_all_of_oneStep` (the empty-word case), not as a separate lemma.
- *Added results.* The refinement bound (`pt_all_of_card`), `bijective_iff_treeStat`, `not_red_forall_exists_matches_imp_bijective`, `fr_treeSep_of_red` and the controls `fc_not_tm`, `six_not_tm` for every alphabet go beyond the named targets.
- *Enumeration.* R3 checks matching of the non-bijective TM members by comparison with their restriction (`|H'| = |H_E|`); bijective TM members are covered by R2 (`H_E = H`, the restriction is `F`). R4 at `|H| = 4` is checked in the C sweep, on the candidates matched at `K = 2..5`. R5 uses depth `|V| · |H|`. The C helper's agreement with Python is checked on a seeded 1% sample (167,772 maps) for the per-map predicates; its matching lookups are confirmed exactly by recomputation, not against Python. Controls L3 (S1 ⇒ `StatCond` for `|H| ≤ 3`) and L4s (Red ⇒ TreeSep at depth `|V| · |H|`, in `𝔈_perm` and `𝔈_reset`) and the `fr` E2 check for `t ≤ 12` are added.

## 10. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #1741 comment 7474463363, #914 comment 7474462773 | authorization | provenance; quoted in Standing |
| #1741 comment 7474056604 | decision rule, targets, controls | support on `main` once this record lands: `PLAN.md` carries the plan's text |
| #1741 comment 7472495439, #914 comments 7461487579, 7465078572, 7465392532 | cited by `PLAN.md` (directions, planning) | provenance |
| Exploratory probes of `PLAN.md` §3 | discovery | provenance; every §3 count used here is re-derived by `comp/red_enum.py` |
| REV-OBS record, `research/rev-obs-1741-20261206` at `cc82efdcbcba86034b88e9763451846feceb9b76`: `Matches`, `StatCond`, `statCond_of_matches`, `statCond_not_sufficient`, `tree`, `uniformReal`, Red, Rec, E2, the families, `fc`, `six`, `hidMerge`, `swapF`, `visible_sim`, `marg_id`, `normSq_one`; its §5.3 menu consequence; its R1 tally | imported module, L2 menu verdict, R1 | support off `main`: a gap until REV-OBS lands; this record lands only with or after it |
| REV-MIN record, `research/rev-min-1741-20261206` at `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`: menu order, `FIInfty`, `W4` | menu verdict, imported modules | support off `main`: a gap until REV-MIN lands |
| REV-FR record, `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59`: `ReturnsOnSupport`, `fr3_full_support` | ¬W2s for `fr`, imported module | support off `main`: a gap until REV-FR lands |
| `OIBridge` modules imported through REV-FR and REV-MIN | kernel dependencies | support on `main` |
| `papers/Main.md` §1.2, §3.4 (at `2f8544bbd283031068d58b85402967915ad7ea9e`) | comparison (§7) | support on `main` |
| Paz, *Introduction to Probabilistic Automata* (1971); Tzeng, SIAM J. Comput. 21 (1992); Moore, "Gedanken-experiments on sequential machines" (1956) | context for R3's horizon and the refinement bound (proved here in the kernel) | external literature |
| Mathlib `v4.33.0` | proof tools | pinned dependency |
