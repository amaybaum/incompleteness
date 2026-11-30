# #873 G3 coupling target: scoping plan (rev0)

- **Stage.** Plan for independent acceptance. No argument, derivation or computation has been made.
  Execution requires separate owner approval after that acceptance.
- **Authorization.** Bounded planning only (owner `amaybaum`, 2026-11-30, quoted in EVIDENCE.md §0:
  "Approved: bounded planning for G3 (#873) … Execution requires separate approval. For G3, keep the
  E3-VOL interpretation open and distinguish a genuinely predictive coupling mechanism from a
  reformulation of existing gravitational assumptions. … Both plans require independent acceptance
  before execution."). Not yet recorded on GitHub (EVIDENCE F2).
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Evidence labels E1–E20, N1–N7 and the
  literature keys are those of EVIDENCE.md.
- **Proposed home when executed.** `verification/programmes/gravity/g3-scope-873-<date>/` (§A.36), one
  guiding draft pull request linked to #873 (§A.43). Nothing is created by this plan.

## Goal link (§A.47)

- **Item served.** The second part of the OI research target in AGENTS.md §A.29: whether the
  embedded-observer distinction explains how vacuum energy gravitates; and #873, the G3 coupling
  obligation (frozen ROADMAP L75, "the G3 map"), tier High (provisional) in #873's block.
- **What the work decides for it.** Whether a G3 target can be stated in OI-native terms such that
  its proof would yield at least one quantity not supplied as input and not adjustable to fit either
  outcome; or whether every statable target is a reformulation of existing gravitational
  assumptions; or whether no OI-native coupling statement can be written without importing them.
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
CGM16, CKN99, Li04, CLPW23, EvEMU11) are labelled [O] and used only to classify statements and to
supply controls. Hypotheses on `main` (H-count, H-slope, H-local-lift, H-Hawking, Bisognano–Wichmann,
W1-0, the A-KH completion and others) enter only as named conditions with their status, never as
adopted premises. A route that needs a new posit to be stated records that need and stops (§7).

## 1. The G3 target

**Disambiguation.** "G3" here is the #873 coupling obligation only (EVIDENCE §2), not Structure's
gauge-axis Level G3, Main's phase-locking condition (G3) or #1477's owner decision G3.

**The object that couples.** A gravitational source assigned to a complete preparation X (matter,
supports, reservoirs and the boundary sector, as in E8): a symmetric tensor S_μν[g; X] on a metric g,
or an equivalent local flux law across arbitrary local cuts, such that ∇^μ S_μν = 0 on the
preparation's equations of motion.

**What it couples to.** The curvature of g through a response law 𝓡[g] = 𝓢 whose form is part of
the target. Einstein's equation may appear as a conclusion; it may not appear as a premise.

**Through which OI-native quantity.** The admissible native vocabulary is the objects defined on
`main`: (S, φ) and the lattice; the designated partition and trace-out; the visible transition law
T and its fixed-basis representation; the emergent generator Ω_eff modulo its additive offset
(E1, E2); the boundary count s_H = σA/ε², its slope β_E and the KMS period τ_K under their named
conditions; and any conserved quantity of φ that a record on `main` defines. The target must name
which of these carries the source. The candidates on `main` are a conserved local real energy of φ
(W1-0, open and obstructed for the published rule in the tested classes, E9, E10), the boundary
count and its thermal data (E6, E11), and the representation (E4), which is universal and offset
blind and so cannot carry the source alone.

**The target, split in two.**
- **G3-a (decoupling).** For every pair of preparations, the native source satisfies
  S[g; X] − S[g; X₀] = ΔT[g; X, X₀] with the relative-energy properties of E8, and is invariant under
  Ω_eff → Ω_eff + C·1 at fixed reference data. This is the dynamical counterpart of GR:354's
  descriptive distinction.
- **G3-b (value).** The native construction fixes the constant sector, that is T^ref and Λ_* of E8 or
  their equivalent, and its response to a physical change of vacuum state, by a rule stated in
  advance from native objects, without supplying ρ_vac, Ω_Λ, Λ or the Friedmann scale.

**The R4 question restated.** A theorem counts as deriving how the classical source and the emergent
zero-point sector couple, without supplying ρ_vac, when it proves G3-a from native premises and
either proves G3-b or states, as part of its conclusion, a native quantity Q_out of §2's list that
its premises fix. G3-a alone is a retrodiction of the known smallness of the gravitating vacuum
density (N5) and does not meet §A.29's independent-prediction requirement.

## 2. The PREDICTIVE / REFORMULATION test (preregistered)

Each candidate route r yields one target statement T_r, written in the unit before it is classified.

**Import list 𝓘.** A premise of T_r is an import if it is one of:
- 𝓘1: Einstein's field equations in any form (with Λ, trace-free, linearized), or the implication
  Clausius relation ⇒ Einstein equation (J95, J16) used as a premise;
- 𝓘2: the horizon first law dE = c²κ dA/(8πG) used as dynamical input (E6; GR:98, :162);
- 𝓘3: ρ_vac, Ω_Λ, Λ, the Friedmann equation as dynamics, or a supplied metric's dynamics;
- 𝓘4: an imported numerical factor or a fitted coefficient (the 1/6 of GR:470, ν, Li04's c, the B of
  GR:380).

**Strip test.** Remove every 𝓘 premise from T_r. T_r is NATIVE if what remains still states a
curvature response for a source built from the native vocabulary of §1, possibly as an existence
conjecture whose properties are stated in terms of defined objects. Otherwise T_r is
IMPORT-DEPENDENT, and the earliest import it needs is recorded.

**Output list 𝓠.** Q_out must be one of: ρ_vac, or Ω_Λ at given H₀; w(z); the Type II coefficient ν
with sign and magnitude; the gravitational response to a change of vacuum state (GR:575); a
relative-energy source differing from the GR test-source result (E8); the laboratory completion
(a)–(c) of GR:352 with its coherence consequence; or another raw-direct observable. Under §A.24, an
inferred quantity is compared at the level the pipeline measured (BAO distance ratios, SN distance
moduli, the CMB acoustic scale, rotation velocities and baryonic masses, lensing deflections,
interferometric visibilities), never at the level of its ΛCDM summary.

**PREDICTIVE** (all of P1–P5):
- P1 (output): if proved, T_r fixes a named Q_out ∈ 𝓠.
- P2 (not input): Q_out is not among T_r's premises, directly or through an identity at every H
  (as ρ_s = ρ_crit, E11), and is not the retrodiction of N5 alone.
- P3 (hard to vary, §A.29): every choice that changes Q_out (surface, temperature law on a non-Killing
  horizon, exchange law, spectral weighting, reference sector, laboratory completion, coefficient) is
  fixed in T_r by a stated native rule. The unit writes the variation family of T_r explicitly; if a
  member allowed by T_r's own premises moves Q_out across the observed value, P3 fails.
- P4 (exposure): T_r names a value range of a §A.24 observable that would contradict it, at a stated
  precision.
- P5 (controls): T_r passes C-OFF, C-UNIV and C-REL of §5.

**REFORMULATION** (any of R1–R5):
- R1: T_r restates Einstein's equations, Jacobson's derivation or an 𝓘 item in OI vocabulary with
  the same free constants;
- R2: T_r uses an imported factor;
- R3: Q_out equals an input up to a normalization identity;
- R4: Q_out depends on a choice that T_r leaves free (P3 fails);
- R5: every load-bearing ingredient of T_r is common to all finite laws (C-UNIV).

A route is **UNDECIDED** if its classification turns on a step that the unit cannot settle within
scope. That step is named, with the reason it cannot be settled.

## 3. E3-VOL stays open

Two readings are carried, and neither is adopted:
- **E3-C (cardinality):** E3 bounds the count of configurations, |C_V × C_B| ≤ e^{S_∂} (Sub:268(i),
  GR:589, ch18:178). The landed record finds it contradicted under ledger (viii) by the lattice visible
  count (E17). Ledger (viii) is itself a posit (§A.29), so the unit records the conflict as a condition
  and does not use it to discard E3-C.
- **E3-S (entropy):** E3 bounds the entropy, at most e^{S_dS} effectively distinguishable states
  (appendix-c:106).

Every route row in the report has two columns, E3-C and E3-S. A route insensitive to the reading says
so and gives the reason. The overall verdict is computed under each reading. If the two differ, the
headline reads "split on E3-VOL" and gives both, preferring neither. The expected dependence is:

| Route | How its conclusion would depend on E3 |
|---|---|
| R-A horizon thermodynamics | η = σ/ε² is an entropy density, so the Clausius step is stated under E3-S. Under E3-C a mode-count cutoff is additionally available, which bears on the zero-point sum entering δQ and on whether the 10^122 reading of GR:364 is a count or an entropy |
| R-B trace-out stress map | The source is built from configurations of φ, so its finiteness and the zero-point sum it inherits depend on whether the relevant sector is counted (E3-C, conflicting with \|C_V\| under (viii)) or entropy-bounded (E3-S) |
| R-C observer algebra | A finite maximal entropy S_dS of a type II₁-like algebra fits E3-S; E3-C would require a dimension cutoff e^{S_dS} on the region algebra, which Main:724 does not supply |
| R-D horizon attribution and IR–UV cutoff | A holographic cutoff on the zero-point mode sum (CKN99, Li04) needs E3-C or a distinguishable-state count; under E3-S the horizon attribution rules of E9 remain, without a mode cutoff |

**Named open input E3-VOL** is attached to every verdict as a condition. The unit contains no E3-VOL
content beyond this dependence table.

## 4. Candidate routes

The route list is closed at R-A to R-D. A new route enters only by amendment before the argument.

**R-A. Horizon thermodynamics with OI's calibration (Jacobson type).**
- *Support on `main`.* SM:160 [P-main, conditional]: G_μν + Λg_μν = 8πG T_μν[1 + O(ε²κ²/c⁴)],
  conditional on the geometric construction, η = σ/ε², lattice Bisognano–Wichmann, H-Hawking and
  the G3 source coupling. GR §3.1 uses Jacobson's relation (E6).
- *Obstacles.*
  - Circularity (N2): OI's β_E, T_cl and ħ use the first law, which carries Einstein dynamics. Node A1
    decides whether η and the Unruh temperature can be fixed without 𝓘2; with ħ taken as measured,
    the route uses an empirical input E.
  - Λ is an integration constant (J95; N1): g_μν k^μ k^ν = 0 removes any ρ_C g_μν term, so the route
    can give G3-a and cannot give G3-b. EvEMU11 is the continuum analogue.
  - The flux δQ = ∫T_μν k^μ dΣ^ν presupposes T_μν (E7 input (iii)): R-A needs R-B's map.
  - J16's entanglement-equilibrium version holds for conformal fields at first order and for
    nonconformal fields modulo a conjecture; CGM16 report holographic results for relevant
    operators of low conformal dimension that conflict with that conjecture. The emergent sector
    contains massive fields, so the conformal case does not cover it.
  - Bisognano–Wichmann on the lattice and H-Hawking are open (SM:160).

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
  - The reference sector T^ref, Λ_* is an input (E8).
  - G3-CF's field equation uses G_μν as input (𝓘1); the strip test may leave no curvature response.
  - A map that cancels the offset dynamically falls under the known no-go for adjustment mechanisms
    [O, background, not retrieved]; the unit records whether T_r is of that kind.

**R-C. Observer-algebra route.**
- *Support on `main`.* None beyond the statement that it is open (E19): full matrix algebras on finite
  regions, a quasilocal C*-algebra with no state selected, no type II algebra, no relation to CLPW23,
  Maldacena's cancellation not computed (GR:366; Main:722–:724).
- *Obstacles.* CLPW23 work in QFT on a fixed de Sitter background with the gravitational constraint
  imposed, so de Sitter geometry and the constraint enter as inputs (𝓘1, 𝓘3). The renormalized
  entropy is defined up to a state-independent constant (Main:722) and gives no ρ_vac. A von Neumann
  closure and state selection from φ are not on `main`.

**R-D. Horizon attribution and IR–UV cutoff (added for completeness).**
- *Support on `main`.* GR §7.2 identity ρ_s = ρ_crit [EA] (E11); G3-HOM R1–R3 and the off-de-Sitter
  missing input (E9). G3-OFFDS is off `main` and used only for route choice (EVIDENCE §4).
- *Obstacles.* The identity holds at every H and fixes no w(z); the surface, the temperature on a
  non-Killing horizon and the exchange law are unselected; Li04's c is a coefficient (𝓘4 when fitted);
  E3-C dependence (§3).

## 5. Controls (run first, on paper, each with a known answer)

| Control | Input | Known answer | Fails (VOID) if |
|---|---|---|---|
| C-OFF | GR:354's two completions; E1 | No criterion built only from the data they share (substratum, partition, transition law, representation, calibration) selects one. In a Clausius route the ρ_C g_μν term drops out of T_μν k^μ k^ν [EA] | The classifier reports a selection from shared data alone, or T_r claims G3-a without naming the native data beyond them that it uses |
| C-UNIV | Main:18 and :566 (E4); GR:76 two-gap witness (E5) | Q_fb representability and the offset gauge are universal; thermality (H-balance, H-slope) is not | The classifier marks representability as selecting, or marks thermality as universal |
| C-REF | (i) SM:160 with η = σ/ε² and OI's T; (ii) ρ_s = ρ_crit (E11); (iii) GR:380's counterfamily with arbitrary B (E14) | (i) REFORMULATION (R1; Λ free); (ii) REFORMULATION (R3); (iii) REFORMULATION (R4) | Any of the three is classed PREDICTIVE |
| C-PRED | Li04 with c = 1 and the event horizon, Ω_de0 declared as input; and the same with c free | c = 1: PREDICTIVE in form for w(z) (P1–P4; the formula of E9); c free: REFORMULATION (R4) | The test returns REFORMULATION for c = 1 (it cannot return PREDICTIVE, so it is vacuous), or PREDICTIVE for c free. The general-c form is confirmed from the source text first; if it cannot be, C-PRED uses the c = 1 case and a stated two-value family, and says so |
| C-REL | G3-CF binding and Casimir rows (E8) | The configuration-dependent interaction energy survives subtraction of a common bulk offset | A T_r that removes all zero-point-type contributions, including configuration-dependent ones, is not flagged as failing |
| C-NEWT | GR §8.7 (E15) | The Newtonian limit at OI's own G is a consistency result | It is counted as a Q_out |

C-PRED is a classifier control only. It adopts nothing from Li04 and makes no claim about OI.

## 6. Decision rule (first match, per E3 reading)

Per route: strip flag NATIVE or IMPORT-DEPENDENT; class PREDICTIVE, REFORMULATION or UNDECIDED. A
route that restates 𝓘 content is REFORMULATION and IMPORT-DEPENDENT.

1. **VOID** if any control of §5 fails or is vacuous. No other verdict is printed.
2. **TARGET-STATED** if some route is NATIVE and PREDICTIVE. The verdict names T_r, its Q_out, the
   §A.24 level of comparison, the falsifying range (P4) and every named condition, E3-VOL included.
3. **INCONCLUSIVE** if some route is UNDECIDED. The verdict names the step.
4. **REFORMULATION-ONLY** if some route is NATIVE and REFORMULATION. The verdict names which R
   criterion each such route meets.
5. **NOT-FORMULABLE-WITHOUT-IMPORT** otherwise: every route is IMPORT-DEPENDENT. The verdict names
   each route's earliest import. This outcome is an informative negative.

The rule is evaluated under E3-C and under E3-S; §3 governs the headline. If rule 2 fires, the §A.31
pressure test follows before the verdict is printed: the writer searches T_r's premises for a hidden
choice that moves Q_out, and a found choice turns the route REFORMULATION (R4).

**Disclosed expectation (not part of the rule).** From N1–N4: R-A REFORMULATION and
IMPORT-DEPENDENT (Λ free; first law imported); R-B IMPORT-DEPENDENT, or UNDECIDED at the native stress
map; R-C IMPORT-DEPENDENT; R-D REFORMULATION (choices unselected; identity at every H). The expected
headline is NOT-FORMULABLE-WITHOUT-IMPORT or INCONCLUSIVE at the native stress map, under both
readings. A TARGET-STATED outcome would be unexpected and gets the pressure test.

## 7. Procedure, scope and stop condition

**Procedure.**
1. Controls C-OFF to C-NEWT, recorded with their known answers.
2. For each route in order R-A, R-B, R-C, R-D: write T_r; list its premises with their layer and
   status (§A.46 item 7); apply the strip test; apply P1–P5 and R1–R5; fill the E3-C and E3-S columns.
   Node A1 (R-A) decides on paper whether η and the Unruh temperature can be fixed without 𝓘2.
3. Apply §6.
4. Write REPORT.md: controls first, then the route table, then the verdict and the findings.

**Bounded, paper-only scope.** One REPORT.md in the unit directory. Paper reading and hand-checkable
algebra only: no computation, no script, no Lean, no manuscript, registry or Issue-block edit, no
premise adoption, no E3-VOL content beyond §3, no classification of QB5(a)'s frozen inventory rows
(`8dd0de90`), and no overlap with BTFR-z, G3-OFFDS or the W1-0 planning lane (#873 c.7123396974).
Literature is used at abstract level unless the source text is retrieved, and the level is stated.

**Stop condition.** The unit stops:
- at the first failed control: VOID;
- at any step that would need a new posit, a computation, E3-VOL content or a manuscript change: the
  step is recorded and the route is UNDECIDED;
- once every route has its two labels under both readings and §6 has been applied. No route is
  extended beyond writing and classifying its T_r. Proving a T_r is out of scope.

**Outputs and gates.** REPORT.md goes to independent non-author result review. Owner decisions follow.
Findings are listed for separate decisions (§A.25, §A.27); none is edited.

## 8. Does not establish

- Any part of G3: no coupling theorem, no field equation, no native source, no decoupling, no value of
  ρ_vac, Λ_eff, w(z) or ν.
- That the 10^122 discrepancy is a category error, or that it is not. The GR:364 reading stays
  conditional on the coupling step.
- Either reading of E3-VOL, or the physical truth of any condition named in a T_r.
- Physical selection of any completion, reference sector or route, or operational realization.
- That a route closed here is closed for every observer-level extension: a REFORMULATION or
  IMPORT-DEPENDENT label holds for the T_r written, at the pin.
- Any change of status in GR, appendix A or #873's block, and any movement of correctness bands. The
  unit is on the consistency axis (§A.23); a TARGET-STATED verdict names a test and is not itself a
  confrontation.

## 9. Invariant → checkpoint table (§A.41)

| # | Invariant asserted | Checkpoint that measures it |
|---|---|---|
| I1 | No argument before independent plan acceptance and owner execution approval | The acceptance comment and the owner record precede the first REPORT commit on the guiding PR; the reviewer compares timestamps and commit order |
| I2 | The rule is frozen before analysis | REPORT's header records PLAN.md's SHA-256 and commit; the reviewer recomputes it from the blob |
| I3 | Controls run first and green | REPORT §Controls precedes the route table; each row states its known answer and result; one failure makes the verdict VOID |
| I4 | Neither E3 reading assumed | Every route row has filled E3-C and E3-S columns, or an "insensitive" entry with its reason; the reviewer checks completeness |
| I5 | No import counted as native | Each T_r has a premise ledger checked against 𝓘1–𝓘4; the reviewer checks every entry |
| I6 | No new physical postulate | Every premise is cited to `main` with its status or labelled [O] "not adopted"; the reviewer checks for uncited premises |
| I7 | Paper-only | The unit's diff contains only `.md` files in its directory; `git diff --stat` against the base |
| I8 | No manuscript, Lean, registry or Issue-block change | Same diff check; no path outside the unit directory |
| I9 | Fixed pin | All line references are at `73341899`; REPORT records the SHA-256 of GR.md and Main.md and they match EVIDENCE §0 |
| I10 | The test can return both PREDICTIVE and REFORMULATION | C-REF and C-PRED rows, with their expected classes |
| I11 | Decoupling alone is not counted as a prediction | P2's N5 clause is applied and recorded for each route claiming G3-a |
| I12 | Off-`main` content is provenance only | REPORT's dependency table (§A.42 item 8) classifies every off-`main` reference |
| I13 | Bounded scope | Route list closed at R-A to R-D; the stop condition is checked off in REPORT |
| I14 | A favourable result is pressure-tested | If rule 2 fires, a §A.31 section with the variation-family search precedes the verdict |
| I15 | Main's independence untouched | No proposed text for Main; findings concerning Main are listed only |

## 10. Owner questions

- **OQ-1.** Does executing this scoping unit, which states and classifies targets and constructs no
  mechanism, fall under the prohibition "No new gravitational-mechanism unit is authorized" (#1169
  c.7044998279; #873 c.7123396974)?
- **OQ-2.** Recording the 2026-11-30 planning authorization on #873 with author and time (§A.42 item 7).
- **OQ-3.** Writer designation for execution, and the reviewer for plan acceptance (§A.45 rule 3).
- **OQ-4.** Confirm that the unit stays clear of QB5(a) (frozen at `8dd0de90`, execution not
  authorized) and of the W1-0 planning lane.
- **OQ-5.** EVIDENCE F1 (the G3 label) for a separate correction or §A.48 migration decision.
