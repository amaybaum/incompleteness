# AOP-INTERFACE-2 under #914: evidence for the plan (rev2.1)

`D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Kernel identifiers were confirmed present by name under `verification/lean-mathlib/OIBridge/` at `D`; no Lean build was run. Nothing here is a result. rev2.1 changes only the plan (three re-review nits) and §6's list below; this file's content is otherwise as at rev2 (`6d733e56`). rev2 revises rev1 at `e48deb16` (PR #1682), which revised rev0 at `0e2cdf38`.

## 1. Inputs off `main` (provenance only; no definition or verdict rests on them)

**AOP-KIN r1** (#914). Report at `442fca84dbba22b142744d4e9301a6b4c3053b93` on `research/aop-kin-914-20261130`, guiding draft PR #1678. The owner accepted it: [#914 c.7284442008](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7284442008), posted 2026-11-30T16:18:04Z, quotes the owner (`amaybaum`, coordinating session): "AOP-KIN: Accept the result at `442fca84` with the QM-SELECTED-MODULO verdict and all documented qualifications. Do not adopt FP-4." FP-4 is not adopted. The report is off `main`, so here it is provenance only.

It motivates this unit through four findings:
- FP-4 scored NOT-INDEPENDENT and ABSENT-AT-BOUND;
- the Masanes–Müller set selects only modulo FP-4;
- DIM-1 uses FP-4 through `maxCone`;
- leads L4 (spatial no-signalling, recorded here as a lead for #914) and L5 (FP-4 at a stated interface, which is this unit's question).

Every term the plan uses is restated from primary sources in PLAN §0.

**COMP-2 r1** (#1220). Report at `1306366a9d0e3052f80250fa3951a03f174b290d` on `research/comp2-1220-20261130`. Marker AW-COMP2-1: the non-affine read found for R_q "rests on two assumptions: (a) unit read resolution … and (b) single-site encoding". It is used only to require that any mechanism depending on read resolution state that resolution (IM-FIN).

If either report lands on `main`, its row in PLAN §10 is reclassified, and any difference from the cited revision is stated. If either is revised or withdrawn, every citation of it is re-checked.

## 2. Baseline on `main` (what the productivity test compares against)

| Item | Statement | Record | Layer |
|---|---|---|---|
| B-DIM | `three_of_nativeGate` (CompositeDimension.lean:2748) consumes `NativeGate` (line 218), whose `posFwd`/`posInv` and `Entangling` use `maxCone` (line 186), the cone nonnegative on products of all affine effects of the body | round-dim-1 result | kernel, conditional |
| B-EFF | `maxConeOf_sharpFamily` (EffectSpace.lean:549) needs only `0 < d`. OG-1's four hypotheses make the sharp family available (`sharpFamily_subset_avail`, :374; `cone_of_orbit`, :560). With `EffectsOn`, the available family's cone equals `maxCone` (`maxConeOf_avail_eq`, :572). Full effects also need the unit and `MixingClosed` (`fullEffects_subset_avail`, :718). The sharp family with the unit satisfies the four, is not mixing-closed and is not full (`not_fullEffects_of_orbit`, :762) | round-eff-1-effect-space/result.md | kernel, conditional |
| B-BRIDGE | `nativeGate_of_cone_eq` and `entangling_of_cone_eq` (K1Bridge §B) need only the cone equality. `three_of_nativeGateOf` (K1Bridge.lean:138) replaces full effect availability with `EffectsOn` and OG-1's four. Control: the one-axis family fails (`cone_eq_fails_axis`, :157) | round-k1-bridge-1-effect-availability/result.md | kernel, conditional |
| B-DENSE | Under a dense boundary orbit, the available family determines `maxCone` (`maxConeOf_avail_eq_of_dense`, DenseOrbit.lean:243), and the selectors follow (`three_of_nativeGateOf_dense`, :307). A countable family suffices at $d=3$ (`countable_seedOrbit_cone`). These are in orbit form; specific effects still need exact transitivity | round-ktrans-dense-1/result.md | kernel, conditional |
| B-OG | `SeedOrbitAvailable` (OrbitGeneration.lean:74). Drive ⇏ Trans (`not_boundaryTransitive_flow`, :620). Finite orbits admit no drive (`isEmpty_drivability_of_finite_orbits`, OrbitNormalization.lean:124) | round-og-1-orbit-generation/result.md | kernel, conditional |
| B-CEIL | The stated access generates `permTheory`: no quarter phase (`permTheory_phase_ceiling`, FrozenSourcing.lean:106), no dense control (:187); `frozen_sourcing_verdict` (:318). The monomial class cannot supply `rot` (`substratumGen_not_control`, StructuralClosure.lean:330). A rule change alone cannot (`obsTheory_rule_independent`, SubstratumInterfaceAudit.lean:780). #914 rows 8, 9: status I | kernel; #914 matrix | kernel |
| B-MAIN | Within complex kinematics taken as given: available families are exactly the Kraus instruments iff (i)–(v) hold, with readout rule (e) (`readout_is_localLuders`, OperationalAssembly.lean:658); sufficiency is `exactAll_of_physical_general` (GeneralCarrier.lean:93); (iv) is full unitary control; "No rule imposes positivity or trace preservation" (Main:574) | Main:574; `five_way_minimality` | kernel, conditional on kinematics |
| B-INST | The classical rung of the intervention bridge (permutation instruments, comb statistics) is constructed. The instrument algebra is open. No fixed finite realization carries a continuum instrument space | Main:490–500 | paper |
| B-COMP | The coupling-graph causal cone (Main:370) does not give local tomography or one instrument category; operational no-signalling is an added requirement | Main:370, :420, :664 | paper |
| B-PUR | The canonical predictive quotient is an existence ingredient toward purification; uniqueness is open | Main:634–636 | paper with finite checks |
| B-REC | (C2) record persistence; fast bath erases readback | Main:76, :167 | paper |

## 3. Native-source stops on `main` (the uniform qualifier and named sourcing conditions; not re-attempted)

| Record | Scoped result |
|---|---|
| `native-preparation-source-1-20261110/STATUS.md` | quiescent-bank preparation: STOPPED / UNSOURCED |
| `native-interaction-source-2-20261110/STATUS.md` | native observer–apparatus interaction: STOPPED / UNSOURCED |
| `native-producer-2-20261117/` | native preparation/request source: no qualifying candidate |
| `controller-preparation-1-20261108/` | CP-PREP-1: native interaction gate NOT PASSED |
| `repeatable-measurement-feasibility-20261118/DECISION.md` | "SOURCE GAP. Physical measurement sourcing is NOT PASSED"; first missing operation: the ready/request producer |
| `o-acc-native-record-20261117/O-ACC.md` | conditional U1 result; native source UNSOURCED / NOT PASSED |
| `o-acc2-914-20261130/` | preserved paper result (model-reviewed; PRESERVATION.md, §A.46 item 8): for laws invariant under the rule and every translation, NO-SOURCED-RECORD, with A3 undecided |
| `observer-access-20261106/`, `record-control-20261107/` | candidates stop at the preparation/control/access map |

#866's planning block lists the native preparation/request source as "blocked: qualifying native source", with no successor authorized. #914 lists O-INS as blocked on O-RDY, O-SET, O-REC and O-ACC, and O-PHASE as blocked on O-OBSMU.

## 4. Readings used by the plan (inputs, not results)

- **FP-4 is a relation between preparations and effects.** On a simplex or a polytope it can hold with a trivial reversible group (C-BIT, C-GBIT, C-CLASS). This is why applicability requires the triviality guard and the selection's other members on the mapped state space, and why Q-RED asks about Σ_MM, whose member MM-4 supplies a group.
- **The decomposition (PLAN §2).** For convex $E_M$, FP-4 is equivalent to exact coverage of the extreme effects, and FP-4-cl to coverage in the closure. On the ball, the conic form is W-CONE, and dense sharp coverage suffices for it. All four are textbook or elementary facts, checked in S1.
- **IM-ORB and OG-1.** IM-ORB's form supplies `SeedOrbitAvailable`. Under the stated access, `G_avail` is capped by B-CEIL.
- **Read resolution.** An effect whose outcome needs read resolution finer than the stated readout carries that resolution as a named assumption.

## 5. Literature (bound; [R] record and statement to be confirmed against the text at S1; [M] from memory, confirmed before use; [O] standard)

| Source | Use |
|---|---|
| Masanes, Müller, arXiv:1004.1483, NJP 13, 063001 (2011) [R] | Requirements 1–5 (MM-1 to MM-5); §II framework and no-signalling; uses of Requirement 5 (Q-SURV, Q-RED) |
| Barrett, quant-ph/0508211 [R] | FP-1 (§II), FP-3 framework; gbit (C-GBIT) |
| Hardy, quant-ph/0101012 [R] | whether all effects are assumed |
| Chiribella, D'Ariano, Perinotti, arXiv:1011.6451 [R] and PRA 81, 062348 (2010) [M] | FP-5 (Axiom 1); Σ_CDP members; whether no-restriction is assumed |
| Janotta, Hinrichsen, arXiv:1402.6562 [R]; Plávala, arXiv:2103.07469 [R] | FP-4 statement; its status |
| Janotta, Lal, PRA 87, 052131 (2013) [M] | GPTs without no-restriction; restricted effect sets |
| Müller, Ududec, arXiv:1110.3516 [R] | effects defined as the whole dual cone (an FP-4 use) |
| Ozawa, J. Math. Phys. 25, 79 (1984) [M]; von Neumann measurement model [M] | [CMP] every instrument has a measurement model (C-QM) |
| Landauer (1961); Bennett, physics/0210005 [R] | records and irreversibility (IM-REC motivation) |
| Minkowski / Krein–Milman in finite dimension; cone duality [O] | PLAN §2 items (a)–(d) |

***

## 6. §A.42 item 8 trace of the plan's references

As in PLAN §10. The plan makes no claim. Off-`main` items (rev0 at `0e2cdf38`, rev1 at `e48deb16`, rev2 at `6d733e56`, AOP-KIN r1, COMP-2 r1, PRs #1678 and #1682) are provenance only. Every definition, baseline, control and preserved result the plan uses is on `main` at `D`, or is external literature to be confirmed as marked.
