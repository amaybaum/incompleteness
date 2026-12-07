# L4 unit plan REV-RED: does reducedness with intervened agreement force bijectivity? (#1741)

Planning only (owner, #914 comment 7461487579). Base read: REV-OBS head `cc82efdcbcba86034b88e9763451846feceb9b76`; `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`. No manuscript, posit-ledger, `OIBridge`, census or `AGENTS.md` change; Main §1.2's pending owner question is not touched.

## 1. Goal link (§A.47)

Serves #1741 and §A.29's rule that a posit is kept only where observation forces it. REV-OBS left one route by which the cited input could still force bijectivity (G): intervened agreement together with Red (its §8 item 7). This unit decides that route. It does not decide whether ledger item (iii) is kept.

## 2. Question, and the population check

Setting, families 𝔈_perm, 𝔈_reset, passive, `Matches`, `StatCond`, Red and Rec as in REV-OBS §2 and its plan §2. **Q:** on finite carriers with full support, does Red with agreement with a uniform-prior bijection at every horizon force G? Secondary: does Red with `StatCond` at every horizon force G?

The six-state map (`Fin 2 × Fin 3`) is absent from the 642/1,482 tally because it fails `StatCond` at `K = 2` in both families (`six_not_statCond_perm`, `six_not_statCond_reset`).

## 3. Exploratory probes (not evidence)

Exact arithmetic, REV-OBS's definitions, `|V| = 2`.

- **`fc`** (REV-OBS's coupling countermodel, `Fin 2 × Fin 4`) satisfies Red, Rec, E2, full support, ¬G and the one-step condition S1 of L3, hence `StatCond` at every horizon (checked for `K ≤ 6` in all three families); the 642 datum does not extend to |H| = 4.
- **Exhaustive |H| = 4, 𝔈_perm** (all 8^8 maps, C helper): 421,376 satisfy `StatCond` at `K ≤ 2`; 191,856 of them are Red, ¬G and satisfy the coupling condition. Matched within |H'| ≤ 4: all at `K = 2`, 11,136 at `K = 3`, 192 at `K = 4` and `K = 5`, in 𝔈_perm and 𝔈_reset. All 192 satisfy Rec, E2, FI∞, W4, ¬W2s, ¬G, each is matched by a bijection with |H'| = 2, and they are exactly the members satisfying condition TM below. Example `fr`: `(0,0),(0,3) ↦ (0,2)`, `(0,1),(0,2) ↦ (1,2)`, `(1,0),(1,1) ↦ (1,0)`, `(1,2),(1,3) ↦ (0,0)`.
- **TM (transient merge):** the image `E = F(V × H)` is `V × H_E`, `F` restricted to `E` is a bijection, and for every root and letter the one-step state law from the uniform prior on `H` equals that from the uniform prior on `H_E`. Then `F|_E` matches `F` for every word (L1).

The probes point to a negative answer to Q.

## 4. What is known (§A.19)

- Main §1.2 Remark: the removability prong restricts to the eventual image `E`. Its counting measure "need not reproduce the uniform-prior statistics" without "a separately verified measure-preserving correspondence". Under TM the image `F(V × H)` is the eventual image (F is a bijection on it), and TM is a sufficient form of that correspondence. With full support, requiring every prepared state to lie in `E` gives `E = V × H`, which on a finite carrier is G. Recorded for comparison; no Main change is proposed.
- REV-OBS: necessity (`statCond_of_matches`), coupling invariant, `tree_all_horizons`, `visible_factor_indistinguishable`, and §5.3's menu consequence (agreement at every horizon forces FI∞ ∧ W4; one step is paper). REV-MIN: menu order. REV-FR: FR-1.
- Literature: per-word agreement is equivalence of stochastic sequential machines (Paz, *Introduction to Probabilistic Automata*, 1971; Tzeng, SIAM J. Comput. 21, 1992); agreement up to length |V|(|H|+|H'|) gives agreement on all inputs. No source treats Red with intervened agreement.

## 5. Hypotheses and ledger

No premise is added or weakened. Red (physical property: prepared hidden distinctions are visibly expressed at some root) is consistent, a minimality convention rather than a mechanism, without empirical support, and not Main's prong. TM, S1 and tree-separation are theorem conditions only.

## 6. Lean targets

The module is `lean/ReducedAgreement.lean`. It imports REV-OBS's two modules. Each displayed equivalence names a witness for each direction (§A.34).

- **L1 (sufficiency, general):** `matches_of_transient`. Inputs: any finite `V`, `H`, any `τ : A → V → V`, `H_E ⊆ H` nonempty, and `F` satisfying TM. Then `F|_E` as `Equiv.Perm (V × H_E)` gives `Matches` at every `K`. One direction only.
- **L2 (impossibility of the implication):** `fr`, with Red, Rec, E2, full support, ¬G and ¬W2s by `decide` (Red on explicit `(x, t)` witnesses), and TM in 𝔈_perm, 𝔈_reset and passive, and `TreeSep` at depth 8 in 𝔈_perm and 𝔈_reset, by `decide`. From these, `not_red_matches_imp_bijective`: Red ∧ (∃ φ, ∀ K, Matches F φ τ K) ⇏ G (hence also the ∀ K ∃ φ form).
- **L3:** S1, in counts: for each visible `y`, letter `b` and state `z'`, the number of `z` with `(F z).1 = y` and `F(τ_b y, (F z).2) = z'` equals the number of `h` with `F(τ_b y, h) = z'` (so the image has `|H|` points over each `y`). `statCond_all_of_oneStep` (S1 ⇒ `StatCond` at every `K`, any `τ`); `fc` satisfies S1, Red and ¬G.
- **L4 (both directions):** `TreeStat` is equality of the response-tree laws (depth `d`, alphabet `τ`) of `F z` and `z` under the uniform measure. `TreeSep` says distinct points have distinct trees.
  - (⇒) `treeStat_of_bijective`.
  - (⇐) `bijective_of_treeStat_treeSep`.
  - Supply: `treeSep_of_red`, Red ∧ visibly transitive alphabet (every `x` reaches every `x'` by one letter) ⇒ `TreeSep` at depth `|V|·|H|` (refinement bound; Moore, "Gedanken-experiments on sequential machines", 1956).
  - The hidden merge satisfies `TreeStat` and ¬G, so `TreeSep` cannot be dropped. Transitivity cannot be dropped: in the passive family the six-state map is Red and fails `TreeSep` at depth 6 (`decide`; a control in §7).
- **L5 (optional, stretch):** the horizon bound, `Matches` at `K ≥ |V|(|H| + |H'|)` ⇒ `Matches` at every `K`, over ℚ-span stabilization. If open, it is cited as context and used in no verdict.

## 7. Controls and countercontrols

These are `decide`-checkable on named finite models unless stated, and each has a case that can fail.

- **L1 specialization:** for bijective `F`, with `H_E = H`, L1 returns `F`. TM fails on `fc` (its image is not a product) and on the six-state map, so L1 does not cover the REV-OBS separations. Countercontrol: `fc` is unmatched at `K = 2` (`statCond_not_sufficient`).
- **L4:** the swap satisfies `TreeStat` and `TreeSep`. The hidden merge satisfies `TreeStat` and fails `TreeSep`. `fr` fails `TreeStat`, so it does not contradict (⇐). The six-state map fails `TreeSep` passively.
- **Enumeration** (`comp/red_enum.py`, independent of the kernel, |V| = 2, |H| ≤ 4, 𝔈_perm and 𝔈_reset):
  - R1 replays REV-OBS's |H| ≤ 3 tallies (642/1,482/104).
  - R2: every bijective member satisfies TM with `H_E = H`, and `TreeStat`.
  - R3: every TM member is matched within |H'| ≤ 4 for `K ≤ 5`, and `fr` to `K ≤ 12` (the Paz bound |V|(|H|+|H'|), context only).
  - R4: every matched member satisfies `StatCond`.
  - R5: `TreeSep` ∧ `TreeStat` ⇒ G on every member.
  - It also reports the |H| = 4 counts of §3.

  A C helper may run the 8^8 sweep if it agrees with Python on a seeded 1% sample. Any failure, or a contradicted REV-OBS, REV-MIN or REV-FR statement, halts.

## 8. Decision rule and verdict templates

Kernel verdicts read the build exit status and `#print axioms` within `propext`, `Classical.choice`, `Quot.sound`, with no `sorry` or `native_decide`, over green controls. Text is generated from what is measured.

- **L1 ∧ L2 proved:** "In 𝔈_perm, 𝔈_reset and the passive family, agreement with a uniform-prior reversible description at every horizon, with Red, Rec and full support, does not force bijectivity (`fr` on `Fin 2 × Fin 4`). With REV-OBS §5.3 (one step paper), it forces FI∞ ∧ W4 and no stronger menu condition."
- **L2's matching not kernel-closed:** "`fr|_E` (|H'| = 2) has `fr`'s record laws for every word of length at most 12 in 𝔈_perm, 𝔈_reset and the passive family (exact enumeration); agreement at every horizon is not kernel-checked." This is never read as indistinguishability.
- **L3 proved:** "The stationarity condition at every horizon, in every family, does not imply agreement at horizon 2 in 𝔈_perm (`fc`, Red, ¬G)." That Red with stationarity at every horizon does not force bijectivity follows from L2 with `statCond_of_matches`.
- **L4:** with both witnesses, "Under tree-separation, bijectivity is equivalent to response-tree stationarity". With only (⇐), "tree-separation and response-tree stationarity imply bijectivity".
- **Q forced:** if the countermodel collapses and a proof of Red ∧ agreement ⇒ G closes, the text is "forces bijectivity on finite carriers with full support, under Red". Otherwise the result is Undecided.

A favourable reading gets maximum skepticism (§A.31). TM may hold only because |H| = 4 forces |H_E| = 2, so R3 also builds TM members at |H| = 6 by construction (|H_E| = 2 and 3) and reports how many are Red.

## 9. Record and branch

Record: `verification/programmes/oi-qm/reversibility/rev-red-1741-20261207/` with `PLAN.md`, `RESULT.md`, and `lean/ReducedAgreement.lean` and `comp/red_enum.py` each with `.out` (plus any C helper), on branch `research/rev-red-1741-20261207` from `cc82efdc`, under REV-OBS's recipe extended by one file.

## 10. Off-`main` trace (§A.42 item 8)

- REV-OBS (`cc82efdc`: `StatCond`, `Matches`, `tree`, the coupling invariant, `fc`, the six-state lemmas) and, through it, REV-MIN (`98fe7c7e`) and REV-FR (`6944afc7`) are support off `main`. This record lands only with or after all three, each by its own owner integration decision.
- Main §1.2 and §3.4 (at `2f8544bb`) are support on `main`. #1741 comment 7472495439, #914 comments 7461487579, 7465078572 and 7465392532, and the exploratory probes of §3 are provenance; every §3 count used later is re-derived by `comp/red_enum.py`.

## 11. Risks

- **Red.** Red concerns initial distinctions only, so `fr` may be read as exploiting the convention. `fr` also satisfies `TreeSep` at depth 8 in 𝔈_perm and 𝔈_reset (every state, transient ones included, has its own response tree; checked by `decide` in L2), and fails it passively. Whether minimality of the carrier among matching descriptions, with agreement at every horizon, forces G is recorded as open.
- **L5** is optional.

## 12. Resources and authority

One writer, one independent non-author reviewer; one module of about 500 lines; enumeration under 30 minutes; ordinary CI, no dispatch. Stop on a failed control, a contradicted predecessor or a step outside authorization. Execution needs a new owner authorization.
