# O-ACC / O-REC successor: evidence and dependency audit (draft rev 1)

**Standing.** Read-only audit drafted under the owner authorization of [#914 c.7307357374](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7307357374) (`amaybaum`, 2026-12-01T09:53:30Z): "Proceed with the O-ACC/O-REC successor plan, including paper-only drafting and one independent review before my freeze decision." Writer: Claude. Base: `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. Nothing was computed, committed or posted. No premise is adopted and no status changes. Companion: `QM-ACCREC-PLAN.md`.

Rev 1 answers the independent review of rev 0 (REJECT; B1–B7, N1–N11). The disposition table is in `QM-ACCREC-PLAN.md` §14.

**Layer labels.**
- [K]: kernel on `main`.
- [EC]: exact finite check on `main`.
- [S]: bounded search on `main`; evidence about the searched set only.
- [W]: derivation in a research record on `main`, reviewed as that record states.
- [P]: manuscript statement on `main`.
- [P-main]: paper record on `main`, preserved under §A.46 item 8, with model review only unless stated.
- [R]: research record on `main`.
- [off]: accepted but not on `main`; provenance only (§A.42 item 8, §A.46 item 7).
- [I]: Issue comment only.

## 1. The obligations as recorded

### 1.1 O-ACC

| Source | Text or content |
| --- | --- |
| #914 planning block (body at base) | "O-ACC: Is one retained tick of access native?" Tier High (provisional); prerequisites none; readiness "bounded unit complete: unsourced, not passed; obligation open"; successor plan authorized (Claude writer, c.7307357374). Goal link: "Determine whether a physically specified OI substratum produces a native one-tick retained measurement record under finite observation, without importing a quantum controller, a Born rule or a response-table realization." |
| Matrix rev 2, [#914 c.6563412926](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563412926), rows 1 and O-ACC [I] | "Record whether one retained tick of access is native for V (R3 on K1; S-L7)". The row is classificatory and presupposes a declared V (I6 partition, identity across time, H-product). It must not assume H-2s, H-ret, H-access or pins, nor treat "access native by choice". |
| Audit acceptance rule D-07, [#914 c.6563978459](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563978459) [I] | (a) DERIVED iff a derivation from φ and V's coupling, with no partition choice beyond I6, shows V's *readable* configuration at t includes u_{t−1}\|_V; (b) CONVENTION-H-2s; (c) CONVENTION-HIDDEN; UNDETERMINED. |
| Owner disposition, [#914 c.6566997020](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6566997020) (`amaybaum`, 2026-11-02T01:36:29Z) [I] | D-07(a), quoted: "Native previous-slice access requires a *derived physical readout/retention mechanism*, not simply the appearance of the previous slice in the update rule. Under the O-ACC audit's stated fixed-region, counting-measure, copy-form scope, the result is **CONVENTION-H-2s**. The physical first-tick obligation is O-RET. This does not decide moving/derived observers or nonuniform preparations." K-8: "H-cur is **declared**, not native, for V and W; H-2s and H-ret remain named conditional hypotheses." K-16: "Sharp positives never exceed RR-AVAILABLE[H-sel] and cannot be promoted to SOURCED." |
| Approved unit, [#914 c.6941836991](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6941836991) (2026-11-17) [I] | By its own text an assistant-written relay, "not an owner-voice GitHub comment". Outcomes NATIVE / CONVENTION / UNSOURCED-NOT PASSED / UNDETERMINED. Item 1 requires a physically sourced request/ready-state producer. Item 4 is a hard stop on any unsourced producer, cell or read for that unit. Item 5 requires an externally checkable consequence. |

### 1.2 O-REC

| Source | Text or content |
| --- | --- |
| Matrix rev 2, rows 3 and O-REC [I] | "Accessible record in a distinct sub-state (I13: R1, R2, R3, untailored prior)"; status "OP; MR-1 scoped GAP"; home #1023; prerequisites O-RET, O-ACC; must not assume "retention as record; H-ret-native as derived". O-INS (row 20) needs O-REC, and O-OBS (recording observer, #1062) needs O-REC. O-REC is a matrix row only. It has no row in the planning block, so it has no recorded planning tier. |
| Matrix review, #914 c.6563413141 (`amaybaum`, 2026-11-01) [I] | As the independent review of rev 0 reports it, this comment uses "I13's R2 and R3" and makes O-REC depend on O-RET for R2. |
| MR-1 preregistration §3.2–§3.4, `verification/programmes/oi-qm/reconstruction/measurement-record-formation/preregistration.md` (frozen) [R] | R1 correlation; R2 persistence ("recoverable at every later accessible time up to T" under every policy in Acc not acting on the record's support); R3 accessibility (native readout process, no private decoder); R4 amplification index; R5 completeness. Lemma R: no bijection resets a record with everything else unchanged. §3.4: an operation is available only as an executed composition of φ-steps. |
| MR-1 `README.md` | The stage-1 token GAP is provisional; stage 2 was never authorized. |
| DELIVER-1, `verification/programmes/oi-qm/reconstruction/deliver-1-20261119/RESULT.md` §2 [W], three reviews ending ACCEPT WITH NITS | Record formation (R): "The log block for `c_k` carries no information about `c_k` at any time before the first use of `c_k`". (R) is "necessary, not sufficient, for a record caused by the use". Exclusions NSC-1..7, including NSC-3 ("a newly tuned prepared producer state") and NSC-4 (a construction working only because its initial pattern was chosen for it does not solve the regress). |

**Finding F-1.** "I13" and "untailored prior" are not defined in any file on `main`. A full-tree search finds only the quotation at `o-ret-routes-20261103/SOURCES.md:53`. Off `main`, c.6563413141 uses "I13's R2 and R3". The plan reconciles "untailored" with DELIVER-1's NSC-3/NSC-4, LAW-LIFT Q0's target-dependence exclusion and owner K-16.

**Finding F-2.** The #914 planning block cites only the first O-ACC unit (#1357). It omits O-ACC2 (#1653, merged 2026-11-30, NO-SOURCED-RECORD) and has no O-REC row. This is a planning-record maintenance item for the owner; no action was taken.

## 2. What earlier units established, and where each stopped

| Unit | Result (scope) | Layer | Why it did not reach a native record |
| --- | --- | --- | --- |
| O-ACC audit r2 (#914 c.6563978459) | CONVENTION-H-2s for K1, rule h and the SM ring under counting measure, for a fixed declared V. Exits: a non-copy-form step; observer-level apparatus; a prior other than counting measure ("O-RDY's question") | [I]; its finite fact re-proved in O-ACC2 S1⇐ | The coupling is identical under H-cur and H-2s (Sub:48), so access is declared. |
| P2-G / O-P2G (#1650) | For copy-form bijections: D1, no exact two-tick current-slice recovery under H-ac. D2: a prior equivalent to product Haar, with fibres nonsingular for it, propagates and gives H-ac. D3 covers K1, rule h and the SM ring. D4: an atomic full-support prior admits recovery, which its pressure test reads as not a record mechanism | [P-main], model review only; independent verification outstanding | It binds laws equivalent to product Haar. D4 escapes through a prior selected for recovery. |
| O-ACC (#1357, `o-acc-native-record-20261117/O-ACC.md`) | U1 previous-slice selection under a product law: field values add nothing beyond the address; exact recovery from (J,U) iff from J; infinite-carrier form | [P-main]; independent review ACCEPT WITH CHANGES; ELABORATING | First stop: no native preparation/request producer. Also no executing selector, held address or read. |
| O-ACC2 (#1653, `o-acc2-914-20261130/`) | Value channel open iff consecutive slices are dependent (S1, exact linear rule, both directions). O-ACC2's laws "A1" (product Haar), "A2" (torus counting) and the noise-selected law have independent slices; "A3" is open. The Gibbs probe opens the channel only statistically and fails the criteria | [P-main], model review only | Each positive is a stationary two-time correlation, "not a record written, held or read". |
| MR-1 (#1023, closed) | Record conditions R1–R5; Lemma R; stage 1 GAP, provisional | frozen [R] | No executed mechanism; stage 2 not authorized. |
| DELIVER-1 (#1425) | U₂ with a parity-uniform supply: a scoped obstruction. No carrier from outside the block's initial component is used or approaches. "Deliveries with held records meeting (R) on pre-placed carriers are attainable from tuned patterns", which NSC-3 and NSC-5 exclude. Open: "`q ≥ 3` including `q = 2^16`" | [W], [EC] | Records only from tuned patterns. Carriers do not travel to the block. |
| PREP-REGRESS-1 (#1417, `prep-regress-1-20261119/RESULT.md`) | Extracted native-source contract NSC-1..7; preparation regress; held-predictability budget | [W], [EC]; reviews end CONFIRMED | Every ready resource has a cost that must be booked; a regress is not solved by declaration. |
| O-RET (#1032) | Theorem N: scoped negative for the NRR-1 family. The classical-retention lead (#1186) and O5 (#1177) stopped at source gaps | [P-main] (`o-ret-routes-20261103/phaseB-negative/THEOREM-N.md`) | Register and read access unsourced. |
| Source screens (native-apparatus, repeatable measurement #1377, Geiger–Müller, mechanical latch, NATIVE-C4R-1) | STOP UNSOURCED at the producer of the joint ready input or at the physical map | [R] | The same bottleneck: no native producer of the prepared/ready input. |
| UNIV-1 (#1432, `univ-1-20261119/RESULT.md`) | In Q = R_{2^16} at background c = 2^15, verified: signals on W1 and W2 wires, crossing, and **memory** (an isolated site (a,b) → (b,−a) → (−a,−b) → (−b,a) with neighbours at c; finite frozen segments). The missing block is controlled off-line transfer, which "sits exactly where Lemma 2.2 stops applying". Search S2 tried bridges next to two parallel W2 wires: 308 of 324 disturbed the wires. Node 3: writing a delivered signal "into a separate block ... needs an interaction between two lines, which is the missing block" (DT⁺(R), using DELIVER-1's (R)). Node 4: a deterministic pin costs 16 bits per site-slice | [EC], [S], [W]; review ACCEPT WITH NITS | No write coupling. Every block starts from a designed initial pattern (NSC-3, NSC-5 exception). The memory block was verified only in isolation, not at a junction with a wire. |
| UNIV-2 (#1444, `univ-2-20261120/RESULT.md`) | Controlled turn: not found within bounds. All 2 720 quiescent junctions radiate when the signal arrives; no obstruction proved. K0: the W2 signal is a defect on at most 3 sites, moving at speed 1/3, leaving the line in the same phase N(t); input launched at distance 8 | [EC], [S], [W]; review ACCEPT-WITH-NITS | A bounded negative for turns. A write is a weaker requirement and was not tested. |
| A5-FEAS (#1691, `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/CHECKPOINT-S5.md`) | Persistent record formation "not established" for the linear control and for R_q, X-NL and S1; the RF test was void. R_q shows usable access (TV ≈ 0.18, at q = 4, t ≤ 6; F4) | [EC], [P] | Two RF defects: the history-TV persistence clause cannot decrease in t, so it is vacuous; the C4 clause does not discriminate, because the second-order form alone gives the control 1 bit of memory. |
| COMP-2 (#1220, `0cb7eab1`) | Affine rules are computationally closed (CK1). In Q at c, at amplitude 1: a native AND, fan-out and composition. Stage 2 mechanism: two coincident units give AND; a lone unit is not transmitted. C4 ABSENT (outputs not held). MS3 flag | [off] | A gate, but nothing held. |
| STRING-2 (#1556, `0f882924`) | Theorem M: the exact linear rule (d ≥ 2, α a unit, finitely supported data) confines no support in a moving or fixed tube. Q at c has confined stationary breather lines and frozen segments; transport UNDETERMINED | [off]; Theorem M derived from landed OI-STRING §5.2 (a), (b) | Confinement without a write. |
| AOP-INTERFACE-2 (#1682) | INCONCLUSIVE. IM-REC: "reject if retention is assumed rather than supplied by a stated coupling". C-a(sharp) undetermined | [P-main] | No available sharp effect established. |
| BRIDGE-2 (#1681) | GAP, PROVISIONAL-ON-INPUTS. L5: "the stated access supplies classical measurements only". Open question 3: "Perfect distinguishability (R5′) from record formation" | [P-main] | Measurement availability is not supplied by any route. |

**Scope note on A5-FEAS.** The A5-FEAS record does not find that records fail specifically under the exact linear rule. It finds record formation not established for the linear control and for every nonlinear member, with its RF test void. The linear-specific structural facts are COMP-2 CK1 and STRING-2 Theorem M, both off `main`; Theorem M's inputs are on `main`.

**Common pattern.**
1. Every unit that required a native producer of the prepared input stopped at that producer. Readiness belongs to O-RDY and #866 (PREP-REGRESS-1's regress).
2. Law-level correlations kept being at risk of being read as records. O-ACC2 fixed the distinction.
3. Persistence definitions went vacuous (A5-FEAS RF), or were met by declaration (the H-2s copy identity).
4. DELIVER-1 finds held records meeting (R) attainable in U₂ from tuned patterns on pre-placed carriers; there, carriers do not approach the block; q = 2^16 is open. In Q, carriers travel (UNIV-1, UNIV-2) and isolated memory holds (UNIV-1). No unit has tested whether a carrier arriving in Q writes into a held block. That is DT⁺(R) in Q, which DELIVER-1 lists as open at q = 2^16.

## 3. Results a successor can use

| Result | Layer and location | Scope and hypotheses | Use |
| --- | --- | --- | --- |
| R_q: x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q, on representatives 0…q−1 | [P] `papers/SM.md:294` (q = 2^16, d = 3); A5 conditional, `papers/Substratum.md:100` | Named in SM, before this test, as "way out (i)": rounding nonlinearity | Candidate rule |
| Exact linear rule E1, F(u,v) = (v, Av − u) | [P] `papers/SM.md:296,298` | A = α Σ_j (T_j + T_j⁻¹) | Comparison |
| Mid-alphabet embedding (one direction) and line-sector lemma. G(s) = 0 iff \|s\| ≤ 1, and such a site evolves as y(t+1) = −y(t−1) | [W] UNIV-1 Lemmas 2.1, 2.2, reviewed | c = 2^15, \|y\| < 2^15; Lemma 2.2 needs the line to stay ternary | Evaluation in Q |
| W2 wire and signal; isolated memory block; signal as a ≤ 3-site defect returning the line to N(t) | [EC] UNIV-1 §3 E2, E3; UNIV-2 K0 | Designed pattern; memory verified only in isolation | Data family; calibration |
| Cost of a deterministic pin | [W] UNIV-1 Node 4; PREP-REGRESS-1 | 16 bits per site-slice of Z/2^16 | Booked as the cost of H-RDY |
| Record formation (R); NSC-1..7 | [W] DELIVER-1 §2; PREP-REGRESS-1 §2 | (R) is necessary, not sufficient | Reused by name in the plan |
| R_q's leading-order linear description at 1 ≪ A ≪ q | A5-PHYS §5.4, `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/REPORT.md` (model-reviewed) | Under MS3 (the mirror flag: the wave form is inherited from the linear rule by construction) A5-PHYS says the member "does not count" for D3. Separately, the background c was chosen knowing UNIV-1's outcome | Context only, with both caveats |
| O-P2G D1–D2 | [P-main], model review only | Copy-form standard Borel bijection; prior equivalent to product Haar; fibres preserving its measure class | Necessity statement S-COPY |
| O-ACC2 S1 | [P-main], model review only | Exact linear rule; invariant laws | Context: a statistical channel is not a record |
| MR-1 R1–R5, Lemma R, §3.4 | frozen [R] | Definitions; Lemma R by injectivity | Record criteria; single-use scope |
| Coupling-graph causal cone | [P] `papers/Main.md:370` | Finite-range update, infinite V allowed | Exterior shielding |
| (C2-structural), (C4) | [P] `papers/Main.md:76,80` | Reversibility gives retention in the full state, not accessibility. C4 is met by a pre-sampled hidden variable (a response table) | Exclusions |
| Theorem M; COMP-2 CK1 and Stage 2 | [off] | As in §2 | Provenance only; re-proved where used |

Nothing marked [off] or [I] is used as a premise. Any step needed from those records is re-derived in the unit.

## 4. Overlaps to avoid

| Active work | Owner / writer | Boundary |
| --- | --- | --- |
| #1032 O-RET | Codex, coordination owner for "physical record write/retention/readout" (2026-11-08). D-07(a): "The physical first-tick obligation is O-RET." The matrix makes O-REC depend on O-RET for R2 | Part B is a candidate retention mechanism in #1032's sense. Plan §10 maps it against #1032's requirements 1–5 and countercontrols (a)–(f). Countercontrol (c), "conditioned quiet background imported through the prior", is H-BG itself. Whether Part B runs under #914 or #1032 is an owner decision required before freeze (plan OQ-4). The plan does not reopen NRR-1, O5, the classical-retention lead or cross-read coherence. |
| Approximate LIFT (#914 row 12) | Codex QM | No real-wave lift, no robust bit readouts under wave defect, no product-Haar binary cubic instance. |
| #1694 OI-GAUGE-UNIFICATION | Claude (parallel unit) | No gauge content; separate branch and files. |
| #1049 A5 | — | No retest of linearity's necessity, cross-level transfer, X-NL or S1; no new rule. |
| #873 gravity / ENERGY-INV | — | No energy functional. |
| #866 P0, O-RDY, PREP-REGRESS-1, the source screens | — | No producer or preparation sourcing. Readiness stays a named posited hypothesis with its pin cost booked. |
| #1220 COMP-2, #1556 STRING-2, UNIV-1/UNIV-2, DELIVER-1 | — | No universality, turn, gate or confinement search. Their data and definitions are used as fixed inputs. UNIV-1 S2 is the nearest searched configuration. |
| #1062 OBS-EMERGE; #1211 BRIDGE-2; AOP-INTERFACE-2 | — | Results are reported as inputs (O-REC block; R5′; C-a(sharp)), not as closures. |

## 5. Off-`main` references in this audit (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| #914 c.6563412926, c.6563413141, c.6563978459, c.6566997020, c.6941836991, c.7307357374; #1032 body | Obligation text, acceptance rules, rulings, authorization, the #1032 boundary | Provenance (planning and owner records); rulings quoted with author and time |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924` | §2 rows; §3 context | Provenance only. Support off `main` would be a gap, so neither is used as a premise |
