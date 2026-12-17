# Proposal, revision 2: how far does operational complementarity extend beyond additive structure?

Proposal only, 2026-12-16. Supersedes `PROPOSAL-r1.md`, which is kept unchanged. Not a
preregistration and not frozen. No premise is adopted, no repository write is made, and nothing
here is executed. No computation was run for this revision; every check in it is by hand.
The retired foundational assumptions stay retired.

Revised against the second advisory review as it was summarised to me. I have not seen the
review document itself. A point it makes that the summary omits is not addressed here.

Items marked † rest on literature cited from memory. Derivations in §4 are the writer's and
unreviewed, except where a reviewer's result is named.

**Goal link.** Serves the OI ↔ QM question of #914 and M4 of #1973. It would decide whether
operational complementarity can hold for a local rule that no admissible relabeling reduces to
an additive one. It does not decide whether OI reproduces quantum mechanics.

***

## 1. Changes from revision 1

| Review point | Change |
|---|---|
| Eight-site counterexample to the symmetric-coupling conclusion of T1-sep | Checked independently and confirmed (§4 D7). The check gives a direct reason: the rule preserves a staggered bracket. T1-sep's conclusion is replaced by a weaker one that the example satisfies (§3). |
| Analytical prediction for the modular-sum four-site controls | Checked independently and confirmed for all three archived assignments (§4 D4). Those runs become implementation controls with a known answer. The open part is isolated (§4 D8). |
| Distinguish affinity, symmetric coupling, zero-bracket preservation, relabeling equivalence, operational complementarity | Five separate properties, with the form each bracket statement refers to (§2.1). |
| Fixed graph or graph family | Every conjecture now carries its quantifier. Filters are restricted so they cannot discard a candidate the quantifier admits (§2.4, §3, §5 U3). |
| Predictable initial conditions against acquired information | The conditional-entropy bound is reported as a preparation term and an acquisition term, with separate failure modes (§2.2). |
| Analytical resolution first | The search and the expanded geometry survey stay suspended. A concrete analytical target replaces them as the next step (§4 D8, D9; §5 U3). Proposed computation falls to one CPU-hour (§7). |
| Contextuality against capability beyond a fragment | Two separate properties, X1 and X2. The original trilemma is retained with X1 (§3). |

***

## 2. Definitions

### 2.1 Five structural properties

The update is Φ(c, p) = (H(c, p), c). A *site-diagonal form* is
ω_ε(x, x′) = Σ_i ε_i (c_i p′_i − p_i c′_i) with every ε_i a unit. The standard bracket is ε ≡ 1.
Site-diagonal forms are the ones for which every product half-known law is isotropic, records
in disjoint regions commute, and each site's pair has a non-zero bracket.

| Property | Meaning |
|---|---|
| **AFF** | Affine for some abelian group structure on the alphabet. Arithmetic only. |
| **SYMC** | AFF and separable, Φ = (Ac − μp, c), with A symmetric. |
| **ZBP(ε)** | AFF, and the linear part maps zero brackets of ω_ε to zero brackets. For separable linear rules this holds iff ε_i A_ij = ε_j A_ji for all i, j (§4 D1). I call such a coupling *diagonally symmetrizable*. ZBP with no argument means ZBP(1). |
| **≈** | Equivalence under relabeling of the alphabet. The relabeling may depend on site, slot and tick, and must map current-value reads to current-value reads. It changes the description and nothing an observer can do. |
| **OPC** | Operational complementarity, §2.2. Defined with no reference to any bracket. |

𝒜 is the set of rules equivalent under ≈ to a rule that is ZBP(ε) for some ε.

Relations established or checked:

- SYMC ⇒ ZBP(1) ⇒ ZBP(ε) for some ε.
- ZBP(ε) for some ε ⇒ OPC on that graph, over a prime field (§4 D7, lemma).
- ZBP(1) ⇏ SYMC with μ = 1: the anti-symplectic rule (μ = −1).
- ZBP(ε) for some ε ⇏ ZBP(1) and ⇏ SYMC: the eight-site rule (§4 D7).
- AFF ⇏ ZBP(ε) for any ε: a multiplier on p that differs between sites.
- OPC ⇏ AFF in the given labels: the relabeled additive rule.
- Whether OPC ⇒ membership of 𝒜 is the open question.

### 2.2 Operational complementarity, in two terms

For site i at a deadline, Z = c_i and X = p_i. R1, R2 are disjoint regions not containing i,
whose values at the deadline are the records. All entropies are under the preparation law.

- **Preparation term** P = H(Z) + H(X). What can be predicted from the preparation alone, with
  no record consulted.
- **Acquisition term** A = I(Z ; R1) + I(X ; R2). What the records add. It is physically
  acquired: it exists only because the dynamics carried it into R1 and R2.
- **OPC-U** is P − A ≥ log q, that is H(Z | R1) + H(X | R2) ≥ log q.

Two failure modes, reported separately:

- **Preparation failure:** P < log q. The dynamics has made both variables predictable from the
  preparation with no observer involved.
- **Acquisition failure:** P ≥ log q and P − A < log q. Records hold more than the bound allows.

OPC-B (not both determined) and OPC-E (A ≤ log q) follow from OPC-U. OPC-E alone implies
OPC-B only when P > log q. OPC-G is the guessing-probability form of the kernel Theorem G, for
one observer with commuting records. **(C)** below means OPC-U for every product half-known law,
every tick and every admissible pair of regions.

### 2.3 Two meanings of "beyond the additive regime"

- **X1 (capability).** The observer's operational theory is not contained in the
  restricted-knowledge theory of the same alphabet: some preparation, transformation or
  measurement statistics lie outside it.
- **X2 (contextuality).** The operational theory admits no non-contextual model, with the
  operational equivalences certified from the rule.

X2 ⇒ X1, because the restricted-knowledge theory is non-contextual†. X1 ⇏ X2: at odd prime
dimension there are states outside the stabilizer set that remain non-contextual for stabilizer
measurements†. In even dimension the stabilizer fragment is itself contextual, so "beyond the
stabilizer fragment" and "beyond the restricted-knowledge theory" are different statements;
this proposal uses the second.

### 2.4 Quantifiers

Each conjecture is stated in two readings.

- **Fixed graph (G).** The rule satisfies (C) on one stated graph G.
- **Family (𝔉).** The same local rule satisfies (C) on every graph of a stated family, for
  example all rings of length at least 5.

The two differ in substance. The antisymmetric rule of D7 is diagonally symmetrizable on every
even ring and on no odd ring. The native lattice is bipartite, so the fixed-graph reading on it
admits staggered structures that a family containing odd cycles would exclude.

**Filter rule.** A computational or analytical filter for a fixed-graph conjecture on G tests
on G only. A filter for a family conjecture may reject on any member of 𝔉. A result on a graph
outside the quantifier is not used to discard a candidate. Revision 1's first filter stage used
a 5-ring and would have discarded the eight-site rule; that design is withdrawn.

Alphabet tiers A, B, C and the state classes are unchanged from revision 1.

***

## 3. Conjectures

**Trilemma (open conjecture, retained in its original sense).** For a second-order reversible
nearest-neighbour rule on a fixed triangle-free graph G, at most two of (L) locality on G, (C)
on G, and X1 hold. No counterexample is known. The relabeled rule, the anti-symplectic rule and
the eight-site rule each have (L) and (C) and are in 𝒜, so none has X1.

**Weaker form.** The same with X2 in place of X1. It follows from the trilemma.

**T1(G).** (L) and (C) on G imply membership of 𝒜. Not refuted by any known example.

**T2.** A rule in 𝒜 does not have X1. This is nearly definitional once ≈ is shown to preserve
the operational theory; that step, for tick-dependent relabelings and for ε ≠ 1, needs writing
out. Non-contextuality then follows from the literature†.

**T1-sep(G), revised.** For a separable rule Φ = (F(c) − μp, c): (L) and (C) on G imply F affine
with diagonally symmetrizable coupling on G. Revision 1's conclusion "symmetric coupling" is
refuted on the 8-ring by D7 and is withdrawn for the fixed-graph reading.

**T1-sep(all rings).** For a translation-invariant separable two-neighbour rule, (C) on every
ring of length at least 5 implies F(l, r) = α(l + r) + γ. D7 does not refute this reading: on
odd rings the antisymmetric coupling is not diagonally symmetrizable, and whether (C) then
fails has not been determined.

T1 and T2 give the trilemma. A complementary rule outside 𝒜 refutes T1 and leaves the trilemma
open until X1 is tested on it. The leading candidate family for such a rule is in D9.

***

## 4. Derivations and checks

**D1. Structural criterion for separable rules, extended.** For Φ = (F(c) − μp, c), with F_j
independent of c_j and depending only on neighbours of j, on a triangle-free graph, and a
site-diagonal form ω_ε: zero-bracket preservation on unit steps is
ε_j Δ_i F_j = ε_i Δ_j F_i at every state. Applying Δ_k as in revision 1 gives vanishing second
differences, so F is affine with ε_i A_ij = ε_j A_ji. Conversely that condition gives
ω_ε(Φx, Φx′) = μ·ω_ε(x, x′). Weights that change with the tick can only change by one global
unit, so constant weights lose nothing. Around any cycle of the graph the condition requires
the product of A_ij / A_ji to equal 1. Revision 1's D1 was the case ε ≡ 1 and was presented as
if it were the whole criterion.

**D2, D3, D5, D6.** Unchanged from revision 1.

**D4. The four-site ring: copy mechanism and the modular-sum controls.**
Notation: S = y(0) + y(2), U = y(1) + y(3), d = y(0) − y(2), e = y(1) − y(3); preparation c = 0,
p uniform; q odd. Then S, U, d, e start at zero, and their previous values are four independent
uniform variables. Write δ and η for the previous values of d and e.

- For every drive, d_{t+1} = −d_{t−1}. So d vanishes at even ticks and equals ±δ at odd ticks.
  At an even tick site 2 holds c_0; at an odd tick it holds p_0.
- For a drive that is a function g of the modular sum, the ring splits:
  S_{t+1} = 2g(U_t) − S_{t−1}, U_{t+1} = 2g(S_t) − U_{t−1}, and likewise e_{t+1} = −e_{t−1}. The
  pair (S, U) never sees δ or η.
- *Check of the reviewer's prediction.* Even tick, Z = S_T/2 and X = (S_{T−1} ± δ)/2.
  - q = 11, tick 4, R1 = {1, 2}, R2 = {3}: site 2 holds Z, so H(Z | R1) = 0. Site 3 holds
    functions of U and η only. δ is uniform and independent of them and of S, so X is uniform
    given R2. Sum = log q.
  - q = 17, tick 4, R1 = {2}, R2 = {1, 3}: the same argument. Sum = log q.
  - q = 23, tick 15 (odd), R1 = {1}, R2 = {2, 3}: now X = S_{T−1}/2, held by site 2, and
    Z = (S_T ± δ)/2 with site 1 holding functions of U and η only. Sum = log q.

  The prediction is confirmed: normalized sum exactly 1 in all three, for the reason the
  reviewer gives. It is limited to odd q, this preparation and these assignments.
- For the archived rounded drive G(cen(l) + cen(r)), the drive depends on the neighbours
  separately through the centred lifts, so d and e enter the symmetric sector and δ no longer
  hides anything exactly. This is source (α) of revision 1, and D4 shows it is sufficient to
  account for the three archived excesses. It does not show it is the only source.

**D7. The eight-site rule (reviewer's counterexample, checked independently).**
Rule: z_i(t+1) = z_{i−1}(t) − z_{i+1}(t) − z_i(t−1) over three symbols on the 8-ring.

- *Via relabeling.* Take the anti-symplectic rule y_i(t+1) = y_{i−1}(t) + y_{i+1}(t) + y_i(t−1)
  and set z_i(t) = h(i − t)·y_i(t) with h of period 4, h = (+, +, −, −). The three coefficients
  become h(u)h(u) = 1, h(u)h(u+2) = −1 and h(u)h(u+2) = −1, which is the stated rule. The ring
  length must be a multiple of 4. A sign change is a bijection of the alphabet applied site by
  site and tick by tick, so every entropy in §2.2 is unchanged, and product half-known laws map
  to product half-known laws.
- *Directly.* The rule preserves the staggered form ω_s = Σ_i (−1)^i (c_i p′_i − p_i c′_i)
  exactly: the cross terms cancel in pairs. This is D1 with ε_i = (−1)^i, and it holds on every
  even ring.
- *Lemma used.* Let the law be uniform on a coset whose fixed functionals J are isotropic for a
  site-diagonal form, over a prime field. If Z were determined by R1 and X by R2, write
  Z = j + ρ and X = j′ + σ with j, j′ in J and ρ, σ supported on R1, R2. Site-diagonality and
  disjointness give ω_ε(Z, X) = 0, contradicting ε_i ≠ 0. Information about a linear functional
  under an affine law is all or nothing, so at most one conditional entropy is zero and the
  other is log q.
- *Conclusion.* The rule is local, reversible, linear, has antisymmetric coupling, has no twin
  sites, and satisfies (C) on the 8-ring. The reviewer's claim holds. It holds for any odd prime
  and, by the direct argument, on any even ring.
- *What it does not show.* On an odd ring the coupling is not diagonally symmetrizable. Whether
  (C) fails there is open.

**D8. The open part of the four-site question, in closed form.** With a modular-sum drive, even
tick, R1 = {1} and R2 = {2, 3}: site 1 holds U_T and a value masked by η, so
H(Z | R1) = H(S_T | U_T). Site 2 holds S_T and S_{T−1} masked by δ, and X plus that masked value
equals S_{T−1}, so H(X | R2) = H(S_{T−1} | S_T, U_T). Hence

> OPC-U for this assignment ⇔ H(S_T, S_{T−1} | U_T) ≥ log q,

a statement about the two-variable system (S, U) alone. For g the identity it is saturated,
matching the additive control. For non-affine g it is undecided. This is source (β) of
revision 1 reduced to its smallest instance.

**D9. A candidate family outside 𝒜, and why it is the right first target.**
*Perfect-mask lemma.* If w is uniform on ℤ/q and independent of (x, everything else), then
g(x + w) is independent of x, for every function g. So a drive of the form g(l + r mod q) hides
a variable behind a uniform neighbour exactly as the additive rule does, even when g is not
affine. The rounded drive of the archive does not have this property; that is source (α).
*Candidate.* z_i(t+1) = g(z_{i−1}(t) + z_{i+1}(t)) − z_i(t−1) with g not affine. It is local and
separable, and by D1 it preserves the zero brackets of no site-diagonal form, even on unit steps. No relabeling to an additive rule is known. If
it satisfies (C) on some graph it is the first candidate for a complementary rule outside 𝒜. If
it fails, nonlinearity breaks complementarity even with perfect masking. D8 is this question on
the smallest graph.

***

## 5. Units

A computational pass is bounded evidence for the stated cases. A failure is a counterexample
and is universal for those cases. Exact saturation or violation is decided by exact integer
comparison of counts. Nothing below is authorised by this document.

### U1. Formal statements (Lean targets, analytical)

1. D1 in its extended form, over a finite abelian group.
2. The lemma of D7 for a site-diagonal form, reusing `OICopy1`.
3. Kernel witnesses: the anti-symplectic rule (ZBP(1), μ = −1); the eight-site rule (ZBP(ε),
   not ZBP(1)); the relabeled rule at five symbols.
4. The four-ring splitting and the three predictions of D4.
5. The perfect-mask lemma of D9.

### U2. Reconciliation with Theorem G (paper-first)

As in revision 1, with two additions: restate the theorem's bracket hypothesis for a
site-diagonal form with a unit multiplier and check that the proof goes through; and state its
conclusion in the two-term form of §2.2, saying which term each hypothesis controls.

### U3. Analytical resolution of the candidate family

No enumeration. In order:

1. Decide D8: for which g does H(S_T, S_{T−1} | U_T) ≥ log q hold at all even T? Either a proof
   for a class of g, or one explicit g, T and count that violates it.
2. Decide whether the D9 family is in 𝒜: find a relabeling to an additive rule or an invariant
   that excludes one.
3. If D8 holds for some non-affine g, carry the argument to a twin-free graph in the intended
   quantifier.
4. Odd rings: does the antisymmetric rule of D7 satisfy (C) on the 5-ring? Analytical first; it
   settles whether T1-sep(all rings) has content beyond the fixed-graph reading.

**Suspended pending separate approval:** the staged check of the 19,683-rule family. If it is
ever approved, its filter stages follow §2.4.

### U4. The four-site excess

1. The three modular-sum cases of D4 as implementation controls: required result exactly 1.
2. The archived four-site cases recomputed in the two-term form of §2.2.
3. The archived five- and six-site cases recomputed in the two-term form. This settles whether
   the stricter bound held where the archive shows only the mutual-information form.
4. All assignments and ticks on the 4-ring with a modular-sum drive, compared with D8.

Ceiling: 1 CPU-hour, at most 2 × 10^6 states per case.
**Suspended pending separate approval:** the survey of further geometries.

### U5, U6, U7

Unchanged from revision 1: native-rule feasibility assessment only; the equivalence ledger,
now also recording which assumptions survive ε ≠ 1 and μ ≠ 1; the four cases of observable
departure. U6 uses X1 and X2 as defined in §2.3.

***

## 6. What each outcome changes

| Outcome | Consequence |
|---|---|
| D8 holds for some non-affine g and the rule is not in 𝒜 | A candidate complementary rule outside the additive class. T1 is in doubt; testing X1 on that rule becomes the priority. |
| D8 holds only for affine g | Perfect masking is not enough. Supports T1-sep on the 4-ring; the same argument is tried on twin-free graphs. |
| The D9 family turns out to be in 𝒜 | Another disguise of the additive rule. The class 𝒜 is wider than it looks and the search for an invariant of 𝒜 becomes the task. |
| The antisymmetric rule fails (C) on the 5-ring | The family reading has content: requiring all rings forces symmetric coupling for that rule. |
| U4 step 3 finds a failure on a five- or six-site ring | Exact complementarity fails for the rounded drive on a twin-free graph, by preparation or by acquisition as reported. |

No outcome adopts a premise. None is evidence that OI reproduces quantum mechanics.

***

## 7. Review, order, ceilings and limits

- One independent non-author review of this plan before any execution, and one of the results.
- Order: U1 items 1, 2, 4, 5 and U3 steps 1 and 2 (all analytical); then U4; then U2, U3 steps
  3 and 4, U5, U6, U7.
- Computation proposed: U4 only, 1 CPU-hour. Revision 1's total of up to 21 CPU-hours is
  withdrawn with the suspended items.
- D1, D8 and D9 are unreviewed. D4 and D7 confirm the reviewer's two results by a second
  derivation each; that is agreement between two hand arguments, not a kernel check.
- T2 is not written out for tick-dependent relabelings.
- Nothing has been measured in the two-term form, in tier C, or on the native rule.
- Who writes and who reviews is the owner's decision.
