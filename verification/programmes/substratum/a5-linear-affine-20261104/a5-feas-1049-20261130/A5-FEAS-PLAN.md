# A5 feasibility plan (#1049): decision summary and bounded plan

**Standing: draft plan, revision 0. Model-written; not reviewed; not frozen; nothing authorized by it.** It needs one independent plan review and the owner's approval before execution. Because its outcomes bear on the posit ledger, freezing, amending or executing it needs the owner's approval each time (§A.50 items 2, 5 and 6). It adopts no premise, authorizes no retirement or replacement, and changes no manuscript or ledger.

- **Authority for drafting.** Owner `amaybaum`, #1049 comment 7289574909 (2026-11-30T19:33:03Z), quoted: "A5 retirement is now a prioritized research objective, not a predetermined conclusion." #1049 comment 7289631044 (2026-11-30T19:35:11Z), quoted: "Preserve established physical results, not necessarily the mathematical machinery originally used to derive them." and "Keep the feasibility plan concise and avoid unnecessary verification infrastructure."
- **Inputs.** The A5 dependency audit, revision 1 (rows R1 to R32, findings F1 to F6), and its independent review (ACCEPT-WITH-CORRECTIONS). Base `main` `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` (D); line citations are at D.
- **Goal link (§A.47).** #1049 (highest foundational priority, owner c.7289574909). The plan decides which established physical results require fundamental update linearity; whether a reversible nonlinear rule recovers emergent physical linearity; and whether cross-level dynamics gives a common account of further phenomena. From these it decides which of the three outcomes the evidence supports, or that it supports none. No outcome is expected or preferred.

## Part I. Decision summary for the owner

### A. Established (reviewed audit; layers as stated)

- **Results that use no form of substratum linearity.** The characterization and finite-horizon representation, readback and recurrence [K], [P]; the continuous path [K]; the causal cone and the Bell Corollary [P]; time reversal and θ ∈ {0, π} [K]; Corollary 1a's isotropy of any surviving quadratic symbol [K]; Theorem 1a's exact projection identity [P]. Koopman linearity, automatic for every bijection, is all these use.
- **Affine suffices.** Of 11 positive uses of A5, affine dynamics suffices without condition in 8 [EA], [P]. R24's kernel conclusion holds for every rule with a fixed point, the rounded rule included [K route]. R11 and R12 hold for affine rules only under readings the corpus does not state. No row fails for affine dynamics.
- **The propagation and gauge physics rests on emergent physical linearity.** On SM:312's reading, SM's observer-level route uses no A5. Its wave and gauge laws rest on an observer-level posit: an exact memoryless second-order linear closure (Lemma 1c (iii)). No rule, linear or not, is shown to supply it (SM:232) [P], reviewed.
- **What the exact linear rule cannot do.** All four records are owner-accepted, model-reviewed and off `main`:
  - native non-affine computation (COMP-2 [P], [EC]);
  - confined excitations (STRING-2 Theorem M [P]);
  - full-shell sampling (MIX-PHYS [P]);
  - a finite-range real conserved energy at d ≥ 2 (ENERGY-INV [P]).

  The scalar linear members do not supply the observer-level normalization under the declared bridge rule (A5-PHYS §5.1 [P], accepted, off `main`).
- **Level preservation.**
  - Every additive or affine rule over ℤ/p^k preserves its digit levels.
  - A rule does so exactly when its site map is 1-Lipschitz for the p-adic metric; integer-coefficient polynomial rules qualify.
  - The rounded rule R_q transfers deeper digits to every lower level in one step, for every q = 2ⁿ.

  These are [EA], with exhaustive single-site checks [EC], independently reviewed. Their cause is the pairing of the rule with the level structure of the readout, not linearity as such: 𝔽₂-linear product-level models transfer information across levels.

### B. Unresolved dependencies

1. **SM's level inconsistency.** SM:312 states the K-component linear update at observer level. SM:428 and SM:511 place the U(3) × U(2) × U(1) stabilizer at the substratum, which presupposes a complex-linear carrier. SM:1432 lists linearity in the substratum constitution.
2. **Audit Q2.** Is GR:699's harmonic-mode equipartition read through SM Theorem 1 (no A5) or through Sub:159 (A5)? GR:679 states A2 to A5 are unused.
3. **Audit Q4.** Ledger item (v) takes its numerical mixing motivation from the rounded rule, which item (vii) excludes.
4. **R11.** Which stabilizer reading carries the gauge outputs under an affine offset (A5-Q4 Q4b).
5. **R12.** A6 is typed additively (`V →+ V`); an affine rule needs an unstated offset-transport law.
6. **The bridge SM:232 and the closure posit.** These are open for every rule.

### C. Candidate physical mechanisms (each a candidate only, none supported as a mechanism)

- **M1. Emergent linearity at small amplitude about a background.** R_q about c = q/2 has a stable, massless, isotropic wave as its leading-order lift (A5-PHYS §5.4 [P]). Flag MS3 applies: R_q is built as a rounding of the linear rule.
- **M2. Threshold nonlinearity as a primitive for records and stable structures.** R_q computes AND with fan-out at amplitude 1 (COMP-2 [EC]) and has confined stationary breather lines (STRING-2 [P]). Record formation (C4) is absent.
- **M3. Cross-level transfer from non-level-preserving dynamics.** Under R_q deeper digits reach low readouts (W1 [EA]). Whether this supplies accessible randomness or memory over many steps is unexamined.
- **M4. A real conserved energy of a nonlinear rule.** None is known. R_q has no invariant of degree ≤ 2 in the computed instances (SM:294 [EC]).
- **M5. One property behind M1 to M4.** One candidate is "the rule does not preserve the level structure of its readout". Nothing on record supports it.

## Part II. The plan

### 1. Linearity notions (owner, Q3), used throughout and never interchanged

| Label | Notion |
|-|-|
| NL1 | fundamental update linearity: F additive over the alphabet group (A5) |
| NL2 | affine dynamics (`AFF`) |
| NL3 | cross-level linearity: the map from substratum to observer-level observables (for example a conditional expectation) is linear |
| NL4 | Koopman linearity: f ↦ f∘φ; holds for every bijection |
| NL5 | emergent physical linearity: an observer-level linear evolution law on a physically identified field, exact or to leading order |

Every verdict below names the notion it concerns. A result about NL4 is never reported as a result about NL5, nor NL5 as NL1.

### 2. Controls: established physical results to be preserved, fixed in advance

Per the owner's direction, results are preserved, not the machinery. Existing theorems remain true as conditional statements under their own hypotheses, and an alternative need not satisfy those hypotheses (Q-O9 ruling, #1049 c.7282173659).

| ID | Result to preserve | Evidence layer | How an alternative is checked |
|-|-|-|-|
| K1 | Finite-horizon quantum representation and the characterization theorem (Main §3.4) | [K] `obsTheory_rule_independent`; [P] | holds for every bijection; a check by citation |
| K2 | Unitary (permutation) dynamics on states and the bounds on nonlinear state evolution (Main:272) | [P]; empirical bounds [O] | NL4; holds for every bijection |
| K3 | Microscopic causal cone and the Bell ceiling of Main §3.3 | [P] | the alternative's stencil and (xiii) form |
| K4 | Time-reversal invariance of the second-order form (SM Theorem 17) | [K] | (xiii) form only |
| K5 | Long-wavelength massless, isotropic, linear propagation in d = 3 at observed amplitudes (interference; isotropy E4) | empirical, raw/direct [O]; corpus derivation conditional [P] | NL5 at leading order under the declared bridge rule (A5-PHYS H-bridge, (L0) to (L3), (T)), with a stated background |
| K6 | Observed interacting-field nonlinearity: light-by-light scattering, non-abelian self-interaction, gravitational nonlinearity | empirical [O] | the alternative must not imply exact NL5 for interacting fields |
| K7 | The observed gauge algebra su(3) ⊕ su(2) ⊕ u(1) and the measured couplings as empirical targets (owner ruling of #1049 c.7282352470) | empirical [O]; OI's derivation conditional (H-link, H-cust) [P] | reported, not required: no rule on record derives it without positing an observer-level linear update (A5-PHYS N-c) |

Every control is run on the exact linear rule first, as a known-answer control: K1 to K4 hold; K5 fails for scalar members under H-bridge (A5-PHYS §5.1); K7 is open.

### 3. The "most basic" criterion (§A.29), fixed before any result

Order the substratum classes by inclusion: NL1 ⊂ NL2 ⊂ level-preserving rules ⊂ all reversible rules in the (xiii) form. Among classes from which every control K1 to K6 follows:
1. prefer the class with the fewest additional named hypotheses, counted as ledger items plus observer-level posits;
2. on a tie, prefer the largest class (the weakest substratum restriction);
3. a hypothesis that restates observed content (K5 or K7) at the level where it is to be derived counts as an import (A5-PHYS (h3)), and a class that needs one is not ranked above one that does not.

This criterion is not revised after results are in.

### 4. Pre-registered questions and decision rules

Each question has its own verdict, generated from what its stages record. No expected outcome is stated.

**Q-A. Which established physical results genuinely require NL1?**
- *Object.* Each control K1 to K7, and each audit row with a positive use of A5 (R5, R7, R9, R11, R12, R17, R20, R23, R24, R25, R28).
- *Method.* For each, find the largest class among NL1, NL2, level-preserving and all reversible rules in which a proof exists, and the smallest class in which a countermodel exists. Paper derivation, plus the small exact checks of §7.
- *First items.* Resolve dependencies B1 (whether Theorem 5's stabilizer needs a complex-linear substratum or only the NL5 update of SM:312), B2, B4 and B5.
- *Labels per item.*
  - NEEDS-NL1: proof under NL1, and a countermodel in NL2 \ NL1.
  - NEEDS-NL2: proof under NL2, and a countermodel among level-preserving or reversible rules outside NL2.
  - NEEDS-NL5-ONLY: proof from observer-level hypotheses with no substratum class restriction.
  - NONE: proof for all reversible rules.
  - UNDETERMINED: otherwise.
- *Verdict.* The list of NEEDS-NL1 items. Q-A is DECIDED when no item is UNDETERMINED, and PARTIAL otherwise.

**Q-B. Can reversible nonlinear dynamics recover NL5?**
- *Object.* Only candidates already on record (A5-PHYS classes W4 and X1, member R_q), with the exact linear rule as a control. No new candidate rule is introduced.
- *Target.* At a stated background, the rule's trace-out satisfies Corollary 1b's observer-level hypotheses and Lemma 1c (iii)'s closure:
  - at leading order (NL5-LO), under the declared bridge rule;
  - or exactly (NL5-EXACT).
- *Method.* Paper derivation of the leading-order kernel, and small exact computations of the projected kernel K_m for R_q at small q and L (§7).
- *Labels per member.*
  - RECOVERED-EXACT or RECOVERED-LO: the target holds and the derivation uses no property inherited from the linear formula.
  - RECOVERED-LO-FLAGGED: it holds, but only through that provenance (flag MS3).
  - NOT-RECOVERED: an obstruction is proved for the member.
  - UNDETERMINED: otherwise.

  A failure of one member rejects only that member, unless an obstruction is proved for the class (owner ruling, #1049 c.7282352470).
- *Verdict.* The best label over members, with its flags.

**Q-C. Can recursive substates and cross-level dynamics give a common account of further phenomena?**
- *Step C1 (first, finite).* Test the level-preservation criterion of the reviewed audit (§4.2) on the exact linear rule, one affine rule, one integer-coefficient polynomial rule (preserving control) and R_q, at q = 2ⁿ:
  - (i) does the rule preserve each level? (exact);
  - (ii) if not, over t steps on small lattices, does the readout mod 2^m depend on initial digits at or above m (exhaustive dependence test)?
- *Step C2 (finite, only if C1 finds multi-step transfer for some member).* For each candidate phenomenon (emergent linearity, a real conserved quantity, record formation in the sense of C4, stable localized structures), determine on the same member whether the phenomenon is present, and whether it is present or absent on a level-preserving control with otherwise matched form.
- *Step C3 (paper only, only if C2 supports a link).* Whether the finite statement extends to the inverse limit. Uncountability is treated as a separate ingredient, and this step decides nothing about C1 or C2.
- *Labels.*
  - COMMON-PROPERTY-SUPPORTED: one stated property (fixed at C1, before C2 runs) is shown, by proof or by exhaustive computation within bounds, to accompany at least two phenomena on the same rule, with each phenomenon absent on the matched control.
  - NOT-SUPPORTED: no two phenomena are linked.
  - UNDETERMINED: otherwise.

  BRIDGE-2's gaps (operational separation, causality, continuous effective transformations, accessible randomness, record formation; #914 c.7289698432) are reported where a phenomenon touches one. They are not success criteria, and Q-C does not test a quantum reconstruction.

### 5. Outcomes and the evidence that would establish each

| Outcome | Established when | Consequence (owner, c.7289631044) |
|-|-|-|
| O1: NL1 physically necessary | Q-A labels at least one of K1 to K6 NEEDS-NL1, and Q-B gives no RECOVERED label that covers it. Stronger justification also needs a physical motivation that is not a group operation or a distinguished state (A5-PHYS found none) | retain A5 with stronger justification |
| O2: only NL5 necessary | Q-A labels every one of K1 to K6 NONE, NEEDS-NL5-ONLY or NEEDS-NL2 (a NEEDS-NL2 item is reported as a separate affine finding), with none UNDETERMINED; Q-B gives no unflagged RECOVERED label | weaken A5 to a named observer-level condition (the NL5 closure), stated with its scope |
| O3: nonlinear dynamics preserves the results and explains more | Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY; Q-B gives RECOVERED-LO or RECOVERED-EXACT, unflagged, for a member that also passes K1 to K6; and at least one independent prediction or postdiction (§6) | a scientific basis for retiring A5, for the owner to decide |
| No outcome | none of the above | report the open nodes |

The first matching row, read top to bottom, is the verdict. No row is preferred.

### 6. Independent prediction (§A.29) required for O3

An alternative supports O3 only if it delivers at least one prediction or postdiction beyond the problem it was chosen to fix. That excludes the controls and the M-8 target. The prediction must:
- be stated before it is computed;
- concern a quantity that the exact linear rule gets wrong or leaves undetermined;
- be checkable against a raw or direct observation (§A.24), or against an established result the alternative was not built to reproduce;
- have a countercontrol on the exact linear rule.

A candidate that can be adjusted to fit any outcome is rejected. Q-C's phenomena qualify only if they satisfy this paragraph.

### 7. Stages, checkpoints and resources

| Stage | Content | Checkpoint |
|-|-|-|
| S0 | One independent plan review; owner approval and freeze | review verdict; owner decision |
| S1 | Known-answer controls: level preservation for the linear, affine and polynomial controls; W1 for R_q; A5-PHYS §5.1 on one small instance; Koopman identity | results committed before any S2 to S4 verdict; a failed control voids the dependent verdicts |
| S2 | Q-A | per-item labels committed |
| S3 | Q-B | per-member labels committed |
| S4 | Q-C steps C1, then C2 and C3 as gated | C1 property statement committed before C2 runs |
| S5 | Verdicts by §4 and §5's rules | verdict text generated from the labels |
| S6 | One independent result review | review verdict |
| S7 | Owner | decision |

- **Resources.** Paper derivations, and small exact computations in integer or rational arithmetic only:
  - alphabets q ≤ 16;
  - lattices with at most 2^24 states per exhaustive run, or single-site and short-horizon censuses on larger lattices;
  - d ≤ 3;
  - horizons ≤ 16.
- **Excluded.** Lean builds, CI dispatch and new verification tooling. Scripts and outputs are kept with digests beside the record.
- **Reviews.** One plan review (S0) and one result review (S6), by a non-author.

| Property the plan asserts | Checkpoint that measures it |
|-|-|
| controls green before verdicts | S1 commit precedes S2 to S5 commits |
| criterion of §3 and C1's property fixed before results | the freeze at S0; C1 commit precedes C2 |
| no new candidate rule | S3 member list equals the A5-PHYS record's |
| resource bound | recorded state counts and horizons per script |

### 8. Owner questions

1. Is K7 a reported target only, as drafted, or must an alternative meet it for O3?
2. May Q-A resolve dependency B1 by a reading of SM alone, or does that resolution need its own reviewed unit?
3. Is the declared bridge rule of A5-PHYS (H-bridge, (L0) to (L3), (T)) the one Q-B uses, or may Q-B also use a weaker reading, stated in advance?
4. Should A5-PHYS, COMP-2, STRING-2, MIX-PHYS and ENERGY-INV land on `main` before S2, so that the plan's inputs are verifiable from `main` (§A.42, §A.46 item 7)?
5. Does Q-C's step C3 (the inverse limit) belong in this plan, or should it wait for the deferred SUBSTATE-NL decision?

### 9. Not authorized by this plan

The plan does not authorize, propose or imply any of the following:
- retirement, weakening or replacement of A5;
- adoption of any premise, mechanism or candidate rule;
- manuscript, ledger, Lean or registry changes;
- SUBSTATE-NL work;
- a quantum reconstruction.
