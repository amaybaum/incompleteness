# COMP-IFACE-1 under OI-COMP-1 (#1220): one complete native computational protocol, plan (rev 0)

**Standing.**
- Bounded plan, paper-only. Drafted by a drafting agent; independent non-author plan acceptance is required at its exact head before any argument. The writer of the argument is designated by the owner (§A.45 rule 3).
- **Authorization** (owner `amaybaum`, 2026-11-30, relayed verbatim in the planning brief): "Approved: resume bounded planning for OI-COMP-1 (#1220). Execution requires separate approval. Build on the existing accepted planning results, focusing on COMP-IFACE-1: establishing one complete, physically justified native computational protocol. Coordinate with nonequilibrium record formation to avoid duplicating the investigation of physical resources. Remain neutral about whether OI preserves, explains or eliminates quantum computational advantage. Determinism alone does not imply efficient classical simulation. Use a separate branch, obtain independent plan acceptance and respect the applicable concurrency limits. No further research expansion is authorized for now." A GitHub record of this text with author and time is cited when the plan lands (§A.42 item 7; EVIDENCE F2). This plan authorizes nothing.
- **Base.** `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Evidence: `EVIDENCE.md` beside this plan; its labels ([K], [P-main], [R-main], [OFF], [L], [Iss]) are used here.
- **Unit definition.** #1220 comment 6748153622 items 1–4 (EVIDENCE E1), unchanged in scope. No research expansion: no new search for mechanisms, no construction, no operation proposed.
- **Proposed record directory (§A.36).** `verification/programmes/oi-qm/computation/comp-iface-1220-20261130/` on branch `research/comp-iface-1220-20261130`, one guiding draft PR (§A.43). `computation/` is a new category directory under the `oi-qm` programme, since no existing directory owns complexity-interface records.
- No computation, enumeration, simulation or Lean. No manuscript, census, registry or Issue edit. No premise adopted.

**Goal link (§A.47).** Serves #1220 (OI-COMP-1). The unit decides whether one complete native computational protocol exists on `main`'s anchor interface — every component sourced, with a total-resource ledger — or which component carries the first missing assumption. That decision is the precondition #1220 names for posing any mechanism-level simulation-cost question ("mechanism-level complexity results additionally require a specified, physically justified OI mechanism and observer interface"). Context: #914 (rows 8–12, 20; lanes O-ACC, O-INS) and #1169. Tier as recorded: labels `tier: provisional`, `tier: exploratory`; "High proposed (not adopted)" in c.7243907764; historical "supporting … Queued" in c.6775040569. The plan cites no tier as a ranking. The outcome expected is disclosed in §7 and is not part of the goal.

## 0. Three distinctions and the three operation tiers

- **Mathematical possibility.** Some protocol in a declared class is consistent with the anchor's kernel theory or a cited theorem.
- **Physical selection.** The component is fixed by the anchor's dynamics, its stated interventions and laws already admitted on `main`, not by a choice made for the target computation.
- **Operational realization.** An embedded observer's process executes the component through native couplings with a sourced producer, setting and clock.

A component is **sourced** only at the third level. Every component verdict names the highest level it reaches.

Operations are classed in three tiers, never merged:
- **T-adm (operator admissibility):** the operator lies in a stated class (e.g. `substratumClass`, CPTP maps).
- **T-avail (branch availability):** the family is available in the anchor's generated or observer theory (e.g. `obs_dynamics_avail`).
- **T-exec (native executable instrument):** T-avail plus a sourced physical producer, setting and timing inside the dynamics.

An operation that is encoded, admissible or mathematically allowed but not T-exec is **not sourced**. An imported quantum operation is a conditional benchmark, never OI-derived.

## 1. The anchor (fixed now, before any argument)

The common interface is assessed on one anchor, chosen by a criterion independent of the outcome: **the interface Main itself states.**
- Rule and carrier: the native second-order update of Main ledger item (xiii) (Main:738), linear form Main:298, on a finite periodic representative (Main:62), at the tuples the evidence records already use: `(q, α, d) = (2, 1, 3)` primary; the rounded `q = 2^16` rule on `ℤ³` (UNIV-1's Q) secondary. Results on the secondary are reported separately and gate nothing.
- Observer access: the stated interventions of Main:82 — bijective read-write dynamics, the phase intervention, φ and φ⁻¹ (EVIDENCE E3.1).
- Laws: only laws admitted on `main` or by an accepted RECFORM outcome (§3).

Alternative carriers (the SM two-site ring, `Fin 2` abstract theories, the `d = 1` Gibbs probe) are diagnostics. A component sourced only on another carrier is reported but does not count on the anchor unless a transfer is proved in the cited source.

## 2. COMP-IFACE-1 target: the six components

Each component receives exactly one status, with its source and layer:
- **PROVED** — sourced (T-exec level for operations), proved on `main` for the anchor, with complete support (§A.46 item 1);
- **CONDITIONAL** — proved on the anchor under a named open hypothesis about the anchor's physics, stated on `main` or carried as a named pending condition from RECFORM (§3); the hypothesis is not target-prepared;
- **MODELLED** — available only by supplying it: imported quantum data (Main:576), a model hypothesis (`papers/Computation.md:106`), a target-prepared law, or T-adm/T-avail without T-exec;
- **ABSENT** — no source, conditional or modelled, on `main`;
- **UNDECIDED** — the status cannot be fixed within §10's bound; the step is named.

| ID | Component | What must be sourced | Candidate sources to classify (EVIDENCE) |
|---|---|---|---|
| C1 | Input preparation | A uniform family of input states for size `n`, prepared by a native producer from a selectable request, with its resource law | E3.2: Main:576 (supplied), CONTROLLER-PREP-1, NATIVE-PREP-SRC-1, NATIVE-APPARATUS-SRC-1, DELIVER-1, NATPREP-1, PHYSICAL-CONTROLLER |
| C2 | Native operation set and composition | A finite operation set uniform in `n`, each operation at T-exec, closed under sequential and parallel composition on the anchor | E3.3: `substratumGen_not_control`, rows 8–12, rows 3–4 (conditional), (i)–(v), COMP-1 interface, COMPOSITION-ACCESS, UNIV-1/UNIV-2/MEAS-Q |
| C3 | Adaptivity | Classical feed-forward: a later operation selected by an earlier record, by a native setting writer | E3.4: Main:578 (supplied), Main:364 comb, O-ACC settings row |
| C4 | Readout and records | A complete record of the output, produced, written, held and read, renewable across runs | E3.5 and RECFORM (§3) |
| C5 | Error model | A stated error measure on the complete record (total variation), its accumulation under composition, its scaling in `n`, ε and horizon, and its native source | E3.6: Main:578, #945, #1216 units 1–2 |
| C6 | Total-resource ledger | §2.1 | E3.7 |

### 2.1 Total-resource ledger (C6)

One row per resource, each as a function of problem size `n`, precision ε and horizon `K`, with its source and status. Rows: carrier size (sites, alphabet, hidden capacity); state preparation (C1's cost, including `D_2` in bits where PREP-MIN applies); updates (ticks of φ); control (setting writers, clock); records (production, write, hold, read, renewal — from RECFORM); observer access (cost of obtaining each record; no privileged hidden-state readout); stochastic sampling and seeds; measurement and feed-forward; bit precision; preprocessing (including any classical computation of supplied quantum data, which is charged); repetitions and postselection at their success probability; physical time. **Strong** (probability evaluation) and **weak** (sampling) access are distinct rows; **exact** and **approximate** coverage of complete histories are distinct columns. C6 takes the worst status among its rows; a row whose source is a supplied datum is MODELLED. Finite-horizon representation or exponential description size is recorded as a cost, never as a complexity theorem.

## 3. Coordination with record formation (RECFORM)

RECFORM (EVIDENCE E5.2) owns, and this unit does **not** re-investigate:

| RECFORM decides | Taken here as named pending condition | Used in |
|---|---|---|
| P: resource production, with origin label (ABSENT / MAINTAINED / PRODUCED / INHERITED) | **RF-P** | C1 (where the input resource is a recording-type resource), C4, C6 records row |
| W: write | **RF-W** | C4 |
| H: retention, `τ_g` and persistence class | **RF-H** | C4, C6 (hold cost, persistence vs `n`) |
| R: read, mathematical possibility only | **RF-R** | C4 |
| N: renewal (RENEW-2, RENEW-∞) | **RF-N** | C4 (repeated runs), C6 (renewal cost, displaced content) |
| R5: noise on records | **RF-R5** | C5 |

Rules:
- C4's status is read from RECFORM's accepted outcome only: SOURCED-RECORD (lines 2–3) → C4 at most CONDITIONAL on the operational read (below); relocation class (lines 4–5) → CONDITIONAL on RECFORM's named initial law; PARTIAL-RECORD, PARAMETER-SPECIFIC-WRITE or NO-RECORD → ABSENT for the missing components; RECFORM not yet accepted → C4 is **CONDITIONAL-PENDING (RF)**, routed as CONDITIONAL with the pending condition printed.
- Operational realization of the read (an executing observer and setting) is not decided by RECFORM (its §0, §11) and is not investigated here; it is carried as the named condition **O-ACC-EXEC** (#914 O-ACC, UNSOURCED / NOT PASSED). C4 cannot be PROVED while O-ACC-EXEC is open.
- **Ordering.** One-way: RECFORM → COMP-IFACE-1. COMP-IFACE-1's argument does not wait for RECFORM: if the walk (§6) stops before C4, RECFORM is never consulted. No COMP-IFACE output is an input to RECFORM. RECFORM's plan revision (`1c1b3e4f`) is provenance; only its accepted outcome is cited.
- This unit does not repeat #1487 (corpus complexity statements), #1490 (operation sourcing), #1461 (native universality) or #1216 (approximation); their reviewed results on `main` are cited at their strength, their off-`main` records only as provenance.

## 4. Neutrality (preregistered)

- The outcome set (§6) speaks only of whether a protocol is sourced. No outcome asserts or presupposes that OI preserves, explains or eliminates quantum computational advantage; no outcome text contains a complexity-class claim about OI.
- The class of a sourced protocol (classical reversible, quantum, other) is **reported, not required**: a sourced classical-reversible protocol is PROTOCOL-SOURCED.
- **Determinism alone does not imply efficient classical simulation.** Control K3 shows this from cited results. No step of the argument may infer an efficient simulation from determinism, reversibility, finiteness or a finite-horizon representation, nor a lower bound from a failed simulation attempt.
- Universal efficient bounded-error simulation of uniform polynomial-size quantum circuits would imply BQP ⊆ BPP (#1220 body); nothing in this unit can establish or exclude it.

## 5. Controls (each failure voids every verdict; known answers come from definitions or cited literature, never from the statements they check)

The decision rule (§6) is applied to each control with the control's own model in place of the anchor of §1 (K1, K2, K5) or with the inserted item on the anchor (K4).

| ID | Object | Known answer |
|---|---|---|
| K1 | Standard uniform quantum circuits: `|0…0⟩` preparation, gate set {H, T, CNOT}, composition, classical feed-forward, computational-basis measurement, bounded error with repetition (Bernstein–Vazirani 1997; Barenco et al. 1995; Dawson–Nielsen 2006), anchor = that model's own postulates | Every component PROVED within the model; ledger poly(`n`) qubits, gates, measurements, time; outcome **PROTOCOL-SOURCED (relative to the circuit model)**. Shows the rule can reach line 1 |
| K2 | A computation-universal reversible cellular automaton (Toffoli 1977; Margolus 1984 billiard-ball CA), anchor = the CA: input = initial configuration, operations = its global update, record = cell readout | Every component PROVED within the model, class **classical reversible**; `T` steps on `n` cells cost `O(nT)` classical time, so it carries no quantum advantage; outcome **PROTOCOL-SOURCED (classical reversible)** |
| K3 | Determinism control: the same reversible CA, query "the state of cell `i` after `2^{p(n)}` steps" | Deterministic, reversible, `2^{Θ(n)}` states, yet predicting the query in poly(`n`) time for every instance would decide PSPACE in polynomial time (reversible space = deterministic space, Lange–McKenzie–Tapp 2000, with Toffoli's embedding), so no such predictor exists unless P = PSPACE. The composition of the two cited results is written out in at most half a page at execution, [L]-composition. Known answer: **determinism does not license an efficient-simulation inference**; any verdict text making that inference fails K3 |
| K4a | Inserted operation, T-adm only: conjugation by `rot` on a two-state factor of the anchor | Admissible (a unitary channel) but not available in the theory generated by the stated interventions (`substratumGen_not_control` [K]). Must be classed **MODELLED** (not sourced) |
| K4b | Inserted data: the ρ₀ and Kraus matrices of Main:576 supplied to the anchor | Must be classed **MODELLED** (imported benchmark) for C1–C3 |
| K4c | T-avail without T-exec: φ applied at a chosen tick | Available (`obs_dynamics_avail` [K]); with no sourced clock or setting, must be classed **MODELLED** for C2/C3, never PROVED |
| K5 | Neutrality: Gottesman–Knill stabilizer circuits (Gottesman 1998; Aaronson–Gottesman 2004), anchor = that model | PROTOCOL-SOURCED (relative to its model), as for K1 and K2: the rule's output is the same for a protocol believed to carry advantage (K1), a quantum-described efficiently simulable one (K5) and a classical one (K2). Shows the rule decides sourcing, not advantage |
| K6 | Target-prepared law: an anchor law conditioned on the input register holding the chosen input | Must be classed **MODELLED** (relocation to a prepared initial condition), mirroring RECFORM C2 |

## 6. First-match decision rule

Walk the components in the fixed order C1, C2, C3, C4, C5, C6. At each component, in order:
- UNDECIDED → stop; outcome line 4.
- ABSENT or MODELLED → stop; outcome line 3.
- PROVED or CONDITIONAL → record, continue.

Outcomes, first matching line:

0. **VOID** if any of K1–K6 fails its known answer (required by §A.29: no verdict over a failed control).
1. **PROTOCOL-SOURCED** if the walk completes with every component PROVED. Text: "one complete native protocol on the anchor, class [class], ledger [rows]; operational realization established".
2. **PARTIAL** if the walk completes, no component is ABSENT or MODELLED, and some component is CONDITIONAL. Text names the **first** CONDITIONAL component in walk order with its hypothesis, then every other CONDITIONAL component with its hypothesis (including RF-* and O-ACC-EXEC pending conditions).
3. **FIRST-MISSING-ASSUMPTION** if the walk stopped at an ABSENT or MODELLED component. Text: the component, the T-tier it reaches, the assumption that a model or import supplies in its place, the strongest existing result with its hypotheses, and one prioritized proof obligation. **Stop**: later components are listed with their candidate sources only, not classified; no physical rule is proposed.
4. **INCONCLUSIVE** if the walk stopped at an UNDECIDED component. Text names the step, and lists every component decided before it.

## 7. Disclosure of the expected outcome

- **Expected: FIRST-MISSING-ASSUMPTION at C1.** The reviewed native-apparatus assessment (ACCEPT at `d8b74527`) and CONTROLLER-PREP-1, NATIVE-PREP-SRC-1 and PHYSICAL-CONTROLLER report no executing native producer of a ready input resource with a selectable request; DELIVER-1 and NATPREP-1 deliver supplied resources only; Main:576 supplies the quantum data. The missing assumption is expected to be **a native producer of selectable input preparation (request writer and its resource law)**, at T-exec. This is the writer's expectation, not an argument (§A.22).
- **PROTOCOL-SOURCED is unreachable on present evidence.** C4 cannot be PROVED while O-ACC-EXEC is open, and RECFORM discloses that its SOURCED lines are unreachable by construction. The rule keeps line 1 so that it is complete (K1, K2, K5 reach it).
- **Why the unit is still worth running.** It fixes, against one anchor and one rule, the tier each component reaches, separates the three operation tiers that earlier records mixed, gives the first total-resource ledger with sourced and modelled rows separated, and produces one prioritized proof obligation. An unexpected CONDITIONAL at C1 would move the stop to a later component and is equally informative.
- A FIRST-MISSING-ASSUMPTION outcome is a source-assessment stop. It does not show that OI cannot host computation, and it says nothing about simulation cost (§4).

## 8. Stop condition

One report, at the first of: the rule applied (any line); a failed control (VOID); a step needing a premise outside §§1–3 (recorded, not adopted; INCONCLUSIVE); the size bound of §10 exceeded for a component (UNDECIDED, INCONCLUSIVE); the review budget exhausted — one further plan revision after the plan review, one argument, at most two review rounds of the report. A positive on an alternative carrier starts no second assessment.

## 9. Stages

1. **Stage 0.** This plan and `EVIDENCE.md`; independent non-author plan review at its exact head.
2. **Stage 1, argument.** Needs separate owner authorization and a designated writer. Order: re-pin; re-check E7's uncertain citations; controls K1–K6; then the walk. Paper-only.
3. **Later work** (each separately authorized): any computation or Lean; any simulation-cost question; any widening of the anchor; any search for a new mechanism.

## 10. Size

The argument is at most about 10 pages. A component whose classification needs more than about 1.5 pages of new argument is UNDECIDED with the step named. K3's composition is at most half a page.

## 11. What the unit does not establish

- No complexity result: no efficient simulation, no lower bound, no BQP/BPP statement, no hardware claim.
- No position on whether OI preserves, explains or eliminates quantum computational advantage.
- No new mechanism, physical rule or premise; nothing about carriers other than the anchor except as diagnostics.
- No record-formation result (owned by RECFORM), no operation sourcing (owned by #1490), no native universality (owned by #1461), no approximation theorem (owned by #1216).
- No operational realization unless C1–C6 are PROVED.
- Nothing established on `main`: author work awaiting independent review (§A.46).

## 12. No new physical premise

None is adopted. Hypotheses named in CONDITIONAL verdicts are hypotheses under test (§A.29). Main's posit ledger (Main:738) is unchanged. The anchor's selection in §1 is a scope choice for assessment, not a claim about nature.

## 13. Invariant to checkpoint (§A.41)

| Invariant asserted | Checkpoint that measures it |
|---|---|
| Anchor fixed before any argument | Plan commit precedes every argument commit; reviewer diffs §1 between accepted plan and report |
| Three operation tiers kept distinct | Report's component table has separate columns T-adm, T-avail, T-exec; K4a–K4c reproduce |
| No operation counted as sourced because encoded or admissible | K4a, K4b, K4c, K6; reviewer checks each PROVED cell cites a T-exec source |
| Statuses from the closed list of §2 | Every cell holds one of PROVED, CONDITIONAL, MODELLED, ABSENT, UNDECIDED |
| Walk order fixed and first-match | Report lists components in C1–C6 order and states where the walk stopped; reviewer re-applies §6 |
| Controls evaluated before verdicts | Report order: controls section precedes the walk; any failure stops at line 0 |
| Control answers independent of checked statements | Each known answer cites a definition, [K] statement or §E7 reference, never a §2 verdict |
| Neutrality | Text search of the report for "advantage", "BQP", "BPP", "simulat" outside §4, K-rows and §11; each hit checked against §4 |
| No efficient-simulation inference from determinism | K3; reviewer checks no verdict uses determinism, reversibility or finiteness as a premise for efficiency |
| Record components taken from RECFORM, not re-derived | Report's C4 row cites RECFORM's accepted outcome or prints CONDITIONAL-PENDING (RF); no P/W/H/R/N argument in the report |
| O-ACC-EXEC carried | C4 is never PROVED while O-ACC is UNSOURCED; reviewer checks |
| Ledger rows complete | C6 table has every row of §2.1, strong/weak and exact/approximate separated |
| Size bounds | Page count; every over-limit component marked UNDECIDED |
| No computation, Lean or manuscript change | Writer's statement and branch diff: paper files only, under the record directory |
| No off-`main` support | §14 table reproduced and extended in the report |
| No premise adopted | §12; reviewer checks no hypothesis is called adopted |

## 14. Off-`main` trace (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| Earlier OI-COMP-1 assessment (owner-reported ACCEPT; #1220 c.6748153622, c.6748266395) | Context for "OPEN" | Provenance; not locatable; not used (EVIDENCE F1) |
| `claude/comp1-dev`, `-dev3`, `-predicted` | None | Provenance; different unit (COMP-1), landed content on `main` |
| DELTA-O5 plan `6d753481` (R-int reading) | Context for T-avail | Provenance; not used as a source |
| RECFORM plan `70dde941` / rev `1c1b3e4f` | §3 division of questions | Provenance for the plan's coordination; at execution, C4 cites RECFORM's **accepted outcome on `main`**, else prints the pending condition — no support off `main` |
| BQP-AUDIT records on `research/bqp-*` (#1527 etc.) | Context | Provenance |
| QOPS records on `research/qops-*` | Context | Provenance |
| NATIVE-UNIV feasibility `2572854b` | Context | Provenance |
| SUBSTATE-1 randomized-setting result (#914, research branch) | Context for C3 | Provenance; C3 cites only O-ACC on `main` |
| Owner authorization text (relayed) | Standing | To be quoted from a GitHub record with author and time when the plan lands (EVIDENCE F2) |
| GitHub Issues and comments cited | Planning context | Provenance; no scientific status (§A.45 rule 1) |

No claim of this plan or of the planned argument rests on off-`main` content.

## 15. Bounded, paper-only scope and concurrency

- Paper-only: definitions, reading, classification and the short [L]-composition of K3. No computation, no Lean, no GitHub write by the writer.
- One writer on `research/comp-iface-1220-20261130` and its record directory; no other active item writes those paths. The unit writes nothing on RECFORM's, DELTA-O5's, #1216's or #1487's branches.
- §A.40: before starting an agent or checkout, measure free space; below 500 MB no new agent, below 250 MB suspend and preserve. Use the existing shallow store read-only; no shared-store mutation.
- Merging needs a separate owner decision.
