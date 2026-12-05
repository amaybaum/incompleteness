# A5-FEAS (#1049): stage S2 checkpoint, Q-A

**Standing: execution of the frozen plan, stage S2. Model-written; not reviewed (the result review is S6).** This checkpoint gives Q-A's per-item labels. It assigns no outcome: §5's verdict is generated at S5. Nothing is adopted.

- **Frozen plan.** `A5-FEAS-PLAN.md` at `47964c9d`, sha256 `7a25ee80fd35f1d604b0478fa212a9dfc9e58a4d478ee300b6fe819c5e30f998`.
- **S1.** Committed at `68810862`. The coordinator re-ran it with identical output, so the controls are green before these labels.
- **Precondition.** A5-PHYS is on `main` (merge `8d9499a2`).
- **Method.** Paper derivation and reading only. No script was run for S2, and no Q-B, K5 recovery, prediction or Q-C quantity was computed. Line citations `SM:n`, `GR:n`, `Sub:n` and `Main:n` are at D = `1430568f`.
- **Labels (frozen §4).**
  - SUFF-⟨class⟩ is reported apart from the rest. The classes are NL1 ⊂ NL2 ⊂ LP ⊂ ALL: LP is the rules preserving the digit levels of ℤ/p^k, and ALL is every reversible rule in the (xiii) form.
  - Each item then takes exactly one of NEC-NL1, NEC-NL2, NEEDS-NL5-ONLY, NONE or UNDETERMINED.
  - Every label is reported under R-MOD and R-INV. R-INV results state R-INV-P or R-INV-E.
  - On the present record no group structure on the alphabet is independently physically justified (§0, joint review §6). So no R-INV result can be stated under R-INV-P, and R-INV results are R-INV-E unless noted.
- **Owner's governing statement (c.7292348801), quoted.** "Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary."

## 1. First items: dependencies B1, B2, B4 and B5 (read-only)

**B1: SM's level inconsistency. RESOLVED-OBSERVER, for the stabilizer.**
- Theorem 5 (SM:340) is stated and proved on observer-level objects:
  - "the observer-level kinetic structure is custodially scalar on the six-link carrier";
  - Σ = ⟨φφ†⟩ of the observer-level complex field;
  - "Under H-cust the pre-condensate observer-level kinetic term is invariant under the custodial unitary action" (SM:342).
- Its symmetric-point input, Proposition 4b (SM:334 to :336), uses that "the finite-alphabet rule act[s] identically and independently on the six components", the counting measure and the conditional-expectation projection. That is component independence (a product structure), not additivity of F.
- ℤ/q carries no U(6) action, and nothing in the proof acts unitarily on substratum configurations.
- SM:428 ("lives at the substratum … a literal algebraic structure on the lattice, existing before any trace-out"), SM:511 ("At the bijection level … the stabilizer … acts block-diagonally") and SM:1432 ("linearity stipulations" in the constitution C) state more than Theorem 5's proof establishes. Per the Code Review Rules, a passage asserting more than its cited proof is a finding, not support.
- This is recorded for propagation and edits nothing (no manuscript change is authorized).
- **Scope of the resolution.** The reduction from U(3) × U(2) × U(1) to the Standard-Model group "carries the separate amplitude-scale-gauge/background-independence premises discussed in §4.6 and a specified charged matter action" (SM:344).
  - The amplitude-scale gauge acts by affine relabellings x ↦ λx + c of ℤ/q (SM:96). It uses the declared group of the alphabet (an R-MOD structure), not additivity of F.
  - SM:585 states that it "supplies at most the common-phase circle for the assumed observer action".
  - These premises are B4 and B5 below.

**B2: GR:699's reading. RESOLVED-OBSERVER.** GR:699 grounds equipartition in "the emergent boundary modes are harmonic (the [SM] wave equation)". Modes described as emergent are observer-level objects, so the step reads through SM Theorem 1 (observer level, NL5), which is consistent with GR:679 ("not on … A2–A5"). The harmonic property is NL5 at leading order, and it carries Theorem 1's observer-level hypotheses and the open bridge SM:232.

**B4: R11, the stabilizer reading under an affine offset. OPEN.**
- Under B1, the stabilizer is computed on the observer-level update.
- An affine substratum offset reaches the lift only through the uniform sector (A5-LA D2).
- SM does not state whether the observer-level update of SM:312 carries an offset term, and A5-Q4's question Q4b (which reading is physical) is not decided by the corpus.

**B5: R12, A6 typed additively. OPEN.**
- The kernel's A6 interface types link couplings as `V →+ V` (`OIBridge/BackgroundIndependence.lean`), so its link-coupled update is additive by construction.
- The ledger states that A6 "in the form formalized imposes no restriction on the rule" (Main:740 (xii)). That holds within the additive interface.
- No statement of A6 for a non-additive rule exists. For an affine rule, A6 needs an offset-transport law that the corpus does not state (A5-Q3).

## 2. Labels: controls K1 to K7

| Item | SUFF | Label | R-MOD | R-INV | Argument and layer |
|-|-|-|-|-|-|
| K1 finite-horizon representation, characterization | ALL | **NONE** | NONE | NONE | proved for every bijection ([K] `obsTheory_rule_independent`); no group structure used |
| K2 unitary dynamics; bounds on nonlinear state evolution | ALL | **NONE** | NONE | NONE | NL4, automatic for every bijection ([P]; S1 C-KOOP [EC]) |
| K3 bounded-speed propagation, no-signalling | ALL | **NONE** | NONE | NONE | the causal cone uses the stencil of (x) and (xiii) only (Main:370, :426) [P]. The identification of the cone with the physical light cone is open (Main:428) for every rule |
| K4 strong-CP bound on θ̄ | ALL (substratum step) | **NEEDS-NL5-ONLY** | same | same | φ⁻¹ = TφT holds for every rule in the (xiii) form ([K] SM Theorem 17, stencil abstract; SM:1227). The step to θ ∈ {0, π} (SM:667) is made in the T-invariant emergent gauge theory, an observer-level construction. It inherits that sector's conditions (H-link, H-cust, B4, B5) [P] |
| K5 long-wavelength massless isotropic linear propagation | none proved | **NEEDS-NL5-ONLY** | NEC-NL1, NEC-NL2 refuted | NEC refuted (also relative to `LIN_*`, `AFF_*`) | see §2.1 |
| K6 observed interacting-field nonlinearity | none proved | **UNDETERMINED** | UNDETERMINED | UNDETERMINED | the corpus reaches interacting emergent fields (Yang–Mills self-interaction, fermion-loop couplings, SM §6) only through the gauge chain, whose B4 and B5 are OPEN. No class has a proof either way |
| K7 gauge algebra and couplings (reported only, OQ-1) | none proved | **UNDETERMINED** | UNDETERMINED | UNDETERMINED | Theorem 5's stabilizer is NEEDS-NL5-ONLY (B1). The reduction to the Standard-Model group and its local promotion rest on B4 and B5 (OPEN), the amplitude-scale premise (an R-MOD relabelling structure) and the charged action |

### 2.1 K5 in detail, under each bridge reading

| | B-H | B-LW |
|-|-|-|
| SUFF | no class proved: the scalar NL1 and NL2 members fail M-8 (A5-PHYS §5.1 [P], on `main`; S1 C-PHYS reproduces the window branch [EC]); multi-component members are open (A5-PHYS N-a) | no class proved: B-LW keeps (L3), and no NL1 or NL2 proof under (L1-LW) is on record |
| NEC-NL1, NEC-NL2 | **refuted.** R_q (`R_{2^16}`) is not in `AFF_*` (UNIV-1 Proposition 1.4) and reproduces M-8's observed content at leading order under H-bridge, the declared extension, the background c = q/2 and H-R (A5-PHYS §5.4, [P], model-reviewed, on `main`) | **refuted.** Every condition of B-H implies the corresponding condition of B-LW ((L1) on all deviations implies (L1-LW) on the smooth ones; (L0), (L2), (L3) and (T) are unchanged), so R_q's B-H description also meets B-LW |
| NEEDS-NL5-ONLY | holds: SM Theorem 1 and Corollaries 1a and 1b derive the massless isotropic Klein–Gordon branch from observer-level hypotheses. Theorem 1a holds for every bijection, and Corollary 1a is [K] (`OIBridge/CubicIsotropy.lean`). No substratum class enters (audit F1, independently confirmed) | as for B-H; the observer-level route uses no bridge reading |

**Relabelling invariance.** The refutation survives R-INV: R_q is outside `AFF_*` under every site-wise relabelling (UNIV-1 Proposition 1.4). The refutation is therefore not an artefact of the declared group.

**Provenance and MS3.** R_q's provenance flag MS3 bars crediting it toward O3. It does not affect its use as a countermodel to necessity, which needs only that R_q satisfies the item and lies outside the class.

### 2.2 §A.31 pressure test of the favourable readings

K5's NEEDS-NL5-ONLY and the refuted necessity favour weakening. Each was pressure-tested:
- **(a) NEEDS-NL5-ONLY is conditional.** It rests on observer-level hypotheses that no rule is shown to supply: the Lemma 1c (iii) closure, Corollary 1b's observer-level centre-freeness and nearest-neighbour locality, and the bridge SM:232. It shows that A5 is not among the inputs of that proof. It does not show that any substratum, linear or not, realizes the observer-level wave dynamics. Koopman linearity (NL4) enters only Theorem 1a's identity and is not reported as NL5.
- **(b) The refutation rests on A5-PHYS §5.4.** That is a paper derivation with independent model review, on `main`. PRESERVATION records that "Independent mathematical verification beyond model review is outstanding for established-claim use". The refutation is therefore stated conditional on §5.4 at that layer. It is a research-record finding, not an established claim (§A.46 item 7).
- **(c) R_q's description holds only about c = q/2 and at amplitudes small against q.** A necessity claim must cover every satisfying rule, so one such member suffices to refute it under the stated bridge. A necessity claim under a different, stronger bridge rule is not tested here.
- **(d) No result favours retention.** No item received a NEC label.

## 3. Labels: audit rows with a positive use of A5

The frozen label set has no value for an item whose necessity is refuted but which is not proved for every rule. Such items take UNDETERMINED by the rule ("otherwise"), and the determination is recorded beside the label.

| Row | SUFF | Label | R-MOD / R-INV | Determination recorded |
|-|-|-|-|-|
| R5 state-independent coupling graph (Main:370; L4) | NL2 [EA] | UNDETERMINED (class-cutting) | R-MOD: SUFF-NL2. R-INV: SUFF-`AFF_*` (R-INV-E), since site-wise relabelling preserves the dependency graph and first differences in τ-coordinates are base-point independent | NEC-NL2 refuted by X-NL: for fixed other inputs, x_j ↦ ρ(x_j ⊕ c) is a bijection, so every edge occurs at every state, and X-NL is not in `AFF_*` (S1 C-XNL). The property fails for every reversible rule only partly: the SM:112 rule, and S1 at states with two maximal neighbours, have state-dependent graphs [P-here] |
| R7 Lemma 2, separability threshold, Corollaries 1 and 2 (specific realization) | NL2 [EA, reviewed] | UNDETERMINED | R-MOD: SUFF-NL2. R-INV: SUFF-`AFF_*` (R-INV-E), since site-wise relabellings act as local unitaries that respect the region split, and entanglement-breaking is invariant under them [EA-here] | no proof outside `AFF_*`; no necessity proof. The item concerns one realization |
| R9 wave-form selection (SM:224; Sub:159) | NL1 (the form); NL2 (the form plus a constant) | NEC-NL1, definitional | R-MOD: the item is the linear form itself. R-INV: holds only as R-INV-E (a relabelled linear rule has the form in its own coordinates) | definitional, and not a control, so it does not count toward O1. Machinery for K5, whose physical result is labelled above. Sub:159 is retained as a conditional model-specific derivation (owner Q1) |
| R11 gauge chain | Theorem 5: no substratum class (B1) | Theorem 5: NEEDS-NL5-ONLY. Reduction and promotion: UNDETERMINED | same under both readings | B4 and B5 OPEN |
| R12 A6 interface | NL1 links (kernel) | UNDETERMINED | same | B5 OPEN |
| R17 "visible and hidden run the same wave equation" (Sub:50) | NL1 (exact); NL2 (with a constant) | NEC-NL1, definitional | as R9 | as R9. An effective restatement would be NL5 at the observer level |
| R20 H-BD criterion (GR:128) | NL2 [EA, reviewed] | UNDETERMINED | R-MOD: SUFF-NL2. R-INV: SUFF-`AFF_*` (R-INV-E), since coset sizes are invariant under site-wise bijective relabelling | no characterization for non-affine rules. GR:679 states that part (b) does not use it |
| R23 Structure's classification criterion | NL2 (BFSS is non-affine) | NEC-NL2, definitional (the criterion is class membership) | R-MOD only. R-INV: not examined (a continuous matrix carrier, outside site-wise relabelling of a finite alphabet) | not a physical result and not a control |
| R24 StochasticInterface gap | every rule with a fixed point, plus uniform-offset affine rules (A5-LA B3.1) | UNDETERMINED (class-cutting) | same under both readings (relabelling conjugates fixed points to fixed points) | NEC refuted by R_q and S1, both non-affine with the fixed point 0. Fixed-point-free non-affine rules are not covered |
| R25 Hydro coarse-closure gate | NL2 (closure of degree ≤ 1) | UNDETERMINED | R-MOD: SUFF-NL2. R-INV: undetermined, because the gate's coarse variables are additive in the declared group and their transport under relabelling is not stated | not proved for non-affine rules |
| R28 no-backflow (NATIVE-PADIC-1) | LP (the item is equivalent to digit-level preservation, 1-Lipschitz, audit §4.2 [EA]) | UNDETERMINED (class-cutting) | R-MOD: digit levels of the declared ℤ/2ⁿ. R-INV: R-INV-E only, since levels are relative to the readout's structure | NEC-NL1 and NEC-NL2 refuted by S4's form e2, which is non-affine (selection result D3 witness) and level-preserving (S1 C-LP [EC]; [EA] for every q) |

## 4. Q-A verdict (frozen rule)

| | B-H | B-LW |
|-|-|-|
| NEC-NL1 items | K-items: none. Audit rows: R9 and R17, definitional and not counted toward O1 | same |
| NEC-NL2 items | K-items: none. Audit rows: R23, definitional, R-MOD only, not counted | same |
| NEC refuted | K5; R5, R24, R28 | same |

**SUFF classes.**
- K1 to K3: ALL; K4: ALL for its substratum step.
- K5, K6, K7: none proved.
- R5, R7, R20, R25: NL2. R9, R17: NL1 (NL2 with a constant). R12: NL1. R24: fixed-point rules. R28: LP.

**Q-A is PARTIAL.** K6, K7 and audit rows R5, R7, R11 (reduction), R12, R20, R24, R25 and R28 are UNDETERMINED under the frozen rule. Several of them carry a refuted necessity, recorded above.

No control (K1 to K6) received NEC-NL1 or NEC-NL2 under either reading or either bridge rule. That is a finding about the proofs on record. Per the owner, it is not by itself evidence for or against the necessity of fundamental linearity. The outcome is generated at S5 by §5's rules.

## 5. Record

- **No computation.** No script was run for S2.
- **Inputs used, all on `main`.** The S1 results; A5-PHYS §5.1 and §5.4; UNIV-1 Proposition 1.4; A5-LA D2 and B3.1; A5-Q3 and A5-Q4; the audit's §4.2; the selection result's D3 witnesses; and the papers at D.
- **Off `main` (provenance).** The selection result's D3 witness for S4 and X-NL's C-XNL result are on the plan's branch, at the frozen commit and at `68810862`.
- **Propagation.** B1's finding, that SM:428, :511 and :1432 state the stabilizer and linearity at substratum level beyond Theorem 5's proof, is recorded for propagation. No manuscript change is made or authorized.
