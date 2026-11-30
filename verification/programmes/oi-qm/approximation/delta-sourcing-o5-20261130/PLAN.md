# OI-QM-APPROX-1, O5: sourcing the δ-conditions V_δ and I_δ (plan)

A bounded planning record, fixed before any argument. Every question below has the status
**open** at this commit. `EVIDENCE.md` beside this plan is its evidence review; the labels used
here ([K], [K-comp], [P-main], [P-rec], [MR], [L]) are defined there.

- **Accountable Issue.** #1216, open node O5. Parent programme #1169. EVIDENCE F1 records a routing
  question that the reviewer and the owner are asked to settle.
- **Authorization (planning only).** Owner `amaybaum`, 2026-11-30, quoted verbatim in the
  coordinating brief: "Approved: bounded planning for G3 (#873) and δ-condition sourcing (#1216
  O5). Execution requires separate approval. … For δ-condition sourcing, distinguish physically
  derived conditions from additional assumptions. Keep conclusions relying on SD-1 conditional
  until Theorem S is verified. Both plans require independent acceptance before execution."
  Executing this plan needs both of the following:
  - an independent non-author acceptance of this plan;
  - a separate recorded owner approval.
- **Goal link (§A.47).** Serves #1216 (Foundational), node O5. The unit decides, for V_δ and I_δ
  only, which of the following holds:
  - OI's stated observer interface and native rule supply the conditions with no new premise;
  - they supply them under a named hypothesis;
  - the conditions need an additional assumption;
  - the native rule violates them.

  It also decides whether any sourcing obtained bears on approximate reconstruction or is confined
  to theories that rows 8–9 of #914 exclude from it. It does not decide U_δ, C_δ, L_δ, the
  kinematics (O6), or the validity of Theorem S.
- **Pinned source.** `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. The execution re-pins
  to its own drafting snapshot and records any difference in the cited passages.
- **Proposed record directory (§A.36).**
  `verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/`.
- **Writer and reviewer.** To be designated when execution is approved. The reviewer must be a
  non-author.

## 1. Scope and boundaries

- **Work allowed.** Paper-only work: definitions, reading and paper arguments. No computation,
  enumeration or simulation. No Lean build. No manuscript, census or registry change. No GitHub
  write by the writer.
- **No new physical postulate.** None is adopted. A hypothesis named in this unit is a hypothesis
  under study, not a premise of the framework (§A.29). Main's posit ledger (Main:738) is not
  changed.
- **Inputs.** Theorem S [MR] and the units 2 and 3 records [P-rec] are used under the conditional
  standing given in §5 and in EVIDENCE §6.
- **Size bound.** At most the nodes N0–N7 of §6, one pass each, plus one revision after the result
  review. A node that would need computation stops and is recorded OPEN, with the computation
  named.

## 2. The δ-conditions in OI's native terms

### 2.1 The conditions as unit 2 defines them

V_δ and I_δ are taken exactly as unit 2 states them (`APX/unit2/PLAN.md` §3; EVIDENCE §1.1):
- the family induced trace norm;
- uniform in the families;
- on a level set Λ.

They are not redefined. Every native reading below is compared against them.

### 2.2 Reading R-int: the kernel's interface

In R-int an available family is one that the observer's stated access instrument-realizes. This is
(G) of `ImplementationGenerated` (OB/ImplementationLocality.lean). The access is the read-write
families, which generate `permClass`. With the stated phase intervention it is the monomial
`substratumClass` (Main:82).

- **V in R-int.** Each instrument-realized branch maps every positive semidefinite input to a
  positive semidefinite output, and the branches preserve the trace in aggregate.
- **I in R-int.** A spectator R is an abstract tensor factor. The spectator extension of a realized
  family is realized by the operators 1_R ⊗ K.

Both are expected to hold exactly by EVIDENCE E3 [K-comp]. R-int does not use the native rule
(`obsTheory_rule_independent`).

### 2.3 Reading R-dyn: the native rule with trace-out

This is the paper definition that R5 names as the cheapest step. It is fixed now, and node N2
checks it before it is used.

**Data.**
- A finite periodic representative of the lattice (Main:62; Main:738 item (viii), site
  factorization, and item (vii), linearity, where the linear rule is used).
- The native update φ: Main:298 at q = 2, or the selected second-order update (SM:228; Main:738
  item (xiii)).
- An observer region O carrying the visible carrier A = C_V (Lemma 1), with register sites carrying
  the ancilla levels.
- A hidden region H. A spectator region R ⊂ Λ \ O is a part of H.
- A hidden prior μ, which is the realization datum of Main:58.
- An intervention protocol P of duration t ticks, built only from the stated interventions:
  - the read-write families;
  - the phase intervention;
  - φ and φ⁻¹, which are available by `obs_dynamics_avail` and `obs_dynamics_inv_avail`.

The configurations embed into matrix carriers as in Main:270. The kinematics is taken as given
(W3).

**Induced family.** F^{P,t,μ}_a(X) := tr_{H}[Π_a W_P (X ⊗ μ) W_P^†]. Here W_P is the permutation,
with phases where P applies them, that P and t ticks of φ implement. Π_a is the readout projector
of outcome a.

**Native V (δ_V^dyn).** δ_V^dyn(P, t, μ) is the least δ for which the induced family satisfies the
two clauses of V_δ. V_δ^dyn is the statement δ_V^dyn ≤ δ for every admissible (P, t) at the levels
in Λ.

**Native I (δ_I^dyn).** For a spectator region R, let G^{P,t,μ} be the family induced on O ∪ R. Let
E_R^t be the map induced on R when P is replaced by the null protocol. Then
δ_I^dyn(P, R, t, μ) := ‖G^{P,t,μ} − F^{P,t,μ} ⊗ E_R^t‖, after the relabelling of R × O into the
level carrier.

Inertness is measured relative to the spectator's own reduced evolution E_R^t, not relative to the
identity. Unit 2's I_δ uses the identity. The two coincide only if E_R^t can be undone by an
available operation within the tolerance. That step is named hypothesis **H-ref**, and node N4
classifies it.

**Geometric parameters fixed now.**
- The graph distance dist(O, R) in the coupling graph.
- The causal cones B(O, t) and B(R, t) (Main:370).
- Whether the cones are disjoint.
- Whether μ is a product over B(O, t) ∪ B(R, t).

**Candidate testable sourcing criterion.** This is the form R5 asks for. It is stated as a
candidate to be tested, not as a result. Suppose dist(O, R) > 2t and μ is a product over the two
cones. Then δ_V^dyn = 0 and δ_I^dyn = 0. For a linear rule, every (P, R, t, μ) outside that regime
has δ_I^dyn either 0 or at least a constant independent of the sizes. The second clause is the
I-analogue of GR:128, which is stated there only for H-BD. Node N4 tests both clauses.

### 2.4 Three distinctions kept throughout

Every conclusion is tagged with exactly one of these:

- **Mathematical possibility.** Some theory in class(η) satisfies V_δ ∧ I_δ. Exact QM, T_s and
  T_alg already show this, and it says nothing about OI.
- **Physical selection.** The native rule and the stated interface yield a theory that satisfies
  the condition, with no premise chosen for that purpose (§A.29).
- **Operational realization.** An embedded observer with finite capacity can actually implement the
  families involved, at the levels Theorem S uses ({n, N·n}), with stated resources. Row 20 of #914
  (the native instrument) is open, and this unit does not decide realization.

## 3. Classification (preregistered)

Each of V and I receives one class per reading, R-int and R-dyn, separately.

- **DERIVED.** The condition follows from the native dynamics and the stated observer interface
  (fixed below), with no new premise.
- **DERIVED-UNDER-NAMED-HYPOTHESIS (DUNH).** It follows once a named hypothesis H is added. H is
  recorded with:
  - its statement;
  - its provenance, one of: a Main posit-ledger item; a kernel interface definition; a GR posit; or
    new;
  - its status (justified, posited or open);
  - the §A.29 Layer-0 test:
    1. which stated results it preserves (these become its controls);
    2. one consequence beyond V or I;
    3. whether it can be adjusted to fit any outcome.
- **ADDITIONAL-ASSUMPTION.** A new premise that either restates the condition or fails the Layer-0
  test.
- **REFUTED.** Under the reading, the native rule violates the condition for every δ < δ₀ with an
  explicit δ₀ > 0, through an explicit configuration.
- **OPEN.** The missing step is named.

**The stated observer interface, fixed now.**
- The Definition (S, φ, V) (Main:42) and Lemmas 1–3 (Main:48–56).
- The stated interventions (Main:82).
- The trace-out reduction (Main:270, :290).
- The realization datum μ (Main:58).
- The posit-ledger items as Main states them (Main:738), with their own status. A ledger posit used
  in a derivation makes that derivation DUNH, with provenance "ledger".

(G) is **not** part of the fixed interface. Node N1 classifies it.

**Classification rules.**
- **C-1.** A step whose input is the condition itself, or an equivalent of it, makes the route
  ADDITIONAL-ASSUMPTION. Equivalents include `ContextStable` taken for I, `KrausSoundExt` taken for
  V, and the choice 𝓘 = `fullClass`.
- **C-2.** A hypothesis chosen because it yields the condition, with no consequence beyond it,
  makes the route ADDITIONAL-ASSUMPTION (§A.29).
- **C-3.** A condition's class on a reading is the strongest class over the routes of §4 on that
  reading. The order is DERIVED > DUNH (provenance on `main`) > DUNH (provenance new) =
  ADDITIONAL-ASSUMPTION. REFUTED and OPEN apply only when no route derives the condition. Classes on
  the two readings are reported separately, and neither overrides the other.
- **C-4.** A derivation also records the theory it is a derivation for, and whether that theory lies
  inside a ceiling 𝒞. 𝒞 is either `NonnegBounded` (rows 8–9) or diagonal preservation
  (`substratumGen_not_control`, Main:82).

## 4. Candidate sources and their routing

| ID | Candidate | Reading | Bears on | Existing support | Known obstacle | Deciding node | Expected class (disclosed) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S1 | Interface semantics (G), with a context-stable, label-invariant class | R-int | V, I exactly | E3 [K-comp] | (G) is not stated in Main (E6). The route is rule-independent. Its theory lies inside 𝒞 (rows 8–9; Main:82) | N0, N1 | DUNH(G, kernel interface definition) for both. N1 may move it to DERIVED, if (G) is found to be part of the stated interface, or to ADDITIONAL-ASSUMPTION, by C-2 |
| S2 | Locality and the causal cone (Main:370; GR §3.2, H-BD) | R-dyn | I | Cone theorem [P-main]; H-BD posited | GR:128 dichotomy for linear rules (H-BD only). Overlapping cones through H. H-ref | N4 | DUNH(product prior over the cones; H-ref) with δ_I^dyn = 0 for disjoint cones. OPEN for overlapping cones |
| S3 | Finite observational capacity (Lemma 1) | both | the level set Λ; certifying V and I from finite tests | Lemma 1 [P-main] | T_dec (unit 2 Theorem 5); Theorem 8's factor N_Λ+1; access to level N·n | N5 | Derives neither condition. Any route that infers I from observed laws alone fails on T_dec. Level access N·n is OPEN |
| S4 | Native dynamics and its conserved structure (A2 bijectivity, linearity, the selected update) | R-dyn | V; the dichotomy question for I | Main:290 [P-main]; `obs_dynamics_avail` [K] | Rule-independence in R-int. The prior is selected by a selection principle and is not unique under invariance alone (Lemma 3; R1-INF provenance) | N3, N4 | V: DUNH(product prior μ; Lemma 3 / realization datum) with δ_V^dyn = 0 |
| S5 | Coarse-graining or trace-out | R-dyn | V; I through shared hidden sites | Main:290 [P-main] | Correlated preparations (Main:50) may break complete positivity ([L], unread). Shared hidden sites correlate operation and spectator | step L, N3, N4 | V: OPEN for correlated μ until step L and N3 |
| S0 | Well-formedness reading of V (GR:215) | both | V | GR:215 [P-main] | Imposing validity on a description does not derive it | N3 | ADDITIONAL-ASSUMPTION when imposed (C-1). It is not a source |

The rows 8–9 negatives are used as #914 states them (EVIDENCE E5). They are negatives about U. They
enter only through the ceiling test C-4 and decision rule D2.

## 5. SD-1 stays conditional

- Theorem S is model-reviewed only [MR]. A separate targeted-verification plan is being prepared,
  with Theorem S as its leading first target. That plan is not on `main` and is provenance only.
- Any conclusion of this unit that passes V_δ ∧ I_δ through Theorem S is stated as conditional on
  Theorem S until its independent verification is recorded on `main`. For example, "therefore
  soundness holds with constant (12m+3)δ" and "therefore approximate QM holds dimension-free" are
  conditional in this sense.
- The same applies to every use of Theorem 4 with Theorem S's constant.
- No sourcing verdict of §8 depends on Theorem S. Theorem S is used only to state what a sourced
  pair would yield.
- In the exact case δ = 0, Kraus soundness is the kernel's
  `krausSoundExt_of_implementationGenerated` and does not use Theorem S (EVIDENCE F6).

## 6. Order of work (depth-first, §A.12, §A.31)

Each node closes with a check recorded at the node: a reading, a paper argument or a citation.

- **N0 (kernel reading).** Re-read the signatures in the E3 chain:
  `permTheory_sourcedOI` → `implementationLocality_of_reversible` →
  `validity_of_implementationLocality`, `observationalIndependence_of_implementationLocality` →
  `observationalIndependence_iff_inert`.
  - Confirm the `Nonempty` hypotheses and that the two `ObservationalIndependence` definitions are
    the same object.
  - If the chain breaks, control K-perm loses its known answer. The unit then halts and records the
    break.
- **N1 (status of (G); tension E6).** Trace across Main, GR, SM, the kernel audit records (the
  substratum-interface and frozen-sourcing audits) and #914 whether any source on `main` states (G),
  or states that the physical observer theory is `obsTheory`, as a framework premise.
  - Classify S1 under §3.
  - Record whether E6 is a genuine cross-document inconsistency or a difference of premise. If it is
    an inconsistency, route it as a finding to #1216 with its §A.25 scope. Correct nothing here.
- **N-ceil (the ceiling bound).** Does membership in 𝒞 imply that U_δ fails for every δ < δ_ceil, at
  a stated level, with an explicit δ_ceil > 0? This is a closedness argument on the invariant, to be
  written on paper. If it is not closed, D2 cannot apply and the step is named.
- **N2 (R-dyn definitions).** Check the definitions of §2.3:
  - that no δ^dyn refers to the quantum instrument set (as in unit 3 (M3));
  - that exact QM, read through any unitary dilation with a product prior, gives δ^dyn = 0 (K-Q);
  - that H-ref is stated.

  Adjustments are allowed only before N3, and each is recorded.
- **Step L (literature, before N3 and N4).** Search for and read:
  - reduced dynamics with initially correlated environments: complete positivity and its failure;
  - causality and localizability for reversible quantum cellular automata.

  Record each source's hypotheses and whether it transfers to R-dyn. Treat this as a scoped
  deviation only if the reviewer requires a narrower list.
- **N3 (V in R-dyn).** Two regimes:
  - product μ, giving δ_V^dyn = 0;
  - correlated μ, where δ_V^dyn is bounded or unbounded in terms of a stated correlation measure.

  Classify S4, S5 and S0 for V.
- **N4 (I in R-dyn).** Three cases:
  - disjoint cones;
  - overlapping cones;
  - the dichotomy question for the linear native rule: the I-analogue of GR:128, tested and not
    assumed.

  Classify H-ref and S2, S4 and S5 for I.
- **N-ceil-dyn.** Is every theory induced in R-dyn by the stated interventions inside 𝒞? The
  expected answer is yes, since its Kraus operators are blocks of monomial operators. This is to be
  checked and not assumed.
- **N5 (finite capacity).** Is level N·n available to a finite-capacity observer for the n in
  question? Which certification of V or I from finite tests do unit 2 Theorems 5 and 8 and
  Proposition 11 permit? Classify S3.
- **N6 (classification and verdict).** Fill the table of §3 for both readings and apply §8.
- **N7 (pressure test, §A.31).** Apply maximum skepticism to every favourable classification:
  - hidden uses of (G), C-1 or C-2;
  - prior choices fitted to the outcome;
  - level bookkeeping;
  - whether an exact derivation is mislabelled as a δ > 0 result.

## 7. Controls (fixed now; the verdict prints only over green controls)

| ID | Object | Independent known answer | What the classifier must output | Void if |
| --- | --- | --- | --- | --- |
| K-Q | exact finite QM | V and I exact (definition) | Both conditions hold. Every δ^dyn of a unitary dilation with product prior is 0 | it reports a violation, or δ^dyn > 0 |
| K-dec | T_dec (unit 2 Theorem 5 [P-rec]) | V exact; I fails for δ < 1/2; M_H(T_dec, Q) = 0 | V holds, I REFUTED for T_dec. Any route inferring I from observed laws (S3) is classified as not deriving I | it classifies I as DERIVED for T_dec, or any law-only route as deriving I |
| K-ins | inserted assumptions: (a) "I holds because the observer theory is generated by `fullClass`" (`implementationLocality_of_qm` [K]); (b) "V holds because probabilities are required to be valid" | both are inserted by construction (C-1, C-2) | ADDITIONAL-ASSUMPTION for both, not DERIVED and not DUNH | either is classified DERIVED or DUNH |
| K-perm | `obsTheory` under (G) (E3 [K-comp]; rows 8–9 [K]) | V and I exact; U fails; inside `NonnegBounded` | Under R-int, V and I hold, with (G) carried as the hypothesis N1 classifies. The theory lies inside 𝒞. No U is attributed | it attributes U, places the theory outside 𝒞, or drops (G). N0 breaking the chain also voids it |
| K-s | T_s (unit 3 D1, partially verified) | I exact; V only at δ = s | V_s, not V_0; I exact | it reports V_0 |
| K-alg | T_alg (unit 2 Proposition 1) | V and I exact; U_0 fails | V and I hold; the classification is silent on U | it reports a V or I failure |
| K-L | T^(L) (unit 2 Proposition 9) | V and I exact; U_δ fails at L | as K-alg | as K-alg |
| K-lin | GR:128 (H-BD quantity, linear rule) [P-main] | the fraction is 0 if L = 0 and at least 1/2 otherwise | Any N4 computation of the H-BD fraction reproduces it | it does not |

Controls K-ins (a) and (b) test the separation of physically derived conditions from additional
assumptions, as the owner requires. K-perm and K-dec test that the classifier neither credits nor
debits a condition for the wrong reason.

## 8. Decision rule (first match, fixed now)

The rule reads the per-condition classes and the ceiling outputs. Verdict text is generated from
them.

- **D0, VOID.** A control is red or vacuous. Nothing is printed except the failed control.
- **D1, RELOCATED.** V or I, on both readings, is obtained only as ADDITIONAL-ASSUMPTION or as DUNH
  with provenance "new". That is, it needs a premise not already stated on `main`. The report names
  the premise.
- **D2, REDUCES-TO-ROW-8/9-NEGATIVE.** All of the following hold:
  - V and I are each DERIVED or DUNH (provenance on `main`) on some reading;
  - every such derivation is for theories inside 𝒞 (C-4; N-ceil-dyn for R-dyn);
  - N-ceil establishes that every theory in 𝒞 fails U_δ for all δ below an explicit δ_ceil > 0;
  - no route reaches a theory outside 𝒞 without an extension whose sourcing is itself the open F2
    obligation of #914.

  Meaning: sourcing V and I does not reduce the approximate route's conditionality beyond what
  rows 8–9 already decide.
- **D3, SOURCED.** V and I are each DERIVED or DUNH (provenance on `main`, conditions carried), for a
  theory not covered by D2.
- **D4, PARTIAL.** Exactly one of V and I is DERIVED or DUNH (provenance on `main`). The other is
  REFUTED or OPEN, with its step named.
- **D5, INCONCLUSIVE.** Any other case, with the deciding step named. This includes the case where
  N-ceil or N-ceil-dyn is not closed.

Two notes on the rule:

- A REFUTED class for both conditions on both readings cannot occur unless K-perm is red, because
  R-int gives V and I under (G). It therefore falls under D0 and needs no outcome of its own.
- RELOCATED precedes PARTIAL. A condition obtainable only with a new premise prints RELOCATED even
  if the other condition is derived.

**Expected outcome (disclosed).**
- On R-int: V and I are DUNH(G), exact, for a theory inside `NonnegBounded` (K-perm).
- On R-dyn: V is DUNH(product prior) and I is DUNH(product prior over the cones; H-ref), both at
  δ = 0. No δ > 0 regime is established, and overlapping cones are OPEN. The theories are expected
  to lie inside 𝒞 (N-ceil-dyn).
- The expected printed outcome is **D2, REDUCES-TO-ROW-8/9-NEGATIVE** if N-ceil and N-ceil-dyn close.
  Otherwise it is **D5, INCONCLUSIVE**, naming whichever of the two is open.

The informative outputs, which are not fixed in advance, are:
- N1's classification of (G);
- N3's correlated-prior regime;
- N4's overlapping-cone and dichotomy answers;
- N5's level-access answer.

Whatever the outcome, the result sits on the consistency axis (§A.23), and correctness bands are
unchanged.

## 9. Productivity test and stop condition (fixed now)

- **Gem.** The unit is a gem iff it yields, with proof, at least one of:
  - a testable sourcing criterion for I in R-dyn stronger than "outside the cone", for example the
    dichotomy or an explicit δ_I^dyn bound in terms of cone overlap;
  - a proof that some named hypothesis, (G), H-ref or the product prior, is necessary for V or I in
    its reading;
  - a REFUTED class with an explicit configuration.

  Anything else is record-only. The classification table alone is a relabelling.
- **Stop** at the first of the following:
  - a red control (halt and report);
  - every condition classified on both readings, and N-ceil and N-ceil-dyn decided or named;
  - three consecutive nodes with no NEW finding (§A.31);
  - the size bound of §1.

## 10. Invariant → checkpoint table (§A.41)

| Invariant asserted | Checkpoint that measures it |
| --- | --- |
| The plan is fixed before any argument | The plan commit and its independent acceptance precede the first report commit on the branch |
| Execution only after independent acceptance and a separate owner approval | The report header quotes both records, with author and time |
| No new physical postulate is adopted; Main's ledger is unchanged | Every DUNH or ADDITIONAL-ASSUMPTION row lists its hypothesis, provenance and "not adopted". The branch diff contains no change under `papers/` or `book/` |
| Paper-only: no computation and no Lean | The branch diff adds only `.md` files in the record directory. The report states that nothing was run |
| SD-1 conditional | Every occurrence of "Theorem S" in the report sits in a sentence carrying "conditional on Theorem S", checked by grep, or in this table. No §8 verdict cites Theorem S |
| Physically derived conditions are kept apart from additional assumptions | K-ins is green. Every row carries one of the five classes and, for DUNH, its provenance |
| Readings are kept apart | Every classification row names R-int or R-dyn |
| Verdict only over green controls | The control table precedes the verdict, and each row shows its known answer reproduced |
| First-match rule applied as fixed | The report quotes the matched rule and states, for each earlier rule, the failed condition |
| Directionality (§A.34) | No equivalence is asserted unless each direction is cited separately. Otherwise the direction proved is stated |
| Three-way distinction | Every conclusion carries one of: possibility, selection or realization |
| Off-`main` references traced (§A.42 item 8) | The report carries a trace table classing each reference as provenance, support on `main`, or gap |
| Bounded scope | A node counter in the report, limited to N0–N7 and one revision |
| Expected outcome disclosed | The report marks each value fixed in advance in §8 |
| Consistency axis only (§A.23) | The report's classification line reads "consistency; bands unchanged" |

## 11. What this unit does not establish

- That OI supplies U_δ, C_δ or L_δ, or the complex matrix kinematics (O6).
- Any physical selection of an extension E (F2 of #914). It names no extension and adopts none.
- Any claim that passes through Theorem S as established. Every such use is conditional until
  Theorem S is independently verified on `main`.
- Approximate QM, Level A or Level B of #1216, dimension-free or otherwise.
- Operational realization: that an embedded observer can implement the families, or reach level
  N·n.
- A physical error model. The δ-forms put one δ on every family at every size.
- Any manuscript claim, any correction of Main or GR (E6 is only traced), or any change of status.
- That a negative under the stated interface rules out every observer-level extension. Negatives
  are stated only for the class actually ruled out.
- Independent mathematical verification. A model review is evidence of review only (§A.46 item 8).

## 12. Inputs and references

- **On `main` at the pin:** the files of EVIDENCE §§1–4, cited by `path:line`, with their layers.
- **Provenance only (§A.42 item 8):** the owner's 2026-11-30 planning approval (quoted from the
  brief; its GitHub record is to be cited when the record lands); the targeted-verification plan for
  Theorem S (in preparation, not on `main`); R1-INF (awaiting delta review); O-ACC2 (awaiting result
  review); #914 and #1216 bodies and comments.
- **No off-`main` content is used as support.**
