# GRAV-SRC: physical source and coupling principles for vacuum-offset decoupling (#873)

**Status.** Draft plan for independent review. Paper only. Adopts no premise, evaluates no class, issues no G3 label, changes no record or manuscript. Freezing needs the owner's approval (§A.50 item 5).

**Owner decision** (`amaybaum`, 2026-12-05, recorded at #914 comment 7446188258): "Gravity: independently justified physical source and coupling principles, with G3-C remaining gated." "No new physical premises are adopted. Conditional characterizations must not be promoted to unconditional derivations." The relayed instruction asks for general conditions relating physical energy, causal structure and effective geometry, without a microscopic model.

**Goal link (§A.47).** #873 (G3, gravitational coupling and vacuum-energy decoupling). The plan decides whether named, independently motivated source and coupling conditions imply, by derivation, both universal gravitation of physical energy differences and non-gravitation of an arbitrary emergent offset. It decides no OI model and no G3 label.

**Inputs.** GR §1 (iii), §6, §8.3; ch07 §7.7; G3-COUPLING-FEASIBILITY (G3-CF); the g3-scope REPORT; the g3-abc records (PLAN rev4, CRITERIA-REV1, B1-B2-RESULT, Q2R-STRUCT-RESULT, C-EMG-SCREEN-PREREG).

***

## 1. Target conditional theorem

**T.** If a source satisfies P and the coupling satisfies K, then (A) and (B).

**(A) Universal gravitation of physical differences.** For complete stationary preparations X, X₀ (supports, reservoirs and emitted energy included, as in G3-CF), on the common-metric weak-field branch:
- A1: the far-field monopole difference is ΔE/c², ΔE the total rest-energy difference, with binding energy and its sign included (K-BIND);
- A2: configuration-dependent zero-point differences, the Casimir interaction energy between plates at two separations, contribute with the same coefficient as any other energy (K-REL-C);
- A3: the coefficient is composition-independent: passive, active and inertial mass agree for every admissible preparation;
- A4: a shift applied to one region or one preparation only changes the response (K-LOC).

*Check.* Derivation from P and K in the test-source limit, compared with G3-CF and with §2's data.

**(B) Non-gravitation of an arbitrary emergent offset.** Let Ω_eff → Ω_eff + C·1 on every visible region, in both forms the corpus admits: a global constant per region and the uniform per-site form λN (continuum ρ_C g_μν). With the coupling law's own parameters and the physical boundary or initial data held fixed, the response is the same for every C.

*Check.* Invariance is derived with the law's parameters fixed in advance; invariance obtained by re-choosing a parameter or reference per C fails (ZERO-CHOICE). The observed Λ is outside T.

(A) and (B) are derived separately, each listing the P and K items it uses.

## 2. Candidate source principles (named hypotheses, status: proposed, not adopted)

Each fixes the energy origin below the emergent description, since the emergent data fix the Hamiltonian only up to an origin (GR §1 (iii)), and none is defined as `a_*` Ω_eff (C-EMG cap; CRITERIA-REV1 §1).

| ID | Statement | Independent motivation | Independent consequence (stated in advance) |
| --- | --- | --- | --- |
| P-CONS | The source is a real density on complete configurations with an exact local current | The Bianchi identity requires a conserved source | Interface balance fixes the stresses carrying reaction forces; source fixed up to λN and coboundaries (G-REF, AW-B3) |
| P-PART | The source of a complete configuration depends on no partition and no gauge parameter of the marginalization | An isolated system's gravitating mass is observer-independent; the emergent origin is partition-relative (GR §1 (ii), §8.3) | Additivity of gravitating mass under nested partitions (GR App. A) |
| P-EXCH | Source differences between preparations equal the energy exchangeable with an external system in transforming one into the other | Every non-gravitational energy measurement is an exchange measurement (work, heat, emitted quanta) | A component that no process exchanges carries no difference; the energy released in a vacuum phase transition (latent heat) is exchangeable and must gravitate |

**Data each must reproduce (§A.24, raw/direct).**
- Binding: nuclear mass defects against emitted photon energy (about 4×10⁻⁷).
- Equivalence principle: torsion-balance and MICROSCOPE bounds on η (about 10⁻¹⁵) for materials whose binding fractions differ by about 10⁻³; lunar laser ranging (self-energy); active-mass tests.
- Casimir: the force is measured; its gravitational mass is not, so A2 is checked against G3-CF's theoretical benchmark.

## 3. Candidate coupling principles (fixed without reference to the vacuum)

| ID | Statement | Motivation | Corpus relation |
| --- | --- | --- | --- |
| K-NULL | The source enters only through local null energy fluxes T(k,k) across causal horizons (Clausius form) | Causal structure: energy crossing a local horizon is heat; GR's thermodynamic inputs | Route R-A; C-OFF notes ρ_C g drops out. Its imports (𝓘1) become named conditions here; R-A stays closed as a native route |
| K-VOL | The field equations are invariant only under volume-preserving diffeomorphisms; the volume element is fixed by a counting measure | A discrete substratum supplies a counting measure of cells | Route R-E; conditional on the unowned site-count-to-volume map (LAT-EXP) |
| K-MIN | Minimal coupling to the conserved source, fixed law constants | Standard | Countercontrol |

Each K is stated before §1(B) is evaluated, and its statement contains no reference to vacuum, offsets, zero-point energy or Λ.

## 4. Circularity and fitting guards

- **G-1, fixed in advance.** P, K and their consequences are frozen with this plan and not revised after evaluation (§A.29).
- **G-2, not by definition.** A principle whose statement implies (B) without using a premise that (A) or its independent consequence also uses is rejected as assuming the conclusion. The record lists, per step of (B), the items used, and the reviewer checks this load-sharing.
- **G-3, independent consequence.** Each P and K carries the consequence named in §2–§3, outside the vacuum problem. A principle whose only derived consequence is (B) fails the Layer-0-style test (§A.29) and gets no THEOREM label.
- **G-4, C-EMG cap.** No source from `a_*` Ω_eff or validated by E-g; SEL is not discharged here.
- **G-5, threshold.** A dependence with no derived coefficient is not a gravitational coefficient or sign (owner decision, #1783 comment 7443138984).
- **G-6, productivity (§A.31).** K-NULL and K-VOL are known (Jacobson 1995; unimodular gravity, Henneaux–Teitelboim and Unruh 1989). Restating them is ELABORATING; NEW requires the source origin fixed below an emergent description with A2 and A4 derived.

**Countercontrols (run first, on paper).**

| Control | Object | Required outcome |
| --- | --- | --- |
| CC-Λ | K-MIN with a fixed law constant Λ_bare (GR with Λ) | (A) holds; (B) fails: the offset shifts Λ_eff. If the checking procedure passes (B) here, it is void |
| CC-BLIND | A response independent of the preparation (zero or constant source) | (B) holds trivially; A1–A3 fail (no Newtonian limit, no Casimir term) |
| CC-REST | Coupling to constituent rest masses only, binding excluded | A3 fails against the η bounds by many orders of magnitude |
| CC-REF | A reference subtracted separately for each comparison | (B) passes only by re-choice; classified ZERO-CHOICE, not pass |
| CC-ONE | A shift on one region only, under each K | Changes the response (A4) |

## 5. Stages

| Stage | Content | Decision rule | Stop / bounds |
| --- | --- | --- | --- |
| S0 | Corpus search (§A.19) for each P and K: g3-scope R-A to R-F, offset units, G3-CF, GRAV-PHYS C-REL and H-EQ, E3-VOL, LAT-EXP; literature check (audit Step 4) | Each candidate: DUPLICATE (cite, stop), CLOSED-ROUTE (named import becomes a condition) or NEW-SCOPE | One record; no candidate added after S0 |
| S1 | Formal statement of (A), (B), the P and K list and the countercontrols | Owner freeze (§A.50 item 5) | Nothing in S2–S4 before the freeze |
| S2 | Countercontrols | All required outcomes met, or the plan is VOID and stops | One record |
| S3 | Derivations, depth-first by pair: (P-CONS+P-PART+P-EXCH, K-NULL) first, then K-VOL; K-MIN only as control | Per pair, first match: VOID; CIRCULAR (G-2); NO-CONSEQUENCE (G-3); OVER-DECOUPLES (A fails); COUPLES ((B) fails); THEOREM [P, K named, conditional]; OPEN | At most 6 pairs; stop on the first THEOREM or after two pairs OPEN with the same named gap |
| S4 | Challenge (§A.29): for each THEOREM, the necessity of each P and K item, weaker alternatives, and the vacuum phase-transition case (latent heat under P-EXCH, against CC-Λ) | Each item: NECESSARY (counterexample without it), ELIMINABLE, or OPEN | One record |

**Resources.** One writer; one independent reviewer per stage, at most two cycles. No computation: a step needing it stops and goes to the owner. Evidence layer: paper derivation with model review; nothing is established (§A.46 item 1).

**Invariant → checkpoint (§A.41).**

| Property asserted | Checkpoint |
| --- | --- |
| P, K and independent consequences fixed before (B) is evaluated | S1 freeze commit precedes every S3 record; review |
| No vacuum reference in any P or K statement | S1 review |
| Countercontrols green before any pair | S2 record precedes S3 records |
| Load-sharing of (B)'s premises (G-2) | Per-step premise list in each S3 record; review |
| No source from `a_*` Ω_eff; SEL untouched; no G3 label | Review of each record against CRITERIA-REV1 §1 and PLAN rev4 §5 |
| Conditions carried into every conclusion | Review of S3 and S4 statements |

**Relation to G3-B and G3-C.** The plan states conditions and tests no OI class, so it is neither G3-B nor G3-C. G3-C stays gated: it runs only if some class reaches G3-B label 4 or 5 (PLAN rev4 §5), and none does (C-Q2R OPEN under R1; the others BLOCKED-BY-A). Un-gating would need, in one class, a G3-A candidate whose source meets the P items (SEL discharged or carried, C-EMG cap respected) and a G3-B coupling of label 4 or 5 meeting a K item. A THEOREM would then give G3-C's C1 its check; DECOUPLES would still need a natively derived reference. Restating GR §6.2's dissolution as conditional on named P and K would be a separate correction brought to the owner.

## 6. Accountability and deferrals

- **Accountable Issue:** #873.
- **Deferred, not touched:** #1112 (paused); the Q2R structure and clock work and B3 on C-Q2R (Q2R-STRUCT-RESULT stands); execution of the C-EMG physical-content screen (not authorized); lattice clocks and structure construction (supporting research, owner decision of 2026-12-05).
- **Owner questions:** whether K-VOL is admissible while the site-count-to-volume map is unowned; whether S4's phase-transition case is in scope.
