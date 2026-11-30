# COMP-2 under OI-COMP-1 (#1220): computational consequences of the A5-PHYS candidate dynamics, report r1

**Standing: WIP / UNVERIFIED. Model-written paper execution of Stage 1, awaiting independent non-author result review (plan §9 Stage 4).** Source reading and hand algebra only. Stage 2 was not run (§7, deviation D1). No Lean build, no manuscript, premise or registry change. Nothing is adopted; no candidate is treated as physically established.

**Revision r1.** Answers the result review of r0 at `4f58d463` (REVISE, one point, and nits): REG's
scope is stated as amplitude in range, wavelength outside it (§0, §3, §4, §6); the
second-difference identity is recorded as the proof that the rounding term sets the bit (§3);
AW-COMP2-1 is scoped to R_q with its two assumptions (§3); §0's status line, §2's subtracted term,
the FO2 wording and CK2′'s worked step are corrected (nits). Nothing else changes.

- **Plan.** PLAN.md and EVIDENCE.md rev 1.1 at `18ef7dc8` on `research/comp2-1220-20261130` (PLAN sha256 `e3f7b78b9739fb523d89bd701eb91d5688f4d92f5d6c2a4d3856b3e6b5697593`, EVIDENCE sha256 `8dab7aab7717614b74d62a219df20a637a58523c71c95e4ea91074c1383e0909`). Base `main` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.** #1220 comment 7283688456 (2026-11-30T15:50:42Z) records the owner's decision (`amaybaum`, coordinating session, 2026-11-30), quoted: "Confirmed. Increase the execution cap from five to eight lanes and authorize all five new investigations, with the STRING-2 qualification below." and "All previously stated scientific qualifications and procedural deviations remain recorded. No physical premise is adopted through these acceptances." The record states: "Execution approved under plan rev1.1 at `18ef7dc8` (research/comp2-1220-20261130), lane 5."
- **A5-PHYS input.** Report revision 1.1 at `5990f8fa`, accepted by the owner (#1049 comment 7283686419, 2026-11-30T15:50:38Z): "Accepted: report revision 1.1 at `5990f8fa` … First match D1, INCONCLUSIVE; no independent physical justification of fundamental linearity was identified. A5 remains a posit." It is not on `main` at read time (§10).
- **Labels.** As in the plan; [P-here] marks material argued here and not yet reviewed.

**Goal link (§A.47).** #1220, as in the plan. For each A5-PHYS candidate the unit decides:
- whether a complete non-affine protocol (TGT-AND) is available natively;
- at which level;
- which obstruction the candidate escapes;
- what the interface imports.

No expected outcome is part of the link.

## 0. Outcome

- **Status under the plan's rule: blocked / conditional pending the owner's decision on CK2′ (§A.41).**
  - CK2's object, S1 (SM:240), is defined over ℤ/5. Plan §2.1 puts odd q out of scope because RD2 has no instance there, so CK2 cannot be applied.
  - It did not fail. Under §A.41, however, a check that cannot apply blocks until the owner approves a replacement that establishes the same requirement directly.
  - A replacement is proposed (§1, CK2′). Every row below is printed **conditional on that approval**, not as a verdict.
- **Stage 2 not run.** The approval does not name Stage 2, which plan §9 and §14 require for any computation (deviation D1). CK3's FO2 and CMP2 constructions and all searches on Q are therefore not made. P2 is not printed for any member, as CK3's own provision requires.
- **Rows (conditional).**
  - W0, W1f, W1: CLOSED within §2.1's alphabets (CK1).
  - Q (W4, X1; MS-b; MS3 flag): GATE-ONLY, at the level of mathematical possibility on a record-named member. FO2 not established (Stage 2 not run).
  - MS-c: empty.
- **Headline: H-PENDING-A5.** The A5-PHYS report is accepted but not on `main` (plan §4). Once it is on `main`, its D1 gives H-SPLIT (§5).
- **Finding (REG, §3) [P-here].** Take Q about c = 2^15, with two inputs encoded as (c, c + A), 1 ≤ A < 2^14, and the one-step RD2 read at a common neighbour of the two inputs.
  - The read is non-affine iff 3 ∤ A.
  - The non-affine bit is set wholly by the rounding term: in the second difference f(1,1) − 2f(1,0) = r(2A) − 2r(A) the linear parts cancel.
  - Scope: amplitude in range, wavelength outside it. The amplitude A can lie in M-8's amplitude range (ε = 1/A small), but the inputs are single-site and the read is after one tick, the shortest wavelength there is, so M-8's long-wavelength condition is not met. The result does not place non-affinity inside the M-8 regime.
  - Recorded as marker AW-COMP2-1, scoped to R_q and resting on unit read resolution and single-site encoding.
- **Productivity:** gem by G3, thin (§6). Correctness bands unchanged (§A.23).

## 1. Controls (Stage 1; paper)

| Control | Known answer | Result | Support |
|---|---|---|---|
| CK1 | Every RD2 read under any rule in `AFF_V`, V = (ℤ/2^k)^K, is affine in `x` or constant | By substitution. ENC2 gives z₀ = z_b + Σ_i x_i (s1 − s0) e_i, with z_b independent of `x` (background, `s0` placements, any PROG2 program). For φ(z) = Mz + β, φ^t(z₀) = M^t z_b + β_t + Σ_i x_i M^t (s1 − s0) e_i. Each component is Σ_i x_i m_i + const in ℤ/2^k. Reduction mod 2 is a ring homomorphism, so the read bit is Σ_i x_i (m_i mod 2) + const over GF(2). A majority over repetitions with an `x`-independent random background returns an affine function or a constant. Green, within §2.1's alphabets | [P-here] by definition; agrees with UNIV-1 Theorem L [W], which is not used |
| CK2 | S1 (SM:240) CLOSED | **Not applicable.** S1 is the ring rule x_i(t+1) = x_{i−1} + x_{i+1} + 1 − x_i(t−1) over ℤ/5. ℤ/5 has no homomorphism onto ℤ/2, so RD2 has no instance and the known answer cannot be evaluated. Not passed, not failed | SM:240 |
| CK2′ (proposed, not run) | The same formula on a ring of N sites over ℤ/2, N odd | One step at N = 3 (sites 1, 2, 3; over ℤ/2, −x = x): x_1(t+1) = x_3(t) + x_2(t) + 1 + x_1(t−1), x_2(t+1) = x_1(t) + x_3(t) + 1 + x_2(t−1), x_3(t+1) = x_2(t) + x_1(t) + 1 + x_3(t−1); in phase-space form φ(u, v) = (v, Av + u + 𝟙) with A the ring adjacency and constant term 𝟙 = (1, 1, 1). From (u, v) = (0, 0) one step gives (0, 𝟙), so the zero state is not fixed. A fixed state needs 2x_i − x_{i−1} − x_{i+1} = 1 at every site; summing gives 0 ≡ N (mod 2), which is false. So the rule is affine with no fixed point, in `AFF_V` \ `LIN_*^site` by SM:240's own argument. Expected CLOSED by CK1's substitution. Awaits owner approval under §A.41 (Q2) | — |
| CK3 | Billiard-ball CA: gate, FO2 and CMP2 | Gate (A∧B at an output cell) and fan-out as presence of (A, A, ¬A) at output cells with constant B = 1: green, as verified in UNIV-1 [R-main] (`checks_F`, review ACCEPT WITH NITS). FO2 and CMP2 not constructed (Stage 2 not run). By CK3's provision, P2 is not printed for any member and nothing else is voided | [R-main]; [L] |
| CK4 | `L_{q,1}`, inputs at two neighbours of `k`, tick 1 | x_k(1) = x1 + x2 − x_k(−1) = x1 + x2 ∈ {0, 1, 2}, since the other neighbours and the previous slice are 0. Mod 2 gives x1 ⊕ x2, affine: CLOSED under RD2. The second bit is 1 iff the sum is 2, i.e. AND: IMP-RD by G-RD. Green at q = 4 and q = 2^16 | [P-here] |
| CK5 | Ancilla preset to x1 ∧ x2 | G-PREP classifies it IMP-PREP: green | definition |
| CK6 | AND computed between separate reads | G-FF classifies it IMP-FF: green | definition |
| CK7 | A member chosen for its AND map | G-SEL triggers; first match P4: green | definition |
| CK8 | CK3's gate without fan-out or routing | TGT-0 met (A∧B, odd weight); FO2 absent; first match P3 GATE-ONLY: green. Run on paper from UNIV-1's verified gate (deviation D2) | [R-main] |
| CK9 | Labellings in range are translations; verdicts agree | The range is the ℤ/q values, the representatives {0, …, q − 1} (r mod 2 = π(v) for even q), the deviation labels y = x − c, and W1f's site-wise translation. Each is a translation by some t, so π ∘ τ⁻¹ = π + (t mod 2). Here t is even (c = 2^15). Green | [P-here] |

**Neutrality check.** No verdict text below infers simulation cost from determinism, reversibility or finiteness: green.

## 2. Rows (conditional on CK2's replacement, §0)

| Row | Member source | First match | Level and flags |
|---|---|---|---|
| W0 (`LIN_V`), class-wide within §2.1 | MS-a | P1 CLOSED (CK1), whatever N-a's resolution in §2.1's alphabets. An N-a resolution at odd q or on another site group is not covered | — |
| W1f (`AFF_V^fix`), W1 (`AFF_V`), class-wide within §2.1 | MS-a | P1 CLOSED (CK1) | — |
| M-lin; Main's A5 model (q = 2^16, α ≡ 3⁻¹) | Diagnostic: rejected at M-8 under H-bridge, (L0)–(L3) and (T) (A5-PHYS report §5.1) | P1 CLOSED (CK1) | diagnostic only |
| W4, X1 (W3 merged): Q = R_{2^16} on ℤ³ | MS-b (SM:294; Main:738 (v)) | P3 GATE-ONLY; FO2 not established (Stage 2 not run) | Mathematical possibility on a record-named member; flag MS3 (A5-PHYS: "does not count for D3"); SK3: not a finding |
| W4, X1: MS-c | None. No member counts toward A5-PHYS's first match (R_q carries MS3) | — | — |

**Q, TGT-0 (the known answer of plan §11, checked).**
- **Reduction.** Q about c = 2^15 is exactly RZ for |y| < 2^15 (UNIV-1 Lemma 2.1 [W, EC D1], one direction). With x = c + y, Σ_nn x = 3q + Σ_nn y, and −c ≡ c (mod q).
- **Set-up.** ENC2 pair (c, c + 1), inputs at e1 and e2, empty program, background c.
- **Result.** Each common neighbour k ∈ {0, e1 + e2} holds y_k(1) = ⌊(x1 + x2 + 1)/3⌋ − y_k(−1) = x1 ∧ x2, the previous slice y_k(−1) being 0. Since also y_k(0) = 0, the output is in ENC2 form at tick 1, and RD2 reads x1 ∧ x2 because c is even.
- **Not fan-out.** The two copies, at 0 and at e1 + e2, are presence of the bit at two cells, not FO2 (plan §2.2).

**Robustness for Q.** The open requirements are FO2 and CMP2. P2 cannot be printed while CK3's FO2 and CMP2 constructions are missing, so P3 is both the strongest and the weakest admissible verdict. No INCONCLUSIVE.

**Component table for Q's row (plan §3).**

| Component | Status | Source |
|---|---|---|
| C1a | PROVED, relative to an externally supplied instance (IS-1) | definition |
| C1b | CONDITIONAL [A5-PHYS declared background c = ⌊q/2⌋, H-bridge] | A5-PHYS report §4 |
| C1c | not applicable beyond the fixed finite target | — |
| C2 | TGT-0 met at tick 1 by the member's own update at every tick (T-exec by definition). FO2 and CMP2: UNDECIDED (Stage 2 not run) | §2 |
| C3 | not needed | — |
| C4 | ABSENT: no record-formation source for nonlinear members; O-ACC-EXEC open | plan §3 |
| C5 | Error 0 on the deterministic background; native error source ABSENT. A noisy exterior erodes the background at about light-cone speed (UNIV-1 [EC C3]) | [R-main] |
| C6 | Carrier ℤ³ with pair alphabet (ℤ/2^16)²; 2 input cells; program 0; 1 tick; 1 read; 1 repetition; 16-bit values. Pinning the pattern on the light-cone base of one site at T = 1 costs 16(\|B_1\| + \|B_0\|) = 16·(7 + 1) = 128 bits of D(p₀‖u) (UNIV-1 Node 4 formula). No preprocessing | [R-main] |

The weakest component is C4 (ABSENT). Operational realization is not reached.

## 3. Node REG (plan §7.3; SK4) [P-here]

**Setting.**
- Q about c = 2^15, ENC2 pair (c, c + A) with 1 ≤ A < 2^14. Then |y| ≤ 2A < 2^15, so Lemma 2.1 applies.
- Inputs at e1 and e2; the read is at a common neighbour at tick 1.
- By §2's substitution, y_k(1) = f(x1, x2) = ⌊(A(x1 + x2) + 1)/3⌋. So f(0,0) = 0, f(1,0) = f(0,1) = ⌊(A + 1)/3⌋, and f(1,1) = ⌊(2A + 1)/3⌋.

**Claim.** The RD2 bit f mod 2 is affine iff f(0,0) ⊕ f(1,0) ⊕ f(0,1) ⊕ f(1,1) = 0. Since the two middle terms are equal, this holds iff ⌊(2A + 1)/3⌋ is even.
- A = 3m gives 2m: affine.
- A = 3m + 1 gives 2m + 1: non-affine (AND for m even, OR for m odd).
- A = 3m + 2 gives 2m + 1: non-affine (OR for m even, AND for m odd).

So the one-step read is non-affine iff 3 ∤ A, throughout 1 ≤ A < 2^14. That range includes amplitudes in A5-PHYS's range 1 ≪ A ≪ q as well as small A.

**Second-difference identity (the proof that the rounding term sets the bit).** Write ⌊(s + 1)/3⌋ = s/3 + r(s), with r(s) = 0, −1/3, +1/3 for s ≡ 0, 1, 2 (mod 3) (A5-PHYS report §5.4). Then f(1,0) = A/3 + r(A) and f(1,1) = 2A/3 + r(2A), so

f(1,1) − 2f(1,0) = r(2A) − 2r(A).

The linear parts, which are the part the leading-order rule keeps, cancel exactly. Since f(0,0) = 0, the parity f(0,0) ⊕ f(1,0) ⊕ f(0,1) ⊕ f(1,1) equals (f(1,1) − 2f(1,0)) mod 2 = (r(2A) − 2r(A)) mod 2. That is 0 for A ≡ 0, 1/3 + 2/3 = 1 for A ≡ 1, and −1/3 − 2/3 = −1 for A ≡ 2 (mod 3), which reproduces the claim from the rounding term alone.

**Relation to M-8: amplitude in range, wavelength outside it.**
- A5-PHYS's leading-order description (report §5.4) is y = Aη with η(t+1) = (1/3) Σ_nn η(t) − η(t−1) + O(1/A), stated at leading order in the amplitude and at long wavelength. Its linear part, applied here, gives y = A(x1 + x2)/3, affine in `x`, and fixes y only to within O(1).
- The RD2 bit is the parity of the integer y. By the second-difference identity it is set by the rounding term r, which that description drops, not by the linear part.
- The inputs are single-site and the read is after one tick: the shortest wavelength there is. The configuration meets M-8's amplitude condition (ε = 1/A small for large A) and not its long-wavelength condition.
- Hence:
  - (i) at the shortest wavelength, gate-level non-affinity of R_q does not fade as the amplitude grows into M-8's amplitude range; it is not shown inside the M-8 regime, whose long-wavelength condition this configuration does not meet;
  - (ii) it lies entirely in the term the H-bridge description drops;
  - (iii) an observer whose reads resolve y only to the accuracy of the linear part sees an affine response.

**Assumption-watch marker AW-COMP2-1 (scoped to R_q).**
- The non-affine RD2 bit of R_q found here rests on two assumptions: (a) unit read resolution, the parity of the integer cell value, which the leading-order description does not supply; and (b) single-site encoding of each input, which places the configuration at the shortest wavelength, outside M-8's long-wavelength condition.
- Any later claim that R_q computes natively must state both.
- These are named reading and encoding assumptions, not posits, and they are not proposed for adoption.

**Scope.**
- Gate level only (TGT-0): one step, one cell. No statement about FO2, CMP2 or routing.
- The derivation uses Lemma 2.1 in its proved direction and the background c. A5-PHYS discloses that c was chosen knowing AW-UNIV-1 (SK2).

## 4. Skepticism pass on Q's row (plan §10)

- **SK1 (relocation).** The background is already BG2's c, the program is empty, and the encoding pair (c, c + 1) is the one used. No replacement removes the capability; it is the rule's.
- **SK2 (selection).**
  - Q is named in SM:294 and Main:738 (v), before this plan.
  - The background c is declared in A5-PHYS report §4, fixed before that unit's test (plan r3.3).
  - Recorded: A5-PHYS discloses that c "was chosen knowing UNIV-1's marker AW-UNIV-1: Q's vacuum at 0 is explosive, and its mid-alphabet background is exactly RZ".
  - The choice was made for M-8 and vacuum behaviour, not for computation, so G-SEL does not trigger. Its dependence on a prior computational record is noted.
- **SK3 (triviality).** TGT-0 for Q follows from one floor step (§2). It is definitional, so it is not a finding, and the row is P3 at most.
- **SK4 (regime).** See §3. Maximum skepticism on the favourable reading:
  - Amplitude in range, wavelength outside it: the configuration is single-site and one tick, so the result says nothing about non-affinity inside the M-8 regime, which also needs long wavelength.
  - That the linear part gives an affine response is expected by construction. What is not automatic is that, at the shortest wavelength, the read stays non-affine at every A with 3 ∤ A instead of fading; the second-difference identity shows why: a parity read is insensitive to the 1/A suppression of the relative correction.
  - Points (ii) and (iii) are kept as a statement about resolution. No claim is made that an observer can or cannot make unit-resolution reads, or that native computation in R_q survives long-wavelength encoding.
- **SK5 (labels).** CK9 applies; c and every translation in range are even. No flag.
- **SK6 (size).** No finite box was used: the argument is on ℤ³, with support of radius 1 at tick 1. Not applicable.

## 5. Headline

**H-PENDING-A5.** The A5-PHYS report is accepted but not on `main` (plan §4: "until it is accepted and on `main`"). Every row is conditional on its candidate surviving A5-PHYS, and on CK2's replacement (§0).

**Lookup once the report is on `main` (D1, nodes N-a to N-d): H-SPLIT, keyed to the class of the member that carries M.**
- **(i)** N-a and N-c positive, N-b negative: the carrier is linear → H-CLOSED (CK1, within §2.1's alphabets).
- **(ii)** N-b and N-c positive (with N-d for X1, W3): the carrier is non-affine → its MS-c row if it counts, otherwise H-OPEN-NONAFFINE.
  - With MS-c empty at present, this gives H-OPEN-NONAFFINE: "the justified class admits non-affine members; native computation at physical selection needs a member selection A5-PHYS does not make".
  - Q's row (MS-b, MS3) is printed beneath it.
- **(iii)** Both positive: one headline per carrier, as in (i) and (ii).
- **(iv)** N-c negative, or both N-a and N-b negative: D4 → H-CONDITIONAL.

Every case carries:
- "instance supplied externally (IS-1)";
- C1b CONDITIONAL;
- C4 ABSENT or CONDITIONAL [O-ACC-EXEC];
- the kind of linearity A5-PHYS supports: approximate, at O-lift.

## 6. Productivity and passes

- **Excluded first:** the known answers of plan §6 and §11 (rows W0, W1f, W1; Q's TGT-0 at A = 1).
- **G1** (an MS-b or MS-c member reaching FO2 or CMP2, or a proof that it cannot): not met; Stage 2 not run.
- **G3** (a stated relation between a member's M-8 regime and native non-affinity): met, thinly.
  - The relation is §3's: non-affine iff 3 ∤ A, set by the dropped rounding term (second-difference identity), with amplitude in range and wavelength outside it. It does not place non-affinity inside the M-8 regime.
  - It comes with the marker AW-COMP2-1, scoped to R_q (unit read resolution; single-site encoding).
  - Classification: ELABORATING, plus one assumption-watch marker. **Gem by G3, thin.**
- **Passes:**

  | Pass | Content | NEW |
  |---|---|---|
  | 1 | controls | CK2 inapplicability (a plan defect) |
  | 2 | rows W0, W1f, W1 | — |
  | 3 | Q row and REG | AW-COMP2-1 |
  | 4 | skepticism pass | — |
  | 5–7 | re-checks of the rules, headline and lookup | none |

  The stop rule is met.

## 7. Deviations and owner questions

- **D1, Stage 2 not run.**
  - The approval reads "Execution approved under plan rev1.1". Plan §9 runs Stage 2 "only if the execution approval names it", and §14 requires an approval "naming Stage 2 if computation is to run". Stage 2 is not named, so no computation was made.
  - Affected: CK3's FO2 and CMP2; Q's TGT-0 search over the pairs {c, c ± 1, c ± 2}; the FO2 and CMP2 searches to horizon 16 with L ≥ 2(16 + r) + 1.
  - **Q1 (owner):** name Stage 2 if it is to run.
- **D2, CK8 run on paper.** Plan §9 places CK8 in Stage 2. Its known answer is the rule's classification of a gate already verified in UNIV-1 [R-main], so it was applied in Stage 1.
- **D3, CK2 not applicable.**
  - S1 is over ℤ/5, outside plan §2.1. This is a plan defect that the plan's reviews did not catch.
  - **Q2 (owner, §A.41):** approve CK2′ (§1) as its replacement.
  - Until then the plan's rule leaves every row conditional, and no verdict is final.
- **D4, REG evaluated analytically over a family of pairs.**
  - Plan §7.3 defines REG, and SK4 requires it for P3 rows.
  - It was evaluated on paper over the ENC2 pairs (c, c + A), 1 ≤ A < 2^14, beyond Stage 2's declared pairs.
  - It is hand algebra, not a search, and changes no row's verdict.

## 8. Does not establish

- That R_q, or any alternative to A5, is the physical substratum. Q is a record-named member carrying MS3.
- FO2, CMP2 or TGT-AND for any member.
- Universality, scalable routing or simulation cost (#1461).
- Record formation or operational read.
- Anything at odd q.
- That an observer can or cannot make unit-resolution reads, or that R_q's non-affinity survives long-wavelength encoding. AW-COMP2-1 names those assumptions only.

## 9. Verification status and remediation (§A.46 item 4)

| Claim | Status | Missing | Issue | Resolves it |
|---|---|---|---|---|
| CK1, CK4 and CK9 substitutions; §2 Q one-step; §3 REG | author hand algebra [P-here] | independent result review | #1220 | a recorded review |
| Rows (§2) | conditional on CK2′ | owner approval (Q2) | #1220 | owner decision |
| FO2 and CMP2 for Q; CK3 constructions | not run | Stage 2 named by the owner (Q1) | #1220 | owner decision, then Stage 2 |
| Headline | H-PENDING-A5 | A5-PHYS report on `main` | #1049 | landing |

## 10. Off-`main` references (§A.42 item 8)

| Reference | Claim | Classification |
|---|---|---|
| Plan rev 1.1, `18ef7dc8` | this execution's rules | lands with this report, in the same directory |
| A5-PHYS report revision 1.1, `5990f8fa` (accepted, not on `main`) | BG2's c, ε = 1/A, rejections, MS3, D1 and N-a to N-d (§2, §3, §5) | Support off `main`: a gap. Closed by that report landing on `main` no later than this one; otherwise this report lands with H-PENDING-A5, as printed, and no claim rests on it |
| A5-PHYS plan r3.3, `45cea5c4` | definitions | provenance (restated in the plan) |
| COMP-IFACE-1 rev 3, `475225c8` | definitions | provenance |
| Owner records #1220 c.7283688456 and #1049 c.7283686419 | authorization; acceptance | [Iss], quoted with author and time |

No computation was run, so there are no sources or outputs to retain.
