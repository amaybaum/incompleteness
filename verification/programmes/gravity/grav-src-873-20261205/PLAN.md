# GRAV-SRC: physical source and coupling principles for vacuum-offset decoupling (#873)

**Status.** Draft plan, rev1, answering the independent review of rev0 at `17b423fd` (REVISE). Paper only. It adopts no premise, evaluates no class, issues no G3 label, and changes no record or manuscript. Freezing it needs the owner's approval (§A.50 item 5). Execution is authorized by #914 comment 7447093116 (`amaybaum`, 2026-12-05T22:50:01Z), from the freeze commit recorded on PR #1788.

**Owner decision** (`amaybaum`, 2026-12-05T21:57:44Z, recorded at #914 comment 7446188258): "Gravity: independently justified physical source and coupling principles, with G3-C remaining gated." "No new physical premises are adopted. Conditional characterizations must not be promoted to unconditional derivations." The owner's further instruction for this plan was relayed to the writer and is not quoted here. One criterion is carried from it: the physical justification of P and K is required separately, and a CONDITIONAL-THEOREM does not by itself establish the dissolution.

**Goal link (§A.47).** #873 (G3, gravitational coupling and vacuum-energy decoupling). The plan decides whether named, independently motivated source and coupling conditions imply, by derivation, both universal gravitation of physical energy, including homogeneous energy, and non-gravitation of an arbitrary emergent offset. It decides no OI model and no G3 label.

**Inputs.** GR §1 (ii)–(iii), §6, §8.3, App. A; ch07 §7.7; G3-COUPLING-FEASIBILITY (G3-CF); the g3-scope PLAN and REPORT; the g3-abc records (PLAN rev4, CRITERIA-REV1, B1-B2-RESULT, Q2R-STRUCT-RESULT, C-EMG-SCREEN-PREREG).

***

## 1. Target conditional theorem

**T.** If a source satisfies P and the coupling satisfies K, then (A) and (B).

**Correspondence rule Γ.** S1 states one rule Γ from complete preparations, with their emergent data, to sources. The same Γ is used for (A) and for (B).

**Admissible preparation.** A stationary state of one complete system under one description, of finite total energy. The system includes its matter, supports, reservoirs, emitted energy and fields.

**(A) Universal gravitation of physical energy.** On the common-metric weak-field branch:
- **A1.** The far-field monopole difference between admissible preparations X and X₀ is ΔE/c². ΔE is the total rest-energy difference, with binding energy and its sign included (K-BIND).
- **A2.** Configuration-dependent zero-point differences enter with the same coefficient as any other energy (K-REL-C). The test case is the Casimir interaction energy of plates at two separations, with the preparations states of one complete system: plates, supports and field included, under one description.
- **A3.** The coefficient does not depend on composition: passive, active and inertial mass agree for every admissible preparation.
- **A4.** A shift applied to one region or one preparation only, realized as a conserved completion, changes the response (K-LOC). The preparations are states of one complete system under one description.
- **A5.** Homogeneous physical energy density gravitates with the same coefficient. This covers radiation and matter that can be exchanged, and the change of vacuum energy density in a phase transition. Sources: GR §8.3, "the gravitational response to energy released in electroweak or QCD transitions"; g3-scope 𝓠.

*Check.* Each clause is derived from P, K and Γ, compared with the benchmarks of §2 and checked against §2's data.

**(B) Non-gravitation of an arbitrary emergent offset.** The offset is Ω_eff → Ω_eff + C·1. The offset is taken in both forms: an arbitrary constant added to each region's emergent Hamiltonian, chosen independently for each region and description (GR §6.2; App. A, Cor. A.3), and the per-site form λN (continuum ρ_C g_μν), its additive special case. (B) states that Γ(Ω_eff + C·1) = Γ(Ω_eff), and that the response is the same for every such offset. The per-region constant is not additive under nested partitions, which is why Γ must ignore it.

**ZERO-CHOICE.**
- *Definition.* Invariance is ZERO-CHOICE when it depends on a reference preparation, reference source or constant that is supplied, chosen or re-chosen, rather than fixed by a P or K item stated in S1 (PLAN rev4, G3-C rule 3; g3-scope C-OFF).
- *Integration constants.* S1 classifies every integration constant of the field equations before evaluation, either as a law constant or as initial data. Each is identified by a quantity defined independently of C.
- *Re-identified constants.* Invariance that holds only because an integration constant is re-identified for each C is ZERO-CHOICE.
- *Λ as a free integration constant.* A (B) obtained this way is reported as "offset absorbed into an undetermined constant (g3-scope R1)". It does not bear on the value of Λ.

**Scope of Λ.** The observed Λ is outside T. A CONDITIONAL-THEOREM leaves Λ_eff undetermined. It bears on the stability of Λ against emergent offsets, not on its value.

## 2. Candidate source principles (named hypotheses, proposed, not adopted)

No source is defined as `a_*` Ω_eff (C-EMG cap; CRITERIA-REV1 §1). Applying any P or K item to OI engages §A.29's Layer-0 test itself, with the results it preserves.

**P-CONS**
- *Statement.* A conserved, symmetric energy-momentum source on complete configurations: densities and currents of both energy and momentum.
- *Independent motivation.* Observed local conservation of energy and momentum, and force balance at interfaces. This motivation does not depend on any K.
- *Consequence, stated in advance.* The Casimir force on a plate equals the jump in the source's stress across the plate; this is checked against the measured force. The source is fixed only up to λN, coboundaries and improvement terms (∂∂ − η□)f (G3-CF; B1-B2 AW-B3).
- *Relation to OI.* It is unmet in the cases on record:
  - class P of the exact linear rule (MOD-Q-ONLY);
  - G3-W1's 47 rounded classes, where only λN is conserved (WIP);
  - the bond total of C-Q2R, which has no momentum at degree ≤ 2 (B1-B2 Lemma B2-P).

**P-PART**
- *Statement.* The source of a complete configuration is the same functional of that configuration for every partition of it.
- *Independent motivation.* The gravitating mass of an isolated system is the same for every observer. Under GR §1 (ii) the emergent description is relative to the partition.
- *Consequence, stated in advance.* For every nesting of partitions, the source of a composite equals the sources of its parts plus their interaction terms. If S3 shows that this reduces to A1, the item is NO-CONSEQUENCE.

**P-EXCH-ng**
- *Statement.* Source differences equal the energy exchangeable through non-gravitational interactions.
- *Independent motivation.* Every non-gravitational energy measurement is an exchange measurement.
- *Consequence, stated in advance.* Gravitational binding energy carries no source. This is confronted with the lunar-laser-ranging bounds below. A sector coupled only gravitationally would not gravitate; this is confronted with lensing data, read under GR §7.3.

**P-EXCH-all.** The variant that counts gravitational exchange. It is recorded now as CIRCULAR and is not derived from.

**Data each P+K pair must reproduce (§A.24).** S0 confirms each figure from its source text.

*Raw/direct:*
- **Mass–energy (inertial benchmark).** Rainville et al. 2005, 4×10⁻⁷.
- **Composition dependence, η.**
  - Torsion balances (Eöt-Wash; Be–Ti, Be–Al): η ≈ 10⁻¹³.
  - MICROSCOPE (Ti–Pt, 2022): η ≈ 10⁻¹⁵.
- **Gravitational self-energy (lunar laser ranging).**
  - Nordtvedt parameter: η_N ≈ 10⁻⁴.
  - Earth–Moon difference in M_G/M_I: 10⁻¹³ to 10⁻¹⁴.
- **Active mass.**
  - Kreuzer 1968: about 5×10⁻⁵.
  - Bartlett and van Buren 1986: about 4×10⁻¹².
  - 2023 LLR reanalysis: about 10⁻¹⁴.
- **Casimir force.** Measured.

*Inferred:*
- **Gravitational mass of Casimir energy.** Not measured; no result yet, including from the Archimedes experiment. A2 is checked against Fulling et al. 2007 and Milton et al. G3-CF serves only as a statement of the comparison (§A.46 item 7).
- **Loop and zero-point contributions to nuclear and atomic masses.** η data constrain how these gravitate. The raw datum is η; the loop fraction depends on the model.
- **A5.** The expansion rate during big-bang nucleosynthesis and the CMB constraint on N_eff, compared at the level the pipeline measured.

## 3. Candidate coupling principles (fixed without reference to the vacuum)

**K-NULL**
- *Statement.* The source enters only through local null energy fluxes T(k,k) across causal horizons, in Clausius form.
- *Consequence and preserved results.* Einstein's equations up to one integration constant, and with it every GR test that does not involve Λ. With P-CONS, Λ_eff is constant: a w ≠ −1 measured without exchange with matter refutes the pair. Compatibility with GR §7.1's running-vacuum reading is checked.
- *Corpus relation.* Route R-A. Its import 𝓘1 becomes a named condition here, and R-A stays closed as a native route.

**K-VOL**
- *Statement.* The field equations are invariant only under volume-preserving diffeomorphisms, with the volume element fixed by a counting measure.
- *Consequence and preserved results.* The same as K-NULL. Without P-CONS, Λ_eff follows non-conservation (Josset, Perez and Sudarsky 2017); this is stated and checked.
- *Corpus relation.* Route R-E. Its import 𝓘1, the unimodular constraint, becomes a named condition, and R-E stays closed as a native route (g3-scope REPORT §5). The variant with a global 4-volume and sequestering (Kaloper and Padilla 2014) is excluded, since it bears on the retired posit A1 (#1477). The site-count-to-volume map has no owner (LAT-EXP). Admitted only as a comparison or conditional route (owner, #914 comment 7447093116); a CONDITIONAL-THEOREM through K-VOL is a conditional result, never a derivation from OI.

**K-MIN**
- *Statement.* Minimal coupling with fixed law constants.
- *Consequence and preserved results.* GR.
- *Corpus relation.* Used only as a countercontrol.

## 4. Circularity and fitting guards

- **G-1, fixed in advance.** P, K, Γ's form and each item's consequences are frozen with this plan. S0 and S1 add no candidate, and the S1 list equals this list.
- **G-2, clause level.** S1 splits each P and K into atomic clauses. A clause used in a step of (B) must also be used in deriving (A) or the item's independent consequence. A clause whose only use is (B), or that states invariance under the emergent origin, is rejected as CIRCULAR.
- **G-3, independent consequence.** Each item's stated consequence is derived in S3. An item whose only derived consequence is (B) is NO-CONSEQUENCE and gets no CONDITIONAL-THEOREM.
- **G-4, C-EMG cap.** No source comes from `a_*` Ω_eff or is validated by E-g. SEL is not discharged here.
- **G-5, threshold.** A dependence without a derived coefficient is not a gravitational coefficient or sign (owner, #1783 comment 7443138984).
- **G-6, productivity (§A.31).** A (B) obtained through K-NULL or K-VOL alone is ELABORATING. Neither K-NULL nor K-VOL counts as a derivation from OI merely because it removes an arbitrary offset (owner, #914 comment 7447093116). The prior art is:
  - Jacobson 1995;
  - Padmanabhan's variational principle based on T(k,k), which is immune to bulk vacuum shifts;
  - Henneaux and Teitelboim 1989, and Unruh 1989;
  - Weinberg 1989, §VII;
  - Ellis et al. 2011;
  - Padilla and Saltas 2015, on the disputed radiative stability;
  - Kaloper and Padilla 2014;
  - Josset, Perez and Sudarsky 2017.

  NEW requires A2, A4 and A5 derived through one Γ from a source origin fixed below the emergent description.

**Countercontrols.**

| Control | Object | Required outcome |
| --- | --- | --- |
| CC-Λ | K-MIN with a fixed law constant Λ_bare | (A) holds; (B) fails |
| CC-FIAT | G3-CF's construction, with X₀, T^ref and Λ_* fixed by fiat | (A) and (B) hold, with (B) classed ZERO-CHOICE. A pass voids the procedure |
| CC-FILTER | A law that subtracts the mean of the source | (B) passes and A5 fails: OVER-DECOUPLES |
| CC-BLIND | A response independent of the preparation | A1–A3 fail |
| CC-REST | Coupling to the rest masses of the constituents (nucleons and electrons), binding excluded | A3 fails against the η bounds |
| CC-REF | A reference re-chosen for each comparison | ZERO-CHOICE |
| CC-ONE | Under K-MIN only: a one-region shift realized as a conserved completion, such as a cavity whose walls carry the exchange stresses | The response changes |

## 5. Stages

The plan's freeze precedes S0.

| Stage | Content | Decision rule | Stop and bounds |
| --- | --- | --- | --- |
| S0 | Corpus search (§A.19) and literature check (audit Step 4) for each item; confirm §2's figures | Per item: DUPLICATE (a derivation of (A) and (B) from this item already exists), CLOSED-ROUTE (the import becomes a condition) or NEW-SCOPE | One record; no candidate added |
| S1+S2 | One record. S1: formal (A), (B), Γ, the clause split, the integration-constant classes. S2: the countercontrols | S1 is frozen by the owner; then every countercontrol must meet its required outcome, otherwise VOID and stop | Nothing in S3 before both |
| S3 | Derivations, depth-first. Pairs (P-set, K) for K in {K-NULL, K-VOL}, P-set in {P-CONS+P-PART, P-CONS+P-PART+P-EXCH-ng}: at most 4. A4 is tested here for each pair | Per pair, first match: VOID; CIRCULAR (G-2); NO-CONSEQUENCE (G-3); OVER-DECOUPLES (A fails); COUPLES ((B) fails); ZERO-CHOICE; CONDITIONAL-THEOREM [paper derivation, model-reviewed; P, K named]; OPEN | Stop at the first CONDITIONAL-THEOREM, or after two pairs are OPEN with the same named gap |
| S4 | Challenge (§A.29) of each CONDITIONAL-THEOREM | Each P and K item, and each subset of the P items: NECESSARY (a counterexample without it), ELIMINABLE or OPEN | One record |

**Resources.** One writer, and one independent reviewer per stage with at most two cycles. If two cycles do not converge, the stage goes to the owner. No computation: a step that needs one stops and goes to the owner. The evidence layer is paper derivation with model review, and nothing is established (§A.46 item 1).

**Invariant → checkpoint (§A.41).**

| Property asserted | Checkpoint |
| --- | --- |
| Plan freeze precedes S0; S1 freeze precedes S2 and S3 | Commit order; review |
| S0 list = S1 list = this plan's list | S1 review |
| No vacuum reference in any P or K statement; integration constants classified | S1 review |
| Countercontrols meet their required outcomes before any pair | The S1+S2 record precedes the S3 records |
| Clause-level load-sharing (G-2); consequences derived (G-3); G-5 applied | Per-step clause list in each S3 record; review |
| Every (B) pass classed for ZERO-CHOICE | S3 review |
| At most 4 pairs and 2 review cycles; no computation | Stage records; review |
| No source from `a_*` Ω_eff; SEL untouched; no G3 label; deferrals untouched | Review of each record against CRITERIA-REV1 §1, PLAN rev4 and §6 |
| Conditions carried into every conclusion | S3 and S4 review |

**Relation to G3-B and G3-C.** The plan states conditions and tests no OI class, so it is neither G3-B nor G3-C. The gate is unchanged: G3-C runs only if some class reaches G3-B label 4 or 5 (PLAN rev4 §G3-C). This plan neither tightens nor loosens it. If a class reaches that label, a CONDITIONAL-THEOREM here would supply a conditional check for C1, applicable only if that class's source and coupling meet the named P and K items, which are then carried as conditions. DECOUPLES would still need a natively derived reference. Restating GR §6.2's dissolution as conditional on named P and K would be a separate correction brought to the owner.

## 6. Accountability and deferrals

- **Accountable Issue.** #873.
- **Deferred, not touched.**
  - #1112 (paused).
  - The Q2R structure and clock work, and B3 on C-Q2R. Q2R-STRUCT-RESULT stands.
  - Execution of the C-EMG physical-content screen. It is frozen at `7a67098b` (#1783 comment 7443673626) and not authorized to run.
  - Lattice clocks and structure construction.
- **Rulings that stand unchanged.** The R1 ruling for G3-B and C-every for A2(ii).
- A5 is retained (owner, #914 comment 7447093116).
