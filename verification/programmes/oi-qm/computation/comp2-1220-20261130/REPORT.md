# COMP-2 under OI-COMP-1 (#1220): computational consequences of the A5-PHYS candidate dynamics, report r2.1

**Standing: WIP / UNVERIFIED. Model-written execution of Stages 1 and 2, awaiting independent non-author result review (plan §9 Stage 4).** Stage 1 is source reading and hand algebra (accepted at r1, `1306366a`). Stage 2 is bounded exact computation, run under the owner's authorization; its sources and outputs are committed beside this report (§7). No Lean build; no manuscript, premise or registry change. Nothing is adopted; no candidate is treated as physically established.

**Revision r2.** Adds Stage 2: CK2′ and CK3 run; Q's TGT-0 search; Q's FO2 and CMP2 search to horizon 16. Rows are final under the plan's rules. Stage 1 text is kept except where Stage 2 changes it: §0, §1 (CK2′, CK3), §2, §4, §5, §6, §7, §8, §9.

**Revision r2.1.** Applies the three nits of the result review of r2 at `99d81d1e`: the superseded CK3 implementations are recorded as not retained (§7, D6); the consumer structure is added to the qualifications on Q's verdict (§0); D5 states why CK3 uses the plan's wording. Nothing else changes.

- **Plan.** PLAN.md and EVIDENCE.md rev 1.1 at `18ef7dc8` on `research/comp2-1220-20261130` (PLAN sha256 `e3f7b78b9739fb523d89bd701eb91d5688f4d92f5d6c2a4d3856b3e6b5697593`, EVIDENCE sha256 `8dab7aab7717614b74d62a219df20a637a58523c71c95e4ea91074c1383e0909`). Base `main` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.**
  - Execution: #1220 comment 7283688456 (2026-11-30T15:50:42Z), owner `amaybaum`, quoted: "Confirmed. Increase the execution cap from five to eight lanes and authorize all five new investigations, with the STRING-2 qualification below." The record states: "Execution approved under plan rev1.1 at `18ef7dc8` (research/comp2-1220-20261130), lane 5."
  - Stage 2 and CK2′: #1220 comment 7284221913 (2026-11-30T16:10:01Z), owner `amaybaum`, quoted: "COMP-2: Explicitly authorize Stage 2 bounded exact computation and approve CK2′ as the replacement control. Proceed under the existing plan." and "Neither investigation adopts new physical posits into OI." The record adds: "CK2 is recorded as inapplicable, not passed."
- **A5-PHYS input.** Report revision 1.1 at `5990f8fa`, accepted by the owner (#1049 comment 7283686419, 2026-11-30T15:50:38Z): "First match D1, INCONCLUSIVE; no independent physical justification of fundamental linearity was identified. A5 remains a posit." It is not on `main` at read time (§10).
- **Labels.** As in the plan; [P-here] argued here, unreviewed; [EC-here] exact computation here, unreviewed.

**Goal link (§A.47).** #1220, as in the plan. For each A5-PHYS candidate the unit decides:
- whether a complete non-affine protocol (TGT-AND) is available natively;
- at which level;
- which obstruction the candidate escapes;
- what the interface imports.

No expected outcome is part of the link.

## 0. Outcome

- **Controls.** CK1, CK2′, CK3, CK4–CK9 green. CK2 is recorded as inapplicable, not passed, and is replaced by CK2′ under the owner's approval (§A.41). Every Stage 2 run was repeated and replay-matched elementwise, and rerun at L + 2: all PASS. Rows below are verdicts under the plan's rules.
- **Rows.**
  - W0, W1f, W1: P1 CLOSED within §2.1's alphabets (CK1; CK2′).
  - Q (W4, X1; MS-b; flag MS3): **P2 NATIVE-AND, at the level of mathematical possibility on a record-named member** [EC-here].
    - A complete TGT-AND was found within the preregistered family (empty program, pair (c, c + 1), background c, horizon 2 of the 16 allowed). The first instance computes x1 ∧ x2 at a cell k at tick 1, in ENC2 form. In the same run that output is consumed at two other cells at tick 2, which read (x1 ∧ x2) ∧ x3 and (x1 ∧ x2) ∧ x4.
    - Qualifications carried with the verdict:
      - it lies outside A5-PHYS's M-8 regime in both amplitude (A = 1) and wavelength (single-site inputs);
      - it is local, within radius 2 over two ticks, with no routing;
      - C4 is ABSENT, so operational realization is not reached;
      - AW-COMP2-1 applies;
      - each consumer pairs g1 with a second one-step AND (x1 ∧ x3 or x1 ∧ x4); the read equals g2(g1, x3) with g2 = AND by absorption, because x1 is a factor of g1; g1 is not shown composed with an independent bare bit, nor with g2 = OR; and at amplitude 1 a lone unit is not transmitted (SK3).
  - MS-c: empty.
- **Headline: H-PENDING-A5.** The A5-PHYS report is accepted but not on `main` (plan §4). Once it is on `main`, its D1 gives H-SPLIT (§5), and Q's row appears beneath H-OPEN-NONAFFINE in resolution (ii).
- **Findings.**
  - **(Stage 2) [EC-here; mechanism checked by hand, §2].** At amplitude 1 about c, the rounded update acts on neighbour sums as a threshold: ⌊(s + 1)/3⌋ = 0 for s ∈ {0, 1} and 1 for s ∈ {2, 3, 4}. So two coincident units at a common neighbour give AND, and a lone unit is not transmitted. The complete protocol found is built from this alone. Each consumer combines g1 = x1 ∧ x2 with a second one-step AND, x1 ∧ x3 or x1 ∧ x4, that meets it at the consumer. The composite equals (x1 ∧ x2) ∧ x3 and (x1 ∧ x2) ∧ x4, and x1 is itself fanned out by the geometry.
  - **(Stage 1, unchanged) REG.** The one-step parity read is non-affine iff 3 ∤ A, set by the rounding term (second-difference identity), with amplitude in range and wavelength outside it.
- **Productivity:** gem by G1 (an MS-b member reaching FO2 and CMP2), with G3 thin (§6). Correctness bands unchanged (§A.23).

## 1. Controls

| Control | Known answer | Result | Support |
|---|---|---|---|
| CK1 | Every RD2 read under any rule in `AFF_V`, V = (ℤ/2^k)^K, is affine in `x` or constant | By substitution. ENC2 gives z₀ = z_b + Σ_i x_i (s1 − s0) e_i, with z_b independent of `x` (background, `s0` placements, any PROG2 program). For φ(z) = Mz + β, φ^t(z₀) = M^t z_b + β_t + Σ_i x_i M^t (s1 − s0) e_i. Each component is Σ_i x_i m_i + const in ℤ/2^k. Reduction mod 2 is a ring homomorphism, so the read bit is Σ_i x_i (m_i mod 2) + const over GF(2). A majority over repetitions with an `x`-independent random background returns an affine function or a constant. Green, within §2.1's alphabets | [P-here] by definition; agrees with UNIV-1 Theorem L [W], which is not used |
| CK2 | S1 (SM:240) CLOSED | **Not applicable.** S1 is the ring rule x_i(t+1) = x_{i−1} + x_{i+1} + 1 − x_i(t−1) over ℤ/5. ℤ/5 has no homomorphism onto ℤ/2, so RD2 has no instance. Recorded as inapplicable, not passed (owner, #1220 comment 7284221913) | SM:240 |
| CK2′ (approved replacement) | The same formula on a ring of N sites over ℤ/2, N odd: no fixed point; CLOSED | Worked step at N = 3, over ℤ/2 where −x = x: x_1(t+1) = x_3(t) + x_2(t) + 1 + x_1(t−1), x_2(t+1) = x_1(t) + x_3(t) + 1 + x_2(t−1), x_3(t+1) = x_2(t) + x_1(t) + 1 + x_3(t−1). In phase-space form, φ(u, v) = (v, Av + u + 𝟙) with 𝟙 = (1, 1, 1). From (0, 0) one step gives (0, 𝟙). On paper, a fixed state needs 0 ≡ N (mod 2), which is false; CK1's substitution applies, since the rule is affine. By exact enumeration at N = 3 and N = 5 [EC-here]: no fixed point among the 4^N two-slice states. Over every two-slice background, every ordered pair of distinct input sites, both ENC2 pairs and ticks 0–16, there are 0 non-affine RD2 reads (39 168 reads at N = 3; 3 481 600 at N = 5). Replay PASS. Green | `comp2_ck2p.py` |
| CK3 | Billiard-ball CA: gate, FO2 and CMP2 | Gate green [R-main] (UNIV-1 `checks_F`). FO2 and CMP2 constructed exactly [EC-here] with UNIV-1's block rule, A at (24, 24) and B at (33, 33) on a 64 × 64 torus, horizon 16. The bit A ∧ B appears at tick 5 at (28, 29) and (29, 28). It is consumed at tick 6 at (27, 29) by a particle x3 from (22, 24), reading (A ∧ B) ∧ x3, and at (29, 27) by x4 from (24, 22), reading (A ∧ B) ∧ x4: two disjoint downstream instances in one run, each of degree 3. Replay PASS; no-wrap at 66 × 66 PASS. Green. Four earlier implementations of this control failed to construct or to pass no-wrap (§7, D6) | `comp2_ck3_bbm.py`; UNIV-1 [R-main]; [L] |
| CK4 | `L_{q,1}`, inputs at two neighbours of `k`, tick 1: mod 2 gives XOR; the second bit gives AND | x_k(1) = x1 + x2 − x_k(−1) = x1 + x2 ∈ {0, 1, 2}. Mod 2 gives x1 ⊕ x2, affine: CLOSED under RD2. The second bit is 1 iff the sum is 2, i.e. AND: IMP-RD. Green at q = 4 and q = 2^16 | [P-here] |
| CK5 | Ancilla preset to x1 ∧ x2 | IMP-PREP: green | definition |
| CK6 | AND computed between separate reads | IMP-FF: green | definition |
| CK7 | A member chosen for its AND map | P4: green | definition |
| CK8 | CK3's gate without fan-out or routing | TGT-0 met (A∧B); FO2 absent; P3 GATE-ONLY: green. Run on paper (D2) | [R-main] |
| CK9 | Labellings in range are translations; verdicts agree | Each labelling in range is a translation by some t, so π ∘ τ⁻¹ = π + (t mod 2); t is even (c = 2^15). Green | [P-here] |

**Neutrality check.** No verdict text infers simulation cost from determinism, reversibility or finiteness, and no finite search result is stated as an impossibility or as universality: green.

## 2. Rows

| Row | Member source | First match | Level and flags |
|---|---|---|---|
| W0 (`LIN_V`), class-wide within §2.1 | MS-a | P1 CLOSED (CK1), whatever N-a's resolution in §2.1's alphabets. An N-a resolution at odd q or on another site group is not covered | — |
| W1f (`AFF_V^fix`), W1 (`AFF_V`), class-wide within §2.1 | MS-a | P1 CLOSED (CK1; CK2′) | — |
| M-lin; Main's A5 model (q = 2^16, α ≡ 3⁻¹) | Diagnostic: rejected at M-8 under H-bridge, (L0)–(L3), (T) (A5-PHYS report §5.1) | P1 CLOSED (CK1) | diagnostic only |
| W4, X1 (W3 merged): Q = R_{2^16} on ℤ³ | MS-b (SM:294; Main:738 (v)) | **P2 NATIVE-AND** [EC-here] | Mathematical possibility on a record-named member; flag MS3 (A5-PHYS: "does not count for D3"); outside M-8's regime in amplitude and wavelength; AW-COMP2-1; component table below |
| W4, X1: MS-c | None. No member counts toward A5-PHYS's first match | — | — |

**Q, TGT-0 (Stage 2 search, plan §9) [EC-here].**
- **Family.** Input pairs at l1 separation ≤ 4, using the 10 canonical displacements under the cubic point group. ENC2 pairs: all 20 ordered pairs from {c, c ± 1, c ± 2}. Empty program; ticks ≤ 8; L = 21.
- **Result.** 80 of 200 configurations reach TGT-0 (6 420 hits in all).
  - Hits occur for displacements (1, 1, 0), (2, 0, 0), (2, 1, 1), (2, 2, 0), (3, 1, 0) and (4, 0, 0).
  - None occur, within this family, for (1, 0, 0), (2, 1, 0), (1, 1, 1) or (3, 0, 0); this is a bounded statement only.
  - ENC2-form hits occur only for (1, 1, 0) and (2, 0, 0), with the pairs (c, c ± 1) and (c ± 1, c).
- **Known answer reproduced.** The plan's §11 answer is reproduced: for d = (1, 1, 0) and pair (c, c + 1), the hits include tick-1 hits at the two common neighbours (1, 0, 0) and (0, 1, 0) of inputs at (0, 0, 0) and (1, 1, 0), in ENC2 form.

**Q, FO2 and CMP2 (Stage 2 search, horizon 16, L = 37 = 2(16 + 2) + 1) [EC-here].**
- **Phase A.** Inputs x1, x2 only, all 200 configurations: 12 have an ENC2-form g1 instance at ticks ≤ 15.
- **Phase B.** For those 12, x3 is placed at every other cell of the l∞ ball of radius 2 (1 476 runs, 8 inputs each). Result: 3 104 CMP2 consumers at 328 g1 instances.
- **FO2.** 13 856 candidate pairs. The first verified joint run, the 8th test, uses pair (c − 1, c). SK1 confirms the same protocol with pair (c, c + 1) (3rd test).
- **The protocol (pair (c, c + 1)), relative to the centre:**
  - Cells and timing:
    - x1 at (0, 0, 0) and x2 at (1, 1, 0);
    - x3 at (−2, 0, 0) and x4 at (0, −1, −1);
    - g1 at k = (0, 1, 0) at tick 1;
    - consumers at m_a = (−1, 1, 0) and m_b = (0, 1, −1) at tick 2.
  - RD2 tables over (x1, x2, x3, x4) in product order:
    - k: 0000000000001111 (x1 ∧ x2);
    - m_a: 0000000000000011 ((x1 ∧ x2) ∧ x3);
    - m_b: 0000000000000101 ((x1 ∧ x2) ∧ x4).
- **Hand check (RZ about c, UNIV-1 Lemma 2.1, one direction) [P-here].**
  - Every cell starts with previous slice 0, and the input cells hold x_i.
  - At tick 1: y_k = ⌊(x1 + x2 + 1)/3⌋ = x1 ∧ x2. The cell (−1, 0, 0), a neighbour of x1 and x3, holds x1 ∧ x3. The cell (0, 0, −1), a neighbour of x1 and x4, holds x1 ∧ x4. Every other neighbour of m_a or m_b holds 0, since a lone unit gives ⌊2/3⌋ = 0.
  - At tick 2: y_{m_a} = ⌊((x1 ∧ x2) + (x1 ∧ x3) + 1)/3⌋ = x1 ∧ x2 ∧ x3, and likewise y_{m_b} = x1 ∧ x2 ∧ x4.
  - The computed tables agree.

**Robustness for Q.** Both FO2 and CMP2 are met, and P2 is printable (CK3 green). No open node changes the first match. REG and LABELS bear on the level and flags only.

**Component table for Q's row (plan §3).**

| Component | Status | Source |
|---|---|---|
| C1a | PROVED, relative to an externally supplied instance (IS-1) | definition |
| C1b | CONDITIONAL [A5-PHYS declared background c = ⌊q/2⌋, H-bridge] | A5-PHYS report §4 |
| C1c | not applicable beyond the fixed finite target | — |
| C2 | TGT-AND met by the member's own update at every tick (T-exec by definition): gate, FO2 and CMP2 in one run [EC-here]. Conditional on H-R (the update is R_q) and BG2 | §2, §7 |
| C3 | not needed | — |
| C4 | ABSENT: no record-formation source for nonlinear members; the outputs are read at designated ticks only and are not held (O-ACC-EXEC open) | plan §3 |
| C5 | Error 0 on the deterministic background; native error source ABSENT. A noisy exterior erodes the background at about light-cone speed (UNIV-1 [EC C3]) | [R-main] |
| C6 | Carrier ℤ³ with pair alphabet (ℤ/2^16)²; 4 input cells; program 0; 2 ticks; 3 designated reads; 1 repetition; 16-bit values. Pinning on the light-cone base: UNIV-1's Node 4 formula gives 16(\|B_2\| + \|B_1\|) = 16·(25 + 7) = 512 bits of D(p₀‖u) per output site at T = 2. No preprocessing | [R-main] |

The weakest component is C4 (ABSENT). Operational realization is not reached.

## 3. Node REG (plan §7.3; SK4) [P-here]

**Setting.**
- Q about c = 2^15, ENC2 pair (c, c + A) with 1 ≤ A < 2^14. Then |y| ≤ 2A < 2^15, so Lemma 2.1 applies.
- Inputs at e1 and e2; the read is at a common neighbour at tick 1.
- By substitution, y_k(1) = f(x1, x2) = ⌊(A(x1 + x2) + 1)/3⌋. So f(0,0) = 0, f(1,0) = f(0,1) = ⌊(A + 1)/3⌋, and f(1,1) = ⌊(2A + 1)/3⌋.

**Claim.** The RD2 bit f mod 2 is affine iff f(0,0) ⊕ f(1,0) ⊕ f(0,1) ⊕ f(1,1) = 0. Since the two middle terms are equal, this holds iff ⌊(2A + 1)/3⌋ is even.
- A = 3m gives 2m: affine.
- A = 3m + 1 gives 2m + 1: non-affine (AND for m even, OR for m odd).
- A = 3m + 2 gives 2m + 1: non-affine (OR for m even, AND for m odd).

So the one-step read is non-affine iff 3 ∤ A, throughout 1 ≤ A < 2^14. That range includes amplitudes in A5-PHYS's range 1 ≪ A ≪ q as well as small A.

**Second-difference identity (the proof that the rounding term sets the bit).** Write ⌊(s + 1)/3⌋ = s/3 + r(s), with r(s) = 0, −1/3, +1/3 for s ≡ 0, 1, 2 (mod 3) (A5-PHYS report §5.4). Then f(1,0) = A/3 + r(A) and f(1,1) = 2A/3 + r(2A), so

f(1,1) − 2f(1,0) = r(2A) − 2r(A).

The linear parts, which are the part the leading-order rule keeps, cancel exactly. Since f(0,0) = 0, the parity f(0,0) ⊕ f(1,0) ⊕ f(0,1) ⊕ f(1,1) equals (f(1,1) − 2f(1,0)) mod 2 = (r(2A) − 2r(A)) mod 2. That is 0 for A ≡ 0, 1/3 + 2/3 = 1 for A ≡ 1, and −1/3 − 2/3 = −1 for A ≡ 2 (mod 3). This reproduces the claim from the rounding term alone.

**Relation to M-8: amplitude in range, wavelength outside it.**
- A5-PHYS's leading-order description (report §5.4) is y = Aη with η(t+1) = (1/3) Σ_nn η(t) − η(t−1) + O(1/A), stated at leading order in the amplitude and at long wavelength. Its linear part, applied here, gives y = A(x1 + x2)/3, affine in `x`, and fixes y only to within O(1).
- The RD2 bit is the parity of the integer y. By the second-difference identity it is set by the rounding term r, which that description drops, not by the linear part.
- The inputs are single-site and the read is after one tick: the shortest wavelength there is. The configuration meets M-8's amplitude condition (ε = 1/A small for large A) and not its long-wavelength condition.
- Hence:
  - (i) at the shortest wavelength, gate-level non-affinity of R_q does not fade as the amplitude grows into M-8's amplitude range; it is not shown inside the M-8 regime, whose long-wavelength condition this configuration does not meet;
  - (ii) it lies entirely in the term the H-bridge description drops;
  - (iii) an observer whose reads resolve y only to the accuracy of the linear part sees an affine response.
- **Stage 2's protocol (REG for the P2 row).** Amplitude A = 1 and single-site inputs, so it is outside M-8's regime in both amplitude and wavelength.

**Assumption-watch marker AW-COMP2-1 (scoped to R_q).**
- The non-affine RD2 bits of R_q found here, the Stage 2 protocol included, rest on two assumptions:
  - (a) unit read resolution, i.e. the parity of the integer cell value, which the leading-order description does not supply;
  - (b) single-site encoding of each input, which places the configuration at the shortest wavelength, outside M-8's long-wavelength condition.
- Any later claim that R_q computes natively must state both.
- These are named reading and encoding assumptions, not posits, and they are not proposed for adoption.

**Scope.** REG's claim is gate level only: one step, one cell. The derivation uses Lemma 2.1 in its proved direction and the background c. A5-PHYS discloses that c was chosen knowing AW-UNIV-1 (SK2).

## 4. Skepticism pass on Q's P2 row (plan §10)

- **SK1 (relocation).**
  - The background is BG2's c, the program is empty, and the encoding pair (c, c + 1) carries the protocol (comp2_q_sk1.py).
  - The first verified run used (c − 1, c). Q is odd under y → −y (⌊(1 − s)/3⌋ = −⌊(s + 1)/3⌋) and parity is unchanged by negation, which, with the exchange of s0 and s1, relates the four pairs (c ± 1, c), (c, c ± 1) that share the pattern.
  - No replacement removes the capability; it is the rule's.
- **SK2 (selection).**
  - Q is named in SM:294 and Main:738 (v), before this plan. The background c is declared in A5-PHYS report §4.
  - Recorded: A5-PHYS discloses that c "was chosen knowing UNIV-1's marker AW-UNIV-1: Q's vacuum at 0 is explosive, and its mid-alphabet background is exactly RZ".
  - The search family (placements, pairs, horizon) was preregistered at plan §9. The specific placement was found by search within it, and the criteria used to recognize a gate instance were fixed at execution before the searches ran (D5).
  - G-SEL does not trigger.
- **SK3 (triviality).**
  - TGT-0 alone is definitional for Q. TGT-AND is not: it needs a second level and two consumers in one run.
  - Maximum skepticism: the composite is built from the same one-step threshold applied twice, and each consumer reads g1 together with a second one-step AND (x1 ∧ x3, x1 ∧ x4), not x3 itself. Under the plan's definitions the second instance consumes g1 and reads g2(g1, x3), so CMP2 holds. A stricter reading, in which the consumer's other input is x3 alone, is not met by this instance. In Q at amplitude 1 a lone unit is not transmitted, so a bare input cannot reach a consumer by one step.
- **SK4 (regime).** Outside M-8's regime in amplitude (A = 1) and wavelength (§3). The capability is at the scale the H-bridge description discards.
- **SK5 (labels).** CK9 applies; no flag.
- **SK6 (size).** Every Stage 2 run was repeated and rerun at L + 2 with every cell shifted by one; all elementwise equal. The protocol is local (radius 2, two ticks).

## 5. Headline

**H-PENDING-A5.** The A5-PHYS report is accepted but not on `main` (plan §4: "until it is accepted and on `main`"). Every row is conditional on its candidate surviving A5-PHYS.

**Lookup once the report is on `main` (D1, nodes N-a to N-d): H-SPLIT, keyed to the class of the member that carries M.**
- **(i)** N-a and N-c positive, N-b negative: the carrier is linear → H-CLOSED (CK1, within §2.1's alphabets).
- **(ii)** N-b and N-c positive (with N-d for X1, W3): the carrier is non-affine → its MS-c row if it counts, otherwise H-OPEN-NONAFFINE.
  - With MS-c empty at present, this gives H-OPEN-NONAFFINE: "the justified class admits non-affine members; native computation at physical selection needs a member selection A5-PHYS does not make".
  - Q's row is printed beneath it: P2 NATIVE-AND at mathematical possibility on a record-named member, MS3, outside M-8's regime.
- **(iii)** Both positive: one headline per carrier, as in (i) and (ii).
- **(iv)** N-c negative, or both N-a and N-b negative: D4 → H-CONDITIONAL.

Every case carries:
- "instance supplied externally (IS-1)";
- C1b CONDITIONAL;
- C4 ABSENT or CONDITIONAL [O-ACC-EXEC];
- the kind of linearity A5-PHYS supports: approximate, at O-lift.

## 6. Productivity and passes

- **Excluded first:** the known answers of plan §6 and §11 (rows W0, W1f, W1; Q's TGT-0 at A = 1).
- **G1** (an MS-b or MS-c non-affine member reaching FO2 or CMP2): **met** [EC-here].
  - Q reaches both in one run within the preregistered family.
  - After the skepticism pass the result is kept with its qualifications: mathematical possibility only (MS-b, MS3); outside M-8's regime in amplitude and wavelength; local, with no routing; consumers built from a second one-step AND (SK3); C4 ABSENT.
  - Classification: NEW.
- **G3:** met, thinly (Stage 1, §3).
- **Gem by G1.**
- **Passes:**

  | Pass | Content | NEW |
  |---|---|---|
  | 1 | controls | CK2 inapplicability (plan defect, resolved by CK2′) |
  | 2 | rows W0, W1f, W1 | — |
  | 3 | Q TGT-0, REG | AW-COMP2-1 |
  | 4 | Q FO2, CMP2 | TGT-AND in Q (threshold mechanism) |
  | 5 | skepticism pass | consumer structure (SK3) |
  | 6–8 | re-checks of the rules, headline and lookup | none |

  The stop rule is met.

## 7. Stage 2 method, recipe, and deviations

**Sources and outputs** (committed beside this report). numpy 2.5.3; exact int64 arithmetic; no floating point in any verdict. The recipe is `python3 -I <script>` from the directory holding the sources. Each script exits 0 iff its replay and no-wrap checks pass and its control is green.
- `comp2_lib.py`: Q's exact step on representatives; the TGT-0 placements and families.
- `comp2_ck2p.py`: CK2′, giving `out_comp2_ck2p.txt`.
- `comp2_ck3_bbm.py`: CK3, giving `out_comp2_ck3_bbm.txt`.
- `comp2_q_tgt0.py`: Q's TGT-0 search, giving `out_comp2_q_tgt0.txt`.
- `comp2_q_compose.py`: Q's FO2 and CMP2 search, giving `out_comp2_q_compose.txt`.
- `comp2_q_sk1.py`: SK1, giving `out_comp2_q_sk1.txt`.
- `comp2_ck3_bbm_v1.py` to `_v4.py`: superseded CK3 implementations, not retained (D6). Their sha256 values are listed as provenance only: v1 `c652eecb71d4b35cce003a20acd4344f1c7e84f357f34a6f88951d0ea71e799d`, v2 `87517b0076817878dbed61f5530138c25a59f1ebfc2bcf7e8b6c0011c341a03f`, v3 `34b6a8cff67ff11fe31f8a7083638ba986da837bfe20490216fdeb43fcdc4627`, v4 `ade961e12bd40a558df3ef70e77ba6b1996101c4be824ed717c00aca77c4ba9e`.

Run in this order, the final pipeline took 227 s on 4 cores.

**Deviations.**
- **D1 (resolved).** Stage 2 was not run at r0 and r1 for want of an approval naming it. It is now authorized (#1220 comment 7284221913).
- **D2.** CK8 was run on paper (Stage 1).
- **D3 (resolved).** CK2 is inapplicable; CK2′ was approved by the owner and is green.
- **D4.** REG was evaluated analytically over the pairs (c, c + A) (Stage 1).
- **D5, criteria fixed at execution.** The plan defines FO2, CMP2 and TGT-AND (§2.2, §2.3) but not how a search recognizes a gate instance. Before the searches ran, the following were fixed (script headers):
  - a g1 instance is a cell and tick with an odd-weight RD2 bit of (x1, x2) only, in ENC2 form;
  - it is consumed by a dependency neighbour at the next tick reading g2(g1, x) with g2 odd-weight and degree 3;
  - FO2 is two such consumers in one joint run, at distinct cells, with distinct extra inputs.

  For Q, FO2 additionally required both consumers to read the same cell k (stricter than the plan). For CK3 the plan's wording was used (k_a ≠ k_b allowed), since one particle can be consumed only once. Q's protocol meets both readings.

  CK3's looser criterion is forced by particle conservation in the billiard-ball model, where a bit carried by one particle can enter only one collision. Q's protocol meets both the looser criterion and the stricter same-cell criterion.
- **D6, CK3 revised four times after outcomes.**
  - v1: FO2 with k_a = k_b, no success in 2 000 tests.
  - v2: the plan's FO2, plain sorted order, no success in 2 000 tests.
  - v3: distinct cells first; FO2 found at the first test, but the L + 2 check shifted by one cell, which breaks the block partition's parity, and failed.
  - v4: unshifted check; failed because the 40-tick horizon let outgoing particles wrap the 64-torus.
  - Final: horizon 16, as for Q. Green.

  The control's known answer comes from the literature. The revisions changed the search order, the horizon and the no-wrap check, not the criterion that decides consumption. The docstrings of v1–v3 describe the L + 2 check as a shift by (2, 2), while their code shifts by one cell. The sources and outputs of v1–v4 were not retained: their sha256 values (§7) are provenance only, and this history rests on the executor's account. No surviving claim needs them (§A.42 item 5): CK3's verdict rests on the final implementation and its output, which are retained.
- **D7, search restrictions within the family.**
  - TGT-0 uses canonical displacements under the cubic point group; the rule is invariant under it.
  - For FO2 and CMP2, x3 and x4 range over the l∞ ball of radius 2 about the centre (r = 2, L = 37).
  - Phase B searched x3 only for the 12 configurations whose x3-free runs had an ENC2-form g1 instance. This is a stated restriction, not an exhaustive search of every configuration with x3.
  - FO2 joint tests stop at the first verified success, with at most 2 000 tests.
- **D8, families not searched.** Single-cell constants and UNIV-1's and UNIV-2's gadget families were not searched: the first match was reached with the empty program.
- **D9, budget.** The final pipeline ran in 227 s, within the plan's 10-minute local budget. Cumulative local computation, including the superseded CK3 runs (about 6 minutes) and a first run of the composition search whose source differed only in output formatting (about 3 minutes), was about 13 minutes.
- **D10, output-formatting edit.** `comp2_q_compose.py` converts numpy integers to Python integers for printing; that edit was made after its first run. The final output is from the edited source; the results are identical.

## 8. Does not establish

- That R_q, or any alternative to A5, is the physical substratum. Q is a record-named member carrying MS3, and no member counts toward A5-PHYS's first match.
- Any capability inside M-8's regime: the protocol is at amplitude 1 and the shortest wavelength.
- Routing, scalable composition, universality or simulation cost (#1461). TGT-AND is two levels deep, local, and unrouted.
- Record formation or operational read (C4 ABSENT).
- That configurations without hits in the search family are impossible. Every negative here is bounded to its family.
- Anything at odd q.
- That an observer can or cannot make unit-resolution reads. AW-COMP2-1 names the assumptions only.

## 9. Verification status and remediation (§A.46 item 4)

| Claim | Status | Missing | Issue | Resolves it |
|---|---|---|---|---|
| CK1, CK4 and CK9 substitutions; §3 REG; §2 hand check | author hand algebra [P-here] (REG accepted at r1) | independent result review of r2 | #1220 | recorded review |
| CK2′, CK3, Q TGT-0, FO2 and CMP2 | exact computation [EC-here], replay and no-wrap PASS | independent rerun and review | #1220 | recorded review; rerun from `main` |
| Rows (§2) | by the plan's first-match rule | review | #1220 | recorded review |
| Headline | H-PENDING-A5 | A5-PHYS report on `main` | #1049 | landing |

## 10. Off-`main` references (§A.42 item 8)

| Reference | Claim | Classification |
|---|---|---|
| Plan rev 1.1, `18ef7dc8` | this execution's rules | lands with this report, in the same directory |
| Stage 2 sources and outputs | §1, §2, §7 | land with this report; reproducible from `main` by the recipe |
| A5-PHYS report revision 1.1, `5990f8fa` (accepted, not on `main`) | BG2's c, ε = 1/A, rejections, MS3, D1 and N-a to N-d (§2, §3, §5) | Support off `main`: a gap. Closed by that report landing on `main` no later than this one; otherwise this report lands with H-PENDING-A5, as printed, and no claim rests on it |
| UNIV-1 `univ_checks.py` (on `main`) | CK3's block rule, copied | support on `main` |
| A5-PHYS plan r3.3, `45cea5c4` | definitions | provenance (restated in the plan) |
| COMP-IFACE-1 rev 3, `475225c8` | definitions | provenance |
| Owner records #1220 c.7283688456 and c.7284221913, #1049 c.7283686419 | authorization; acceptance | [Iss], quoted with author and time |
