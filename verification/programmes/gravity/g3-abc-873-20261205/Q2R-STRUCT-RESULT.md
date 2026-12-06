# Q2R structures and clocks for G3-B's B3: result (comparative model, #873)

**Status.** Recomputed independently; review findings applied. Paper-only execution of `Q2R-STRUCT-PLAN.md` as frozen at `ac9bf41e`, by hand derivation only. An independent hand review at `3eb5f7c2` checked every trace and label, with the coverage listed in §9, and agreed with all of them. No premise is adopted, no manuscript changes, and G3-C stays gated.

**Owner authorization** (`amaybaum`, 2026-12-05, #1783 comment 7443673626): "Authorize paper-only execution at "ac9bf41e" under the accepted scope, fixed record region, time window, controls and stopping conditions. Q2R remains a comparative model. No physical premise is adopted, and G3-C remains gated."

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

- Bs-A sits at the origin, so its absolute and block-relative coordinates coincide. The Bs-B and Bs-C traces in §5 are written in absolute coordinates (blocks {1,2} × {0,1} and {1,2}²), while the §5 table is block-relative.

## 2. Stage L0 (literature), performed late

**Deviation.** Stage L0 was not performed before the traces; the §7 checkpoint "L0 precedes every trace" is not met. The labels rest on the traces alone and use no source.

L0 was then performed, after the traces, as plan §1 defines it, using web search and fetch. Read in full, or as a fetched full text, only where stated:

| Source (as listed in plan §1) | Read? | Decides Q1, Q2 or Q4 for this catalogue? | Q2R oscillators it records |
| --- | --- | --- | --- |
| Montalva-Medel, Rica and Urbina, arXiv:1903.11761 (DOI 10.1016/j.chaos.2020.109618) | Yes, the arXiv full text | No. Remark 4.6 gives QB2 on the all-plus background, (𝟙, x) → (x, 𝟙) → (x, x) → (𝟙, x), with period 3, in the paper's update (x, y) → (φ(x)⊙y, x), which is the plan's F with the slices swapped. Proposition 4.24 gives at least 6N period-3 configurations, that is at least 2N period-3 cycles, from the block's placements and their global flips. It treats staggered states as fixed points (Proposition 4.23) but no perturbation of the block, no structure placed in a non-uniform background and no dependence of a period on surroundings. Its discussion states that the null neighbourhoods are decisive for cycles of period 3 or more, and, from preliminary numerical simulations, that cycles of different periods can share an energy without a common pattern found | Fixed points and period-2 and period-3 characterizations (Theorems 4.1, 4.5, 4.7); four cycle types (Theorem 4.11); period-4 and period-5 examples; an exhaustive 4 × 4 torus census |
| Journal version of the same, Chaos, Solitons & Fractals (2020) | No (DOI only) | Not determined | — |
| Vichniac, Physica D 10 (1984) 96 | No (the full text found exceeded the fetch limit) | Not determined | Not determined |
| Pomeau, J. Phys. A 17 (1984) L415 | No (bibliographic record only) | Not determined | Not determined |
| Herrmann, J. Stat. Phys. 45 (1986) 145 | Abstract-level record only | No: a fast microcanonical Ising algorithm, by its record | None in the record |
| Goles and Vichniac (1986) | No. The record found gives the title "Lyapunov functions for parallel neural networks" under an AIP DOI (10.1063/1.36274), which conflicts with the J. Phys. A 19 L961 citation | Not determined | Not determined |
| Toffoli and Margolus, *Cellular Automata Machines* (1987) | No | Not determined | Not determined |
| Herrmann, Carmesin and Stauffer, J. Phys. A 20 (1987) 4939 | No (found only in reference lists) | Not determined | Not determined |
| Creutz, Ann. Phys. 167 (1986) 62 | Bibliographic record only | Not determined | Not determined |
| Aizenman and Lebowitz, J. Phys. A 21 (1988) 3801 | Abstract only | No: bootstrap percolation, relevant only to cl₂ | Not applicable |

Of the sources read, only Montalva-Medel, Rica and Urbina bears on the catalogue. It establishes QB2's period-3 orbit on the uniform background, which K-ISO re-derives independently. It does not decide CLOCK-CHANGED-IN, CONFIG-ONLY, PERIOD-IN-LOCAL-RECORD or AW-Q2. Nothing is claimed about the sources not read.

## 3. Controls (run before the stages they guard)

| Control | Outcome | Basis |
| --- | --- | --- |
| K-ISO | Green | QB2: block sites have n = 2 = d, outside sites n ≤ 1, giving (+,B) → (B,B) → (B,+) → (+,B). QB3: cube sites have n = 3 = d, outside n ≤ 1; period 3 |
| K-BGP | Green | f(+) ≡ f(p) ≡ 1, so (p,+) → (+,p) → (p,+): period 2 (B0: 1). No-zero-field reasons as in plan §2 |
| K-STATIC | Green | QS = single minus with a = b at 0: S_0 = 4, the neighbours have S = 2, so f ≡ 1 and F(a, b) = (b, a) = (a, b) |
| K-NULL | Green | R_0 = (∅ \| ∅) gives Z = ∅ for every t |
| K-CC | Green | Bs-C at (p,+) (§5): R_1 = (Bk \| Bk) is the product. R_2 = (Bk \| Sh8), with Sh8 exactly the 8 predicted shell sites in the second slice, where the product predicts ∅. ΔE = 32 at t = 0, …, 5 |
| K-FLIP | Green | On T·B0, β_t ∈ {+, −} and f(−B) = f(B), so Z_t = Z(B_t) and the ratio sequence is B0's. X_0 = (−, B): X_3 = T′(+, B) = (+, −B) ≠ X_0 and X_6 = X_0, so the absolute period is 6 |
| K-LF2 | Green | Bw offset 2 (block in columns 2, 3) at (+, p): (∅ \| Bk₂) → (Bk₂ \| V′) → (V′ \| Bk₂) → (Bk₂ \| ∅) → (∅ \| Bk₂), with V′ the vertical shell. This is offset 0's ratio sequence (§5) translated by 2e₁: P_int = 4 at both. Translation by 2e₁ turns the offset-0 state X into T′X, and E(T′X) = −E(X), so ΔE changes sign (32 to −32) while P_int is unchanged |
| K-E | Green where informative | ΔE is constant along every Q1 trace and every Bs trace, checked tick by tick. In Bc and Bw offset 1, ΔE ≡ 0 identically by mirror symmetry, so K-E cannot detect an error there; the independent recomputation (§9) covers those traces. In Bw offset 0 (p,+), ΔE = 16 is verified in closed form for t ≤ 24 |
| K-CONE | Green | On every trace the support at t lies within graph distance t of D₀. The Bw fronts advance one row per 2 ticks |
| K-REF | Green | Holds by Λ_Bg-periodicity and admission: on an admitted case D_t ⊆ K ⊆ R* for all t, and R* + v (v = 9e₁ for Bs, 8e₁ otherwise) is disjoint from R* and lies at a period of the background. It adds no independent check |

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
- **O30-start**, from (∅|Q∪h), traced over ticks 0–15; ticks 16–24 by X_{15+k} = ρX_k:
  - X0 = (∅|Q∪h), X1 = (Q∪h|{10,01,11,g}), X2 = ({10,01,11,g}|{10,h}), X3 = ({10,h}|Q∪g), X4 = (Q∪g|{00,11}), X5 = ({00,11}|{00,11,g}), X6 = ({00,11,g}|{00,10,11,h}), X7 = ({00,10,11,h}|{10,01,11,g});
  - X8 = ({10,01,11,g}|{10,01,h}), X9 = ({10,01,h}|{10,01}), X10 = ({10,01}|Q∪h), X11 = (Q∪h|{11,g}), X12 = ({11,g}|{00,10,11,h}), X13 = ({00,10,11,h}|Q∪g), X14 = (Q∪g|∅), X15 = (∅|Q∪g).
  - X15 = ρX0 with ρ: y ↦ 1 − y, so X_{15+k} = ρX_k for k ≤ 9, and no state up to tick 24 equals X0. ΔE = 40.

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
| C8 shell, b, φ0 | (∅\|Q∪h) | O30-start | — | — | — | — | NOT-RETURNED at 24 |
| C9 shell, a, φ1 | (Q∪h\|Q) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |
| C10 shell, b, φ1 | (Q\|Q∪h) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |
| C11 shell, a, φ2 | (Q∪h\|∅) | O30-start, one tick earlier | — | — | — | — | NOT-RETURNED at 24 |
| C12 shell, b, φ2 | (Q\|{h}) | O24 | 24 | 24 | Q∪{h,g} | 1 | CLOCK-CHANGED |

Every K lies in cl₂(D₀), as L-B0 requires.

## 5. Q2: QB2 in the four backgrounds

**Reduced placements (fixed by the plan).**
- Bs: class A, block {0,1}² containing 00 ∈ Π; class B, block {1,2} × {0,1}; class C, block {1,2}².
- Bc: block {0,1}².
- Bw: offset 0, block in columns 0, 1; offset 1, block in columns 1, 2.
- Each at (p, +) and (+, p). That is 12 traces plus K-LF2, within HQ2 = 16.

**Traces** (absolute coordinates). Π = (3ℤ)². Sh8 is the block's 8 shell sites and C4 = {00, 30, 03, 33}. In Bw, S[a, b] denotes columns 0, 1 over rows a..b.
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
- **Bw offset 0 (p,+):** R_{2m} = (S[−m+1, m] | S[−m, m+1]) and R_{2m+1} = (S[−m, m+1] | S[−m, m+1]) for 0 ≤ m ≤ 12.
  - At β = +, the ends of a 2-wide strip have n = 2 and its interior n = 3.
  - At β = p, the sites just beyond the ends have n = 2: one strip neighbour and one minus outer column. Strip sites have n ≥ 3.
  - A_t ≠ ∅ at every even t ≥ 2, so there is no return by 24. ΔE = 16.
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
| Bw 0 (p,+) | NOT-RETURNED at 24 | — | — | — | 16 | −16 |
| Bw 0 (+,p) | 4 | 4 | {0,1} × {−1..2} | 1 | 32 | −8 |
| Bw 1 (p,+) | NOT-RETURNED at 24 | — | — | — | 0 | 0 |
| Bw 1 (+,p) | 8 | 8 | {0,1} × {−1..2} ∪ {−1,2} × {−2..3} | 3 | 0 | 0 |
| K-LF2: Bw 2 (+,p) | 4 | 4 | as Bw 0 (+,p) | 1 | −32 | +8 |

**Derived facts outside the frozen stage (enter no label).**
- C8 and C11 return at tick 30: X_{15+k} = ρX_k gives X30 = ρ²X0 = X0.
- In Bw 0 (p,+), the induction above holds for every m ≥ 0, so the deviation grows by one row at each end every 2 ticks without bound.

Both are derivations beyond the 24-tick window, not traces. The plan's labels use NOT-RETURNED for these cases.

## 6. Q3

FLIP-BLIND, as the plan decides by L-FLIP. K-FLIP is green: QB2's ratio sequence is identical in B0 and in T·B0, with absolute periods 3 and 6.

## 7. Q4

- **Admitted set.** The 10 returned listed Q2 traces plus B0's settled case: 11 cases. Each has K ⊆ R* = {−3..4}², so no case is K-OUTSIDE-R. K-LF2 is a control, not a case. Bw 0 (p,+) and Bw 1 (p,+) are outside Q4 as NOT-RETURNED. Admitting also the 10 returned Q1 classes and K-LF2 leaves every record pairwise distinct and the label unchanged.
- **Q4a.** The admitted cases' R* records are pairwise distinct at t = 0, because their background patterns or insertion phases around the block differ. So the record determines the case and hence P_int (ker R* ⊆ ker P_int). This carries no evidence that P_int is read from the record's dynamics, or that any reading procedure exists.
- **Q4b.** CLOCK-SEPARATES holds by definition on admitted cases (D_t ⊆ R*, P_J ≤ 24), since P_int is defined from the ratio sequence the record contains.

## 8. Labels (first match)

- **Q1: CLOCK-CHANGED-IN [C1].** Rule 2: C1, the first listed class, returns with P_int = 12 ≠ 3. Of the 12 classes, 10 return, with P_int 6, 12 or 24, and none keeps P_int = 3. C8 and C11 are NOT-RETURNED at 24.
- **Q2: CONFIG-ONLY [Bs-A (p,+), P_int 12, against Bs-A (+,p), P_int 14] · NOT-RETURNED[Bw 0 (p,+), Bw 1 (p,+)].**
  - Rule 2 fires within Bs at the first listed pair.
  - It fires again on the equal-energy pair: Bc (P_int 3) against Bw 0 (+,p) (4) and Bw 1 (+,p) (8).
  - Every Bs placement differs between its two insertion phases: 12/14, 8/10, 8/10.
- **Q3: FLIP-BLIND** (decided in the plan; K-FLIP green).
- **Q4: PERIOD-IN-LOCAL-RECORD [CLOCK-SEPARATES; K-OUTSIDE-R: none].** Rule 3 fires because the admitted cases' R* records are pairwise distinct at t = 0, so the record determines the case and hence P_int. The label carries no evidence that P_int is read from the record's dynamics, or that any reading procedure exists. CLOCK-SEPARATES holds by definition on admitted cases (D_t ⊆ R*, P_J ≤ 24), since P_int is defined from the ratio sequence the record contains.

**Productivity (§A.31, plan §8).** Q2's CONFIG-ONLY test is decided, so the stage meets the bar.
- The decided fact is stronger than a restatement: within one background and one placement, the insertion phase of the background alone changes P_int.
- This is recorded as assumption watch **AW-Q2**: P_int is not a function of the background and placement alone, and any energy attribution must fix the insertion phase. Its qualifiers:
  - the structure's insertion phase is fixed at (+, B);
  - the embedding is the product embedding (AW-Q1);
  - 2 of the 6 relative phases between the structure's 3-cycle and the background's 2-cycle were tested;
  - in Bs-A and Bs-B the phase change co-varies with ΔE (24 against 16; 24 against 32).

  Bs-C is the equal-ΔE witness: ΔE = 32 at both phases, P_int 8 against 10. There E_nbhd differs (−48 against −32).
- Among the sources read in L0 (§2), Montalva-Medel, Rica and Urbina gives QB2 on the uniform background only and treats no phase or background dependence. No novelty is claimed. Of the L0 sources only Montalva-Medel, Rica and Urbina was read, and it does not treat the phase or background dependence; the other sources were not read.
- On the listed backgrounds, placements and phases, under the product embedding, P_int is not a function of the background's energy per site. Bc against Bw 1 (+,p) shows that it is not a function of energy per site, ΔE and E_nbhd together either. No energy attribution follows from this catalogue.

## 9. Independent recomputation

The independent hand review at `3eb5f7c2` checked every trace and label and agreed with every value. Its coverage per case:
- O12: ticks 0–6 direct, 7–12 by point reflection.
- O6 and O24: direct, in full; classes C3 to C12 by orbit membership.
- Bs and K-CC: direct, in full. Bw 0 (+,p) and K-LF2: direct. Bw 0 (p,+): by induction. Bw 1: by row reduction under σ and ρ.
- O30-start: ticks 0–15 direct; ticks 16–24 by X_{15+k} = ρX_k.
- Bc: by C_Q at every site.
- This covers the traces where K-E is uninformative: Bw 1 at both phases, and Bc.

## 10. Deviations from the plan, and points it did not decide

1. **L0 order (deviation).** Stage L0 was not performed before the traces, so the §7 checkpoint "L0 precedes every trace" is not met. It was performed late (§2). The labels use no source.
2. **Case-list commit (deviation).** §7 requires a pushed commit carrying the case lists before any trace commit. None was made: the writer had no push access, and the lists were not committed separately before the traces. The frozen plan nevertheless fixes the cases up to symmetry, so no case could have been chosen after results were seen. In the review's equivalence argument:
   - the block stabilizer is transitive on block sites and on shell sites;
   - Bs class B's two variants are related by the diagonal reflection;
   - the Bw offset pairs are related by 2e₁ with L-FLIP/T′.
3. **Scope of Q4's "cases".** Revision 2 of the plan says only "a case". Q4 is evaluated on the admitted set of §7; widening it changes no label.
4. **Behaviour beyond the window.** This is stated once, in §5's derived facts, and enters no label.
5. **K-E coverage.** For Bc and Bw offset 1, ΔE vanishes identically, and the plan supplies no other energy control there. The independent recomputation covers these traces (§9).
6. **Strength of Q4a.** Rule 3 is met by the injectivity of the records at t = 0 (§7, §8).
7. **§6 rows.** The plan's §6 has no rows for CLOCK-CHANGED-IN or CONFIG-ONLY. §11 states what they decide, as the writer's reading of §3's rules.

## 11. Limits

**What CLOCK-CHANGED-IN and CONFIG-ONLY decide.** This is the writer's reading of §3's rules, not a frozen §6 row:
- **CLOCK-CHANGED-IN:** none of the 12 listed single-spin perturbations of QB2 on B0 keeps P_int = 3; 10 return inside cl₂(D₀) with P_int 6, 12 or 24, and 2 do not return within 24.
- **CONFIG-ONLY:** on the listed backgrounds, placements and phases, under the product embedding, P_int is not a function of the background's energy per site, nor of energy per site, ΔE and E_nbhd together. No energy attribution follows from this catalogue.

**Carried from the plan's §6.**
- **Q1.** It does not decide confinement or stability in non-vacuum backgrounds, formation, motion, or larger or thermal perturbations.
- **Q2.** It does not decide:
  - whether any rate dependence is on energy rather than configuration or magnetization;
  - a source-conditioned clock-rate map or a derived local law;
  - the weak-field check (sign, a monopole proportional to ΔE, universality including binding);
  - any G3-B label.
- **Q3.** Every ratio-defined response carries the flip-pair obstruction. It does not decide whether a law restricted to one sector exists, nor any sign relative to E while μ's sign is unfixed (K-C1).
- **Q4.** A finite external record contains P_int, in the model. It does not decide physical reading (an embedded record, a co-located reference clock or the duration of an update), and it does not cover measurement sourcing (NOT PASSED) or retention.
- **B3 and G3-C.** B3 runs under G3-B's frozen rules and R1 as adopted. No outcome here is a G3-B label. G3-C stays gated unless a class reaches G3-B label 4 or 5 under those rules. Every output is a result for the comparative model, carrying the E-g failure and the SEL record.
