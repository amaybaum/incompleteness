# LAT-EXP (#873, #1245): physical selection of the lattice–expansion relation (plan, rev1.1)

## 0. Standing

- **Unit.** LAT-EXP, lightweight planning. Accountable Issue #873 (G-REF), coordinated with #1245. Writer: the designated plan writer of lane 8 (LAT-EXP).
- **Revision.** rev1 answers the independent plan review of rev0 at `5cbe21182967a7a121d0039ed38fad5e7e182f20` (draft PR #1687; verdict REVISE).
  - R1 goes to §2 (lattice-internal definitions), §3 Q-L6, §4 P-OPS and P-TV, §5 C-UNIT-T and K-CAL, and §6 D4 and D7.
  - R2 goes to §7.
  - R3 goes to §6 D2, D3 and D5.
  - R4 goes to §5 K-U and K-NU, and §3 Q-L4.
  - R5 goes to §4 (P-PF and the equivalence-principle paragraph), §8 and §12 OQ-1.
  - R6 goes to §5 C-LOC.
  - Nits 1–10 are applied in place.
- **Revision.** rev1.1 applies delta-review nits N1–N3 (§7 aggregation and headlines; §2 lattice-internal a(t)).
- **Authority.** Owner `amaybaum`, recorded at #873 c.7287260174 (2026-11-30T18:03:09Z), quoted:
  - "Authorize lightweight planning for ENERGY-INV and LAT-EXP, with independent plan review and separate execution approval."
  - "E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force."
  - "Maintain the eight-lane cap and minimum-sufficient verification policy."
  - The same record states the scope: "Whether independently justified physical principles select a comoving lattice, a fixed-spacing lattice, or no direct identification, and what distinct predictions follow. No alternative is selected because it produces the observed cosmological constant."
- **Scope wording relayed by the coordinator.** It is not in any recorded GitHub owner comment; authority rests on the recorded summary above. "Investigate the three existing alternatives: Comoving lattice (physical lattice spacing changes with cosmic expansion); Fixed-spacing lattice (sites move relative to the cosmic frame); No direct identification (site density does not directly represent physical stress-energy)." "H-GROW and site creation remain outside scope."
- **Central objective for gravity work.** Owner `amaybaum`, #873 c.7285834372 (2026-11-30T17:10:25Z): "to explain why gravity couples to physical energy in the observed manner, rather than introduce assumptions that merely reproduce the desired gravitational equations."
- **Origin.** GRAV-PHYS, accepted at `17cef481ef5930a597e684f9b12191bddcf55ccb` (#873 c.7287260174; branch `research/grav-phys-873-20261130`, PR #1685, not on `main`). Its G-REF headline is OPEN-STEP, and LAT-EXP is one of the named steps, with no owner (VERDICT-S5 §1, §4). The same verdict names the time dependence of the ε calibration as a downstream condition.
- **What this plan does not do.**
  - It authorizes no execution. Execution needs separate owner approval and a lane.
  - It adopts, withdraws or changes no premise (§A.50 item 6). A selection, if one is reached, is a proposal to the owner.
  - It makes no manuscript, Lean or registry change.
  - It does not revisit the value of λ (GRAV-PHYS Q-R2(b), NO-SELECTION by C-ZERO).
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. Between GRAV-PHYS's base `dac20314` and D, `papers/Main.md`, `papers/GR.md` and `papers/SM.md` are unchanged; `papers/Substratum.md` changed four lines in place, none cited here.
- **Method.** Paper derivation and hand-checkable exact algebra; literature read first-hand before first use. No computation is planned.
- **Named conditions on every verdict.**
  - Decision N (#1245 c.7276768866): "E3 remains a named, unjustified posit", "No count, entropy or admissibility reading is privileged".
  - Owner, #914 c.7286622061: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

## 1. Goal link (§A.47)

- **Items served.** #873 (High, provisional) and #1245 (High, owner-ranked).
- **What the work decides.**
  - For GRAV-PHYS G-REF, the open step LAT-EXP of Q-R2(a). That is the covariant form of the site-count term λN, and with it the form under expansion of every homogeneous per-site lattice quantity (VERDICT-S5 assumption-watch marker 2).
  - Whether LE-C and LE-F differ physically, through lattice-internal dimensionless ratios, or only in units.
  - For LE-C: whether the corpus, under its own stated conditions, fixes the scaling exponent k (§2), which sets w = k/3.
  - For LE-F: whether condition U, or regularity, follows from the substratum's posits, and whether the horizon-domain restriction is consistent with what is observed.
  - Which observable consequences distinguish the alternatives, and whether existing bounds exclude any.
- **What it does not decide.**
  - The value of λ.
  - Q-P3.
  - The exact-rule real invariant (ENERGY-INV).
  - The response law G_μν (𝓘1).
  - The extension of the ħ calibration to dynamical FLRW horizons (GR:56).
- **Fixed now.** This link is not revised once results are in.

## 2. The alternatives (named hypotheses; none adopted)

**Notation.**
- a(t) is the scale factor of the supplied expanding background. The expanding branch is an input (Sub:407).
- ε_lat is the lattice spacing. ε is the boundary counting length, with ε² = (2/3)ε_lat² on the spherical single-link reading (GR:156).
- The calibration ε = 2√σ l_p (GR:24, GR:318), equivalently ħ = c³ε²/(4Gσ):
  - is conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure and the symmetric detailed-balance ratio (GR:88);
  - is stated on exact de Sitter (GR:56);
  - has σ ≤ ln q (GR:98).
- u_L is the lattice congruence (the worldlines of sites), and θ = ∇·u_L.
- N is the site count. It is conserved because the carrier is fixed: site factorization (viii), composition (xvi) (Main:738) and A2, determinism, φ a bijection (Sub:94; Sub:104, Sub:123; GR:673).

**Lattice-internal standards (R1).** By (xvi) the update is one map iterated, so it is the same at every epoch. Each physical statement below is therefore a dimensionless ratio of lattice-internal quantities. Two standards are named:
- ℓ_b, the size in sites of a named bound system (an atom in its ground state);
- E_b, a named transition energy of that system, in lattice energy units.

For matter at rest in the lattice frame, both are fixed in lattice units by the fixed rule, at a fixed state class (C-LOC). The following are defined against them:
- **the LE-C spacing law:** ε_lat/ℓ_b ∝ a, equivalently the number of sites between comoving objects is constant while ℓ_b counts sites;
- **the exponent k:** the energy per site, measured in units of E_b, scales as a^(−k).

The scale factor is itself lattice-internal. Wherever a is used, K-W included, a(t)/a(t₀) is the ratio of (comoving separation)/ℓ_b at t to its value at t₀.

A statement such as "ε_lat ∝ a" or "E_lat ∝ a^(−k)" against an unnamed physical standard is an epoch-dependent common rescaling (C-UNIT-T) and carries no content.

| ID | Statement (lattice-internal) | Status | Named conditions |
|---|---|---|---|
| LE-C (GRAV-PHYS (i)) | Comoving lattice. u_L is the cosmic (comoving) congruence, and the number of sites between comoving objects is constant. The physical content is ε_lat/ℓ_b ∝ a, which with a fixed rule requires ℓ_b, in sites, to change (Q-L6) | Named hypothesis; not adopted | k (above), open. Main records a tension: "H-frame's comoving/free-fall reading and a time-independent Planck lattice cannot silently be identified for all future times" (A1-DS:124) |
| LE-F (GRAV-PHYS (ii)) | Fixed-spacing lattice. ℓ_b is constant in sites, the number of sites between comoving objects grows ∝ a, and the cosmic fluid moves relative to the sites | Named hypothesis; not adopted | Number conservation with constant site density forces θ = 0. Such a timelike congruence exists only within r ≲ c/H of a chosen worldline (de Sitter: the static Killing flow; FRW: peculiar velocity ≈ Hr): the horizon-domain issue. Condition U: the stress of a per-site term is site-local and translation-invariant in the lattice frame, so its pressure is uniform |
| LE-N (GRAV-PHYS (iii)) | No direct identification. Physical volume is not proportional to site count, and site density is not a physical stress-energy density. Physical distances are fixed by the state's emergent geometry | Named hypothesis; not adopted | What fixes physical volume is not specified. The emergent-metric route on the state-dependent graph G(x) has an open curvature step (SM:144) |
| LE-G (GRAV-PHYS (iv)) | Site creation (H-GROW) | Outside scope (owner) | Not analysed; any node that needs it stops (§8) |

**Known answers carried from GRAV-PHYS.** These are re-derived here as controls (§5), not used as premises.
- Under LE-C, a homogeneous conserved per-site density has w = k/3: dust only for k = 0, and λ′g only for k = −3.
- Under LE-F on exact de Sitter with U, the per-site term is λ′g within the patch. Without U, the form is not fixed.
- Under LE-N, the site count fixes no form.

**Alternative-set completeness.** The three alternatives are the owner's scope. A variant found during execution is recorded as a finding and is not analysed without owner approval (OQ-3). Examples are a hybrid, such as LE-C with the redshift carried by G(x), or LE-N with a specified metric functional.

## 3. Questions

- **Q-L1 (selection).** Does any criterion of §4, applied as preregistered, select among LE-C, LE-F and LE-N?
- **Q-L2 (predictions).** For each alternative:
  - which observable consequences differ from the others (§6);
  - how each is classified (§A.24);
  - whether an existing bound excludes it.
- **Q-L3 (ε calibration, LE-C).** Does the corpus as it stands, under its own conditions, fix how ε/l_p depends on epoch, and hence k? The FLRW extension of the calibration is open (GR:56); Q-L3 asks only what the corpus fixes. It is NOT-DETERMINED{Q-L6} until Q-L6 states which lattice-internal ratio changes.
- **Q-L4 (condition U, LE-F).**
  - Does U follow from center independence (xi), site locality and spatial isotropy (vi)?
  - Or does regularity of the per-site stress at the patch boundary, rather than U, fix λ′g (K-NU)? A positive answer is a candidate finding and receives the §A.31 test.
  - In FRW, the acceleration of the static frame is proportional to the deceleration parameter q and vanishes at q = 0, where U alone does not fix p. Q-L4 states the form for q ≠ 0 and for q = 0 separately.
- **Q-L5 (horizon domain, LE-F).** Can one expansion-free lattice congruence cover the region whose observations are used, including past light-cone regions at earlier epochs, when c/H was smaller? It uses A1-DS's own results:
  - The static-slice volume π²R³ (A1-DS:126–:128) against the flat (4/3)πR³. A constant ε_lat on the curved static slice is therefore uniform only to O(r²/R²).
  - Under LE-C, the comoving diagnostic's patch membership W(t) changes with time (A1-DS:118–:120).

  If one congruence cannot cover the region, Q-L5 states what LE-F requires beyond its statement.
- **Q-L6 (redshift and units; first).** The rule is fixed (A2, (xiii), (xvi)). Q-L6 asks which lattice-internal dimensionless ratio changes with epoch under each alternative, so that the ratio of a cosmological separation to ℓ_b grows, as the observed redshift requires.
  - It first checks whether state-dependent effective geometry G(x) (SM:144) could carry that change under LE-C. If it could, an LE-C/LE-N hybrid is recorded under OQ-3.
  - Q-L6's output fixes the meaning of k, of the LE-C spacing law, and of D4 and D7.

## 4. Selection criteria (preregistered before any outcome)

Each criterion states its source and whether observation forces it (§A.29, "most basic rules"). A criterion that observation does not force cannot give label 3 or headline (ii). A filter is not a criterion; it never selects.

| ID | Criterion | Source | Forced by observation? | What it tests |
|---|---|---|---|---|
| P-POS | Consistency with the substratum's own posits: A2 determinism, site factorization (viii), bounded coupling degree (ix), nearest-neighbour range (x), center independence (xi), fixed second-order update (xiii), composition (xvi) | Main:738; Sub:94 | No: posits, each a hypothesis (§A.29) | Whether an alternative needs a time-dependent rule, a changing coupling range or a changing site set. Gives label 5 only |
| P-NUM | Site-number conservation | (viii), (xvi), A2, the fixed carrier; LE-G outside scope | No: posits and scope condition | The continuity relation between site density and volume in each alternative |
| P-OPS (filter) | Only dimensionless ratios are observable; a common rescaling of clock and length units, constant (Main:426) or epoch-dependent (C-UNIT-T), changes no prediction | Main:426; DOV02 (background) | No: methodological | Filters out differences that are units only. Never selects |
| P-RED | The ratio of cosmological separations to bound-system sizes grows (cosmological redshift of spectral lines) | Raw spectral-line observations | Yes (raw), qualitatively; no fitted value is used | Q-L6 |
| P-LLI | Local Lorentz invariance at accessible energies, with violation at most dimension six and Planck-suppressed | SM:130, SM:134; Sub:482–:484; Mat05, KR11 | Yes (bounds) | Whether an alternative changes the order, the size or the frame of the lattice's Lorentz-violating operators. This includes the boost of the lattice frame relative to matter under LE-F |
| P-PF | Preferred frame and preferred position, observable only through a named lattice operator (§6 D2, D3) | SM:130 (lattice rest frame); SM:134 (F14 aligned to the cosmic rest frame); Main:682 | Yes, through the operator's bounds | Whether the lattice frame coincides with the matter frame, and whether an alternative selects a preferred position. The PPN α₁/α₂ route needs a gravitational response (G3, 𝓘1) and is SCOPE-BLOCKED (#1169) |
| P-HF | Consistency with the named conditions of existing results: H-frame (GR:470: "the preferred foliation is the comoving one"), H-Hawking (i) (GR:653), the de Sitter calibration (GR:56, GR:88) | GR | No: named conditions | Which existing conditional results each alternative preserves. A conflict means that result's condition fails under that alternative, which is a finding. It gives label 5 only |
| P-CON | Effective-continuum consistency: the lattice is fundamental and the continuum an effective description, with corrections of order (Eε_lat/ħc)² | GR:292; SM:1448; Sub:225 | No, as a principle; its observable side is P-LLI | Whether scale separation between ε_lat and the probed scales holds over the epochs the comparison uses |
| P-TV | Bounds on epoch dependence of G, of ħG and of dimensionless couplings, compared at the measured level | The calibration (GR:24) with σ ≤ ln q (GR:98); Uzan11, HM18 | Yes (bounds) | What each alternative implies for a lattice-internal ratio that the calibration ties to l_p. NOT-DETERMINED{Q-L6} until Q-L6 is decided |
| P-PB | "Most basic," fixed now. Among alternatives that survive every other applied criterion, count the named conditions each needs: each named condition in the §2 table counts 1; unchanged ledger items count 0; breaking an existing named condition (P-HF) is not an addition. Lowest count ranks first, and a tie stays a tie | §A.29 | No | Ranking only. It can give CONDITIONAL-SELECTION{P-PB}, never SELECTED-BY-PRINCIPLE |

**Equivalence principle.** It enters only as the countercontrol C-EP. Its observational leg, universality of free fall, tests the gravitational coupling and is SCOPE-BLOCKED (#1169). Its non-gravitational content, composition-dependent epoch dependence of couplings, is P-TV.

**Forbidden as selection or exclusion criteria.**
- The values of Ω_Λ, ρ_Λ, Λ, ρ_crit, H₀, Ω_m, the ratio 10¹²², S_dS as a target, and w = −1 as an input or a goal.
- The equation of state of the λN term is never compared with data. Its amplitude is free (GRAV-PHYS R2.2, C-ZERO), so a w-based comparison has no fixed prediction to test.
- An alternative is never preferred because it yields λ′g.

**Comparison rule, fixed now.**
- A comparison with a bound is made only where the alternative fixes the quantity with no fitted cosmological value upstream.
- Measured or pipeline-inferred values (H₀ and Ω_m among them) may enter only the downstream conversion of a comparison, outside D-IMP's premise ledger.
- A comparison that uses such a value yields at most label 4, with the pipeline named.

## 5. Controls (committed and green before any label)

| Control | Known answer | Pass condition |
|---|---|---|
| K-W | ρ ∝ a^(−(3+k)) with ρ̇ = −3H(ρ + p) gives w = k/3: k = 0 → 0, k = 1 → 1/3, k = −3 → −1 (GRAV-PHYS R2.1(i)) | Reproduced |
| K-U (exact de Sitter only) | In the static patch, constant n and ∇·(n u_L) = 0 give θ = 0. Under U, (ρ + p)a^μ = −(∇p)_⊥ = 0 with a ≠ 0 off the centre gives p = −ρ (GRAV-PHYS R2.1(ii)). In FRW the static-frame acceleration is ∝ q and vanishes at q = 0 | Reproduced, with the FRW limitation stated |
| K-NU (countercontrol) | Without U, in the open static patch r < R with constant ρ, hydrostatic balance gives ρ + p = C/√(1 − r²/R²). This is non-uniform for C ≠ 0, divergent at r → R, and λ′g only for C = 0 | The derivation must not return λ′g without U or a stated regularity condition; if it does, VOID |
| K-PATCH | Static de Sitter observers have g_TT = −(1 − r²/R²)c², null at r = R = c/H. In FRW, a peculiar velocity cancelling the Hubble flow reaches c at r = c/H | Reproduced |
| K-CAL | ħ = c³ε²/(4Gσ) is equivalent to ħG = c³ε²/(4σ). At fixed σ and c, a growth of ε by a factor f requires ħG to grow by f² | The algebra reproduced. Its reading ("ε ∝ a") is NOT-DETERMINED{Q-L6} until Q-L6 names the lattice-internal ratio |
| C-UNIT (countercontrol) | A constant common rescaling of ε_lat, Δt and the lattice energy unit, with every dimensionful constant rescaled with them, gives identical dimensionless predictions (Main:426) | Must return INDISTINGUISHABLE |
| C-UNIT-T (countercontrol) | The same with an epoch-dependent factor f(t) gives identical dimensionless predictions, because every local standard (ℓ_b, E_b, local ħ and G as measured with them) rescales with f(t) | Must return INDISTINGUISHABLE. A criterion or D-row that separates the two descriptions is flagged as a units artifact |
| C-LOC (countercontrol) | At a fixed epoch, for matter at rest in the lattice frame, local lattice-unit physics on windows short compared with 1/H is the same under LE-C, LE-F and LE-N, because the rule is fixed. Matter moving relative to the lattice (off-centre under LE-F, at ≈ Hr) is excluded from this control; its boost-sector effects belong to P-LLI and D2 | A criterion using only such rest-frame local physics must return no discrimination |
| C-ISO (countercontrol) | Cubic symmetry and spatial isotropy (SM:130 (i)) are the same in all three | Must return no discrimination |
| C-EP | T → T + λg leaves ρ + p unchanged (GRAV-PHYS) | The equivalence principle alone fixes no λ and no form through the λN amplitude |

**D-IMP, the provenance test** (modelled on GRAV-PHYS PLAN §4).
- **Target list T:** Ω_Λ, ρ_Λ, Λ, ρ_crit, H₀ as a value, Ω_m, the ratio 10¹²², S_dS as a target, w = −1 as an input or goal, 8πG, and ε = 2√σ l_p as an upstream selector.
- **Import categories 𝓘:**
  - 𝓘1, the response law: an equation relating curvature to a source, such as G_μν = 8πG T_μν, taken as given;
  - 𝓘2, the first law or action calibration: dE = T dS at a horizon, or a value of ħ or of the entropy-energy slope, taken as given;
  - 𝓘3, the dynamics of a supplied metric: an evolution equation for a(t) or for the metric, such as the Friedmann equations, as distinct from its kinematics;
  - 𝓘4, an imported numerical factor: a coefficient taken from outside the derivation;
  - 𝓘5, a chosen scale: a length, time or energy fixed by choice rather than derived.
- **When it fires.** A T or 𝓘 item appears upstream of a selection, an exclusion or a form.
- **Kinematic H.** The kinematics of a supplied FRW or de Sitter metric, with H used only symbolically, is not a T item and not 𝓘3. This is GRAV-PHYS reading 2, accepted with its result; it is restated here and put again to the result reviewer.
- **Planted countercontrols (must fire).**
  - (a) A chain that sets k = −3 under LE-C because it yields w = −1.
  - (b) A chain that prefers LE-F because λ′g matches a positive Λ through the Friedmann identity ρ_s = ρ_crit (GR:422–:432).
  - (c) A chain that uses the value of H₀ upstream of an exclusion, for example to fix the patch radius before comparing it with data.
- **Clean countercontrol (must stay silent).** K-W's chain: kinematics and continuity only.
- If any countercontrol fails, every verdict is VOID.

## 6. Predictions per alternative (to be derived; classified under §A.24)

- Each row is a question for S4. "Expected" entries are stated in advance and are not established.
- A row is classed raw only when a named lattice operator makes it observable and the observable is read without a pipeline. Otherwise it is inferred, or NOT-DETERMINED.

| # | Observable consequence | Lattice operator that makes it observable | LE-C | LE-F | LE-N | Class | Bound to check (read first-hand at CK-C) |
|---|---|---|---|---|---|---|---|
| D1 | Form of a homogeneous per-site term | None (amplitude free) | w = k/3 (known) | λ′g within the de Sitter patch under U (known); otherwise Q-L4 | None (known) | Not compared (§4) | None |
| D2 | Lattice rest frame relative to the matter frame | The dimension-six boost-sector and F14 ℓ = 4 operators (SM:130, SM:134), evaluated for matter moving relative to the lattice | Coincide (expected) | Relative velocity ≈ Hr at distance r from the centre (expected) | Not fixed | Inferred (time-of-flight and threshold bounds on dimension-six coefficients). CMB and number-count dipoles measure the matter frame, not the lattice frame, and are not tests here | Mat05, KR11, Sat25 |
| D3 | Preferred position | The same operators, through the spatial variation of the lattice-frame velocity | None (expected) | A centre (expected) | Not fixed | NOT-DETERMINED unless S4 names an observable channel; inferred if it does | Mat05, KR11 |
| D4 | Epoch dependence of a lattice-internal ratio tied by the calibration to l_p (for example ε_lat/ℓ_b) | Q-L6's ratio | NOT-DETERMINED{Q-L6} | NOT-DETERMINED{Q-L6} | Not fixed | Inferred, compared at the measured level: lunar-ranging residuals for Ġ/G; light-element abundances (pipeline-dependent) for BBN; line positions for Δα/α | HM18, Uzan11 |
| D5 | Horizon-scale structure | The lattice patch boundary at r ≈ c/H (Q-L5) | None from the lattice (expected) | Patch boundary; earlier patches smaller than the regions later observed (Q-L5) | Not fixed | Inferred: comparing a patch size with an observed angular scale needs H(z) and distances from a pipeline using Ω_m and H₀. Compared at the pipeline's measured level, at most label 4 | Candidate source fixed at CK-C |
| D6 | Redshift mechanism (Q-L6) | Q-L6's ratio | To derive | To derive | To derive | Raw (qualitative) | Spectral-line redshifts; no fitted value |
| D7 | Epoch dependence of the dimension-six coefficient | SM:130, SM:134 operators | NOT-DETERMINED{Q-L6} | NOT-DETERMINED{Q-L6} | Not fixed | Inferred (time-of-flight from sources at different redshifts) | Mat05, KR11 |
| D8 | Horizon area in units of ε² over epoch, a geometric ratio only | None | To state | To state | Not fixed | No observable; any entropy, capacity or count reading is SCOPE-BLOCKED (decision N) | None |

**Consumers to inventory (no edit).** Numerical statements on `main` that use a fixed physical ε_lat:
- Δt = ε_lat/c and N_acc in the H-BD derive record;
- the corrections (Eε_lat/ħc)² (Sub:225, SM:1448);
- the coefficient of Sub:482–:484.

Each is listed with whether it holds under LE-C once Q-L6 is decided. A mismatch is a finding for the owner, and nothing is changed.

## 7. Labels, aggregation, headline and pressure test

**Admissible values.** The admissible values of an alternative's open inputs are those allowed by its own statement (§2), with the posit ledger and the existing named conditions held fixed.

**Per alternative and criterion** (first match):
1. **VOID**: a control it relies on failed.
2. **SCOPE-BLOCKED**: the node needs LE-G, an E3 reading, or a gravitational-mechanism step outside the #1169 scope (§8).
3. **EXCLUDED-BY-OBSERVATION (raw)**: all of the following hold.
   - A raw or direct observable contradicts the alternative's prediction for every admissible value of its open inputs.
   - The argument uses only the alternative's own statement, exact algebra, kinematics and that observable.
   - It uses no ledger item, no named condition and no inferred quantity.
4. **EXCLUDED-CONDITIONAL{…}**: an exclusion that needs a ledger item (such as A2, (xiii) or (xvi)), a named condition, or an inferred quantity or pipeline. Each is named.
5. **CONFLICTS-POSIT{item}**: the alternative contradicts no observation in scope but is consistent only by changing a ledger posit or an existing named condition. This is a finding for the owner, not an exclusion.
6. **UNDECIDED{step}**: some value of a named open step would fix the label and another would not.
7. **SURVIVES**: shown consistent with the criterion for every admissible value of its open inputs.
8. Fall-through: **UNDECIDED**, with the unmatched condition named.

**Aggregation per alternative.**
- An alternative survives if and only if it is SURVIVES under every applied criterion. P-OPS is a filter and P-PB a ranking; neither is applied here.
- A SCOPE-BLOCKED leg or criterion is reported but not applied. It neither prevents survival nor displaces a label 3, 4 or 5.
- Otherwise its overall label is the first of its per-criterion labels in the order 1, 3, 4, 5, 6, 2, 8.

**Headline for Q-L1** (first match):
- (i) **VOID**: any control or D-IMP countercontrol failed.
- (ii) **SELECTED-BY-PRINCIPLE**: all of the following hold. It is a proposal to the owner under §A.50 item 6.
  - Exactly one alternative survives.
  - Every other alternative's overall label is 3.
  - D-IMP is silent.
- (iii) **CONDITIONAL-SELECTION{…}**: one alternative is singled out under named conditions, each named. It is a proposal to the owner. Either:
  - exactly one alternative survives, and the others' overall labels are among 3, 4 and 5, at least one being 4 or 5; or
  - two or more survive, and P-PB ranks exactly one first.
- (iv) **UNDECIDED{steps}**: resolving a named open step could change which of (ii), (iii), (v), (vi) or (vii) holds.
- (v) **EXCLUDED-ALL (scoped)**: no alternative survives, and every overall label is 3 or 4. It is reported as a finding that the three-way fork is incomplete under these criteria, not as an impossibility.
- (vi) **POSIT-TENSION{items} (scoped)**: no alternative survives, every overall label is 3, 4 or 5, and at least one is 5. It is a finding for the owner.
- (vii) **NO-SELECTION (scoped)**: at least two alternatives survive and P-PB leaves a tie. **INDISTINGUISHABLE{scope}** is appended where they are shown to agree on every observable in scope (P-OPS, C-UNIT, C-UNIT-T).
- (viii) Fall-through: **UNDECIDED**, with the unmatched condition named.

For headlines (v) and (vi), a label 4 whose braces name only ledger items or named conditions counts as 5.

**Per prediction (Q-L2):** DISTINCT-RAW, DISTINCT-INFERRED, NOT-DISTINCT, or NOT-DETERMINED{step}.

**Negatives are scoped.** Every exclusion, EXCLUDED-ALL and NO-SELECTION concerns:
- the stated alternatives;
- the stated criteria;
- the stated named inputs, at D.

None is read as a general impossibility of an observer-level or substratum-level extension.

**§A.31 maximum skepticism.**
- **Applies to:**
  - headlines (ii) and (iii);
  - a positive answer to Q-L4's regularity question;
  - every node whose outcome yields λ′g or w = −1 for a per-site term.
- **The test:**
  - Rerun D-IMP on the exact chain.
  - Check that each criterion used has a source independent of the outcome.
  - Construct at least one variant that the same criteria would accept equally: a hybrid, or the same alternative with a different k, without U, or with C ≠ 0 on a domain that excludes the boundary.
- If such a variant passes, the selection is downgraded and the ladder is rerun.

**Productivity test (§A.31).** A gem is one of:
- a decided criterion–alternative pair beyond restatement, such as an exclusion, a derived or refuted U, regularity fixing λ′g, or a demonstrated indistinguishability;
- a distinct prediction with an existing bound applied;
- an exposed hidden assumption on `main`, such as a numerical statement that silently presupposes LE-F.

Anything else is record-only.

## 8. Exclusions

- **LE-G (site creation, H-GROW).** Outside scope by owner decision. A node that needs it stops as SCOPE-BLOCKED.
- **E3.** Closed under decision N. No step:
  - uses E3 as a premise;
  - bounds a count by an E3 reading;
  - reads D8 as entropy, capacity or a count;
  - selects an E3 reading.

  A node with E3 contact stops as SCOPE-BLOCKED.
- **#1169.** The general restriction stays in force (#1169 c.7044998279: "No new gravitational-mechanism unit is authorized."). LAT-EXP derives no gravitational response, coupling map or field equation. It analyses the identification of lattice quantities with physical ones under a supplied background. These legs need a gravitational response and are SCOPE-BLOCKED:
  - the PPN route of P-PF;
  - the free-fall leg of the equivalence principle;
  - any node that would need a coupling mechanism.

  Whether execution needs a scoped lift is OQ-1.
- **No adoption.** No alternative, condition or criterion is adopted (§A.50 item 6). Headlines (ii) and (iii), and a positive regularity finding, go to the owner as proposals.
- **Not revisited.** The value of λ; G3's routes; GRAV-PHYS's decided records; the FLRW extension of the ħ calibration.

## 9. Coordination (interfaces, not dependencies)

| Unit | Interface | Direction |
|---|---|---|
| GRAV-PHYS (accepted at `17cef481`) | LAT-EXP's headline is the input to Q-R2(a). Its forms apply to any homogeneous conserved per-site density | Output to GRAV-PHYS's open step |
| ENERGY-INV (exact-rule real invariant, planned in parallel) | If a real additive E exists, D1 applies to its homogeneous part with the same k. LAT-EXP states D1 for any conserved additive per-site density and does not wait | Two-way statement of scope; no dependency |
| Q-P3 / W1-0 (rounded rule; planning-only, #873 c.7123396974) | As ENERGY-INV, for the rounded rule | No dependency |
| SUBSTATE-1 (#1014; approved plan `3c1cc1be`) | D8 as a geometric ratio only. SUBSTATE-1's distinction of cardinality, capacity and boundary entropy is respected, and no capacity reading is made here | Offered output; no dependency |
| H-BD derive record (on `main`) | Its lattice-unit numbers use a fixed ε_lat (Δt = ε_lat/c). They are listed in the consumer inventory (§6) | Inventory only |

A dependency arises only if a node cannot be labelled without another unit's result. It is then UNDECIDED{that result} and reported, not awaited.

## 10. Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Authority: independent plan acceptance; owner execution approval and a lane; OQ-1 answered | CK-A, S1: owner records quoted with author and time |
| Plan frozen; re-pin | CK-B, S2: accepted commit and the SHA-256 of PLAN and EVIDENCE recorded; cited lines compared with D; a changed line triggers amendment and re-review |
| Sources read before first use | CK-C, S2: each literature entry read first-hand at the level stated, committed strictly before the first commit that uses it |
| Controls and D-IMP green before labels | CK-D, S3: a separate earlier commit, checked by ancestry |
| Order of work | S4 in the order Q-L6, Q-L3, Q-L4, Q-L5, then the criteria of §4 per alternative, then §6 |
| Plan unchanged; exclusions respected; no adoption | CK-E, S5: plan diff empty; every node with LE-G, E3 or mechanism contact labelled SCOPE-BLOCKED; no adoption text; headlines (ii)–(iii) routed to the owner |
| Off-`main` trace | CK-F, S5 and before landing: EVIDENCE §4 rerun |
| Independent review | CK-G, S6: non-author result review; owner acceptance at S7 |

**Stages.** S0 plan acceptance; S1 execution approval; S2 re-pin and sources; S3 controls; S4 analysis; S5 verdict; S6 result review; S7 owner acceptance. A checkpoint not met in form is recorded as unmet. A substitute check needs owner approval (§A.41).

**Stop rule.** Execution stops when:
- every alternative has a label under each applicable criterion and an overall label;
- Q-L1 has a headline;
- each D-row has a Q-L2 label;
- the productivity test has been applied.

It stops earlier, and reports to the owner, on any of:
- a failed control or D-IMP countercontrol (VOID);
- a provenance anomaly (§A.26);
- a node needing LE-G, E3 or a coupling mechanism;
- a step that would need computation beyond hand algebra;
- a finding that the three alternatives do not exhaust the cases needed to answer Q-R2(a).

**Feasibility, stated in advance (expectations, not results).**
- Q-L6 is expected to be decisive. With the rule fixed, LE-C reproduces a growing separation-to-ℓ_b ratio only if the rule or the state changes. Any such exclusion rests on A2, (xiii) and (xvi), so it takes label 4 or 5, not 3.
- Q-L3 is expected to end UNDECIDED, since the calibration is stated on exact de Sitter and its FLRW extension is open (GR:56).
- Q-L4 is expected to show that center independence fixes translation invariance of the rule but not the uniformity of a per-site stress. The regularity question is open, and K-NU suggests it may bear on λ′g on exact de Sitter.
- Q-L5 is expected to bear on LE-F through D5, at most at label 4.
- The headline is expected to be UNDECIDED, CONDITIONAL-SELECTION or POSIT-TENSION. SELECTED-BY-PRINCIPLE is not expected.

## 11. Roles

- **Writer.** The designated plan writer of lane 8 (LAT-EXP). The owner designates the execution writer at S1.
- **Plan review.** One independent non-author review of rev0, now answered, and one delta review of rev1. Then owner execution approval.
- **Result review.** One independent non-author review at S6. It hand-checks every derivation labelled as written here and not yet independently checked.
- **Cycles.** One review and at most one delta review per stage, unless a failed check shows a defect.

## 12. Trace and owner questions

**Trace.** See EVIDENCE §4. GRAV-PHYS's results are restated here and re-derived as controls (§5), and the 𝓘 categories are defined in §5. No plan statement rests on content held only off `main`.

**Owner questions.**
- **OQ-1.** How does the #1169 restriction apply to LAT-EXP's execution?
  - **Precedent.** The owner granted GRAV-PHYS a scoped lift "for GRAV-PHYS only" (#873 c.7285834372), confirmed it at execution approval (#914 c.7286622061: "The scoped #1169 lift is confirmed."), and reaffirmed the general restriction when authorizing this unit (#873 c.7287260174).
  - **Option (a).** LAT-EXP falls outside the restriction, as an identification question that derives no gravitational mechanism. Every leg that needs a gravitational response is SCOPE-BLOCKED (§8).
  - **Option (b).** A scoped lift for LAT-EXP only, on the GRAV-PHYS pattern. It would unblock the PPN route of P-PF and the free-fall leg.
  - **Default proposed:** (a), confirmed at execution approval.
- **OQ-2.** Is the epoch dependence of the ε calibration (Q-L3) in LAT-EXP's scope, to the extent of asking what the corpus fixes once Q-L6 has named the ratio? GRAV-PHYS recorded it as downstream and not pursued. Default: yes, read-only, with no derivation of the FLRW calibration.
- **OQ-3.** Is a variant beyond the three alternatives, such as an LE-C/LE-N hybrid from Q-L6, recorded only? Default: recorded only, and analysed only with owner approval.
- **OQ-4.** Is execution paper-only, with no computation? Default: yes.
- **OQ-5.** Home: `verification/programmes/gravity/lat-exp-873-20261130/` on `research/lat-exp-873-20261130` (draft PR #1687).
