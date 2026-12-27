# LAT-EXP (#873, #1245): stage S4 checkpoint, part 2 of 2 (criteria, D-rows, consumer inventory)

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1).
- **Earlier checkpoints.**
  - S2 at `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516`: CK-A, CK-B and CK-C met.
  - S3 at `f018885848bf01e9a3b18bdaec72c90937bb21a2`: CK-D met.
  - S4 part 1 at `200af6bf21ff5371536e5cdec5116a35d268e4f3`: CHECKPOINT-S4.md, facts F1–F8 and variants V-1 and V-2.
- **Base.** D is `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. The drift of `main` to `1430568f` (S4 part 1, header) is carried to CK-F and to the S6 reviewer.
- **Scope.** Steps 5–6 of PLAN §10:
  - the PLAN §4 criteria per alternative, with per-criterion labels and the frozen aggregation;
  - the PLAN §6 D-rows with their Q-L2 labels;
  - the consumer inventory.

  No headline is computed (S5).
- **Method.** Paper derivation and hand algebra [EA-here]; no computation. No coefficient table is used: §4 gives the reason, and no bound value enters a label.
- **Named conditions.**
  - Decision N; E3 is not used.
  - C-DRIFT and SL are named conditions, not adopted. An exclusion resting on them would take label 4 or 5.
  - Every gravitational-response leg is SCOPE-BLOCKED (OQ-1 (a)): reported, not applied.
  - Variants are recorded only (OQ-3).

## 1. Bearing of #1680's change to ledger item (viii)

#1680 adds to (viii) that no criterion depending only on the identification's shape, the coordinate form of the dynamics and the pushforward of an invariant law singles out the site identification. **It changes nothing here.** P-POS, P-NUM and LE-N's volume identification each take a chosen site identification as given and ask only:
- whether it stays fixed in time;
- how its site count relates to physical volume.

The change concerns which identification is chosen, not either of these questions.

## 2. Readings applied in this part (disclosed for the S6 reviewer)

- **R-a. P-LLI and the common baseline.** The present-epoch, rest-frame, dimension-six term (SM:130, SM:134; Sub:482–:484) is common to all three alternatives: today's ε_lat in local units is the same in each. P-LLI is applied as frozen: it asks "whether an alternative changes the order, the size or the frame" of that term.
  - An alternative SURVIVES P-LLI when, at every epoch and for the matter used in observation, its term is of no higher order and no larger than the common baseline up to bounded factors.
  - Whether the baseline itself meets the present bounds is a separate claim on `main`, common to all three. It is not re-assessed here: S2-R3's sign question is tracked separately by the coordinator.
  - This reading is why no coefficient table is needed for a label.
- **R-b. A null implication under P-TV.** An alternative that implies no epoch dependence of dimensionless non-gravitational couplings from the identification cannot be contradicted by a bound on that contribution. P-TV's non-gravitational leg then gives SURVIVES. Variations from other physics are not attributed to the identification.
- **R-c. Domain.** LE-F is evaluated on its own domain, r ≤ r_max < R, where it holds to O(r²/R²) (S4 part 1, §4.1). The patch edge and the region beyond the patch are carried by P-RED (turnaround) and D5.

## 3. A fact used below: linearity and C-DRIFT [EA-here]

- **Fact.** Under A5 (ledger (vii)) the update is linear, so the difference of two solutions is a solution. The dynamics of a perturbation about any background state is the rule itself. The dispersion of free excitations is therefore independent of the background state, at every epoch.
- **Consequence for C-DRIFT.** C-DRIFT cannot live in the bare dispersion. It can live only in the emergent interacting sector, where the effective couplings are state-dependent (SM:681: the gauge field is "the state-dependent coupling matrix … determined by the matter field") and bound systems exist.
- **Status of C-DRIFT.** Whether a homogeneous common-mode drift of that sector exists under the fixed rule is not decided at D. It is neither shown impossible nor derived.

## 4. Criteria per alternative (PLAN §4)

Labels follow the frozen per-criterion ladder. P-OPS is a filter: it is applied as C-UNIT and C-UNIT-T (S3), it separated nothing that S4 part 1 F1 does not already state, and it receives no label. P-PB is a ranking, recorded in §5.

### 4.1 LE-C (comoving)

| Criterion | Label | Ground |
|---|---|---|
| P-POS | 6 UNDECIDED{C-DRIFT} | LE-C needs no change to the rule, the coupling range or the site set provided C-DRIFT is realized by the state (§3). If it cannot be, LE-C needs an epoch-dependent rule, which conflicts with (xvi) |
| P-NUM | 7 SURVIVES | N is conserved on the comoving lattice; the site density falls with the volume per site |
| P-RED | 6 UNDECIDED{C-DRIFT} | By L6-a, LE-C reproduces a growing R if and only if ℓ_b shrinks in sites, which is C-DRIFT, or through variant V-1 (recorded only). If C-DRIFT fails, the exclusion would rest on A2, (vii), (xiii) and (xvi), and would be label 4, not 3 |
| P-LLI | 7 SURVIVES (R-a) | Order: dimension six, unchanged. Frame: the cosmic rest frame, as stated at SM:134 (F14). Size relative to local energies: ∝ a², equal to the baseline today and smaller at every past epoch (S4 part 1, §1.2) |
| P-PF | 7 SURVIVES (non-gravitational leg); PPN leg 2 SCOPE-BLOCKED, reported | The lattice frame is the matter (cosmic rest) frame. There is no preferred position |
| P-HF | 6 UNDECIDED{Q-L3} | H-frame (comoving foliation) holds. H-Hawking (i) is consistent, since comoving de Sitter observers are geodesic. Under C-DRIFT the counting density in local units changes with epoch, so whether the de Sitter calibration holds instant by instant is Q-L3, UNDECIDED (S4 part 1, §2) |
| P-CON | 7 SURVIVES | m·ε_lat ∝ a: scale separation is better at every past epoch and equal today. The future epoch at which m·ε_lat ∼ 1 is not used |
| P-TV | 6 UNDECIDED{C-DRIFT} (non-gravitational leg); G-leg 2 SCOPE-BLOCKED, reported | C-DRIFT is defined to keep α and μ fixed. Whether such a drift exists is the open condition. The non-gravitational quantity that does change, m·ε_lat, belongs to D7 |
| C-EP | Free-fall leg 2 SCOPE-BLOCKED, reported | C-EP passed at S3 |

**Aggregation.** LE-C is not SURVIVES under every applied criterion. Its labels are 6 and 7, so in the order 1, 3, 4, 5, 6, 2, 8 its overall label is **6 UNDECIDED{C-DRIFT; Q-L3}**.

### 4.2 LE-F (fixed spacing)

| Criterion | Label | Ground |
|---|---|---|
| P-POS | 7 SURVIVES | No change to the rule, the coupling range or the site set. SL and the horizon domain are named conditions, not ledger posits |
| P-NUM | 7 SURVIVES (R-c) | N is conserved with θ = 0 on the patch |
| P-RED | 6 UNDECIDED{turnaround of the observed past light cone} | Within the patch, the redshift is the Doppler shift through the lattice (mechanism α). By L5-a, light-cone points emitted before turnaround lie outside the patch, where LE-F as stated gives no account (variant V-2, recorded only). Whether the observed light cone extends past turnaround is an inferred fact, and no source for it was read at CK-C. If established, the exclusion would be label 4 with the pipeline named, not 3 |
| P-LLI | 7 SURVIVES (R-a, R-c) | Order: dimension six, unchanged. Size: for matter moving at β = Hr/c relative to the lattice, the rest-frame term is enhanced by a factor of order γ², bounded on r ≤ r_max < R. It stays Planck-suppressed unless γE ∼ M_Pl, which happens only as r → R, outside the domain. Frame: the lattice frame differs from the matter frame off the centre |
| P-PF | 7 SURVIVES (non-gravitational leg); PPN leg 2 SCOPE-BLOCKED, reported | The preferred frame and the centre are observable only through the dimension-six operators (D2, D3). No observational contradiction is shown. The centre is recorded as a structural feature of LE-F, not as an exclusion |
| P-HF | **5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}** | H-frame requires the comoving foliation (GR:470), and H-Hawking (i) requires the preferred microscopic frame to become the local freely falling horizon frame (GR:653). LE-F's lattice foliation is the static one. The two foliations differ at O(r²/R²) near the centre but at order one at the horizon, where the calibration's conditions are used (GR:56, GR:88, GR:318). There, LE-F's static frame is infinitely accelerated (S3 K-U: \|a\| → ∞ as r → R). This contradicts no observation in scope. It means the named conditions of the existing calibration fail under LE-F, so this is a finding, not an exclusion |
| P-CON | 7 SURVIVES (R-c) | m·ε_lat is constant |
| P-TV | 7 SURVIVES (R-b) (non-gravitational leg); G-leg 2 SCOPE-BLOCKED, reported | No epoch dependence of α, μ or m·ε_lat follows from the identification |
| C-EP | Free-fall leg 2 SCOPE-BLOCKED, reported | — |

**Aggregation.** LE-F is not SURVIVES under every applied criterion. Its labels are 5, 6 and 7, so in the order 1, 3, 4, 5, 6, 2, 8 its overall label is **5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}**. The UNDECIDED{turnaround} of P-RED is recorded with it.

### 4.3 LE-N (no direct identification)

| Criterion | Label | Ground |
|---|---|---|
| P-POS | 7 SURVIVES | No change to the rule, the coupling range or the site set |
| P-NUM | 7 SURVIVES | N is conserved. LE-N makes no claim about volume per site |
| P-RED, P-LLI, P-PF (non-gravitational leg), P-HF, P-CON, P-TV (non-gravitational leg) | 6 UNDECIDED{metric functional} | Each needs the relation between site count and physical distance, which LE-N leaves to the emergent geometry on G(x) (SM:144, curvature step open). Investigating that geometry is a gravitational-response question (OQ-1 (a)) |
| PPN, the G-leg of P-TV, the free-fall leg | 2 SCOPE-BLOCKED, reported | — |

**Aggregation.** LE-N's overall label is **6 UNDECIDED{metric functional}**.

### 4.4 §A.31 check on this part

- No alternative SURVIVES every applied criterion, so no selection label arises here.
- The branch favourable to the framework, λ′g, belongs to LE-F under SL. LE-F's overall label is 5, which is not a favourable outcome.
- The one decided conflict, LE-F against H-frame and H-Hawking (i), was pressure-tested:
  - *Is it an artifact of comparing foliations near the centre?* No. The difference is of order one at the horizon, where those conditions are used.
  - *Is it removed by restricting LE-F to its domain?* No. Restriction removes the horizon from LE-F, and with it LE-F's ability to supply the horizon frame that the conditions require.
  - *Would variant V-2 (patchwork) escape it?* Not tested (OQ-3); recorded.

## 5. P-PB counts (recorded for S5; not applied)

Counted as frozen: each named condition in the PLAN §2 table counts 1, and unchanged ledger items count 0.

| Alternative | Named conditions in the §2 table | Count | Note |
|---|---|---|---|
| LE-C | k | 1 | S4 part 1 F3 fixes k = 1 given C-DRIFT, a further named condition introduced at S4. The plan counts only the §2 table, so the count is 1 |
| LE-F | The horizon domain (θ = 0 patch); condition U | 2 | U reduces to SL (S4 part 1, §3.1) |
| LE-N | The physical-volume rule (unspecified) | 1 | — |

## 6. D-rows and Q-L2 labels (PLAN §6)

| # | LE-C | LE-F | LE-N | Q-L2 label | Ground |
|---|---|---|---|---|---|
| D1 | w = 1/3 (k = 1), given C-DRIFT | Constant density in local units; λ′g given SL, on exact de Sitter and in FRW where q ≠ 0 | No form | NOT-DETERMINED{amplitude λ, free by C-ZERO} | The forms differ, but the amplitude is free, so no form is observable (PLAN §4). Never compared with data |
| D2 | The lattice frame is the cosmic rest frame | Lattice frame static about the centre; matter at r moves at ≈ Hr relative to it | Not fixed | NOT-DETERMINED{dimension-six coefficient bounds at table level (KR11), and observability at accessible energies} | The frames differ. They become observable only through the dimension-six operators, which SM:134 describes as unobservable at accessible energies for F14. Matter-frame dipoles do not test it |
| D3 | No centre | A centre | Not fixed | NOT-DETERMINED{observable channel} | No channel beyond D2's operators was named |
| D4 | Non-gravitational: α and μ fixed by C-DRIFT's definition. G-leg: Gm²/(ħc) ∝ a² if the calibration holds at each epoch | No epoch dependence | Not fixed | Non-gravitational leg: NOT-DISTINCT. G-leg: SCOPE-BLOCKED (reported) | The non-gravitational quantity that does change under LE-C, m·ε_lat, is D7 |
| D5 | No lattice horizon structure | Patch boundary at r ≈ c/H; emission points before turnaround lie outside the patch (L5-a) | Not fixed | DISTINCT-INFERRED | Observable only through the inferred turnaround (the maximum of the angular-diameter distance). It is not compared here: no source for the turnaround was read at CK-C. Any comparison is at most label 4 |
| D6 | Mechanism β (standards shrink in sites) | Mechanism α (Doppler through the lattice) | Mechanism γ | NOT-DISTINCT (at the level of the raw redshift) | Both mechanisms give 1 + z = R(t_r)/R(t_e) and the (1 + z) time dilation of signals, because in-transit intervals in lattice units are compared with local clocks [EA-here]. The difference is carried by D2 and D7 |
| D7 | Dimension-six coefficient relative to local energies ∝ a²: smaller in the past | Constant (rest frame); enhanced by order γ² for moving matter | Not fixed | NOT-DETERMINED{observability at accessible energies; table-level bounds (KR11)} | The difference is real (S4 part 1 F1). Its amplitude at accessible energies is of order (E/M_Pl)², and observability against time-of-flight bounds was not established at the levels read |
| D8 | Horizon area in units of ε² ∝ 1/(aH)² | ∝ 1/H² | Not fixed | NOT-DETERMINED{no observable} | A geometric ratio only. Any entropy, capacity or count reading is SCOPE-BLOCKED (decision N) |

**Summary of Q-L2.**
- No row is DISTINCT-RAW.
- D5 is DISTINCT-INFERRED.
- D4 (non-gravitational leg) and D6 are NOT-DISTINCT.
- D1, D2, D3, D7 and D8 are NOT-DETERMINED, each with a named step.

## 7. Consumer inventory (PLAN §6; no edit)

Each statement is checked for whether it holds under LE-C, now that Q-L6 is decided.

| Statement at D | Content | Under LE-F | Under LE-C |
|---|---|---|---|
| H-BD derive REPORT:71–:72 | Δt = ε_lat/c and N_acc ≈ 7.6e27 at σ = 1; R = R_H/ε_lat ≈ 3.5e60 | Holds at every epoch with the calibration | Holds as a present-epoch statement, which is how it is used. At other epochs R_H/ε_lat scales as 1/(aH), not 1/H |
| Sub:225; SM:1448 | Lattice–continuum discrepancy (Eε_lat/ħc)² = 6σ(E/M_Pl)² ∼ 10⁻³² at LHC energies | Holds | Holds today. Smaller by a² at earlier epochs |
| Sub:482–:484 | Leading LIV coefficient 2σ/15 in (E/M_Pl)²; subluminal; no linear term | Holds | Holds today. The structural features (subluminal; no linear term; 1/45 in lattice units) are epoch-independent. The Planck-unit coefficient at other epochs carries ∝ a² and Q-L3 |
| SM:222, SM:693, SM:1128, SM:1560 | ε_lat = √(6σ) l_p; the matching scale f = 1/ε_lat; v/f ∼ 10⁻¹⁷ | Holds | Holds today. Under C-DRIFT, v/f ∝ a is epoch-dependent; SM:1560 states the value without an epoch |

**Result.**
- No consumer statement is contradicted. Each is a present-epoch statement, and each holds at the present epoch under both LE-C and LE-F.
- Under LE-C, each carries an epoch dependence that the corpus does not state. The most visible is that v/f ∼ 10⁻¹⁷ (SM:1560) would become epoch-dependent.
- No consumer silently presupposes LE-F at the present epoch.
- These are recorded as findings for the owner. Nothing is changed.

## Status

- **Steps 5–6 of S4 are complete.**
- **Overall labels, for S5:**
  - LE-C: 6 UNDECIDED{C-DRIFT; Q-L3};
  - LE-F: 5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}, with P-RED UNDECIDED{turnaround};
  - LE-N: 6 UNDECIDED{metric functional}.
- **No headline is computed.**
- **D-IMP.** Silent on every chain of this part: no value of H₀, Ω_Λ, ρ_crit or Ω_m, no w = −1 goal, no Friedmann equation, no first law upstream. H and q are symbolic. The kinematic-H reading is restated for the S6 reviewer.
- **E3 guard.** No node uses E3 or reads any count as entropy or capacity.
- **Off-`main` references added at this stage:** the S4 part 1 commit `200af6bf` (the unit's own record). EVIDENCE §4 is rerun at CK-F.
- **Next stage.** S5 (verdict), on the coordinator's instruction.
