# L2 unit plan BORN-GRAPH: forced commutativity on the substratum's coupling graphs (#1059)

Planning only (#914 comment 7461487579). Base `origin/main` `2f8544bbd`; BORN-W6-SYMP at `270b4d8d0` and BORN-PARITY-LEAN at `2df2c34ae` (#1059 comments 7463105686, 7464112586), both off `main`. No posit, manuscript, registry or `main` Lean module changes.

## 1. Goal link (§A.47)

Serves #1059 (Foundational) and #914 comment 7463668990's Q2 (limits imposed by embedding) and Q3 (whether they explain QM's structure). Lane criterion (owner, quoted): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." The unit decides for which coupling graphs, the framework's nearest-neighbour cubic lattice among them, the counting laws of the additive odd-prime fragment force commuting readouts under HM and DQ+, and whether that needs a recurrence-time read.

## 2. Question

Objects as in BORN-W6-SYMP (`RESULT.md`) and BORN-PARITY-LEAN (`Parity.lean`: `stepR`, `Img`, `Model`), generalized from the ring to a finite simple graph Γ with adjacency `A`: update `(p,c) ↦ (c, Ac − p)` (ledger item (xiii); Main §4.5 gives the cubic nearest-neighbour instance), `Im_v^(t)` the time-t slices of configurations supported at `v`, `ℓ_t(Γ) = ⋂_v Im_v^(t)`. On rings `ℓ_t = 0` for all `t` iff `L` is even (`common_image_trivial_iff_even`), and `ℓ_t` is the set of slice directions no single-site preparation resolves (`law_invariant_ell`): an embedding limit.

- **A.** Over a commutative ring, for which connected Γ is `ℓ_t(Γ) = 0` for every `t`? Conjecture tested, not assumed: `ℓ_t(Γ) = 0` for every `t` when Γ is bipartite and not a star. Stars `K_{1,m}` (K2 included) have `ℓ_1 ∋ e_centre`. The converse fails: reviewer scans give `ℓ_t = 0` at every `t` on non-bipartite graphs (a 7-cycle with a chord at q = 3, 5, 7; 3×3 at q = 3; 5×5 at q = 3, 5), so nonzero `ℓ_t` depends on q and side length and is not a bipartite effect. Decisive instances: tori `(ℤ/L)^d`, `d ∈ {2,3}`, all sides even.
- **B.** T3 (c) reads `p_k` at `t = P − 1`, a recurrence-scale time. With DQ (i) only at `{0, 1, s, t}`, commutation on `S` follows from `comm_S` whenever every pair `k, l` has a site `i ∉ N[l] ∪ {k}` (the `t = 1` slice at `l` is off-dependent at such `i`). This holds on every decisive torus. B is a corollary of about 100 lines replacing `hn3`. It is open only where the condition fails; C4 is the decisive case, because `ℓ_t = 0` there.

## 3. Starting point

- Kernel, off `main`: `common_image_trivial_iff_even`, `adjacent_images_trivial`, `ones_mem_Img_of_odd`, `Model` and `readouts_commute` (generic in the site type), `commute_on_orbit`, `ring_readouts_commute`, `law_invariant`, `readable_pair`.
- Paper: T3, T4 (a non-commuting model from any `ℓ_t ≠ 0`), T5.
- Settled: T1 (no-go for HW on fixed-rest preparations); T2 (no nonzero linear Ω for `n ≥ 3`; a paper argument in BORN-W6-SYMP `PLAN.md`, not reported in its `RESULT.md`); S-L7 in `verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md` (current-slice access isotropic; consecutive reads of a site conjugate).

**Why not the alternatives.**
- (a) Under HW, counting equals Born exactly on preparations with isotropic constraints (Gross 2006, J. Math. Phys. 47, 122107; Catani–Browne 2017, New J. Phys. 19, 073035; Spekkens, arXiv:1409.5041). T1 and T2 exclude the native class, and the Main §3.4 dilation (**Dilation existence**) is the commuting model.
- (b) Settled at the access level by S-L7 with memory, and largely by prior art: Bartlett–Rudolph–Spekkens (Phys. Rev. A 86, 012103); Fankhauser–Gonda–De les Coves (arXiv:2406.17581, Synthese) derive classical complementarity for embedded agents in deterministic symplectic dynamics and note that correcting for known disturbance defeats it, which arranged apparatus (#914 comment 7463632907) permits.
- (c) Certifies a paper model on odd rings, not the substratum's geometry; it enters here only if A finds `ℓ_t ≠ 0` on a relevant graph.

Second-order and σ-automata literature (e.g. arXiv:2502.10898) treats periods and spectra; no source on common slice images was found. Corpus search (§A.19): nothing beyond rings.

## 4. Preserved results (controls)

T1, T2, S-L7, Main §3.4 `S ⇔ D ⇔ Q_fb`, every BORN-W6-SYMP exact output and BORN-PARITY-LEAN theorem. Graph theorems must specialize to the ring theorem on the cycle; failure or contradiction stops the unit.

## 5. Hypotheses (no posit-ledger change)

Nothing is added to or weakened in the ledger; §A.50 items 2 and 6 do not apply.
- **HM.** Physical: a preparation whose fibre is a disjoint union of others' is their ignorance mixture. Math: DQ (ii). Support: mathematical, consistent; physical, motivated by counting, not derived; empirical, none.
- **DQ+.** Physical: the model reproduces every single-time counting law. Math: DQ (i) for all `t ≥ 0`. Support: mathematical, consistent; physical, none beyond representability (B tests the recurrence part); empirical, none.
- **HP.** Physical: a single-site preparation exists for every site and every rest value. Math: `Supp(i,x)` for all `i, x` in `hm`. Support: mathematical, consistent; physical, open (Lane 1); empirical, none.
- **HG.** Physical: a closed finite universe. Math: Γ a finite torus. Support: mathematical, consistent; physical, a modelling choice (the infinite lattice makes `ℓ_t = 0` trivial but has no period); empirical, none.

## 6. Decision rule (preregistered)

Verdicts come from build exit status, `#print axioms` (only `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`) and exact scans, printed only over green controls.

**Controls, first.** K-ring: graph definitions on the cycle reproduce the ring theorem. K-odd: `ℓ_h ≠ 0` on odd cycles. K-pair: two same-parity sites of an even cycle share a nonzero image at some `t`. K-star: every star `K_{1,m}`, `m ≤ 5`, has `ℓ_1 ≠ 0`, and every proved theorem's hypotheses exclude stars. Scan code independent of earlier scripts.

**A.**
- `bipartite-forced`: kernel `ℓ_t = 0` for all `t` on a stated class containing every even torus with `d = 2, 3`, and the `Model` instance giving commuting readouts on `S` and `⋁_m U^m S`.
- `bipartite-fails`: an exact bipartite graph in the class, an even torus included, with `ℓ_t ≠ 0` at some `(q,t)`, and T4's model there checked exactly. Reviewer scans find none on 4×4, 4×6, 6×6, 4×8 or 4×4×4 at q = 3, 5, 7, so A is in practice the kernel proof of a predicted theorem.
- Converse: not preregistered as a label. Non-bipartite graphs with `ℓ_t = 0` at every `t` are known from the reviewer scan. The first cheap check records, for the non-bipartite tori listed, which `(L, q)` give `ℓ_t ≠ 0`, as data only.
- `undecided`, naming the stalled step.

**B.** `short-window` (kernel T3 (c) from times `{0,1}`); `recurrence-needed` (an exact model on C4 meeting HM and DQ (i) at `{0,1,s,t}`, non-commuting on `S`); `undecided`.

**Reach.** `bipartite-forced` with `short-window`: on tori with every side even (coupling coefficient 1, or any unit α), no quantum model of this fragment's counting laws has non-commuting readouts on `S` (on `K` under DQ+), eliminating the fragment there as an amplitude mechanism, for the stated class. Odd-sided tori are not covered: 5×5 at q = 7 has `ℓ_t ≠ 0`. `bipartite-fails`: non-commuting models exist there, confined to `ℓ_t`, without physical support. No outcome derives H0, W6 or the Born rule, or reaches even `q`, non-additive `F` or OI's coherent theory.

## 7. Method

Lean-first, not Lean-only: Lean finds A's hypotheses (§A.47 item 5); the standing of HG and DQ+ is argued on paper.

- **First cheap check.** Exact `dim ℓ_t` over one period of `M`, `q ∈ {3,5,7}`: tori 4×4, 4×6, 6×6, 4×4×4 (bipartite), 3×3, 3×4, 5×5 (not), cube graph, `K_{3,3}`, Petersen, a 7-cycle with a chord; with the first `t` where `ℓ_t ≠ 0` against the diameter. Sides 4 and 6 give integer spectra and short periods; a period above 10^5 steps is recorded and dropped. Budget two CPU-minutes. The pattern selects which direction of A is formalized first.
- **Step 2.** A standalone file importing Mathlib and `Parity.lean`, using Mathlib's `SimpleGraph.adjMatrix`, `boxProd` and `cycleGraph`, with the update matched to `ruleDynamics` (`OIBridge/SecondOrderDrive.lean`) or the reason for not matching it stated: `Img` over `SimpleGraph`, the bipartite parity-support lemma, the torus theorem, the graph `Model` instance.
- **Step 3.** B: T3 (c) with the `t = 1` functional, proved or countermodelled.

**Stops.** A failed control or specialization; contradiction with §4; a hypothesis outside §5; the torus proof beyond about 1500 lines or two sessions (A then stays at scan and paper level, gap named); any step outside authorization.

## 8. Scope limits

Finite graphs, the additive odd-prime fragment, the model class of §5. A kernel theorem certifies the implication, not the physical standing of HM, DQ+ or HG. No manuscript, census or `OIBridge` change.

## 9. Resources and authority

One writer, one independent non-author reviewer, one to two sessions, one Lean file of about 600–1000 lines, ordinary CI, no dispatch. Execution needs a new owner authorization. The record cites both prior records off `main` (§A.42 item 8) and lands only with or after them, by separate owner decision.

## 10. Risks and the assumption most likely wrong

Most likely wrong: that DQ (i) at every time is a constraint an embedded observer's data impose. On `S` a window `{0, 1, s, t}` suffices on the decisive tori (B). The all-times requirement enters through T3 (e), the extension to `⋁_m U^m S`, where BORN-W6-SYMP T5 gives non-commuting window models. The reading on `K` therefore rests on DQ+. Next: that a periodic torus stands for the substratum (HG); and that single-site fixed-rest preparations exist for every rest value. A `bipartite-forced` verdict is pressure-tested (§A.31): K-pair and K-two must stay green.
