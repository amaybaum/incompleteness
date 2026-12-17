# Proposal: can a local rule keep operational complementarity and exceed the additive regime?

Proposal only, 2026-12-16. Not a preregistration and not frozen. No premise is adopted, no
repository write is made, and nothing here is executed. Formal execution needs separate owner
approval. The retired foundational assumptions stay retired; no unit below reinstates a finite
total state space, fundamental reversibility as a posit, or a linear microscopic update as a
premise. The additive rule appears only as a control and as the setting of existing theorems.

Items marked † rest on literature cited from memory. Derivations in §3 are the writer's and
unreviewed.

**Goal link.** Serves the OI ↔ QM question of #914 and M4 of #1973. It would decide which of
three roads remains for a fixed-graph nearest-neighbour rule: complementarity fails, the rule is
additive in disguise, or a genuinely nonlinear complementary rule exists. It does not decide
whether OI reproduces quantum mechanics.

***

## 1. Question

The report's trilemma was stated loosely and, as stated, is false (§3 D3). The question in a
form that can be decided:

> For a second-order reversible rule with nearest-neighbour range on a fixed triangle-free
> graph, does exact operational complementarity force the rule to be additive up to a
> relabeling of the alphabet? If not, does any such rule give the observer a contextual
> operational theory?

Two conjectures, kept separate because they have different evidence:

- **T1 (classification).** Local and exactly complementary implies additive for some abelian
  group structure on the alphabet, after site-local relabeling.
- **T2 (ceiling).** A rule that is additive in that sense gives a non-contextual operational
  theory for the half-known state class. For the affine restricted-knowledge theory this is
  the known result†; what needs checking is that relabeling and the choice of group change
  nothing.

A counterexample to T1 is a nonlinear local rule with exact complementarity that is not a
relabeled additive rule. It would be the most valuable object this investigation could find,
and the units are ordered to look for it first.

***

## 2. Definitions (requirements 1 and 2)

### 2.1 Structural properties of the update

Write the update as Φ(c, p) = (H(c, p), c) on pairs of site values.

- **AFF.** Φ is affine over an abelian group structure on the alphabet, with bracket-preserving
  linear part.
- **AFF\*.** Φ becomes AFF after a relabeling of the alphabet, possibly site-dependent.
- **SYM-unit.** For every state and every pair of unit steps a, a′,
  ω(Φ(x+a) − Φ(x), Φ(x+a′) − Φ(x)) = ω(a, a′). This is the discrete counterpart of a
  symplectic Jacobian. It admits nonlinear maps, for example an on-site shear.
- **SYM-all.** The same for all steps a, a′. Stated only to set it aside: it forces AFF (§3 D2).

### 2.2 Operational complementarity

Defined without reference to ω. For a site i at a deadline, with Z = c_i and X = p_i:

- **OPC-G.** For every admissible protocol from every admissible prior, the gains satisfy
  g_Z + g_X ≤ 1, with gain = (q·success − 1)/(q − 1). This is the conclusion of the kernel
  Theorem G.
- **OPC-E.** For disjoint record regions R1, R2 not containing i,
  I(Z ; R1) + I(X ; R2) ≤ log q.
- **OPC-B.** Z and X are not both held exactly in disjoint regions (the conclusion of
  `OICopy1.c1`).

OPC-E implies OPC-B. The relation between OPC-G and OPC-E is part of unit U2.

### 2.3 State classes

- **Product half-known.** Each site has c known and p uniform, or p known and c uniform, or
  both uniform. Defined without ω, so it applies to any rule.
- **Isotropic.** Uniform on a coset fixed by pairwise commuting functionals. Needs a group
  structure; contains the product class.
- **Coarse.** High digits of both c and p known, low digits uniform, with cell area q. Not a
  coset class. This is the class a rounding rule acts on naturally.
- **Pair-known.** Counter-control only.

### 2.4 Alphabet tiers

| Tier | Structure | What is known | What changes |
|---|---|---|---|
| A | Odd prime q, field | Kernel theorems (`c1`, Theorem G). Equivalence of the restricted-knowledge theory with the stabilizer subtheory†. | Nothing; reference tier. |
| B | Field of even characteristic, GF(2^k) | Theorem G is stated for any finite field and its controls are over ℤ/2. | Complementarity holds; equivalence with the stabilizer subtheory fails, which is contextual†. |
| C | Ring ℤ/2^k, native at k = 16 | No kernel result found. | Information is no longer all-or-nothing; 2^(k/2)·c_i and 2^(k/2)·p_i commute (§3 D5). Statements must be in count or entropy form. |

An alphabet of 2^16 values carries several group structures: ℤ/2^16, (ℤ/2)^16, GF(2^16) as a
field, and others. Native arithmetic with carries is tier C. "Additive" in T1 means additive for
some one of them.

***

## 3. Preliminary derivations (writer's, unreviewed)

**D1. Discrete form of W-1.** Let Φ(c, p) = (F(c) − p, c), with F_j independent of c_j and
depending only on neighbours of j, on a triangle-free graph. Then SYM-unit holds iff F is
affine with symmetric coupling.
*Sketch.* For unit steps in c_i and c_j, SYM-unit is Δ_i F_j = Δ_j F_i at every state. Apply
Δ_k. For k = j the left side vanishes by centre independence, so Δ_j Δ_j F_i = 0: F_i is affine
in each neighbour. For k a second neighbour of j, k is not adjacent to i (no triangles), so
the right side vanishes and Δ_k Δ_i F_j = 0: no cross terms. All second differences vanish.
The argument uses only differences, so it holds over any abelian group, tier C included.

**D2. SYM-all forces AFF with no locality assumption.** If the difference map at x preserves ω
on all pairs and Φ is a bijection, then ω(D(y+y′) − D(y) − D(y′), D(z)) = 0 for every z, and
non-degeneracy gives additivity.

**D3. The naive trilemma is false.** For any permutation σ of the alphabet, the rule
y′(t+1, i) = σ( Σ_j A_ij σ⁻¹(y′(t, j)) − σ⁻¹(y′(t−1, i)) ) is nearest-neighbour, nonlinear for
generic σ, fails SYM-unit for the standard form, and satisfies OPC-E and OPC-B exactly for the
product half-known class, because that class and mutual information are label-independent.
Hence T1 is stated up to relabeling, and SYM is not the right invariant.

**D4. Mechanism of the four-site excess.** On the 4-ring, sites 0 and 2 have the same two
neighbours, so d_t = y_t(0) − y_t(2) obeys d_{t+1} = −d_{t−1} for every drive G. This sector is
exactly linear. From c known it gives c_0 = c_2 at even times: a perfect free copy of c_0. The
rounded symmetric sector then leaks some information about p_0 to the other sites. In the
additive rule the same copy exists and the leak is exactly zero. Prediction: the excess needs
a pair of sites with identical neighbourhoods, or more generally an exactly linear sector
beside a nonlinear one.

**D5. Tier C admits simultaneous low-digit knowledge.** Over ℤ/2^k,
ω(2^(k/2)·c_i, 2^(k/2)·p_i) = 2^k·ω(c_i, p_i) = 0. The low k/2 digits of both c_i and p_i can
be known together in an isotropic law. The entropy budget per mode is unchanged.

***

## 4. Units

Each unit states its decision rule before any measurement. A verdict prints only over green
controls. Units are ordered so that the cheapest decisive one comes first.

### U1. Formal statements (Lean targets)

- D1 as a theorem over an arbitrary finite abelian group, reusing the bracket and leapfrog
  definitions of `OICopy1`.
- D3 as a kernel-checked witness: a concrete σ at q = 5 for which SYM-unit fails and OPC-B
  holds. It serves as the control that separates SYM from OPC everywhere else.

Outcome: D1 proved, or the counterexample that shows which assumption carries it.

### U2. Reconciliation with Theorem G (requirement 3)

Paper-first, then Lean where a statement is settled.

| Hypothesis of Theorem G | Status for a nonlinear rule | Question |
|---|---|---|
| Finite field K | Fails in tier C | Is there a count-form statement over ℤ/2^k? Target: for an isotropic law and a pair with unit bracket, the product of the two posterior support sizes is at least q in every cell. Prove or refute. |
| Isotropic prior not involving the pair | Class-dependent | Replace by the product half-known class; state what is lost. |
| Bracket-preserving branch maps (`h1_bridge`) | Fails; `reciprocity_needed` shows the conclusion can fail | For which non-preserving maps does the conclusion survive? D3 gives one family. |
| Commuting records at each leaf | Definable natively as same-time current values | Relation to disjoint-region records of OPC-E: neither implies the other in general; give the witness each way. |
| Branch clause | Protocol-dependent | Restrict first to one-leaf protocols (`nonadaptive_corners`), then adaptive. |

Outcome: a table stating, for OPC-G, OPC-E and OPC-B, which implies which in tiers A, B and C,
each with a proof or a witness.

### U3. Exhaustive classification at small alphabets (requirement 6)

Enumerate every second-order rule y(t+1, i) = H(y(t, i−1), y(t, i+1), y(t−1, i)) on a ring,
with H a permutation in its last argument, for alphabet sizes 2 and 3 (16 and about 10^7 rules,
before symmetry reduction). For each, compute OPC-E and OPC-B exactly from every product
half-known start, on rings of 5, 6 and 7 sites.

Decision rule:

- every exactly complementary rule is AFF\*: T1 survives at these sizes, with the count;
- some exactly complementary rule is not AFF\*: T1 is refuted. That rule goes to U6 for a
  contextuality test.

Controls: the additive rule gives exactly log q; pair-known starts give 2 log q; the D3 family
gives exactly the additive values.

**Owner decision needed before this unit.** It is a search over rule families. The standing
instructions stop further additive model searches and keep the Q2R lane stopped. U3 as written
is one-dimensional and enumerates nonlinear rules, so it is not the stopped work, but its
alphabet-2 family is of the same type as Q2R. I would not run it without an explicit ruling
that it is permitted.

### U4. Is the four-site excess an artefact? (requirement 5)

Hypothesis from D4: an excess needs twin sites.

Graphs: cycles of 5 to 8 sites (no twins); the 4-cycle, K_{2,3} and K_{3,3} (twins); the cube
graph (triangle-free, 3-regular, no twins, pairs sharing two neighbours); a six-neighbour torus
of side 4 at the largest alphabet exact enumeration allows, with restricted unknown support
where needed and the restriction stated.
Alphabets: odd primes 5 to 23 and, separately, 4, 8 and 16 with tier-C definitions.

Decision rule:

- **artefact** if every graph with an excess has twins and no twin-free graph shows one at any
  alphabet tested;
- **genuine** if any twin-free graph shows an excess over green controls;
- in either case, report whether the excess grows, holds or shrinks with q.

Independent reproduction: the reviewer re-implements the quantity from §2.2, not from my
script.

### U5. The native rule across state classes

For the additive rule and the six-neighbour rounded rule, at matched alphabet and matched
record regions, measure OPC-G and OPC-E under the product half-known, coarse and blank classes.

Decision rule:

- bounded under a physically specified class and unbounded under blank: a native complementary
  regime exists; report its fine-grained uncertainty;
- above the bound under every class as size grows: no stable complementary regime for this rule.

Stated limit: exact enumeration does not reach q = 2^16 on a three-dimensional torus. The unit
reports the largest sizes reached and does not extrapolate a verdict to the native alphabet.
If the trend with q is not monotone the result is "unresolved at native scale".

### U6. Assumptions for equivalence to the stabilizer subtheory (requirement 4)

Paper-only ledger. For each item, whether it is established natively, conditional or open:

1. odd local dimension;
2. every isotropic law, mixed ones included, is natively preparable;
3. the natively available transformations generate the full affine symplectic group, which
   needs controllable couplings and not only powers of one update;
4. every commuting family of functionals can be read, with the back-action that randomises the
   conjugates, by native interaction with half-known probes;
5. independent systems compose by direct sum;
6. convex mixtures are available;
7. probabilities are counting under the uniform law, which is the subject of #1059.

In even dimension the ledger ends differently: the regime is the restricted-knowledge theory,
whose multi-system predictions differ from the stabilizer subtheory's. The unit states which
measurement first separates them.

If U3 finds a non-AFF\* complementary rule, this unit also tests its operational theory for
contextuality, using operational equivalences certified from the rule itself.

### U7. What counts as an observable departure from quantum mechanics (requirement 7)

Definitions only; no execution. Four cases, kept apart:

| Case | Definition | Example | What it shows |
|---|---|---|---|
| Excess, structure-certified | Statistics outside the quantum set for a causal or compatibility structure certified natively | Correlations beyond the quantum bound between wings shown to be causally separated | Incompatible with quantum mechanics generally |
| Excess, capacity-certified | Statistics impossible for any quantum system of the certified capacity | OPC-E above log q for a pair certified mutually unpredictable, with capacity fixed by the resource class | Incompatible at that capacity; the first thing to check is whether capacity grew |
| Shortfall | Statistics inside the classical set where the matched quantum model predicts a violation | No contextuality in a scenario where quantum two-level systems show it | Compatible with quantum mechanics as mathematics; fails to reproduce observed quantum behaviour |
| Model mismatch | Disagreement with one quantum model under one identification | A phase-space operator with a negative eigenvalue | Failure of that representation only |

"Matched" means the same certified causal structure, the same capacity, the same record
resolution and the same record-holding regions on both sides of the comparison. A classical
regime is a shortfall, never an excess.

***

## 5. What each outcome changes

| Outcome | Consequence |
|---|---|
| T1 holds at small alphabets, D1 proved, U4 artefact | A fixed-graph nearest-neighbour rule with exact complementarity is additive in disguise. The remaining roads are approximate complementarity or non-local structure. |
| T1 refuted by a non-AFF\* rule | A genuinely nonlinear complementary local rule exists. Its contextuality test becomes the priority. |
| U4 genuine | Exact complementarity fails for rounded rules on ordinary graphs. The question becomes whether a bounded approximate form holds, and at what scale. |
| U5 finds a class-dependent regime | The state class is confirmed as the deciding input, with a measured uncertainty constant. |
| U5 unresolved at native scale | Stated as such. No claim about the native rule. |

No outcome adopts a premise. No outcome is evidence that OI reproduces quantum mechanics; a
positive T1 with T2 is evidence about a ceiling.

***

## 6. Review and resources

- One independent non-author review of this plan before any execution, and one of the results.
  The reviewer is uninvolved in writing it.
- The reviewer reproduces U4's numbers from an independent implementation.
- Computation is small: exact enumeration up to a few million states per case, on one machine.
  Lean work is U1 and the settled parts of U2.
- Order: U1 and U2 first, U4 next, then U3 if permitted, then U5. U6 and U7 are paper-only and
  can run alongside.

## 7. Limits of this proposal

- §3 is unreviewed. D1 and D3 are short enough to check by hand; D4 is a mechanism claim with a
  stated test.
- T2 is quoted from the literature for the affine case and is not established for relabeled or
  re-grouped rules.
- The existing numerical results are for a one-dimensional analogue at odd prime alphabets.
  Nothing has been measured in tier C or on the native rule.
- Who writes and who reviews is the owner's decision. Nothing here assumes it.
