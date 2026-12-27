# SPAN-K (#914, #1147, #1794): retention span of a fixed k-site holder

This is the result of the unit plan in `PLAN.md`, which was posted on #914 as comment 7474711603 and whose plan text is reproduced in that file verbatim (the comment's introductory paragraphs and attribution footer omitted).

**Owner approval.** #914 comment 7476257511, a recorded owner decision (`amaybaum`, 2026-12-07, written by the coordinating session; comment time 2026-12-07T08:27:29Z). The answer chosen was "Execute (Recommended)". Its option text reads:

> "Run as posted on a research branch from MEAS-REC's head, Lean-first, one independent result review, no merge, no posit or Main change."

**Base.** Branch `research/span-k-914-20261207`, cut from the MEAS-REC head `26ca2ee162ead60560a3444b73a9bce95c42a651` (branch `research/meas-rec-914-20261206`).

**Goal link (§A.47).** #914, through #1147 and #1794. The unit decides how long a fixed holder of k sites can keep a record under additive second-order updates with free states, and which hypotheses that bound needs. Moving holders are outside its scope.

**No status change.** This unit edits no frozen record, paper, book chapter or posit-ledger entry. Statuses change only by owner decision on this result.

**Review.** The plan requires one independent non-author result review. One was made at `15f5ff2eea98bebccb217745cead29f998ccf922`, with verdict ACCEPT WITH FIXES; its fixes are applied in this revision.

## 1. Setting and definitions

The definitions are MEAS-REC's (M1), (M2(w)), (M3) and `Measures`, on top of `HoldsRecord` from `ObsFoundRecord.lean`; none is changed. The span σ of a holder is the largest w for which (M1) at some s and (M2(w)) hold for a nonconstant f, and -1 when there is none.

New objects in `lean/SpanK.lean`, for an additive update φ of an abelian group S and an additive holder o:
- the record kernel `K φ o t = ker (o ∘ φ^t)`;
- the window kernel `G φ o w = K_0 + ... + K_w` (the subgroup whose annihilator is the plan's W_w);
- the stabilization index `nu φ o`, the least w with G_(w+1) = G_w;
- `holderHom H`, the restriction of a state of `leap F` to the sites of H.

With every state free, `HoldsRecord` at t is constancy on the cosets of K_t (`holds_iff_K`).

## 2. Verdict lines

Generated from kernel status and the booleans of `comp/spank.out` over the controls of section 3, all of which pass. **K** is a kernel-checked proof; **X** is exact finite computation, within the sizes stated.

- SK1 proved (K): over a finite abelian group with every state free, a bijective additive update and an additive holder, (M1) at s and (M2(w)) give w + 1 ≤ ν for every ν with G_(ν+1) = G_ν, so σ ≤ ν − 1; hypotheses: finite state group, additive bijective update, additive holder, every state free; names `G_stab`, `holds_forever`, `SK1`.
- SK2 proved (K): under SK1's hypotheses with the holder valued in a finite group V, ν ≤ Ω(|V|), the number of prime factors of |V| with multiplicity, and σ ≤ Ω(|V|) − 1; for a k-site holder of `leap F`, V = (Q × Q)^H and Ω(|V|) = 2k·Ω(|Q|). For `leap F` on finitely many sites, a k-site holder has σ ≤ 2k·Ω(|Q|) − 1, and over ZMod p, σ ≤ 2k − 1. When the coupling from the rest onto H is jointly surjective, σ ≤ 1 for every k; when the rest does not couple into H, σ = −1; hypotheses: as SK1, plus finite sites and alphabet; names `nu_le_Omega`, `span_le_Omega`, `leap_span_le`, `leap_span_le_zmod`, `holder_three_core`, `holder_span_le_one`, `holder_decoupled_not_M1`.
- SK3 open (strongest proved weakening stated): for k = 1, 2, 3 and every prime p, the path on k + 1 sites with the holder at its last k sites has σ = 2k − 1 over ZMod p; the lower bound holds over every nontrivial abelian group (record of the previous slot of site 0, held on [2, 2k + 1]); hypotheses: `leap F` with F the path adjacency, holder the last k sites, every state free, ZMod p (p prime) for the upper bound; names `SK3_path_k1`, `SK3_path_k2`, `SK3_path_k3`, `SK3_exact_k1`, `SK3_exact_k2`, `SK3_exact_k3`. Computed (X): σ = 2k − 1 in all 32 cases with n = k + 1, k + 2 sites, n ≤ 7, k ≤ 6 (q = 2, 3) and k ≤ 5 (q = 5).
- SK4(a) open: computed (X), for ring intervals with k ≤ L − 2, ν − 1 = 2⌈k/2⌉ − 1 for L ≤ 12 (q = 2, 3) and L ≤ 10 (q = 5); the strongest proved ring bound is σ ≤ 2k − 1 (SK2), with σ ≤ 1 at k = 1 (MEAS-REC).
- SK4(b) open: computed (X), the maximum span over ring shapes is k for L even and k odd, at q = 3 (L ≤ 12), q = 5 and q = 7 (L ≤ 10); no kernel witness for k > 1.
- SK4(c), SK4(d) open (stretch): computed only, as in the ring line below.
- SK5(a) proved (K): over ZMod p the onto-coupling hypothesis of the single-site bound is removable; a single-site holder meeting (M1)-(M3) has σ ≤ 1, and a site that no other site couples onto meets (M1) at no time; hypotheses: `leap F` over ZMod p, p prime, finitely many sites, every state free; names `zmod_not_surj_zero`, `decoupled_not_M1`, `site_span_le_one_zmod`.
- SK5(b) proved (K): over a general alphabet the hypothesis is necessary. On two sites over Q × Q (Q nontrivial; the path 0 − 1 − 2 − 3 grouped in pairs) the coupling of site 0 onto site 1 is not onto, and site 1 holds a nonconstant record of site 0 at t = 3, ..., 6, so σ ≥ 3; over (ZMod 3)², σ = 3 exactly; names `SK5b`, `SK5b_exact`.
- SK5(c) open: over ZMod 4, 40 sampled single-site systems with non-onto coupling all have σ = −1 (X, brute force alone).
- General σ ≤ k (any additive coupling F, boundaries included): refuted (K, `SK3_path_k2`: σ ≥ 3 for k = 2, over every nontrivial alphabet; σ = 3 over ZMod p by `SK3_exact_k2`); strongest bound proved: σ ≤ 2k − 1 over ZMod p, σ ≤ 2k·Ω(|Q|) − 1 over a finite abelian Q.
- Ring, all shapes, σ ≤ k: open; computed L ≤ 12 for q ∈ {2, 3} and L ≤ 10 for q ∈ {5, 7}, every span at most k.

## 3. Controls (plan section 5)

| Control | Required outcome | Outcome | Layer |
| --- | --- | --- | --- |
| C-REPLAY | identical to MEAS-REC `sigma.out`, `any` class, L = 3..8, q = 3, 5 | 54 of 54 entries identical | X |
| C-BRUTE | chain spans equal to partition brute force | 31 of 31 cases equal: ring (L, q) = (3, 3), (4, 3), (5, 2), every region up to rotation; paths n = 3 (holder {1, 2}, the three-site counterexample), n = 4 (holders {1, 2, 3} and {2, 3}), q = 2, 3 | X |
| ZMod 4 sample | brute force alone, reported as X | 40 systems (n = 2, 3; seed 4), every σ = −1 | X |
| K-k1 | SK2 at N_H = 0 recovers `site_span_le_one` for ring sites | `control_k1_ring` proves the statement of MEAS-REC's `ring_site_span_le_one` from `holder_span_le_one`, without `site_span_le_one` | K |
| K-PATH2 | f = p₀ held at t = 2..5 by explicit decoders; ν = 4 and SK1 give σ ≤ 3 | `SK3_path_k2` (decoders, every nontrivial alphabet); `control_path2_nu`: ν = 4 over ZMod 3; computed ν = 4, σ = 3, dim W_w = 4, 3, 2, 1, 0 | K, X |
| CC-M1 | without M1's time-0 clause some record is held at every t | ring, k = L − 1, L = 4..8, q = 3, 5: dim W_∞ ∈ {2, 4, 6} > 0, so a nonconstant functional is readable at every t ≥ 0; with the clause, σ = ν − 1 | X |
| CC-MUT | SK1 with ν − 2 fails on the path family | σ = ν − 1 > ν − 2 in all 17 path cases (q = 2, 3: k ≤ 6; q = 5: k ≤ 5) | X |
| CC-q2 | ring q = 2 table recorded, no parity claim | recorded in `comp/spank.out`, L = 3..12; every span ≤ k | X |

All controls pass. The verdicts of section 2 are printed over them.

## 4. Supporting computations (`comp/spank.py`)

- **Random systems** (394 evaluated, 6 skipped because their period exceeds 4000; q = 3, 5; n = 3..6; seed 1147): σ ≤ ν − 1 in 394 of 394; ν − 1 ≤ 2k − 1 in 394; dim W_1 = k + dim N_H in 394; ν − 1 ≤ k + dim N_H − dim W_∞ in 394; N_H = 0 gives σ ≤ 1 in 162 of 162. σ = ν − 1 in 169 cases and σ > k in 6.
- **Ring, every shape** (q = 3, 5, 7): the maximum over shapes is k for L even and k odd and k − 1 otherwise, for every k ≤ L − 2 computed. At k = L − 1 the same pattern holds for q ≥ 3.
- **Ring intervals:** ν − 1 = 2⌈k/2⌉ − 1 for k ≤ L − 2, which is at most k, and at most k − 1 for even k.
- **Holders whose complement is two sites at even separation** (q = 3): ν − 1 = k + 1 at L = 6 (σ = 1) and L = 10, gap 2 and 4 (σ = 5, 3); at L = 8, ν − 1 ≤ k − 1. SK1 alone does not give σ ≤ k for every ring shape.

The script is deterministic: a second run matched `comp/spank.out` byte for byte.

## 5. What Lean exposed

1. **Stabilization needs only surjectivity; the return to time 0 needs finiteness and the time-0 clause.** `G_stab` uses G_(w+1) = K_0 + φ⁻¹(G_w), which needs φ onto. A record held over [s, s + ν] is then held at every later time (`holds_forever`), and at a multiple of the period it is held at time 0 (`holds_mod`), which (M1) excludes. Without the time-0 clause the bound fails (CC-M1).
2. **The size bound is a count of prime factors, not a dimension argument.** Each strict step of the window kernel multiplies its order by a nontrivial factor, so ν ≤ Ω(|V|) for any holder valued in a finite abelian group V. The plan's route through dim W_1 = k + dim N_H is not needed for σ ≤ 2k − 1; the identity and the sharper chain bound are computed only.
3. **Onto coupling is a holder property, not a single-site one.** The three-time core of MEAS-REC holds for any holder onto which the rest couples jointly surjectively (`holder_three_core`), so such a holder has σ ≤ 1 whatever its size.
4. **The path saturates the count.** On the path with the holder at its last k sites, every step of the window kernel grows by one prime factor (dim W_w = 2k, 2k − 1, ..., 0), so ν = 2k and σ = 2k − 1 (computed for k ≤ 6; ν = 4 kernel-checked at k = 2, q = 3). The kernel witnesses are a chain of functionals a_t with a_(t+1) ∘ leap = a_t, read from the holder for t ≥ 2. Over (ZMod 3)², the grouped path attains the general bound 2k·Ω(|Q|) − 1 = 3 at k = 1.
5. **The plan's flagged assumption.** On ring intervals the chain index alone gives σ ≤ k (X). For holders whose complement is two sites at even separation it gives only k + 1 at L = 6 and 10. There the bound σ ≤ k observed for every shape is carried by the time-0 clause, which no kernel statement yet uses beyond SK1.

## 6. Classification (§A.31)

| Finding | Output |
| --- | --- |
| σ ≤ k fails for general additive couplings; σ ≤ 2k − 1 over ZMod p, sharp for k ≤ 3 | NEW |
| Counting bound ν ≤ Ω(|V|) for any holder valued in a finite abelian group | ELABORATING |
| Onto-coupled holders of any size have σ ≤ 1; decoupled holders record nothing | ELABORATING |
| Onto coupling removable over ZMod p, necessary over (ZMod 3)² | NEW |
| Ring parity pattern and σ ≤ k for every shape, at the sizes computed | CONFIRMING |
| Even-gap shapes need the time-0 clause | ELABORATING |

## 7. Open items

- SK3 for general k: the lower bound by a general chain of functionals, and σ = 2k − 1 for paths of more than k + 1 sites in the kernel.
- SK4(a)-(d) in the kernel: the ring interval index ν − 1 = 2⌈k/2⌉ − 1, the parity sharpness for k > 1, the odd-L bound and σ ≤ k for every shape, which needs an argument that uses the time-0 clause.
- SK5(c): the single-site bound over ZMod 4 or ZMod p², with no countermodel found in the sample.
- The refinement ν − 1 ≤ k + dim N_H − dim W_∞ and the identity dim W_1 = k + dim N_H, computed only.
- The owner's decision on statuses.

## 8. Discrepancies

- **D1. SK2's route.** The plan derives σ ≤ 2k − 1 from dim W_1 = k + dim N_H and strict drops. The kernel proves the bound by the prime-factor count of section 5, item 2, which does not use N_H. The plan's intermediate identity and its sharper bound are computed (394 of 394), not kernel-checked. The target statement is proved as stated, together with the plan's stretch form over a finite abelian Q (2k·Ω(|Q|) is the composition length of Q^(2k)), the onto clause for jointly surjective coupling over any Q, and the decoupled clause over any finite Q; only the sharper intermediate bound is not kernel-checked.
- **D2. SK3 for every k.** Proved for k = 1, 2, 3 only, as the plan's instance clause provides; the general-k statement is open.
- **D3. SK4 fallback.** The plan's risk line names a fallback of `decide` instances plus X for SK4(a). No kernel instance was produced for SK4(a) or SK4(b); the evidence for both is X only.
- **D4. Sample sizes.** The ZMod 4 sample has 40 systems and the random battery 394; the plan's exploratory probe used 104 and 1,000. Its reported ring sizes (q = 3, 5: L ≤ 12) are reproduced at L ≤ 12 for q = 3 and L ≤ 10 for q = 5. The verdict lines state the sizes computed.

No plan stop (section 8 of the plan) was reached: no control failed, no definition changed, no provenance anomaly arose, and no step concerned moving holders.

## 9. Layers

- **K:** every statement in `lean/SpanK.lean`, checked against `MeasRec.lean` (MEAS-REC) and `ObsFoundRecord.lean`. Each named theorem's `#print axioms` output is `[propext, Classical.choice, Quot.sound]` (`lean/SpanK.out`, 22 lines). The file contains no `sorry`, `admit` or `native_decide`.
- **X:** `comp/spank.out`, exact arithmetic over GF(q) and exhaustive enumeration over Z/m at the stated sizes, over its control battery.

## 10. Recipe and digests

**Lean.**
- Toolchain: Lean v4.33.0, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, and `OIBridge` built from `main` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` (`verification/lean-mathlib`).
- Step 1. In that project, compile `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`) to an olean directory `D`, with `--root` set to its directory: `lake env lean --root=<dir> -o D/ObsFoundRecord.olean <dir>/ObsFoundRecord.lean`.
- Step 2. With `LEAN_PATH` set to `D` followed by the project's `LEAN_PATH`, compile MEAS-REC's `lean/MeasRec.lean` the same way to `D/MeasRec.olean`; its output equals MEAS-REC's `lean/MeasRec.out`.
- Step 3. With the same `LEAN_PATH`, run `lean lean/SpanK.lean`.
- Expected result: exit status 0 and stdout equal to `lean/SpanK.out`.

**Python.** Python 3.13, standard library only. From `comp/`: `python3 spank.py > spank.out` (about 4 minutes). It reads `../../meas-rec-914-20261206/comp/sigma.out`.

**SHA-256.**

| File | SHA-256 |
| --- | --- |
| `PLAN.md` | `d75ff188665d6bbb1a34a4102d195c0d57b56e711ec9f7eedfbdca28c15f819e` |
| `lean/SpanK.lean` | `30292f8186eda885ed7f43debc4884ca1fec6ee5e57d4c8eb034cabc9a43a924` |
| `lean/SpanK.out` | `0b9ba7bd774e59d14b4d6a44d270ef3772a92c8231d77dacbd4a49f24abc76b1` |
| `comp/spank.py` | `80cd9c0cdf3b72eaa59d4bf674fcd0adb1dbdcfad0b465cb9ab8c52bea561b54` |
| `comp/spank.out` | `888e3d88ff1835a39cab288d51d085f1c503584b218fe86a33eaf15497481821` |
| `../meas-rec-914-20261206/lean/MeasRec.lean` (input) | `70c5e0f595aca05978c5c3fb83ba15c5ad15b8688e3ff0f884f22653a17a2d82` |
| `../meas-rec-914-20261206/comp/sigma.out` (input) | `58ea66f0113ad2389480ffdb19c795034b43a87aea862af3d3372dd587365532` |
| `../observer-foundations-1794-20261206/lean/ObsFoundRecord.lean` (input) | `0589b060cd920119a721cbac469fef8ba2ed669147a9e894e839bc10ec187fe9` |

## 11. Off-`main` references (§A.42 item 8)

| Reference | Used by | Classification |
| --- | --- | --- |
| MEAS-REC `lean/MeasRec.lean` (branch `research/meas-rec-914-20261206`, `26ca2ee1`; in this branch's tree) | every kernel statement (definitions `M1`–`M3`, `Measures`, `stab`; `holds_mod`, `holdsRecord_iff_pairs`, `const_cosets_iff_le_stab`, `site_not_M2_two`, `ring_coupling_onto`, `ring_neighbour_ne`) | support off `main`: a gap, closed by landing with or after MEAS-REC |
| MEAS-REC `comp/sigma.out` (same branch) | C-REPLAY | support off `main`: a gap, closed as above |
| `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`) | `HoldsRecord`, `leapHom`, `waveHom` | support on `main` |
| `OIBridge.SecondOrderCircuit` (`leap`, `leapEquiv`) | every `leap` statement | support on `main` |
| RET-COST (`245fe5e7`) | pattern cited by the plan, not imported | provenance |
| MEAS-MOVE | scope boundary | provenance |
| The plan's exploratory probe (not retained) | none; its figures are reproduced or not, as section 4 states | provenance |
| #914 comments 7474711603, 7476257511, 7465078572, 7465392532 | plan text, authority, method directions | provenance |
