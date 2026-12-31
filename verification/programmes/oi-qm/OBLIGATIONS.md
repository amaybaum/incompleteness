# OI ↔ QM obligations and logical prerequisites

**Goal link (§A.47).** Identify what an OI model must supply to recover quantum predictions, what further assumptions it uses and which observations could distinguish the models. OI alone does not uniquely specify quantum mechanics. The index organizes work and supplies no physical premise or scientific acceptance.

[Activity](https://github.com/users/amaybaum/projects/3/views/2) · [Research guide](https://github.com/amaybaum/incompleteness/issues/1958) · [Milestones](https://github.com/amaybaum/incompleteness/issues/1973) · [Historical index and decisions](https://github.com/amaybaum/incompleteness/issues/914) · [Migration authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7883236791)

## How to use this record

1. Look up a logical prerequisite in the [master matrix](#master-matrix) §3 and the L column in §4. Apply the amendments below. **L** denotes a premise. **R** denotes a research connection. Only a real scheduling dependency belongs in GitHub's blocked-by field. A link, shared method or old parent relationship establishes no such dependency.
2. Use the [numbered register](#numbered-register) for the original 27 entries, witnesses, extension questions and the instrument obligations inherited from #885. F1 and F2 in that register are proof endpoints. The guide's F1–F6 are research topics. The full-equivalence retirement is scoped to the specified architecture. Keep extension sourcing, sufficiency from that extension and necessity separate.
3. Use the individual Issue for scope, goal, planning status, owner decisions, writer, review and evidence. Keep the tier, prerequisites, readiness and authorization distinct. Follow [AGENTS.md](../../../AGENTS.md) §§A.42–A.53. A board position cannot authorize work. Check proofs, manuscripts and verification records on main for scientific status. Historical status words, old references to finite architectures and calls to start work below describe their source snapshots only.
4. When a logical edge changes, amend this record by PR with the old and new edge, the source, affected obligations and scope. Preserve the reviewed extracts. Record scheduling changes on the affected Issues and Project. Record cross-investigation synthesis in #1958 and milestone decisions in #1973, with reciprocal links. Preserve the original owner records, holds, resource stops and any explicit conditions until separately superseded.

## Routing after retirement of the index

These are entry points for the former #914 rows, including interim owners. They neither expand an Issue's scope nor assign a writer. For a distinct new deliverable without an existing home, open an accountable Issue before work starts. The [archive](https://github.com/amaybaum/incompleteness/issues/914) retains all 45 planning entries and their original sources. Its body at migration had SHA-256 `999646326bbcf8ed54afb99dff06bbae71aaf3a37b2375b63be5e134c228b7e1`.

| Question or former assignment | Where to continue |
|---|---|
| M1 measurement, O-ACC, O-INS, O-SET, preparation, transport, interactions and loading | #1973 for the physical sourcing test, #1147 for readiness, #1032 for retention, #1996 for renewal and subsequent use |
| O-OBS, O-REC, O-OBSMU, O-P0 and the observer interface | #1062 and #1794 for observers, #866 for the observable carrier and #1052 for evolution and lift questions |
| O-PHASE, O-DRV, LIFT, approximate LIFT, interference, marker recovery and histories | #865, #1052, #1217, #1994 and #1995 |
| Operational qubit, O-CTX, O-BSEL, O-BSEL2-1T, O-BORN, finite contact and approximation | #2003, #1064, #1163, #1059, #1143 and #1216. Preserve the restricted-lift and deferred-control qualifications below. |
| O-P2G, O-KT, O-NG1, geometry, K∞ and the finite-carrier route | #867, #1070, #896, #897, #898 and #1169 by scope |
| O-K2, O-BELL, shared orientation, alignment, separated access and joint tests | #868, #1060, #874 and #1216 |
| Collective preparation, dynamical floor, reference bodies, absolute action and energy | #2001 and #2002 for the comparisons, #1993 for calibration. The question of an absolute action scale is separate. |
| Physical extension, model coverage, continuum and framework boundaries | #875, #1169, #872, #1973 and #1602 |
| Experiments, documentary checks, certificates, synthesis and board maintenance | #1999 retains its restrictions. Use the owning scientific Issue for each certificate, #1958 for synthesis and #1401 for board administration. |

## Controlling qualifications

The [owner disposition](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563412734) controls the [reviewed text](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563412926) and its [two-round review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563413141). Keep all three amendments.

- W1. Physical sourcing on Branch II depends on the observation-map and measure interface O-OBSMU. Independent mathematical results can proceed in parallel within their authority.
- W2. “C-3 as amended” in §0.5 denotes MR★ C-3, the missing MR-1 resource, distinct from matrix row C-3.
- W3. An underived choice of visible and hidden coordinates is a representational convention. A retained tick alone proves neither continuous persistence nor its physical origin. Decision 7 keeps readiness-dependent work held until readiness is sourced or the result is explicitly conditional.

[O-RET clarification](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6612951653) · [O-CTX and O-BSEL routing correction](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6682320980) · [Ledger reconciliation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6891336611) · [Milestone scope](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7762991226)

<details><summary>O-RET scoped annotation, as recorded</summary>

**O-RET: scoped annotation to the L-edge "O-ACC or O-RDY"** (master matrix r2, #914 c.6563412926). This annotates the edge. It does not replace or close it.

**Source and status**
- PR #1078 at the reviewed checkpoint `473b5e34fa3cd735fcf7e175dcf119e655a01c74`. The PR is **unmerged**.
  - File: `verification/programmes/oi-qm/reconstruction/o-ret-routes-20261103/ROUTES.md`, Lemma S′ and Lemma Q in §0.3, the HC-P hand check, and the Comparison.
  - The lemma statements are unchanged since checkpoint `b9000ae2`.
- These are paper results with independent review. They are not kernel-checked and not on `main`.
- The owner authorized this annotation in chat on 2026-11-03, under the OQ-6 decision at #1032 c.6611966162.

**Hypotheses, all five required**
1. A finite state space `S`.
2. One bijection `φ : S → S`, applied at every tick (time-homogeneous).
3. A retained function `a = g∘ρ`. The readout `ρ` and decoder `g` are the same at every tick. The region is fixed, or selected by the state through the rule.
4. **Exact** holding over the hold tick: `a(s_{t₀+2}) = a(s_{t₀+1})` almost surely under the declared law `μ`.
5. A distinction between **new transfer** at the write tick `t₀ → t₀+1` and carrier information `a` already carried at `t₀`.

**Conditional obstruction (one direction only)**
- *Lemma S′.* Suppose `φ(supp μ) = supp μ`. Then exact holding implies `a(s_{t₀+1}) = a(s_{t₀})` almost surely, so the write tick transfers nothing. This covers every φ-invariant law and every full-support law.
  - Any carrier dependence of `a` is then pre-existing, not new transfer.
  - If, moreover, `a(s_{t₀})` is independent of the carrier, `a` is blind to it.
- *Lemma Q.* Suppose a set `K` of record values is held from every state with `a ∈ K`. Then no state with `a ∉ K` enters `K`. So a record that is written and then held exactly needs the law's support to **exclude the configurations that would overwrite it** at the hold tick.
- *Together.* Under hypotheses 1–5, exact one-step retention of newly transferred carrier information requires a starting law whose support excludes those overwriting configurations, and so is not φ-invariant.
  - **No such law has yet been physically sourced.** On every route in the source file, the restriction is supplied only by a declared prior.
  - The requirement is a preparation resource, of the kind the O-RDY branch supplies. Whether O-RDY's readiness provides this particular restriction is not shown.
  - O-ACC is a convention (CONVENTION-H-2s, D-07(a)), so it does not discharge the requirement.
  - The resource is necessary, not sufficient.
  - "Quiet" names only this support restriction. It need not be a low-energy or spatially quiet region.

This is a conditional obstruction for the exact, fixed-decoder case. It is not a universal impossibility theorem. It does not promote any route to SOURCE-CANDIDATE; the source file records none.

**Stored information versus a travelling pulse**
- A register value that the register itself holds is distinct from a pulse that passes through the register's cells.
- In HC-P, a pulse that a ready background has duplicated holds one cell for one tick on the whole support. That cell's value at `t₀+2` is re-supplied from a neighbour that carries the carrier; it is not held.
- Within a multi-cell register `A = {u₁, u₂}` with `g = u₂`, the same pulse satisfies the retention conditions (R-a) to (R-c) and the proposed screening tests S-1 and J-1 while it passes through `A`.
- Separating local storage from transport inside a declared register therefore has no operational test yet. A positive readout alone does not establish retention.

**Open, outside this conclusion**
- **Approximate retention.** The owner has set the provisional operational tolerance `ε* = 0.05` on the worst-case decoding error (#1032, 2026-11-03).
  - The toy model `M_F` under the counting measure retains approximately with worst-case error 1/4 at the hold tick (HC-F0). It therefore fails this criterion.
  - That failure says only that the candidate misses this reliability requirement. It is not evidence that approximate retention is impossible.
- **Tick-dependent readouts or decoders.**
- **Moving-observer cases:** a readout region that moves with the tick, other than as a function of the state fixed by the rule.
- **Laws or rules outside hypotheses 1–2.**
- **Observer-level extensions.** No no-go is claimed for them.

The edge "O-ACC or O-RDY" stands as recorded. This annotation adds the scoped necessary condition above.

</details>

<details><summary>O-CTX prerequisite and successor records, as recorded</summary>

**Planning maintenance (`AGENTS.md` §A.45 rule 3).** O-CTX's prerequisite "O-BSEL" pointed, through D-41, at #1033; it is re-pointed so that no successor text names #1033 as a live home (final audit, [#1033 c.6681705831](https://github.com/amaybaum/incompleteness/issues/1033#issuecomment-6681705831), closure blocker 3). The edge is unchanged; the row now names O-BSEL's current homes under the owner's disposition ([#1031 c.6678263940](https://github.com/amaybaum/incompleteness/issues/1031#issuecomment-6678263940)): native B6 on #1064, the BSEL-2 B4′ mathematics recorded in `B4PRIME.md` on `main`, O-BSEL2-1T in this table, B3 on #1163 and restricted lift classes on #1143. The matrix states the prerequisite as "O-BSEL relative to a sourced interface" and "certified equivalences (O-BSEL)" ([c.6563412926](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563412926), "revised earliest statement" table, step 6; §3 L-edge item 6). Readiness stays `blocked: O-INS`; authorization unchanged. The O-BSEL2-1T row now names its dependents Q1c(⇒) and DC, adds c.6679277111 and c.6682296164 to its status source, and relabels its B4′ link as W0.3 context.

</details>

## Master matrix

Revision 2 as published, including its original internal revision-1 heading. The 358 lines between the summary and closing tag have SHA-256 `8cbef763f7b1bd11a0a21f2052fb0d091911ccfdbd62cf40e3c6c07e74a6f458` with one final LF. The historical owner column and decision queue are preserved for traceability. Use the routing and qualifications above for current work.

<details open><summary>Reviewed logical edges and obligation matrix</summary>

# OI ↔ QM master dependency matrix (read-only, owner-approved planning record; revision 1)

Base `main` `07d94f2c` (merge #1024). Paper-only and read-only: no edit, commit, post, computation, Lean or probe. This
matrix adopts no premise, moves no grade, row, token or hold, and states no no-go. Every negative is scoped to its
construction, rule, measure and access class; a missing derivation is not an impossibility. Revision 1 applies the
independent review (REVISE; R1–R11 and nits).

## §0. Scope, sources and legend

**Endpoints.** **F1** (OI + justified conditions ⇔ target QM) is **retired for the currently specified architecture**
(#914 §1; RM:1531–1557; P-4); it is not refuted for an extended architecture. **F2** (OI + a named extension E ⇒ finite
operational QM) is the active target, with three obligations kept apart: **F2(a)** the physical extension (is the
quantum-generating mechanism sourced from OI?), **F2(b)** sufficiency (does it give the target operations?), **F2(c)**
necessity (is it required?). A conditional sufficiency theorem is never a derived extension.

**Anchors.** `RM:N` = `verification/ROADMAP.md`, `Main:N` = `papers/Main.md`, Lean = `verification/lean-mathlib/OIBridge/`
`File:line`, all at `07d94f2c`. `#N c.ID` = an issue or PR comment. Off-main: MR★/MR-pre at `af1e9be2` (#1023), NC1 at
`d4a80fc8` (#1009); provenance, not evidence on `main` (§A.42).
**Working records cited by key** (off-repo, provenance only, at their final reviewed verdicts): MAP, MAP-R2 (P0
five-thread map; review REVISE, N1–N9, R3-1–R3-3); DISP (2026-11-01 disposition, orphans 1–44; NEW-A = #1028, NEW-B =
#1029); IREG/PREG (registers); PL-1009, PL-1023, PL-KINF, PL-BSEL2 (plans) with RV-1009 … RV-BSEL2 (each ACCEPT-WITH-NITS
at round 2); C6A-FR (K1-PERS-1 r3 final review, REVISE; verbatim on #914 c.6562547074); 0C, 0N1 (Step 0 verdicts,
VERIFIED; reviews CONFIRMED-WITH-CORRECTIONS; verbatim on #914 c.6561475932, c.6561476122); TM-A/TM-B (TrajectoryMemory
review legs).

**Status layers** (never merged): **KC** kernel-checked · **EX** exact or exhaustive finite computation · **PD** paper
derivation (independently reviewed unless marked) · **NU** numerical · **CJ** conjecture, sketch, candidate or
design-built object not on `main` · **OP** open. Source tags map onto these: [R] (confirmed on paper by a review) = PD;
[P] (a plan's sketch) = CJ; "design-built" = CJ. A conditional result carries `[C: …]` naming every hypothesis. A link
takes its strongest layer anywhere in the corpus; a chain takes its weakest link.
**Dependency types.** **L** logical (a theorem needs another as a premise). **R** research (threads inform each other;
neither is a premise of the other). An R-link never licenses using one thread's conclusion inside another.
**M/P/Q** (statused separately for every mechanism): **M** can the mathematical structure exist? **P** can OI's native
dynamics physically produce it? **Q** does it generate the quantum behaviour F2 requires? A positive on one answers
neither other. A scoped result about OI's native rule (e.g. P1, P2 on K1) is a P-side result.
**Codes.** H-μ: exact unconditioned counting (Haar) measure on a declared product partition, finite S — one reading of
OI's measure (Main:56 vs :62; MR★:642, :1353). H-cur: single-time current-slice readout, no retention. H-2s: two-slice
access (single-step memory, never persistence; owner decision 3c). H-ret: multi-tick retained reads by convention. K1:
additive second-order step on a fixed graph. Rule h: native-Y's σ12 rule, outside K★ (H-rule). P0_NY: native-Y's pinned
preparation. H-product: the observer is a factor of V × H (MAP R3-2).

## §0.5. Decisive output: a prioritized, non-circular route toward F2

**Criterion for "earliest".** A set of ingredients is earliest if (i) jointly, as a cut set, it meets every positive
route the sources record for the later obligations, and (ii) settling it needs no open item of this matrix beyond named
hypotheses it carries as conditions. Scope: the sources read; an ordering of research, not a minimality theorem
(MAP §6(b); MAP-R2 N3).

**Why the measurement branch starts at access and readiness.** Within P2's scope (H-μ, K1 second-order form with
additive A, H-cur, finite ℤ/q, exact recovery), no nontrivial partition is recoverable at two consecutive ticks. Within
that scope, exact persistence through a declared interface therefore needs one of: access beyond H-cur; a prior other
than H-μ (the open measure fork); or a step outside P2's hypotheses, such as MR★ M.3's (ii) non-additive step or (iii)
observer-level apparatus (C-3 as amended). Masking at later ticks is undecided. P2-G, if verified, would extend the
first clause to copy-form bijections under full support (one direction only, RV-1009 F4). Every positive retention
route recorded (C1 copy, rule-h S3, moving S4, #1023 routes A and B) is H-2s.

**The revised earliest statement.**
- **Branch I (measurement: valid-measurement clause of F2(a)).** Jointly: ★ **O-ACC**, an audit *recording* whether one
  retained tick of access arises natively for a declared V under a full-support prior; and ★ **O-RDY**, a sourced ready
  resource, whose positives are conditional on a named prior while the measure fork (O-OBSMU, μ leg) is open. One
  retained tick *is* H-2s by definition (RV-1009 F1), and the sources treat the slice split as convention (RV-1009 F7;
  Main:222 folds momenta into the marginalization). **If O-ACC records a convention, the earliest physical ingredient on
  Branch I is a one-tick retention mechanism in V**, i.e. O-RET's first tick, and O-ACC's role is classificatory.
- **Branch II (kinematics: nonclassical-operations clause of F2(a)).** ★ the physical sources of the K-chain premises:
  O-DRV (drive), O-GEO (elementary scope, sharp effects), O-K2(P) (joint-test validity, composition), O-4C (four-copy
  coherence). Each sources hypotheses of every positive sufficiency route (C-4–C-7). #914 leverage 3 says every sourcing
  argument needs a fixed observation map; whether that makes Branch II L-dependent on O-OBSMU is D-02.

| Step | Item | Kind | Must already hold | Must not assume |
|---|---|---|---|---|
| 1 | ★ O-ACC: record whether one retained tick of access is native for V. Read SM:106, :112, :252 (Lemma 1c); Sub:48; Main:44–54, :222; MR★:487–488, :616–618 (S-L7) | P (classify) | a declared V with stipulated partition (I6), identity across time and H-product; P1, P2 (done). A fixed-region verdict need not transfer to a derived or moving partition (O-OBS; S4) | H-2s, H-ret, H-access, P0_NY pins, any record; that an owner choice makes access native |
| 1′ | ★ O-RDY: sourced ready resource (MR-1's element; RR) | P | a named prior, carried as [C: prior] (ceiling RR-AVAILABLE[H-sel] if a selection); under H-μ, equal-time readiness is absent, so positives go through conditioned patches (I2, open) or cross-time routes | a record that supplies readiness (Z1); selection as derived |
| 1″ | ★ Branch II: O-DRV, O-GEO, O-K2(P), O-4C | P | none recorded (see D-02) | the target cone or qubit in a definition |
| 2 | O-RET: native retention beyond one tick (ER); its first tick if O-ACC records a convention | P | O-ACC or O-RDY | recurrence, growing V_t, V∩Σ≠∅, H-ret |
| 3 | O-REC: accessible record in a distinct sub-state (I13: R1, R2, R3, untailored prior) | P | O-RET, O-ACC | retention as record; H-ret-native as derived |
| 3′ | O-OBS: observer emergence (rule-fixed partition, identity, location) | P | none for bare formation; O-REC for a recording observer | Main:758's converse (Z6); the S=(𝖠,𝖡,𝖤) label (J7) |
| 4 | O-SET: setting-dependent interaction (Enc) | P | gate existence: none; a display: O-RET | uniform prior as independence (Z4); pins as sourced |
| 5 | O-INS: native P+S+R+RR instrument (row 20) | P→Q | O-RDY, O-SET, O-REC, O-ACC | supplied calibration, clock, access |
| 6 | O-PHASE, O-CTX (O-BSEL relative to a sourced interface) | P→Q | O-OBSMU; O-INS for O-CTX | phases or dense control as premises |
| 7 | F2(a) → F2(b) → F2(c) | — | 1–6 and Branch II; X fixed for F2(c) | sufficiency as sourcing |

**Preparation-dependence finding (kept exactly).** Previous-slice accessibility depends on preparation. Under
unrestricted initial states it is an access question. Under native-Y's fixed ready-state preparation it becomes whether
that configuration is physically available. It sits at the readiness/retention interface; neither side is derived
(RV-1009 round 2 N1). Step 1 is posed under full support so that it stays an access question; its verdict therefore
decides nothing for M5a, the only conditional Enc route, which runs on P0_NY.

**Independent mathematical work that can advance now (M only; none sources anything):** P2-G verification (exact and
approximate recovery stated apart); BSEL-2 B1(c)(⇒) *decided* under the ∀U repair, and B4′; T-DRIVE3; #898 KN-DESC (←);
#897's ⇐ of `hcov` on paper; L3-REAL's finite stage; NG1-POLY (i)–(iii); certifying `kt4_forward_ie1`. See §5.

## §1. Already proved (at the stated scope)

Entries tagged [C: H-μ] are proved under H-μ, one reading of OI's measure (as C-10). P-15–P-23 are PD reviewed
off-main (provenance; §A.42).

| ID | Result | Anchor | Layer | Scope / note |
|---|---|---|---|---|
| P-1 | Finite observable-law equivalence S ⇒ D ⇒ Q_fb ⇒ S | Equivalence:462 (`S_imp_D` :422, `D_imp_Qfb` :294, `Qfb_imp_S` :245); RM:40 | KC | Finite horizon; Born form is part of Q_fb's definition (Main:20). `S_imp_D` realizes a correlated law; Main:518's independent μ_H is PD + probe, grade P (orphan 31); "certified exactly" on non-exhaustive probes (orphan 39) |
| P-2 | All-time finite rooted realizability ⇔ `PPer` | RootedClassificationAllTime:192 | KC | both directions |
| P-3 | QM satisfies the OI closure and core | RouteB:228; CompletedOI:549 | KC | Q→ only; `qm_implies_oiCore` on `Fin 2` |
| P-4 | F1 retired: configuration-level access sources no quarter phase and no dense control | FrozenSourcing:106, :187, :318; RM:1531–1557 | KC | present architecture; "INDEPENDENT", not a no-go for extensions |
| P-5 | Route B: `DerivedOICore ⊬ PhaseFreeRichness`; under the closure QM ⇔ phase-free richness | RouteB:389, :166 | KC | `Fin 2`; phase conjunct stipulated |
| P-6 | Flow endpoint refuted; rule change alone cannot help; L1/L2/L4 lifts settled | FlowEndpoint:147; SubstratumInterfaceAudit:779; LiftSource:70 | KC | `obsTheory_rule_independent` is `rfl`: definitional for the configuration-level interface. L3 open (row 12) |
| P-7 | Invariance does not select the ensemble | StochasticInterface:118 | KC | wave substratum, audit hypotheses |
| P-8 | `C4r` ⇒ P-indivisibility; the core lacks routed readback | CausalReadback:134; PhysicalC4Discharge:244 | KC | within the horizon; residual exact per cut |
| P-9 | Complete passive observation ⇔ commutative algebra | CentralObservation:620 (Main:592) | KC | finite-dimensional |
| P-10 | C3 necessity (joint-law form); hidden-memory (a)–(c); time-t trajectory form | C3Necessity:80; HiddenMemory:185; TrajectoryMemory:102 | KC | TM-A KERNEL-CLEAN; TM-B PARTIAL (C3 applicable as scoped; memory clause (c) only); H-product named (DISP §1.2 row 1); K level undecided; F-D4 Main:62 vs :78 (orphan 9) |
| P-11 | Two-sided orbit ⇔ fibre-Gram class; TG3 lifts not two-sided related; GL2 a time-dependent strong right gauge; anchored carriers identify GL2 | TwoSidedGauge:826, :907, :966, :885; CoherentLiftGauge:537; ThreadingObservability:737 | KC | existential; their lying outside `PPer` is hand work |
| P-12 | Drive ⇏ Trans; Ω₄: no body-preserving family is boundary transitive or has a dense boundary orbit | OrbitGeneration:620; TransSeparation:517 | KC | scoped to their bodies |
| P-13 | Abstract independence of the OI⁺ principles | CarrierGeneralOIPlus:230 | KC | not physical necessity |
| P-14 | P0 localized; class-level selection impossibility on frozen carriers | RM:63, :79–130, :543ff | KC | relative to frozen carriers; P0 open |
| P-15 | K1 lemmas S-C1, S-L4 (≤ 2w+1 slices confined), S-L5, S-L6 | MR★:491–601 | PD | additive K1, fixed graph; measure-independent; S-L6 rests on finite S (MAP-R2 N7) |
| P-16 | **P2**: `K_t + K_{t+1} = S_Σ` [C: H-μ] | C6A-FR §1; #914 c.6562546850 | PD | **exact scope:** H-μ, the K1 second-order form with additive A, single-time readout with no retention, finite ℤ/q, consecutive ticks, recoverability = a function of the readout on the prior's support. Silent on the pair cell and rule h. Not a statement about all OI dynamics or all observers |
| P-17 | **P1**: quotient cell ⟺ one dual solution stays in V [C: H-μ] | C6A-FR §1 | PD | ⇒ any sub-access (A = Aᵀ); ⇐ H-2s only; bound `t_e−t_f ≤ 2w_min−1` needs a unit a, on ℤ^d and tori N ≥ 5w_min+2 (torus clause arithmetic checked, not fully re-derived); small tori open (0N1's unadopted finding narrows the loophole to N ≤ w+1) |
| P-18 | **L-D(c)** [C: H-μ] | C6A-FR §1 | PD | **ρ1 VERIFIED** (fixed character, slab's two slices, Haar, a injective on the dual, ≤ 2w ticks); **ρ2 REFUTED by CE-1** |
| P-19 | **CE-1** [C: H-μ] | C6A-FR §1 | PD | an H-2s single-step object; **fully masked under single-time reading**; the general single-time pair case **remains open**; not a universal obstruction |
| P-20 | Rule h obeys T ≤ 2w−1 | 0N1 | PD | ℤ^d and (ℤ/N)^d, N ≥ w+2; zero background and branch differences; measure-independent; confinement only |
| P-21 | Single-site carrier: R1 fails for t > (w_V+1)/2 [C: H-μ] | 0C | PD | no wrap, K1 on ℤ^d, ℤ/q, unit a, any single-time readout; C1 iff under H-2s |
| P-22 | BSEL-1: at \|A\|=1 per slice, OI orbits strictly finer than Schur–Hadamard; SH orbits = visible fibres | #914 c.6558834119 | PD | fixed anchor a₀ (#924 §3); \|A\| ≥ 2: no full correspondence |
| P-23 | Lemma R | MR-pre:177 | PD | information level |
| P-24 | Exact qubit theory on one fixed finite carrier refuted; incompatible measurements in ε-form | Main:560; Main:566–580 | PD | Q→ side; finite-b open (#945) |

## §2. Conditional results (hypotheses named)

| ID | Result | Anchor | Layer | [C: hypotheses] |
|---|---|---|---|---|
| C-1 | OIPlusMin ⇔ exact finite QM | MinimalRepertoire:552, :562 | KC | OIPlusMin resources granted |
| C-2 | QM ⇔ DerivedOI with sourced pair flow | PairFlowEquivalence:199 | KC | `Fin 2`; pair flow granted |
| C-3 | Dense control ⇒ dense finite QM | DenseInstrumentBridge:496 | KC | DerivedOI, Kraus soundness, dense control; `Fin 2`; dense |
| C-4 | K3: quantum architecture ⇒ all finite endomorphic operations | SubstratumSource:136 | KC | complex matrix kinematics: "the quantum kinematics is in its premises" (RM:977) |
| C-5 | K1: d ∈ {1,3}; d = 3 with a native entangling gate | K1Bridge:138 | KC | `0 < d`, effect soundness with body preservation, K∞-Seed, K∞-Trans, K∞-V4, `IsNot`, `NativeGateOf`, `EntanglingOf` (RM:995–1006) |
| C-6 | K2: composite pair cone = Q3 | EqvK2MaxCone:153 | KC | drive, max cone, CNOT invariance, local tomography encoded in `W d` (RM:1008, :1014), both quantum resources; does not discharge H-Bell (RM:1020) |
| C-7 | Sharp seed from a stage test | StageCompletion:224 | KC | SC∞, `BinaryVisible`, `FiniteRank`, proved for no OI construction |
| C-8 | Equilibrium ⇒ ¬C2 ⇒ ¬C4 | Main §4.6 (:748–760) | PD | (EM); τ_mix ≪ τ_S; bounded-diameter V; coarse graining; finite S; bounded coupling; [31]; uniform erosion. The last arrow gives only an exponentially suppressed gap (Main:165–167) unless a threshold hypothesis is added (orphan 35, #1028) |
| C-9 | Readiness classes RR-AVAILABLE[H-sel], [H-law] | #914 c.6558349705 | — (owner classification rule, not a result) | selection never yields derived; H-law gives no access |
| C-10 | Equal-time independence and uniformity; k ≤ 1 redundancy; R1 as a coset test | MAP §4 (TC-1, TC-2) | PD | H-μ; TC-2 adds K1, cross-time, point cells |
| C-11 | Rule-h gate M5a, non-garbling `k1k2 ⊕ σk2` | MAP I9; NC1 (draft) | CJ | H-rule, H-prior-NC, prepared gate and setting path, joint L1 field condition, Q1, Q7, a display |
| C-12 | Native-Y two-tick packet kernel; later read LA-EQUAL/EMPTY over L+6..2L; selectors G, R identical kernels | #1009 (`c981a006`, `8af2d904`) | EX | P0_NY pins, H-prior, H-inventory, H-access, H-rule, H-torus |
| C-13 | SL-U reduces lift freedom, never selects; ⇔ preparation no-signalling at \|A\|=1 | #866 (`0dc06979`, off-main) | EX | carrier 𝒪₁; at \|A\| ≥ 2 hidden-sector separability |
| C-14 | Composition contract | #912 REPORT | PD (toy cases) | physical kernel, consecutive-stage fit, freshness |
| C-15 | Lemma 1: finite visible sector | Main:48 | PD with a KC step | finite-area/finite-mode coupling; total finiteness a posit (Main:62); Main:46's finite-S inference a live defect (#1013) |
| C-16 | B1-C: joint bijections NI under configuration-diagonal reads; every stochastic Γ_W has an AR dilation | PL-BSEL2 §2; Main:212 | PD | configuration preparations, H-fac, configuration-diagonal cells; NI only; Main:212 is a one-step, existential dilation |

## §3. The F2 block

| Obligation | Status (layer) | Owner | What exists | Missing | Must not |
|---|---|---|---|---|---|
| **F2(a)** physical extension | OP | #914 | No candidate passed G1–G8 (#864 closed; #875). Present architecture INDEPENDENT (P-4). Continuum carrier (#1007): analysis only (#914 §4) | Branch I (O-ACC/O-RDY → … → O-INS); Branch II incl. K2 physical (O-K2 P side); O-PHASE; one consequence beyond its target (RM:1126–1130; §A.29) | assume the resource; read C-1…C-7 as sourcing |
| **F2(b)** sufficiency | **OP (RM:1131)**: conditional assembly theorems exist under other granted resources (C-1…C-7; C-4 with quantum kinematics in its premises, RM:977), none from a fixed E | #914 | assembly route (the K chain) | an E to assemble from; K2's M side; K∞ seams (O-KT, O-KC, O-KS); Kₙ (O-KN); A1/A2 gates (orphan 24); H-Bell | present a conditional theorem as F2(b)'s status or as a derived extension |
| **F2(c)** necessity | OP (only P-13, abstract) | #875 | scope N1/N3′ adopted 2026-10-17 | B24/N2 after X is fixed (orphan 23) | run before X and its premises are fixed |

**Missing obligations blocking F2, by logical dependency** (L-edges; ★ = earliest, jointly per branch):
1. ★ Branch I: **O-ACC** and **O-RDY** (O-RDY ← O-OBSMU's μ leg, or a named prior carried as a condition). If O-ACC
   records a convention, O-RET's first tick is the earliest physical ingredient of Branch I.
   ★ Branch II: **O-DRV, O-GEO, O-K2(P), O-4C**.
2. **O-RET** ← O-ACC or O-RDY.
3. **O-REC** ← O-RET, O-ACC. **O-OBS** (recording observer) ← O-REC. Retention, accessible records and observer
   emergence are three obligations even if one mechanism may later meet all three (MAP §2; J7).
4. **O-SET**: gate existence has no L-prerequisite; a display ← O-RET (B §4).
5. **O-INS** (row 20) ← O-RDY, O-SET, O-REC, O-ACC.
6. **O-PHASE** ← O-OBSMU; **O-CTX** ← O-INS and certified equivalences (O-BSEL); **O-BORN** (17c) ← O-INS.
7. **F2(a)** ← Branch I through O-INS, Branch II, O-PHASE. **F2(b)** ← a fixed E, O-K2(M), O-KT, O-KC, O-KS, O-KN and
   orphan 24. **F2(c)** ← a fixed X.

## §4. Obligation matrix

Owner = one accountable issue, PR or plan; "#914 (interim)" until the decision named. Holds stay in force: #1009
`d4a80fc8`, #1023 `af1e9be2`, #1011 `947761dd`, #1003 `0efd67a6`, #918 `fa32b043`.

| ID | Obligation | Layer / status | Owner | Logical prerequisites (L) | Research links (R) | Circularity flag: must not assume | Next decision |
|---|---|---|---|---|---|---|---|
| O-ACC ★ | Record whether one retained tick of access is native for V (R3 on K1; S-L7) | OP (P; classificatory) | #914 (interim; D-04) | declared V: I6 partition, identity across time, H-product | #1009 S2, #1023 step 2, O-OBSMU, AW-R1 (K1-linear watch) | H-2s, H-ret, H-access, pins; access native by choice | D-03–D-08 |
| O-RDY ★ | Sourced ready resource; K1 ready region (MR-1's element) | OP; RR-1 STAGE-VOID (not a physics result) | #1025 | O-OBSMU (μ leg) or a named prior [C] | Thread A, C §6(b), A §5, D patches | a record supplying readiness (Z1); selection as derived | D-09–D-13 |
| O-OBSMU | Stochastic interface `(Obs, μ)`; the measure fork | OP (negative bound P-7) | #866 | none | its observer-level instances: O-ACC (Obs), O-RDY (μ); #1007 | H-μ as a fact about dynamics | — |
| O-P2G | P2-G: no exact two-tick H-cur recovery for copy-form bijections, full support | CJ (M) | #914 (interim; D-14) | none | O-RET, O-REC, P-16 | beyond finite S or exact recovery | D-14–D-16 |
| O-RET | Retention beyond one tick (ER; persistence on W); its first tick if O-ACC records a convention | OP (P); C1 copy definitional | #1009 | O-ACC or O-RDY | O-P2G, O-C6A | recurrence, growing V_t, overlap, H-ret | D-16–D-20, D-24, D-25 |
| O-C6A | K1-PERS-1 arm (a): persistence on K1 | PD settled in scope by P-16 with 3c; r3 REVISE; owner's provisional preference: close as a scoped paper result | K1-PERS-1 (#914 c.6562048958; stub #1030) | none | O-RET | `PERSISTS-R2`; "recoverable" for a promise decoder | D-21–D-23 |
| O-REC | Accessible record in a distinct sub-state (I13: R1, R2, R3, untailored prior) | OP; MR-1 scoped GAP | #1023 | O-RET, O-ACC | B Class C, C 3.5, D D9, E E2-d (one object, N6) | retention as record; H-ret-native as derived | D-28–D-31 |
| O-OBS | Observer emergence: rule-fixed partition, identity, location | OP; partition stipulated (I6) | #914 (P0) | O-REC for recording observers | self-measurement candidate (c.6558926162), C-8, orphans 8, 35 | Main:758 converse (Z6); J7 label | D-63, D-76 |
| O-SET | Setting-dependent interaction (Enc; NC-1) | OP; DEFINITION-OPEN, Q1/Q7 open | #1009 | display: O-RET | C-11, M6, links (SM:118, :803–811) | independence from uniformity (Z4); pins sourced (N4) | D-32 |
| O-INS | Native P+S+R+RR instrument (row 20) | OP; representable only | #914 | O-RDY, O-SET, O-REC, O-ACC | #910–#912, #885 items 1–6 | supplied calibration, clock, access | D-66 |
| O-REUSE | Reusable instruments, composition, freshness, background convention | PD toy (C-14); NP-AVG-1 open | #912 | O-INS | #929/#935, #913 depth/menu gates | composition as sourcing | D-69–D-71 |
| O-P0 | Relative-evolution selection | OP, localized (P-14) | #866 | O-OBSMU | C-13, O-LOC | SL-U as selection | — |
| O-BORN | Born exponent selected (row 1e); Born statistics across settings (17c); calibration | OP | #914 | 17c ← O-INS | #913 calibration gate; O-BAR; Main:226 vs :20 (VER) | Q_fb's Born form as selection | D-45, D-66 |
| O-BAR | Barandes correspondence: scope of the import, citations, gauge comparison | M: external + PD; P: OP; Q: none (§4b) | #924 | none | PL-BSEL2 (comparison, readings), #1026, orphans 17, 18, 39, 40 | representability as derivation | D-42–D-44 |
| O-BSEL | Gauge vs operational distinguishability (BSEL-2 B1–B6) | PD/OP (§4c) | PL-BSEL2 (home per D-41) | B6 ← O-REC, O-SET | P-11, P-22, #866 relation | gauge = operational (Z7); E's candidate as theorem | D-33–D-41 |
| O-PHASE | Sourced operation outside both invariants (rows 8, 9, 11, 12; L3) | OP; present architecture INDEPENDENT | #914 | O-OBSMU | #1022 (G★ item 3, 25 rules), #1011, #1007 | phases as premise; cardinality as source | D-64 |
| O-4C ★ | Four-copy coherence, physical source | OP (P) | #869 | none (D-02) | O-4CK | the target cone (stage-6 disguise test) | D-02 |
| O-4CK | Certify `kt4_forward_ie1` with its hypotheses | CJ (design-built) | #870 | none | O-4C | certification as sourcing | — |
| O-CTX | Operational contextuality from native P+S+R+RR | OP | #914 (c.6556454972) | O-INS, O-BSEL | #866 relation | no witness ⇒ noncontextual model | D-65 |
| O-BELL | Composites; no-signalling with Tsirelson (row 16) | OP; PR also realized | #914 | O-K2 | #970 track 6, RM:956–971 | K2 as H-Bell | — |
| O-K2 ★(P) | Joint-test validity and composition | M: C-6 (KC, conditional); P: OP | #868 | P side: none (D-02) | O-BELL, #913 composites | PSD/max cone by definition | D-02 |
| O-KT | K∞-Trans as a dimension seam (T-DRIVE3) | CJ (sketch, re-checked on paper) | #914 (interim; D-52) | none | P-12, #897 | Drive as Trans | D-52 |
| O-KN | Kₙ via qubit-power descent (#898, ←) | CJ (design-built) | #898 | none (KTOKEN-MAXCONE-1 on main) | #868–#870 | F1 framing | D-55, D-56 |
| O-KC | K∞-Copy, relative form (#897) | ⇒ CJ (design-built); ⇐ OP | #897 | none | O-KT (R), unblocks #874 | ⇐ from ⇒ | D-57, D-58 |
| O-KS | K∞-Stage first instance (#900, absorbing #896) | OP | #900 | #867 for scope | O-NG1, #871 | — | D-46–D-48 |
| O-NG1 | NG1-POLY: finite-carrier body is a polytope; no drive | CJ | #914 (interim; D-53) | none (abstract hypotheses) | O-KS | a #900 cell or verdict input | D-53 |
| O-L3R | L3-REAL realization converse (row 18) | → partly KC; ← OP | #899 | none | O-HINF | converse from membership (circular) | D-49–D-51 |
| O-WT2 | Hidden conjugation from word traces, general pairs (#901; row 19) | → KC; ← OP | #901 | none (#985 is R) | O-R23 | — | D-59, D-60 |
| O-LOC | Locality verdicts vs identification of parts | OP (EX planned) | #903 | none | O-P0, SM:68 | — | D-61 |
| O-DRV ★ | Physical source of the drive (K∞-Drive, off-axis operation) | OP (P) | #865 | none (D-02) | O-KT | a flow's description as source | D-02 |
| O-GEO ★ | Elementary-system scope; sharp-effect principle | OP (P) | #867 | none (D-02) | O-KS, #902 (parked) | qubit or dimension in the definition | D-02 |
| O-KREL | Relative-gate transport into the pair interface | blocked | #874 | O-KC | #913 composites | — | — |
| O-R23 | Local rule selection; gauge uniqueness; Lemma 24.1 (row 19) | OP; 24.1A partial (`WT3_spanning_iff`) | #983 | 24.1B/C rounds (#987/#988) | #979, #984 | uniqueness by definition | — |
| O-HINF | Finite → continuum completion (row 18) | OP | #872 | finite reconstruction | O-L3R, #1007 | a blanket OI ⇒ QFT claim | — |
| O-ORF | Observer-relative finiteness; finite-S defects | owner principle; theorems OP | #1007 | none | #1015/#1017, #1013, #1012 | Lemma 3 beyond the finite branch | — |
| O-BND | Finite boundary entropy, d = 3, GR controls | OP | #1014 | O-ORF | #1016 (review not started) | infinite carrier as gauge | — |
| O-SUB2 | Recursive sub-states and coherence sourcing | held | #1011 | — | O-PHASE | — | hold |
| O-YM | Gauge fields / Yang–Mills | held; no F2 row | #1003 | — | O-R23 | — | hold |

### §4b. Mechanisms, M/P/Q

| Mechanism | M (structure exists?) | P (native production?) | Q (F2 behaviour?) | Rows |
|---|---|---|---|---|
| Barandes stochastic–quantum correspondence | external theorem [11, 12] (Main:210, :658); uncompressed form in-house (P-1; Main:218, :536) | OP: Barandes' devices not sourced (BSEL-1 Q1 UNRESOLVED); Main:212's W is existential | representation only: Q_fb is universal (Main:556) | O-BAR |
| Born rule | Born form exhibited in Q_fb (P-1) | OP (supplied, not derived; RM:1141) | OP (rows 1e, 17c). Main:226 ("The Born rule is the equilibrium distribution of the indivisible process [11, 12]", §3.1, manuscript voice) and Main:20 ("does not select the quadratic exponent") agree only if :226 reports the source's claim; [11, 12] unread: VER, no defect established | O-BORN |
| Native measurement (P+S+R+RR) | representable (Main:482, :566, :582; Prop. U) | OP: no element reaches derived (#914 c.6556841398 §2) | OP (row 20) | O-INS |
| K∞ / K chain | KC conditional (C-4–C-7); seams OP; T-DRIVE3 CJ | OP (#865, #867, #868, #869 unstarted) | sufficiency once granted only; kinematics in the premises (RM:977) | F2(b) |
| Retention (copy form, K1 transport) | C1 copy definitional; P2-G CJ | P1, P2 PD [C: H-μ] (scoped K1 results); native access OP (O-ACC) | none: retention is not a record; on K1 no selection or back-action | O-RET |
| Rule-h gate M5a | CJ (C-11) | pins supplied; outside K★ | Enc only; no record | O-SET |
| Controlled lift F(x,s) = (T_s x, s) | PD | conserves s: no setting change | not an instrument | O-SET |
| Self-measurement S = (𝖠, 𝖡, 𝖤) | a label (J7) | missing in all five threads | — (safeguard: transfer, records, back-action, persistence) | O-OBS |
| Continuum hidden carrier (#1007) | removes Main:560 by construction | OP (research) | OP | O-PHASE |
| Thread E candidate (MC relation; Γ_W 4×4 question) | B3 reduced to Re c_r = Im c_r (PD [R]); torus form CJ [P] | absent from Main:99's class under a reading only | — ; stays a candidate, never a theorem | O-BSEL |

### §4c. BSEL-2, kept as reviewed (RV-BSEL2 round 2; owner-endorsed qualifications)
- **NI is not AR.** AR ⇒ NI for reads refining {Q_e}; the converse fails (`G = 1`). B1(a), B1(b) VERIFIED for NI (PD [R]).
- **B1(c)**: (⇐) VERIFIED; (⇒) REFUTED as stated (RHC5); the ∀U repair is unverified (GAP).
- **One-time equivalence**: (⇐) VERIFIED, trivially; (⇒) GAP. The "⇔ configuration preparation ∧ NI" clause is withdrawn.
- **B4 refuted, replaced by B4′**: H-comp is a gauge fixing `TwoSidedRelated` does not make; 𝒪₂ fails gauge respect (RHC6).
- **Round-2 notes**: R2-1 the B1 note *decides* (c)(⇒), either outcome allowed; R2-2 if the composition rule's gauge
  fixing is sourced, the time-dependent right freedom is not gauge for that physics, an outcome B4′ must carry; R2-3
  "TG3 on 1, J/4, … is in `PPer`" is [P].
- **Owner-endorsed:** physical sourcing can change gauge status relative to that interface; no universal gauge
  classification follows. Thread E's candidate stays a candidate.

## §5. Parallelizable sets (non-circular now)

- **Set A, physical, earliest.** O-ACC (audit under full support) ∥ O-RDY (a reviewed RR-1 successor or K1 readiness
  unit, prior named) ∥ Branch II sources (#865, #867, #868, #869). None uses another's output. O-ACC and O-RDY must not be
  combined into "a ready slice is readable" (Z1/N4 direction).
- **Set B, observer-free mathematics.** O-P2G; BSEL-2 B1(c)(⇒) and B4′ (they classify interfaces, not their
  availability); O-KT; O-KN; O-KC ⇐; O-L3R finite stage; O-NG1; O-4CK. None takes a P-row conclusion as a premise.
  The rule-h P1 analogue (S3) is not in this set: it waits for O-ACC's verdict (D-24; RV-1009).
- **Set C, scoped closure.** O-C6A as a paper record (it consumes only P-16–P-19).
- **Set D, consistency and editorial** (bands unchanged; no F2 movement): #1028, #1029, #924/#1026, #1015/#1017/#1013,
  #945, #1004; the TrajectoryMemory K level. **Overlapping sites, sequenced (§A.25):** Main:218: #924 (M3) first, then
  TC D-6 carried by #924 once #1028 decides it (orphan 40; DISP §2.3). Main:48/:62: #1017 (#1013 path) first, then
  #1028's FA D-21 (orphan 37). Main:566–584: #945 first (§3.4 precision, Main:538), then #1029's Main:584 (orphan 38).
- **Not parallel.** O-REC before O-RET and O-ACC; O-SET displays before O-RET; O-INS, O-CTX before their inputs;
  O-PHASE and O-P0 before O-OBSMU; F2(c) before X; B6 before O-REC and O-SET; any readiness-conditioned branch (C §6(b),
  A §5, D patches) before O-RDY.

## §6. Duplicates merged; orphans and owner items checked

**Merged (one row, one owner).** P2-G (#1009 D2, #1023 dec. 1) → O-P2G. Previous-slice audit (#1009 S2/D3, #1023 step
2/dec. 4) → O-ACC. The record-forming map (A R5, B Class C, C 3.5, D D9/P3, E E2-d) → O-REC, counted once. Readiness
(Thread A, RR-1, MR-1's C-3 element, C §6(b), A §5) → O-RDY. The H-μ members (A (c3)/(c4), TC-1, TC-2, 0C, L-D, P1, P2,
CE-1) are one hypothesis, weighed once (MAP §4, X8). #896 → #900 (O-KS). #865/#867/#868–#870/#874 are the physical sides
of K∞ seams, not duplicates of #896–#901. #872 ↔ #1007 lane D → O-HINF. #1013 ↔ #1015/#1017 → O-ORF. #913 ↔ #914 ↔
#866: hubs, not rows.

**DISP orphans (44).** In scope → row: 8 → O-OBS; 9 → P-10; 17, 18, 40 (Main:218 via #924) → O-BAR; 39 ("certified
exactly", Main:214/:484/:522/:534) → P-1 note and O-BAR; 19 → O-BSEL; 23 → F2(c); 24 → F2(b); 28, 31 → P-10, P-1
notes; 33 (MAP findings) → this matrix carries N1 (confirmed by 0N1), N3 (criterion in §0.5), R3-2 (H-product), R3-3
(C-8); the rest rides on D-78; 35 → C-8/O-OBS; 36 (Sch21) → O-BAR; 10, 11, 12, 13, 14, 15, 21 → O-ORF/O-BND; 1, 2, 3, 4
(#945) → P-24 (Q→ side, not F2-blocking); 16 → O-R23; 37, 41, 43, 44 → consistency of §1–§2 status surfaces via #1028
(VER/SCI), no F2 row; 38 → O-INS/O-BELL as ED via #1029. Out of scope (editorial, SM, gravity or publication): 5, 6,
7, 20, 22, 25, 26, 27, 29 (O6, #970), 30, 32, 34, 42.

**Register and plan items.** #871 → O-KS link, unplaced pending D-46. #902 (parked) → O-GEO. #873, #970, #944:
full-physics tracking, out of F2 scope. #918/#941/#942, #923/#934, #960, #1004, #1008, #996: out of scope. #985/#986,
#987/#988, #984 → O-R23. #1012 → O-ORF. #1016 → O-BND. #1022 → O-PHASE. #1025 → O-RDY. #929/#935, #912 → O-REUSE.
#1030 → O-C6A. #1026 → O-BAR. Superseded PRs (#961, #963, #964, #969, #971, #973–#975) and #972: no F2 obligation;
their branches stay (PREG).

## §7. Decisions for the owner (one question each, in route order)

**Start here** (the review's eight, adjusted to this revision):
1. D-01 (adopt §0.5 as revised).  2. D-03, D-04, D-05, D-06 (O-ACC audit: interim owner #914, home, authorization,
full support).  3. D-07 (recording rule; (a) only if derived).  4. D-08 (decision 3c).  5. D-09, D-11, D-12 (RR-1
successor or K1 readiness unit, prior named).  6. D-13 (readiness-conditioned branch under Z1).  7. D-14, D-15
(P2-G home and verification).  8. D-16 (exact recovery or TV bar).

Route
- D-01 Adopt §0.5, as revised, as the coordinating route (yes/no).
- D-02 Branch II: keep O-DRV, O-GEO, O-K2(P), O-4C as an independent root, or make them L ← O-OBSMU (choose).
- D-03 Interim owner #914 for O-ACC, O-P2G, O-KT and O-NG1 until their homes are decided (yes/no).

Access (O-ACC) and readiness (O-RDY)
- D-04 O-ACC's home: #1009, #1023 or a lane-neutral note under #914 (choose).
- D-05 Authorize O-ACC as a paper audit with independent review (yes/no).
- D-06 Pose O-ACC under a full-support prior (yes/no).
- D-07 Adopt the recording rule: (a) "V's own configuration" only if derived from V's coupling (and it makes no mechanism native); otherwise (b) named H-2s; (c) "hidden" only where the sources so place it (yes/no).
- D-08 Decision 3c stands (yes/no).
- D-09 An RR-1 successor amendment (yes/no).
- D-10 Its overlap rule: reading A or B (choose).
- D-11 K1's ready region: the RR successor or a separate K1 readiness unit (choose).
- D-12 O-RDY positives: under a prior named now, or held until the measure fork is addressed (choose).
- D-13 Readiness-conditioned branch: inside #1009 or held under Z1 (choose).

Retention (O-P2G, O-RET, O-C6A)
- D-14 P2-G's lane-neutral home (choose).
- D-15 Authorize P2-G's verification, exact and approximate recovery stated apart (yes/no).
- D-16 Exact recovery or a declared TV bar for O-RET and P2-G (choose).
- D-17 The same criterion for H-ret-native (yes/no).
- D-18 ER: a uniform pre-declared bound on \|V_t\| and diameter (yes/no).
- D-19 ER: V_t ∩ Σ = ∅, or access also at t₀ (choose).
- D-20 ER: no limit, a speed limit or a cardinality limit for moving or distributed interfaces (choose).
- D-21 Close C §6(a)'s persistence arm as a scoped paper result (yes/no). D-22 A labelled non-persistence inventory computation (yes/no).
- D-23 Keep the front lemma deferred unless load-bearing (yes/no).
- D-24 The rule-h P1 analogue (S3) after O-ACC's verdict (yes/no).
- D-25 Moving and distributed interfaces (S4) after D-18–D-20 (yes/no).
- D-26 #1009 work: release the hold or open a linked draft PR (choose). D-27 Refresh #1009's body (yes/no).

Records (O-REC) and settings (O-SET)
- D-28 Admit H-ret-native as a named hypothesis on #1023's terms (yes/no).
- D-29 Keep #1023 held at `af1e9be2` (yes/no). D-30 MR★:1353's correction: apply when the hold lifts, or defer (choose).
- D-31 Routes A/B re-enter MR-1 as K1P lemmas, as a unit not reopening K★, or not at all (choose).
- D-32 B's rule-h gate-existence fixture, which claims no display, proceeds in parallel (yes/no).

Gauge, Barandes and Born
- D-33 The B1 note decides (c)(⇒) under the ∀U repair, outcomes VERIFIED/REFUTED/GAP/VOID (yes/no).
- D-34 The gauge-respect rule: always reported, void only for gauge-class readings (yes/no).
- D-35 B4′ as one paragraph carrying R2-2's sourced-gauge-fixing outcome (yes/no).
- D-36 B3: pursue as pure mathematics or park (choose). D-37 B3's exact certification, after D-33 reports (yes/no).
- D-38 B5's lane: Track B or K∞ (choose). D-39 B5's Lean work (yes/no).
- D-40 H-comp: named at each use, or two-time routes deferred (choose).
- D-41 BSEL-2's home: a planning Issue now (yes/no).
- D-42 Add Bar26 Thm 3.3 to BSEL-2's literature (yes/no). D-43 Read Barandes 2025 (Born rule) first-hand (yes/no). D-44 Read Sch21 first-hand (yes/no).
- D-45 Record Main:226 vs Main:20 as a first-hand VER item under O-BORN, with the reading in §4b (yes/no).

K∞
- D-46 Ratify PL-KINF's seven classes (yes/no). D-47 The 10-18 no-token rule applies to #821/#896 (yes/no).
- D-48 Fold #896 into #900 with the fallback (yes/no). D-49 L3-REAL: retitle #899 or a successor Issue (choose).
- D-50 #899's two cuts: keep or reverse (choose). D-51 Post the revised #914 row-18 note (yes/no).
- D-52 Open T-DRIVE3 as an Issue (yes/no). D-53 NG1-POLY as a separate Issue, not waiting on #900 (yes/no).
- D-54 Ratify PL-KINF's ranking (yes/no). D-55 #898: state ← alone (yes/no).
- D-56 #898's →: an untokened lemma or dropped (choose). D-57 #897 in the relative form on `f435a13c` (yes/no).
- D-58 #897's ⇐ of `hcov`: a lemma or an explicit non-claim (choose). D-59 #901: after #985 or in parallel (choose).
- D-60 Keep #901's six-attempt budget (yes/no). D-61 Re-home #903 to P0 under #866 (yes/no).
- D-62 Serialize module landings (yes/no).

Hubs, records and status surfaces
- D-63 O-OBS: keep #914 as owner or open a dedicated issue (choose). D-64 O-PHASE: keep #914 or a dedicated issue (choose). D-65 O-CTX: keep #914 or a dedicated issue (choose).
- D-66 Fold #913 only after A1/A2 and the #912 dependency are restated in #914 (yes/no).
- D-67 #875: B24 waits on a fixed X (yes/no). D-68 #875: E1-L described as a replacement-interface construction (yes/no).
- D-69 #912's landing (yes/no). D-70 Retire #935 to #929 (yes/no). D-71 #929 R1's two-layer freeze (yes/no).
- D-72 #1022: retain PC-1 records on `main` or keep the draft (choose).
- D-73 C3's K level, given TM-A KERNEL-CLEAN and TM-B PARTIAL (choose). D-74 Hidden-memory clause (c)'s K level (choose).
- D-75 Adopt DISP's corrected C-1 wording (yes/no). D-76 Fast bath: narrow, add a threshold hypothesis, or defer (choose).
- D-77 Keep the process-dilation grade P (yes/no). D-78 Post MAP with MAP-R2 on #914 (N1 confirmed by 0N1), or let this matrix carry its findings (choose).
- D-79 Adopt §5's sequencing of the overlapping Set D edits (yes/no).

**Non-claims.** No equivalence, inequivalence, contextuality or no-go claim. No candidate, carrier, relation (MC
included), selection principle or access rule is adopted. Sketches (P2-G, T-DRIVE3, FL, NG1-POLY, the B1 repair, B3's
torus form) are cited at their grade. "Not found" refers to the sources read (§A.19). Consistency work: bands unchanged.

</details>

## Numbered register

Original endpoint, witness and lane register from #914, from §1 through the #885 carry-over. PG means `verification/programmes/oi-qm/PROGRAMME.md`, M means `papers/Main.md`, and RM refers to historical ROADMAP lines at `3a73cf64`. Keep the frozen ROADMAP unchanged. The register's ranking, owner language, branch state and status labels are historical.

<details><summary>Numbered obligations and instrument questions</summary>

## 1. The endpoints

**F1: OI + explicitly justified physical conditions ⇔ target QM** (PG:525-529). **Retired for the presently stated architecture** (RM:1545-1547; PG:515-523). The retirement rests on the frozen-sourcing verdict.

| Direction | Kernel result | Carrier | Witness |
| --- | --- | --- | --- |
| QM → OI core | exact finite QM satisfies the consequence closure and the sealed core | every nonempty `A` / `Fin 2` | `derivedOI_of_qm`, `derivedOICore_of_qm` (RouteB); `qm_implies_oiCore` (CompletedOI) |
| OI → QM fails for the sourced theory | the theory the stated access generates has no quarter phase and no dense control | phases: every nonempty `A`; dense control: `Fin 2` | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` (FrozenSourcing) |
| OI core → QM fails at class level | some theory satisfying `DerivedOICore` (the substratum theory) is not QM, even with phases granted | `Fin 2` only | `routeB_target`, `derivedOICore_not_phaseFree`, `target_not_qm` (RouteB) |
| The cut under the closure | `DerivedOI T → (QM ↔ PhaseFreeRichness)` | every nonempty `A` | `derivedOI_qm_iff_phaseFree` (RouteB) |

F1 is not refuted for an extended architecture (frozen-sourcing audit, "What the outcome does not establish"; PG:521).

**F2: OI + a named extension `E` ⇒ finite operational QM. Active endpoint** (RM:69, RM:1117-1137). It has three parts, all **open**:

- **Extension.** A principle stated in OI's own terms that sources the nonclassical operations, valid measurements and compatible transformations. It needs its own sourcing argument and at least one consequence beyond the resource it supplies (§A.29). Assuming the resource states it; it does not source it.
- **Sufficiency.** Assembly theorems exist only once a resource is granted:
  - `qm_of_oiPlusMin` (MinimalRepertoire);
  - `qm_iff_derivedOI_pairFlowSourced` (PairFlowEquivalence, `Fin 2`);
  - `denseFiniteQM_of_denseControl` (DenseInstrumentBridge, `Fin 2`; dense, not exact);
  - the K chain.
- **Necessity.** Assessed separately for each principle of `E`. Only the abstract independence of the OI⁺ principles is proved (`oiPlus_independence`, CompletedOI).

## 2. Obligation matrix

**Status key:**
- **K**: proved in the kernel.
- **K/C**: proved in the kernel, conditional on the complex-matrix setting or on a named resource.
- **C**: conditional on named hypotheses.
- **I**: settled independent, a kernel negative for the present architecture.
- **Pp**: proved on paper.
- **O**: open.

Directions: `→Q` means OI→QM; `Q→` means QM→OI.

| # | Obligation | Dir | Status | Witness | ROADMAP |
| --- | --- | --- | --- | --- | --- |
| 1 | Finite observable-law representation S ⇒ D ⇒ Q_fb ⇒ S | both | K | `S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S`, `finite_horizon_equivalence` (Equivalence) | RM:38-42 |
| 1d | All-time finite realizability ⇔ `PPer` | both | K | `finiteRootedRealizable_iff_pper` (RootedClassificationAllTime) | RM:1569-1577 |
| 1e | Quadratic Born exponent *selected* | →Q | O | M:20, M:556 | — |
| 2 | OIPlusMin ⇔ exact finite QM; OI⁺ ⇔ QM; typed shadow determination | both | K/C | `qm_of_oiPlusMin`, `oiPlusMin_of_qm`, `carrier_general_oiPlus`, `typed_determined_iff` | RM:68, RM:975 |
| 3 | K3: quantum architecture ⇒ all finite endomorphic operations | →Q | C | `genTheory_qm_of_quantumArchitecture` (SubstratumSource) | RM:68, RM:980-993 |
| 4 | K1: `d ∈ {1,3}`, `d = 3` with a native entangling gate | →Q | C | `three_of_nativeGateOf` (K1Bridge) | RM:994-1010 |
| 5 | K2: composite pair cone = `Q3` | →Q | O (conditional theorem) | `pairCone_eq_Q3_of_drive_maxCone` (EqvK2MaxCone) | RM:1011-1019 |
| 6 | K∞: field-neutral premises | →Q | O | negative `not_boundaryTransitive_flow` (OrbitGeneration; Drive ⇏ Trans) | RM:1020-1070 |
| 7 | Kₙ: elementary `d = 3` → every finite carrier | →Q | O | — | RM:1071-1082 |
| 8 | Phase source from the stated access | →Q | I | `permTheory_phase_ceiling` (FrozenSourcing) | RM:1528 |
| 9 | Dense/nonclassical control from the stated architecture | →Q | I | `permTheory_dense_ceiling` (FrozenSourcing), `obsTheory_rule_independent` (SubstratumInterfaceAudit) | RM:1529 |
| 9b | Route B: derived core ⇏ phase-free richness (`Fin 2`; phases stipulated) | →Q | K (separation; not classified by ROADMAP, R-2) | `routeB_target` (RouteB) | not cited (finding R-2) |
| 10 | Under `DerivedOI` and Kraus soundness, dense control ⇒ dense finite QM (`Fin 2`) | →Q | K/C | `denseFiniteQM_of_denseControl` (DenseInstrumentBridge) | RM:1538-1543 |
| 11 | Executable intermediate layer flow | →Q | I | `flow_endpoint_refuted` (FlowEndpoint) | RM:1530 |
| 12 | Observer-level lift: landing forms L1, L2, L4 settled; **L3, the wave-operator lift, underdetermined** (`lift-source-audit.md:299`); **selection gate: no qualifying candidate identified in the bounded reviewed record** ([decision and named controls](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6707509318)) | →Q | I (L3 open) | `not_layerFlowExecutable_of_preservesDiag` (LiftSource) | RM:1531 |
| 13 | P0: what selects the relative evolution | →Q | O (localized) | Track B act kernels | RM:63, RM:79-130 |
| 14 | Stochastic interface: source `(Obs, μ)` | →Q | O (negative bound) | `ensemble_underdetermined` (StochasticInterface) | RM:70, RM:920-936 |
| 15 | Physical C4 at the cuts | →Q | O (exact residual) | `core_not_routedReadback` (PhysicalC4Discharge) | RM:66, RM:840-919 |
| 15b | `C4r` (strictly growing rooted distinguishability) ⇒ P-indivisibility within the horizon | →Q | K | `c4r_implies_pIndivisible` (CausalReadback) | PG §3.6-3.8 |
| 16 | Composites, Bell, Tsirelson (the finite construction also realizes PR, so Tsirelson is not selected) | both | O | M §3.3; M:414, M:429 | RM:67, RM:955-971 |
| 17 | Incompatible measurements realized in ε-form | Q→ | Pp | M:566-580 | — |
| 17b | Exact qubit theory on one fixed finite carrier | Q→ | refuted (Pp) | M:560 | — |
| 17c | Born statistics across settings *derived* | →Q | O | needs rows 2-7 and F2 | via RM:68-69 |
| 18 | H-∞: continuum / infinite-dimensional completion | →Q | O | partial: RegionLimit, CoherentContinuumSource | RM:71, RM:938-953 |
| 19 | Lemma 24.1: gauge exhaustiveness | Q→ (uniqueness) | O | negatives `ST3_pairC`, `ST4_pairC`; 24.1A `WT3_spanning_iff` | RM:64, RM:667-723 |
| 20 | Native preparation/measurement instrument (the carry-over below) | →Q (sourcing) | O (research) | research directories on main; #912 not landed | none (finding R-4) |
| 21 | F2: extension / sufficiency / necessity | →Q | O ×3 | §1 | RM:69, RM:1117-1137 |

**Leverage, a working ranking and not ROADMAP's:**
1. **A sourced operation outside both invariants** (not nonnegativity-preserving, not ones-fixing), joining F2, K∞-Drive/Trans and L3 (row 12). Rows 8 and 9 fail through `NonnegBounded`; row 11's countertheory has non-monomial layer flows and fails through ones-fixing.
2. **Kₙ and K2.** Without them, the K route from field-neutral premises reaches only the elementary `d = 3` ball (RM:1071-1077).
3. **The stochastic interface `(Obs, μ)`.** Every sourcing argument needs a fixed observation map.

## 3. Lanes and the rows they serve

Each lane states the row it can move. A lane with no direct row is not a default next task.

| Lane | Rows | Scope |
| --- | --- | --- |
| #1009 SUBSTATE-1 | 20, 17 | Native setting and later access. The randomized-setting unit gave identical joint kernels for both settings (review-accepted at `c981a006` on the research branch, not on `main`). The preregistered later-access test is executed; see #1009 for its result and review. Next target: a sourced **active** observer–apparatus coupling. |
| #1011 SUBSTATE-2 | constraint on the §4 route; 14/15 | NATIVE-PADIC-1: reduction mod `2^m` commutes with the α=1 reference wave step, so deeper digits cannot affect a fixed low-digit readout. No F2 row moves. Review-accepted at `c811e876` on the research branch, not on `main`. |
| #866 | 13 | Subsystem locality reduces lift freedom and does not select. |
| #910, #911 (merged) | 20, 17, 18 | Instrument construction and realization cost. |
| #912 (draft) | 20, 16 | A conditional composition contract; supplies no native gate or access. |
| #929 (NP-AVG-1) | 20 | Robustness of #912's native negative to the background convention. |
| #984 | 19 (indirect) | Locality assumptions do not select nearest-neighbour rules. |
| #1003 | no direct row | Gauge-action non-uniqueness. Carries the observer-relative finiteness position (#1007). |
| #923 | no direct row | Book ch18 randomness audit; not a QM claim. |

## 4. What an extension `E` has to answer

| Rows | Question |
| --- | --- |
| 8, 9, 11, 12 | Which access or interface makes available an operation that neither preserves nonnegativity nor fixes the all-ones ray? Non-monomial alone is not enough (`flow_endpoint_refuted`); changing the rule alone cannot (`obsTheory_rule_independent`). |
| 6 | Source drivability and boundary transitivity separately (Drive ⇏ Trans). |
| 7, 5 | A subsystem principle lifting `d = 3` to every carrier; local tomography for pairs. |
| 14 | A principled `(Obs, μ)`, or invariance of downstream claims under the residual choice. |
| 16 | No-signalling together with the Tsirelson bound. |

**Candidate under study: a continuum of hidden sub-states (#1007).** This is analysis to be tested, not an established route.
- A hidden continuum removes the finite-carrier obstruction M:560, but that is the problem it was built for, not a prediction.
- With the present configuration-level interface, measure-preserving dynamics plausibly stays inside the nonnegativity invariant. This is unproved: the kernel's classes are formalized for finite configurations, and NATIVE-PADIC-1 is a concrete instance of the decoupling. So cardinality alone is not expected to suffice.

The route would have to supply:
- (i) an interface map Θ whose image leaves both invariants (row 11), which is the open L3 entry;
- (ii) a sourcing theorem making the Θ-image operations available, not merely representable;
- (iii) a discharge of K∞-Drive/Trans and then Kₙ;
- (iv) a selected rather than chosen invariant measure.

It would have to preserve, as controls:
- S ⇔ D ⇔ Q_fb;
- the `C4r` route to P-indivisibility;
- the `PPer` scope, which must be restated;
- the frozen-sourcing, Route B and phase-source verdicts, which stay true for the present interface, so the route must name the premise it changes;
- `oiPlusMin_iff_qm` as the target;
- NATIVE-PADIC-1;
- #1003's `w` vs `w²` countercontrol.

It would have to deliver at least one independent prediction, such as Wilson-action selection, `p = 2` (row 1e), or a definite composite cone without assumed relations. It is to be rejected if Θ or the internal space can be tuned to fit any statistics.

## 5. PROGRAMME findings and historical ROADMAP discrepancies

- **R-1.** RM:64 and RM:706 say 24.1B is "named and not begun". The 24.1B and 24.1C preregistrations are frozen and merged on `main`, so "not begun" is stale under RM:24's own vocabulary.
- **R-2.** ROADMAP does not cite Route B, the class-level negative of row 9b.
- **R-3.** `route-b-audit.md:30` and `RouteB.lean:137` and `:393` gloss `DerivedOI` as everything the kernel derives from the substratum. Its phase conjunct is stipulated (`phase-source-audit.md:270-271`). The result stands; the gloss overstates.
- **R-4.** No ROADMAP row tracks the instrument programme (row 20). The natural home is F2's "valid measurements" clause.
- **R-5.** PG:3's status base (`a3695ce2`) is older than the F1 retirement recorded at PG:40 and PG:521.

## Carried from #885 (instrument programme, row 20)

This section is the Issue's earlier body, unchanged.

This Issue carries the open work of research PR #885 under `AGENTS.md` §A.43 item 6. #885 is closed **without merging**. Its branch, its commits and its discussion are kept; none of it is deleted or rewritten.

#885 did its job. It separated reproducing individual quantum behaviours from deriving quantum mechanics, and it set out what a complete measurement mechanism has to reproduce. Those results define the specialised research in #910–#912. Nothing in #885 is adopted on `main`: its records are research history, not landed evidence.

### The final record

- **Branch:** `research/missing-component-20261020`, kept as is.
- **Final commit:** `fd18205b47649ff4bd43857b908f6f646941e89f`. Its PR CI run 40099540760 passed: 24 jobs successful, 1 skipped as expected.
  - The final structured-evidence diff was independently reviewed. The first review blocked on two overclaims, which were fixed, and the re-review accepted it.
- **Accepted synthesis:** `cddcd3f5eece6d6c29dcab05fccc55027be70d86`. Its independent review chain ended in ACCEPT, and its PR CI run 40093886297 passed. The designation is recorded in #885 comment 6384775458.
- **Directory:** `verification/programmes/oi-qm/reconstruction/research-planning/missing-component-20261020/`, holding:
  - `INTEGRATION.md`: the question, the acceptance rule, the checkpoints, what is supplied rather than derived, and the open obligations;
  - `EVIDENCE-RETENTION.md`: what evidence is held for each checkpoint and what is not;
  - `PLAN.md`: the programme's nodes and their status;
  - `author-replays/AUTHOR-REPLAYS.json`: structured author replays;
  - `integration-reviews/`: the review reports, kept byte for byte.

### The question it framed

Can OI's fixed native reversible dynamics, with every resource and every access restriction stated explicitly, realize a reusable measurement instrument? Its complete public record and its outgoing carrier would have to obey, jointly and on every branch including failures, the law of a quantum instrument on the qubit menu. And which ingredients remain supplied rather than derived?

**Acceptance rule for candidates** (from `INTEGRATION.md`):
- The whole public history and the outgoing carrier are checked jointly, on every branch.
- Fresh resources must be independent, conditional on every earlier outcome and herald.
- Correct reported outcomes, or correct pooled outgoing marginals, are not sufficient. X→Y→X statistics alone do not separate a wrong Y calibration, 5:2:3 against 5:3:2.
- Per-port freshness is not sufficient; a joint proof is needed.

**Supplied, not derived:**
- the calibrated menu, i.e. the Born probabilities of the 12-state model, which reciprocity does not select;
- readiness, the initial fair resources and their independence;
- the clock, the settings and their local selection;
- access: which registers are public, private or never read, and when.

### Open obligations

1. **Transport theorem.** The general transport and frontier theorem that the native constructions inherit needs an independent proof review. Reproducible checkers do not discharge it.
2. **Native Y read-and-reset.**
   - From the native-X outgoing carrier: a native stage that takes the three reachable codes to a clean Y operand.
   - Then a reset with fresh conditional resources, in the calibrated post-Y ratio 5:3:2 with z fresh and fair.
   - Then X→Y→X and X→Y→R, with every failure branch and the full outgoing carrier.
   - Continued in #910.
3. **A reusable interface.** An outgoing encoding that the next instrument accepts natively, without a decoder that reads history.
4. **Selection.** A native relation between a physical direction and the operational observable, or a physically justified restriction, that selects the calibration.
5. **Native preparation, clock and settings; access closure.** Continued in #911 (states and dynamics) and #912 (composition and access).
6. **Unrestricted depth and menu; composite systems and Bell structure.** Continued in #912.

**Evidence limitations recorded in #885** (Gate 1 stays open):
- The independent reviewers' own computations for the selector-record, native-selector and read-reset checkpoints are not retained. Their findings, among them the 7/30 bound and the dual-certified LP results, remain attributed to the review reports.
- The six author bundles are identified by sha256 and held outside the repository. Their replays reproduced byte for byte on 2026-10-24, but they cannot be regenerated from the repository alone.
- The two rows citing #910 rest on #910's unmerged branch.

No full OI-to-QM equivalence is established. A failed construction refutes that construction, not OI in general.

### Where the work continues

- #910: native measurement construction (`draft/native-y-research-checkpoints-20261024`).
- #911: states and dynamics (`draft/oi-states-dynamics-20261024`).
- #912: composition and access (`draft/oi-composition-access-20261024`).

Each has its own designated writer. A result that is to land on `main` must satisfy §A.42 at that time.

</details>
