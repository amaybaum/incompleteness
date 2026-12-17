# H5, revision 4: assessment of the revision-3 advisory review

2026-12-17. Assessment only. No computation was run; every statement is a hand derivation with
its working shown. No repository write, no premise adopted. Earlier files are unchanged. The
proposed next investigation is a separate file, `NEXT-r4.md`.

This time the full reviews were received: the revision-3 review and a bundle of 32 files
containing the four advisory reviews, the coordination synopsis and all four archives. The
bundle's checksum list verifies with no mismatch, and its copy of the revision-3 review is
byte-identical to the one attached separately.

Items marked † rest on literature cited from memory. Results marked **new** are mine in this
round and have had no review.

Notation as in `ASSESSMENT-r3.md`: alphabet ℤ/p, L = log₂ p, rule
y_i(t+1) = g(y_{i−1}(t) + y_{i+1}(t)) − y_i(t−1), targets Z (current) and X (previous) of site 0,
bound H(Z | R1) + H(X | R2) ≥ L.

***

## 1. Summary

| Item | Verdict |
|---|---|
| A. Five-symbol classification | Confirmed. I also give a second, independent proof (§2.2) that does not use the Ξ table. |
| B. Averaging identity and its consequence | Confirmed. Sharpened in §3: the entropy depends only on (b − a, P); equality of entropies is an exact integer condition. |
| B, continued: can a non-affine permutation have constant entropy? | Open in general. **New:** the inversion map and its whole class fail it at every prime p ≥ 5 (§3.4). Two limiting cases are closed (§3.3). |
| C. Nonempty-region form of N2 | Confirmed, on rings of 5, 6 and ≥ 7 sites. |
| C. Current-values-only form of N1 | Confirmed. My statement in revision 3 that N1 needs both slots was wrong. |
| D. Physical access to N1 | §5. The information needed is one current value and one neighbour-sum, which is exactly what one native interaction transfers. It can be acquired without disturbing the comparison only if a coupling can be switched on at a chosen tick. With fixed reciprocal coupling the reader is part of the graph and the N1 excess is not there (one case checked). |
| Corrections to my revision 3 | Accepted: §6. |

Two points change how N1 should be described (§5.1):

- In N1 the opposite site alone holds both targets exactly, and this is also true for some
  additive rules. That part is the analogue of a maximally correlated partner, and is not a
  nonlinear effect.
- What nonlinearity adds is that a third region also learns 1.52 bits about X. N1 is a failure
  of monogamy of that correlation, not of single-observer uncertainty.

***

## 2. Item A: five symbols

### 2.1 The reviewer's argument

**Form.** Every function on ℤ/5 is a unique polynomial of degree at most 4. The maps
A(v + h)³ + C with A ≠ 0 are permutations (the cube permutes ℤ/5) and are not affine (degree 3).
The coefficient of v³ fixes A, that of v² is 3Ah and fixes h, the constant term then fixes C, so
the 4 · 5 · 5 = 100 maps are distinct. There are 5! − 5 · 4 = 100 non-affine permutations. So the
list is complete. Confirmed.

**Transport of Θ.** With a = b = −h and P = 2C + h − A:
g(v − h) = Av³ + C, so the inner argument is 2Av³ + 2C − P = 2Av³ − h + A, and
g of it is A · (A(2v³ + 1))³ + C = A⁴(2v³ + 1)³ + C. Since A⁴ = 1, Θ(v) = (2v³ + 1)³ − v + C.
For the cube map with a = b = 0, P = 4 the same expression without C arises. Same fibres.
Confirmed.

**Transport of Ξ.** Put u = (Y + h)³, so Y = u³ − h (the cube is its own inverse on ℤ/5).
g(Y) + k = Au + C + k, and g of that is A · (A(u + r))³ + C = (u + r)³ + C with
r = (C + h + k)/A. Hence Ξ = (u + r)³ + (u + r′)³ − u³ + 2C + h. The map k ↦ r is a bijection,
so (r, r′) is uniform when (k, k′) is. Same average entropy as the cube. Confirmed.

**Preparation and record access.** The known values used are the two outer current values
(a, b) and the two neighbours' previous values (through P). All are free in a half-known
product preparation. The random offsets (k, k′) are not chosen. Record access is that of N2,
in either region convention (§4). Nothing further is assumed.

So every non-affine permutation at five symbols violates the bound by the same 0.391 bit.

### 2.2 A second proof (**new**)

On ℤ/5 the cube is the inversion map v ↦ v⁻¹ (with 0 ↦ 0). §3.4 shows, for every prime p ≥ 5
and every map A(v + h)⁻¹ + C, that one Θ is a bijection and another is not. By item B that
alone gives a violating choice of constants. At p = 5 these maps are all 100 non-affine
permutations. This proof uses the averaging identity and two evaluations; it does not use the
Ξ table or the numbers of N2. It gives existence, not the size of the deficit.

### 2.3 The resulting classification

For the modular-sum family over five symbols, on every cycle of at least five sites, the
bound holds for every half-known product preparation and every tick iff g is affine
(constants included). The three inputs are: non-affine permutations fail (§2.1 or §2.2);
nonconstant non-injective maps fail (one-tick argument); affine maps satisfy it (isotropy of
the known functionals under a symmetric affine rule, `PROPOSAL-r2.md` D7; a constant g
decouples the sites). I agree with the scope the reviewer states: full-site regional
criterion, this family only.

**The table of 100 permutations is retired.**

***

## 3. Item B: the averaging identity

### 3.1 Verification

Θ_{a,b,P}(v) = z means g(g(v + a) + g(v + b) − P) = v + z. Put g(Y) = v + z, a bijective change
of variable for fixed z. The condition becomes
P = g(g(Y) + a − z) + g(g(Y) + b − z) − Y = Ξ_{a−z, b−z}(Y). So the number of v with Θ(v) = z
equals the number of Y with Ξ_{a−z,b−z}(Y) = P:

N_{a,b,P}(z) = M_{a−z, b−z}(P).

With φ(n) = n log₂ n, a map of a uniform input has entropy L − p⁻¹ Σ φ(fibre sizes). Summing
φ(N) over (a, b, P, z) and substituting (k, k′) = (a − z, b − z) gives p · Σ_{k,k′,P} φ(M).
Dividing by p⁴ on the left and by p³ on the right gives

E_{a,b,P} H(Θ) = E_{k,k′} H(Ξ).

Confirmed. Check against the cube: the 125 maps Θ must average 1.762 bits, and the one used in
N2 has 1.371, so others lie above; Θ_{0,0,0}(v) = 2v is a bijection.

**Consequence.** The test is passed for every choice of constants iff min H(Θ) ≥ mean H(Θ),
that is iff all H(Θ) are equal. Confirmed, and equality is then exact for this test.

The identity also answers a question I left open in revision 3 (the "reverse inequality"):
the average over constants is always an equality, for every permutation. A violation needs
definite known values, and disappears if they are averaged.

### 3.2 Sharpenings (**new**)

1. **Two parameters, not three.** Θ_{a+c, b+c, P}(v) = Θ_{a,b,P}(v + c) + c. So H(Θ) depends
   only on d = b − a and P, and is symmetric under d ↦ −d. At most p(p + 1)/2 values.
2. **Fibre types along diagonals.** The fibre sizes of Θ_{d,P} are M_{k, k+d}(P) for
   k ∈ ℤ/p. So constancy says: in the array M, every diagonal at every P has the same value of
   Σ φ.
3. **Exact integer form.** Σ n log₂ n = Σ_ℓ (log₂ ℓ) · Σ n·v_ℓ(n), summed over primes ℓ, where
   v_ℓ is the ℓ-adic valuation. Logarithms of distinct primes are independent over the
   rationals. So two maps have equal entropy iff they agree on the integers
   E_ℓ = Σ_fibres n · v_ℓ(n) for every prime ℓ. For p = 5 and p = 7 this is the same as having
   the same list of fibre sizes (checked by listing the partitions). From p = 11 it is weaker:
   sizes (4, 1, 1, 1, 1) and (2, 2, 2, 2) have the same entropy.
4. **Symmetry.** Replacing g by λ⁻¹ g(λv + h) + C, λ ≠ 0, maps the family {Θ} to itself up to
   bijections: Θ′_{a,b,P}(v) = λ⁻¹ Θ_{λa+h, λb+h, λ(P − 2C) − h}(λv) + C. So constancy is a
   property of symmetry classes.

### 3.3 Two limiting cases (**new**)

Write A_e = { g(x + e) − g(x) } and B_e = { g⁻¹(y + e) − g⁻¹(y) } for e ≠ 0. For prime p and
non-affine g, each has at least two elements.

- **Common entropy zero.** Then every fibre has size p, so every Ξ_{k,k′} is constant, so
  g(u + k) − g(u) does not depend on u, so g is affine. A non-affine permutation cannot have
  all Θ constant.
- **Common entropy L.** All Θ are bijections iff all Ξ are, iff no e ≠ 0 has
  α + β = γ with α, β ∈ A_e and γ ∈ B_e. (Two inputs u, u − e collide under Ξ_{k,k′} iff the
  two g-differences, freely chosen through k and k′, sum to the g⁻¹-difference.) By the
  Cauchy–Davenport inequality† this needs 2|A_e| − 1 + |B_e| ≤ p for every e, and summing,
  the graph of g has at most (p² − 1)/3 distinct nonzero difference vectors. A permutation
  with a difference set of size at least (p + 1)/2 for some e cannot be in this case (the
  cube at five symbols is one). The condition does not exclude every non-affine permutation.

So if a non-affine permutation passes the test, then either its difference sets satisfy the
sum-free condition above, or all Θ share one intermediate fibre type. I can exclude neither in
general.

### 3.4 An infinite family that fails (**new**)

Let inv(v) = v⁻¹ for v ≠ 0, inv(0) = 0, and g(v) = A·inv(v + h) + C with A ≠ 0, p ≥ 5 prime.
Not affine: it is a polynomial of degree p − 2 ≥ 3. Take a = b = −h and P = 2C + h − κ.
The inner argument plus h equals 2A·inv(v) + κ.

- κ = 0. For v ≠ 0: A·inv(2A/v) + C − v = v/2 − v + C = −v/2 + C. For v = 0 the value is C.
  A bijection.
- κ = −A. Θ(v) = inv(2·inv(v) − 1) − v + C. At v = 3: 2/3 − 1 = −1/3, inverse −3, value
  −6 + C. At v = 4: 2/4 − 1 = −1/2, inverse −2, value −6 + C. Since 3 ≠ 4 modulo p, not a
  bijection.

Two different entropies, so by §3.1 some choice of constants violates the bound. Check at
p = 5 with the cube: Θ_{0,0,0} = (0, 2, 4, 1, 3) and Θ_{0,0,1} = (4, 0, 3, 4, 4).

This settles p²(p − 1) permutations at each prime: all 100 at p = 5, and 294 of the 4,998
non-affine ones at p = 7.

### 3.5 Status

Whether any non-affine permutation over a prime alphabet has constant entropy is open. The
smallest undecided alphabet is seven symbols. Heuristically, for a generic permutation the
maps Θ behave like unrelated random maps, whose fibre types differ, so the question concerns
only highly structured permutations. That is an expectation, not a result.

***

## 4. Item C: record access

### 4.1 N2 with two nonempty regions

Sites beyond the five are given fixed current values and independent uniform previous values.
R1 = {+2}; R2 = every other site except the target.

- **R1 learns nothing about Z = Θ(V).** Site +2 holds K₊ and g(y₁(1) + y₃(1)) − b. Here
  y₁(1) depends on V, but y₃(1) is uniform and independent of (V, K₊): on seven or more sites
  and on six it is masked by site 3's own previous value; on five sites, site 3 is site −2 and
  y₃(1) = K₋. So the pair is independent of V. Confirmed, H(Z | R1) = H(Θ).
- **R2 recovers K₊.** From y₃(2) = g(K₊ + y₄(1)) − y₃(0): K₊ = g⁻¹(y₃(2) + y₃(0)) − y₄(1),
  with y₃(0) a known constant and y₄(1) in site 4's previous slot. On five sites this reads
  K₊ = g⁻¹(y₋₂(2) + a) − y₋₁(1). Confirmed.
- **Nothing else in R2 depends on Y.** Checked for 5, 6 and ≥ 7 sites. Extra sites can only
  lower H(X | R2), which strengthens a violation.

The score is unchanged: 1.931 bits against 2.322. Confirmed.

One refinement: the masking step does not need odd p. Given Y, the value W₋ is still uniform,
so one neighbour's output is uniform and independent of Y, and the sum carries all the
dependence on Y. The reviewer's argument is cleaner than my change of variables.

The closed form (51 log₂ 3 − 32)/125 for the deficit is correct.

### 4.2 N1 with current values only

d_t = y₀(t) − y₂(t) obeys d_{t+1} = −d_{t−1} for every g, because sites 0 and 2 have the same
neighbours. With c = (1, 0, 0, 0): d₂ = −1 is known, so X = (S₂ − 1)/2. S₃ = ψ₀(S₁) = 0, so
Z = −y₂(3): site 2's current value. U₃ = y₁(3) + y₃(3) = ψ₁(U₁) and X is a bijective function
of U₁: the sum of the two side current values leaves 4/5 bit about X. The previous slots of
sites 1 and 3 and the difference of their current values are independent of U₁.

So the readers need: one current value (site 2), and the sum of two current values
(sites 1 and 3). Confirmed. Both targets are marginally uniform in both preparations.
Confirmed.

In terms of guessing: the first reader is always right about Z; the second guesses X correctly
with probability 3/5 against 1/5 by chance. On the gain scale of Theorem G,
(p · success − 1)/(p − 1), these are 1 and 1/2, sum 3/2 against the bound 1. The rule is
nonlinear, so the theorem's hypotheses do not hold; this is a comparison at matched targets,
not a contradiction.

***

## 5. Item D: physical significance of N1

### 5.1 What N1 is, stated carefully (**new**)

Three facts about the four-site ring, all from d_{t+1} = −d_{t−1}:

1. X = y₂(2) − 1. Site 2's *previous* slot at tick 3 holds X exactly. This is true for every g
   and both preparations.
2. Z = −y₂(3) whenever S₃ is constant. For the cube at five symbols that holds in both
   preparations. It also holds for the additive rule g(s) = 2s, where ψ_s is constant.
3. So site 2 alone holds both targets exactly, including under an additive rule. The two
   functionals it uses (a difference of previous values and a sum of current values) have
   zero bracket. This is the discrete analogue of a maximally correlated pair.

In quantum mechanics one partner can be perfectly correlated with a system in two
complementary variables. What is then forbidden is that any third party is correlated with
either†. That is why the bound is stated for two disjoint regions. For the additive rule
g(s) = 2s it holds with equality: U₃ is constant and carries nothing.

**N1 is therefore a statement about a third party:** with site 2 perfectly correlated in both
variables, sites 1 and 3 still hold 1.52 bits about X. The single-observer part is ordinary.

### 5.2 Four levels

1. **Present:** a function of the regional state at one tick determines the target.
2. **Acquired:** a native interaction has written that function into a site belonging to the
   observer.
3. **Retained:** it remains recoverable from the observer's sites at later ticks, without
   further access to the source.
4. **Used:** a later native action depends on it, with an outcome a third party can check.

### 5.3 The native read

A site r with value κ at tick t₀ and unknown value before it holds, at tick t₀ + 2,

y_r(t₀ + 2) = g(sum of its neighbours' values at t₀ + 1) − κ.

For a permutation g this is an exact read of the neighbour-sum, complete after two ticks.
Reciprocal coupling gives it two back-actions on its neighbours: κ enters their update at
t₀ + 1 (none if κ = 0), and its own value at t₀ + 1, which is uniformly random, enters their
update at t₀ + 2. The read captures the value before that random kick.

**So the two quantities N1 needs are exactly the two things one native interaction transfers:**
the value of one site (a reader attached to site 2 alone) and the sum of two sites (a reader
attached to sites 1 and 3). No decoding of previous slots and no joint processing of separated
values is needed for acquisition.

### 5.4 Smallest apparatus, under three coupling assumptions

Two reader sites: ℓ attached to site 2, m attached to sites 1 and 3.

**(a) Coupling switched on at tick 2, readers at value 0.** Before tick 2 an isolated reader
with known current value 0 and unknown previous value has value 0 at tick 2. Then:

- Ring values through tick 3 are unchanged (the readers contribute 0 at tick 2).
- At tick 4, y_ℓ = g(y₂(3)) and y_m = g(U₃).
- The readers' random values at tick 3 disturb sites 2, 1 and 3 from tick 4 on.

So at tick 4 two single sites, current slots only, hold the N1 records:
H(Z | y_ℓ) + H(X | y_m) = 0.8 bit. **Acquisition holds in this model.** It assumes a
time-dependent graph and something that decides when to switch; neither is supplied by the
rule.

**(b) One-way coupling** (the reader reads and is not read). The comparison is preserved, and
a second-order rule stays a bijection. But non-reciprocal coupling defeats the bound already
for linear rules (the non-symplectic control in the copying record). A violation here would
say nothing about nonlinearity.

**(c) Fixed reciprocal coupling.** The reader is a site of the graph from tick 0 and its early
values feed back. A reader's own state at one tick does not contain the value κ it had two
ticks earlier, so a read is usable only if κ is predictable. In general it is not. Then:

> Acquisition on a graph G, with fixed reciprocal coupling, is regional information held by
> designated apparatus sites of a larger graph G′ ⊇ G.

So the acquired-level bound for a rule on G follows from the present-level bound on the
enlargements G′, and a present-level violation on G is an acquired one only if it survives the
change of graph. This connects level 2 to the fixed-graph versus family distinction of
`PROPOSAL-r2.md` §3.

*One case checked by hand.* Add m to the ring from tick 0: the graph is K_{2,3}, with
{0, 2, m} on one side and {1, 3} on the other. Same rule, cube at five symbols, all current
values known (c₀ = 1, others 0, c_m arbitrary), all previous values uniform. With
s = p₀ + p₂ + p_m:

| Site at tick 3 | Current | Previous |
|---|---|---|
| 0 (target) | Z = 2s + p₀ | X = g(U₁) − 1 |
| 2 | 2s + p₂ | g(U₁) |
| m | 2s + p_m | g(U₁) − c_m |
| 1, 3 | masked by p₁, p₃; their sum is a function of U₁ | g(−s) each |

Z is determined iff the region contains sites 2 and m and one of sites 1, 3; otherwise Z is
uniform given the region (the cases {2, m}, {1}, {1, 2}, {1, 3, 2} were each checked). The
other region then has at most one of sites 1, 3, whose current value is masked, so X is
uniform given it. The sum is L or more for every partition. **The N1 excess is absent at this
tick and preparation once the reader is part of the graph.** The identity S₃ = 0 on which N1
rests becomes Σ₃ = 3Σ₁, which is not constant. This is one preparation and one tick; other
excesses on K_{2,3} are not excluded.

### 5.5 Retention and use (model (a))

- **Retention.** A reader keeps its record for one further tick in its previous slot; the
  tick after, it is mixed with new data. Switching the coupling off at tick 4 isolates the
  reader, and an isolated site keeps its pair up to sign indefinitely.
- **Checking a prediction.** A direct native read of the target's value at tick 2, by a
  reader attached to site 0 alone, kicks site 0 at tick 3 with a uniform value and so
  randomizes Z. This holds for every g. Both targets therefore cannot be checked directly in
  one run. A referee can check one per run: Z (read started at tick 2) or X (started at
  tick 1). Neither choice disturbs what the two predictors read. Expected result: the
  Z-predictor right in every Z-run, the X-predictor right in 3/5 of X-runs.
- **Cost.** Up to four added sites (two predictors, one referee reader of each kind), switched couplings at
  ticks 1 or 2, five ticks. Decoding X from U₃ is a lookup on five values by whoever holds
  the record; doing that natively is a separate design question.

### 5.6 What it would and would not show

If the protocol of §5.5 ran as computed, it would show that the pair (value at tick 3, value
at tick 2) of one site does not behave as a complementary pair in this regime: a partner
perfectly correlated in one and a third party informed about the other.

It would not show incompatibility with quantum mechanics. Both quantities are definite values
of a deterministic system, and a quantum model that assigns them commuting observables
reproduces the result. Their status as a complementary pair comes from the half-known
restriction in the additive regime. So N1, at any level, is a failure of one quantum
representation. A claim of incompatibility needs a task and a bound that hold for every
representation, with matched choices and no supplied correlations.

**Smallest physically realizable measurement, in one line:** two single-site native reads
(site 2, and the pair of sites 1 and 3), started at tick 2 with reader value 0, complete at
tick 4; realizable without changing the comparison only with a switchable coupling.

***

## 6. Corrections to my revision 3, accepted

1. **Relabeling.** The reviewer's proof (hold the right input at b and the previous value at
   g(b), move the left input from 0 to a, compare with b = 0) needs no condition on the
   differences of g, works for every alphabet size and every abelian group structure on the
   labels, and does not require g to be a permutation. My reconstruction added an
   unnecessary assumption. Checked and accepted.
2. **One-tick exceptions at composite size.** "Constant on cosets of a proper subgroup" was
   imprecise. The exception is exactly: the fibres of g are the cosets of one subgroup, with
   distinct values on distinct cosets. Accepted.
3. **N2 region convention.** R1 was empty. The nonempty form of §4.1 replaces it.
4. **N1 record access.** I wrote that N1 needs both slots of two regions. Current values
   suffice.
5. **N2 does not need odd p** for the masking step.

***

## 7. Standing after this round

| Statement | Status |
|---|---|
| Modular-sum family, 3 and 5 symbols, cycles of ≥ 5 sites: bound for all half-known preparations iff g affine | Established on paper by two parties' arguments; awaits a fresh non-author check |
| Same statement at primes ≥ 7 | Open. Reduced to constancy of H(Θ_{d,P}); inversion class excluded |
| Trilemma | Open, retained. No counterexample |
| X1 and X2 | Kept separate; nothing here bears on X2 |
| Weighted-bracket direction | Retained, unchanged |
| N1 at the acquired level | Holds with switchable coupling; absent in the one fixed-coupling enlargement checked |
| Any departure from quantum mechanics | Not shown |

Retired: the 100-permutation table. Still suspended: the 19,683-rule enumeration and the
geometry survey.
