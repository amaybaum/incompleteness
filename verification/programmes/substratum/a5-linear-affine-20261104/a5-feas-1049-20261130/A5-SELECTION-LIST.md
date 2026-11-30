# A5 feasibility (#1049): candidate list for the bounded selection round

**Standing: the list commit of §4c, step 1 (plan revision 6). Model-written.** This file fixes the candidate list before any check. No D1 to D7 check, ranking or computation of any kind has been made on any candidate. Nothing here is adopted, and no candidate is a premise. Owner (#1049 c.7291778542), quoted: "If no candidate qualifies, accept that outcome without relaxing the criteria or repeating the search."

- **Plan.** `A5-FEAS-PLAN.md`, revision 6, §4c.
- **Goal link (§A.47).** #1049. The list fixes the pool from which §4c's fixed order selects one candidate, or none, for Q-B, Q-C and §6.

## 1. Common setting

The common setting is fixed for every candidate, from the plan, not chosen per candidate:
- Sites ℤ³; finite instances on the torus (ℤ/L)³ with L ≥ 3. The exception is S5, recorded in its corpus form.
- Alphabet ℤ/q with q = 2ⁿ, for every n ≥ 2; the member n = 16 is the plan's.
- The (xiii) form: x(t + 1)_i = F_i(x(t)) − x(t − 1)_i mod q.
- ⟦v⟧ is the canonical representative of v ∈ ℤ/q in {0, …, q − 1}. This is the representative set the corpus uses for R_q (SM:294).
- j ∼ i ranges over the six nearest neighbours of i.
- Background for D7 and for any later interface: c = 0, the same for every candidate. It is the uniform state used for X-NL.

Each definition below gives F_i over the primitive set of §4c, preference item 2.

## 2. Sources

Each candidate is drawn as the simplest member of one named class, in the setting of §1. "Simplest" means the fewest primitive occurrences in a symmetric, centre-free nearest-neighbour F.

| Class | Source |
|-|-|
| Order-based (max-plus, or tropical) local maps | the max-plus and ultradiscrete literature [O], for example the ultradiscrete systems of Tokihiro, Takahashi, Matsukidaira and Satsuma (1996) |
| Threshold-count local maps | threshold networks and majority cellular automata [O]; A5-PHYS PM6(6b) records that an order on ℤ/q is a declared choice |
| Integer-coefficient polynomial local maps | compatible maps and T-functions [O]; audit §4.2 |
| Corpus nonlinear rules | the state-dependent rule of SM:112 |

R_q and X-NL are excluded as already in the plan. The digit-wise (carry-free) class is not drawn, because X-NL is its member in the plan. The floor-division class is not drawn, because its simplest symmetric member is a rounding of the neighbour sum, which is R_q's construction.

## 3. Candidates

### S1. Neighbour maximum (order-based class)

- **Definition.** F_i(x) = max_{j∼i} ⟦x_j⟧, read in ℤ/q.
- **Motivation (stated, not verified).** An exact symmetry beyond (x) and (xi): F commutes with every strictly increasing bijection of the representative set {0, …, q − 1}. The coupling depends only on the order relations among neighbour values, not on their arithmetic.

### S2. Neighbour maximum plus minimum (order-based class, reflection-covariant)

- **Definition.** F_i(x) = max_{j∼i} ⟦x_j⟧ + min_{j∼i} ⟦x_j⟧, read in ℤ/q.
- **Motivation (stated, not verified).** An exact symmetry beyond (x) and (xi): under the reflection ⟦v⟧ ↦ q − 1 − ⟦v⟧ of every value, F_i maps to 2(q − 1) − F_i. So F is covariant under reflection of the representative order, a property S1 lacks.

### S3. Upper-half neighbour count (threshold-count class)

- **Definition.** F_i(x) = #{j ∼ i : ⟦x_j⟧ ≥ q/2}, an integer in {0, …, 6}, read in ℤ/q.
- **Motivation (stated, not verified).** An exact symmetry beyond (x) and (xi): F is invariant under every relabelling of the alphabet that maps each half, {0, …, q/2 − 1} and {q/2, …, q − 1}, onto itself. Each neighbour couples to site i through one binary property of its value.

### S4. Pairwise neighbour product sum (integer-coefficient polynomial class)

- **Definition.** F_i(x) = Σ_{j<k; j, k ∼ i} x_j x_k mod q, the second elementary symmetric polynomial of the six neighbour values (15 terms).
- **Motivation (stated, not verified).** The lowest-degree symmetric local interaction that is not affine: each term couples a pair of neighbours. An exact symmetry beyond (x) and (xi): F is invariant under the simultaneous sign change of all neighbour values, x_j ↦ −x_j.

### S5. State-dependent neighbour selection (corpus record, SM:112)

- **Definition, as SM:112 records it.** On a ring of L ≥ 4 sites with alphabet ℤ/q:
  - R(i, x) = i + 2 mod L if x_{(i+1) mod L} = 0, and R(i, x) = i + 1 mod L otherwise;
  - L(i) = i − 1 mod L;
  - x_i(t + 1) = (x_{L(i)}(t) + x_{R(i,x(t))}(t) − x_i(t − 1)) mod q.

  It is listed in its recorded one-dimensional form; no three-dimensional extension is constructed here.
- **Motivation (stated, as the corpus states it, not verified).** The coupling graph depends on the state, as a dynamical spatial geometry requires (SM:104).

## 4. Disclosure

- **Selection basis.** No candidate is listed for an anticipated Q-B, K5, prediction or Q-C property, and none was chosen by any computation. The classes are standard named classes of nonlinear lattice maps. Within each class the member is the simplest one in the §1 setting.
- **Prior knowledge, not used as a filter.**
  - Audit §4.2 states that integer-coefficient polynomial site maps preserve digit levels, which bears on S4 under D5.
  - SM:112's definition contains a neighbour sum and is one-dimensional, which bears on S5 under D2 and D4.
  - Order-based maps are known in general to be Lipschitz in the representative order, which bears on S1 and S2 under D7.

  None of these was checked for these candidates. Every candidate's D1 to D7 status is decided in step 2, by paper argument from the definition. A candidate that fails a requirement is excluded with its reason, and no requirement is relaxed.
- **No candidate is added after this commit.**
