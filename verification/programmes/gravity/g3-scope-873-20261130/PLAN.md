# #873 G3 coupling target: scoping plan (rev4)

- **Stage.** rev3 and rev4 are the §3 re-pin amendment of the accepted plan (rev2 at `e4cf094d`), for
  independent review before any argument. No argument, derivation or computation has been made.
- **Revision.** rev1 applies the independent plan review of rev0 (verdict REVISE; rev0 at `4b7851da`),
  its required changes R1–R13 and nits N1–N6. RESPONSE.md maps each item to its change. rev2 applies
  the six non-blocking nits of the re-review of rev1 (verdict ACCEPT-WITH-NITS; rev1 at `3194788d`):
  rule 3's class condition, the scope of REFORMULATION-ONLY, the steelman replacement, productivity
  item (ii), the concurrency check and the τ_K row. Nothing else is changed. rev3 applies the re-pin
  clause of §3: the E3-VOL corrections landed on `main` (#1669, merge `1e9d28dc`) before execution
  started. It changes the pin, the E3 readings and the §3 table, records OQ-1 as closed and the
  concurrency check, and notes the bearing of Main's ledger items (xv) and (xvi) and of the amended
  §A.29 on the routes (§4) without deciding anything. rev4 answers the re-pin review of rev3 (verdict
  REVISE; rev3 at `d4b4403d`): E3-S is stated from `main` text and decision N only, the §3 table
  cells are stated as hypotheses, the §4 note on (xv), (xvi) and §A.29 is reduced to what routes may
  consume and the premise-status requirement, and the owner's conditions are quoted. RESPONSE.md maps
  each rev3 and rev4 edit to its cause.
- **Authorization.** Bounded planning only. Owner `amaybaum`, #873 comment 7275949448
  (2026-11-30T10:41:43Z), quoted in EVIDENCE.md §0: "Approved: bounded planning for G3 (#873) …
  Execution requires separate approval." and "Both plans require independent acceptance before
  execution. Respect the applicable concurrency limits and maintain separate branches and artifacts."
  Execution: owner `amaybaum`, 2026-11-30T14:00:15Z, recorded at #873 comment 7280724333 and #914
  comment 7280723092, quoted in EVIDENCE.md §0: "G3: Approve the scoped #1169 lift and execution under
  its accepted plan." The same instruction states: "Maintain independent reviews, physical
  justification requirements, preregistration integrity and separation between concurrent units.
  Share established results across investigations rather than duplicate work." and "Do not increase
  administrative or verification complexity merely because more investigations are running."
- **Pin.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c` (rev2: `73341899`). Evidence labels
  E1–E22, N1–N7 and the literature keys are those of EVIDENCE.md rev4. No line number cited in this plan
  or in EVIDENCE.md moved between the two pins (EVIDENCE §0).
- **Home and branch.** `verification/programmes/gravity/g3-scope-873-20261130/` on
  `research/g3-scope-873-20261130` (#873 c.7275949448; §A.36), with one guiding draft pull request
  linked to #873 (§A.43).

## Goal link (§A.47)

- **Item served.** The second part of the OI research target in AGENTS.md §A.29: whether the
  embedded-observer distinction explains how vacuum energy gravitates; and #873, the G3 coupling
  obligation (frozen ROADMAP L75, "the G3 map"), tier High (provisional) in #873's block.
- **What the work decides for it.** For the target statements T_r written for routes R-A to R-F at the
  pin: whether one of them is stated in OI-native terms such that its proof would yield at least one
  quantity not supplied as input and not adjustable to fit either outcome; or whether each is a
  reformulation of existing gravitational assumptions or otherwise non-predictive; or whether none can
  be written without importing them. The verdict concerns those statements, not every possible one.
- **Expected outcome.** The goal link names none. The writer's expectation is disclosed separately in
  §6 and plays no part in the rule.

## Which requirement the verdict addresses

Three questions are kept apart:
- **mathematical possibility**: whether a statement of the stated form can be written from OI-native
  objects and what its proof would entail;
- **physical selection**: whether nature's substratum, partition, reference sector or completion is
  the one the statement uses;
- **operational realization**: whether an embedded observer can prepare and measure the quantities.

The scoping unit addresses **mathematical possibility of formulation only**: it states and classifies
target statements. It proves none of them, selects no physical completion, and claims no operational
realization. A TARGET-STATED verdict means a target is well posed and predictive in form, not that it
holds.

## No new physical postulate

The unit adopts no premise, mechanism, selection principle or completion. External results (J95, J16,
CGM16, CKN99, Li04, CLPW23, EvEMU11, W89, KP14, ADGS04, PP14, F07, R05) are labelled [O] and used only
to classify statements and to supply controls. Hypotheses on `main` (H-count, H-slope, H-local-lift,
H-Hawking, Bisognano–Wichmann, W1-0, the A-KH completion and others) enter only as named conditions
with their status, never as adopted premises. A route that needs a new posit to be stated records that
need and stops (§7). No route's class may rest on its resemblance to the C-PRED control (§5).

## 1. The G3 target

**Disambiguation.** "G3" here is the #873 coupling obligation only (EVIDENCE §2), not Structure's
gauge-axis Level G3, Main's phase-locking condition (G3) or #1477's owner decision G3.

**The object that couples.** A gravitational source assigned to a complete preparation X (matter,
supports, reservoirs and the boundary sector, as in E8): a symmetric tensor S_μν[g; X] on a metric g,
or an equivalent local flux law across arbitrary local cuts, such that ∇^μ S_μν = 0 on the
preparation's equations of motion. The **full source** includes its reference part T^ref and the
constant Λ_* of E8, or their equivalent.

**What it couples to.** The curvature of g through a response law 𝓡[g] = 𝓢 whose form is part of
the target. Einstein's equation may appear as a conclusion; as a physical premise it is 𝓘1 (§2).

**Through which OI-native quantity: the vocabulary and the imports in its definitions.** The target
must name which item carries the source. Every item is traced through its definition on `main`, and
an item whose definition contains an 𝓘 item counts as that 𝓘 item.

| Item | Definition on `main` | 𝓘 items inside the definition |
|---|---|---|
| (S, φ), the lattice | Main §3; SM | None |
| The designated cosmological partition and trace-out | Uses "a supplied classical spacetime metric to define its causal partition" (GR:342, :346–:348) | The supplied metric is a kinematic input. It counts as 𝓘3 wherever T_r's output depends on that metric's dynamics, or on H as set by the Friedmann equation |
| Visible law T, its fixed-basis representation (E4) | Main §3.4 | None. Universal (C-UNIV) |
| Ω_eff modulo its offset (E1, E2) | Main §3.2; a frequency | None as a frequency. Its conversion to energy uses a_* = ħ: 𝓘2 if ħ is taken from the calibration, class E if ħ is taken as measured |
| τ_K = 2πc/κ | GR:62–:66, :78; κ of the supplied horizon, under H-spectrum or H-slope. κ is defined for a Killing horizon, here exact de Sitter (GR:56); off de Sitter its value is not fixed on `main` | No first law. The supplied horizon geometry (row 2) |
| β_E = ∂s_H/∂E | GR:58, :78; uses dE = c²κ dA/(8πG) | 𝓘2 |
| T_cl | GR:98–:100; uses the first law | 𝓘2 |
| ε, l_p relation, the framework's own G (ε = 2√σ l_p) | GR:78–:90, :699 | 𝓘2, through the calibration ħ = τ_K/β_E |
| s_H = σA/ε² | GR:58 (H-count) | 𝓘2 through ε, unless ε is fixed natively; A from the supplied metric (row 2) |
| A conserved local real energy of φ (W1-0) | Not available for the published rule in the tested classes (E9, E10) | None defined |
| Measured constants c, G, ħ, H₀ | Measurements | None. Class E inputs (§2) |

**The target, split in two.**
- **G3-a (decoupling).** For every pair of preparations, the native source satisfies
  S[g; X] − S[g; X₀] = ΔT[g; X, X₀] with the relative-energy properties of E8, **and the full source,
  including T^ref and Λ_*, is independent of C under Ω_eff → Ω_eff + C·1**; or the native rule that
  fixes the reference is independent of C. A construction that holds the reference fixed by fiat, as
  E8's supplied-tensor construction does, meets the difference clause trivially and does not meet G3-a,
  because GR:354's two completions differ precisely in whether the reference tracks C (checked by
  C-OFF).
- **G3-b (value).** The native construction fixes the constant sector, that is T^ref and Λ_* or their
  equivalent, and its response to a physical change of vacuum state, by a rule stated in advance from
  native objects, without supplying ρ_vac, Ω_Λ, Λ or the Friedmann scale.

**The R4 question restated.** A theorem counts as deriving how the classical source and the emergent
zero-point sector couple, without supplying ρ_vac, when it proves G3-a from native premises and either
proves G3-b or derives, from a stated construction rule, a native quantity Q_out of §2's list. G3-a
alone leaves Λ free, as in unimodular gravity (EvEMU11), and fixes no value; it is built to fix the
10^122 problem and so does not meet §A.29's independent-prediction requirement.

## 2. The PREDICTIVE / REFORMULATION test (preregistered)

Each candidate route r yields one target statement T_r, written and committed before it is classified
(I16), together with a **construction rule**: the definition of the source from vocabulary items of §1
and the steps by which a proof would reach Q_out.

**Physical premises, mathematical implications and measured constants.**
- A *physical premise* is an assumption about nature. Only physical premises can be imports.
- A *mathematical implication* (J95's Clausius-to-Einstein step, the closure, Lovelock and spin-2
  theorems of GR:162, the Raychaudhuri identity) is not an import when T_r establishes its hypotheses
  natively. When it does not, each unestablished hypothesis is recorded as the import.
- *Measured constants* (c, G, ħ, H₀) are class E inputs. They do not trigger 𝓘, and they are listed in
  the premise ledger as E.

**Import list 𝓘.** A physical premise of T_r, or a vocabulary item whose definition contains one
(§1 table), is an import if it is one of:
- 𝓘1: Einstein's field equations in any form (with Λ, trace-free, linearized) as a physical premise,
  or an unestablished hypothesis of an implication that yields them;
- 𝓘2: the horizon first law dE = c²κ dA/(8πG) used as dynamical input (E6; GR:98, :162), directly or
  through β_E, T_cl, ε, the framework's own G or s_H;
- 𝓘3: ρ_vac, Ω_Λ, Λ, the Friedmann equation as dynamics, or a supplied metric's dynamics;
- 𝓘4: an imported numerical factor or a fitted coefficient (the 1/6 of GR:470, ν, Li04's c, the B of
  GR:380);
- 𝓘5: holographic saturation (an energy density set equal to its holographic or CKN bound), the choice
  of the infrared length L, or c = 1 in a holographic dark-energy form, unless T_r derives it from
  native objects.

**Strip test.** Remove every 𝓘 premise and every vocabulary item whose definition contains one. The
strip flag of T_r is:
- **NATIVE** if what remains still states a curvature response for a source defined by the
  construction rule from the remaining vocabulary;
- **IMPORT-DEPENDENT** if it does not; the earliest import is recorded;
- **UNDECIDED** if whether an item's definition contains 𝓘 cannot be settled within scope (node A1 is
  the expected case); the step is named.

**Output list 𝓠.** Q_out must be one of: ρ_vac, or Ω_Λ at given H₀; w(z); the Type II coefficient ν
with sign and magnitude; the gravitational response to a change of vacuum state (GR:575); a
relative-energy source differing from the GR test-source result (E8); the laboratory completion
(a)–(c) of GR:352 with its coherence consequence; or another raw-direct observable. Under §A.24, an
inferred quantity is compared at the level the pipeline measured (BAO distance ratios, SN distance
moduli, the CMB acoustic scale, rotation velocities and baryonic masses, lensing deflections,
interferometric visibilities), never at the level of its ΛCDM summary.

**Criteria.**
- P1 (output): if proved, T_r fixes a named Q_out ∈ 𝓠.
- P2 (not input, not conjectured): Q_out is not among T_r's premises, directly or through an identity
  at every H (as ρ_s = ρ_crit, E11); it does not appear among the properties T_r conjectures for the
  source; it follows from the construction rule; and it is not merely the absence of the 10^122
  discrepancy (N5).
- P3 (hard to vary, §A.29; data-independent): the unit writes the variation family of T_r, meaning
  every member allowed by T_r's own premises (surface, temperature law on a non-Killing horizon,
  exchange law, spectral weighting, reference sector, laboratory completion, coefficient). P3 fails if
  any member gives a Q_out outside T_r's P4 band. P3 does not consult the observed value.
- P4 (exposure): T_r names a band of a §A.24 observable, at a stated precision, outside which it is
  contradicted.
- P5 (controls, per route): T_r meets the per-route criteria of C-OFF, C-UNIV, C-REL and C-NEWT (§5).
- R1: T_r restates Einstein's equations, Jacobson's derivation or an 𝓘 item in OI vocabulary with the
  same free constants.
- R2: T_r uses an 𝓘4 or 𝓘5 item.
- R3: Q_out equals an input up to a normalization identity.
- R4: P3 fails.
- R5: every load-bearing ingredient of T_r is common to all finite laws (C-UNIV per-route criterion
  fails).

**Classes (exhaustive and exclusive).** Applied in this order:
1. **REFORMULATION** if any of R1–R5 holds. R takes precedence over P.
2. **PREDICTIVE** if no R holds and P1–P5 all hold.
3. **UNDECIDED** if no R holds, some P item is not settled, and the step that would settle it is
   named and lies outside scope (a computation, a new posit, E3-VOL content).
4. **NON-PREDICTIVE** otherwise: no R holds and some P item fails as written (for example, no Q_out,
   or no P4 band).

**Bound on negative scope.** A REFORMULATION, NON-PREDICTIVE or IMPORT-DEPENDENT label holds for the
T_r written and its recorded alternatives (§7, steelman), at the pin.

## 3. E3-VOL stays open

Two readings are carried, and neither is adopted:
- **E3-C (cardinality):** E3, read as a Hilbert-space dimension cutoff, bounds the count of
  configurations, |C_V × C_B| ≤ e^{S_∂} (Sub:268(i); ch18:178, which states the bound conditional on
  that reading). The landed record E17 finds this reading in conflict with the lattice visible count,
  ln|C_V| ∼ 10^183 (Main:226) against A/4 ∼ 10^122, under ledger items (viii) and (xiii); decision N
  records the conflict as unresolved (E21). Ledger (viii) and (xiii) are themselves posits (§A.29), so
  the unit records the conflict as a condition and does not use it to discard E3-C.
- **E3-S (entropy):** E3 bounds the entropy of a bounded region above by a quantity of order its
  boundary area (Sub:82). appendix-c:106, which frames the bound "read as a dimension cutoff" on the
  visible sector and the boundary layer, gives at most e^{S_dS} effectively distinguishable states and
  states: "This is an entropy-based bound that holds under the physical assumptions of E3, not a count
  of microscopic configurations." Whether E3-S restricts any configuration of (S, φ) needs an
  admissibility criterion or probability law, which decision N records as open (E21).

**Status of E3 at the pin (E21).** E3 is a posit: the holographic-bound programmes motivate it and do
not establish it, and whether the visible sector is compatible with the bound is unresolved
(appendix-c:108; Sub:82; decision N, which privileges no count, entropy or admissibility reading).
GR:589 and SM:46 take the finiteness of C_B and of the boundary count from the counting hypothesis
H-count (GR §2.3), motivated by the bounds and not derived from them, so GR:589 is not an E3-C site at
this pin. E3 enters a T_r only as a named condition.

Every route row in the report has two columns, E3-C and E3-S. A route insensitive to the reading says
so and gives the reason. The overall verdict is computed under each reading. If the two differ, the
headline reads "split on E3-VOL" and gives both, preferring neither.

**Dependence hypothesis (decided in execution, not here).** The table below states what the writer
expects to examine. It is not E3-VOL content and does not fix any route's dependence; execution
replaces each cell by what the argument shows.

| Route | Hypothesis to be examined |
|---|---|
| R-A horizon thermodynamics (and the CosMIn variant) | η = σ/ε² is an entropy density, so the Clausius step can be stated under either reading. Both readings supply a bound, on configurations (E3-C) or on entropy (E3-S; whether it restricts any configuration of (S, φ) is open under decision N), which may bear on the zero-point sum entering δQ and on whether the 10^122 reading of GR:364 is a count or an entropy |
| R-B trace-out stress map | The source is built from configurations of φ; whether its zero-point sum is limited by a configuration count (E3-C, in unresolved conflict with ln\|C_V\| under (viii) and (xiii)) or by the entropy bound (E3-S); whether E3-S restricts any configuration of φ needs an admissibility criterion or probability law, which decision N records as open |
| R-C observer algebra | A finite maximal entropy of a type II₁-like algebra fits E3-S; E3-C would require a dimension cutoff on the region algebra, which Main:724 does not supply |
| R-D horizon attribution and IR–UV cutoff | Whether a horizon-scale cutoff on the zero-point sum is available under each reading (CKN99 is an energy bound; E3-S is an entropy bound); whether the cutoff applies to lattice modes or to distinguishable states, which may differ between the readings; and whether E3-S restricts lattice modes, which needs an admissibility criterion or probability law that decision N records as open |
| R-E global constraint (unimodular, sequestering) | The 4-volume functional is not a state count; dependence expected weak, to be checked |
| R-F discreteness fluctuations | Λ ∼ N^{-1/2} counts spacetime elements, so the count entering N may differ between the readings, and from the boundary count; whether E3-S supplies any count entering N is open under decision N |

**Named open input E3-VOL** is attached to every verdict as a condition. **If the E3-VOL correction**
planned under #914 c.7275947983 **lands on `main` before execution starts**, the unit re-pins to the
new `main` and amends this plan (E3 readings, this table, the pin and EVIDENCE line references) before
any argument, and the amendment goes to independent review. Applied in rev3: the corrections landed
(#1669, merge `1e9d28dc`; #1667, #1671 and #1672 on the same sites), and the unit is re-pinned to
`c5f36e50`.

## 4. Candidate routes

The route list is closed at R-A to R-F. A new route enters only by amendment before the argument.

**R-A. Horizon thermodynamics with OI's calibration (Jacobson type).**
- *Support on `main`.* SM:160 [P-main, conditional]: G_μν + Λg_μν = 8πG T_μν[1 + O(ε²κ²/c⁴)],
  conditional on the geometric construction, η = σ/ε², lattice Bisognano–Wichmann, H-Hawking and
  the G3 source coupling. GR §3.1 uses Jacobson's relation (E6).
- *Obstacles.*
  - Circularity (N2): β_E, T_cl, ε and the framework's own G contain 𝓘2 (§1 table). Node A1 decides
    whether η and the Unruh temperature can be fixed without 𝓘2; with ħ taken as measured, it is a
    class E input.
  - Λ is an integration constant (J95; N1): g_μν k^μ k^ν = 0 removes any ρ_C g_μν term, so the route
    can give G3-a and cannot give G3-b by itself. EvEMU11 is the continuum analogue.
  - The flux δQ = ∫T_μν k^μ dΣ^ν presupposes T_μν (E7 input (iii)): R-A needs R-B's map.
  - J16's entanglement-equilibrium version holds for conformal fields at first order and for
    nonconformal fields modulo a conjecture; CGM16 report holographic results for relevant
    operators of low conformal dimension that conflict with that conjecture. The emergent sector
    contains massive fields, so the conformal case does not cover it.
  - Bisognano–Wichmann on the lattice and H-Hawking are open (SM:160).
- *Variant: CosMIn (PP14).* Fixes the value of Λ through a cosmic-information postulate within the
  emergent-gravity paradigm. Its postulate is checked against 𝓘4 and 𝓘5 as a physical premise; it
  enters only as an alternative T_r for the steelman (§7).

**R-B. Trace-out stress-energy map.**
- *Support on `main`.* G3-CF [P-rec]: conditional continuum feasibility on a supplied covariant
  matter theory, with offset cancellation in ΔT at fixed reference and the binding, Casimir and
  common-offset controls (E8). G3-HOM [P-rec, EC]: exact de Sitter fixes coefficient 1 for every rule;
  W1-0 narrowed (E9). G3-W1 [EC]: no nontrivial conserved additive quantity in 47 classes of the
  published rule (E10). GR:342 states the proposal.
- *Obstacles.*
  - No native conserved local real energy is available for the published rule in the tested classes
    (E10), and a conserved density is fixed only up to a divergence (E9 node 1.3) or an improvement
    term (E8, (∂_μ∂_ν − η_μν□)f).
  - The reference sector T^ref, Λ_* is an input (E8), so E8 alone does not meet G3-a (§1).
  - G3-CF's field equation uses G_μν as input (𝓘1); the strip test may leave no curvature response.
  - W89 [O, background]: under its hypotheses (a local field theory with finitely many fields whose
    vacuum is translation invariant), an adjustment field cannot cancel the vacuum energy without fine
    tuning. The unit states whether T_r meets those hypotheses. A T_r outside them (for example nonlocal,
    or a global constraint) is not struck by W89; a T_r inside them is flagged. The hypotheses are
    confirmed from the source text before the flag is used.

**R-C. Observer-algebra route.**
- *Support on `main`.* None beyond the statement that it is open (E19): full matrix algebras on finite
  regions, a quasilocal C*-algebra with no state selected, no type II algebra, no relation to CLPW23,
  Maldacena's cancellation not computed (GR:366; Main:722–:724).
- *Obstacles.* CLPW23 work in QFT on a fixed de Sitter background with the gravitational constraint
  imposed, so de Sitter geometry and the constraint enter as inputs (𝓘1, 𝓘3). The renormalized
  entropy is defined up to a state-independent constant (Main:722) and gives no ρ_vac. A von Neumann
  closure and state selection from φ are not on `main`.

**R-D. Horizon attribution and IR–UV cutoff.**
- *Support on `main`.* GR §7.2 identity ρ_s = ρ_crit [EA] (E11); G3-HOM R1–R3 and the off-de-Sitter
  missing input (E9). G3-OFFDS is off `main` and used only for route choice (EVIDENCE §4).
- *Obstacles.* The identity holds at every H and fixes no w(z); the surface, the temperature on a
  non-Killing horizon and the exchange law are unselected; Li04's c, saturation and the choice of L are
  𝓘4 or 𝓘5 unless derived natively.

**R-E. Global constraint: unimodular gravity and sequestering (added, R9(a)).**
- *Support on `main`.* None. EvEMU11 and KP14 are [O].
- *Content.* A global or unimodular constraint fixes Λ through a spacetime average or an integration
  constant; KP14 sequester matter vacuum energy by making matter-sector scales functionals of the
  4-volume, which requires a universe finite in spacetime.
- *Obstacles.* The constraint or the 4-volume functional must be a native object of (S, φ) to avoid
  𝓘; total spacetime finiteness bears on the posit A1, which `main` has retired (#1477), and the unit
  records that relation without reintroducing A1; the value of Λ is then set by global history, which
  is checked under P3.

**R-F. Discreteness fluctuations: everpresent Λ (added, R9(b)).**
- *Support on `main`.* None. ADGS04 is [O].
- *Content.* With unimodular conjugacy between Λ and 4-volume and a random (Poisson) discreteness,
  Λ fluctuates with magnitude ∼ N^{-1/2} in Planck units, tracking the ambient density. It was an
  advance order-of-magnitude prediction from a discrete substratum.
- *Obstacles.* OI's lattice is regular and its dynamics deterministic, so the Poisson fluctuation
  that sets the magnitude has no stated native counterpart; the unimodular step is 𝓘1 unless native;
  the count N depends on E3-VOL (§3).

**At the re-pin: ledger items (xv), (xvi) and the amended §A.29.**
- *(xv) finite capacity* and *(xvi) composition* (E22) are posits on `main`. Routes that may consume
  (xv), for execution to determine: R-B, R-C and R-F, and the E3-C conflict of §3. Routes that may
  consume (xvi), for execution to determine: R-A, R-B, R-E and R-F. Where a T_r consumes either, its
  premise ledger lists it with its status (§7 step 2; I6). Nothing here fixes a route's flag or class.
- *Amended §A.29* (#1674): by its own scope clause it leaves existing preregistrations unchanged, and
  execution is approved "under its accepted plan" with "preregistration integrity" maintained (#914
  c.7280723092), so the preregistered test, rule, routes and 𝓘 are unchanged. REPORT presents no
  assumed premise as derived or physically established, with no effect on any flag or class; its
  premise ledger (§7 step 2) states each premise's status.

## 5. Controls (run first, on paper, each with a known answer)

Each control has a classifier test (VOID if it fails) and, for C-OFF, C-UNIV, C-REL and C-NEWT, a
per-route criterion used by P5.

| Control | Input | Known answer | Classifier test (VOID if it fails) | Per-route criterion (P5) |
|---|---|---|---|---|
| C-OFF | GR:354's two completions; E1; E8 | No criterion built only from the data the two completions share selects one. In a Clausius route the ρ_C g_μν term drops out of T_μν k^μ k^ν [EA]. E8's construction, with the reference fixed by fiat, does not meet G3-a | The classifier reports a selection from shared data alone, or classes E8's construction as meeting G3-a | T_r's full source, reference included, or its reference rule, is independent of C; T_r names the native data beyond the shared data that it uses |
| C-UNIV | Main:18 and :566 (E4); GR:76 two-gap witness (E5) | Q_fb representability and the offset gauge are universal; thermality (H-balance, H-slope) is not | The classifier marks representability as selecting, or marks thermality as universal | At least one load-bearing ingredient of T_r is not common to all finite laws |
| C-REF | (i) SM:160 with η = σ/ε² and OI's T; (ii) ρ_s = ρ_crit (E11); (iii) GR:380's counterfamily with arbitrary B (E14) | (i) REFORMULATION (R1; Λ free); (ii) REFORMULATION (R3); (iii) REFORMULATION (R4) | Any of the three is classed PREDICTIVE | Not applicable |
| C-PRED | Li04 with c = 1 and the event horizon, Ω_de0 as a class E input; and the same with c free | c = 1: meets P1, P2 and P4, and P3 in the variation family it is given (form criteria); c free: P3 fails | The form criteria return a fail for c = 1 (the test could never pass), or a pass for c free | Not applicable. C-PRED is a test of the form criteria only: P3's native-rule clause and P5 are not applicable, and its c = 1, saturation and event-horizon choices are 𝓘5 for any route. The general-c form is confirmed from the source text first (I18); if it cannot be, C-PRED uses c = 1 and a stated two-value family, and says so |
| C-REL | F07 (Casimir interaction energy, idealized setting), R05 (inertial mass–energy benchmark for binding), and the binding and Casimir rows of E8 used as a statement of the comparison only | The configuration-dependent interaction energy is not removed with a common bulk offset, and carries mass–energy | A T_r that removes all zero-point-type contributions, including configuration-dependent ones, is not flagged | T_r retains configuration-dependent zero-point energy differences in its source |
| C-NEWT | GR §8.7 (E15) | The Newtonian limit at OI's own G is a consistency result | It is counted as a Q_out | T_r's Q_out is not the Newtonian limit |

The C-REL known answer rests on the external benchmarks, not on G3-CF, because G3-CF is a research
record not independently verified (§A.46 item 7). F07's gravitational statement and R05's inertial
statement are used at the level the EVIDENCE §5 rows state, and F07 is confirmed from the source text
before use (I18).

## 6. Decision rule (first match, per E3 reading)

Per route: strip flag NATIVE, IMPORT-DEPENDENT or UNDECIDED; class PREDICTIVE, REFORMULATION,
UNDECIDED or NON-PREDICTIVE (§2). A route that restates 𝓘 content is REFORMULATION and
IMPORT-DEPENDENT.

1. **VOID** if any control of §5 fails or is vacuous. No other verdict is printed.
2. **TARGET-STATED** if some route is NATIVE and PREDICTIVE. The verdict names T_r, its construction
   rule, its Q_out, the §A.24 level of comparison, the P4 band and every named condition, E3-VOL
   included.
3. **INCONCLUSIVE** if some route could still become NATIVE and PREDICTIVE: its strip flag is NATIVE or
   UNDECIDED, its class is PREDICTIVE or UNDECIDED, and its class or its strip flag is UNDECIDED. The
   verdict names the step.
4. **REFORMULATION-ONLY** if some route has strip flag NATIVE or UNDECIDED and class REFORMULATION or
   NON-PREDICTIVE. The outcome covers both classes: its name is the owner's, and it is printed with the
   class of each such route. The verdict names, for each such route, which R criterion holds or which P
   item fails.
5. **NOT-FORMULABLE-WITHOUT-IMPORT** otherwise: every route is IMPORT-DEPENDENT. The verdict names each
   route's earliest import and is stated for the T_r written for R-A to R-F at the pin.

Rules 2–5 cover every combination of flags and classes. The rule is evaluated under E3-C and under
E3-S; §3 governs the headline. If rule 2 fires, the §A.31 pressure test of §7 runs before the verdict
is printed: a hidden choice that moves Q_out out of the P4 band makes the route REFORMULATION (R4).

**Disclosed expectation (not part of the rule).** From N1–N4: R-A REFORMULATION and IMPORT-DEPENDENT
(Λ free; first law in the definitions); R-B IMPORT-DEPENDENT, or UNDECIDED at the native stress map;
R-C IMPORT-DEPENDENT; R-D REFORMULATION (𝓘5; identity at every H); R-E and R-F IMPORT-DEPENDENT unless
a native counterpart of the constraint or of the fluctuation is found. The expected headline is
NOT-FORMULABLE-WITHOUT-IMPORT or INCONCLUSIVE at the native stress map, under both readings. A
TARGET-STATED outcome would be unexpected and gets the pressure test.

## 7. Procedure, productivity test, steelman, scope and stop condition

**Before execution starts.**
- The owner's explicit lift for execution (OQ-1) and execution approval are recorded: #873
  c.7280724333 (owner, 2026-11-30T14:00:15Z).
- **Concurrency check.** The writer reads the owner concurrency records (at the pin: "at most three
  research lanes run at once, excluding A1", #873 c.7123396974; the cap of four scientific successors
  at #1169 c.7078857457; and any later record; the latest read for this plan is #914 c.7270338427,
  2026-11-30T06:08:07Z, "Respect the existing concurrency limits"), counts the active lanes, and starts
  only if both limits pass. Where records conflict, the latest governs. The count and the records read
  are stated in REPORT's header. At rev3 the records read are #873 c.7123396974, #1169 c.7078857457 and
  #914 c.7270338427, c.7276608775, c.7278823197 and c.7279706105 (each a cap of three lanes or four
  successors), and #914 c.7280723092 (owner, 2026-11-30T14:00:15Z: "Concurrency cap: Increase to
  five"), the latest, which governs. It names five lanes: targeted verification, P8⁺, BSM-2, G3 (lane 4)
  and δ-conditions. OI-AOP-1 (#1641), whose result was accepted at #914 c.7278823197 item 6 (at
  `354be70e`, provided independent review accepted that revision), is not in that list and holds no
  lane. Count 5 against a cap of 5: the check passes. The writer repeats the check at the
  start of execution.
- The re-pin clause of §3 is checked: applied in rev3.

**Procedure.**
1. Controls C-OFF to C-NEWT, recorded with their known answers.
2. For each route in order R-A to R-F: write and commit T_r with its construction rule; list its premise
   and vocabulary ledger with layer, status (§A.46 item 7) and the 𝓘 items inside each definition;
   apply the strip test; apply R1–R5, then P1–P5; fill the E3-C and E3-S columns. Node A1 (R-A)
   decides on paper whether η and the Unruh temperature can be fixed without 𝓘2.
3. Steelman and, if rule 2 fires, the pressure test.
4. Apply §6 and the productivity test.
5. Write REPORT.md: controls first, then the route table, then the steelman, the verdict, the
   productivity verdict and the findings. Each literature use states its level (abstract, background,
   source text).

**Productivity test (§A.31, fixed now).** The unit is a gem iff it yields at least one of:
- (i) TARGET-STATED;
- (ii) an earliest-import map in which at least one route's earliest import, or a definition-level
  import, is not already stated in E8–E11, N1–N4 or the §1 vocabulary table of this plan;
- (iii) a route classed differently from what N1–N4 imply, with the reason;
- (iv) a hidden assumption exposed in an existing statement on `main`.

Otherwise the unit is a non-gem: its result is recorded only, as coherence relabelling, and is not
propagated. The preregistered classifier itself does not count as a gem.

**Symmetric steelman.** Each T_r must be the strongest form available for its route. The writer records
at least two alternative statements per route, with the reason T_r dominates them (fewer imports, a
Q_out the alternatives lack), and applies the classifier to the alternatives as well. A negative route
label (REFORMULATION, NON-PREDICTIVE, IMPORT-DEPENDENT) stands only if every recorded alternative is
also negative. If an alternative is positive (NATIVE and PREDICTIVE), it replaces T_r as the route's
statement and goes to the pressure test. A positive label gets the pressure test: the writer searches
T_r's premises and definitions for a hidden choice that moves Q_out.

**Bounded, paper-only scope.** One REPORT.md in the unit directory. Paper reading and hand-checkable
algebra only: no computation, no script, no Lean, no manuscript, registry or Issue-block edit, no
premise adoption, no E3-VOL content beyond §3, no classification of QB5(a)'s frozen inventory rows
(`8dd0de90`), and no overlap with BTFR-z, G3-OFFDS or the W1-0 planning lane (#873 c.7123396974).
Literature is used at abstract level unless the source text is retrieved, and the level is stated.

**Stop condition.** The unit stops:
- at the first failed control: VOID;
- at any step that would need a new posit, a computation, E3-VOL content or a manuscript change: the
  step is recorded and the affected flag or class is UNDECIDED;
- once every route has its two labels under both readings, the steelman is done and §6 and the
  productivity test have been applied. No route is extended beyond writing and classifying its T_r
  and alternatives. Proving a T_r is out of scope.

**Outputs and gates.** REPORT.md goes to independent non-author result review. Owner decisions follow.
Findings are listed for separate decisions (§A.25, §A.27); none is edited.

## 8. Does not establish

- Any part of G3: no coupling theorem, no field equation, no native source, no decoupling, no value of
  ρ_vac, Λ_eff, w(z) or ν.
- That the 10^122 discrepancy is a category error, or that it is not. The GR:364 reading stays
  conditional on the coupling step.
- Either reading of E3-VOL, or the physical truth of any condition named in a T_r.
- Physical selection of any completion, reference sector or route, or operational realization.
- That a route closed here is closed for every observer-level extension: a negative label holds for the
  T_r and alternatives written, at the pin.
- Any change of status in GR, appendix A or #873's block, and any movement of correctness bands. The
  unit is on the consistency axis (§A.23); a TARGET-STATED verdict names a test and is not itself a
  confrontation.

## 9. Invariant → checkpoint table (§A.41)

| # | Invariant asserted | Checkpoint that measures it |
|---|---|---|
| I1 | No argument before independent plan acceptance, the owner's execution approval and lift | The acceptance comment and the owner records precede the first REPORT commit on the guiding PR; the reviewer compares timestamps and commit order |
| I2 | The rule is frozen before analysis | REPORT's header records PLAN.md's SHA-256, its git blob id and its commit; the reviewer recomputes both from the blob |
| I3 | Controls run first and green | REPORT §Controls precedes the route table; each row states its known answer and result; one failure makes the verdict VOID |
| I4 | Neither E3 reading assumed | Every route row has filled E3-C and E3-S columns, or an "insensitive" entry with its reason; the §3 hypothesis cells are replaced by findings; the reviewer checks completeness |
| I5 | No import counted as native | Each T_r has a premise and vocabulary ledger listing the 𝓘 items inside each definition (§1 table); the reviewer checks every entry, definitions included |
| I6 | No new physical postulate | Every premise is cited to `main` with its status, labelled E, or labelled [O] "not adopted"; the reviewer checks for uncited premises |
| I7 | Paper-only | The unit's diff contains only `.md` files in its directory; `git diff --stat` against the base |
| I8 | No manuscript, Lean, registry or Issue-block change | Same diff check; no path outside the unit directory |
| I9 | Fixed pin | All line references are at `c5f36e50`, the re-pin of §3 applied in rev3; REPORT records the SHA-256 of GR.md and Main.md and they match EVIDENCE §0 |
| I10 | The test can return both PREDICTIVE and REFORMULATION in form | C-REF and C-PRED rows, with their expected classes |
| I11 | Decoupling alone is not counted as a prediction | P2's N5 clause is applied and recorded for each route claiming G3-a |
| I12 | Off-`main` content is classified | REPORT's dependency table (§A.42 item 8) classifies every off-`main` reference as provenance, support on `main` or a gap |
| I13 | Bounded scope | Route list closed at R-A to R-F; the stop condition is checked off in REPORT |
| I14 | A favourable result is pressure-tested | If rule 2 fires, a §A.31 section with the variation-family search precedes the verdict |
| I15 | Main's independence untouched | No proposed text for Main; findings concerning Main are listed only |
| I16 | T_r is written before it is classified | Each T_r and its construction rule are committed in a commit that contains no classification for that route; the reviewer checks commit order |
| I17 | The literature level is stated | REPORT carries a level column (abstract, background, source text) for every literature use; the reviewer checks that no classification rests on a background-level item |
| I18 | Source-text confirmations precede use (Li04 general-c form, F07, W89 hypotheses) | REPORT records each confirmation (source, section) in a commit before the first commit that uses it, or records that it could not be confirmed and the fallback taken |
| I19 | Conjectured properties do not carry Q_out | For each T_r, REPORT lists its conjectured properties and its construction rule separately; the reviewer checks that Q_out is absent from the first list |
| I20 | The steelman is symmetric | For each route, at least two recorded alternatives with their classes; the reviewer checks that every negative label is shared by the alternatives |
| I21 | Concurrency limits respected | REPORT's header states the concurrency records read and the active-lane count at start |
| I22 | Productivity verdict fixed in advance | REPORT applies the four gem items of §7 verbatim and states gem or non-gem |

## 10. Owner questions

- **OQ-1.** Closed: the scoped lift and execution approval are recorded at #873 c.7280724333 (owner
  `amaybaum`, 2026-11-30T14:00:15Z: "G3: Approve the scoped #1169 lift and execution under its
  accepted plan"), for this unit only. The question as put: an explicit lift of the prohibition "No
  new gravitational-mechanism unit is authorized"
  (#1169 c.7044998279; #873 c.7123396974) for executing this unit. The unit states and classifies
  coupling mechanisms, which is close to the prohibition's subject, and the owner's practice for
  G3-OFFDS was an explicit lift for "this one bounded, paper-only investigation" (#1169 c.7076731666).
  The plan does not rely on a narrow reading.
- **OQ-2.** Closed: the planning authorization is recorded at #873 c.7275949448.
- **OQ-3.** The writer for execution, and the independent reviewer for plan acceptance (§A.45 rule 3).
- **OQ-4.** Confirm that the unit stays clear of QB5(a) (frozen at `8dd0de90`, execution not
  authorized) and of the W1-0 planning lane.
- **OQ-5.** EVIDENCE F1 (the G3 label) for a separate correction or §A.48 migration decision.
