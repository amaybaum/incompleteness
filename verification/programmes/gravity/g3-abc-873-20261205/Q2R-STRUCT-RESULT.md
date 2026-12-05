# Q2R structures and clocks for G3-B's B3: result (comparative model, #873)

**Status.** WIP / UNVERIFIED. Paper-only execution of `Q2R-STRUCT-PLAN.md` as frozen at `ac9bf41e`. Hand derivation only; no program was run. Every non-product case still needs the plan's second independent hand recomputation (§4), which is left to the reviewer (§9 lists what it checks). Until that recomputation agrees, the labels in §8 are provisional. No premise is adopted, no manuscript changes, and G3-C stays gated.

**Owner authorization** (`amaybaum`, 2026-12-05, as relayed to the writer): "Authorize paper-only execution at "ac9bf41e" under the accepted scope, fixed record region, time window, controls and stopping conditions. Q2R remains a comparative model. No physical premise is adopted, and G3-C remains gated."

**Goal link (§A.47).** #873, G3-B item B3 on C-Q2R. This result decides, for the plan's catalogue, backgrounds, placements and product embedding, the four labels the plan fixes. It decides no B3 label, no coupling law and nothing in G3-C.

**Inherited limits, carried into every output.**
- C-Q2R is a comparative model, not OI's selected update (PLAN §2).
- Its candidate E fails E-g (STAGE0 §5; `CRITERIA-REV1.md` §3).
- SEL is undischarged: basis {E}, complete for degree ≤ 2 multilinear totals.
- G3-B is read under R1, with the flip-pair obstruction (`B1-B2-RESULT.md` §1.2, §5, AW-B6). Physical realization stopped at source admission (Q2R-ENERGY-TRANSFER `RESULT.md:3`, `:29`).
- Every Q2 and Q4 output holds for the product embedding X = Bg ⊙ S only (AW-Q1).

***

## 1. Method

**Ratio update** [derived here]. Write X_t = Bg_t ⊙ R_t, with R_t given by its minus-site sets (A_t | B_t) in the two slices, and β_t for Bg's second slice at tick t. Every listed background has f(β_t) ≡ 1, so Bg_{t+1} = (β_t, α_t). Then X_{t+1} = (b_t, a_t f(b_t)) gives

A_{t+1} = B_t,  B_{t+1} = A_t △ Z_t,  Z_t = {i : exactly d minus neighbours in β_t ⊙ B_t},

where △ is the symmetric difference. On B0, β ≡ +. With Bg inserted at (p, +), β_t = + for even t and p for odd t; at (+, p), the reverse. C_Q at tick t is Z_t = Z(B_t), the set computed without the background. Every trace starts at R_0 = (∅ | block).

**Energy check (K-E)** [derived here]. With a = α·(1 − 2·1_A) and b = β·(1 − 2·1_B), E − E(Bg) is:
- 2Σ_{i∈A}Σ_{j∼i} α_iβ_j + 2Σ_{j∈B}Σ_{i∼j} α_iβ_j − 4Σ_{i∈A, j∈B, i∼j} α_iβ_j.

  - On B0 this reads 4d(|A| + |B|) − 4e(A, B), where e counts ordered adjacent pairs.
  - With β = + it reads 8Σ_A p + 2Σ_B S(p) − 4Σ_{adj} p_i.
  - With α = + it reads 2Σ_A S(p) + 8Σ_B p − 4Σ_{adj} p_j (d = 2).

**Notation.** Sites are written xy for small coordinates. Q = {00, 10, 01, 11} is the block at the origin, h = (−1,0), g = (−1,1). In Bw, rows are given by sets: I{…} for the inner columns of the block's 4-column strip and O{…} for the outer ones.

**Symmetry checks used by K-E and the review.**
- The slice swap conjugates F to F⁻¹. On every returned trace below, the listed sequence satisfies R_{P_J−1−k} = swap(R_k), up to the stated reflection. This was not assumed; it is observed in each list and serves as a check on the trace.
- In Bw at offset 1, the strip's mirror x ↦ 3 − x maps Bw to T·Bw. Because R_0 has empty first slice, L-FLIP makes every R_t mirror-symmetric. This halves the work: rows are traced for y ≥ 1, using the reflection y ↦ 1 − y.

## 2. Stage L0 (literature)

No source of §1 of the plan was read in this execution. Each is therefore recorded as **not read**: whether it decides Q1, Q2 or Q4 is undetermined, and nothing below depends on any of them. Takesue (1987) is excluded as one-dimensional. The plan's §7 checkpoint ("L0 precedes every trace") is met only in this recorded form. Whether that suffices is put to the owner (§10, item 1).

## 3. Controls (run before the stages they guard)

| Control | Outcome | Basis |
| --- | --- | --- |
| K-ISO | Green | QB2: block sites have n = 2 = d, outside sites n ≤ 1, giving (+,B) → (B,B) → (B,+) → (+,B). QB3: cube sites have n = 3 = d, outside n ≤ 1; period 3 |
| K-BGP | Green | f(+) ≡ f(p) ≡ 1, so (p,+) → (+,p) → (p,+): period 2 (B0: 1). No-zero-field reasons as in plan §2 |
| K-STATIC | Green | QS = single minus with a = b at 0: S_0 = 4, the neighbours have S = 2, so f ≡ 1 and F(a, b) = (b, a) = (a, b) |
| K-NULL | Green | R_0 = (∅ \| ∅) gives Z = ∅ for every t |
| K-CC | Green | Bs-C at (p,+) (§5): R_1 = (Bk \| Bk) is the product. R_2 = (Bk \| Sh8), with Sh8 exactly the 8 predicted shell sites in the second slice, where the product predicts ∅. ΔE = 32 at t = 0, …, 5 |
| K-FLIP | Green | On T·B0, β_t ∈ {+, −} and f(−B) = f(B), so Z_t = Z(B_t) and the ratio sequence is B0's. X_0 = (−, B): X_3 = T′(+, B) = (+, −B) ≠ X_0 and X_6 = X_0, so the absolute period is 6 |
| K-LF2 | Green | Bw offset 2 (block in columns 2, 3) at (+, p): (∅ \| Bk₂) → (Bk₂ \| V′) → (V′ \| Bk₂) → (Bk₂ \| ∅) → (∅ \| Bk₂), with V′ the vertical shell. This is offset 0's sequence (§5) translated by 2e₁: P_int = 4 at both |
| K-E | Green where informative | ΔE is constant along every Q1 trace and every Bs trace, checked tick by tick. In Bc and Bw offset 1, ΔE ≡ 0 identically by mirror symmetry, so K-E is uninformative there (§10, item 5). In Bw offset 0, it is verified in closed form for all t |
| K-CONE | Green | On every trace the support at t lies within graph distance t of D₀. The Bw fronts advance one row per 2 ticks |
| K-REF | Green by derivation | On an admitted case D_t ⊆ K ⊆ R* for all t, and R* + v (v = 9e₁ for Bs, 8e₁ otherwise) is disjoint from R*. So R_ref carries the bare background |

No control fails. No stage is void.

## 4. Q1: perturbations of QB2 on B0

**Case list (fixed by the plan).** Phase 0 = (∅ | Q), phase 1 = (Q | Q), phase 2 = (Q | ∅). The block-site class is represented by 00 and the shell class by h. C1–C6 are the block site in slice a or b at phases 0, 1, 2, in that order; C7–C12 are the same for the shell site. 12 classes = HQ1.

**Orbits.**
- **O12** (block, diagonal): ({00}|Q) → (Q|Q∖00) → (Q∖00|{10,01}) → ({10,01}|Q∖11) → (Q∖11|Q) → (Q|{11}) → ({11}|Q) → then the same with 00 and 11 exchanged. P_J = 12. ΔE = 32.
- **O6:** (∅|Q∖00) → (Q∖00|{00,11}) → ({00,11}|{11}) → ({11}|{00,11}) → ({00,11}|Q∖00) → (Q∖00|∅) → back. P_J = 6. ΔE = 24.
- **O24**, from ({h}|Q). For k = 0, …, 11:
  - X0 = ({h}|Q), X1 = (Q|Q∪h), X2 = (Q∪h|{00,g}), X3 = ({00,g}|{00,10,11}), X4 = ({00,10,11}|{00,10,01,g}), X5 = ({00,10,01,g}|{10,01,h});
  - X6 = ({10,01,h}|Q), X7 = (Q|{00,11,h}), X8 = ({00,11,h}|{00,11}), X9 = ({00,11}|Q∪h), X10 = (Q∪h|{00,10,01,g}), X11 = ({00,10,01,g}|{10}).

  Then X_{23−k} = swap(X_k), and X24 = X0, traced directly. ΔE = 36 at every tick.
- **O30**, from (∅|Q∪h):
  - X0 = (∅|Q∪h), X1 = (Q∪h|{10,01,11,g}), X2 = ({10,01,11,g}|{10,h}), X3 = ({10,h}|Q∪g), X4 = (Q∪g|{00,11}), X5 = ({00,11}|{00,11,g}), X6 = ({00,11,g}|{00,10,11,h}), X7 = ({00,10,11,h}|{10,01,11,g});
  - X8 = ({10,01,11,g}|{10,01,h}), X9 = ({10,01,h}|{10,01}), X10 = ({10,01}|Q∪h), X11 = (Q∪h|{11,g}), X12 = ({11,g}|{00,10,11,h}), X13 = ({00,10,11,h}|Q∪g), X14 = (Q∪g|∅), X15 = (∅|Q∪g).
  - X15 = ρX0 with ρ: y ↦ 1 − y, and X_{14−k} = ρ·swap(X_k) for k ≤ 7. ΔE = 40.

**Per class.** D₀ is the initial support. P_int = P_J throughout, since no proper divisor is a ratio period.

| Class | Initial state | Orbit | P_J | P_int | K | r | Outcome |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C1 block, a, φ0 | ({00}\|Q) | O12 | 12 | 12 | Q | 0 | CLOCK-CHANGED |
| C2 block, b, φ0 | (∅\|Q∖00) | O6 | 6 | 6 | Q | 1 | CLOCK-CHANGED |
| C3 block, a, φ1 | (Q∖00\|Q) | O12 | 12 | 12 | Q | 0 | CLOCK-CHANGED |
| C4 block, b, φ1 | (Q\|Q∖00) | O12 | 12 | 12 | Q | 0 | CLOCK-CHANGED |
| C5 block, a, φ2 | (Q∖00\|∅) | O6 | 6 | 6 | Q | 1 | CLOCK-CHANGED |
| C6 block, b, φ2 | (Q\|{00}) | O12 | 12 | 12 | Q | 0 | CLOCK-CHANGED |
| C7 shell, a, φ0 | ({h}\|Q) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |
| C8 shell, b, φ0 | (∅\|Q∪h) | O30 | — | — | — | — | NOT-RETURNED at 24 |
| C9 shell, a, φ1 | (Q∪h\|Q) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |
| C10 shell, b, φ1 | (Q\|Q∪h) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |
| C11 shell, a, φ2 | (Q∪h\|∅) | O30 | — | — | — | — | NOT-RETURNED at 24 |
| C12 shell, b, φ2 | (Q\|{h}) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |

For C8 and C11, no state up to tick 24 equals the initial one: X_{15+k} = ρX_k and ρX0 ≠ X0. The reflection identity gives a return at tick 30 for both. That return lies outside the window and enters no label (§10, item 4). Every K lies in cl₂(D₀), as L-B0 requires.

## 5. Q2: QB2 in the four backgrounds

**Reduced placements (fixed by the plan).**
- Bs: class A, block {0,1}² containing 00 ∈ Π; class B, block {1,2} × {0,1}; class C, block {1,2}².
- Bc: block {0,1}².
- Bw: offset 0, block in columns 0, 1; offset 1, block in columns 1, 2.
- Each at (p, +) and (+, p). That is 12 traces plus K-LF2, within HQ2 = 16.

**Traces.** Π = (3ℤ)². Sh8 is the block's 8 shell sites and C4 = {00, 30, 03, 33}. In Bw, S[a, b] denotes columns 0, 1 over rows a..b.
- **Bs-A (p,+):**
  - (∅|Bk), (Bk|Bk), (Bk|{10,01,20,02}), ({10,01,20,02}|{10,01}), ({10,01}|Bk), (Bk|{00,11}),
  - then ({00,11}|Bk), …, (Bk|∅), each the swap of its mirror state; return at 12.
- **Bs-A (+,p):**
  - (∅|Bk), (Bk|{00,11,20,02}), ({00,11,20,02}|Bk∪{21,12}), (Bk∪{21,12}|{11,20,02,22,31,13}), ({11,20,02,22,31,13}|{00,11,21,12,30,03,32,23}), ({00,11,21,12,30,03,32,23}|{20,02,22,33}), ({20,02,22,33}|{00,11,30,03}),
  - then the swaps in reverse order; return at 14.
- **Bs-B (p,+):** (∅|Bk), (Bk|Bk), (Bk|{10,20,01,31}), ({10,20,01,31}|{10,20,00,30}), ({10,20,00,30}|{10,20,01,31}), ({10,20,01,31}|Bk), (Bk|Bk), (Bk|∅); return at 8.
- **Bs-B (+,p):** (∅|Bk), (Bk|{11,21,01,31}), ({11,21,01,31}|{10,20}), ({10,20}|Bk∪{01,31}), (Bk∪{01,31}|{00,30}), then the swaps; return at 10.
- **Bs-C (p,+):** (∅|Bk), (Bk|Bk), (Bk|Sh8), (Sh8|C4), (C4|Sh8), (Sh8|Bk), (Bk|Bk), (Bk|∅); return at 8.
- **Bs-C (+,p):** (∅|Bk), (Bk|Bk∪Sh8), (Bk∪Sh8|Bk∪Sh8∪C4), (Bk∪Sh8∪C4|Bk∪C4), (Bk∪C4|C4), then the swaps; return at 10.
- **Bc, both phases:** Z_t = Z(B_t) at every tick (checkerboard sites have n ∈ {0, 4}, and around Bk only the block sites reach n = 2). The placement is therefore a product placement: by JP, P_J = 6 and P_int = 3.
- **Bw offset 0 (+,p):** (∅|Bk), (Bk|V), (V|Bk), (Bk|∅), with V = rows −1 and 2 of columns 0, 1. Return at 4.
- **Bw offset 0 (p,+):** R_{2m} = (S[−m+1, m] | S[−m, m+1]) and R_{2m+1} = (S[−m, m+1] | S[−m, m+1]) for every m ≥ 0, proved by induction.
  - At β = +, the ends of a 2-wide strip have n = 2 and its interior n = 3.
  - At β = p, the sites just beyond the ends have n = 2: one strip neighbour and one minus outer column. Strip sites have n ≥ 3.
  - So the support grows by one row at each end every 2 ticks without bound. ΔE = 16 at every t.
- **Bw offset 1 (+,p)**, rows y ≥ 1: (∅|I1), (I1|I2 O1), (I2 O1|O2), (O2|O3), (O3|O2), (O2|I2 O1), (I2 O1|I1), (I1|∅); return at 8.
- **Bw offset 1 (p,+)**, rows y ≥ 1, t = 0, …, 24:
  - t = 0–5: (∅|I1), (I1|I1), (I1|I12 O1), (I12 O1|I12 O12), (I12 O12|I13 O13), (I13 O13|I13)
  - t = 6–11: (I13|I134), (I134|I24), (I24|I345 O24), (I345 O24|I345 O5), (I345 O5|I236 O23456), (I236 O23456|I36 O246)
  - t = 12–17: (I36 O246|I23567 O123457), (I23567 O123457|I136 O1256), (I136 O1256|I123456 O13), (I123456 O13|I13 O2456), (I13 O2456|I1234 O13467), (I1234 O13467|I13 O1236)
  - t = 18–23: (I13 O1236|I236 O1356), (I236 O1356|I2356 O1234), (I2356 O1234|I67 O1345), (I67 O1345|I237 O136), (I237 O136|I34678), (I34678|I245678 O136)
  - t = 24: (I245678 O136|I345689 O168)

  B_t ≠ ∅ at every odd t ≤ 23, so A_t ≠ ∅ at every even t ≤ 24 and there is no return: NOT-RETURNED at 24. Support stays in columns 0..3: column −1 has n ≥ 3 at β = p and n ≤ 1 at β = +, and column 4 has n ≤ 1.

**Per trace.**
- Positions are in block-relative coordinates (block at {0,1}²).
- ΔE is 2Σ_block S_j(p) at (p,+) and 4dΣ_block p_j at (+,p).
- E_nbhd is Σρ_i(Bg) over the block and its distance-1 shell (12 sites), with ρ_i = −a_i S_i(b) (NE:51; not unique, AW-B3).
- Energy per site: B0 −4, Bs −28/9, Bc 0, Bw 0 (d = 2).

| Trace | P_int | P_J | K (block-relative) | r | ΔE | E_nbhd |
| --- | --- | --- | --- | --- | --- | --- |
| B0 (settled, §2) | 3 | 3 | block | 0 | 32 | −48 |
| Bs-A (p,+) | 12 | 12 | block ∪ {20, 02} | 1 | 24 | −40 |
| Bs-A (+,p) | 14 | 14 | {0..3}² | 4 | 16 | −36 |
| Bs-B (p,+) | 8 | 8 | block ∪ {(−1,0), (−1,1), 20, 21} | 1 | 24 | −32 |
| Bs-B (+,p) | 10 | 10 | block ∪ {(−1,0), (−1,1), 20, 21} | 1 | 32 | −40 |
| Bs-C (p,+) | 8 | 8 | {−1..2}² | 2 | 32 | −48 |
| Bs-C (+,p) | 10 | 10 | {−1..2}² | 2 | 32 | −32 |
| Bc (p,+) | 3 | 6 | block | 0 | 0 | 0 |
| Bc (+,p) | 3 | 6 | block | 0 | 0 | 0 |
| Bw 0 (p,+) | NOT-RETURNED at 24 | — | unbounded (derived) | — | 16 | −16 |
| Bw 0 (+,p) | 4 | 4 | {0,1} × {−1..2} | 1 | 32 | −8 |
| Bw 1 (p,+) | NOT-RETURNED at 24 | — | — | — | 0 | 0 |
| Bw 1 (+,p) | 8 | 8 | {0,1} × {−1..2} ∪ {−1,2} × {−2..3} | 3 | 0 | 0 |
| K-LF2: Bw 2 (+,p) | 4 | 4 | as Bw 0 (+,p) | 1 | 32 | −8 |

## 6. Q3

FLIP-BLIND, as the plan decides by L-FLIP. K-FLIP is green: QB2's ratio sequence is identical in B0 and in T·B0, with absolute periods 3 and 6.

## 7. Q4

- **Admitted cases.** Every returned Q2 trace, with B0's settled case, has K ⊆ R* = {−3..4}². So all 11 returned Q2 cases are admitted, and no case is K-OUTSIDE-R. The Q1 classes that returned also have K ⊆ R*; including them changes no label (§10, item 3). Bw 0 (p,+), Bw 1 (p,+), C8 and C11 are outside Q4 as NOT-RETURNED.
- **Q4a.** The admitted cases already have pairwise distinct R* records at t = 0, because their background patterns or insertion phases around the block differ. So the R* itinerary determines P_int across them (ker R* ⊆ ker P_int).
- **Q4b.** Wherever two admitted cases in different backgrounds have different P_int, their ratio records (R_t on R*, since D_t ⊆ R*) differ, because P_int is a function of that record. The answer is CLOCK-SEPARATES.

## 8. Labels (first match; provisional until the second recomputation)

- **Q1: CLOCK-CHANGED-IN [C1].** Rule 2: C1, the first listed class, returns with P_int = 12 ≠ 3. Of the 12 classes, 10 return, with P_int 6, 12 or 24, and none keeps P_int = 3. C8 and C11 are NOT-RETURNED at 24.
- **Q2: CONFIG-ONLY [Bs-A (p,+), P_int 12, against Bs-A (+,p), P_int 14] · NOT-RETURNED[Bw 0 (p,+), Bw 1 (p,+)].**
  - Rule 2 fires within Bs at the first listed pair.
  - It fires again on the equal-energy pair: Bc (P_int 3) against Bw 0 (+,p) (4) and Bw 1 (+,p) (8).
  - Every Bs placement differs between its two insertion phases: 12/14, 8/10, 8/10.
- **Q3: FLIP-BLIND** (decided in the plan; K-FLIP green).
- **Q4: PERIOD-IN-LOCAL-RECORD [CLOCK-SEPARATES; K-OUTSIDE-R: none].**

**Productivity (§A.31, plan §8).** Q2's CONFIG-ONLY test is decided, so the stage meets the bar.
- The decided fact is stronger than a restatement: within one background and one placement, the insertion phase alone changes P_int. The phase relative to the background's alternation is therefore load-bearing.
- This is recorded as assumption watch **AW-Q2**: P_int is not a function of the background and placement alone, and any energy attribution must fix the insertion phase.
- On the listed backgrounds, QB2's rate is a configuration response. No energy attribution follows from this catalogue.

## 9. Second recomputation (for the reviewer)

Recompute independently, from R_0 with the update of §1:
1. C1 to C12. For O24, the full 24 ticks, checking X24 = X0 and the swap symmetry. For O30, ticks 0–15, checking X15 = ρX0.
2. The six Bs traces to their returns, with ΔE at each tick.
3. K-CC's first two steps.
4. Bw 0 (+,p) and K-LF2 at offset 2.
5. The induction for Bw 0 (p,+).
6. Bw 1 (+,p) to its return.
7. Bw 1 (p,+), all 24 ticks. Here K-E is uninformative, so a recomputation is the only check: confirm B_t ≠ ∅ at every odd t.
8. The Bc product claim, Z_t = Z(B_t), at both phases.

## 10. Points the plan did not decide

1. **L0.** No source was read. The plan requires L0 to precede every trace, but does not say what to do when the sources cannot be read. They are recorded as not read, and nothing depends on them.
2. **Case-list checkpoint.** The plan's §7 calls for a pushed commit carrying the case lists before any trace commit. The lists are fixed in the frozen plan itself and are restated in §4 and §5 here. No separate commit was made, because none could be made in this execution.
3. **Scope of Q4's "cases".** Revision 2 drops "returned traces of Q1 and Q2" and says only "a case". Q4 is evaluated on the Q2 cases; adding the returned Q1 classes gives the same label.
4. **Behaviour beyond the window.** C8 and C11 return at tick 30 by the ρ-identity, and Bw 0 (p,+) is unbounded by induction. Both are derivations, not traces beyond 24, and the plan's labels use NOT-RETURNED. They are recorded here and do not change any label.
5. **K-E coverage.** For Bc and Bw offset 1, ΔE vanishes identically by mirror symmetry, so K-E cannot detect a tracing error there. The plan does not supply another control for these traces.
6. **Strength of Q4a.** Over a finite case set, Q4a holds as soon as the initial records are pairwise distinct, so PERIOD-IN-LOCAL-RECORD is met by injectivity at t = 0. The frozen rule decides this; it shows nothing about reading a period beyond that.
7. **§6 rows.** The plan's §6 table has rows only for CLOCK-KEPT, RESPONDS-E, FLIP-BLIND and PERIOD-IN-LOCAL-RECORD. For CLOCK-CHANGED-IN and CONFIG-ONLY, the limits below are carried from the corresponding "would not decide" entries.

## 11. Limits (from the plan's §6)

- **Q1.** The result concerns the 12 listed perturbations of QB2 on B0 only. It does not decide confinement or stability in non-vacuum backgrounds, formation, motion, or larger or thermal perturbations.
- **Q2.** The result holds for the listed backgrounds, placements and insertion phases under the product embedding. It does not decide:
  - whether any rate dependence is on energy rather than configuration or magnetization;
  - a source-conditioned clock-rate map or a derived local law;
  - the weak-field check (sign, a monopole proportional to ΔE, universality including binding);
  - any G3-B label.
- **Q3.** Every ratio-defined response carries the flip-pair obstruction. The result does not decide whether a law restricted to one sector exists, nor any sign relative to E while μ's sign is unfixed (K-C1).
- **Q4.** The result shows only that a finite external record contains P_int, in the model. It does not cover:
  - physical reading: an embedded record, a co-located reference clock or the duration of an update;
  - measurement sourcing, which stays NOT PASSED;
  - retention of a reading.
- **B3 and G3-C.** B3 runs under G3-B's frozen rules and R1 as adopted. No outcome here is a G3-B label. G3-C stays gated unless a class reaches G3-B label 4 or 5 under those rules. Every output is a result for the comparative model, carrying the E-g failure and the SEL record.
