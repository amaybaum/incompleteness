# A5 feasibility plan (#1049): decision summary and bounded plan

**Standing: draft plan, revision 7. Model-written; not frozen; nothing authorized by it.** Revision 7 applies the joint check of revision 6 and the selection round (sha256 `88233695abc4e2796e752f3446879071647f938c9f9ebdc6e708099460e77efd`, REVISE, text only; §17): S1 was selected, P-S1 is not credited, and the verdict space at freeze is {O1, O2, inconclusive}. Revision 6 recorded the owner's decisions at #1049 c.7291778542 (§16). Revision 5 applied the criteria review of revision 4 (sha256 `499384aa03529c2644fb7a85b0f318534790543c1be4630eea0f417ca20aae15`, REVISE, text only; §15), and its diff check returned ACCEPT. Revision 3 (branch head `ddcf414d`) applied the joint review of X-NL. Following the owner's choice of option (b) (#1049 c.7290887284), revision 4 adds a motivation section (§0), the two readings of A5 (§1a) and the candidate-selection criteria (§4c); it selects and evaluates no candidate (§14). The steps that follow are: one bounded selection round (the owner decided D7 at c.7291778542); a joint check of plan and candidate; and presentation of both to the owner for freeze and execution approval. Because its outcomes bear on the posit ledger, freezing, amending or executing it needs the owner's approval each time (§A.50 items 2, 5 and 6). It adopts no premise, authorizes no retirement or replacement, and changes no manuscript or ledger.

- **Authority for drafting.** Owner `amaybaum`, #1049 comment 7289574909 (2026-11-30T19:33:03Z), quoted: "A5 retirement is now a prioritized research objective, not a predetermined conclusion." #1049 comment 7289631044 (2026-11-30T19:35:11Z), quoted: "Preserve established physical results, not necessarily the mathematical machinery originally used to derive them." and "Keep the feasibility plan concise and avoid unnecessary verification infrastructure."
- **Owner rulings on revision 1** (`amaybaum`, 2026-11-30, recorded at #1049 comment 7290295264), quoted: "Approve the plan's direction. Incorporate the rulings below before final freeze and execution approval." The rulings on owner questions 1 to 6 are quoted where they apply (§2, §4, §4a, §4b, §7, §10) and listed in §8.
- **Owner decisions on revision 3** (`amaybaum`, #1049 comment 7290887284, 2026-11-30T20:25:15Z), quoted: "Confirmed in my own words: authorize the motivation section, option (b) with one bounded candidate-selection round, and reporting both modular and relabelling-invariant formulations of A5." and "Preserve X-NL and its negative findings unchanged. Fix and independently review the new selection criteria before evaluating the candidate." and "Freeze and execution approval remain deferred until the revised plan and candidate are presented together. No retirement or new physical premise is authorized."
- **Inputs.** The A5 dependency audit, revision 1 (rows R1 to R32, findings F1 to F6), and its independent review (ACCEPT-WITH-CORRECTIONS). Base `main` `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` (D); line citations are at D.
- **Goal link (§A.47).** #1049 (highest foundational priority, owner c.7289574909). The plan decides which established physical results require fundamental update linearity; whether a reversible nonlinear rule recovers emergent physical linearity; and whether cross-level dynamics gives a common account of further phenomena. From these it decides which of the three outcomes the evidence supports, or that it supports none. No outcome is expected or preferred.
- **Safeguards** (owner, quoted): "Koopman linearity is not emergent physical linearity. Mathematical necessity under a specified bridge is not unconditional physical necessity. Evidence supporting retirement is not authorization to retire A5. The study must also allow an inconclusive outcome." Every label and verdict of this plan is read under these four sentences: NL4 results are never reported as NL5; NEC labels are stated per bridge reading and are not claims of unconditional necessity; O3 is evidence for the owner, not an authorization; and the inconclusive row of §5 is a permitted verdict.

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

### 0. Motivation: the dual-emergence hypothesis

Owner (#1049 c.7290887284), quoted: "The deeper hypothesis motivating this investigation is that quantum linearity and gravitational nonlinearity may emerge from a common underlying reality. Neither is assumed to be more fundamental in advance." Nothing in this section is a premise, a success criterion or evidence. It records why the questions of §4 are asked, and it constrains no label or verdict.

**(i) External analogies [O].**
- General relativity is nonlinear: the gravitational field acts as its own source.
- M-theory's matrix formulations (BFSS) have nonlinear, quartic commutator interactions among their matrix degrees of freedom (Str:300), while their quantum state still evolves linearly.
- Nonlinear effective laws can also emerge from linear microscopic dynamics, as in the Hartree and Gross–Pitaevskii mean-field limits of linear many-body quantum mechanics.

These examples fix no direction of emergence.

**(ii) OI's internal findings, with status.**

| Finding | Status |
|-|-|
| ENERGY-INV: the exact linear rule has no finite-range real additive conserved density at d ≥ 2 | owner-accepted, model-reviewed, off `main` |
| STRING-2: the linear rule confines no finitely supported excitation to moving tubes; R_q has confinement without strings | owner-accepted, model-reviewed, off `main` |
| COMP-2: linear and affine rules are computationally closed under the stated read; R_q has a native AND | owner-accepted, model-reviewed, off `main` |
| MIX-PHYS: the exact linear rule fails single-cycle shell ergodicity | owner-accepted, model-reviewed, off `main` |
| Level preservation: additive and affine rules preserve digit levels; R_q transfers deeper digits to every lower level | [EA], [EC], independently reviewed; audit on the plan's branch, not on `main` |
| X-NL: under a uniform hidden prior, no single deep digit is recoverable from the 27 readouts at t = 1 (exact), and none is detectable in the centre's readout history for t ≤ 6 (sampled at n = 4 on a 9³ torus, at the noise floor) | a reviewer's computation before freeze, exact at t = 1 and numerical after; not an execution result (§13) |
| A5 is additivity over the declared group ℤ/q, which no posit derives; every reading found to force linearity names a group operation or a distinguished state | joint review §6; A5-PHYS (accepted, off `main`) |

### 1. Linearity notions (owner, Q3), used throughout and never interchanged

| Label | Notion |
|-|-|
| NL1 | fundamental update linearity: F additive over the alphabet group (A5) |
| NL2 | affine dynamics (`AFF`) |
| NL3 | cross-level linearity: the map from substratum to observer-level observables (for example a conditional expectation) is linear |
| NL4 | Koopman linearity: f ↦ f∘φ; holds for every bijection |
| NL5 | emergent physical linearity: an observer-level linear evolution law on a physically identified field, exact or to leading order |

Every verdict below names the notion it concerns. A result about NL4 is never reported as a result about NL5, nor NL5 as NL1.

### 1a. The two readings of A5, both reported, neither adopted (owner, c.7290887284)

| Reading | Content |
|-|-|
| R-MOD | NL1 and NL2 over the declared alphabet group ℤ/q (A5 as formalized) |
| R-INV | `LIN_*` and `AFF_*`: linear or affine under some site-wise relabelling onto an abelian group |
| R-INV-P (within R-INV) | linear or affine under a group structure that is independently physically justified, stated before the result |
| R-INV-E (within R-INV) | the mere existence of some group structure under which the rule is linear or affine |

Owner, quoted: "Prefer a relabelling-invariant formulation of A5 ... However, distinguish linearity under an independently justified physical group structure from the mere mathematical existence of some group structure under which the dynamics becomes linear. Report both the modular and relabelling-invariant readings. Do not adopt either as a replacement posit yet." Every Q-A label is reported under R-MOD and R-INV, and R-INV results state whether they hold under R-INV-P or only under R-INV-E. No reading is adopted as a posit by this plan.

### 2. Controls: established physical results to be preserved, fixed in advance

Per the owner's direction, results are preserved, not the machinery. Existing theorems remain true as conditional statements under their own hypotheses, and an alternative need not satisfy those hypotheses (Q-O9 ruling, #1049 c.7282173659).

| ID | Result to preserve | Evidence layer | How an alternative is checked |
|-|-|-|-|
| K1 | Finite-horizon quantum representation and the characterization theorem (Main §3.4) | [K] `obsTheory_rule_independent`; [P] | holds for every bijection; a check by citation |
| K2 | Unitary (permutation) dynamics on states and the bounds on nonlinear state evolution (Main:272) | [P]; empirical bounds [O] | NL4; holds for every bijection |
| K3 | Bounded-speed causal propagation and operational no-signalling | empirical, raw/direct [O]; corpus route: the causal cone of Main §3.3 [P] | the alternative's stencil and (xiii) form give the cone; the Bell ceiling (Main:424) is a theorem about screened completions and is reported, not preserved |
| K4 | The strong-CP bound on θ̄ (neutron electric dipole moment) | empirical, raw/direct [O]; corpus route: SM Theorem 17 [K] and θ ∈ {0, π} (SM:643, :667) [P] | (xiii) form for the corpus route; the θ = π branch is stated as the corpus states it |
| K5 | Long-wavelength massless, isotropic, linear propagation in d = 3 at observed amplitudes (interference; isotropy E4) | empirical, raw/direct [O]; corpus derivation conditional [P] | NL5 at leading order under each bridge reading of §4a (B-H and B-LW), reported in separate columns, with a stated background |
| K6 | Observed interacting-field nonlinearity: light-by-light scattering, non-abelian self-interaction, gravitational nonlinearity | empirical [O] | the alternative must not imply exact NL5 for interacting fields |
| K7 | The observed gauge algebra su(3) ⊕ su(2) ⊕ u(1) and the measured couplings α_s(M_Z), sin²θ_W(M_Z) and α(M_Z) in the MS-bar scheme, with any GUT normalization stated, as empirical targets (owner ruling of #1049 c.7282352470) | empirical [O]; OI's derivation conditional (H-link, H-cust) [P] | reported, not required. Owner (OQ-1), quoted: "Reported target only. Failure to derive K7 must not automatically prevent O3, but it remains an unresolved obligation before actual retirement." No rule on record derives it without positing an observer-level linear update (A5-PHYS N-c) |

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
- *First items.* Resolve dependencies B1, B2, B4 and B5. B1 (whether Theorem 5's stabilizer needs a complex-linear substratum or only the NL5 update of SM:312) is resolved read-only, by a reading of SM within this study (owner OQ-2: "If the inconsistency cannot be resolved unambiguously, report it as open."). Its label is RESOLVED-OBSERVER, RESOLVED-SUBSTRATUM or OPEN; OPEN is a permitted result and blocks no other item.
- *Labels per item.*
  - SUFF-⟨class⟩: the largest of NL1, NL2, rules preserving the digit levels of ℤ/p^k (as scoped in §3) and all reversible rules in the (xiii) form for which the item is proved for every member. This is a sufficiency boundary; it is reported and is not an input to §5.
  - NEC-NL1 (NEC-NL2): a proof that every reversible rule in the (xiii) form that satisfies the item, under the stated bridge rule and the item's other hypotheses, lies in NL1 (NL2). A countermodel outside a class shows only that the class does not guarantee the item; it is not a necessity proof.
  - NEEDS-NL5-ONLY: proof from observer-level hypotheses with no substratum class restriction.
  - NONE: proof for all reversible rules.
  - UNDETERMINED: otherwise.
- *Readings.* Every label is reported under R-MOD and R-INV (§1a), and R-INV results state whether they hold under R-INV-P or only R-INV-E.
- *Relabelling invariance.* Each NEC label is also stated relative to `LIN_*` and `AFF_*` (some site-wise relabelling onto an abelian group). A NEC-NL1 or NEC-NL2 item that does not survive as NEC relative to `LIN_*` or `AFF_*` is reported as dependent on the declared group structure of the alphabet, which no posit justifies, and does not count toward O1.
- *Verdict.* The lists of NEC-NL1 and NEC-NL2 items, each per bridge reading, and the SUFF class of every item. Q-A is DECIDED when no item is UNDETERMINED, and PARTIAL otherwise.

**Q-B. Can reversible nonlinear dynamics recover NL5?**
- *Object.* Three members, fixed at freeze: R_q (on record; A5-PHYS classes W4, W3 and X1 all reduce to it); the test member X-NL (§4b; owner OQ-6), kept unchanged with its NOT-RECOVERED finding recorded and not credited toward O3; and S1, the neighbour maximum, selected under §4c (A5-SELECTION-RESULT.md; definition in A5-SELECTION-LIST.md). The exact linear rule is the control. No other rule is introduced.
- *Target.* At a stated background, the rule's trace-out satisfies Corollary 1b's observer-level hypotheses and Lemma 1c (iii)'s closure:
  - at leading order (NL5-LO), under each bridge reading of §4a, reported in separate columns;
  - or exactly (NL5-EXACT).
- *Method.* Paper derivation of the leading-order kernel, and small exact computations of the projected kernel K_m for each member at small q and L (§7). Exact computations at small q and L support only the instances computed; a RECOVERED-LO label requires a paper derivation of the leading-order kernel, and computations serve as checks of it.
- *Labels per member.*
  - RECOVERED-EXACT or RECOVERED-LO: the target holds and the derivation uses no property inherited from the linear formula.
  - RECOVERED-LO-FLAGGED: it holds, but only through that provenance (flag MS3).
  - NOT-RECOVERED: an obstruction is proved for the member.
  - UNDETERMINED: otherwise.

  A failure of one member rejects only that member, unless an obstruction is proved for the class (owner ruling, #1049 c.7282352470).
- *Verdict.* The label of each member under each bridge reading, with its flags. A failed member is not evidence against nonlinear dynamics in general (owner, quoted: "A failed candidate must not be interpreted as evidence against nonlinear dynamics in general.").

**Q-C. Can recursive substates and cross-level dynamics give a common account of further phenomena?**
- *Step C1 (first, finite).* Test the level-preservation criterion of the reviewed audit (§4.2) on the exact linear rule, one affine rule, one integer-coefficient polynomial rule (preserving control), R_q and X-NL, at q = 2ⁿ:
  - (i) does the rule preserve each level? (exact);
  - (ii) if not, over t steps on small lattices, does the readout mod 2^m depend on initial digits at or above m (exhaustive dependence test)?
- *Step C2 (finite, only if C1 finds multi-step transfer for some member).* For each candidate phenomenon (emergent linearity, a real conserved quantity, record formation in the sense of C4, stable localized structures), determine on the same member whether the phenomenon is present, and whether it is present or absent on a level-preserving control with otherwise matched form. The matched control is fixed in the C1 commit. The default is the exact linear rule with α = 3⁻¹ mod 2ⁿ, the level-preserving rule closest in form to R_q (3 is a unit mod 2ⁿ). For S1, the question of P-S1 (A5-SELECTION-RESULT.md §4, corrected statement) is C2's real-conserved-quantity test, run under C2's existing gate and without credit toward O3.
- *Step C3 (bounded, paper only, only if C2 supports a link; included by owner OQ-5, a broader SUBSTATE-NL investigation deferred).* Whether the finite statement extends to the inverse limit. Uncountability is treated as a separate ingredient, and this step decides nothing about C1 or C2.
- *Labels.*
  - COMMON-PROPERTY-SUPPORTED: one stated property (fixed at C1, before C2 runs) is shown, by proof or by exhaustive computation within bounds, to accompany at least two phenomena on the same rule, with each phenomenon absent on the matched control.
  - NOT-SUPPORTED: no two phenomena are linked.
  - UNDETERMINED: otherwise.

  Transfer counts as record formation or observational access only if, for some deep variable fixed in the C1 commit, the total-variation distance between the laws of the readout history given its two values exceeds 0.1 at some horizon t ≤ 16, under the stated hidden prior, and exceeds the same statistic on the matched level-preserving control by more than its sampling or exact error. Transfer that does not meet this counts neither as record formation nor as observational access (§4c). Owner, quoted (c.7291778542): "passing this test establishes evidence of information accessibility, not necessarily record formation. Persistent storage and reliable retrieval must still be demonstrated separately under the existing C4 requirements. Treat the numerical threshold as a preregistered investigation criterion, not a universal physical boundary." A pass is therefore reported as evidence of information accessibility; record formation is credited only through the C4 requirements.

  BRIDGE-2's gaps (operational separation, causality, continuous effective transformations, accessible randomness, record formation; #914 c.7289698432) are reported where a phenomenon touches one. They are not success criteria, and Q-C does not test a quantum reconstruction.

### 4a. Bridge readings (owner OQ-3)

Owner, quoted: "Permit both the existing bridge rule and one weaker, explicitly preregistered and independently motivated reading. Report their results separately."

- **B-H.** A5-PHYS's H-bridge with (L0) to (L3) and (T), exactly as in A5-PHYS REPORT §5.1.
- **B-LW (long-wavelength reading).** The same admissible extension (integer-valued on the declared representatives and ≡ F mod q there), with (L0), (L2), (L3) and (T) unchanged and (L1) replaced by:
  - (L1-LW) for every deviation y with y_k the nearest integer to A·g(k/ℓ) (ties to the even integer), where g ∈ C²(ℝ^d), ‖g‖∞ ≤ 1, every first and second partial derivative of g is bounded by 1 in absolute value, and ℓ ≥ 8, |F̃_i(c + y) − F̃_i(c) − (L y)_i| ≤ εA at every site i.
- **Motivation of B-LW.** K5's observed content concerns long-wavelength, small-gradient fields only. B-H requires a linear description for every integer deviation in the box, including single-site and staggered deviations that no observation constrains. B-LW requires it exactly on the class the observation addresses. ℓ ≥ 8 is the smallest wavelength at which the second-order remainder ℓ⁻² of g on the nearest-neighbour stencil is at most 1/64; it is fixed now and not revised.
- **Neutrality.** B-LW was written from that motivation, before any computation on any member under it. It does not favour A5 or an alternative by construction: A5-PHYS §7 already records that the maintained α ≡ 3⁻¹ member fails under a smooth weakening of (L1). Results under B-H and B-LW are reported in separate columns, and neither overrides the other.

### 4b. Test member X-NL (owner OQ-6)

Owner, quoted: "Include one fixed non-affine rule not constructed from the linear formula. Treat it solely as a test object." and "The candidate should be selected according to independently motivated physical properties, rather than because it reproduces a desired equation." X-NL is a test object, not a premise, and is not adopted. A failure of X-NL is not evidence against nonlinear dynamics in general.

**Definition.**
- Sites ℤ³ (finite instances: the torus (ℤ/L)³, L ≥ 3); each site carries a previous and a current value in ℤ/2ⁿ, the (xiii) form.
- Values are read through their representatives 0, …, 2ⁿ − 1 with binary digits b₀ (lowest) to b_{n−1}. ⊕ is bitwise exclusive-or of representatives. ρ is the cyclic digit rotation towards the lowest digit: digit k of ρ(y) is digit k + 1 of y, and digit n − 1 of ρ(y) is digit 0 of y.
- F_i(x) = ρ(⊕_{j∼i} x_j), over the six nearest neighbours j of i.
- One step: x(t + 1)_i = F_i(x(t)) − x(t − 1)_i mod 2ⁿ.

**Properties fixed by the definition** [EA-here; definitional checks disclosed in §12]:
- bijective by the (xiii) form, with inverse x(t − 1) = F(x(t)) − x(t + 1);
- F(0) = 0;
- not additive over ℤ/2ⁿ for n ≥ 2: with one nonzero neighbour, F(1 + 1) = 1 while F(1) + F(1) = 2ⁿ ≡ 0. Since F(0) = 0, it is not affine;
- does not preserve the digit levels: neighbour values 0 and 2^m agree mod 2^m and give outputs 0 and 2^{m−1}, which differ mod 2^m, for every 1 ≤ m < n;
- not constructed from the linear formula or by rounding: it uses neither the neighbour sum over ℤ/q nor a division.

**Status recorded, not assumed.**
- X-NL is not in `AFF_*`, nor in its site-dependent version, for any abelian group and any n ≥ 2 [EA]: as a function of u_i and two neighbour values it is not separable, by the witness f(0,0,0) = f(1,2,0) = 0 while f(0,0,2) = 1 ≠ −1 = f(1,2,2) (independent review). Its spatial part is 𝔽₂ⁿ-linear and its temporal part ℤ/2ⁿ-linear; the nonlinearity is the incompatibility of the two.
- If the (xiii) group were 𝔽₂ⁿ instead of ℤ/2ⁿ, the same formula would be 𝔽₂-linear. X-NL's non-affinity is relative to the ledger's declared group ℤ/q, as A5 itself is.

**Physical motivation.** These properties were fixed before any result, and none refers to wave propagation.
- (m1) Locality, cubic symmetry, centre-freeness and the (xiii) form, kept from the ledger, so that the corpus routes of K1 to K4 apply unchanged.
- (m2) Full registration at each level: every output digit level changes whenever any one neighbour's digit at the corresponding level changes. Among symmetric Boolean functions of the six neighbour digits, only parity and its complement have this property [EA, standard]. Parity is taken, and the complement is a sibling instance. (m2) assumes that each output digit depends on the neighbours' digits at one level only (digit-wise independence, the 𝔽₂ⁿ product structure); this assumption is what makes F 𝔽₂-linear.
- (m3) No privileged level in F: F commutes with the cyclic relabelling of digit levels. The complete step does not, because the (xiii) subtraction mod 2ⁿ carries from lower to higher levels.
- (m4) No dynamically closed hidden level: every digit level reaches the readout (lowest) level within n steps. The rotation moves content one level per step from deeper towards coarser levels.

(m4) is the cross-level property the owner's preference names. (m2) to (m4) fix F up to the direction and step of the rotation: the direction is fixed by (m4), and the step is 1, the smallest. X-NL has no NL5 leading-order description at its declared background under either bridge reading: a unit deviation, or a smooth B-LW deviation with odd neighbour parity, changes F by q/2, whereas (L1) and (L3) bound the change by q/4 [EA, independent review]. Q-B records this at S3 as NOT-RECOVERED for X-NL; by the owner's ruling it rejects this member only.

**Parameters.** n = 16 (SM's q = 2^16), d = 3, six nearest neighbours, a rotation of one digit per step towards the lowest digit, parity. There is no tunable parameter. The exact-check instances (n ∈ {2, 3, 4}, tori within §7's bounds) support only themselves. The complement-of-parity sibling is reported alongside.

**Observer interface.**
- *Q-C.* The readout is the lowest digit (m = 1) of the current slice at the sites of a cube R of side 3, at integer ticks. All higher digits, everything outside R and the previous slice are hidden. The hidden prior is uniform and independent given the prepared low-level content.
- *Q-B.* The observer field is the centred representative of x_i in [−2^{n−1}, 2^{n−1}). The declared extension is A5-PHYS §4's state lift with representatives [−2^{n−1}, 2^{n−1}) in place of {0, …, q − 1}; (L0) is read for those representatives. The background is c = 0, the rule's fixed point, and no other background is tested. Both bridge readings of §4a are used.

**Controls it must preserve.** K1 to K4 hold through (m1) and are recorded at S1. K5 is tested in Q-B under B-H and B-LW, with the outcome open. K6 is recorded. K7 is reported only (OQ-1).

**Prediction P-X (postdiction: accessible randomness; not credited toward O3).**
- *Preparation family, fixed now.* The lowest digit of both slices on R is set to the all-zero pattern or to the checkerboard pattern. Every other digit, and every site outside R, is uniform and independent.
- *Statement.* For every tick 1 ≤ t ≤ 16, the readout digit at R's centre has |P(1) − 1/2| ≤ 0.05, and the joint law of R's 27 readout digits is within total variation 0.05 of uniform.
- *Observation it postdicts.* Outcomes of identically prepared finite records are not determined by the prepared record (raw/direct outcome frequencies, §A.24).
- *Countercontrol.* The exact linear rule with α = 3⁻¹ mod 2ⁿ. By level preservation, its lowest-digit readout is a function of the initial lowest digits; under the stated preparation it is deterministic at the centre at t = 1 only, and exactly uniform from t = 2 (independent review, exact computation).
- *Reject test.* The admissible range is: the n = 16 member, the instances n ∈ {2, 3, 4}, the complement sibling and both preparation patterns. X-NL is rejected if P-X holds on part of this range and its negation on another part. P-X is computed exactly where state counts allow, and otherwise derived on paper.
- *Independence.* The joint review judged that P-X is not independent under §6: it follows from (m4) and the hidden prior, it separates X-NL from the linear rule only at t = 1, and it is not expected to separate X-NL from other mixing rules such as R_q. It is not credited toward O3.

**Alternatives considered.**
- R_q: built by rounding the linear formula (MS3).
- Integer-coefficient polynomial rules, such as the second elementary symmetric polynomial of the neighbours: these preserve the digit levels, so they cannot bear on cross-level transfer.
- The state-dependent rule of SM:112: built from the linear neighbour sum.
- The hexagonal lattice gas (`hexSubstratum`, A1 to A4 without A5): another lattice and carrier, not in the (xiii) form.
- B2 and FIXED-SCALE-1: single-cell models with no spatial lattice.
- Threshold or extremum rules: these need an order on ℤ/q, which A5-PHYS PM6(6b) records as a declared choice.

X-NL was chosen as the minimal rule in the ledger's lattice and (xiii) form whose defining properties are stated independently of the wave equation and which tests cross-level transfer natively. The selection weighed Q-C's question above Q-B's: integer-polynomial rules were set aside for Q-C reasons only, threshold rules for needing an order that X-NL's Q-B interface also uses, and the opposite rotation direction was not examined. Any member with a RECOVERED-LO label has a linear leading-order part by definition; 'not constructed from the linear formula' refers to the provenance of the definition (MS3), not to that leading order.

### 4c. Candidate-selection criteria (owner, c.7290887284: option (b), one bounded round)

These are selection criteria only. The scientific success criteria are Q-A, Q-B and Q-C (§4), §5 and §6. They are not changed by this section, and no selection criterion is a success criterion. Owner, quoted: "Keep the candidate-selection criteria separate from the subsequent scientific success criteria. If no candidate qualifies, accept that outcome without relaxing the requirements or initiating another search."

**Definitional requirements (each checked from the definition alone).**
- D1 *Reversible.* A bijection in the ledger's (xiii) form, x(t + 1) = F(x(t)) − x(t − 1) over ℤ/2^16, so that only A5 is varied and the corpus routes of K1 to K4 apply.
- D2 *Local.* Each F_i reads the six nearest neighbours only. It is translation-invariant, cubic-symmetric and centre-free, keeping ledger items (x) and (xi).
- D3 *Not affine under any relabelling.* Not in `AFF_*`, nor in its site-dependent version, for any abelian group, shown by a proof from the definition. A separability witness suffices: input coordinates and values with f(x, b) = f(x′, b) but f(x, b′) ≠ f(x′, b′) for the local map restricted to those coordinates (joint review §3.2).
- D4 *Not built from the linear formula.* No neighbour sum α Σ over ℤ/q enters the definition, whether composed, rounded or divided.
- D5 *Couples levels.* With digit levels of ℤ/2^16, for every level 1 ≤ m < 16, some state pair agreeing mod 2^m has outputs differing mod 2^m after one step. This is property (i) below, coupling of levels; it is required for admission and nothing more. D5 serves Q-C and is required by the owner's preference (c.7289631044); it is not a property on which any outcome is decided.
- D6 *No free parameter.* Every constant is fixed in the definition, in the candidate-list commit.
- D7 *Interface admissibility.* The definition specifies the rule for every q = 2ⁿ, n ≥ 2. On the centred representatives of §4b, with ⟨r⟩ the centred representative of a residue r, there is a constant K, fixed by the definition and the same for every q = 2ⁿ, such that |⟨F_i(c + y) − F_i(c)⟩| ≤ K·max|y| for every background c in the list commit and every deviation y with max|y| ≤ q/8. D7 is derived from Q-B: (L1) and (L3) at a background imply a bound of this form there, so D7 excludes only candidates whose Q-B failure follows from the definition. It is the only selection condition derived from a success criterion, and it is checked by paper argument from the definition, never by computing a Q-B quantity.
  - D7 is a boundedness property of the definition. It does not imply NL5 recovery: the exact linear rule with α = 1 satisfies it and fails K5 under B-H.
  - It is required because, without it, Q-B can be decided by the definition, as it was for X-NL (joint review §3.6), which would make O3 unreachable by construction.

**Physical motivation.** Each candidate on the list carries a motivation, stated in the list commit before any result: physical properties such as a conservation law, a symmetry, information preservation or a scale relation. No motivation may refer to waves, dispersion, the wave equation, K5, K7, or reproducing any equation. A property named in a motivation is stated, not verified, during selection; it is checked after freeze, and a failure is reported.

**Two properties kept apart** (owner, quoted: "Cross-level information transfer must not be confused with useful access to information. X-NL has already illustrated why this distinction matters. A candidate that merely converts deeper information into scrambled randomness does not establish record formation or meaningful observational access.").
- (i) *Coupling of levels* (D5): a definitional requirement for admission.
- (ii) *Usable or recordable transfer*: whether deeper content reaches the readout in a form that can be recorded or used. This is a scientific question tested after freeze (Q-C), not a selection criterion, and it is not assumed of any candidate.
- In every verdict of this plan, transfer that only converts deeper information into scrambled randomness counts neither as record formation nor as observational access.

**What may not be evaluated during selection:**
- any Q-B quantity (a leading-order description, a projected kernel, (L1) or (L1-LW) residuals);
- any K5 quantity (dispersion, propagation, stability, speed);
- K6 and K7;
- any P-type prediction or other candidate prediction;
- any Q-C quantity beyond D5: multi-step transfer (C1 (ii)) and the C2 phenomena (a real conserved quantity, record formation, stable localized structures);
- any usable or recordable transfer in the sense of (ii).

Only D1 to D7 are checked, from the definition, by paper argument or by a small exact check of the definition itself.

**Fixed preference order among admissible candidates.**
1. Fewest additional named hypotheses, counted as in §3.
2. Then the shortest definition: the fewest occurrences in F of the primitives +, −, ×, ⊕, ∧, ∨, ¬, digit shift or rotation, comparison, min, max and floor division by a constant, each occurrence counting one, after the definition is written over these primitives only.
3. Then the motivation that names the most entries of this fixed list, each entry stated as a property of the definition: an exact conservation law, an exact symmetry beyond (x) and (xi), information preservation beyond bijectivity, an exact scale relation.
4. Then the earlier position in the candidate list.

The order uses no Q-B, K5, prediction or transfer-usability property. It does not weigh Q-C above Q-B: every admissible candidate couples levels by D5, and no further credit is given for it.

**The single bounded round.**
1. One commit fixes the candidate list: at most six candidates, each with definition, motivation and parameters. Sources are the corpus records and named classes of reversible nonlinear lattice dynamics [O]. R_q and X-NL are excluded as already in the plan. The commit also names the classes and records the list was drawn from, and no candidate is listed for an anticipated Q-B, K5 or prediction property.
2. D1 to D7 are checked on each, and the exclusions are recorded with reasons.
3. The order selects one candidate.
4. The selection goes to the joint check (§7).

No candidate is added after the list commit. If none is admissible, the result is "no candidate": O3 is then unreachable in this plan. That result is reported, not engineered around, and the requirements are not relaxed and no further search is started.

**The selected candidate's prediction.** Before any computation on the candidate other than the D1 to D7 checks, one commit fixes all of the following:
- the prediction, its tolerance, the candidate's parameters and its observer interface (§6);
- a distinguishing requirement: the commit states why the predicted quantity should differ, beyond the tolerance, between the candidate and both the exact linear rule (α = 3⁻¹ mod 2ⁿ) and each of the other mixing rules in the plan, R_q and X-NL;
- the reject test (§6).

The difference is verified at S3 with those comparison rules. If any comparison rule gives a value within tolerance, the prediction is not credited toward O3, as for P-X.

**Why all three substantive outcomes stay reachable, without favouring any.**
- O1 depends only on Q-A's necessity proofs, which selection does not touch. Neither a failed candidate nor an absent one produces O1 (owner: a failed candidate is not evidence against nonlinear dynamics).
- O2 remains whenever Q-A gives NONE or NEEDS-NL5-ONLY throughout and the candidate is not unflagged RECOVERED with a credited prediction.
- O3 is reachable but not assured:
  - D4 avoids the MS3 flag;
  - D7 removes the definitional Q-B failure seen in X-NL;
  - the distinguishing requirement guards against a P-X-type non-independent prediction;
  - whether the candidate recovers NL5 and whether its prediction holds are decided only at S3.
- The inconclusive outcome remains.
- Selection uses no property on which any of O1 to O3 is decided.

### 5. Outcomes and the evidence that would establish each

| Outcome | Established when | Consequence (owner, c.7289631044) |
|-|-|-|
| O1: NL1 or NL2 physically necessary | Q-A labels at least one of K1 to K6 NEC-NL1 or NEC-NL2 (reported separately), counting only labels that survive relative to `LIN_*` or `AFF_*` (§4 Q-A) | retain A5 (its affine form if only NEC-NL2 items occur), with the necessity proof as the stronger justification; whether a physical motivation beyond the proof exists is reported (A5-PHYS found none), and whether the necessity holds under R-INV-P or only R-INV-E (§1a); neither reading is adopted by the verdict |
| O2: only NL5 necessary | Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY, with none UNDETERMINED, and the O3 row's conditions are not all met | weaken A5 to a named observer-level condition (the NL5 closure), stated with its scope |
| O3: nonlinear dynamics preserves the results and explains more | Q-A as for O2; Q-B gives RECOVERED-LO or RECOVERED-EXACT, unflagged, for a member that also passes K1 to K6; and at least one independent prediction or postdiction (§6) | a scientific basis for retiring A5, for the owner to decide; it is not an authorization to retire, and K7 remains an obligation before any actual retirement |
| Inconclusive | none of the above | report the open nodes; a permitted verdict |

The first matching row, read top to bottom, is the verdict. No row is preferred.

Reachability at freeze. On the record at D, O1 needs a class-wide necessity proof under a stated bridge reading. R_q carries MS3. X-NL fails Q-B at its declared background under both bridge readings (§4b), and its prediction P-X is not independent (joint review), so O3 is unreachable through X-NL. The owner chose option (b) (c.7290887284). O3 is therefore reachable only through the candidate selected under §4c. The round selected S1 (A5-SELECTION-RESULT.md). Its prediction P-S1 is not credited toward O3 (joint check): its commit states no reason for a difference from R_q or X-NL, as §4c requires. O3 is therefore unreachable within this plan, and the verdict space at freeze is {O1, O2, inconclusive}. S1 remains a Q-B member and a Q-C test object. Neither an uncredited nor a failed candidate is evidence against nonlinear dynamics in general, or for the necessity of A5. S1 relocates the representational dependence rather than removing it: A5 needs a declared group on the alphabet, while S1 keeps the declared group ℤ/q in the (xiii) subtraction and adds a declared order on the representatives (A5-PHYS PM6(6b)); its order covariance holds for F, not for the complete step (joint check §3).

### 6. Independent prediction (§A.29) required for O3

An alternative supports O3 only if it delivers at least one prediction or postdiction beyond the problem it was chosen to fix. That excludes the controls and the M-8 target. The prediction must:
- be stated, with its tolerance, in a commit that precedes any S3 computation on the member, which fixes the member's parameters (q, background, bridge reading) at the same commit;
- concern a quantity that the exact linear rule gets wrong or leaves undetermined (X-NL's P-X is not credited, §4b; the §4c candidate's prediction is fixed as §4c states, with its distinguishing requirement);
- be checkable against a raw or direct observation (§A.24), or against an established result the alternative was not built to reproduce;
- have a countercontrol on the exact linear rule.

A candidate is rejected if, within its admissible parameter range, both the prediction and its negation are attainable. A postdiction against an internal established result counts on the consistency axis only (§A.23). Q-C's phenomena qualify only if they satisfy this paragraph.

### 7. Stages, checkpoints and resources

| Stage | Content | Checkpoint |
|-|-|-|
| S0a | Independent review of the selection criteria (§4c), before any candidate is evaluated | review verdict |
| S0b | One bounded selection round (§4c): list commit, D1 to D7, fixed order | list commit precedes any check; selection or "no candidate" recorded |
| S0c | Joint check of plan and candidate; presentation to the owner; freeze | check verdict; owner decision |
| S1 | Known-answer controls: level preservation for the linear, affine and polynomial controls; W1 for R_q; A5-PHYS §5.1 on one small instance; Koopman identity. X-NL's definitional checks (§4b): bijectivity, non-additivity over ℤ/2ⁿ, one-step downward transfer; its membership of `AFF_*` under relabellings is recorded as found, not assumed. Precondition for S2: A5-PHYS landed on `main` (owner OQ-4) | results committed before any S2 to S4 verdict; a failed control voids the dependent verdicts |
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
| no candidate rule beyond the fixed members | S3 member list equals {R_q, X-NL, S1}, with X-NL's §4b, S1's definition (A5-SELECTION-LIST.md) and S1's parameters, interface and P-S1 (A5-SELECTION-RESULT.md §4) byte-identical to their frozen commits |
| no excluded quantity evaluated during selection | the S0b record lists only D1 to D7 checks |
| resource bound | recorded state counts and horizons per script |

### 8. Owner rulings and open questions

The owner's rulings on revision 1's questions (`amaybaum`, 2026-11-30), as applied:

| Question | Ruling, quoted | Where applied |
|-|-|-|
| OQ-1 (K7) | "Reported target only. Failure to derive K7 must not automatically prevent O3, but it remains an unresolved obligation before actual retirement." | §2 K7, §5 O3 |
| OQ-2 (SM inconsistency) | "Permit read-only resolution within this study. If the inconsistency cannot be resolved unambiguously, report it as open. No separate unit is needed yet." | §4 Q-A first items |
| OQ-3 (bridge rule) | "Permit both the existing bridge rule and one weaker, explicitly preregistered and independently motivated reading. Report their results separately." | §4a; K5; Q-A, Q-B |
| OQ-4 (supporting records) | "Prioritize their landing. Require A5-PHYS before S2. Do not block independent analysis merely because the other supporting records have not landed; retain their provisional status wherever used." | §7 S1 precondition; §10 |
| OQ-5 (inverse limit) | "Include the bounded, paper-only C3 investigation under its existing conditions. Defer a broader SUBSTATE-NL investigation." | §4 Q-C C3 |
| OQ-6 (test member) | "Approved. Include one fixed non-affine rule not constructed from the linear formula. Treat it solely as a test object." | §4b; Q-B, Q-C; §5 reachability |

Decided since revision 3 (`amaybaum`, c.7290887284): question 1, option (b), one bounded selection round; question 3, both readings reported, the relabelling-invariant one preferred, neither adopted (§1a).

Open questions for the owner:
2. Is B-LW's fixed scale ℓ ≥ 8 and its C² bound acceptable as stated, or should the review fix another value before freeze?
4. Is D7 (interface admissibility, §4c) acceptable as a definitional requirement? It excludes rules whose Q-B failure follows from the definition, as X-NL's did; it is a boundedness property and implies no recovery. **Decided: keep reworded** (`amaybaum`, #1049 c.7291778542), quoted: "Keep the reworded D7. It is a reasonable admissibility requirement for this bounded investigation. It does not establish emergent linearity or guarantee a successful candidate."
5. **Owner-visible change to a success-criterion decision rule.** Q-C's scrambling clause now has a measurable criterion, fixed now: transfer counts as record formation or observational access only if the total-variation distance between the readout-history laws given the two values of a deep variable fixed in the C1 commit exceeds 0.1 at some t ≤ 16, and exceeds the matched level-preserving control's value by more than its error (§4 Q-C). This makes the owner's scrambling safeguard measurable. The threshold 0.1 and the horizon 16 are the criteria review's choices; the noise floor of the reviewer's `x3` statistic at N = 60 000 was 0.015. **Approved as information-access evidence only** (`amaybaum`, #1049 c.7291778542), with the owner's qualification, quoted: "passing this test establishes evidence of information accessibility, not necessarily record formation. Persistent storage and reliable retrieval must still be demonstrated separately under the existing C4 requirements. Treat the numerical threshold as a preregistered investigation criterion, not a universal physical boundary." The qualification is added to Q-C's clause (§4).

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
| A5-PHYS report r1.1 `5990f8fa` (PR #1690): §5.1, §5.4, N-b, N-c, H-bridge, (h3), MS3 | K5's known answer; B-H; R_q's flag; §3's import guard | support off `main` (gap), closed before S2 by the landing the owner requires (OQ-4) |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924`, MIX-PHYS `13929ede`, ENERGY-INV `cc826415` | Part I A; candidate mechanisms M2 to M4 | support off `main` (gap) for Part I's statements, labelled provisional wherever used (owner OQ-4); no §4 or §5 rule consumes them |
| The A5 dependency audit, revision 1, and its two reviews (branch of draft PR #1691) | Part I; Q-A's item list; Q-C's criterion | support off `main` (gap) |
| Owner comments #1049 c.7289373663, c.7289574909, c.7289631044, c.7282173659, c.7282352470, c.7290295264, c.7290887284; #914 c.7289698432; #873 c.7289372272 | authority, rulings, scope | provenance of authority |
| `main` at D: Main, SM, Substratum, GR; the kernel; the recursive-substates and NATIVE-PADIC-1 records | controls and their corpus routes; C1's known answers | support on `main` |

Remedy (owner OQ-4, quoted): "Prioritize their landing. Require A5-PHYS before S2. Do not block independent analysis merely because the other supporting records have not landed; retain their provisional status wherever used."

### 11. Corrections in revision 1

Applied as the plan review states them (old → new): Q-A's labels replaced by SUFF-⟨class⟩, NEC-NL1 and NEC-NL2, and the verdict; outcome rows O1 to O3 rewritten, with the O3 exclusion in O2 and the reachability paragraph; K3, K4, K6's known answer and K7's scale and normalization; §3's rule order, hypothesis count, MS3 symmetry for NL1, use in §5, statement at freeze and scope of the level-preserving class; Q-B's limit on exact computations; Q-C's matched control; §6's commit timing, tolerance and reject test; Part I's heading A, the NL3 precision, the ENERGY-INV group's standing, "[K] lemma, [EA] application" and M1's label; owner question 6; and the §A.42 item 8 table (§10).

### 12. Corrections in revision 2

- Base: revision 1 at branch head `b080f932`, which includes the re-check nits (scope of the level classes in Q-A, the necessity search in Q-A's Method, the O1 row title).
- Owner rulings OQ-1 to OQ-6 written in: K7 is report-only for O3 and carried as an obligation before any actual retirement; B1 has a read-only resolution step with OPEN permitted; bridge reading B-LW is stated in full with its motivation (§4a), and results are reported per reading; A5-PHYS is a precondition of S2, and the other inputs stay provisional; C3 is included, bounded and paper-only; the reachability statement is updated. The old owner-question list is replaced by §8's table of rulings and two new questions.
- The test member X-NL is proposed (§4b), with its definition, motivation, parameters, interface, controls, prediction P-X with tolerance, reject test and alternatives considered. Q-B's and Q-C's member lists and the S1 checks are extended to it.
- The owner's four safeguards are added to the header. The "No outcome" row is renamed "Inconclusive" and stated as a permitted verdict. O3's consequence states that it is not an authorization to retire.
- **Disclosure.** Before writing §4b, the writer ran one small definitional check on X-NL in its own scratch space, outside any record: F(0) = 0; the additivity defect; one-step downward transfer at every level for n ∈ {2, 3, 4, 16}; fixed-point counts on rings of 3 to 5 sites at n = 2, 3. No control, no K5 quantity and no P-X quantity was computed. The check is reported so that the joint review can weigh it, and it is repeated at S1 under the frozen plan.
- Joint review: the owner directed that X-NL and this revision be reviewed together, in one cycle.

### 13. Corrections in revision 3

- **Joint review corrections, applied as worded (old → new):**
  - Q-B's Method covers each member;
  - B-LW rounding ties go to the even integer;
  - (m2)'s digit-wise assumption is stated, and (m3) is restricted to F;
  - the Q-B interface uses centred representatives, with (L0) read for them;
  - "`AFF_*` membership undetermined" is replaced by the separability result;
  - the small-amplitude sentence is replaced by the NOT-RECOVERED finding;
  - P-X's countercontrol is corrected, and P-X is marked as not credited toward O3;
  - the alternatives paragraph records that the selection weighed Q-C above Q-B;
  - NEC labels are also stated relative to `LIN_*` and `AFF_*`, and only those that survive count toward O1 (§4, and the O1 row of §5);
  - owner question 3 is added.
- **Reachability and owner question 1.** The reachability paragraph states that O3 is unreachable within this plan; its earlier sentence now reads "could be reached only through X-NL" (author). §8 question 1 puts the two options to the owner without choosing between them.
- **X-NL is unchanged.** Its definition, parameters and P-X are as frozen in revision 2's §4b, and no change was made to alter any finding.
- **Disclosure: computations made before freeze.** Besides the writer's definitional check (§12), the joint reviewer computed Q-B and P-X quantities for X-NL before freeze:
  - `x1_separability.py` (sha256 `f62211b7868ec80e120868ecf4788dfed45741a6206fd5b5f0b1d81910b081bf`, output sha256 `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432`): non-separability for n = 2 to 5, with three separable controls;
  - `x2_qb_and_px.py` (sha256 `2a08bcbcc263357ccb09a0e71792fe4b686574995ff3099e6da3cb130d99f27d`, output sha256 `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e`): the B-H and B-LW differences at n = 16, the linear-rule readout ranks on an 11³ torus, and X-NL's rank at t = 1.
  - `x3_transfer.py` (sha256 `4b162f883a77de0fe8082f53d6890794a86bf59223772eea7bdb316f13808e59`, output sha256 `fec976518d604e4955bf70c14e3cfb7852783020d3e7ffca7fb2187505b8c535`): whether X-NL's cross-level transfer carries usable information about single deep variables to the readout (exact at t = 1; sampling at n = 4 on a 9³ torus for t ≤ 6).

  These are review findings, not execution results. Their effect is that the X-NL route to O3 is decided before execution: Q-B for X-NL is NOT-RECOVERED, and P-X is not credited. S3 records them, repeating each computation under the frozen plan.
- **Disclosure, added in revision 7: the joint check's definitional check of the selection round.** `s1_defchecks.py` (sha256 `1ada6206bc6d033fe402ad7ac8bfff9dfb138f28171c163799955c20baeb2968`, output sha256 `0250453b165f4a91c4a71d297998aac2a248fe0ad1fadf4d875a4c0d20359075`), run on the definitions only: D3's witnesses for S1, S2 and S4; D5 for S1 at every level for n = 2, 3, 4 and 16; and D7 at c = 0 for S1, S2 and S3, exhaustively over neighbour deviations |y| ≤ q/8 at n = 4 and 5. Every check returned true. No Q-B, K5, prediction or Q-C quantity was computed.

### 14. Changes in revision 4

Base: revision 3 at branch head `ddcf414d`. The owner's decisions at c.7290887284 and the two safeguards relayed afterwards from the coordinating session are applied.
- **§0, motivation.** The dual-emergence hypothesis, with external analogies kept separate from OI's internal findings, each with its status. It is stated to be neither a premise, a success criterion nor evidence.
- **§1a, readings of A5.** R-MOD and R-INV are both reported, with R-INV-P and R-INV-E distinguished. Neither is adopted. Q-A reports every label under both readings, and O1's consequence states which reading the necessity holds under.
- **X-NL** is unchanged (§4b). Its negative findings are kept and not credited toward O3. In Q-B it remains a recorded member, and in Q-C a test object.
- **§4c, candidate-selection criteria.** Requirements D1 to D7; the motivation requirement; the separation of coupling of levels from usable or recordable transfer, with scrambling-only transfer counting neither as record formation nor as observational access in any verdict; the excluded evaluations; the fixed preference order; the single bounded round; how the prediction and its distinguishing requirement are fixed; and why O1 to O3 stay reachable.
- **Selection kept apart from success.** The selection criteria sit in §4c and are kept separate from the success criteria, with the no-relaxation and no-second-search clause.
- **Edits elsewhere.**
  - One cross-reference sentence in Q-C applies the scrambling clause.
  - Q-B's member list adds the §4c candidate.
  - The reachability paragraph, §6's member note, and the §7 stages S0a to S0c and invariant rows are updated.
  - In §8, questions 1 and 3 are marked decided, and question 4 (D7) is added.
  - §10's provenance row is updated.
- **No candidate is proposed or evaluated in this revision.** No computation was run for it.

### 15. Changes in revision 5

Base: revision 4 at branch head `4f37e90f` (sha256 `8bb500ce…`). The criteria review's corrections are applied as worded (old → new):
- §0's X-NL row: the scope of the reviewer's computation is restated.
- D3: a proof from the definition is required, and a separability witness is one sufficient route.
- D5: a note added that it serves Q-C and decides no outcome.
- D7: replaced by the review's reworded text. It now specifies the q = 2ⁿ family and states that it derives from Q-B. §8 question 4 marks it pending owner decision (keep reworded / drop).
- Preference order: item 2 now counts a fixed primitive set, and item 3 a fixed list of property types.
- Exclusion list: Q-C quantities beyond D5 are added; motivation properties are stated during selection, not verified; and the list commit names its sources and lists no candidate for an anticipated Q-B, K5 or prediction property.
- Candidate prediction: committed before any computation other than D1 to D7, and required to differ from both R_q and X-NL as well as the linear rule.
- Q-C scrambling clause: given the review's measurable total-variation criterion, fixed now. §8 item 5 marks this as an owner-visible change to a success-criterion decision rule.

No candidate is named, and no computation was run.

### 16. Changes in revision 6

Base: revision 5 at branch head `83c7decd` (sha256 `e0709fc9…`), whose diff check returned ACCEPT. The changes record the owner's decisions at #1049 c.7291778542:
- **Standing line:** corrected to list the steps that remain.
- **§8 question 4 (D7):** marked decided, "keep reworded".
- **§8 item 5:** marked approved as information-access evidence only.
- **Q-C clause:** the owner's qualification is added. Passing is evidence of information accessibility, not necessarily of record formation. Persistent storage and reliable retrieval are required separately under C4. The threshold is a preregistered investigation criterion, not a universal physical boundary.

No other text changes.

### 17. Changes in revision 7

Base: revision 6 at `8b9f93ab` (sha256 `fc8eb275…`). The joint check of revision 6 and the selection round confirmed the plan, the list, every D1 to D7 result and the selection of S1, and ruled P-S1 not credited. Its edits are applied as worded:
- The reachability paragraph (§5) states that S1 was selected, that P-S1 is not credited, and that the verdict space at freeze is {O1, O2, inconclusive}. It adds the sentence that S1 relocates the representational dependence from a declared group to a declared order, keeps ℤ/q in the (xiii) subtraction, and has order covariance for F only.
- Q-B's member list (§4) and §7's invariant row name S1.
- §13's pre-freeze disclosure adds the joint check's definitional script `s1_defchecks.py` (sha256 `1ada6206…`, output `0250453b…`).
- The standing line is updated.

The companion file A5-SELECTION-RESULT.md, revision 1, applies:
- the corrected P-S1 statement, which now requires a sum that is not constant on phase space;
- the joint-check ruling;
- the relocation sentence.

P-S1's question is named in Q-C step C2 as that step's real-conserved-quantity test for S1, under C2's existing gate and without credit (author, carrying the joint check's "tested in Q-C step C2"). No second search is started, and S1 is unchanged.
