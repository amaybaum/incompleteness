# BS-NL (#1059, BORN-SEL part (b)): can a reversible nonlinear rule select the probability law? Plan, draft 2

**Standing.** Draft plan, revision 2.1. Model-written; not frozen; nothing authorized by it. Revision 2 answers the
independent review of draft 1 (REJECT, text-only; findings 1–13); revision 2.1 applies the delta review's nits D-1
to D-5 (ACCEPT WITH NITS). Each disposition is in §15. No further review precedes the owner's execution decision (#1059 comment 7311091315). The evidence basis is
`BS-AUDIT.md`, beside it (findings F1–F11, items E1–E13). Base: `main` at `29e3f44b`.

**Goal link (§A.47).** #1059 (Foundational), part (b), the μ leg of O-OBSMU. For the listed mechanisms and the
listed rules, the unit decides three things. It decides whether a reversible nonlinear rule constrains or
selects the law on the carrier differently from the exact linear rule. It decides whether such a rule moves the
selection to another law. And it decides which mechanisms give the same answer for every rule in the class. It
does not address the exponent (part (a), O1).

**Writer and route.** Claude. Branch `research/bs-nl-1059-20261201` from `main`; record directory
`verification/programmes/oi-qm/reconstruction/bs-nl-1059-20261201/`; a guiding draft pull request after the
first scoped commit (§A.43), linked to #1059. Paper only, unless the owner separately approves a computation of
§9.

## 1. Question and outcome space

**Question.** Within the second-order reversible class with A5 dropped, can the dynamics of a listed nonlinear
rule do any of three things the exact linear rule does not? It might constrain the admissible laws more tightly,
select one law uniquely, or move the selection to a further law. The mechanism must be one whose physical meaning
is stated and scored before the mathematics.

Every question below admits a positive, a negative and an inconclusive outcome, and its decision rule is fixed
before any argument. A result for a listed member is not a result for nonlinear dynamics in general, in either
direction. The owner is quoted at A5-SELECTION-RESULT §3: "A failed candidate must not be interpreted as
evidence against nonlinear dynamics in general."

## 2. Definitions (consistent with BSM-1, R1-INF and A5-FEAS)

- **Carriers.**
  - S-fin: a finite set with a bijection `φ`.
  - S-tor: the torus `(ℤ/L)^d`, each site carrying a (previous, current) pair in `ℤ/q`, with `L ≥ 3` unless
    stated otherwise.
  - S-inf: `Ω = A^{ℤ^d}`, `A = (ℤ/q)²`, with the product topology.
- **Rule class 𝒞.** Maps `φ(u, v) = (F(u) − v, u)`, written as `x(t+1) = F(x(t)) − x(t−1) mod q` (ledger (xiii)).
  `F` is local (finite reading sets) and commutes exactly with every lattice translation.
  - On S-inf the members of 𝒞 are injective CA (R1-INF §2).
  - Commutation only up to gauge (A4, Sub:98) is outside 𝒞 (F9).
  - Every member is time-reversible: with `R(u, v) = (v, u)`, `RφR = φ⁻¹`.
- **Laws.**
  - `Inv_⟨φ⟩` and `Erg_⟨φ⟩` are the invariant and ergodic laws.
  - `Inv_G` is the set of laws invariant under `φ` and the translations.
  - "The uniform law" means counting on S-fin and S-tor, and `β_A` on S-inf.
- **Selection labels.** From BSM-1: SELECTS (one admissible law), CONSTRAINS (a proper family), NO-CONSTRAINT.
  Added here:
  - RELOCATES: the law is fixed only given a further law, which is not itself fixed.
  - CLOSED (Q5 only): the readout law is the pushforward of the readout initial law and does not depend on the
    deeper digits.
  - PREDICTION-FIXED (Q2 only): the dynamics fixes the conditional prediction on a stated triple for every
    invariant law; no law on the carrier is selected.
- **Haar classes** (BSM-1).
  - H-N: from the dynamics alone.
  - H-P: from the dynamics plus a named posit or provisional hypothesis.
  - H-C: compatible only.
- **Test T** (BSM-1 §6).
  - T1: no quantum-statistical target is used as a criterion.
  - T2: no free choice changes the selected law.
  - T3: the law is not defined as the one under which a desired event occurs.
- **Levels and readout** (A5-FEAS C1). At `q = 2ⁿ`, level `m` is the residue mod `2^m`. A rule preserves levels
  if states that agree mod `2^m` have images that agree mod `2^m`. The readout is digit 0 (level 1). Digits
  `1, …, n−1` are the deep digits.
- **Real conserved local density** (ENERGY-INV). A real function `ρ` on a finite window such that `Σ_i ρ` is
  conserved on every torus, and `ρ` is not a constant plus a coboundary.
- **Dependency set.** `D_k(W′)` is the set of coordinates `c` for which some states `x` and `x′`, differing only
  at `c`, have `(φ^k x)|_{W′} ≠ (φ^k x′)|_{W′}`. It is contained in the `k`-step cone of the one-step coupling
  graph `G_φ` (Main:370). For a nonlinear rule the containment can be strict, through cancellation.
- **Support levels** (§A.29), used at Q0 for every mechanism and hypothesis.
  - Mathematical: CONSISTENT-AND-PRODUCTIVE, CONSISTENT, or INCONSISTENT.
  - Physical: INDEPENDENTLY-MOTIVATED (or a plausible mechanism), or NONE.
  - Empirical: SUPPORTED, COMPATIBLE, or NONE.
  - Separately, an independence verdict: INDEPENDENT or NOT-INDEPENDENT, by tests I-1 to I-4 (§6, Q0).

## 3. Rules, fixed now; none is added after this plan

All the rules are test objects, not premises (§A.50 item 6). The definitions are those on `main`. The d = 1
analogs, which only the computations of §9 use, are fixed here.

| Member | Definition (d = 3; d = 1 analog) | Source | Role | Recorded motivation |
|-|-|-|-|-|
| LIN | `F = α Σ_{j∼i} x_j`; α ∈ {1, 3⁻¹ mod 2ⁿ} at `q = 2ⁿ`, α = 1 at prime `q` | SM:296; A5-FEAS | known-answer control | A5; no independent physical justification (A5-PHYS) |
| S4 | `F = Σ_{j<k} x_j x_k` over the neighbours | A5-SELECTION-LIST | control: nonlinear, level-preserving (OQ-3) | lowest-degree symmetric non-affine interaction; stated, not verified |
| `R_q` | `⌊(Σ_{j∼i}⟦x_j⟧ + 1)/3⌋`; d = 1: `⌊(Σ + 1)/2⌋` | SM:294 | member, flag MS3 | way out (i) of SM:294, motivated by the target; credited only with the flag |
| X-NL | `ρ(⊕_{j∼i} x_j)`, `q = 2ⁿ`, `n ≥ 2` | A5-FEAS §4b | member | (m1)–(m4) |
| S1 | `max_{j∼i} ⟦x_j⟧` | A5-SELECTION-LIST | member | order covariance of `F`, not of the step; stated, not verified |
| S2 | the maximum plus the minimum over the neighbours | same | member | reflection covariance; stated, not verified |
| S3 | `#{j ∼ i : ⟦x_j⟧ ≥ q/2}` | same | member | one binary property per neighbour; stated, not verified |

- `⟦v⟧ ∈ {0, …, q−1}` is the canonical representative (F8).
- The d = 1 analogs replace the six neighbours by two and keep each formula; S3's count lies in `{0, 1, 2}`.
- On the L = 2 torus a neighbour is read twice, as a multiset (SM:294).

## 4. Mechanisms and hypotheses, physical property first (scored at Q0, before any mathematics)

| ID | Physical property, stated before its mathematics | Mathematical form | Question |
|-|-|-|-|
| M1 | The dynamics leaves the law of the hidden state unchanged | `Inv_⟨φ⟩` or `Inv_G` is a singleton | Q1 |
| M2 | What the observer has recorded fixes its predictions | Q-W∞ over invariant laws, with the dependency set of §2 | Q2 |
| M3′ | The least-informative law the dynamics leaves invariant, without assuming the law is homogeneous | maximal centred upper entropy density `h̄` over `Inv_⟨φ⟩`, without (G3) (R1-INF Prop. 9) | Q3b |
| M4 | Only quantities the dynamics conserves constrain an equilibrium law | translation-invariant `φ`-invariant Gibbs laws (R1-INF table, Kari–Taati Thm. 41) | Q3 |
| M5 | There is one history; probabilities are its long-run frequencies | P2∘P5 (the law of the unique longest cycle) on S-tor | Q4 |
| M6 | Structure below the observer's resolution acts on the observed level | the readout law under deep-digit laws | Q5 |

The homogeneous form M3 (P-ED, with (G3)), and counting on finite carriers, give the same answer for every rule
in 𝒞 (R1-INF Lemma 2 and Prop. 3; the kernel). They are reported as rule-independent and are not questions here.

**Hypothesis H-DEEP** (provisional; introduced under §A.29, "Introduce, then challenge"). This is the assumption
that Q5's conclusions rest on.
- *Physical property.* The digits below the observer's resolution carry no information about the resolved digit.
  They are uncorrelated between sites and slices, and no deep value is excluded.
- *Form.* The deep law lies in `𝒟⁺`: laws of the deep digits that are independent of digit 0, product over sites
  and slices, with full support on `{0, …, 2^{n−1}−1}` at each site.
- *Support, pre-assessed (Q0 scores it formally).*
  - Mathematical: CONSISTENT.
  - Physical: NONE. No independent motivation is on record. The only candidate mechanism found, earlier mixing by
    the dynamics itself, is what Q5 tests, so it would be circular.
  - Empirical: NONE.
- *Results that depend on it.* Q5's labels, and through them any POS-COND or RELOCATES verdict. Every Q5 label is
  also stated for each single `η` tested, without H-DEEP.

**Criterion H-RES.** This is a requirement on the claim, not an assumption.
- A finite observer (ledger (xv)) cannot fix the deep law, so a selection is claimed only if it holds for every
  `η ∈ 𝒟⁺`.
- It strengthens the claim and rests on nothing.

**Cross-unit hypotheses.**
- EMERGENT-LIN's H-DITHER(m, ν) (draft PR #1698) posits a sub-resolution part that is maximally uncertain and
  uncorrelated across sites; with uniform deep digits that is a member of `𝒟⁺`.
- NL-DEPTH's reference prior (draft PR #1699) is the product uniform law, "stated and not adopted".
- Neither unit's assumption, and no result that rests on it, is used as support here, and this unit's are not
  offered as support there (§A.46 item 7). Results pass between the units only as reviewed inputs with their
  hypotheses carried.

## 5. Answers known or anticipated in advance (disclosure, not filter)

- **Rule-independent outcomes.** P-ED with (G3), and finite counting, give the same answer for every rule in 𝒞
  (above).
- **M1.** A class lemma is expected (F3). Q1 is therefore stated as a lemma (§6), and M1 cannot discriminate.
- **M4 at d = 3.** For LIN, no real conserved density of any finite range is on record (ENERGY-INV T2). For
  `R_q`, X-NL and S1, none is on record within the tested windows (E11). M4 is then expected to give SAME for
  them at d = 3. At d = 1, LIN has one (ENERGY-INV T2 EXISTS for `α² ≡ 1`), and the members have no inventory.
- **M6.** A5-FEAS CHECKPOINT-S4-C1 C1(ii) already shows that the mod-2 readouts of `R_q`, X-NL and S1 depend on
  deeper digits at some `t ≥ 2`, while LIN's does not. So Q5 cannot return CLOSED for those three members, and M6
  differs from LIN for them before any argument (F10).
  - Consequence: no "same as the linear rule" verdict can fire with these members in the list.
  - The reachable verdicts are VOID, POS, POS-COND, RELOCATES, DIFFERS and INCONCLUSIVE (§7).
- **X-NL at t = 1.** The readout bit is digit 1 of the neighbour exclusive-or, XORed with digit 0 of `x_i(−1)`
  (checked by the review). Whether this makes `P_t` independent of `λ` for every `η ∈ 𝒟⁺` is not argued here.
- **M5.** SM:294 and the SC34 census record largest cycles of `R_q` at no more than 1.9 % of phase space at their
  sizes.
- **M2.** BSM-1's (⇒) witness uses `δ₀`, which is invariant for every member, since each gives `F(0) = 0`. The
  same structure may extend.

## 6. Questions and decision rules (fixed before any argument)

**Q0 (gate): physical scoring.** Score M1–M6, M3′, H-DEEP, posit (iv) (the maximal-entropy selection, Main:740,
on which Q3b and Q4b rest), the Gibbs restriction (equilibrium laws taken as Gibbs laws of a summable interaction,
on which Q3 rests) and each member's motivation at the three §2 levels. Then
apply the independence tests:
- I-1: statable without the outcome;
- I-2: does not cite reproduction of quantum statistics;
- I-3: does not cite the selected law;
- I-4: not chosen after an outcome was known.

The scores are committed as CK-0 before any of Q1–Q5 is argued. A mechanism that is NOT-INDEPENDENT is still
analysed, but its cells cannot enter POS or POS-COND.

**Q1 (M1): lemma for class 𝒞.**
- *Claim to prove.* For every rule in 𝒞, the invariant law is not unique on S-tor with `L ≥ 2` or on S-inf.
- *Candidate route.*
  - On S-tor: the constant configurations form a proper, non-empty invariant set.
  - On S-inf: R1-INF Lemma 1(a) gives counting on `Per_L`, which is invariant and differs from `β_A`.
- *Labels.*
  - NO-FOR-CLASS: the lemma is proved.
  - SELECTS-FOR-SOME: an explicit rule and setting with `|Inv| = 1`.
  - INCONCLUSIVE: the step that fails is named.
- *Control.* K-LIN-1.

**Q2 (M2): class 𝒞, then members.** With `D_k` as in §2:
- (⇐): if `D_k(W′) ⊆ W`, every law gives the same conditional prediction.
- (⇒): if `D_k(W′) ⊄ W`, two invariant laws give different conditional predictions on some window event.

Labels:
- EXTENDS: both directions are proved, for 𝒞 or for each member, as stated. The label for M2 is then SAME as LIN.
- FAILS-FOR-SOME: there is a member and a triple `(k, W′, W)` with `D_k(W′) ⊄ W` on which every pair of invariant
  laws agrees. That member's conditional predictions on that triple are then fixed by the dynamics, H-N. This
  label is PREDICTION-FIXED, not SELECTS: it selects no law on the carrier, and it takes its own sentence (§7).
- INCONCLUSIVE.

Control: K-LIN-W.

**Q3 (M4): lookup over the conserved-density inventory.** Use only the inventory on record at execution: E11,
plus any NL-ENERGY result that has landed on `main` by then. Label each member at each `d`:
- GIBBS-FAMILY: a real conserved density is on record, so the invariant Gibbs laws form a family.
- GIBBS-UNIQUE-TO-r: no conserved density of range ≤ r is on record, by ABSENT certificates or a proof. Within
  interactions of range ≤ r, the translation-invariant invariant Gibbs law is then `β_A` alone. This is SELECTS,
  H-P on the Gibbs restriction, and only to range r.
- INCONCLUSIVE: there is no inventory for that member and `d`.

Q3 cells are compared with LIN's at a common range: a member labelled GIBBS-UNIQUE-TO-r is compared with LIN's
label restricted to range ≤ r. Where both select `β_A` within range-r interactions the cell is SAME, whatever
ranges either is decided to beyond r. (The direction used: by Kari–Taati Theorem 41 an invariant Gibbs law of an
interaction implies that the interaction is conserved, so the absence of non-trivial conserved densities of range
≤ r leaves `β_A` as the only invariant translation-invariant Gibbs law of an interaction of range ≤ r.)

No search for conserved densities is made here, and no statement about convergence is drawn. Control: K-LIN-3′.

**Q3b (M3′): members.** Is the maximizer of `h̄` over `Inv_⟨φ⟩` unique?
- *Known answer for LIN* (R1-INF Prop. 9):
  - unique (`β_A`) at d = 1 with α a unit;
  - not unique at d ≥ 2, through `m_H`.
- *For a member*, at d = 3 and at d = 1:
  - UNIQUE (SELECTS, H-P on posit (iv));
  - NOT-UNIQUE, with two maximizers exhibited;
  - INCONCLUSIVE.
- *Note.* Proposition 9's proofs use the linear structure (permutive column reconstruction; an invariant closed
  subgroup), so neither direction transfers without a new argument.
- *Control.* K-R1.

**Q4 (M5): longest cycles on S-tor.**
- *Q4a (paper, class 𝒞).* Translations commute with `φ`, so they permute cycles and preserve their lengths. A
  unique longest cycle is therefore mapped to itself by every translation, and each translation acts on it as a
  power of `φ`. Derive what this forces.
  - CRITERION: a proved necessary and sufficient condition.
  - NECESSARY-ONLY.
  - INCONCLUSIVE.
- *Q4b (paper, members).*
  - For LIN, cite BSM-1 Q-E (e1): at least `q` longest cycles, prime `q`.
  - For each nonlinear member, where a paper argument exists, label UNIQUE, NON-UNIQUE or INCONCLUSIVE.
  - UNIQUE maps to SELECTS for M5: the law of that cycle, H-P on posit (iv) applied to ergodic laws (P2∘P5).
- *Q4c (computation C1, only if approved).* Per instance: the Q4b label, the fraction of phase space in the
  largest cycle, and TYPICAL or NOT-TYPICAL.
  - TYPICAL: cycles whose one-site and adjacent-pair empirical marginals lie within total variation 0.05 of
    uniform hold at least 0.99 of phase space.
  - These are [EC] labels at instances. They never carry POS and never support a class statement.

**Q5 (M6): members, finite depth `q = 2ⁿ`.**
- *Laws.*
  - The readout initial law `λ` is non-degenerate: digit 0 i.i.d. Bernoulli(p) with `0 < p < 1`.
  - The deep law `η` lies in `𝒟⁺` (H-DEEP).
  - `P_t(λ, η)` is the readout law on a finite window at time `t`.
- *Labels*, each over a stated range of times `t₀ ≤ t ≤ t₁` (a paper proof may take `t₁ = ∞`; a computed cell
  takes C2's horizon):
  - SELECTED-ON-𝒟⁺: `P_t` is one law, named, for every non-degenerate `λ` and every `η ∈ 𝒟⁺`. It takes precedence:
    the labels are assigned in this order, first match.
  - CLOSED: `P_t` does not depend on `η` and does depend on `λ`. Expected for LIN and S4 by level preservation.
  - RELOCATES: `P_t` is independent of `λ` for every `η ∈ 𝒟⁺`, and it varies with `η`.
  - DEEP-DEPENDENT: `P_t` depends on both `λ` and `η`.
  - INCONCLUSIVE.
- Each label is also stated for each single `η` tested, and for persistence beyond `t = n`: the deep supply of a
  finite alphabet runs out, and BSM-1 Q-N2 gives a recurrence bound.

**Q6 (synthesis).** For each mechanism and member, compare the label with LIN's in the same setting, apply T, and
assign the Haar class. A label that differs from LIN's is DISCRIMINATES; an equal one is SAME.

## 7. Verdict rule (first match, generated from the committed labels)

1. **VOID.** A control in the VOID set of §8 fails, or CK-0 was not committed before Q1–Q5.
2. **POS.** All of the following hold:
   - some nonlinear member has a SELECTS cell from Q3, Q3b or Q4b, SELECTED-ON-𝒟⁺ from Q5, or PREDICTION-FIXED
     from Q2;
   - that cell DISCRIMINATES and passes T;
   - its mechanism, and every hypothesis it rests on, is INDEPENDENT and scored INDEPENDENTLY-MOTIVATED at Q0;
   - it is not credited only under MS3.

   Sentence: "In setting X, for rule R, mechanism M selects law Y, which the exact linear rule does not select;
   the selection is [H-N | H-P on P], under hypotheses H." Every hypothesis is listed. For a PREDICTION-FIXED cell
   the sentence is instead: "For rule R, the dynamics fixes the conditional prediction on `(k, W′, W)` for every
   invariant law, which the exact linear rule does not; no law on the carrier is selected."

3. **POS-COND.** As POS, except that the cell rests on a hypothesis or mechanism scored NONE at the physical level,
   H-DEEP included. NOT-INDEPENDENT cells are still excluded. The sentence names the hypothesis and its level, and
   for Q5 names `𝒟⁺`, H-DEEP, the members, `q = 2ⁿ` and the time range.
4. **RELOCATES.** No POS or POS-COND, and some member has RELOCATES where LIN is CLOSED. Sentence: "For members X at
   finite depth `q = 2ⁿ`, under H-DEEP (deep law in `𝒟⁺`) and for non-degenerate readout laws, the readout law for
   `t₀ ≤ t ≤ t₁` does not depend on the readout initial law and is fixed by the deep law, which these members do
   not fix; the exact linear rule's readout law is CLOSED."
5. **DIFFERS.** No rule above matches, and at least one decided cell DISCRIMINATES. Sentence: "For members X,
   mechanisms M give labels that differ from the exact linear rule's, and no listed mechanism selects a law for
   them." The cells and the open steps are listed.
6. **SAME-CLASS.** Every mechanism's label is the same for every rule in 𝒞, by a class proof or a rule-independent
   result on `main`. Sentence: "For rules in 𝒞 (the (xiii) form with exact translation commutation; gauge-twisted
   rules excluded), the answer under M1–M6 does not depend on linearity." On the record this rule cannot fire
   (§5, M6). It is kept so that the rule is complete.
7. **INCONCLUSIVE.** Otherwise. Each open step is named.

**Each label is reachable.**
- VOID: by any control.
- POS: by Q3b UNIQUE at d = 3 or Q4b UNIQUE, when the mechanism and posit (iv) are scored as required, or by Q2
  FAILS-FOR-SOME (PREDICTION-FIXED, with its own sentence). Q1 cannot reach it, by the lemma.
- POS-COND: by Q5 SELECTED-ON-𝒟⁺, or by POS-type cells resting on NONE-scored support.
- RELOCATES: by Q5.
- DIFFERS: for example, Q5 DEEP-DEPENDENT, or Q3b NOT-UNIQUE at d = 1.
- SAME-CLASS: only with a different member list.
- INCONCLUSIVE: when no cell discriminates and some cell is open.

**Productivity (§A.31).** The unit is a gem if and only if some cell DISCRIMINATES or a class proof makes a
mechanism rule-independent. Anything else is relabelling.

**Skepticism pass.** It is applied to every favourable cell (POS, POS-COND or RELOCATES) and recorded before the
verdict:
- (i) Does the cell rest on the declared order of representatives (F8)?
- (ii) Does it rest on MS3?
- (iii) Does it move the selection to `η`?
- (iv) Is it a restatement of BSM-1 Q-N1, with internal noise in place of external noise?
- (v) Does it fail under a change of `L`, `q` or `d` inside its stated setting?

A cell that fails any of (i), (ii), (iv) or (v) is downgraded one step (POS → POS-COND → RELOCATES → DIFFERS), with
the reason. Item (iii) decides between POS-COND and RELOCATES directly.

## 8. Controls (run first; each can fail)

VOID set (paper):

| ID | Question | Known answer | Fails if |
|-|-|-|-|
| K-APP | all | a transitive finite bijection is SELECTS (`ensembleDetermined_of_transitive`); the identity is NO-CONSTRAINT | the apparatus returns any other label for either |
| K-LIN-1 | Q1 | LIN on S-inf: `δ₀` and `β_A` are both invariant (`phi_fixes_zero`; R1-INF Lemma 1) | the Q1 argument returns SELECTS for LIN |
| K-LIN-W | Q2 | applied to LIN, the Q2 argument reproduces BSM-1 Q-W∞ in both directions | either direction differs |
| K-LIN-3′ | Q3 | for LIN at d = 1, `α² ≡ 1`, one mover density of R1-INF Prop. 6 is re-checked by hand: conserved, and not a constant plus a coboundary | the check fails; Q3's GIBBS-FAMILY cell for LIN then has no support |
| K-R1 | Q3b, Q1 | R1-INF Lemma 1(a), Lemma 2 and Prop. 9 (a), (b), re-checked at the steps used, since R1-INF awaits a delta review (F11) | a step used does not hold as stated |
| K-LIN-2 | Q4 | Q4a and Q4b agree with SM:296 and BSM-1 Q-E (e1) for LIN at prime `q` | they contradict either |
| K-LIN-4 | Q5 | LIN and S4 preserve levels (E10): CLOSED | any other label |
| K-½ | Q5 | LIN at `q = 2`, with fresh i.i.d. uniform noise added to the current slice at each step in place of deep digits: the window's readout is uniform i.i.d. from `t = 2` for every `λ` (BSM-1 K-½). Finite time, uniform noise only; for non-uniform noise only the stationary law is known (Q-N1, LAW-LIFT Q4), and it is not used | the apparatus returns anything else |

Computation only (VOID set if C1 or C2 runs):

| ID | Known answer | Fails if |
|-|-|-|
| K-LIN-C1 | LIN, d = 1, L = 5, `q = 3`, α = 1: the shell `E = 1` has 19,440 states in 2,160 cycles (SM:296) | the census differs |
| K-DEG | each degenerate instance of §9 reproduces the output of the linear map it equals (LIN; S1 for the `R_q` duplicate; at d = 3, L = 2, `q = 2`, `φ² = id` for LIN and S3, and the once-read neighbour sum for S4) exactly | any output differs |

**Recovery note R-1 (outside the VOID set; no question uses it).** The MIX-PHYS fact at `q = 2ⁿ` (F1) is recovered
by a paper witness for every `n ≥ 4`, `n = 16` included, on a ring with `L ≥ 3`. Take `u = 0`, and compare
`v = e₀` with `v = e₀ + 2^{⌈n/2⌉} e₁`, with `B = T₁ + T₁⁻¹`.
- Both have `E = 1`.
- `Q_B` is 0 for the first and `2^{⌈n/2⌉+1} ≢ 0` for the second.
- So the energy shell is not a single cycle.

The witness fails at `n = 2, 3`. At `q = 2` with odd `L`, SM:296 applies (`p = 2`, `p ∤ L`). It is re-checked
at CK-1 and recorded; a failure would remove only this note.

## 9. Computations, listed separately (none runs without separate owner approval)

- **C1, cycle census (Q4c).** Exhaustive cycle decomposition, with exact per-cycle one-site and adjacent-pair
  marginals.
  - *Instances.*
    - d = 1, `q = 2`, L ∈ {5, 6, 7, 8}: `2^{2L}` = 2¹⁰ to 2¹⁶ states.
    - d = 1, `q = 4`, L ∈ {5, 6}: 4¹⁰ = 2²⁰ and 4¹² = 2²⁴ states.
    - d = 2, L = 3, `q = 2`: 2¹⁸ states.
    - d = 3, L = 2, `q = 2`: 2¹⁶ states.
    - K-LIN-C1: 3¹⁰ states.
  - *Members.* LIN, S4, `R_q`, S1, S2 and S3; X-NL at `q = 4` only.
  - *Degenerate instances*, run only as K-DEG:
    - X-NL at `n = 1` (the exclusive-or of bits);
    - S3 at `q = 2` (the count of ones mod 2 is the neighbour sum);
    - S2 at d = 1 (the maximum plus the minimum of two values is their sum);
    - `R_q` at d = 1, `q = 2`, where `⌊(a+b+1)/2⌋` on bits is OR, which equals S1 (a duplicate, compared with S1);
    - at d = 3, L = 2, `q = 2`, where each of the three distinct neighbours is read twice: LIN gives
      `F = 2(a + b + c) ≡ 0`, so `x(t+1) = x(t−1)` and every cycle has length 1 or 2; S3 gives `2·#ones ≡ 0`, the
      same map; S4 gives `e₂` of `{a, a, b, b, c, c} ≡ a + b + c`, the linear map with each distinct neighbour read
      once. `R_q`, S1 and S2 are not degenerate there, but have no non-trivial LIN comparison at that instance, so
      no cell of that instance is counted as DISCRIMINATES.
  - *Size and outputs.* About 60 instances, the largest 2²⁴ ≈ 1.7·10⁷ states, in integer arithmetic. Estimated
    under one CPU-hour and 1 GB with an array implementation. Outputs: the cycle-length multiset, the number of
    longest cycles, their invariance under translations and `R`, and the Q4c label.
- **C2, readout law (Q5), exact.** d = 1 only, by backward-cone enumeration with dyadic weights in exact integer
  arithmetic. A one-site window at time `t` reads `4t` cone sites (`2t + 1` current, `2t − 1` previous).
  - `n = 2`: a one-site window for `t ≤ 3` (4¹² states); an adjacent pair for `t ≤ 2` (4¹⁰ states).
  - `n = 3`: a one-site window for `t ≤ 2` (8⁸ = 2²⁴ states).
  - *Laws.* `λ`: Bernoulli(p) with p ∈ {1/4, 1/2}. `η` ∈ {i.i.d. uniform deep digits, i.i.d. Bernoulli(1/4) per
    deep bit}, both in `𝒟⁺`. In addition, the all-zero deep law is run, outside `𝒟⁺`, for the single-`η`
    statements only.
  - *Members* as in C1, with X-NL at `n ∈ {2, 3}`. About 120 cases; minutes.
- **How the results are used.** C1 and C2 fill only Q4c, and only the Q5 cells that a paper argument left
  INCONCLUSIVE. Each such cell is labelled [EC], with its instance and its horizon `t₁ ≤ 3`. The verdict is then
  regenerated by §7, unchanged. No statement beyond the horizon, and no d = 3 or class statement, is drawn from
  them.

## 10. Stages and checkpoints

| Stage | Content | Checkpoint |
|-|-|-|
| S0 | branch from `main`; this plan and the audit, after delta review and owner approval | plan commit |
| S1 | Q0 scoring | CK-0, committed before S2 |
| S2 | controls; Q1 lemma; Q2, Q3, Q3b, Q4a, Q4b, Q5 (paper) | CK-1 |
| S3 | Q6, skepticism pass, verdict by §7, novelty record; one independent result review (at most two cycles) | REPORT and review record |
| (C) | C1 and C2 only if approved; K-LIN-C1 and K-DEG first; §7 re-run | CK-C |

**Invariant → checkpoint (§A.41).**

| Property asserted | Measured at |
|-|-|
| physical scoring precedes the mathematics | the CK-0 commit precedes CK-1 |
| controls evaluated before any label | the CK-1 control table precedes its labels, and each label cites it |
| member list, definitions and §7 unchanged | §3 and §7 are identical at S0 and S3 |
| verdict generated by §7 from committed labels | REPORT cites each label's checkpoint |
| computed cells only where approved, and only for INCONCLUSIVE paper cells | CK-C lists the approval and the cells |

**Review plan.** Writer: Claude. A delta review of this revision; one independent result review at S3; each at
most two cycles. Bound: a report of at most 400 lines.

## 11. Coordination

- **EMERGENT-LIN (#1049; draft PR #1698, `research/emergent-lin-1049-20261201`).**
  - Overlap in members: S1, X-NL and S4 are its negative controls, and S2 is its T_os, j = 1.
  - Its H-DITHER is in substance a member of this unit's `𝒟⁺`. Neither unit uses the other's assumption or result
    as support (§4).
  - This unit reports readout laws only and draws no conclusion about linear emergence.
  - No file is shared: that PR touches only `verification/programmes/substratum/emergent-lin-1049-20261201/`.
- **NL-DEPTH (#1010; draft PR #1699, `research/nl-depth-1010-20261201`).**
  - Q5 stays at finite depth. Inverse limits, a deep supply without recurrence, and the recursive selection of `η`
    belong to NL-DEPTH.
  - NL-DEPTH's reference prior is stated there and not adopted, and is not used here.
  - A RELOCATES label is handed to it as a question.
  - No file is shared.
- **NL-ENERGY (#1049 with #1217).** Q3 uses its conserved-density results once they land and searches for none.
  If a result lands after CK-1, Q3 is re-labelled by the same rule before S3.
- **#914.**
  - Feeds O-BORN and O-OBSMU's μ leg.
  - Record formation (the O-ACC/O-REC diagnostic) is not touched.
  - P8, diffusivity and convergence are not used or studied.
- **#1216 (OI-QM-APPROX-1).** No noise classes are introduced. A Q5 RELOCATES or SELECTED-ON-𝒟⁺ label is reported
  there as a candidate internal source.
- **BSM-2 (#1677), P8 (#1675) and #1082.** Provenance only; not modified.

## 12. Non-goals

- The Born exponent, the connection between law and exponent, and parts (c) and (d) (O1, O-INS).
- Convergence to `β_A` or to any law from preparations, for any rule: asymptotic randomization, diffusivity,
  non-randomization, and obstruction statements of that kind (OQ-1).
- External-noise selectors (BSM-2's P4); record formation; searching for conserved densities; the emergence of
  linear dynamics; infinite-depth carriers.
- Adopting, ranking or weakening any rule or premise. Any manuscript, ledger, registry, Lean or C-1 change.
  Landing, which is a separate owner decision under §A.46 item 8.

## 13. Owner questions

- **OQ-1.** Does "No further diffusivity investigation is authorized" (#914 comment 7284538982) also extend to
  convergence questions for nonlinear rules? The plan excludes all convergence questions either way, and a
  different answer would need a plan amendment.
- **OQ-2.** Approve or decline C1 and C2, separately (§9).
- **OQ-3.** Accept S4 as a comparison member, although A5-FEAS excluded it as a substratum candidate (D5, D7).
- **OQ-4.** Accept the d = 1 analogs of §3 as fixed for C1 and C2.
- **OQ-5.** The recorded writer of #1059 (b) for the paused measure analysis and C-1 is `writer-born` (BS-AUDIT
  §2). Whether that entry is updated is the owner's decision.

## 14. Stop conditions

Each of the following stops the unit, and is reported to the owner:
- a control in the VOID set fails;
- a step needs a new premise, a rule outside §3, a computation that is not approved, or a change to a record;
- evidence conflicts with the audit;
- a question reaches a non-goal.

## 15. Disposition of the review of draft 1 (REJECT, text-only)

| Finding | Disposition | Where |
|-|-|-|
| 1. POS and POS-COND unreachable | Accepted. `λ` is restricted to `0 < p < 1` and `η` to `𝒟⁺`, which has full support. Q4b UNIQUE maps to SELECTS for M5, with Q4c excluded from POS. Q3 GIBBS-UNIQUE and Q3b UNIQUE map to SELECTS; Q2 FAILS-FOR-SOME maps to PREDICTION-FIXED (D-2). Q1 is a lemma and carries no verdict. Reachability is stated for each label | §6 Q2–Q5, §7 |
| 2(a). Decided discriminating cells fell to INCONCLUSIVE | Accepted. DIFFERS (rule 5) is added, with a generated sentence. Q5 adds DEEP-DEPENDENT | §6 Q5, §7 |
| 2(b). OBSTRUCTS-removal undefined | Accepted. Removed, with OBSTRUCTS (finding 4) | §6 Q3, §7 |
| 2(c). SAME-* excluded by S4-C1 | Accepted. Disclosed in §5 and audit F10. SAME-MEMBERS is removed; SAME-CLASS is kept only for completeness, marked unreachable on the record | §5, §7 |
| 3. M3 not rule-independent without (G3) | Accepted. F2 is scoped to (G3) and finite counting. M3′ is added as a mechanism, with Q3b and control K-R1 | audit F2; §4, §6 Q3b |
| 4. OBSTRUCTS is a convergence statement | Accepted. Removed. Q3 draws no convergence statement, and §12 lists obstruction statements as a non-goal | §6 Q3, §12 |
| 5. Wrong assumption named; the sentences overreach; H-DITHER | Accepted. H-DEEP (deep law in `𝒟⁺`) is stated physical-first, with §A.29 levels (physical NONE). H-RES is restated as a criterion. Rules 3 and 4 name `𝒟⁺`, H-DEEP, the members, the depth and the time range; rule 6 names 𝒞. H-DITHER and NL-DEPTH's prior are recorded under §A.46 item 7 | §4, §7, §11 |
| 6. K-LIN-2b underspecified; its failure clause contradicts VOID | Accepted. It becomes recovery note R-1, outside the VOID set, covering `n ≥ 4` (with `n = 16`), with the witness stated | §8; audit F1 |
| 7. K-EXT mis-posed; no Q2 control; K-LIN-3 is a transcription check | Accepted. K-EXT is replaced by K-½: LIN at `q = 2`, uniform fresh noise, finite `t`, with Q-N1's stationary scope stated. K-LIN-W is added. K-LIN-3 is replaced by K-LIN-3′, a hand re-check of a mover density | §8 |
| 8. Dependency set conflated with the cone | Accepted. `D_k` is defined as the actual dependency set, contained in the cone | §2 |
| 9. E2's directions | Accepted. Both directions and the bridge are stated | audit E2 |
| 10. R1-INF's standing | Accepted. The outstanding delta review is stated, and K-R1 re-checks the steps used | audit E6; §8 |
| 11. Search reporting | Accepted. The asymptotic-randomization hits and SC34 are listed; the Roberts/Vivaldi hits are recorded as false positives | audit §7 |
| 12. Writer refinement; EMERGENT-LIN branch | Accepted. `writer-born` remains the recorded writer of the paused work; isolation removes the conflict. The EMERGENT-LIN and NL-DEPTH branches and PRs are recorded | audit §2; §11, OQ-5 |
| 13. Nits | Accepted. C1 and C2 sizes are corrected, the `R_q` = S1 duplicate is noted, C2 horizons are stated, Q0's scale is defined against §A.29, item (v) now triggers a downgrade, and stages and controls are reduced (S2–S5 merged into CK-1; 8 paper controls; 7 verdict labels, one marked unreachable) | §2, §6, §7, §8, §9, §10 |
| D-1. Q3 compared as label strings | Accepted. Q3 cells are compared with LIN at a common range r; the Kari–Taati direction is stated | §6 Q3 |
| D-2. Q2 overstated as selecting a law | Accepted. FAILS-FOR-SOME maps to PREDICTION-FIXED, with its own POS sentence; it selects no law on the carrier | §6 Q2, §7 |
| D-3. CLOSED and SELECTED-ON-𝒟⁺ overlap | Accepted. SELECTED-ON-𝒟⁺ takes precedence (first match), and CLOSED requires dependence on `λ` | §6 Q5 |
| D-4. Degenerate instance d = 3, L = 2, q = 2 | Accepted. LIN, S3 and S4 there are added to K-DEG with their exact degenerate forms; cells of that instance are not counted as DISCRIMINATES | §8, §9 |
| D-5. Posit (iv) and the Gibbs restriction unscored | Accepted. Both are named Q0 items. SAME-CLASS is kept, disclosed as unreachable on the record | §6 Q0 |
