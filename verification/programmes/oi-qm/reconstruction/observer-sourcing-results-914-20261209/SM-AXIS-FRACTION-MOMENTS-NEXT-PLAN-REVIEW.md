# Independent plan review: `sm-flavour.md` (axis-fraction moments, #1293 U-4)

Reviewer: independent, non-author, read-only. Sources read: AGENTS.md; `papers/SM.md` at `origin/main` `38e84603` (§4.1 lines 224–232, 258, 326–330; §7.2 lines 970–992); `papers/oi_lattice_code/fermion/n_ratio_pt.py` (lines 120–190); `LEDGER-r9.md` (lines 280–284, 1097–1100, 1172–1176); Issue #1293 (GET); `book/ch19-open-problems.md` §19.3.1; branch `preserve/gravity-flavour-neutrino-873-1293-20261210` at `5cbbb949`: `SM-COMPOSITE-NORMALIZATION-NEXT-{PLAN,RESULT,RESULT-REVIEW}.md` and `GRAVITY-FLAVOUR-NEUTRINO-PRESERVATION.md`.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The two identities are correct (independently derived below). The gap the plan points at in SM §7.2 is real, but it is a claim/evidence gap that can be stated from a paper reading (Node 5 + Node 1). The plan's verdict-bearing node (Node 3) has an outcome already fixed by Node 2's closed form. One control (C6) fails by construction as written, which under stop (a) would void any verdict. And the NEGATIVE branch's consequence for SM §7.2 depends on a bridge the plan does not establish.

## Independent derivation of the claimed identities

**Staggered, squared convention.** G(y) = ½⟨log M⟩, M = t + Σ_a y_a² u_a, y = 1 + s, t = m².
∂_a G = ⟨y_a u_a/M⟩ → w_a = ⟨u_a/M⟩. H_ab = δ_ab⟨u_a/M⟩ − 2⟨u_a u_b/M²⟩. This matches the preserved result.

*Euler.* At t = 0, M(λy) = λ²M(y), so G(λy) = G(y) + log λ on the active set. Hence Σ_a y_a ∂_a G = 1. Differentiating in y_b at y = 1 gives w_b + Σ_a H_ab = 0, so **H·1 = −w** (vector). With w_a = 1/d this is λ_A₁ = −1/d. At t > 0: Σ_a w_a = 1 − t⟨1/M⟩ (the SM sum rule d·w + m²⟨1/D⟩ = 1), and H·1 = −w + 2t⟨u/M²⟩, an explicit O(m²) term. Check against C1: H_aa + 2H_ab = −8/63 − 13/63 = −1/3. ✓

*E channel.* For a cubic-equivariant H = αI + β11ᵀ, the PHP scalar is α = H_aa − H_ab. Using ⟨u_a²/M²⟩ = ⟨u_b²/M²⟩, **λ_E = w − ⟨(u_a − u_b)²/M²⟩**. ✓ At L = 4, u ∈ {0,1}, so (u_a − u_b)² = u_a(1−u_b) + u_b(1−u_a). At t = 0 the seven active occupancy classes give ⟨·⟩ = 2(x₁² + x₂²)/7 = 2(1 + 1/4)/7 = 5/14. So λ_E = 1/3 − 5/14 = −1/42. ✓

**Linear convention.** G = ⟨log M⟩ with M = t + Σ y_a u_a. H_ab = −⟨u_a u_b/M²⟩, H·1 = −w at t = 0, and **λ_E = −½⟨(u_a − u_b)²/M²⟩** (≤ 0 always). ✓
**C3 transform.** With c = y², H_y = 4H_c + 2·diag(∂_c G). ✓ Checked numerically at L = 4: 4·(−5/56) + 1/3 = −1/42.

A reviewer-side exact `Fraction` probe (n = 3, m ↓ 0, active set; not evidence, only an informant on yield) gives the following. λ_A₁ = −1/3 in every case. λ_E is −1/42 (stag. L=4), 4/39 (stag. L=6), 5444437/32778900 (stag. L=12), −887/9450 (KG L=4) and −5481863/65557800 (KG L=6).

## Findings

### Blocking

**B1 — C6 fails by construction as stated.** C6 requires "both families' shell values approach one common λ_E^IR". In the IR, f_a = u_a/S is uniformly distributed on S² for both families: ⟨f_a²⟩ = 1/5, ⟨f_a f_b⟩ = 1/15, ⟨(f_a − f_b)²⟩ = 4/15. Under the P4 conventions this gives staggered (squared, ½-log) λ_E^IR = 1/3 − 4/15 = **1/15**, but wave rule (linear, log) λ_E^IR = −½·4/15 = **−2/15**. These are not common. Under stop (a), C6 failing would void the verdict for a reason that is pure convention.
*Required change:* state λ_E^IR exactly for each convention in Node 4. Restate C6 as "each family's shell values approach its own convention's sphere-moment value". Alternatively, compare after mapping both to one stated functional normalization through the C3 transform (e.g. staggered in c with full log, which coincides in form with the wave rule).

**B2 — The NEGATIVE consequence for SM §7.2 is a non-sequitur and relies on an unestablished bridge.** The finding "the SM §7.2 magnitude closure normalizes a cubic-breaking splitting by A₁ data, so its 'derived' status rests on an unstated identification" is triggered by Node 3 variation plus Node 5. Logically it depends on Node 5 alone. Whether λ_E is or is not fixed by symmetry does not change what the closure object contains.
It also presupposes that the correct splitting normalization *is* the E coefficient of the axis-source determinant Hessian. That is not shown, for three reasons:
- the sources s_a span the axis permutation representation A₁ ⊕ E, while the mass-splitting operator space in SM §7.2 is Sym²(T₁) = A₁ ⊕ E ⊕ T₂;
- the SM construction puts the anisotropy into C₂(T₁) and uses 1/d as a bandwidth normalization, and a symmetric (A₁) propagator weight multiplying an anisotropic amplitude² is the ordinary PT structure, not by itself a defect;
- the plan's own §1 calls the question "whether the use of that 1/d as the splitting normalization is an identification", but the NEGATIVE text asserts the answer.

This is a "shared necessary ingredient → identification" risk (Bridge and no-go scope).
*Required change:* decouple the verdicts. Node 5 returns its own verdict, scoped as: "the closure object V̂_a(D̂†D̂)⁻¹V̂_a ∝ 𝟙₈ contains no E/T₂ data, and w = 1/d is the sum-rule first moment". Node 3/Node 6 return a verdict scoped to free cubic-symmetric determinant responses. Delete the inference that the SM normalization "should" be an E-channel response, or state it as an open bridge that this unit does not decide.

**B3 — The verdict-bearing node is decided before execution.** Node 2 gives λ_E = 1/d − ⟨(f_a − f_b)²⟩ (squared convention) at m ↓ 0. That is a volume- and dispersion-dependent second moment, and the NEGATIVE condition (two entries with distinct λ_E at w = 1/d) follows at once: L = 4 vs L = 6 staggered gives −1/42 vs 4/39, even a sign change, by a two-line occupancy count. §9 concedes this, yet §5 keeps Node 3 as the decisive branch and §4 says the "discovery content" is elsewhere. A preregistered rule whose outcome is fixed by the plan's own Node 2 decides nothing.
*Required change:* reclassify Node 3 as a confirmatory exact control of the Node 2 closed form (together with C1, C2, C4). Make the decision-bearing content the Node 1/Node 5 classification, with Node 4 as reported, and shift budget accordingly. Alternatively, replace Node 3 with a question whose answer is not fixed by Node 2.

### Non-blocking

**N1 — The SM §7.2 gap is real and already partly recorded. The plan should say so precisely rather than present it as a new finding.**
- SM.md line 980 says the 1/d ground "is argued rather than proved from the Yukawa structure", then in the same paragraph "the residual is thereby discharged … the magnitude normalization is derived".
- LEDGER-r9 B-SM-FLAV-9 (line 283), F-26 (1099) and U-4 (1174), and #1293, record the 1/d derivation as UO/open.
- The substantive point is an Exactness-and-controls defect in the closure's "decisive" test. Under the chosen substrate-eigenvalue reading, N = w² and w = 1/d is the sum rule, so the computation cannot return anything but 1/9 at d = 3. The 1/9-vs-1/16 hinge is entirely the posited P3. The matrix-element readings vanish, and the surviving per-axis object is ∝ 𝟙₈.
- Separately: #1293 and the ledger quote SM:944, "A first-principles derivation … remains an open task". That phrase is absent from `papers/SM.md` at `origin/main` (grep), which now says "derived" (text dating from 2026-08-06, commit 85a52113). The ledger and the Issue are out of step with the manuscript. Report this to the owner as a §A.25 finding.

**N2 — The "two families" are partly degenerate.** sin²(2πk/2L) = sin²(πk/L), so staggered on side 2L samples the same u-distribution as the wave rule on side L. Staggered L = 12 and KG L = 6 therefore differ only by convention: in the probe, H_ab(KG, 6) = ½·H_ab(stag, 12) exactly. State this, and do not count the pair as independent evidence of family dependence.

**N3 — The (iii) αd = 1 claim has no node.** §1 lists the gapless condition αd = 1 as a third instance of "the same first-moment identity". Nodes 1–2 derive only (i) and (ii). Either add a paper check that αd = 1 is the A₁ (k = 0) normalization of the symbol in the same sense, or drop (iii) from Node 6's classification.

**N4 — Citation nits.**
- N = w² and the identity check are at about lines 150–170 of `n_ratio_pt.py`, not 155–185.
- P6: line 230 gives the isotropic O(k²) expansion for the wave rule. The general cubic-forbids-quadratic-anisotropy result Node 4 needs is Corollary 1a (line 258).
- Other paths, SHAs, line numbers and the owner acceptance at #914 comment 7576789758 check out.

**N5 — Invariant table.** "Source convention P4 fixed before results" names C3 as a checkpoint. C3 tests convention faithfulness, not chronology, so use only the plan SHA. C2 and C3 are exact identities proved on paper in Nodes 1–2. As checks they verify the script, not the verdict; label them so.

**N6 — §A.47 / §A.45.** The plan correctly notes `Authorization: not authorized` and that a Supporting (provisional) unit needs a recorded owner reason under §A.47 item 2. No change is needed, but execution must not start without both.

**N7 — C5 is a constructed degenerate comparator** (a point-mass fraction distribution). It is acceptable as a "method can return fixed" control. C6, once corrected under B1, is the more meaningful positive control.

## Exact required changes (summary)
1. Node 4/C6: state λ_E^IR = 1/15 (staggered, squared, ½-log) and −2/15 (linear, log). Compare within convention or through the C3 map; do not require a common value across families.
2. §5 NEGATIVE: remove the inference to an SM §7.2 defect from Node 3. Give Node 5 its own scoped verdict, and state the axis-source-E ↔ Sym²(T₁) splitting bridge as open and not decided here.
3. §4/§5: reclassify Node 3 as a confirmatory control of Node 2 (or replace it). Make Nodes 1, 5 (and the reported Node 4) the decision content, and rebalance the budget.
4. Record N1's existing-status context (SM:980 internal tension; ledger/#1293 quoting a phrase no longer in SM) and N2's degeneracy in §2. Fix N3–N5.
