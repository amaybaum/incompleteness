# H5, revision 3: assessment of three analytical arguments, and the remaining decisive question

2026-12-16. Planning and assessment only. No computation was run: every statement below is a
hand derivation, with its tables shown so that it can be checked. No repository write, no
premise adopted. All earlier files are kept unchanged; `PROPOSAL-r2.md` remains the plan, as
amended by §5 and §6 here.

I received the second review as a summary, not the review file. The three arguments are
assessed from the summary's statements. My proofs below are my own reconstructions and may
differ from the reviewer's; where the summary leaves an assumption unstated I say which one I
needed.

Items marked † rest on literature cited from memory.

**Family under study.** z_i(t+1) = g(z_{i−1}(t) + z_{i+1}(t)) − z_i(t−1) over ℤ/q, the sum taken
modulo q, g any function. Notation as in `PROPOSAL-r2.md`: Z = c_i and X = p_i at the deadline;
"half-known" product preparations; OPC-U is H(Z | R1) + H(X | R2) ≥ log q.

***

## 1. Summary

| Argument | Verdict | Scope found on checking |
|---|---|---|
| 1. Four-site equality for every g | Confirmed, with its extension to every complete partition and both tick parities | Needs odd q and equal seeds, c_0 + c_2 = c_1 + c_3. It fails for other known values (§3 N1). |
| 2. A nonlinear g cannot be relabeled to an additive rule | Confirmed | Needs the differences of the values of g to generate ℤ/q: every nonconstant g at prime q, and every permutation at any q. Covers coordinatewise relabelings only. |
| 3. One-tick obstruction on rings of at least five sites | Confirmed | Prime q for the "every nonconstant, non-injective g" statement. A composite alphabet admits periodic exceptions. |

Two further hand results, both needing independent confirmation:

- **N1.** On the 4-ring itself, the same nonlinear rule that satisfies the bound for the archived
  preparation violates it for another half-known preparation.
- **N2.** On every ring of at least five sites, a two-tick argument reduces the bound for a
  permutation g to one explicit inequality between entropies of one-variable maps. The cube map
  at five symbols, a non-affine permutation, violates it.

If N2 is confirmed, the candidate family of `PROPOSAL-r2.md` D9 does not supply a complementary
rule outside the additive class at five symbols for that g, and the remaining decisive question
becomes a small finite statement (§6).

All of this concerns information present in regional states. None of it shows what an embedded
observer can acquire or use (§4).

***

## 2. The three arguments

### 2.1 Argument 1: the four-site equality

**Setting.** 4-ring, q odd, preparation c = 0 and p uniform. S = z(0) + z(2), U = z(1) + z(3),
with differences d, e. Then S_{t+1} = 2g(U_t) − S_{t−1}, U_{t+1} = 2g(S_t) − U_{t−1}, and
d, e are decoupled, with previous values δ, η uniform and independent of everything else.

**Proof.** S_{t+1} depends on U_t and S_{t−1} only. So the sequence
(S_{−1}, U_0, S_1, U_2, S_3, …) is closed, and so is (U_{−1}, S_0, U_1, S_2, U_3, …). Both obey
x_{k+1} = 2g(x_k) − x_{k−1}. Call them chain A and chain B. Chain A starts from (a, U_0) and
chain B from (b, S_0), with a, b independent and uniform. With c = 0 the seeds U_0 and S_0 are
both zero, so the chains are independent copies of one process: x_k = φ_k(a) and x_k = φ_k(b)
with the same φ_k. Two facts are used: a consecutive pair (x_{k−1}, x_k) is an injective
function of the chain's uniform variable, so H(x_{k−1}, x_k) = log q; and the two chains are
independent.

Even T. Z ≡ S_T (chain B), X ≡ S_{T−1} ± δ (chain A plus mask). Site 2 holds S_T and S_{T−1} ∓ δ.
Sites 1 and 3 each hold U_T (chain A) and U_{T−1} ± η (chain B plus mask); together they hold
U_{T−1}.

| R1 | R2 | H(Z \| R1) | H(X \| R2) | Sum |
|---|---|---|---|---|
| contains 2 | subset of {1, 3} | 0 | log q (masked by δ) | log q |
| {1} or {3} | {2} and the other | H(S_T) | H(S_{T−1} \| U_T) = log q − H(U_T) | log q |
| {1, 3} | {2} | H(S_T \| U_{T−1}) = log q − H(U_{T−1}) | H(S_{T−1}) | log q |
| empty | {1, 2, 3} | H(S_T) | log q − H(U_T) | log q |
| {1, 2, 3} | empty | 0 | log q | log q |

Each row closes because S and U at the same index have the same entropy, H(φ_k(b)) = H(φ_k(a)).
The second row is the equality the summary states. Odd T is the same table with Z and X
exchanged. So the sum is exactly log q for every g, every tick and every complete partition.

**Attempt to refute.**
- *Even q.* The splitting divides by 2. Not covered.
- *Other preparations.* The step "same φ_k" needs equal seeds, U_0 = S_0, that is
  c_0 + c_2 = c_1 + c_3. For unequal seeds the same computation gives
  log q + H(x_T ; seed U_0) − H(x_T ; seed S_0) in the third row at odd T, and this is not log q
  in general. §3 N1 is an explicit failure.
- *Incomplete partitions.* Fewer records can only raise the sum. Not a risk.

**Verdict.** Confirmed as stated. The phrase "under the specified preparation" is doing real
work: the equality is a property of the symmetric preparation, not of the four-site ring.

### 2.2 Argument 2: no relabeling to an additive rule

**Statement checked.** Suppose bijections σ of the alphabet, one for each site and tick, turn
the rule into an affine one. Then g(a + b) − g(b) = g(a) − g(0).

**Proof.** At one site and tick the relabeled rule reads
Σ(g(l + r) − p) = A(l) + B(r) + C(p) for all l, r, p, where Σ is a bijection and A, B, C are
arbitrary functions (they absorb the neighbouring relabelings and the affine coefficients).
Fix a value w_0 of g. For any value w of g and all p,
Σ(w − p) − Σ(w_0 − p) does not depend on p. So Σ(x + h) − Σ(x) is constant in x for every
h = w − w_0. The set of such h is a subgroup of ℤ/q. If the differences of the values of g
generate ℤ/q, the subgroup is everything and Σ is affine. Then g(l + r) = A′(l) + B′(r), and
putting r = 0 and l = 0 gives g(l + r) = g(l) + g(r) − g(0).

**Attempt to refute.**
- *Composite q with g taking values in a coset of a proper subgroup.* The subgroup step fails
  and the conclusion is not forced. So the statement needs prime q with g nonconstant, or a
  permutation at any q. The summary does not state this condition.
- *Tick-, site- or slot-dependent relabelings, and target rules whose coefficients vary.* All
  covered: A, B, C are arbitrary.
- *Relabelings that are not coordinatewise.* A bijection acting jointly on a site's pair, on
  several sites, or on several ticks is not covered. Those are excluded by the definition of
  ≈ in `PROPOSAL-r2.md`, which requires current-value reads to map to current-value reads, but
  the result should be quoted as "outside 𝒜", not "not additive in any description".

**Verdict.** Confirmed within that scope. The proof shows more than was asked: no equivalence
to any affine rule, bracket-preserving or not.

### 2.3 Argument 3: the one-tick obstruction

**Preparation (my reconstruction; it reproduces the summary's formula and table).** Five
consecutive sites −2 … 2, the rest arbitrary.

| Site | c | p |
|---|---|---|
| 0 | uniform, V | known |
| ±1 | uniform, W_{±1} | known |
| −2 | known, 0 | uniform |
| +2 | known, b | uniform |

**After one tick.** X = p_0 = V. Z = c_0 = g(W_{−1} + W_1) − const, so H(Z) = H(g(V)).
c_{−1} = g(V) − const and c_1 = g(V + b) − const. With R2 = {−1, 1} and any R1 disjoint from it,
the only other sites that could inform about Z are ±2, whose new values are masked by their
uniform p. So

H(Z | R1) + H(X | R2) = H(g(V)) + log q − H(g(V), g(V + b)) = log q − H(g(V + b) | g(V)).

This is the summary's formula. For three symbols and g(v) = v², b = 1, the pair
(g(V), g(V + 1)) is (0, 1), (1, 1), (1, 0): all different, so X is identified, and the sum falls
short by log 3 − H(1/3, 2/3) = 2/3 bit. Matches.

**"Every nonconstant, non-injective g at prime q".** If g(V + b) were a function of g(V) for
every b, then g(x) = g(y) with x ≠ y would give g(x + b) = g(y + b) for all b, so g would have
period y − x, hence be constant at prime q. Confirmed.

**Attempt to refute.**
- *Composite q.* A g that is constant on cosets of a proper subgroup escapes. Prime is needed.
- *Ring of exactly five sites.* Sites 2 and −2 are then adjacent; both are c-known and the
  masks still hold. Confirmed for five.
- *Permutations.* The second term vanishes, as the summary says. No obstruction at one tick.

**Verdict.** Confirmed. At three symbols every permutation is affine, so within this family,
on any ring of at least five sites: the bound holds for every product preparation iff g is
affine or constant. That classification is complete for the 27 functions of this family and
says nothing about the other rules of the 19,683-rule family.

Two features worth recording. The records used are the *current* values of the two neighbours
at one tick, which is the mildest record-access condition there is. And the failure is mixed in
the two-term sense: Z's preparation entropy is reduced to H(g(V)) and X is acquired in full.

***

## 3. Two further hand results (unreviewed)

### N1. The 4-ring distinguishes preparations

Five symbols, g(v) = v³: 0, 1, 2, 3, 4 ↦ 0, 1, 3, 2, 4. It is a permutation, and not affine,
since an affine permutation with two fixed points is the identity.

Chain map: x_3 = ψ_s(x_1) with ψ_s(x) = 2g(2g(x) − s) − x, s the chain's seed, x_1 uniform.

| x | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 2g(x) | 0 | 2 | 1 | 4 | 3 |
| ψ_0(x) | 0 | 0 | 0 | 0 | 0 |
| ψ_1(x) | 3 | 1 | 3 | 1 | 2 |

So H(x_3 ; seed 0) = 0 and H(x_3 ; seed 1) = H(2/5, 2/5, 1/5) = 1.522 bits.

Preparation c = (1, 0, 0, 0), p uniform: S_0 = 1, U_0 = 0. At tick 3, target site 0, R1 = {2},
R2 = {1, 3}: Z ≡ S_3 + δ with S_3 on the chain seeded 0, so S_3 = 0 and site 2 determines Z.
X ≡ S_2, a bijective function of U_1, and R2 holds U_3 = ψ_1(U_1). Hence

H(Z | R1) + H(X | R2) = 0 + (log 5 − 1.522) = 0.800 bits, against log 5 = 2.322.

With c = 0 the same rule gives exactly log 5 at every tick and partition (§2.1). So on one
graph, one nonlinear rule satisfies the bound under one half-known preparation and violates it
under another. This is a twin-site graph, so it does not bear on twin-free geometries.

### N2. A two-tick criterion on rings of at least five sites, and a violation

**Assumptions.** q odd, g a permutation, the preparation of §2.3 with the known values free:
c_{±2} = a_{±2}, p_{±1} = π_{±1}, p_0 = π_0.

**Derivation.** At tick 1: c_{±1} = g(V + a_{±2}) − π_{±1}, c_0 = g(Y) − π_0 with Y = W_{−1} + W_1,
and c_{±2} = K_{±2}, each masked by its own uniform p, so K_{±2} are uniform and independent of
W_{±1}. At tick 2:

- Z = c_0 = Θ(V), with Θ(V) = g( g(V + a_{−2}) + g(V + a_2) − π_{−1} − π_1 ) − V.
- X = p_0 = g(Y) − π_0, a bijective function of Y.
- Site ±1 holds c_{±1} = g(X + K_{±2}) − W_{±1}. Site ±2 holds K_{±2} in its previous-value slot.

Take R1 empty and R2 = {−2, −1, 1, 2}. Change variables to Y and D = W_1 − W_{−1}, independent
and uniform. The sum of the two neighbours' values is
Ξ(Y) = g(g(Y) + k) + g(g(Y) + k′) − Y with k = K_2 − π_0, k′ = K_{−2} − π_0; their difference is
masked by D. Nothing else in R2 depends on Y. Therefore

> H(Z) + H(X | R2) = log q + H(Θ(V)) − E_{k,k′}[ H(Ξ_{k,k′}(Y)) ],

with k, k′ independent and uniform. **The bound holds for this preparation iff
H(Θ) ≥ E[H(Ξ)].** The constants a_{−2}, a_2, π_{−1} + π_1 in Θ are ours to choose; k, k′ are not.
For affine g both maps are multiplication by 2α² − 1 plus a constant and the two sides are
equal, as they must be.

**Instance: five symbols, g = cube.** Write u = g(Y); then Ξ = g(u + k) + g(u + k′) − g(u).

- If k = 0 or k′ = 0, Ξ is a bijection: 9 of 25 cases, entropy log 5 = 2.322.
- The other 16 cases, values of Ξ for u = 0 … 4:

| (k, k′) | values | class sizes |
|---|---|---|
| (1,1) | 2,0,1,1,1 | 3,1,1 |
| (2,2) | 1,3,0,3,3 | 3,1,1 |
| (3,3) | 4,2,2,0,2 | 3,1,1 |
| (4,4) | 3,4,4,4,0 | 3,1,1 |
| (1,4) | 0,2,0,0,3 | 3,1,1 |
| (2,3) | 0,0,1,4,0 | 3,1,1 |
| (1,2) | 4,4,3,2,2 | 2,2,1 |
| (1,3) | 3,1,4,3,4 | 2,2,1 |
| (2,4) | 2,1,2,1,4 | 2,2,1 |
| (3,4) | 1,3,3,2,1 | 2,2,1 |

  The six off-diagonal rows each count twice. Sizes (3,1,1) give 1.371 bits, (2,2,1) give 1.522.
- E[H(Ξ)] = (9 × 2.322 + 8 × 1.371 + 8 × 1.522) / 25 = 1.762 bits.
- Θ with a_{±2} = 0 and π_{−1} + π_1 = 4: Θ(V) = g(2g(V) + 1) − V = 1, 1, 1, 2, 0 for
  V = 0 … 4. H(Θ) = 1.371 bits.

So H(Z) + H(X | R2) = 2.322 + 1.371 − 1.762 = 1.931 bits, below log 5 = 2.322 by 0.39 bit.
The margin is large compared with any rounding in the entropies; the class sizes are exact.

**What N2 would establish if confirmed.** A non-affine permutation in the modular-sum family
that violates the bound on every ring of at least five sites, twin-free ones included. The
one-tick obstruction does not see it; the two-tick one does. In the two-term form the failure
is again mixed: P = H(Z) + H(X) = 3.693 bits, A = 1.762 bits.

**Limits.** Hand arithmetic, one function, one preparation. It is not a classification of
permutations. It uses both slots of sites ±2, so it is a regional-state statement (§4).

***

## 4. Present in regional states, acquired, used

Three levels, kept apart from here on.

1. **Present.** A conditional entropy given the full values held in a region at one tick. Every
   result in §2 and §3, and the condition (C) of `PROPOSAL-r2.md`, is at this level.
2. **Acquired.** What an embedded observer obtains by native read interactions, with their
   back-action, into records it then holds. Not addressed by anything above.
3. **Used.** What controls a later action of that observer. Not addressed.

Level 1 is necessary for level 2 and not sufficient. A level-1 violation says the information
exists in disjoint regions; it does not say an observer can extract it. For the additive rule
the bound holds already at level 1, which is why level 1 is the natural first comparison. The
record-access conditions differ between the results and are part of each statement: argument 3
needs only the current values of two sites at one tick; N1 needs both slots of two regions; N2
needs both slots of four sites and a computation on them.

Whether complementarity could hold at level 2 for a rule that violates it at level 1 is an
open and substantive question. It is the form in which "the regime depends on dynamics,
preparation and access" would have to be tested.

***

## 5. Objectives retired, on confirmation of §2

| Objective in `PROPOSAL-r2.md` | Status |
|---|---|
| U3 step 1: decide the four-site inequality D8 | Retired. Resolved by argument 1: equality for every g, symmetric preparation. |
| U3 step 2: is the D9 family in 𝒜 | Retired. Resolved by argument 2: no, within its scope. |
| U4 step 4: all assignments on the 4-ring with a modular-sum drive | Retired for the archived preparation. Resolved by argument 1. |
| U4 step 1: three modular-sum controls | Kept only as implementation checks for any later computation. |
| Classification of the modular-sum family at three symbols, rings of at least five | Retired. Resolved by argument 3. |
| D9 as "leading candidate for a complementary rule outside 𝒜" | Withdrawn at three symbols by argument 3, and at five symbols for the cube map if N2 is confirmed. |

Still suspended, unchanged: the 19,683-rule enumeration and the wider geometry survey.

Retained, unchanged: the site-weighted bracket criterion and its Lean targets; the original
trilemma as an open conjecture; X1 and X2 as separate properties; U2, U5, U6, U7; the odd-ring
question for the antisymmetric rule; recomputation of the archived cases in two-term form.

***

## 6. The smallest remaining decisive question

**Q\*.** For a prime q ≥ 5, is there a non-affine permutation g of ℤ/q with
H(Θ) ≥ E[H(Ξ)] for every choice of the constants in Θ?

- If no such g exists, the modular-sum family is classified at level 1 on rings of at least five
  sites: the bound holds iff g is affine or constant. Nonlinearity in this family always breaks
  regional-state complementarity, and T1-sep holds for it.
- If one exists, it is the candidate for a complementary rule outside 𝒜, and it must next
  survive the remaining preparations and later ticks.

Size. At five symbols there are 100 non-affine permutations, fewer after the symmetry
z ↦ λz + μ. Each needs 125 maps Θ and 25 maps Ξ on five points. This is a finite table, small
enough to do by hand for one g and a matter of seconds by machine for all. It is not a search
over dynamics.

Order of work, all analytical unless separately approved:

1. Independent confirmation of N1 and N2, including the tables.
2. Q\* at five symbols. A proof for all primes would be better: the natural route is to show
   that a non-affine permutation always has a choice of constants making Θ collide more than Ξ
   does on average.
3. Alternative preparations for the same two-tick scenario, with the roles of the c-known and
   p-known sites exchanged. If these give the reverse inequality, the bound for all
   preparations would force every such entropy to be equal, which is a much stronger rigidity
   statement and may be provable directly.
4. The level-2 question of §4 for one violating rule: can the information N2 exhibits be
   acquired by native reads?

Beyond the modular-sum family the open ground is the general separable drive F(l, r), which
lacks the perfect mask, and non-separable rules.

***

## 7. Standing of the conjectures after this round

- **Trilemma:** open, no counterexample. Arguments 2 and 3 and N2 remove candidate
  counterexamples to its supporting step in one family; they do not prove it.
- **T1-sep on rings of at least five sites, modular-sum family:** established at three symbols
  (argument 3). Open at larger primes; N2 is one instance in its favour.
- **T1 in general, and the level-2 form of every statement:** open.
- **Regime picture:** N1 gives one rule, one graph and two half-known preparations with opposite
  outcomes. That is a level-1 fact about a twin-site graph and should be quoted with both
  qualifications.
