# A5 feasibility plan (#1049): decision summary and bounded plan

**Standing: draft plan, revision 1. Model-written; plan review REVISE (sha256 `674a6f775cd90cc43f58601f3cfe00e5d3c6f02e59be5009cbcb05e68e05aa29`), whose corrections are applied (§11); not frozen; nothing authorized by it.** A targeted re-check of the revised §4 and §5 and the owner's approval are needed before execution. Because its outcomes bear on the posit ledger, freezing, amending or executing it needs the owner's approval each time (§A.50 items 2, 5 and 6). It adopts no premise, authorizes no retirement or replacement, and changes no manuscript or ledger.

- **Authority for drafting.** Owner `amaybaum`, #1049 comment 7289574909 (2026-11-30T19:33:03Z), quoted: "A5 retirement is now a prioritized research objective, not a predetermined conclusion." #1049 comment 7289631044 (2026-11-30T19:35:11Z), quoted: "Preserve established physical results, not necessarily the mathematical machinery originally used to derive them." and "Keep the feasibility plan concise and avoid unnecessary verification infrastructure."
- **Inputs.** The A5 dependency audit, revision 1 (rows R1 to R32, findings F1 to F6), and its independent review (ACCEPT-WITH-CORRECTIONS). Base `main` `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` (D); line citations are at D.
- **Goal link (§A.47).** #1049 (highest foundational priority, owner c.7289574909). The plan decides which established physical results require fundamental update linearity; whether a reversible nonlinear rule recovers emergent physical linearity; and whether cross-level dynamics gives a common account of further phenomena. From these it decides which of the three outcomes the evidence supports, or that it supports none. No outcome is expected or preferred.

## Part I. Decision summary for the owner

### A. Findings of the reviewed audit (on the audit's branch, not yet on `main`; layers as stated; §A.46 item 1)

- **Results that use no form of substratum linearity.** The characterization and finite-horizon representation, readback and recurrence [K], [P]; the continuous path [K]; the causal cone and the Bell Corollary [P]; time reversal and θ ∈ {0, π} [K]; Corollary 1a's isotropy of any surviving quadratic symbol [K]; Theorem 1a's exact projection identity [P]. These use at most Koopman linearity (NL4), and for Theorem 1a a linear projection (NL3); the causal cone and Corollary 1a use no linearity of the dynamics.
- **Affine suffices.** Of 11 positive uses of A5, affine dynamics suffices without condition in 8 [EA], [P]. R24's kernel conclusion holds for every rule with a fixed point, the rounded rule included [K] lemma, [EA] application. R11 and R12 hold for affine rules only under readings the corpus does not state. No row fails for affine dynamics.
- **The propagation and gauge physics rests on emergent physical linearity.** On SM:312's reading, SM's observer-level route uses no A5. Its wave and gauge laws rest on an observer-level posit: an exact memoryless second-order linear closure (Lemma 1c (iii)). No rule, linear or not, is shown to supply it (SM:232) [P], reviewed.
- **What the exact linear rule cannot do (accepted, off `main`, not established; §A.46 item 7).** All four records are owner-accepted and model-reviewed:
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

- **M1. Emergent linearity at small amplitude about a background (NL5 at leading order).** R_q about c = q/2 has a stable, massless, isotropic wave as its leading-order lift (A5-PHYS §5.4 [P]). Flag MS3 applies: R_q is built as a rounding of the linear rule.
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
| K3 | Bounded-speed causal propagation and operational no-signalling | empirical, raw/direct [O]; corpus route: the causal cone of Main §3.3 [P] | the alternative's stencil and (xiii) form give the cone; the Bell ceiling (Main:424) is a theorem about screened completions and is reported, not preserved |
| K4 | The strong-CP bound on θ̄ (neutron electric dipole moment) | empirical, raw/direct [O]; corpus route: SM Theorem 17 [K] and θ ∈ {0, π} (SM:643, :667) [P] | (xiii) form for the corpus route; the θ = π branch is stated as the corpus states it |
| K5 | Long-wavelength massless, isotropic, linear propagation in d = 3 at observed amplitudes (interference; isotropy E4) | empirical, raw/direct [O]; corpus derivation conditional [P] | NL5 at leading order under the declared bridge rule (A5-PHYS H-bridge, (L0) to (L3), (T)), with a stated background |
| K6 | Observed interacting-field nonlinearity: light-by-light scattering, non-abelian self-interaction, gravitational nonlinearity | empirical [O] | the alternative must not imply exact NL5 for interacting fields |
| K7 | The observed gauge algebra su(3) ⊕ su(2) ⊕ u(1) and the measured couplings α_s(M_Z), sin²θ_W(M_Z) and α(M_Z) in the MS-bar scheme, with any GUT normalization stated, as empirical targets (owner ruling of #1049 c.7282352470) | empirical [O]; OI's derivation conditional (H-link, H-cust) [P] | reported, not required: no rule on record derives it without positing an observer-level linear update (A5-PHYS N-c) |

Every control is run on the exact linear rule first. Known answers: K1 to K4 hold, for every rule in the (xiii) form, so they do not discriminate between classes; K5 fails for scalar members under H-bridge (A5-PHYS §5.1). K6 has no known answer (the linear rule's leading-order lift is a free field; whether its trace-out has interacting emergent fields is open), so it is recorded at S1 and is not a known-answer control; K7 is open.

### 3. The "most basic" criterion (§A.29), fixed before any result

Order the substratum classes by inclusion: NL1 ⊂ NL2 ⊂ rules preserving the digit levels of ℤ/p^k (q = p^k, k ≥ 2), relative to the readout's level structure ⊂ all reversible rules in the (xiii) form. Among classes from which every control K1 to K6 follows:
Applied in this order:
1. a class that needs an import (a hypothesis that restates observed content, K5 or K7, at the level where it is to be derived; A5-PHYS (h3)) ranks below every class that does not;
2. then prefer the class with the fewest additional hypotheses, counted one per entry of the hypothesis list fixed at freeze (ledger items (i) to (xvi) and the named observer-level hypotheses of SM: H-μ(φ,Θ), nearest-neighbour locality, observer-level centre-freeness, the Lemma 1c (iii) closure, H-bridge clauses, H-link, H-cust); a hypothesis not on the list counts one per named clause, and clauses are not bundled;
3. on a tie, prefer the largest class.

The import guard and the provenance flag (MS3) apply to NL1 derivations exactly as to alternatives (owner, c.7282352470: 'A5 must not receive preferential treatment'): a derivation in which Sub:159 adopts A5 and the wave form then follows is checked for MS3 in the same way as R_q.

§3 selects the class named in the O2 or O3 consequence, and the class to which an O1 consequence applies.

The criterion's ranking on the record at D, before Q-A to Q-C, is stated at freeze, so that later results show what they changed.

This criterion is not revised after results are in.

### 4. Pre-registered questions and decision rules

Each question has its own verdict, generated from what its stages record. No expected outcome is stated.

**Q-A. Which established physical results genuinely require NL1?**
- *Object.* Each control K1 to K7, and each audit row with a positive use of A5 (R5, R7, R9, R11, R12, R17, R20, R23, R24, R25, R28).
- *Method.* For each, find the largest class among NL1, NL2, rules preserving the digit levels of ℤ/p^k (as scoped in §3) and all reversible rules in which a proof exists, the smallest class in which a countermodel exists, and whether a necessity proof (NEC-NL1, NEC-NL2) exists. Paper derivation, plus the small exact checks of §7.
- *First items.* Resolve dependencies B1 (whether Theorem 5's stabilizer needs a complex-linear substratum or only the NL5 update of SM:312), B2, B4 and B5.
- *Labels per item.*
  - SUFF-⟨class⟩: the largest of NL1, NL2, rules preserving the digit levels of ℤ/p^k (as scoped in §3) and all reversible rules in the (xiii) form for which the item is proved for every member. This is a sufficiency boundary; it is reported and is not an input to §5.
  - NEC-NL1 (NEC-NL2): a proof that every reversible rule in the (xiii) form that satisfies the item, under the stated bridge rule and the item's other hypotheses, lies in NL1 (NL2). A countermodel outside a class shows only that the class does not guarantee the item; it is not a necessity proof.
  - NEEDS-NL5-ONLY: proof from observer-level hypotheses with no substratum class restriction.
  - NONE: proof for all reversible rules.
  - UNDETERMINED: otherwise.
- *Verdict.* The lists of NEC-NL1 and NEC-NL2 items, and the SUFF class of every item. Q-A is DECIDED when no item is UNDETERMINED, and PARTIAL otherwise.

**Q-B. Can reversible nonlinear dynamics recover NL5?**
- *Object.* Only candidates already on record (A5-PHYS classes W4 and X1, member R_q), with the exact linear rule as a control. No new candidate rule is introduced.
- *Target.* At a stated background, the rule's trace-out satisfies Corollary 1b's observer-level hypotheses and Lemma 1c (iii)'s closure:
  - at leading order (NL5-LO), under the declared bridge rule;
  - or exactly (NL5-EXACT).
- *Method.* Paper derivation of the leading-order kernel, and small exact computations of the projected kernel K_m for R_q at small q and L (§7). Exact computations at small q and L support only the instances computed; a RECOVERED-LO label requires a paper derivation of the leading-order kernel, and computations serve as checks of it.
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
- *Step C2 (finite, only if C1 finds multi-step transfer for some member).* For each candidate phenomenon (emergent linearity, a real conserved quantity, record formation in the sense of C4, stable localized structures), determine on the same member whether the phenomenon is present, and whether it is present or absent on a level-preserving control with otherwise matched form. The matched control is fixed in the C1 commit. The default is the exact linear rule with α = 3⁻¹ mod 2ⁿ, the level-preserving rule closest in form to R_q (3 is a unit mod 2ⁿ).
- *Step C3 (paper only, only if C2 supports a link).* Whether the finite statement extends to the inverse limit. Uncountability is treated as a separate ingredient, and this step decides nothing about C1 or C2.
- *Labels.*
  - COMMON-PROPERTY-SUPPORTED: one stated property (fixed at C1, before C2 runs) is shown, by proof or by exhaustive computation within bounds, to accompany at least two phenomena on the same rule, with each phenomenon absent on the matched control.
  - NOT-SUPPORTED: no two phenomena are linked.
  - UNDETERMINED: otherwise.

  BRIDGE-2's gaps (operational separation, causality, continuous effective transformations, accessible randomness, record formation; #914 c.7289698432) are reported where a phenomenon touches one. They are not success criteria, and Q-C does not test a quantum reconstruction.

### 5. Outcomes and the evidence that would establish each

| Outcome | Established when | Consequence (owner, c.7289631044) |
|-|-|-|
| O1: NL1 or NL2 physically necessary | Q-A labels at least one of K1 to K6 NEC-NL1 or NEC-NL2 (reported separately) | retain A5 (its affine form if only NEC-NL2 items occur), with the necessity proof as the stronger justification; whether a physical motivation beyond the proof exists is reported (A5-PHYS found none) |
| O2: only NL5 necessary | Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY, with none UNDETERMINED, and the O3 row's conditions are not all met | weaken A5 to a named observer-level condition (the NL5 closure), stated with its scope |
| O3: nonlinear dynamics preserves the results and explains more | Q-A as for O2; Q-B gives RECOVERED-LO or RECOVERED-EXACT, unflagged, for a member that also passes K1 to K6; and at least one independent prediction or postdiction (§6) | a scientific basis for retiring A5, for the owner to decide |
| No outcome | none of the above | report the open nodes |

The first matching row, read top to bottom, is the verdict. No row is preferred.

Reachability at freeze. On the record at D, O1 needs a class-wide necessity proof, and O3 needs an unflagged Q-B member. Every on-record member (W4, W3, X1) reduces to R_q, which carries MS3, so O3 is unreachable within this plan unless the owner admits one test member (owner question 6). The verdict space is stated at freeze as either {O1, O2, O3, no outcome} or {O1, O2, no outcome}.

### 6. Independent prediction (§A.29) required for O3

An alternative supports O3 only if it delivers at least one prediction or postdiction beyond the problem it was chosen to fix. That excludes the controls and the M-8 target. The prediction must:
- be stated, with its tolerance, in a commit that precedes any S3 computation on the member, which fixes the member's parameters (q, background, bridge reading) at the same commit;
- concern a quantity that the exact linear rule gets wrong or leaves undetermined;
- be checkable against a raw or direct observation (§A.24), or against an established result the alternative was not built to reproduce;
- have a countercontrol on the exact linear rule.

A candidate is rejected if, within its admissible parameter range, both the prediction and its negation are attainable. A postdiction against an internal established result counts on the consistency axis only (§A.23). Q-C's phenomena qualify only if they satisfy this paragraph.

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
6. May Q-B add one test member, fixed and named at freeze, that is non-affine and not constructed from the linear formula (A5-PHYS N-b), as a test object and not a premise? Without it, O3 is unreachable by construction (§5).

### 9. Not authorized by this plan

The plan does not authorize, propose or imply any of the following:
- retirement, weakening or replacement of A5;
- adoption of any premise, mechanism or candidate rule;
- manuscript, ledger, Lean or registry changes;
- SUBSTATE-NL work;
- a quantum reconstruction.

### 10. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| A5-PHYS report r1.1 `5990f8fa` (PR #1690): §5.1, §5.4, N-b, N-c, H-bridge, (h3), MS3 | K5's known answer; Q-B's bridge rule, members and flag; §3's import guard | support off `main` (gap) |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924`, MIX-PHYS `13929ede`, ENERGY-INV `cc826415` | Part I A; candidate mechanisms M2 to M4 | support off `main` (gap) for Part I's statements; no §4 or §5 rule consumes them |
| The A5 dependency audit, revision 1, and its two reviews (branch of draft PR #1691) | Part I; Q-A's item list; Q-C's criterion | support off `main` (gap) |
| Owner comments #1049 c.7289373663, c.7289574909, c.7289631044, c.7282173659, c.7282352470; #914 c.7289698432; #873 c.7289372272 | authority, rulings, scope | provenance of authority |
| `main` at D: Main, SM, Substratum, GR; the kernel; the recursive-substates and NATIVE-PADIC-1 records | controls and their corpus routes; C1's known answers | support on `main` |

Remedy named for the gaps: owner question 4 (land the records before S2).

### 11. Corrections in revision 1

Applied as the plan review states them (old → new): Q-A's labels replaced by SUFF-⟨class⟩, NEC-NL1 and NEC-NL2, and the verdict; outcome rows O1 to O3 rewritten, with the O3 exclusion in O2 and the reachability paragraph; K3, K4, K6's known answer and K7's scale and normalization; §3's rule order, hypothesis count, MS3 symmetry for NL1, use in §5, statement at freeze and scope of the level-preserving class; Q-B's limit on exact computations; Q-C's matched control; §6's commit timing, tolerance and reject test; Part I's heading A, the NL3 precision, the ENERGY-INV group's standing, "[K] lemma, [EA] application" and M1's label; owner question 6; and the §A.42 item 8 table (§10).
