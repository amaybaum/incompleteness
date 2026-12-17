# Independent review of the H5 revision-4 technical assessment

2026-12-17. Private. Paper review only, within the owner's bounded authorization: no
computation, no formalization, no repository write. Prepared without sight of the parallel
reviewer's conclusions.

**Document reviewed.** `research/h5-review-handoff/advisory/H5-r4-technical-assessment.md` at
commit `90f26b19621ab5e11f103cf3340172f0a4647c41` of branch `research/h5-review-handoff`.
SHA-256 `8d10355037166228a55bef4037e638b4fa1e50b6ae65c9db58966af00e4678db`, as expected. The
commit is a direct child of `4a86e1ba3ba621afb9d648c0e1d00ca25652d272` and adds that one file.

**Standing of this reviewer.** I wrote the evidence the document assesses, so this is a
cross-check, not a non-author review. Items marked **new** are mine in this review and have had
no check by anyone else.

Notation: prime p, L = log₂ p, rule y_i(t+1) = g(sum of neighbours at t) − y_i(t−1), target
(Z, X) = (current, previous) of site 0, score H(Z | R1) + H(X | R2), bound: score ≥ L.

***

## 1. Verdicts

| # | Claim in the document | Verdict |
|---|---|---|
| A1 | M2a: if all Θ are permutations, g is affine (odd prime) | **Confirmed.** Every step reconstructed. No exceptional prime. |
| A2 | What remains open is a common entropy strictly between 0 and L | **Confirmed**, and sharpened in §2.3. |
| A3 | Equal entropy does not fix the fibre type from p = 11 | **Confirmed.** My §3.3 wording needs the correction. |
| B1 | Cube at 5 symbols, four-site ring, same-slot preparations: equality at all ticks and complete partitions iff both seeds zero or both nonzero | **Confirmed**, including unequal nonzero seeds. Refutes my conjecture in `NEXT-r4.md` P1. |
| B2 | Checkerboard mixed preparation gives equality for any g | **Confirmed.** |
| C1 | Four-reader calculation: conditional law, shift of time origin | **Confirmed.** |
| C2 | Regime probabilities 4/25, 4/25, 17/25; scores 4/5, 2L − 4/5, L; mean L; pooled 2L | **Confirmed.** |
| C3 | "The four readers hold the conditioning record" | **Incomplete.** They hold strictly more (§4.2). The table is for conditioning on half of what they retain. |
| C4 | Coarse classification loses the violation | **Confirmed**, with the scores worked out (§4.3). |
| D1 | Corrections to my reader claims (offset, g(0) = 0, permutation needed, one added reader) | **All accepted** (§6). |
| D2 | No violation of a universal quantum benchmark; avoid "monogamy" | **Accepted.** |

No counterexample to any claim was found. One gap (C3) and one addition that bears on the
document's closing question (§4.4) are reported.

***

## 2. A. The mathematical restriction

### 2.1 M2a, step by step

1. **Reduction.** If every Θ_{a,b,P} is a permutation, every fibre has size 1; the fibre
   identity at z = 0 with u = g(Y) says u ↦ g(u + a) + g(u + b) − g⁻¹(u) is a permutation for all
   a, b. With F_k(u) = g(u + k) − g⁻¹(u): F_k(u) + g(u + b) is a permutation for all k, b.
   Correct.
2. **Character sum.** T_f(s) = Σ_u ω^{f(u) − su} is zero iff f(u) − su is a permutation: the
   multiplicities m_c satisfy Σ m_c ω^c = 0, the minimal polynomial of ω has degree p − 1, so
   all m_c are equal, and they sum to p. Correct in both directions.
3. **Degree count.** For non-affine f of degree d, write p − 1 = jd + r, 0 ≤ r < d, m = j + r.
   - j = 1: then d ≥ (p + 1)/2 and m = p − d ≤ (p − 1)/2.
   - j ≥ 2: m ≤ (p − 1)/2 iff r ≤ j(d − 2). For d ≥ 3, r ≤ d − 1 ≤ 2(d − 2). For d = 2, p − 1 is
     even so r = 0.

   Correct. Also m ≥ 1 and m ≤ p − 2.
4. **The polynomial Q.** Q(s) = Σ_u (f(u) − su)^m. Its s^r coefficient is
   (−1)^r C(m, r) Σ_u u^r f(u)^j; the summand has degree exactly r + jd = p − 1, so the sum is
   minus its leading coefficient, nonzero; C(m, r) ≠ 0 since m < p. So Q ≠ 0, of degree at most
   m. At a slope where f(u) − su is a permutation, Q(s) = Σ_x x^m = 0 because 1 ≤ m ≤ p − 2.
   So at most (p − 1)/2 slopes give permutations, and at least (p + 1)/2 have T_f ≠ 0. Correct.
   Check: f = u³ at p = 5 gives m = 2 and Q(s) = 2s, so only slope 0 can give a permutation.
5. **Convolution.** Σ_b ω^{−sb} Σ_u ω^{f(u) + h(u + b)} = T_f(−s) T_h(s), by v = u + b. The left
   side is zero for every s. Two non-affine functions each have more than half the slopes in
   their support, so −supp T_f and supp T_h meet. Contradiction. Correct. The lemma is sharp:
   with f affine, h can be any function with h(v) + cv a permutation.
6. **Conclusion.** For non-affine g every F_k is affine, so F₁ − F₀ = g(u + 1) − g(u) is affine.
   A degree-d polynomial, 1 ≤ d ≤ p − 1, has forward difference of degree exactly d − 1 (the
   leading coefficient is multiplied by d, nonzero modulo p). So d ≤ 2, and a quadratic is not
   a permutation for odd p. Correct.

**Hidden assumptions looked for and not found.** The argument uses: p an odd prime (field
structure, cyclotomic irreducibility, power sums); g a permutation; the hypothesis for all
(a, b, P). It does not use anything about the ring size or the preparation. p = 3 is vacuous.
It does not extend to composite alphabets: the power-sum and degree arguments need a field.

**Counterexample attempts.** A counterexample is a non-affine permutation with every Θ
bijective. (i) Inversion family: Θ at κ = −A is not bijective. (ii) One map outside that
family, by hand: g(v) = v⁴ + 3v on seven symbols, values (0, 4, 1, 6, 2, 3, 5).
Θ_{0,0,0} = (0, 3, 6, 0, 5, 0, 0) and Θ_{0,0,1} = (5, 6, 2, 6, 2, 5, 2). Neither is bijective,
as M2a requires. Their fibre types (4, 1, 1, 1) and (3, 2, 2) also differ, so this map fails
the two-tick test as well. No counterexample.

### 2.2 Two consequences (**new**, immediate)

- The sum-free condition of my `ASSESSMENT-r4.md` §3.3 (no two g-differences at step e summing
  to a g⁻¹-difference at step e) is unsatisfiable for a non-affine permutation. That case is
  closed, and my statement that I could not exclude it is superseded.
- At most one k has F_k affine (two would make a difference of g affine). So for a non-affine
  permutation at least p − 1 values of k have some b with Ξ_{k,b} not bijective.

### 2.3 Exactly what remains open

A non-affine permutation g of 𝔽_p passes the two-tick test iff all H(Θ_{d,P}) are equal. By
M2a and the zero case, a passing g must have:

1. no Θ bijective and no Θ constant;
2. one common value of the integers E_ℓ = Σ_fibres n·v_ℓ(n) for every prime ℓ (for p = 5, 7:
   one common fibre type; from p = 11: possibly several types);
3. by the averaging identity, the same common entropy for the mean of Ξ along every diagonal.

Whether such g exists is open for every prime p ≥ 7. Settled: p = 3, 5 (none exist); the
inversion family at every p ≥ 5; the class of v⁴ + 3v at p = 7 (above).

**On M2b** ("some Θ is bijective"). I now expect it to be false as a universal statement. A
random map of p points is a bijection with probability about p!/p^p, and there are about
p²/2 settings, so the expected number of bijective Θ per permutation is at most of order one
at p = 7 and falls exponentially with p. The example above has at least two
non-bijective settings and I did not look further. So the remaining case should be attacked
directly as "two settings with different entropy", not through M2b. This is a heuristic.

***

## 3. B. Complementary preparations on the four-site ring

### 3.1 Same-slot preparations (all currents known, previous values uniform)

**Reconstruction.** Seeds s = c₀ + c₂, u = c₁ + c₃. Two independent chains x_{j+1} = 2g(x_j) − x_{j−1}
with x₀ = s or u and x₁ uniform; differences are masks at odd ticks and known at even ticks.
For complete partitions the score is one of:

| Opposite site | Sides with the Z reader | Score |
|---|---|---|
| with Z reader | any | L |
| with X reader | 0 or 1 | H(A) + L − H(C) |
| with X reader | 2 | L − H(B) + H(D) |

where A, C are the two chains at index T and B, D at index T − 1. So **equality at all ticks
and complete partitions holds iff the two chains have equal one-time entropies at every
index.** This is the exact criterion; the document states it in use but not as a criterion.

**Scaling.** For the cube at five symbols, g(λx) = λ⁻¹g(x). Multiplying even-index entries by
λ = u/s and odd-index entries by λ⁻¹ maps the chain with seed s to the chain with seed u and
keeps x₁ uniform. I checked both parities of the recurrence. So all one-time entropies match
when both seeds are nonzero. Direct check: ψ₂ = (4, 4, 1, 3, 3), fibre sizes (2, 2, 1), the
same as ψ₁.

**Necessity.** h(0) = 0 and h(s) = L − 4/5 for s ≠ 0. At tick 3, with site 2 on the Z side and
sites 1, 3 on the X side, the score is h(u) + L − h(s): I rederived each term (the opposite
current is a masked share of S₃; X is a bijective function of U₁; the side sum is ψ_s(U₁)).
One zero seed gives 4/5 (u = 0) or 2L − 4/5 (s = 0); in the second case the target of the other
parity shows the violation.

**Unequal nonzero seeds: equality holds at every tick and every complete partition.**
Confirmed, e.g. c = (1, 2, 0, 0).

**Extension (new).** For inversion at any odd prime p ≥ 5, ψ₀ ≡ 0 and ψ₁ is not constant
(ψ₁(1) = 1, ψ₁(2) = −2). So the same classification holds there, and the N1 violation exists
on the four-site ring at every prime p ≥ 5 for that family.

### 3.2 The checkerboard preparation

Even sites: current known, previous uniform. Odd sites: previous known, current uniform. After
one tick the odd currents are determined, the even currents are masked by their own previous
values, and the four unknown symbols are again independent and uniform, one per site, with the
roles of the parities exchanged. I checked two ticks; the pattern repeats. The target's unknown
slot is independent of everything outside, so the score is exactly L, for any g, permutation or
not. Confirmed.

**Remark.** This is equality with no correlation at all between the target and its exterior.
A regime in which the bound holds because nothing is learned is not evidence of quantum-like
structure. Any statement of the form "a complementary regime exists under a nonlinear rule"
should require that some exterior prediction is possible.

### 3.3 Correction to my own proposal

`NEXT-r4.md` P1 conjectured that the equality set is "equal seeds". False: at five symbols
with the cube it is "both zero or both nonzero" on the same-slot slice, and it also contains
the checkerboard preparations. The full set over all choices of known slot is not determined.

***

## 4. C. Measurement-induced transitions

### 4.1 Reconstruction

Ring currents 0, ring previous values p_i uniform; one reader per site, current 0, previous
q_i uniform; coupled for the updates 0→1 and 1→2, then disconnected. With g(0) = 0:

- Tick 1: ring C_i = −p_i, readers B_i = −q_i. Eight independent uniform symbols.
- Tick 2: reader currents g(C_i); ring previous C_i, ring currents g(C_{i−1} + C_{i+1} + B_i).
- Given C = c: the ring currents are independent and uniform (B_i independent, g a
  permutation).
- An isolated ring started with currents c and uniform previous values has, after one tick,
  previous slots c and independent uniform currents. Same law. So the actual ring at tick
  2 + τ, given c, is the reference ring at tick 1 + τ. Actual tick 4 is reference tick 3.
- Score for target site 0, site 2 with Z, sites 1 and 3 with X: L + h(u) − h(s), with
  s = c₀ + c₂, u = c₁ + c₃.

s and u are independent and uniform, so the three classes have probabilities 4/25, 4/25 and
17/25 with scores 4/5, 2L − 4/5 and L. The mean is (8/25 + 17/25)·L = L. With no record the
ring at tick 2 is uniform on both slots and stays so; the score is 2L. All confirmed. The
branch c = (1, 0, 0, 0) has probability 1/625 and is N1.

### 4.2 Gap: what the readers actually hold

A reader's state at tick 2 is (g(C_i), B_i), and after disconnection it keeps both (tick 4:
(−g(C_i), −B_i)). C and B together fix the ring's state at tick 2 completely: previous slots
C_i, currents g(C_{i−1} + C_{i+1} + B_i). So:

- The readers jointly hold a complete record of the ring, both slots of every site.
- Conditioning on their complete state makes the ring deterministic. Every regional entropy
  is then zero. That is the fully-known control case, outside the half-known class, and tells
  nothing about complementarity.
- The three-regime table conditions on the readers' current slots only and treats their
  previous slots as unobserved.

The mathematics of the table is unaffected. The interpretation is: "after a read, an observer
who uses half of what the apparatus retains finds the ring in one of three regimes." The
sentence "the four readers hold the conditioning record" should say they hold more, and the
analysis needs a stated reason for the observer to have C and not B.

### 4.3 Three levels of conditioning

| Conditioning on | Ring law | Score for the fixed target and split |
|---|---|---|
| Complete reader states (C, B) | Deterministic | 0 in every branch (trivial) |
| Reader current slots, C | Reference ring with currents c | 4/5, 2L − 4/5 or L |
| Class only (which seeds are zero) | Mixture over c | s ≠ 0, u = 0: exactly L. s = 0, u ≠ 0: 2 + L bits |
| Nothing | Uniform | 2L |

For the class s ≠ 0, u = 0: Z = −y₂ still holds, but X = g(U) − c₀ and c₀ is uniform given the
class, so the X reader learns nothing; score 0 + L. For s = 0, u ≠ 0: the scaled outputs of ψ_u
average to the uniform law on the four nonzero values, 2 bits, and X is uniform. So the
document's statement that the coarse class loses the offsets is correct, and the violation
needs the X reader to know c₀ and s.

### 4.4 All outcomes counted (**new**)

Treat ring and readers as one closed system and give each predictor a fixed share of the
records, with no selection:

- R1 = site 2 and readers 1, 3 (which hold u). Z = ψ_u(σ) − w, with w site 2's current value,
  independent of σ. H(Z | R1) = E_u h(u) = (4/5)(L − 4/5).
- R2 = sites 1, 3 and readers 0, 2 (which hold c₀, s). X = g(U₂) − c₀ and the side sum is
  ψ_s(U₂). H(X | R2) = E_s [L − h(s)] = L − (4/5)(L − 4/5).

**The unconditional score is exactly L.** In guessing terms each predictor succeeds with
probability 13/25, gain 2/5 each, sum 4/5 against the additive bound 1.

So in this model a read followed by delivery of the records, with every outcome counted and
roles fixed in advance, satisfies the bound with equality. The violation exists only on
selected branches, balanced exactly by branches with a surplus. This answers, for this split,
the document's closing question about "all outcomes counted". I checked two other assignments
of the readers (all to one side): both give L or more. Not exhaustive.

***

## 5. D. Physical and foundational significance

**Does one dynamics generate distinct observational regimes through measurement and
conditioning?** Within the stated idealization, yes in a limited sense:

- Starting from a preparation with exact equality at all later ticks, a read and conditioning
  on its current-slot record leaves 17/25 of branches in the equality regime and puts 8/25
  outside it.
- What is established is non-closure of the equality set under "preparation by measurement".
  A branch with current record c is the half-known preparation with currents c, one tick on.
  The violating branches are N1 reached by a read instead of posited.

Limits, each of which the claim depends on:

1. **Level.** Everything is information present in regional states. The readers acquire and
   retain the record; no predictor has been shown to acquire the later ring data or the
   record, and nothing is used.
2. **Selection.** Without selection the bound holds with equality (§4.4). A violation needs
   branch-dependent action: choosing the target or the roles after seeing the record, or
   discarding runs.
3. **Half of the record** (§4.2).
4. **External switching.** The timing of connection and disconnection is supplied from
   outside.

**The five distinctions requested.**

| | Status in the four-reader example |
|---|---|
| Present in physical states | Per-branch score 4/5 in 4/25 of branches |
| Physically acquired | The readers acquire C and B. The two predictors' inputs are not acquired by anything |
| Retained and usable | Readers retain indefinitely after disconnection (uses g(0) = 0). No use shown |
| Conditional violation of the proposed restriction | Yes, per branch. Unconditionally: none |
| Incompatibility with quantum mechanics | Not shown. Definite values admit a commuting representation |

**What it means for the programme.** In quantum mechanics a conditional state is a state, so a
preparation-independent uncertainty relation holds branch by branch. Here the restriction that
makes current and previous values behave as a complementary pair holds before the read and
fails in some branches after it. For a nonlinear rule that restriction is therefore not stable
under the system's own reads. For an affine rule it is stable: every half-known preparation
satisfies the bound, so it holds after any read that produces one. That is the content with the most
reach: **closure under measurement, and not the bound at one preparation, is what separates
the affine rules in this family.** It suggests restating the first leg of the trilemma as a
closure statement, and it bears directly on compatibility across successive observations
(H4): under a nonlinear rule the restriction available to a second observation depends on the
record of the first.

It does not show that an embedded observer can exploit anything, and by §4.4 an observer who
averages over outcomes sees nothing.

**Smallest remaining physical question on a fixed graph.**

> On one fixed reciprocal graph containing the ring and the apparatus, with a half-known
> product preparation of every site and no switching, are there two distinct apparatus sites
> a, b and a tick at which H(Z | current slot of a) + H(X | current slot of b) < L, with no
> conditioning?

This asks for acquisition by native reads alone, into single slots, with all outcomes counted.
On the ring itself the answer is no for N1 (the side sum is never in one slot unmasked). On
K_{2,3} at the one preparation checked it is no.

***

## 6. Corrections to my earlier claims

| Where | Claim | Correction |
|---|---|---|
| `ASSESSMENT-r4.md` §5.1 item 1 | X = y₂(2) − 1 "for every g and both preparations" | X = y₂(2) − (c₀ − c₂). The symmetric preparation gives X = y₂(2). |
| §5.5 | A direct read randomizes Z "for every g" | For every permutation g. A constant g is a counterexample. |
| §5.4(a) | An isolated reader returns to 0 at tick 2 | Uses g(0) = 0; in general it returns to g(0). |
| §3.3 | A passing map has "one intermediate fibre type" | One intermediate entropy; a single type only for p = 5, 7. |
| §3.3 | The all-bijective case could not be excluded | Excluded by M2a. |
| §5.1, §7 | "Failure of monogamy" | Use "extra information about X in a disjoint region". |
| §5.4(c), `NEXT-r4.md` P2 | One added reader treated as the acquisition test | Two disjoint apparatus outputs are needed. |
| `NEXT-r4.md` P1 | Equality set conjectured to be "equal seeds" | False (§3.3). |
| `NEXT-r4.md` M2b | Offered as a route | Probably false in general (§2.3). |

***

## 7. Recommended smallest decisive next investigation

Two candidates, one per question. Neither is authorized by this review.

1. **Physical (recommended first).** The fixed-graph question of §5 on the smallest graph that
   has two apparatus sites: the ring, one site attached to site 2, one site attached to sites
   1 and 3. Six sites, cube at five symbols, every half-known product preparation with all
   currents known. Decision rule fixed in advance: the question is answered **yes** if any
   preparation and tick ≤ 6 gives the two-slot score below L, **no** otherwise. This is an
   exact finite evaluation (5⁶ initial states per preparation) and needs approval as a
   computation; the K_{2,3} part can be done on paper.
2. **Mathematical.** The intermediate-entropy question at seven symbols, by the table already
   described in `NEXT-r4.md` M3, with two classes now settled. A general proof should aim at
   "two settings of different entropy", not at M2b.

If only one is run, the first decides more: it is the only open item that separates "present
in states" from "acquired without outside help".
