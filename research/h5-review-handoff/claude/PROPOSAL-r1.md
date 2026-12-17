# Proposal, revision 1: can operational complementarity survive beyond the structures that explain it?

Proposal only, 2026-12-16. Supersedes `PROPOSAL.md`, which is kept unchanged. Not a
preregistration and not frozen. No premise is adopted, no repository write is made, and nothing
here is executed. Formal execution needs separate owner approval. The retired foundational
assumptions stay retired; the additive rule appears only as a control and as the setting of
existing theorems.

Revised against the advisory review of the complete archive as it was summarised to me. I have
not seen the full review text. A point it makes that the summary omits is not addressed here.

Items marked † rest on literature cited from memory. Derivations in §4 are the writer's and
unreviewed, except where stated.

**Goal link.** Serves the OI ↔ QM question of #914 and M4 of #1973. It would decide how far
operational complementarity extends beyond bracket-preserving additive dynamics, and whether
anything in that extension differs operationally from the additive regime. It does not decide
whether OI reproduces quantum mechanics.

***

## 1. Changes from the previous version

| Review point | Change |
|---|---|
| Anti-symplectic linear counterexample | Verified by hand (§4 D6). The class of "additive in disguise" rules is redefined by zero-bracket preservation, not bracket preservation (§2.1). |
| Separate affinity, bracket preservation, zero-bracket preservation, operational complementarity | Four separate properties with the known implications and non-implications between them (§2.1, §2.2). |
| Relabeling does not refute the trilemma | Corrected. The relabeled rule satisfies locality and complementarity and fails the third property, so it is consistent with the trilemma. What it refutes is the step "local and complementary implies affine". The trilemma is retained as an open conjecture (§3). |
| Entropy conditions for OPC-E to imply OPC-B | The implication was wrong as stated. Replaced by a conditional-entropy form that implies both without conditions (§2.2). |
| Theorem G and full-pair records | Theorem G does not apply to full-pair records; stated, with what does apply (§5 U2). |
| Bounded evidence against universal classification | Every computational outcome is now worded as bounded evidence. Only a counterexample is universal (§5, §6). |
| Explanation of the four-site excess | The copy mechanism is kept with the odd-tick qualification. The source of the extra information is now a separate question with two candidates and an exact reduction that separates them (§4 D4, §5 U4). |
| Exhaustive enumeration underestimated | Withdrawn. The count in the review is right: about 8 × 10^12 rule-and-law combinations at three symbols and seven sites. Replaced by an analytical reduction and a staged search of a small family with explicit ceilings, itself held pending the owner's ruling (§5 U3). |
| Native-rule unit needs a feasibility assessment | Reduced to a feasibility assessment. No computation is proposed (§5 U5). |

***

## 2. Definitions

### 2.1 Structural properties of the update

Write the update as Φ(c, p) = (H(c, p), c). ω is the standard bracket on pairs.

| Name | Meaning |
|---|---|
| **AFF** | Φ is affine for some abelian group structure on the alphabet. A statement about arithmetic only. |
| **BP** | Φ is AFF and its linear part preserves ω. |
| **ZBP** | Φ is AFF and its linear part preserves zero brackets: ω(x, x′) = 0 implies ω(Mx, Mx′) = 0. Over a field this means ω(Mx, Mx′) = μ·ω(x, x′) for one unit μ†. BP is μ = 1. |
| **BP-unit, ZBP-unit** | The same two conditions on unit-step differences at every state, for maps that need not be affine. |
| **≈** | Two rules are equivalent when a relabeling of the alphabet carries one to the other. The relabeling may depend on the site, on the slot (current or previous value) and on the tick, provided it maps current-value reads to current-value reads. |
| **𝒜** | The rules equivalent to a ZBP rule. This replaces "AFF\*" of the previous version. |

Known relations:

- BP ⇒ ZBP ⇒ isotropic laws stay isotropic.
- ZBP ⇏ BP: y(t+1) = A·y(t) + y(t−1) has μ = −1 (§4 D6). More generally y(t+1) = A·y(t) − μ·y(t−1) has multiplier μ for any unit μ.
- AFF ⇏ ZBP: the corpus's K-NONSYMP control and my linear non-symplectic control, with a multiplier that differs between sites.
- Membership of 𝒜 does not imply AFF in the given labels (§4 D3).

### 2.2 Operational complementarity

Defined without ω. For a site i at a deadline, Z = c_i and X = p_i. R1, R2 are disjoint record
regions not containing i.

| Name | Statement |
|---|---|
| **OPC-U** | H(Z \| R1) + H(X \| R2) ≥ log q. |
| **OPC-E** | I(Z ; R1) + I(X ; R2) ≤ log q. |
| **OPC-B** | Z and X are not both determined, Z by R1 and X by R2. |
| **OPC-G** | For commuting records held by one observer, the gains satisfy g_Z + g_X ≤ 1 (the conclusion of the kernel Theorem G). |

Relations:

- OPC-U ⇒ OPC-B, with no condition. If both were determined the left side would be zero.
- OPC-U ⇒ OPC-E, because each marginal entropy is at most log q.
- OPC-E ⇒ OPC-B only when H(Z) + H(X) > log q under the prior. It fails otherwise: if Z is
  known beforehand, OPC-E allows X to be fully recorded and OPC-B forbids it. The previous
  version asserted the implication without this condition.
- OPC-U is the form of the quantum bound for a conjugate pair with two memories†, so it is the
  primary quantity from here on.
- OPC-G and OPC-U measure different things (guessing probability against Shannon entropy). For
  affine laws over a prime field both reduce to "not both determined". In general neither is
  known to imply the other; U2 asks for a proof or a witness each way.

**Consequence for the archived numbers.** The archive reports OPC-E only. On the rings of five
and six sites the rounded rule stayed below the OPC-E bound, but its marginals were not uniform,
so those runs do not show that OPC-U held. Whether it did is not known from the archive. The
four-site excesses violate OPC-E and therefore OPC-U.

### 2.3 State classes and alphabet tiers

Unchanged from the previous version: product half-known, isotropic, coarse, and pair-known as
counter-control; tier A (odd prime field), tier B (field of even characteristic), tier C (the
ring ℤ/2^k, native at k = 16).

***

## 3. Conjectures

**Trilemma (open conjecture, retained).** For a second-order reversible nearest-neighbour rule
on a fixed triangle-free graph, at most two of the following hold:

- (L) the rule is local on the fixed graph;
- (C) OPC-U holds exactly for every product half-known law, at every tick;
- (X) the observer's operational theory is contextual, with operational equivalences certified
  from the rule itself.

No counterexample is known. Neither the relabeled rule nor the anti-symplectic rule is one: each
has (L) and (C) and, as far as is known, not (X).

**One route to it, in two steps:**

- **T1.** (L) and (C) imply membership of 𝒜.
- **T2.** A rule in 𝒜 has a non-contextual operational theory for the half-known class. For
  the affine restricted-knowledge theory this is the known result†. Its extension to μ ≠ 1 and
  to slot- and tick-dependent relabelings needs checking.

T1 and T2 together give the trilemma. The trilemma does not need T1: a complementary rule
outside 𝒜 refutes T1 and leaves the trilemma open until its contextuality is tested.

**T1-sep (the case that covers the native rule).** For rules of the separable form
Φ(c, p) = (F(c) − μ·p, c): (L) and (C) imply F affine with symmetric coupling. The rounded rule
is of this form. Within this form the structural question is already closed by D1; T1-sep asks
whether the operational property forces the same conclusion.

***

## 4. Preliminary derivations (writer's, unreviewed unless stated)

**D1. Discrete form of W-1, extended.** For Φ(c, p) = (F(c) − μ·p, c) with F_j independent of
c_j and depending only on neighbours of j, on a triangle-free graph: BP-unit (for μ = 1),
ZBP-unit and "F affine with symmetric coupling" are equivalent. The zero-bracket condition on
the pair of unit steps (c_i, c_j) is Δ_i F_j = Δ_j F_i, the same equation as before, and the
second-difference argument of the previous version applies unchanged. It uses only differences
and holds over any abelian group, tier C included.

**D2.** Preservation of the bracket, or of a constant multiple of it, on all pairs of steps
forces AFF with no locality assumption.

**D3. Relabeled additive rule.** For a permutation σ,
y′(t+1, i) = σ( Σ_j A_ij σ⁻¹(y′(t, j)) − σ⁻¹(y′(t−1, i)) ) is local, not affine in the given
labels for generic σ, fails BP-unit, and has the additive rule's entropies exactly. It is in 𝒜.
It shows that (L) and (C) do not imply AFF in the given labels. It does not bear on the
trilemma.

**D4. The four-site ring.** Three parts with different status.

- *Algebra.* Sites 0 and 2 share both neighbours, so d_t = y_t(0) − y_t(2) obeys
  d_{t+1} = −d_{t−1} for every drive. From c known, d vanishes at even ticks. At an even tick
  site 2 holds a perfect copy of c_0. At an odd tick it holds a perfect copy of p_0, the
  previous value. This matches the archived peaks: ticks 4, 4 and 15.
- *Not explained by the copy.* The bound is exceeded because the other variable is also partly
  recorded elsewhere. In the additive rule that leak is exactly zero.
- *Two candidate sources.* (α) The drive G(cen(l) + cen(r)) depends on the two neighbours
  through centred integer lifts, not only through their sum modulo q, so a wrap-around couples
  the difference d into the symmetric sector. (β) Nonlinear correlation inside the symmetric
  sector alone.
- *Exact reduction that separates them.* If the drive is any function g of the modular sum,
  the 4-ring splits exactly: S = y(0) + y(2) and U = y(1) + y(3) obey S_{t+1} = 2g(U_t) − S_{t−1}
  and U_{t+1} = 2g(S_t) − U_{t−1}, while the two differences obey d_{t+1} = −d_{t−1}. Source (α)
  is then absent by construction. An excess that survives is (β).

**D5.** Over ℤ/2^k, 2^(k/2)·c_i and 2^(k/2)·p_i commute, so the low k/2 digits of both can be
known together. Unchanged.

**D6. Anti-symplectic linear rule (reviewer's counterexample, checked by hand).** For
M(c, p) = (Ac + p, c) with A symmetric:
ω(Mx, Mx′) = (Ac + p)·c′ − c·(Ac′ + p′) = p·c′ − c·p′ = −ω(x, x′). The rule is local, linear,
reversible and ZBP with μ = −1, so isotropic laws stay isotropic and the additive
complementarity results carry over. It is not BP. Under the previous version's definition it
would have been counted as a complementary rule outside the additive class, which is wrong.
I have not run it; the check is algebraic.

***

## 5. Units

Each computational statement below is bounded evidence: it holds or fails for the stated
graphs, alphabets, laws and ticks. A failure is a counterexample and is universal. A pass is
not a classification and supports a conjecture only. Exact saturation or violation of a bound
is decided by exact integer comparison of the counts, not by floating-point entropies, which
are used for reporting only.

### U1. Formal statements (Lean targets)

1. D1 over an arbitrary finite abelian group.
2. D6 as a kernel witness that ZBP holds and BP fails, with the isotropy conclusion.
3. D3 as a kernel witness, at five symbols, that complementarity in the sense of OPC-B holds
   where BP-unit fails.
4. The 4-ring splitting of D4 for a modular-sum drive.

Outcome: each proved, or the counterexample showing which assumption carries it.

### U2. Reconciliation with Theorem G

Paper-first.

- **Scope of Theorem G.** One observer, adaptive affine protocols, a finite field, an isotropic
  prior that does not involve the pair, bracket-preserving branch maps, and records that
  pairwise commute at each leaf. It does not apply to full-pair records: a record list that
  contains both values of a record site does not commute, and the theorem's own control
  `commuting_record_needed` reaches gains (1, 1) when that hypothesis is dropped.
- **What covers full-pair records.** Two holders in disjoint regions. For affine isotropic laws
  the statement is `OICopy1.c1`. For two single functionals, one per region, disjointness makes
  them commute and Theorem G applies to that two-record protocol. For partial information over
  a ring it does not, and a separate statement is needed.
- **Does the hypothesis need bracket preservation or only zero-bracket preservation?** D6
  suggests the latter. Target: restate `Reciprocal` with a unit multiplier and check that the
  proof of `theorem_G` goes through.
- **Tier C.** Target: for an isotropic law over ℤ/2^k and a pair with unit bracket, OPC-U holds.
  Prove or refute.
- **Table to deliver.** For OPC-U, OPC-E, OPC-B and OPC-G in tiers A, B and C: which implies
  which, each with a proof or a witness.

### U3. Reduction first; a small staged search only if permitted

**The previous enumeration is withdrawn.** It is replaced by two steps.

*Step 1, analytical, no search.* Derive necessary conditions for (C) from the smallest
configuration: one site, its neighbours, one and two ticks. Aim: a short list of algebraic
conditions on the local map that any exactly complementary separable rule must satisfy, and a
proof or disproof that they force F affine (T1-sep at three symbols, where the whole family has
3^9 = 19,683 members).

*Step 2, held.* Only if step 1 leaves a residue, and only on the owner's ruling, a staged check
of that residue within the separable two-neighbour family at three symbols:

| Stage | Content | Ceiling |
|---|---|---|
| A | Each remaining rule, two maximal laws, 5-ring, ticks ≤ 8 | at most 19,683 rules; 1 CPU-hour |
| B | Survivors of A, all 7,776 maximal product laws on the 5-ring | at most 500 survivors and 8 CPU-hours; above 500, stop and report the count |
| C | Survivors of B, rings of 6 and 7 sites | at most 50 survivors and 8 CPU-hours |

Decision rule: a nonlinear survivor of stage C is a candidate, bounded-evidence counterexample
to T1-sep and goes to a proof attempt. No survivor means T1-sep has no counterexample within
these bounds. Neither result classifies anything beyond them.

The general family H(l, r, p) at three symbols, and any two-symbol family, are not proposed.

### U4. The four-site excess

In order:

1. Kernel or hand proof of the splitting in D4 (U1 item 4).
2. Recompute the archived four-site cases in OPC-U form.
3. Replace the drive by a function of the modular sum, same G. Decision rule fixed now: the
   excess vanishes exactly, so source (α) carries it; or it persists, so (β) contributes.
4. Recompute the archived five- and six-site cases in OPC-U form. This is the open point noted
   in §2.2.
5. Twin-free graphs: cycles of 5 to 8 sites and the cube graph, odd primes 5 to 23.

Ceiling: exact enumeration of at most 6 × 10^6 states per case; 4 CPU-hours in total.
Wording of outcomes: "an OPC-U violation exists on the following twin-free cases" (universal),
or "no OPC-U violation found on the following cases" (bounded). The word "artefact" is not
used as a verdict.

Independent reproduction: the reviewer re-implements the quantities from §2.2.

### U5. Native rule: feasibility assessment only

No computation is proposed. The assessment answers:

- The smallest six-neighbour torus without twin sites has side 4 and 64 sites. Exact enumeration
  of a half-known law on it is out of reach at any alphabet. What exact alternatives exist?
- Restricting the unknown part to a small cluster makes the rest pair-known, which is a
  different state class. Is any restricted design still a test of the half-known class?
- Sampling estimates of conditional entropies are biased toward apparent violations. Is there
  an estimator with a one-sided guarantee?
- Can the reduction of U3 step 1 or the mechanism found in U4 be carried to the six-neighbour
  rule analytically?

Outcome: a design with a stated validity argument and ceiling, or the statement that no valid
design is currently known.

### U6. Assumptions for equivalence to the stabilizer subtheory

Paper-only ledger, as in the previous version, with one addition: for each assumption, whether
it survives a multiplier μ ≠ 1.

### U7. What counts as an observable departure from quantum mechanics

Unchanged: structure-certified excess, capacity-certified excess, shortfall, model mismatch.
"Matched" means the same certified causal structure, capacity, record resolution and
record-holding regions on both sides.

***

## 6. What each outcome changes

| Outcome | Consequence |
|---|---|
| T1-sep proved at three symbols | For separable rules there, exact complementarity is the additive structure. The native question becomes approximate complementarity. |
| A nonlinear separable rule survives the bounded checks | A candidate for a rule that is complementary without the structure. Proof attempt, then a contextuality test. |
| U4 step 3: excess vanishes | The four-site excess is a wrap-around effect of the centred lift. Whether wrap-around occurs in a physical regime becomes the question. |
| U4 step 3: excess persists | Nonlinearity alone breaks OPC-U once a perfect copy channel exists. Exact copy channels in the native rule become the thing to look for. |
| U4 step 4 or 5 finds a violation | Exact complementarity fails for rounded rules on ordinary graphs, universally for those cases. |
| U5 finds no valid design | Stated. No claim about the native rule. |

No outcome adopts a premise. None is evidence that OI reproduces quantum mechanics.

***

## 7. Review, order and limits

- One independent non-author review of this plan before any execution, and one of the results.
- Order: U1 and U2; U4 steps 1 to 4; U3 step 1; then U4 step 5, U5's assessment, U6 and U7.
  U3 step 2 only on the owner's ruling.
- Total computational ceiling for everything proposed outside U3 step 2: 4 CPU-hours.
- §4 is unreviewed apart from D6, which is the reviewer's. D4's two sources are hypotheses.
- T2 is quoted from the literature for the affine bracket-preserving case only.
- Nothing has been measured in OPC-U form, in tier C, or on the native rule.
- Who writes and who reviews is the owner's decision.
