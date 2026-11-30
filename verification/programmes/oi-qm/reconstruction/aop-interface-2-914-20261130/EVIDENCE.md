# AOP-INTERFACE-2 under #914: evidence for the plan (rev0)

`D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Kernel identifiers were confirmed present by name under `verification/lean-mathlib/OIBridge/` at `D`; no Lean build was run. Nothing here is a result.

## 1. Inputs off `main` (provenance; no verdict rests on them)

**AOP-KIN r1** (#914). Report at `442fca84dbba22b142744d4e9301a6b4c3053b93` on `research/aop-kin-914-20261130`, guiding draft PR #1678, executing plan `44070291`. Self-described as "awaiting independent non-author review". Findings used as motivation:
- FP-4 scored Q1 NOT-INDEPENDENT (I-5: "all mathematically well-defined measurements are allowed by the theory", Masanes–Müller) and Q3 ABSENT-AT-BOUND (Janotta–Hinrichsen: "in general there is no reason why the preparations … should fully determine the range of possible measurements"); Q4 OPEN.
- Outcome QM-SELECTED-MODULO: Σ_MM selects only modulo {FP-4}.
- DIM-1 uses FP-4 through `maxCone`, or, in K1-BRIDGE form, OG-1's four hypotheses instead.
- Assumption-watch marker: "for an embedded observer with incomplete access, no record on `main` excludes a restricted effect set."
- Leads: L4 (spatial no-signalling from FP-5 with a native composition rule) and L5 (whether OI's induced theories satisfy FP-4 at a stated interface).

**COMP-2 r1** (#1220). Report at `1306366a9d0e3052f80250fa3951a03f174b290d` on `research/comp2-1220-20261130`. Marker AW-COMP2-1: the non-affine read found for R_q "rests on two assumptions: (a) unit read resolution … and (b) single-site encoding". Used here only to require that any mechanism depending on read resolution state it (IM-FIN).

If either report lands on `main`, its row in PLAN §10 is reclassified, and any difference from the cited revision is stated. If either is revised or withdrawn, every citation of it is re-checked.

## 2. Baseline on `main` (what the productivity test compares against)

| Item | Statement | Record | Layer |
|---|---|---|---|
| B-DIM | `three_of_nativeGate` (CompositeDimension.lean:2748) consumes `NativeGate` (line 218), whose `posFwd`/`posInv` use `maxCone` (line 186), the cone nonnegative on products of all affine effects of the body | round-dim-1 result | kernel, conditional |
| B-EFF | Under OG-1's four hypotheses, the sharp family determines `maxCone (eball d)` (`maxConeOf_sharpFamily`, EffectSpace.lean:549). Full effects need the unit and `MixingClosed` as well (`fullEffects_subset_avail`, :718). The sharp family with the unit satisfies the four, is not mixing-closed and is not full (`not_fullEffects_of_orbit`, :762) | round-eff-1-effect-space/result.md | kernel, conditional |
| B-BRIDGE | DIM-1's selectors hold with full effect availability replaced by `EffectsOn` and the four hypotheses (`three_of_nativeGateOf`, K1Bridge.lean:138). Control: the one-axis family fails (`cone_eq_fails_axis`, :157) | round-k1-bridge-1-effect-availability/result.md | kernel, conditional |
| B-DENSE | A dense boundary orbit replaces K∞-Trans for the ball, the cone and the selectors (`maxConeOf_avail_eq_of_dense`, `three_of_nativeGateOf_dense`, DenseOrbit.lean:307). A countable family suffices at $d=3$ (`countable_seedOrbit_cone`). Specific effects still need exact transitivity | round-ktrans-dense-1/result.md | kernel, conditional |
| B-OG | `SeedOrbitAvailable` (OrbitGeneration.lean:74): available effects contain the seed transported by the group. Drive ⇏ Trans (`not_boundaryTransitive_flow`, :620). Finite orbits admit no drive (`isEmpty_drivability_of_finite_orbits`) | round-og-1-orbit-generation/result.md | kernel, conditional |
| B-CEIL | The stated access generates `permTheory`: no quarter phase (`permTheory_phase_ceiling`, FrozenSourcing.lean:106), no dense control (:187); `frozen_sourcing_verdict` (:318). Monomial class cannot supply `rot` (`substratumGen_not_control`, StructuralClosure.lean:330). Rule change alone cannot (`obsTheory_rule_independent`, SubstratumInterfaceAudit.lean:780). #914 rows 8, 9: status I | kernel; #914 matrix | kernel |
| B-MAIN | Within complex kinematics taken as given: available families are exactly the Kraus instruments iff (i)–(v) hold, with readout rule (e) (`readout_is_localLuders`). Sufficiency is `exactAll_of_physical_general`; (iv) is full unitary control; Main's six rules "impose" no positivity or effect closure | Main:574; GeneralCarrier.lean:93; OperationalAssembly.lean:658; `five_way_minimality` | kernel, conditional on kinematics |
| B-INST | The classical rung of the intervention bridge (permutation instruments, comb statistics) is constructed. The instrument algebra is open. No fixed finite realization carries a continuum instrument space | Main:490–500 | paper |
| B-COMP | Graph causal cones do not give local tomography or one instrument category; operational no-signalling is an added requirement | Main:220, :420, :664 | paper |
| B-PUR | The canonical predictive quotient is an existence ingredient toward purification; uniqueness is open | Main:634–636 | paper with finite checks |
| B-REC | (C2) record persistence; fast bath erases readback | Main:76, :167 | paper |

## 3. Native-source stops on `main` (carried as conditions, not re-attempted)

| Record | Scoped result |
|---|---|
| `native-preparation-source-1-20261110/STATUS.md` | quiescent-bank preparation: STOPPED / UNSOURCED |
| `native-interaction-source-2-20261110/STATUS.md` | native observer–apparatus interaction: STOPPED / UNSOURCED |
| `native-producer-2-20261117/` | native preparation/request source: no qualifying candidate |
| `controller-preparation-1-20261108/` | CP-PREP-1: native interaction gate NOT PASSED |
| `repeatable-measurement-feasibility-20261118/DECISION.md` | "SOURCE GAP. Physical measurement sourcing is NOT PASSED"; first missing operation: the ready/request producer |
| `o-acc-native-record-20261117/O-ACC.md` | conditional U1 result; native source UNSOURCED / NOT PASSED |
| `o-acc2-914-20261130/REPORT.md` | NO-SOURCED-RECORD under invariant laws, A3 undecided (author's report; independent result review required before use) |
| `observer-access-20261106/`, `record-control-20261107/` | candidates stop at the preparation/control/access map |

#866's planning block lists the native preparation/request source as "blocked: qualifying native source", with no successor authorized. #914 lists O-INS as blocked on O-RDY, O-SET, O-REC and O-ACC, and O-PHASE as blocked on O-OBSMU.

## 4. Readings used by the plan (inputs, not results)

- **FP-4 is a relation between preparations and effects.** On a simplex or a polytope it can hold with a trivial reversible group (C-BIT, C-GBIT). Its selecting force in Σ_MM comes jointly with Requirement 4. This is why the plan evaluates it on each mechanism's operational quotient, and asks Q-RED.
- **The decomposition to be checked (PLAN S2.0).** The effect set of a compact convex finite-dimensional state space is compact and convex, so by Krein–Milman it is the closed convex hull of its extreme points. If that holds, FP-4 reduces to W-EXT plus MIX. This is to be proved or refuted in S1, not assumed.
- **IM-ORB and OG-1.** `SeedOrbitAvailable` states IM-ORB's form at the level of hypotheses. Under the stated access, `G_avail` is capped by B-CEIL.
- **AW-COMP2-1 analogue.** An effect whose outcome needs read resolution finer than the stated readout carries that resolution as a named assumption.

## 5. Literature (bound; [R] confirmed in AOP-KIN r1's §1, re-confirmed at execution; [M] from memory, to be confirmed before use)

| Source | Use |
|---|---|
| Masanes, Müller, arXiv:1004.1483, NJP 13, 063001 (2011) [R] | Requirement 5 (W-BIT); locate its uses in the proof (Q-SURV, Q-RED) |
| Janotta, Hinrichsen, arXiv:1402.6562 [R]; Plávala, arXiv:2103.07469 [R] | no-restriction hypothesis; its status |
| Janotta, Lal, PRA 87, 052131 (2013) [M] | GPTs without no-restriction; restricted effect sets |
| Short, Barrett, NJP 12, 033034 (2010) [M] | trade-off between states and measurements; boxworld effects (C-BOX) |
| Gross, Müller, Colbeck, Dahlsten, arXiv:0910.1840 [R] | boxworld reversible group (C-BOX) |
| Barrett, quant-ph/0508211 [R] | boxworld; gbit (C-GBIT) |
| Chiribella, D'Ariano, Perinotti, arXiv:1011.6451 [R] and PRA 81, 062348 (2010) [M] | whether no-restriction is assumed (Σ_CDP row of Q-SURV) |
| Hardy, quant-ph/0101012 [R] | whether all effects are assumed |
| Müller, Ududec, arXiv:1110.3516 [R] | effects defined as the whole dual cone (FP-4 use) |
| Ozawa, J. Math. Phys. 25, 79 (1984) [M]; von Neumann measurement model [M] | [CMP] every instrument has a measurement model (C-QM) |
| Landauer (1961), Bennett physics/0210005 [R] | records and irreversibility (IM-REC motivation) |

***

## 6. §A.42 item 8 trace of the plan's references

As in PLAN §10. The plan makes no claim. Off-`main` items (AOP-KIN r1, COMP-2 r1, PR #1678) are provenance or assumption-watch inputs that no verdict uses. Every support cited is on `main` at `D`, or is external literature to be confirmed as marked.
