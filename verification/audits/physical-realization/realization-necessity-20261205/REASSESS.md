# Foundational, operational and microscopic OI: which realization requirements are necessary

**Standing.** Paper-only, model-written strategic audit; not independently reviewed. It establishes no claim and changes no status (§A.45 rule 1). Requested by the owner (`amaybaum`, 2026-12-05). The owner adopted its recommendation as a change of research priorities at #914 comment 7446188258; that decision is recorded there and confers no scientific status.

**Goal link (§A.47).** #914 (OI ↔ QM) and #873 (gravity): it decides which outstanding physical-realization requirements are necessary for stated claims, as against induced by the reconstruction strategy.

Paper-only reassessment for the owner. Sources were read at `origin/main` `c48e6c0d` (2026-12-05) and on the research branches named below. The local checkout (`bae02642`) predates the A5 retirement, so it was not used. Nothing below adopts a premise, changes a status or authorizes work. Rows marked *not traced* were not searched across the whole corpus (§A.19).

**Ledger state.** `papers/Main.md` §4.5: item (ii), finiteness (A1), is gone. Finite scope is now carried by each result that uses a finite representative (§1.2 Remark). Linearity A5 (vii) is a named conditional assumption (Main:370; #1049). The second-order form (xiii) is "a posit of the selected lattice model, not … an axiom of OI". Main already partly separates the levels.

## 1. Core claims

| Claim (source) | Status | Level | Needs a microscopic construction? |
|-|-|-|-|
| S ⇔ D ⇔ Q_fb, finite-horizon law (Main abstract, §3.4; kernel `finite_horizon_equivalence`) | proved | foundational | no: holds for every finite-horizon law |
| (C4) ⇔ accessible conditional memory; readback lemma; C1/C3 necessity (Main §2.3, §3.4) | proved | foundational | no |
| Born form exhibited, exponent not selected (Main:20, §3.1) | open (#914 row 1e) | foundational | no |
| Operational completion: five conditions ⇔ exact finite QM; bare OI does not select QM (`GR.md` §3.3; `verification/README.md`, flagship; `oi_alone_not_qm`) | proved, kernel | operational | no; the conditions are principles, not constructions |
| Causal cones for finite read sets (Main §3.3) | proved | operational, relative to site factorization (viii) | no rule-specific construction |
| CHSH ≤ 2 for local wings (Main §3.3) | proved | microscopic: nearest-neighbour cubic update plus (xiv) | yes. The bound I_ont ≥ 0.0309 is model-independent |
| Observer exclusion from fast-mixing regions (Main §4.6) | conditional on (IL), typicality | operational | finite representative |
| ħ, ε, the 1/4 coefficient (GR Tier 1) | conditional on H-count, H-slope, horizon conditions | operational, "universality-class" (GR §1) | no |
| Vacuum-energy distinction (GR §6; ch07 §7.7) | descriptive level established; dynamical decoupling conditional on G3 | descriptive level: operational; dynamical: needs a coupling | dynamical form: yes, a pre-trace-out source |
| Gauge 3⊕2⊕1, SM retrodictions (SM; ch19 table) | conditional (H-link, H-cust, H-χ′, H-spin′) | microscopic: cubic lattice (x), (xiii) | yes |
| Lorentz invariance, MM, native universal computation | Main:428 states only that the physical c is not derived. MM and native universality appear in no paper (MM: grepped `papers/*.md`, no hit; native universality: grepped, Computation.md reaches universality through materials, not the lattice) | — | research targets, not stated claims |

## 2. Requirements table

| Requirement | Claim served | Class | Reason | Where |
|-|-|-|-|-|
| Probability-law selection on the lattice: C1 cycle census, typical trajectories, posit (iv), M1–M6 | Born exponent selected (1e) | **S**, with a **C** core | No stated claim needs it. The weakest guard: the weights must be fixed by a criterion stated in advance that does not refer to quantum statistics. A tunable preparation law fails, as QR-LAW's blind control showed by being solved backwards from cos²(π/8) | `bs-c1-1059-20261205` c1/RESULT.md; QR-LAW-RESULT §5, §8; ch18 §18.2 (mechanism proposal) |
| Native physical preload or preparation law | the same | **C** | Stipulating the initial pair "would supply the very resource admission asks to trace". The guard requires only that the law is sourced; it does not require a lattice apparatus | physical-law-selection RESULT; #1059 |
| Native preparation, recorder and reader (O-INS, O-RDY, O-SET, O-REC, O-ACC) | OI → QM, F2 (#914 rows 17c, 20, 21) | **C**, not N in its full form | Operational QM is proved equivalent to principles that include a sourced non-classical resource (a quarter phase, Lie-rank richness). Assuming these principles assumes quantum capability. The weakest non-circular requirement is #914 §4: an extension E in OI's own terms that sources one operation outside both invariants, with an independent consequence. A full microscopic apparatus is one strategy for meeting it | #914 §1, §2, §4 |
| Observation map (Obs, μ) | every sourcing argument | **N** | Without a fixed interface no sourcing claim has an object (`ensemble_underdetermined`) | #914 row 14 |
| Moving four-site oscillator, launch, rest/moving standard | MM, SR (not a stated claim) | **S** | An operational route exists: the same emergent dispersion governs every rod and clock. That route needs a common-dynamics condition, and its sourcing is open (Main:428; ch19 §19.3.7) | #1597; localized-standard RESULT |
| Localized structures, bound pairs, codes, collisions | clocks for G3-B B3; NATIVE-UNIV | **S** | No stated claim uses them. Universality in Computation.md runs through materials | #1461; structures S1S2/S3 RESULTs |
| Native real conserved energy (E-a) and SEL | G3-A, the dynamical vacuum claim | **N**, with a **C** component | Emergent data fix H only up to an energy origin (GR §1, prereq. (iii)), which is the vacuum offset. The dynamical claim couples to "the complete pre-trace-out configurations" (ch07 §7.7). Defining energy as a_*Ω_eff and coupling to it would choose the offset: the C-EMG cap guards against this. The source need not be the lattice's E, but it must lie below the emergent description | CRITERIA-REV1 §1; A2v-A3-RESULT |
| Physical clock, clock-rate response (B3) | G3-B | **S** | A clock-rate reading is one operationalization of coupling. A covariant field equation with an independent source map would serve the claim as stated | B1-B2-RESULT §4–§5 |
| Coupling law that decouples the zero-point offset (G3-C) | dissolution of the cosmological-constant problem | **N** + **C** | The claim as stated needs it. Guard: the law must be fixed before the vacuum is examined, and must still source Casimir-type differences and ordinary matter universally. A law that only ignores offsets assumes the conclusion | GR §6.2; PLAN rev4; #873 |
| Arrow of time | "derived vs inherited" | consistency defect, not a realization requirement | Cross-document disagreement (Substratum §5.4); the annealer units are laboratory models | #1112 |

## 3. Model limitations and framework limitations (no-go scope)

**Model-specific only:**
- the C1 census: instances only, with no discrimination from generic local rules, and a size artifact at d = 3, L = 2;
- Q5 DEEP-DEPENDENT for R_q;
- the launch failures (RZ, two feeds, ticks 0–8);
- S1–S3, the W1 collision, the two-tick and one-site code exclusions (rounded rule);
- G3 OPEN labels per class, and the Q2R flip-pair obstruction (a comparative model);
- NATIVE-PADIC-1 (α = 1 reference step).

None bears on observational incompleteness.

**Framework-bearing, at the stated scope:**
- `oi_alone_not_qm` and five-way minimality: bare OI does not select QM;
- the frozen-sourcing ceilings (rows 8, 9). These hold on every carrier, and `obsTheory_rule_independent` holds for any rule, but only for the **present configuration-level interface**. F1 is retired for that architecture, not for extensions (#914 §1);
- the Born exponent is not selected by representability;
- coherence does not select the relative evolution (Main §3.4);
- the energy origin is unfixed by transition data;
- no exact qubit theory exists on one fixed finite carrier (Main:560). This covers finite representatives only.

## 4. What the separation would change

**Could stand now (foundational or operational):** S⇔D⇔Q_fb; readback and C1/C3/C4; the operational-completion characterization, stated as a classification and not as a derivation; causal cones; the I_ont bound; GR Tier 1 under its named conditions; the descriptive vacuum-energy distinction. Main and GR's tier framing already state most of these this way.

**Would need re-stating with explicit conditions:**
- "QM emerges for embedded observers": conditional on the three substantive principles, flagged as not sourced;
- the dynamical vacuum dissolution: conditional on a named coupling and source principle;
- Lorentz invariance: conditional on a common-dynamics condition;
- Born selection: through operational QM (Gleason-type), and so inheriting the same principles.

**Would become a separate constructive programme:** #1597, #1461, structure formation, the C1/BORN-SEL lattice measure work, the B3 clocks, the Bell-adjacency route H-Bell, and the SM sector. The SM retrodictions are the most predictive content and are microscopic. Lowering the priority of this level lowers the priority of OI's main empirical contact.

**New premises the separation would need (§A.29; flagged, not adopted):**
- adopting implementation locality and elementary transition richness, or E, as OI principles. These are §A.50 item 6 decisions, and they carry the circularity risk of row 2;
- a gravitational source principle that fixes the energy origin;
- a common-dynamics, or universal-cone, condition;
- a definition of the class of "possible underlying realities" over which foundational claims quantify. Main's present theorems quantify over finite-horizon laws, so a wider class would be new.

## 5. Risks

- **Circularity.** At the operational level the operational-completion principles can import quantum capability. A coupling chosen at that level can import vacuum non-gravitation. The guards in §2 must survive the separation.
- **Contact with prediction.** Operational statements that hold "in any realization meeting the conditions" make no solution-specific predictions: no Tier 3 quantities, no late-time Born correlations encoding φ, no SM values.
- **Representing is not deriving.** The operational-completion theorem classifies OI-compatible completions. Restating it as "OI yields QM" would fail §A.29's research-target test.
- **Adjustable conditions.** A condition such as a free preparation law, a free coupling or a tunable interface Θ can be fitted to any outcome. The QR-LAW blind control, the SEL route (b) pre-registration and #914 §4's rejection clause are the existing guards. Each condition introduced by the separation needs an equivalent guard fixed in advance.
