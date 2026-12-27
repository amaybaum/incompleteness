# O-ACC / O-REC successor under #914: result of the frozen plan

**Standing.** Execution record of the plan `QM-ACCREC-PLAN.md` frozen at `6149ddd155260ecd5bd43c91a400319854969c14`, with its audit and review in the same directory. Owner rulings at freeze (#914 c.7309075191, as relayed to the executing session; the landing record should quote the comment with its author and time, §A.42 item 7): OQ-3, Part A on paper and Part B as one small exact script for the plan's deterministic runs and controls only; OQ-4, the unit runs under #914, coordinated with #1032; OQ-2, H-RDY is a named provisional hypothesis, to be investigated as far as this unit's outputs allow. Author record; independent result review outstanding (plan §9). Nothing here adopts a premise, changes a manuscript, or moves O-ACC or O-REC.

**Generated outcome.**
- Part A: S-AFF **VERIFIED**; S-COPY **VERIFIED** as a hypothesis check, carrying O-P2G's status (model review only; independent verification outstanding); S-THR **VERIFIED** (disclosed in advance; not an informative output).
- Part B headline: **VOID**. K1 did not return its known answer. K2, C-PASS, C-TRANS and C-NULL returned theirs. No placement is scored, and the b = 1 with-block runs were not executed (plan §9 stop rule).
- Obstruction (§4 below): the frozen data table cannot meet K1. It requires UNIV-1's W2 background exactly and the mirror image of UNIV-1's W2 signal. The mirror image of UNIV-1's signal lives only in the mirror-image background, which is not UNIV-1's background at any translation or time phase. The plan was not repaired.
- Readiness (OQ-2), evaluated on the b = 0 runs, which carry no probe: δ = 2, k ∈ {0, 1} READY; the other six placements NOT-READY. This matches the plan's disclosed expectation.

## 1. Part A (paper)

Each statement is proved in one direction only (§A.34). No converse is claimed.

### S-AFF: VERIFIED [P-here, exact algebra]

*Statement.* Let φ(z) = Mz + β be an affine map on a product of abelian groups, with M an additive endomorphism; bijectivity is not used. Let the with-block initial states be z_i = b + r + p_i and the free initial states b + p_i (i ∈ {0, 1}), where r is the block pattern minus background on the block sites, and the probe support is disjoint from the block. Then for every t, φ^t(b+r+p_1) − φ^t(b+r+p_0) = φ^t(b+p_1) − φ^t(b+p_0). Hence at no tick do R1's W-difference (with block) and DS (no W-difference in the free runs) hold together.

*Proof.* By induction, φ^t(z) = M^t z + β_t with β_t = Σ_{s<t} M^s β. Both differences equal M^t(p_1 − p_0). The W-slice at tick t is the image of the state under a group homomorphism (projection onto the current slice, restricted to W), so the two W-differences are equal. At a window tick where R1's difference is nonzero, the free-run W-slices differ there, so DS fails at that tick. ∎

*Scope.* E1* (E1 with d = 3, q = 2^16, α = 3⁻¹ mod 2^16, F(u,v) = (v, Av − u)) is linear on (ℤ/2^16)^{ℤ³} × (ℤ/2^16)^{ℤ³}, so S-AFF applies at every placement; no evaluation is run (plan §4, Part B comparison). Under §A.31 this is ELABORATING: it is superposition.

### S-COPY: VERIFIED as a hypothesis check [P-here], resting on O-P2G D1–D2 [P-main, model review only; independent verification outstanding]

*Hypothesis check for R_q.* The state space is S = X × X with X = (ℤ/2^16)^{ℤ³}, a compact metrizable abelian group, so it is standard Borel. Write R(y)_i = ⌊(Σ_{j∼i} y_j + 1)/3⌋ mod q, evaluated on the representatives 0…q−1. Each coordinate of R depends on six coordinates of y, so R is continuous. Then:
- R_q is φ(x, y) = (y, R(y) − x): copy form, with inverse ψ(x′, y′) = (R(x′) − y′, x′). One checks φ∘ψ = id and ψ∘φ = id by direct substitution.
- Each fibre x ↦ R(y) − x is inversion followed by translation. On a compact abelian group both preserve Haar probability β ([O-Haar] of O-P2G), so F(·, y)_*β = β for every y. This is H-eq(β)'s fibre condition, with equality.

*Consequence, one direction.* By O-P2G D2, a prior μ ~ β⊗β propagates (μ_t ~ β⊗β for every t ∈ ℤ) and gives H-ac(t) at every tick. By D1, no function f of the state that is nontrivial (not μ-a.e. constant) is recovered exactly from current-slice readouts at two consecutive ticks. The probe bit b is a function of the initial state; it is nontrivial under such a prior, and x(t)|_W is a current-slice readout. So RT (b recovered from x(t)|_W and from x(t+1)|_W) fails at every t, and so does any exact form of R2 that recovers b on two consecutive window ticks.

*Scope.* This statement covers only priors equivalent to product Haar. Part B's prior is the atomic pin H-RDY ∧ H-BG, singular to β⊗β, so S-COPY does not bear on it; compare O-P2G D4. O-P2G's D1 and D2 carry model review only, so this verdict carries that status.

### S-THR: VERIFIED [P-here] from UNIV-1 Lemma 2.1 [W, one direction, values within the window]

*Statement and proof.* In RZ, y(t+1) = G(s(t)) − y(t−1), with G(s) = ⌊(s+1)/3⌋ (UNIV-1 Lemma 2.1 embeds RZ into Q at c = 2^15 while |y| < 2^15).
- G(−1) = G(0) = G(1) = 0, G(2) = 1 and G(−2) = −1, and G is monotone, so G(s) = 0 iff |s| ≤ 1.
- Take two runs that agree at a site i through tick t. At t+1 they differ there exactly when G(s⁰) ≠ G(s¹), which needs |s| ≥ 2 in at least one run.
- With all values in {−1, 0, 1}, a neighbour sum with |s| ≥ 2 needs at least two nonzero neighbours of the same sign. With at most one nonzero neighbour of each sign, s ∈ {−1, 0, 1}.
- Let a block site agree between the runs at t₀−1 and t₀, and let its only nonzero neighbour in both runs at every tick be one wire site with |y| ≤ 1. Then |s| ≤ 1 at every tick, and induction gives agreement at every tick: the site is never written. ∎

The proof was known before execution and is reported as fixed in advance (OQ-5). The readiness failures of §3 are instances of this mechanism: each first deviation follows a neighbour sum of ±2 at an off-line site.

## 2. Part B: method, runs and controls

**Evaluator.** Q itself (mod 2^16, on representatives), on ℤ³, in exact Python integers. Sparse evaluation is exact: a site whose previous value and six neighbours are all c gets (6c+1)//3 − c = c, because 6c = 3q. The wire is the segment |x₁| ≤ 200 of ℤe₁. A site with |x₁| ≤ 200 − t agrees at tick t with the infinite-line evolution (range-1 causal cone; `papers/Main.md:370`). Every read is at |x₁| ≤ 103, which covers the cone of W and of the signal through the horizon t₀ + 97 (P3).

**Data (plan §4, as frozen).**
- Wire at t₀: UNIV-1's line_W2 background. Previous slice on odd sites (−1 at x ≡ 1 mod 4, +1 at x ≡ 3); current slice on even sites (−1 at x ≡ 0, +1 at x ≡ 2).
- Signal: UNIV-1's window (−1,−1,−1,1 | −1,−1,−1,1) travels toward −e₁ (UNIV-1 E2), so its mirror image is used. A reflection preserves the phase convention (previous slice on odd sites) only if it is about an integer point. Window site o+j is placed at −8−j, so the nearest site to the block is at e₁ = −8. At t₀ the window reads, from x = −15 to −8: previous slice +1, −1, −1, −1 at x = −15, −13, −11, −9; current slice +1, −1, −1, −1 at x = −14, −12, −10, −8.
- Block: sites (0,δ,0) and (1,δ,0). State 0 is previous slice (−1, +1) and current slice (0, 0); state k is its k-th iterate under (a,b) → (b,−a). Placements δ ∈ {1,2} × k ∈ {0,…,3}.
- W, contact, cap (t₀+72), T_h = 24 and the labels are as in the plan, implemented once and shared by the toys and Part B.

**Controls.**

| ID | Known answer | Result |
| --- | --- | --- |
| K1 | Free run b = 1 against free run b = 0, through the horizon: a defect on ≤ 3 sites, on ℓ, translated by +2 sites per 6 ticks, line at N(t) behind it | **FAIL** at t₀: the defect (sites where either slice differs) is {−15, −13, −10, −9}, 4 sites. It has at least 4 sites at every tick of the recorded trace (t₀…t₀+30). It leaves {−1,0,1} at t₀+8 and leaves the line at t₀+9 (sites (−10, ±1, 0), (−10, 0, ±1)). Max \|y\| = 9 within the horizon, and 20 853 defect sites at t₀+97. Lemma 2.1's window holds throughout (P4) |
| K2 | Block alone on c, 4 ticks: each site runs (a,b) → (b,−a) → (−a,−b) → (−b,a), with neighbours at c | PASS |
| C-PASS | WRITE-HOLD, t_w = t₀+5 | PASS: contact t₀+2…t₀+4, t_w = t₀+5; (R), R1, R2, Departure and DS hold; R4 = 1 |
| C-TRANS | WRITE-TRANSIENT, failing on R2 alone | PASS: t_w = t₀+5; (R), R1, Departure and DS hold; R2 fails |
| C-NULL | NO-WRITE | PASS |

**Evaluator check (not a plan control).** The free run b = 0 equals the analytic undisturbed background N(t) at every exact site and tick. Together with K2 and the toys, this places the K1 failure in the data, not in the evaluator.

**Procedural checks.**
- P1: only current-slice reads enter D(t), W-slices and labels. K1 compares configurations, both slices, as UNIV-2 K0 does.
- P2: no decoder receives b.
- P3: the exact region is as stated above.
- P4: every value in every executed run stays strictly inside the window 0 < x < q.

**Runs executed:** free b = 0; free b = 1 (K1); block alone (K2); with-block b = 0 at all 8 placements; the three toys (each with its two with-block runs and two free runs). **Not executed:** with-block b = 1 at all 8 placements. The stop rule halts at VOID. The scoring code path exists in the script and runs only when every control is green.

## 3. Readiness precondition (b = 0 runs; reported, not scored)

| δ | k | Readiness | First deviation from (wire N(t) + isolated block orbit + c) |
| --- | --- | --- | --- |
| 1 | 0 | NOT-READY | t₀+2, block site (1,1,0), after a neighbour sum of +2 |
| 1 | 1 | NOT-READY | t₀+1, block site (0,1,0), sum −2 |
| 1 | 2 | NOT-READY | t₀+2, site (−1,1,0), sum −2 |
| 1 | 3 | NOT-READY | t₀+1, site (2,1,0), sum +2 |
| 2 | 0 | **READY** | none through t₀+97; joint state at t₀+4 equals that at t₀ |
| 2 | 1 | **READY** | none through t₀+97; joint state at t₀+4 equals that at t₀ |
| 2 | 2 | NOT-READY | t₀+2, intermediate site (1,1,0), sum +2 |
| 2 | 3 | NOT-READY | t₀+1, intermediate site (0,1,0), sum −2 |

Every outcome is decided within 4 ticks, as the plan states. Each NOT-READY site and its sign agrees with the plan's disclosed expectation.

## 4. The obstruction

*Claim [P-here].* No configuration is both the mirror image of UNIV-1's W2 signal and placed in UNIV-1's W2 background under the frozen phase convention.

*Proof.*
- Write the background at t₀ as (P, C): P(x) on odd sites in the previous slice, C(x) on even sites in the current slice, as in §2. Every line site has neighbour sum 0, so each line site runs (a,b) → (b,−a).
- Under the plan's parity convention, translations and time shifts reach only two backgrounds. A shift by 2 sites, or a time shift by 2, negates the background. One tick followed by a shift of +1 returns (P, C); one tick followed by a shift of −1 gives (−P, −C). So the reachable set is {(P, C), (−P, −C)}.
- A parity-preserving reflection is x ↦ 2m − x with m an integer. For m even it gives (−P, C); for m odd it gives (P, −C). Neither is in that set.
- So the mirror image of UNIV-1's whole W2 configuration (background and window) carries the other background chirality. This is the chirality that UNIV-2 uses for its +e₁ signal: there the background has current slice −1 at x = 0 and previous slice +1 at x = 1. ∎

The reading that keeps UNIV-1's background mirrors the 8-site window alone. That window differs from the background on 4 sites, and K1 shows that it is not a signal. The plan fixes both "exactly UNIV-1's written W2 background" and the expected-readiness conventions (wire current slice −1 at site 0, previous slice −1 at site 1), which is UNIV-1's chirality, together with a +e₁ signal. Under those conventions the frozen data cannot pass K1. The data table also states that the background and window are "copied verbatim … into the frozen plan", but the frozen text carries no copy. The values used here are those of UNIV-1 §3 and its `line_W2`.

*Not done (requires an owner decision; listed only to define the obstruction).* Possible changes are: (a) adopt UNIV-2's background chirality and its (+1,+1) pair-flip signal at x = −11, −10 (window −15…−8, UNIV-2 K0); (b) mirror the whole geometry, so the signal approaches from +e₁; or (c) find a +e₁ signal in UNIV-1's chirality. Each changes the frozen data. Each also changes the readiness table, which depends on the wire's chirality through the phase alignment at the junction sites. Each would be a choice made knowing readiness (plan §4).

## 5. Decision rule applied (plan §6, first match)

- **Part A:** S-AFF VERIFIED; S-COPY VERIFIED (with O-P2G's status: model review only, independent verification outstanding); S-THR VERIFIED.
- **Part B headline, rule 1: VOID.** K1 did not return its known answer, and no placement is scored. Generated text: "VOID: control(s) K1 did not return the known answer; no placement is scored."
- **Answer to §1, generated from the verdicts:**
  - "No affine rule has a tick at which correlation on W and register attribution hold together."
  - "Copy-form bijections with measure-class-preserving fibres, R_q included, hold no exact current-slice record at two consecutive ticks under a prior equivalent to product Haar; this rests on O-P2G, which has model review only."
  - Part B: VOID.
- **Scope of the VOID (owner question).** Plan §5 says the *unit* is VOID if any scientific control fails. Plan §6 places VOID under the Part B headline and scores Part A by its own rule, which uses no control. The Part A proofs above use no Part B control. Whether the §5 sentence voids the Part A verdicts is left to the owner. Until the owner decides, the two Part A brackets above should be read as conditional on that decision.
- **Failure classification (plan §6):** failure of the method (VOID). This is not a failure of the tested mechanism, which was not tested, and it is not a no-go.
- **Productivity (§A.31):** no RECORD, and no proved obstruction for a class beyond S-AFF. The result is a recorded non-gem. S-AFF is ELABORATING. The obstruction of §4 concerns the plan's data, not the physics.
- **Pressure test:** not applicable (no WRITE-HOLD).
- **Correctness bands:** unchanged. Neither O-ACC nor O-REC moves.

## 6. H-RDY (OQ-2), as far as this unit's outputs allow

- **Satisfiability: yes, at two of eight listed placements** (δ = 2, k = 0, 1), decided exactly on the b = 0 runs. These runs carry no probe and do not depend on the K1 obstruction: the wire background in them is UNIV-1's exactly, and the free run b = 0 matches N(t). At δ = 1 no phase is ready. At δ = 2, phases 2 and 3 fail.
- **Mechanism of failure.** Each failure is an S-THR coincidence. An off-line site, either a block site or a junction site next to both the wire and the block, receives two same-sign unit neighbours and gets |s| = 2 within two ticks. Readiness is therefore a phase-alignment condition between the wire's period-4 cycle and the block's period-4 cycle at the shared neighbours. It depends on the wire's chirality, so the readiness table does not carry over to any of the changes listed in §4.
- **Necessity: not tested.** No write was tested at all (VOID), so this unit says nothing on whether a write needs a pinned ready block.
- **Justification, derivation, elimination: open.** The ready pattern stays designed (the NSC-3/NSC-5 exception). Nothing here derives it from φ or from a sourced law, and nothing replaces it with a sourced ready law (O-RDY, #866). Its pin is at least the block's 4 site-slices (64 bits at 16 bits per site-slice, UNIV-1 Node 4), on top of the H-BG background and the pre-laid wire. The full sufficient pin on W's dependence cone is far larger (UNIV-1 Node 4). H-RDY remains a named posited hypothesis, provisional, with sourcing open.

## 7. What is and is not established

**Established, within the stated scopes:**
- S-AFF (exact algebra).
- S-THR (from UNIV-1 Lemma 2.1, one direction).
- S-COPY's hypothesis check for R_q, with its conclusion conditional on O-P2G D1–D2 (model review only).
- The exact readiness table for the 8 listed placements under UNIV-1's chirality.
- The failure of K1 for the frozen signal datum.
- The chirality obstruction (§4).

**Not established:**
- Any write, record, RT or R2 result in Q. No placement was scored.
- Anything about DT⁺(R) at q = 2^16 beyond DELIVER-1's open listing.
- The necessity or sourcing of readiness.
- Any native effect (D2).
- Anything for #1032's requirements 2 and 3, or countercontrol (c).
- Any quantum structure.

## 8. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| #914 c.7309075191 (owner rulings OQ-2, OQ-3, OQ-4) | Method, coordination and the H-RDY scope of this execution | Provenance (owner record). To be quoted with its author and time on landing |
| #914 c.7307357374, c.6566997020 | Through the frozen plan's definitions | Provenance, as in the plan's §13 |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924` | S-AFF and S-THR provenance | Provenance only. Both statements are proved here |

Every premise used is on `main` at the plan's base: UNIV-1 §3 and `line_W2`, UNIV-2 K0, O-P2G, and `papers/SM.md:294`.

## 9. Reproduction (§A.42 item 1)

- Script: `accrec_partb.py`, Python 3 standard library only, exact integers, deterministic. Script SHA-256 `87c9569f1c37831c52b20fa600f9d2e36c2a738ca01278d6de13f4a6342ee8ab`.
- Command, run in the script's directory: `python3 -I accrec_partb.py accrec_partb_output.json`. It runs in a few seconds.
- Expected output: JSON, schema `qm-accrec-partb/1`, keys sorted, no timestamps. SHA-256 `e9b00645a0514fad1eb729f79a979dbba7d24d58f6214f92b0370ec7d8eeae46`. A second run reproduced it byte for byte.
- Output keys:
  - `plan`;
  - `parameters` (including the signal window at t₀);
  - `K1` (pass, first failure, trace to t₀+30, tick off line, tick outside ternary, max |y|, defect size at horizon);
  - `K2`;
  - `C-PASS`, `C-TRANS`, `C-NULL` (labels and clauses);
  - `evaluator_free_b0_equals_N(t)`;
  - `readiness` (per placement: ready, first deviation with site, clause, value and preceding neighbour sum, decided in 4 ticks, window, max |y|);
  - `procedural`;
  - `placements` (empty under VOID);
  - `headline`, `verdict_text`;
  - `runs_executed`, `runs_not_executed`.
