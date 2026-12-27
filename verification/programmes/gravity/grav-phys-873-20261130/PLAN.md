# GRAV-PHYS (#873, #1245): physically justified gravitational coupling and energy-reference selection (plan, rev2)

## 0. Standing

- **Unit.** GRAV-PHYS, lightweight planning. Accountable Issues #873 (G-REF) and #1245 (G-BD). Writer: Claude.
- **Revision.** rev1 answers the independent plan review of rev0 at `930963d8acc5db251a1d51cb3b5e697492f55fa3` (verdict REVISE).
  - R1 and R3 go to §3 and §4.
  - R2 goes to §3 and to H-EQ.
  - R4 goes to §1 and H-COV.
  - R5 and R6 go to §2.1.
  - R7 goes to H-MEAS, and R8 to H-EQ.
  - R9 goes to §3 and EVIDENCE §4, and R10 to §1.
  - The nits are applied in place.
- **Revision.** rev2 answers the delta review of rev1 at `c5ed179a57111f16783c3a9dfefe220f7d26212e` (verdict REVISE).
  - R1 goes to §1 output (a) and §2.3.
  - R2 goes to §2.6 and EVIDENCE S14.
  - R3 goes to §3 and §6.
  - Nits N1–N5 are applied in place.
- **Authority.** Owner `amaybaum`, recorded at #873 c.7285204073 (2026-11-30T16:46:25Z), quoted:
  - "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS."
  - "GRAV-PHYS (#873 and #1245): Investigate physically justified gravitational coupling and energy-reference selection, building on G3 and H-BD."
  - "Apply the amended §A.29 physical-first methodology to all three. Independent plan acceptance and separate execution approval remain required."
- **Owner decision on the rev1 corrections.** Owner `amaybaum`, recorded at #873 c.7285834372 (2026-11-30T17:10:25Z), quoted:
  - "The central objective of GRAV-PHYS remains to explain why gravity couples to physical energy in the observed manner, rather than introduce assumptions that merely reproduce the desired gravitational equations."
  - "Approve a scoped lift of the #1169 restriction for GRAV-PHYS only, conditional on independent acceptance of rev2. This lift does not authorize execution yet, reopen E3, adopt any physical premise or remove the general restriction on other gravitational-mechanism investigations."
  - The three corrections, with where each is applied:
    - R1, §2.3: "Treat each possible relation as a candidate, rather than assuming the one needed for gravitational reconstruction."
    - R2, §2.6: "Derive an independently meaningful relation between the timescales without importing the Hubble scale."
    - R3, §3: "Distinguish a demonstrated absence of selection from an unresolved question."
- **Queued.** #914 c.7282543616 (15:08:10Z) queued GRAV-PHYS "starting from the unresolved energy-reference problem identified by G3". The same record keeps E3-ADM closed under decision N.
- **What this plan does not do.**
  - It authorizes no execution. Execution needs owner approval and a lane.
  - The scoped #1169 lift (#873 c.7285834372) takes effect only on independent acceptance of rev2, and does not authorize execution.
  - It adopts no premise (§A.50 item 6).
  - It makes no manuscript, Lean or registry change.
- **Base.** D is `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, and line numbers are at D.
- **Method.** Paper derivation and hand-checkable exact algebra only. No computation is planned.
- **Named conditions on every verdict.** Decision N (#1245 c.7276768866): "E3 remains a named, unjustified posit", and "No count, entropy or admissibility reading is privileged". E3-VOL is not reopened.

## 1. Targets, inputs and ownership

### G-REF

- **Question.** Does a stated physical principle fix the gravitating energy reference?
- **Output.** It is defined on the source side, in lattice units:
  - (a) the covariant form of the site-count term λN: λ′g, comoving dust, a non-comoving preferred-frame fluid, or zero, conditional on LAT-EXP (Q-R2);
  - (b) the value of λ per site, in units of the lattice energy unit.
- **Downstream conditions, not pursued.**
  - The response law G_μν (𝓘1).
  - The calibration ε = 2√σ l_p, which turns lattice units into physical ones.
  - Because of both, the top G-REF label is SELECTED-CONDITIONAL{𝓘1} (§3).

**Consumes.**
- S1 [K]: a common shift is invisible to every transition probability.
- GR:342, :354, :358 and :581.
- SM:160: Λ is free.
- SM:294–:296: the exact rule conserves E, Q_B and P_C, with values in ℤ/qℤ.
- E10 (G3-W1): only λN is found in 47 classes of the rounded rule.

**Left open by G3** (31c181ff, accepted at #873 c.7282169876; provenance, restated here):
- R-B is UNDECIDED on two steps: whether a nontrivial conserved local real E exists for the published rule, and how the λN freedom enters the covariant source.
- The owner's record adds that G3 "does not establish that an OI-native gravitational coupling is impossible".

**Ownership of H-count and ε.**
- SUBSTATE-1 (PLAN at `778aff64`, provenance) assigns two items to GRAV-PHYS: "H-count's first-law energy clause … and the ε calibration". It keeps only H-count's finiteness and counting clause.
- GRAV-PHYS takes the energy clause as question Q-H, tied to Q-R2.
- GRAV-PHYS records the ε calibration as a downstream 𝓘 condition and does not pursue it.

**Not duplicated.**
- **Q-P3 / W1-0.** This is the existence of a real additive conserved energy for the selected d = 3 rule. Its status: paper-only planning authorized on 2026-11-24, execution not authorized (#873 c.7123396974). GRAV-PHYS uses its outcome as the named open input Q-P3.
- **G3-HCOUNT.** Final at `95a02691`, off `main`: component (a1), the conserved real shell energy, is open.
- **G3-HOM** (on `main`). The missing inputs are the off-de-Sitter energy functional, its temperature and the exchange law.
- **G3-OFFDS** (`9b84dbe9`, provenance). Under the Kodama–Hayward completion, Misner–Sharp fixes no w or Λ.
- **Not repeated.** G3's routes R-A to R-F and G3-CF.

**New here.**
- The Q-R2 fork, with its known answers.
- Q-H's tie to that fork.
- H-EQ's empirical pre-check.
- H-MEAS's invariance analysis.

### G-BD

- **Question.** Is there a physically justified bound, in measure or coarse-grained form, on the deep sector's influence on the visible and boundary statistics? Its thickness and constant must be fixed independently of the 10^-32 target. And does any non-E3 result consume it?
- **Consumes.**
  - GR:112–:132: the cone lemma, H-BD at :122, and the linear criterion at :128.
  - The H-BD derive record on `main`, Part 1: every clause citing H-BD is UNCONSUMED, CONE-CARRIED or EXCLUDED, except U* = {U1, U3a, U5a, U10a, U12g}, whose need runs only through the E3 cardinality reading.
  - The collar restatement a063286f.
  - Part 2 of that record: W fails for every fixed k′ with 8k′+14 ≤ N_acc in φ_sel, through R-tri, R-low and B-up.
  - K1–K8 of that record.
  - Main:426.
- **Left open.** L10, cuts other than the GR cut, and q > 2. U* is blocked by decision N and is not a target.
- **Consumer statement, fixed in advance.** Outside U*, no result on `main` consumes G-BD. If no hypothesis produces a consumer, the headline gets NO-CONSUMER appended.

### Coordination

- **SUBSTATE-1 (#1014)** owns boundary capacity. Its outcome is the named input SUB-CAP.
- **MIX-PHYS AW-3** (13929ede) is provenance only. The facts on `main` are:
  - SM:122 and SM:124: the uniform class under H-µ(φ,Θ), assumed;
  - Sub:407: the "low-entropy or product boundary condition".
  The route from a low-entropy history to the uniform class is the named input MIX-ROUTE. Its axis-T branch is diffusivity, which is not authorized (#914 c.7284538982).

## 2. Hypotheses (provisional; none adopted)

Each dossier gives, in order: the physical property; its representation; independent motivation; support levels M/P/E (mathematical, physical, empirical); preserved results; the independent prediction; rejection criteria; import risk; and E3 contact. L0 marks a hypothesis that changes the substratum, which §A.29's Layer-0 test then governs.

### 2.1 Decided on `main`, recorded and not scheduled

| Hypothesis | Label | Evidence on `main` |
|---|---|---|
| H-CONE-EM (influence suppressed outside the emergent cone) | REJECTED, exact and counting form | R-tri: coefficient 1 at graph distance m along the axes, outside the emergent cone of speed 1/√3 (Main:426). GR:128: fraction ≥ ½ when L ≠ 0. A "coarse-grained real lift" is a surrogate, not the construction, and its measure form is H-MEAS |
| H-BX (influence bounded by exchanged energy flux) | REJECTED (K1) | φ_0: a frozen d drives b while no energy leaves D. A static potential acts without doing work |
| H-EP (equivalence-principle reference) | NO-SELECTION (C-EP) | T → T + λg leaves ρ + p unchanged, so the equivalence principle cannot fix λ. Its lattice-frame content goes to the dust branch of Q-R2 |
| H-BI (boundary-exchange reference) | NO-SELECTION, through H-NULL (merged) | Exchange fixes only differences of E. No criterion fixing the zero is available (passivity also fixes differences only). Its quasilocal form overlaps G3-HOM and G3-OFFDS |
| H-GROW (Λ set by site creation; L0) | Not tested | OQ-6 |

These records are re-verified at S3 against K1, K7 and R-tri.

### 2.2 H-NULL: no selection (baseline)
- **Property.** Gravity couples to energy differences, and nothing fixes the zero. This includes H-BI's exchange reading.
- **Representation.** λ is a free integration constant, as in trace-free gravity (EvEMU11).
- **Role.** The comparison for every other hypothesis.

### 2.3 H-COV: covariant conservation (the Q-R2 fork)
- **Property.** The gravitating source is a locally conserved quantity of the substratum. Its change in a region equals the flux through the region's boundary.
- **Representation.** The coarse-grained density and current of an element of the span {E, Q_B, P_C, N} (C-ZERO), with ∇^μS_μν = 0.
- **Motivation.**
  - Conservation is required of any covariant source.
  - It is not a consequence of reversibility or locality: a bijective local rule need have no nontrivial additive invariant (E10 found only λN), so the existence of a real E is the open input Q-P3.
- **M/P/E.** Open / motivated / not tested.
- **Preserved.** S1, GR:354, passive-mass C-REL (§4), and GR:699–:701 (consistency-level).
- **LAT-EXP values** (the lattice–expansion relation; not on `main`). Each value is a candidate, and none is assumed:
  - (i) a comoving lattice: physical volume = site count × ε³, with ε growing as a;
  - (ii) a fixed-ε lattice: sites drift relative to the cosmic frame;
  - (iii) the site density is not identified with a fluid stress;
  - (iv) site creation (H-GROW, L0).
- **The fork (known answers, conditional on LAT-EXP; exact continuity algebra, ρ̇ = −3H(ρ+p)).**
  - **Under (i): dust.** N is conserved per comoving volume, so the density falls as a⁻³ and w = 0. ρ + p ≠ 0 in the lattice frame: a preferred-frame inertial density, which is where H-EP's content lives. This conflicts with a fixed ε; the conflict is named, not resolved.
  - **Under (ii): a non-comoving preferred-frame fluid.** It is neither λ′g nor comoving dust.
  - **λ′g** (constant density, p = −ρ) needs (iii) or (iv). Under (iii) the site count does not fix the covariant form. Under (iv) the hypothesis is L0 (H-GROW, OQ-6).
  - **Zero.** λ′ = 0 by choice of zero. This is H-NULL's freedom, not a selection.
  - **Expected.** Output (a), the form, is fixed by LAT-EXP. Output (b), the value, is left free by C-ZERO in every branch and for every value of LAT-EXP.
- **Independent prediction.** None located for the λ′g branch, since every constant λ′g term has w = −1. For branch (i): a preferred-frame vacuum inertial density, conditional on LAT-EXP.
- **Rejection.**
  - It selects through additivity or conservation alone (C-ZERO).
  - Its source has no configuration dependence (C-REL).
  - The dust branch (i) misses empirically (§3, label 5) for every admissible λ.
- **Import risk.** 𝓘1 only, downstream.
- **E3.** None.

### 2.4 Q-H: H-count's first-law energy clause (question, not hypothesis)
- **Question.** Can the shell energy E of GR:58 be identified with an element of the Q-R2 span that is real-valued? If it can, the clause's energy is native up to C-ZERO's freedom. If it cannot, the clause stays 𝓘2.
- **Scope.** G3-HCOUNT (provenance; NOTE at `95a02691`, :37) refutes component (a2) on a stated class. Q-H asks only (a1) and the identification.
- **Expected.** UNDECIDED on Q-P3, since G3-HCOUNT (a1) is open.

### 2.5 H-EQ: equilibrium reference
- **Property.** Energy at equilibrium can drive no process. What gravitates is energy relative to the hidden sector's invariant state. The universe is a history from a low-entropy or product boundary condition (Sub:407).
- **Representation.**
  - λ is fixed so that the invariant class (SM:122) carries zero gravitating density.
  - The residual is a functional of the departure from that class, which needs MIX-ROUTE.
- **Motivation.** Thermodynamic. It is not tied to ρ_crit.
- **M/P/E.** To be stated / motivated / not tested.
- **Preserved.** SM:122 in its stated class, C-REL, and Sub:407.
- **Empirical pre-check (run first, §A.16).** A departure of O(1) per site gives a residual density of O(ε⁻⁴), so a match needs a departure per site of about 10⁻¹²² in lattice units. The pre-check records this condition. If the corpus fixes the departure at O(1) for every admissible history, the label is REJECTED-EMPIRICAL.
- **Independent prediction.** A sign of w + 1 fixed by the direction of relaxation.
- **Rejection.**
  - The output equals an input up to a normalization identity (Rf3).
  - It carries a free coefficient (Rf4).
  - The deficit is bounded through E3 (G-E3).
- **Best outcome, stated in advance.** UNDECIDED (MIX-ROUTE). The diffusivity bar stands, so the prediction cannot be delivered.
- **E3.** A deficit bounded by entropy makes the step E3-BLOCKED.

### 2.6 H-MEAS: physically selected deep law (L10)
- **Property.** The deep sector follows its physically realized law, not the uniform one.
- **Representation.**
  - Measure-form H-BD under a deep law ν. Under a linear update (vii), for fixed (v, b), the fraction is 1 − max over d₀ of ν(d₀ + ker L).
  - That fraction is at least 1 − 1/|im L| for the uniform (Haar) ν. It can be near 0 for a full-support ν concentrated near one coset.
  - GR:126(b)'s proof is a count along the reference path, so the 2t/τ_BD bound follows only if the measure bound holds for the evolved conditional laws of the D components: ν invariant, or the bound uniform over pushforwards.
- **Decided branch.** The invariant uniform law, which is H-EQ's class, has fraction ≥ ½ under (vii) when L ≠ 0 (GR:128). So it is REJECTED, and only non-invariant history laws remain.
- **Motivation.** Only the physics of the selected law, never τ_BD.
- **Preserved.** K1–K8 and C-LIN.
- **Independent consequence.** The selected ν fixes a relation between τ_BD and the hidden-sector relaxation time τ_B on the window: a ratio or an inequality, stated through ν's parameters and not involving H.
- **Consistency check (§A.23), not a falsifier.** The comparison with the posited Hubble-order mixing time of GR:48.
- **Rejection.**
  - ν is chosen for smallness, for example a Dirac law (fraction 0 trivially).
  - τ_BD is set to 1/H by choice (C-TUNE).
  - The pushforward condition fails.
  - ν sets τ_B from H.
- **E3.** ν is never used to bound |C_V × C_B|, which would be an E3-C reading.

### G-E3 guard
- No step uses E3 as a premise.
- No step bounds a zero-point sum or a mode count by an E3 count or entropy.
- No step bounds a configuration count by a deep law.
- No step selects or reopens an E3 reading.
- Such a node stops and is labelled E3-BLOCKED.

## 3. Questions, criteria and labels

**Questions.**
- Q-R1: λ fixed?
- Q-R2: which branch of the fork (output (a)), and is the value (output (b)) fixed?
- Q-R3: is the prediction delivered?
- Q-H: as in §2.4.
- Q-B1: is a bound, with independently fixed thickness and constant, obtained under H-MEAS?
- Q-B2: does a non-E3 result consume it?

**Criteria** (restated from G3; GRAV-PHYS's own definitions):
- **Rf1.** The conclusion is the imported law with the same free constants.
- **Rf2.** An imported numerical factor or chosen scale (𝓘4, 𝓘5).
- **Rf3.** The output equals an input up to a normalization identity at every value of the input scale.
- **Rf4.** The hypothesis's admitted family leaves every finite band. That is, P3 fails, where P3 means the family is a single member, or stays within a band at the stated precision.
- **Rf5.** Every load-bearing ingredient is common to all finite laws (Main:16–:18, :562–:566).

**Labels per hypothesis** (first match). For Q-R2 the ladder is applied separately to output (a), the form, and output (b), the value, and each output receives its own label.
1. **VOID**: a control it relies on failed.
2. **E3-BLOCKED**.
3. **REJECTED**: a dossier criterion fired.
4. **REFORMULATION**: D-IMP fires upstream, or Rf1–Rf5.
5. **REJECTED-EMPIRICAL**: the implied present gravitating density misses the inferred Ω_Λρ_crit by more than a factor 10 in either direction, or has the wrong sign, for every admissible value of its open inputs. The conversion goes downstream through 𝓘1 and the ε calibration, used only for this comparison. The comparison step lies outside D-IMP's premise ledger. A finer comparison would go through the distance data (§A.24) and is not attempted.
6. **UNDECIDED**: the output depends on a named step outside scope (Q-P3, LAT-EXP, MIX-ROUTE, SUB-CAP, the pushforward condition), in the sense that some value of that input would fix it and another would not.
7. **NO-SELECTION**: shown to leave the output free in every branch and for every value of the named inputs.
8. **FIXED-UNPREDICTIVE**: fixes the target, with no independent prediction delivered. For an L0 hypothesis this fails the Layer-0 test.
9. **SELECTED-CONDITIONAL{…}**: fixes the target and delivers its prediction, given named inputs. For G-REF the set always contains 𝓘1.
10. **SELECTED**: G-BD only.
11. **Fall-through**: any outcome matching none of the above is UNDECIDED, with the unmatched condition named.

**§A.31 pressure test.** Labels 8–10 receive the pressure test: the planted-import trace is rerun on the exact chain. On failure, the ladder is rerun with the finding included.

**Headline per target** (first match):
- (i) VOID.
- (ii) Some SELECTED or SELECTED-CONDITIONAL: SELECTED-PROVISIONAL or CONDITIONAL. Not adopted; it goes to the owner under §A.50 item 6.
- (iii) Some FIXED-UNPREDICTIVE: FIXED-UNPREDICTIVE.
- (iv) Some UNDECIDED: OPEN-STEP, with each step named.
- (v) Every hypothesis not otherwise labelled is E3-BLOCKED: E3-BLOCKED.
- (vi) NOT-SELECTED-BY-TESTED-PRINCIPLES, scoped to these hypotheses.
- G-BD only: append NO-CONSUMER if Q-B2 is negative.

**Productivity test (§A.31).** A gem is a decided branch of the fork, a native identification for Q-H, a bound with independently fixed thickness, or an exposed hidden assumption on `main`. Anything else is record-only.

## 4. Controls (committed and green before any label)

| Control | Known answer | Pass condition |
|---|---|---|
| C-ZERO | E → μE + λN is additive and conserved for all μ ≠ 0 and λ. For the exact rule, the same holds for E + Σ b_B Q_B + Σ c_C P_C, with local B and C (SM:296). The reference is a choice in the span {E, Q_B, P_C, N} | Any selection through conservation and additivity alone is flagged |
| C-NULL | g_μν k^μk^ν = 0 for null k | A null-flux principle returns NO-SELECTION |
| C-EP | T = −ρg gives ρ + p = 0, and λg shifts preserve ρ + p | The equivalence principle alone fixes no λ |
| C-REL (passive) | F07: Casimir E_c has passive mass E_c/c² | A principle that removes configuration-dependent energy is flagged. Active mass: Bartlett–van Buren 1986, background level, usable only once confirmed at CK-C |
| C-UNIV | Representability is universal (Main:16–:18, :562–:566) | Rf5 is applied |
| K1, K7 | φ_0 gives fraction ½; L-obs fires for Main:298 | Reproduced |
| C-LIN | Under (vii) with the uniform law: fraction 0 if L = 0, ≥ 1 − 1/\|im L\| otherwise (GR:128) | Contradicting bounds are flagged |
| C-TUNE | τ_BD set to 1/H | Flagged as ad hoc |

**D-IMP, the provenance test.**
- **Target list T:** ρ_vac, Λ, Ω_Λ, H₀, ρ_crit, the ratio 10^122, S_dS, 8πG, the coefficient ¼, w = −1 as an input, and ε = 2√σ l_p.
- **Import categories 𝓘:**
  - 𝓘1: the response law;
  - 𝓘2: the first law or the action calibration;
  - 𝓘3: the dynamics of a supplied metric;
  - 𝓘4: an imported numerical factor;
  - 𝓘5: a chosen scale.
- **When it fires.** When a T or 𝓘 item appears in the premise ledger upstream of the source-side output. Downstream 𝓘1 and the ε calibration are carried as conditions.
- **Dimensional coincidence.** An output that matches a T item by dimensions only triggers a rerun of the trace. It assigns no label.
- **Planted countercontrols (must fire).** A chain that inserts ρ_crit through the Friedmann equation (the GR:422–:432 identity), and one that inserts 8πG through the first law upstream.
- **Clean countercontrol (must stay silent).** F07's chain: its output is the source-side energy difference E_c, and the weak-field response is downstream.
- If any countercontrol fails, every verdict is VOID.

## 5. Invariant → checkpoint

| Invariant | Checkpoint |
|---|---|
| Authority: execution approval and a lane; the scoped #1169 lift (#873 c.7285834372) in effect through independent acceptance of rev2 | CK-A, S1: owner records quoted with author and time; the acceptance of rev2 recorded |
| Plan frozen; re-pin | CK-B, S2: accepted commit and SHA-256 recorded. Cited lines compared with D; a changed line triggers amendment and re-review |
| Sources before first use | CK-C, S2: confirmations committed strictly before the first commit that uses them (lesson of G3 I18) |
| Controls and D-IMP green before labels | CK-D, S3: separate earlier commit, checked by ancestry (lesson of FACT-PHYS D-1) |
| Dossiers unchanged; E3 guard; no adoption | CK-E, S5: dossier diff empty; every node with E3 contact labelled; no adoption text; labels 8–10 routed to the owner |
| Off-`main` trace | CK-F, S5 and before landing: EVIDENCE §4 rerun |
| Independent review | CK-G, S6: non-author review; owner acceptance at S7 |

Stages: S0 acceptance; S1 approval; S2 re-pin and sources; S3 controls; S4 analysis (G-REF, then G-BD); S5 verdict; S6 review; S7 acceptance. A checkpoint not met in form is recorded as unmet. A substitute check needs owner approval (§A.41).

## 6. Feasibility, trace, Goal link and owner questions

**Feasibility, stated in advance.**
- Q-R2 output (a), the form, is expected to end UNDECIDED on LAT-EXP.
- Q-R2 output (b), the value, is expected to end NO-SELECTION: shown free for every value of LAT-EXP, by C-ZERO.
- Q-H is expected to end UNDECIDED on Q-P3.
- H-EQ is expected to end UNDECIDED on MIX-ROUTE, with the 10⁻¹²² departure condition recorded.
- H-MEAS is expected to end UNDECIDED on the pushforward condition and the selection of a non-invariant law, or REJECTED if ν sets τ_B from H.
- G-BD is expected to carry NO-CONSUMER.
- The decisive paper content is the fork's known answers and H-MEAS's invariance analysis.

**Trace.** See EVIDENCE §4. The G3 and MIX-PHYS elements used are restated here (Rf1–Rf5, P3, C-ZERO, the 𝓘 list, the R-B open step), or rest on `main`. Both records remain provenance.

**Goal link (§A.47).**
- **Items served.** #1245 (High, owner-ranked) and #873 (High, provisional).
- **What the work decides.** Whether any of the four analysed principles fixes the source-side energy reference or a deep-to-boundary bound without upstream import. If none does, it names which inputs (LAT-EXP, Q-P3, MIX-ROUTE, SUB-CAP) would decide them.

**Stop.** Every hypothesis is labelled, each target has a headline, and the productivity test has been applied.

**Owner questions.**
- **OQ-1 (resolved).** The ban "No new gravitational-mechanism unit is authorized" (#1169 c.7044998279) had been lifted only unit by unit: G3-OFFDS (#1169 c.7076731666), named gravity units authorized on 11-22 (c.7078857457, c.7079945577) without a general lift, and G3 (#873 c.7280724333). For GRAV-PHYS, #873 c.7285834372 (`amaybaum`, 2026-11-30T17:10:25Z):
  - "Approve a scoped lift of the #1169 restriction for GRAV-PHYS only, conditional on independent acceptance of rev2."
  - "This lift does not authorize execution yet, reopen E3, adopt any physical premise or remove the general restriction on other gravitational-mechanism investigations."
- **OQ-2.** Should G3's records land on `main`, or is the restatement sufficient?
- **OQ-3.** Paper-only is confirmed. The existence of a native E stays with Q-P3.
- **OQ-4.** May GRAV-PHYS proceed with SUB-CAP and LAT-EXP as named open inputs? Does SUBSTATE-1 or another unit own LAT-EXP?
- **OQ-5.** Q-R2 and Q-H are labelled separately for the rounded rule and the exact rule (default).
- **OQ-6.** Is H-GROW (L0) in scope?
- **OQ-7.** Home: `verification/programmes/gravity/grav-phys-873-20261130/` on `research/grav-phys-873-20261130`.
