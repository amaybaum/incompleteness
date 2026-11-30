# LAT-EXP (#873, #1245): physical selection of the lattice–expansion relation (plan, rev0)

## 0. Standing

- **Unit.** LAT-EXP, lightweight planning. Accountable Issue #873 (G-REF), coordinated with #1245. Writer: the designated plan writer of the coordinator's LAT-EXP lane.
- **Authority.** Owner `amaybaum`, recorded at #873 c.7287260174 (2026-11-30T18:03:09Z), quoted:
  - "Authorize lightweight planning for ENERGY-INV and LAT-EXP, with independent plan review and separate execution approval."
  - "E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force."
  - "Maintain the eight-lane cap and minimum-sufficient verification policy."
- **Scope, from the owner's message** (as relayed by the coordinator and summarized in the same record as "Whether independently justified physical principles select a comoving lattice, a fixed-spacing lattice, or no direct identification, and what distinct predictions follow. No alternative is selected because it produces the observed cosmological constant."):
  - "Investigate the three existing alternatives: Comoving lattice (physical lattice spacing changes with cosmic expansion); Fixed-spacing lattice (sites move relative to the cosmic frame); No direct identification (site density does not directly represent physical stress-energy)."
  - "Determine whether independently justified physical principles select any of these alternatives and what distinct predictions follow."
  - "Do not select an alternative merely because it produces the observed cosmological constant."
  - "H-GROW and site creation remain outside scope. E3 remains closed."
  - "The general #1169 restriction remains in force."
- **Central objective for gravity work.** Owner `amaybaum`, #873 c.7285834372 (2026-11-30T17:10:25Z): "to explain why gravity couples to physical energy in the observed manner, rather than introduce assumptions that merely reproduce the desired gravitational equations."
- **Origin.** GRAV-PHYS, accepted at `17cef481ef5930a597e684f9b12191bddcf55ccb` (#873 c.7287260174; branch `research/grav-phys-873-20261130`, PR #1685, not on `main`). Its G-REF headline is OPEN-STEP, and LAT-EXP is one of the named steps, with no owner (VERDICT-S5 §1, §4). The same verdict names the time dependence of the ε calibration as a downstream condition.
- **What this plan does not do.**
  - It authorizes no execution. Execution needs separate owner approval and a lane.
  - It adopts, withdraws or changes no premise (§A.50 item 6). A selection, if one is reached, is a proposal to the owner.
  - It makes no manuscript, Lean or registry change.
  - It does not revisit the value of λ (GRAV-PHYS Q-R2(b), NO-SELECTION by C-ZERO).
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. Between GRAV-PHYS's base `dac20314` and D, `papers/Main.md`, `papers/GR.md` and `papers/SM.md` are unchanged; `papers/Substratum.md` changed four lines in place, none cited here.
- **Method.** Paper derivation and hand-checkable exact algebra; literature read first-hand before first use. No computation is planned.
- **Named conditions on every verdict.** Decision N (#1245 c.7276768866): "E3 remains a named, unjustified posit", "No count, entropy or admissibility reading is privileged". Owner, #914 c.7286622061: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

## 1. Goal link (§A.47)

- **Items served.** #873 (High, provisional) and #1245 (High, owner-ranked).
- **What the work decides.**
  - For GRAV-PHYS G-REF: the open step LAT-EXP of Q-R2(a), the covariant form of the site-count term λN, and with it the form under expansion of every homogeneous per-site lattice quantity (VERDICT-S5 assumption-watch marker 2).
  - For LE-C: whether the corpus, under its own stated conditions, fixes the scaling exponent k of the lattice energy unit, which sets w = k/3.
  - For LE-F: whether condition U follows from the substratum's posits, and whether the horizon-domain restriction is consistent with what is observed.
  - Which observable consequences distinguish the alternatives, and whether existing bounds exclude any.
- **What it does not decide.** The value of λ; Q-P3; the exact-rule real invariant (ENERGY-INV); the response law G_μν (𝓘1); the extension of the ħ calibration to dynamical FLRW horizons (GR:56).
- **Fixed now.** This link is not revised once results are in.

## 2. The alternatives (named hypotheses; none adopted)

Notation. a(t) is the scale factor of the supplied expanding background; the expanding branch is an input (Sub:407). ε_lat is the physical lattice spacing; ε is the boundary counting length, ε² = (2/3)ε_lat² on the spherical single-link reading (GR:156). The calibration ε = 2√σ l_p (GR:24, GR:318), equivalently ħ = c³ε²/(4Gσ), is conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure and the symmetric detailed-balance ratio (GR:88), and is stated on exact de Sitter (GR:56). σ ≤ ln q (GR:98). The lattice energy unit E_lat is the energy assigned to one lattice unit; u_L is the lattice congruence (the worldlines of sites), θ = ∇·u_L. N is the site count, conserved under A2 on a fixed site set (Main:738, ledger (viii), (xiii)).

| ID | Statement | Status | Named conditions |
|---|---|---|---|
| LE-C (GRAV-PHYS (i)) | Comoving lattice: u_L is the cosmic (comoving) congruence; site labels are comoving; ε_lat(t) = ε_lat(t₀)·a(t)/a(t₀); N is conserved | Named hypothesis; not adopted | k, defined by E_lat ∝ a^(−k), fixed by the time dependence of the ε calibration (open). Main records a tension: "H-frame's comoving/free-fall reading and a time-independent Planck lattice cannot silently be identified for all future times" (A1-DS:124) |
| LE-F (GRAV-PHYS (ii)) | Fixed-spacing lattice: ε_lat constant; the cosmic fluid moves relative to the sites; N is conserved | Named hypothesis; not adopted | Number conservation with constant site density forces θ = 0; such a timelike congruence exists only within r ≲ c/H of a chosen worldline (de Sitter: the static Killing flow; FRW: peculiar velocity ≈ Hr) — the horizon-domain issue. Condition U: the stress of a per-site term is site-local and translation-invariant in the lattice frame, so its pressure is uniform |
| LE-N (GRAV-PHYS (iii)) | No direct identification: the physical volume element is not ε_lat³ per site; site density is not a physical stress-energy density; physical distances are fixed by the state's emergent geometry | Named hypothesis; not adopted | What fixes physical volume is not specified; the emergent-metric route on the state-dependent graph G(x) has an open curvature step (SM:144) |
| LE-G (GRAV-PHYS (iv)) | Site creation (H-GROW) | Outside scope (owner) | Not analysed; any node that needs it stops (§7) |

**Known answers carried from GRAV-PHYS** (re-derived here as controls, §5; not premises): under LE-C, a homogeneous conserved per-site density has w = k/3 (dust only for k = 0, λ′g only for k = −3); under LE-F with U, the per-site term is λ′g within the patch; without U, the form is not fixed; under LE-N, the site count fixes no form.

**Alternative-set completeness.** The three alternatives are the owner's scope. A variant found during execution (a hybrid, or LE-N with a specified metric functional) is recorded as a finding and is not analysed without owner approval.

## 3. Questions

- **Q-L1 (selection).** Does any criterion of §4, applied as preregistered, select among LE-C, LE-F and LE-N?
- **Q-L2 (predictions).** For each alternative, which observable consequences differ from the others (§6), how is each classified (§A.24), and does an existing bound exclude it?
- **Q-L3 (ε calibration, LE-C).** Does the corpus as it stands, under its own conditions, fix dε/dt, and hence k? (The FLRW extension of the calibration is open, GR:56; Q-L3 asks only what the corpus fixes.)
- **Q-L4 (condition U, LE-F).** Does U follow from center independence (ledger (xi)), site locality and spatial isotropy (ledger (vi)), or is it an additional condition?
- **Q-L5 (horizon domain, LE-F).** Can one expansion-free lattice congruence cover the region whose observations are used (including past light-cone regions at earlier epochs, when c/H was smaller)? If not, what does LE-F require beyond its statement?
- **Q-L6 (redshift and units).** With the update rule fixed in lattice units (A2, ledger (xiii)), what lattice-unit quantity changes with time under each alternative so that the ratio of a cosmological separation to a bound-system size grows, as the observed redshift requires? This is the test that separates a relabeling of units from a physical difference (P-OPS, C-UNIT).

## 4. Selection criteria (preregistered before any outcome)

Each criterion states its source and whether observation forces it (§A.29, "most basic rules"). A criterion that observation does not force can at most give CONDITIONAL-SELECTION.

| ID | Criterion | Source | Forced by observation? | What it tests |
|---|---|---|---|---|
| P-POS | Consistency with the substratum's own posits: fixed bijection (A2), site factorization (viii), bounded coupling degree (ix), nearest-neighbour range (x), center independence (xi), fixed second-order update (xiii) | Main:738 | No: posits, each a hypothesis (§A.29) | Whether an alternative needs a time-dependent rule in lattice units, a changing coupling range or a changing site set. A conflict is CONFLICTS-POSIT, a finding for the owner, not an exclusion |
| P-NUM | Site-number conservation | A2 on a fixed site set; LE-G outside scope | No: posit and scope condition | The continuity relation n ∝ (volume per site)⁻¹ in each alternative |
| P-OPS | Only dimensionless ratios are observable; a common rescaling of clock and length units changes no prediction | Main:426 ("A clock and length calibration rescales both speeds by the same factor"); DOV02 (background) | Yes, as a condition on what counts as a prediction | Whether two alternatives differ only by units; then they are INDISTINGUISHABLE in that respect |
| P-RED | The ratio of cosmological separations to bound-system sizes grows (cosmological redshift of spectral lines) | Raw/direct spectral-line observations | Yes (raw), qualitatively; no fitted value is used | Q-L6 |
| P-LLI | Local Lorentz invariance at accessible energies; violation at most dimension six, Planck-suppressed | SM:130, SM:134; Sub:482–:484; Mat05, KR11 | Yes (bounds) | Whether an alternative changes the order, the size or the frame of the lattice's Lorentz-violating operators |
| P-EP | Universality of free fall | MIC22; GRAV-PHYS C-EP | Yes | Composition-dependent effects of a time-varying ε calibration or of a lattice-frame velocity |
| P-PF | Preferred frame and preferred position | SM:130 (lattice rest frame); Main:682 (the horizon partition selects a rest frame); Will14 (PPN α₁, α₂); P13 and S21 (dipole and isotropy tests, candidates) | Bounds yes; the PPN route is conditional on a gravitational response that G3 leaves open | Whether the lattice frame coincides with the cosmic rest frame, and whether an alternative selects a preferred position |
| P-HF | Consistency with the named conditions of existing results: H-frame (GR:470: "the preferred foliation is the comoving one"), H-Hawking (i) (GR:653), the de Sitter calibration (GR:56, GR:88) | GR | No: named conditions | Which existing conditional results each alternative preserves. A conflict means that result's condition fails under that alternative (a finding); it does not exclude the alternative |
| P-CON | Effective-continuum consistency: the lattice is fundamental and the continuum an effective description, with corrections of order (Eε_lat/ħc)² | GR:292; SM:1448; Sub:225 | No, as a principle; its observable side is P-LLI | Whether scale separation ε_lat ≪ probed scales holds over the epochs the comparison uses |
| P-TV | Bounds on time variation of G, of ħG and of dimensionless couplings | The calibration (GR:24) with σ ≤ ln q (GR:98); Uzan11, HM18 | Yes (bounds) | What each alternative implies for d(ε/l_p)/dt |
| P-PB | "Most basic," fixed now: among alternatives that survive every other applied criterion, rank by the number of premises or named conditions each adds beyond the posit ledger and the existing named conditions; a tie stays a tie | §A.29 | No | Ranking only. It can give CONDITIONAL-SELECTION{P-PB}, never SELECTED-BY-PRINCIPLE |

**Forbidden as selection or exclusion criteria.** The values of Ω_Λ, ρ_Λ, Λ, ρ_crit, H₀, Ω_m, the ratio 10¹²², S_dS as a target, and w = −1 as an input or a goal. The equation of state of the λN term is never compared with data: its amplitude is free (GRAV-PHYS R2.2, C-ZERO), so a w-based comparison has no fixed prediction to test. An alternative is never preferred because it yields λ′g.

**Comparison rule, fixed now.** A comparison with a bound is made only where the alternative fixes the quantity with no fitted cosmological value upstream. Measured values (H₀ among them) may enter only the downstream comparison, outside D-IMP's premise ledger, as in GRAV-PHYS label 5.

## 5. Controls (committed and green before any label)

| Control | Known answer | Pass condition |
|---|---|---|
| K-W | ρ ∝ a^(−(3+k)) with ρ̇ = −3H(ρ + p) gives w = k/3: k = 0 → 0, k = 1 → 1/3, k = −3 → −1 (GRAV-PHYS R2.1(i)) | Reproduced |
| K-U | In the de Sitter static patch, constant n and ∇·(n u_L) = 0 give θ = 0; under U, (ρ + p)a^μ = −(∇p)_⊥ = 0 with a ≠ 0 off the centre gives p = −ρ (GRAV-PHYS R2.1(ii)) | Reproduced |
| K-NU (countercontrol) | Without U, a non-uniform hydrostatic configuration exists in the static patch | The derivation must not return λ′g without U; if it does, VOID |
| K-PATCH | Static de Sitter observers have g_TT = −(1 − r²/R²)c², null at r = R = c/H; in FRW a peculiar velocity cancelling the Hubble flow reaches c at r = c/H | Reproduced |
| K-CAL | ħ = c³ε²/(4Gσ) is equivalent to ħG = c³ε²/(4σ); at fixed σ, ε ∝ a gives ħG ∝ a² | Reproduced |
| C-UNIT (countercontrol) | Two descriptions that differ by a constant common rescaling of ε_lat, Δt and E_lat, with every dimensionful constant rescaled with them, give identical dimensionless predictions | Must return INDISTINGUISHABLE; a criterion that separates them is flagged as a units artifact |
| C-LOC (countercontrol) | At a fixed epoch, local lattice-unit physics on windows short compared with 1/H is the same under LE-C, LE-F and LE-N, because the rule is fixed | A criterion using only such physics must return no discrimination |
| C-ISO (countercontrol) | Cubic symmetry and spatial isotropy (SM:130 (i)) are the same in all three | Must return no discrimination |
| C-EP | T → T + λg leaves ρ + p unchanged (GRAV-PHYS) | The equivalence principle alone fixes no λ and no form through the λN amplitude |

**D-IMP, the provenance test** (modelled on GRAV-PHYS PLAN §4).
- **Target list T:** Ω_Λ, ρ_Λ, Λ, ρ_crit, H₀ as a value, Ω_m, the ratio 10¹²², S_dS as a target, w = −1 as an input or goal, 8πG, and ε = 2√σ l_p as an upstream selector.
- **Import categories 𝓘** (GRAV-PHYS definitions): 𝓘1 the response law; 𝓘2 the first law or action calibration; 𝓘3 the dynamics of a supplied metric; 𝓘4 an imported numerical factor; 𝓘5 a chosen scale.
- **When it fires.** A T or 𝓘 item appears upstream of a selection, an exclusion or a form. The kinematics of a supplied FRW or de Sitter metric, with H used only symbolically, is not a T item and not 𝓘3 (GRAV-PHYS reading 2, accepted with its result). That reading is restated here and put again to the result reviewer.
- **Planted countercontrols (must fire).** (a) A chain that sets k = −3 under LE-C because it yields w = −1. (b) A chain that prefers LE-F because λ′g matches a positive Λ through the Friedmann identity ρ_s = ρ_crit (GR:422–:432).
- **Clean countercontrol (must stay silent).** K-W's chain: kinematics and continuity only.
- If any countercontrol fails, every verdict is VOID.

## 6. Predictions per alternative (to be derived; classified under §A.24)

Each row is a question for S4; "expected" entries are stated in advance, not established.

| # | Observable consequence | LE-C | LE-F | LE-N | Class | Bound to check (read first-hand at CK-C) |
|---|---|---|---|---|---|---|
| D1 | Form of a homogeneous per-site term | w = k/3 (known) | λ′g within the patch under U (known); not fixed without U | None (known) | Inferred, amplitude free | None: recorded, not compared (§4) |
| D2 | Lattice rest frame relative to the cosmic rest frame | Coincide (expected) | Static about one worldline; relative velocity ≈ Hr at distance r (expected) | Not fixed | Raw: dipole and aberration in sky maps; inferred: PPN α₁, α₂, conditional on the open response | P13, S21, Will14 |
| D3 | Preferred position | None (expected) | A centre (expected) | Not fixed | Raw: isotropy of CMB and number counts about the observer | P13, S21 |
| D4 | Time dependence of ε/l_p, of ħG, or of dimensionless couplings | ε/l_p ∝ a at fixed σ unless compensated; σ ≤ ln q bounds compensation by σ (to derive) | None from this source (expected) | Not fixed | Inferred (LLR Ġ/G, BBN, Δα/α from raw line positions) | HM18, Uzan11 |
| D5 | Horizon-scale structure | None from the lattice (expected) | Patch boundary at r ≈ c/H; earlier patches smaller than the regions later observed (Q-L5) | Not fixed | Raw: CMB isotropy on scales larger than the Hubble radius at last scattering | P13 |
| D6 | Redshift mechanism (Q-L6) | To derive | To derive | To derive | Raw (qualitative) | Spectral-line redshifts; no fitted value |
| D7 | Epoch dependence of the Lorentz-violating dimension-six coefficient | Through ε_lat(t) (to derive) | None (expected) | Not fixed | Inferred (time-of-flight and threshold bounds) | Mat05, KR11, Sat25 |
| D8 | Horizon mode count A/ε² over time (interface with SUBSTATE-1) | ∝ (c/(aH))² (to confirm) | ∝ (c/H)² (to confirm) | Not fixed | No direct observable: consistency only (§A.23) | None |

**Consumers to inventory (no edit).** Numerical statements on `main` that use a fixed physical ε_lat, such as Δt = ε_lat/c and N_acc in the H-BD derive record, the corrections (Eε_lat/ħc)² (Sub:225, SM:1448) and the coefficient of Sub:482–:484. Each is listed with whether it holds under LE-C. A mismatch is a finding for the owner; nothing is changed.

## 7. Labels, headline and pressure test

**Per alternative and criterion** (first match):
1. **VOID**: a control it relies on failed.
2. **SCOPE-BLOCKED**: the node needs LE-G, an E3 reading, or a gravitational-mechanism step outside the #1169 scope (§8).
3. **EXCLUDED-BY-OBSERVATION (raw)**: a raw or direct observable contradicts the alternative's prediction for every admissible value of its open inputs.
4. **EXCLUDED-CONDITIONAL{…}**: as 3, but only through an inferred quantity or a named hypothesis, each named.
5. **CONFLICTS-POSIT{item}**: the alternative needs a change to a ledger posit or to a named condition of an existing result. A finding for the owner, not an exclusion.
6. **UNDECIDED{step}**: some value of a named open step would fix the label and another would not.
7. **SURVIVES**: consistent with the criterion, shown for every admissible value of its open inputs.

**Headline for Q-L1** (first match):
- (i) **VOID**.
- (ii) **SELECTED-BY-PRINCIPLE**: exactly one alternative survives, each other alternative is excluded by label 3 or by an observation-forced criterion, and D-IMP is silent. A proposal to the owner under §A.50 item 6.
- (iii) **CONDITIONAL-SELECTION{…}**: exactly one survives once named hypotheses, inferred data, labels 4–5 or P-PB are used; each is named. A proposal to the owner.
- (iv) **UNDECIDED{steps}**: the headline depends on named open steps.
- (v) **EXCLUDED-ALL (scoped)**: no alternative survives. Reported as a finding that the three-way fork or a posit is in tension, scoped to these criteria; not an impossibility.
- (vi) **NO-SELECTION (scoped)**: at least two alternatives survive every applied criterion for every value of the named inputs. Appended **INDISTINGUISHABLE{scope}** where they are shown to agree on every observable in scope.
- (vii) Fall-through: **UNDECIDED**, with the unmatched condition named.

**Per prediction (Q-L2):** DISTINCT-RAW, DISTINCT-INFERRED, NOT-DISTINCT, or NOT-DETERMINED{step}.

**Negatives are scoped.** Every exclusion and every NO-SELECTION concerns the stated alternatives, the stated criteria and the stated named inputs, at D. None is read as a general impossibility of an observer-level or substratum-level extension.

**§A.31 maximum skepticism.** Applied to headlines (ii) and (iii), and to every node whose outcome yields λ′g or w = −1 for a per-site term. The test reruns D-IMP on the exact chain, checks that each criterion used has a source independent of the outcome, and constructs at least one variant (a hybrid, or the same alternative with a different k or without U) that the same criteria would accept equally. If such a variant passes, the selection is downgraded and the ladder is rerun.

**Productivity test (§A.31).** A gem is one of: a decided criterion–alternative pair beyond restatement (an exclusion, a derived or refuted U, a demonstrated indistinguishability); a distinct prediction with an existing bound applied; an exposed hidden assumption on `main` (for example a numerical statement that silently presupposes LE-F). Otherwise record-only.

## 8. Exclusions

- **LE-G (site creation, H-GROW).** Outside scope by owner decision. A node that needs it stops as SCOPE-BLOCKED.
- **E3.** Closed under decision N. No step uses E3 as a premise, bounds a count by an E3 reading, or selects one. A node with E3 contact stops as SCOPE-BLOCKED.
- **#1169.** The general restriction (#1169 c.7044998279: "No new gravitational-mechanism unit is authorized.") stays in force. LAT-EXP derives no gravitational response, coupling map or field equation; it analyses the identification of lattice quantities with physical ones under a supplied background. A node that would need a coupling mechanism stops as SCOPE-BLOCKED. Whether execution needs a scoped lift is OQ-1.
- **No adoption.** No alternative, condition or criterion is adopted (§A.50 item 6). Labels (ii) and (iii) go to the owner as proposals.
- **Not revisited.** The value of λ; G3's routes; GRAV-PHYS's decided records; the FLRW extension of the ħ calibration.

## 9. Coordination (interfaces, not dependencies)

| Unit | Interface | Direction |
|---|---|---|
| GRAV-PHYS (accepted at `17cef481`) | LAT-EXP's headline is the input to Q-R2(a); its forms apply to any homogeneous conserved per-site density | Output to GRAV-PHYS's open step |
| ENERGY-INV (exact-rule real invariant, planned in parallel) | If a real additive E exists, D1 applies to its homogeneous part with the same k. LAT-EXP states D1 for any conserved additive per-site density and does not wait | Two-way statement of scope; no dependency |
| Q-P3 / W1-0 (rounded rule; planning-only, #873 c.7123396974) | As ENERGY-INV, for the rounded rule | No dependency |
| SUBSTATE-1 (#1014; approved plan `3c1cc1be`) | D8: the time dependence of A/ε² under each alternative, offered for its boundary-capacity result (SUB-CAP); SUBSTATE-1's distinction of cardinality, capacity and boundary entropy is respected | Offered output; no dependency |
| H-BD derive record (on `main`) | Its lattice-unit numbers use a fixed ε_lat (Δt = ε_lat/c); listed in the consumer inventory (§6) | Inventory only |

A dependency arises only if a node cannot be labelled without another unit's result; it is then UNDECIDED{that result} and reported, not awaited.

## 10. Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Authority: independent plan acceptance; owner execution approval and a lane; OQ-1 answered | CK-A, S1: owner records quoted with author and time |
| Plan frozen; re-pin | CK-B, S2: accepted commit and SHA-256 of PLAN and EVIDENCE recorded; cited lines compared with D; a changed line triggers amendment and re-review |
| Sources read before first use | CK-C, S2: each literature entry read first-hand at the level stated, committed strictly before the first commit that uses it |
| Controls and D-IMP green before labels | CK-D, S3: separate earlier commit, checked by ancestry |
| Order of work | S4 in the order Q-L6, Q-L3, Q-L4, Q-L5, then the criteria of §4 per alternative, then §6 |
| Plan unchanged; exclusions respected; no adoption | CK-E, S5: plan diff empty; every node with LE-G, E3 or mechanism contact labelled SCOPE-BLOCKED; no adoption text; headlines (ii)–(iii) routed to the owner |
| Off-`main` trace | CK-F, S5 and before landing: EVIDENCE §4 rerun |
| Independent review | CK-G, S6: non-author result review; owner acceptance at S7 |

Stages: S0 plan acceptance; S1 execution approval; S2 re-pin and sources; S3 controls; S4 analysis; S5 verdict; S6 result review; S7 owner acceptance. A checkpoint not met in form is recorded as unmet; a substitute check needs owner approval (§A.41).

**Stop rule.** Execution stops when every alternative has a label under each applicable criterion, Q-L1 has a headline, each D-row has a Q-L2 label, and the productivity test is applied. It stops earlier, and reports to the owner, on: a failed control or D-IMP countercontrol (VOID); a provenance anomaly (§A.26); a node needing LE-G, E3 or a coupling mechanism; a step that would need computation beyond hand algebra; or a finding that the three alternatives do not exhaust the cases needed to answer Q-R2(a).

**Feasibility, stated in advance (expectations, not results).**
- Q-L6 is expected to be decisive for whether LE-C and LE-F differ physically or only by units.
- Q-L3 is expected to end UNDECIDED, since the calibration is stated on exact de Sitter and its FLRW extension is open (GR:56).
- Q-L4 is expected to show that center independence fixes translation invariance of the rule but not the uniformity of a per-site stress, leaving U a named condition.
- Q-L5 is expected to bear on LE-F through D5.
- The headline is expected to be UNDECIDED or CONDITIONAL-SELECTION; SELECTED-BY-PRINCIPLE would receive the §A.31 test.

## 11. Roles

- **Writer.** The designated plan writer of the LAT-EXP lane; the execution writer is designated by the owner at S1.
- **Plan review.** One independent non-author review of this plan (preferably by a reviewer uninvolved in GRAV-PHYS), then owner execution approval.
- **Result review.** One independent non-author review at S6, which hand-checks every derivation labelled as written here and not yet independently checked.
- **Cycles.** One review and at most one delta review per stage, unless a failed check shows a defect.

## 12. Trace and owner questions

**Trace.** EVIDENCE §4. GRAV-PHYS's results are restated here and re-derived as controls (§5); no plan statement rests on content held only off `main`.

**Owner questions.**
- **OQ-1.** Does LAT-EXP's execution fall under the #1169 restriction, or is it outside it as an identification question that derives no gravitational mechanism? Default proposed: outside it, with §8's SCOPE-BLOCKED stop for any node that would need a mechanism; confirmed at execution approval.
- **OQ-2.** Is the time dependence of the ε calibration (Q-L3) in LAT-EXP's scope, to the extent of asking what the corpus fixes? GRAV-PHYS recorded it as downstream and not pursued. Default: yes, read-only; no derivation of the FLRW calibration.
- **OQ-3.** If execution finds a variant beyond the three alternatives, is it recorded only? Default: recorded only; analysed only with owner approval.
- **OQ-4.** Paper-only, with no computation. Default: yes.
- **OQ-5.** Home: `verification/programmes/gravity/lat-exp-873-20261130/`, on a branch the coordinator names.
