# PHASE-FRINGE-1 result: sharp native records on the real lift and exact first-harmonic phase dependence

**Conditional paper result.** On F1, conditional on LIN, LIFT and S-L7, under H-G, no pair of
finite-resolution single-slice sharp reads (Class A), no pair of single two-slice cells (B1) and no pair
of two-slice cell unions in generic relative position (B2, with genericity read literally from the event
list of plan P3) gives a record–record probability of the form α + β cos(φ − φ₀) with β ≠ 0, for every
resolution κ = ℓ_s/√s > 0 and every grid size M. Under that reading B2 is a small class: pairs of
strip unions, and pairs of a wedge, co-wedge or crossing (checkerboard) region with a half-plane (§6).
General two-slice unions (B3) are OPEN. Unrestricted two-slice regions (Class C) attain an exact first
harmonic; whether a single pair attains it for every s of the Lemma R1 family is OPEN and is reduced
exactly to a problem about two subsets of the circle. All controls are green. Every result is a paper
derivation on the consistency axis; H-G is a unit-local hypothesis, posited for this unit only, not
adopted and not sourced. Physical measurement sourcing remains NOT PASSED.

**Plan.** `PLAN.md` in this directory, as preregistered at commit
`fa0c30512154085b4ee777905e1f656da73ee0db` (SHA-256 of `PLAN.md`:
`3c426db3507141165239269562128e23f8098747e2fa42cbc2f249d4c5b5ebc4`), with its independent review
`PLAN-REVIEW.md`. Accountable Issue #866; cross-links #914, #1217. Goal link (§A.47), as frozen in the
plan: #914 → #866; for each fixed class of sharp reads on the single-mode real lift, under H-G, the unit
decides whether a record–record probability can depend on nθ as an exact first harmonic with β ≠ 0.

**Authorization.** Execution authorized by owner `amaybaum`, 2026-12-10, who replied "Approved" to
adopt decision item A ("Approve execution of all nine independently accepted plans within their exact
reviewed digests, hypotheses, resource limits and acceptance criteria … Kinematics phase. … Require one
independent result review per investigation."), recorded at amaybaum/incompleteness#914 comment
7578003806 (2026-12-10T06:57:24Z).

**Verification status.** Classes A and B1 and the Class C statements were accepted by the independent
result review (`RESULT-REVIEW.md`). The independent follow-up review accepted the B2 proof of §6
under the literal P3 event count. It requested two wording clarifications, both applied in §6.
Owner `amaybaum` approved the descriptive Class C wording on 2026-12-10. [Follow-up review](RESULT-REVIEW-DELTA.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911)

`R/` stands for `verification/programmes/oi-qm/reconstruction/`.

***

## 1. Per-class verdicts

| Class | Label | Support layer | Scope of the label |
| --- | --- | --- | --- |
| A (single-slice, finite unions of intervals in v) | **EXCLUDED** | paper derivation (§4) | all endpoints, unbounded intervals allowed, every s > 0 |
| B1 (single two-slice cells) | **EXCLUDED** | paper derivation (§5) | every κ > 0, every finite M, every irrational θ/π |
| B2 (finite cell unions, generic relative position, plan P3 event list) | **EXCLUDED** | paper derivation (§6), accepted in the follow-up review | every κ > 0, every finite M, every irrational θ/π |
| B3 (general finite cell unions) | **OPEN** | partial results (§7) | gap stated in §7 |
| C (measurable regions of the (u, v) plane) | **ATTAINED**; law robustness **OPEN** | exact closed form (§8) | attainment for every F-stationary law with continuous radial distribution function (N8); robustness across the Lemma R1 family reduced to §8.3 |

**Generated headline** (§5 of the plan, first match). Rule 2 applies after the accepted B2
repair. Classes A, B1 and B2 are EXCLUDED, and B3 remains OPEN. The string below carries the
owner-confirmed Class C wording.

> On F1, conditional on LIN, LIFT and S-L7, under H-G (omitted for the Class C attainment statement, by
> N8), for read classes A, B1, B2 and C; not a physically qualified phase comparison: no pair of
> finite-resolution single-slice reads, and no pair of two-slice reads in subclasses B1–B2, gives an exact
> first harmonic; Class C: ATTAINED, law robustness OPEN; the linear readout E[v₀vₙ] = s cos(nθ) is
> exactly first harmonic.

The preregistered rule 3 fallback would leave B2 OPEN if the repair were unsupported. The
independent follow-up review supports the literal-P3 exclusion and rule 2 on this draft.

Per-class labels with the literal clause:

- On F1, conditional on LIN, LIFT and S-L7, under H-G, for read class A; not a physically qualified
  phase comparison: EXCLUDED.
- On F1, conditional on LIN, LIFT and S-L7, under H-G, for read class B1; not a physically qualified
  phase comparison: EXCLUDED.
- On F1, conditional on LIN, LIFT and S-L7, under H-G, for read class B2; not a physically qualified
  phase comparison: EXCLUDED.
- On F1, conditional on LIN, LIFT and S-L7, under H-G, for read class B3; not a physically qualified
  phase comparison: OPEN.
- On F1, conditional on LIN, LIFT and S-L7, for read class C; not a physically qualified phase
  comparison: ATTAINED (H-G omitted by N8); law robustness across the Lemma R1 family OPEN (under H-G).

No headline states what a first-harmonic law requires. No approximate attainment is reported.

## 2. Premises (reproduced from the plan; statuses unchanged)

| Id | Statement | Status | Used in |
| --- | --- | --- | --- |
| LIN | linear update on the lift | A5, a named conditional assumption (Main §3.3) | all |
| LIFT | the real observer-level lift exists | posited; the approximate-LIFT record on `main` does not source it | all |
| H-G | the background on F1 is the centred Gaussian with Lemma R1 covariance | posited for this unit only, not adopted, not sourced | Classes A, B; Class C robustness |
| S-L7 | current-slice reads; consecutive reads conjugate | conditional on access (MR★) | Classes A, B |
| ℓ_s | finite read resolution, grid as in plan §1 | posited (phase-complex NS-4); the pairing with S-L7 is this unit's construction | Classes A, B |
| θ/π irrational | dense phase sampling | choice of fixture | all |

No premise outside this table is used. No step required one, so no stop of plan §7 fired.

## 3. P0: fixture and reduction

**Stationarity of H-G.** For F = [[0, 1], [−1, a]] and C = s·[[1, a/2], [a/2, 1]],
F C = s·[[a/2, 1], [a²/2 − 1, a/2]] and F C Fᵀ = s·[[1, a/2], [a/2, 1]] = C. More generally, for a
symmetric C = [[p, q], [q, r]], F C Fᵀ = C holds iff r = p and q = ap/2; the F-invariant covariances are
exactly p·[[1, a/2], [a/2, 1]], for every a.

**Adapted coordinates.** With a = 2 cos θ, θ ∈ (0, π), set x = v and y = (v cos θ − u)/sin θ. Then
F(u, v) = (v, av − u) acts as (x, y) ↦ (x cos θ + y sin θ, −x sin θ + y cos θ), the rotation R_{−θ}. Under
H-G, Var x = s, Var(v cos θ − u) = s sin²θ so Var y = s, and Cov(x, y) = 0: the law of Z = (x, y) is
N(0, s I). In these coordinates the quarter-turn commutes with F and squares to −1; the rotation angle of F
is θ, the J_F angle of `R/complex-carrier-20261126/REPORT-r2.md` Theorem 1 (unique given LIN and LIFT, up
to the orientation sign).

**Stationary family.** In adapted coordinates (fixed by F alone), a probability law μ is F-invariant iff
it is invariant under R_θ. With θ/π irrational, {nθ mod 2π} is dense; for bounded continuous f the map
ψ ↦ ∫ f∘R_ψ dμ is continuous (dominated convergence) and constant on a dense set, hence constant. So the
F-stationary laws on F1 are exactly the laws radial in adapted coordinates. H-G selects the Gaussian
profile from this family.

**Reduction.** The record at tick t is the slice pair Z_t = (φ(t−1), φ(t)), and Z_n = R_{−nθ} Z₀. For read
sets A, B (identified with their images in adapted coordinates),

  F_{A,B}(nθ) = μ(A ∩ R_{nθ} B),

and F_{A,B}(φ) = μ(A ∩ R_φ B) is continuous in φ for every absolutely continuous μ, so the extension by
continuity of plan §1 is this function. The plan writes μ(A ∩ R_φ⁻¹B); the two conventions differ by
φ ↦ −φ, which preserves the first-harmonic property.

**Class-A correlation.** The current value is V_t = ⟨Z_t, e₀⟩ with e₀ = (1, 0), so
V_n = ⟨Z₀, R_{nθ} e₀⟩ and (V₀, V_n) is centred bivariate Gaussian with E[V₀V_n] = s cos(nθ), correlation
cos(nθ). (Equivalently, c_n = E[V₀V_n]/s satisfies c_{n+1} = a c_n − c_{n−1} with c₀ = 1, c₁ = cos θ.)

**Joint versus conditional.** Pr(Z₀ ∈ A) = μ(A) does not depend on φ, so the joint and the conditional
probabilities are first harmonic together.

**Rigidity used throughout.** A function α + β cos(φ − φ₀) is real-analytic on the circle. If it is
constant on an open interval, or linear on one, or fails to be C² at some angle, then β = 0.

## 4. P1: Class A (EXCLUDED)

Standardize the endpoints by √s; write G(ρ) = Pr(X ∈ A, Y ∈ B) for standard bivariate normal (X, Y) with
correlation ρ, so F(φ) = G(cos φ).

**Criterion, direction 1 (first harmonic ⇒ G affine).** F(φ) = G(cos φ) is even. If
F = α + β cos(φ − φ₀), evenness gives β sin φ₀ sin φ = 0 for all φ, so F = α + β cos φ₀ cos φ and, since
cos maps onto [−1, 1], G(ρ) = α + (β cos φ₀) ρ on [−1, 1].

**Criterion, direction 2 (G affine ⇒ first harmonic).** If G(ρ) = α + β′ρ then F = α + β′ cos φ.

**Mehler form.** G(ρ) = Σ_{j≥0} c_j(A) c_j(B) ρ^j / j!, with c_j(A) = ∫_A He_j(x) φ(x) dx. The series
converges absolutely on [−1, 1] (Cauchy–Schwarz with Σ_j c_j(A)²/j! = Pr(A) ≤ 1). By uniqueness of power
series on (−1, 1), G is affine iff c_j(A) c_j(B) = 0 for every j ≥ 2; both directions hold.

**Exclusion.** For a finite union of intervals, 1_A(x) = κ_A + Σ_i ε_i 1{x > a_i} for almost every x,
with κ_A ∈ {0, 1}, a_i the finite endpoints, ε_i = +1 at left and −1 at right endpoints. Plackett's
identity ∂_ρ Pr(X > a, Y > b) = φ₂(a, b; ρ) gives

  G′(ρ) = Σ_{i,k} ε_i δ_k φ₂(a_i, b_k; ρ),  |ρ| < 1.

Since a² − 2ρab + b² = (a − b)² + 2(1 − ρ)ab,

  2π√(1 − ρ²) φ₂(a, b; ρ) = exp(−(a − b)²/(2(1 − ρ²))) · exp(−ab/(1 + ρ)).

For a ≠ b this vanishes faster than any power of 1 − ρ as ρ → 1⁻; for a = b it equals exp(−a²/(1 + ρ)),
analytic at ρ = 1. Hence 2π√(1 − ρ²) G′(ρ) = H(ρ) + o((1 − ρ)^m) for every m, with H analytic at 1. If
G′ ≡ β′, then 2πβ′√(1 − ρ²) = H(ρ) + o(1 − ρ). At ρ = 1 this gives H(1) = 0, so H(ρ) = O(1 − ρ); dividing
by √(1 − ρ) gives 2πβ′√(1 + ρ) → 0, so β′ = 0. If A or B has no finite endpoint, G is constant. Hence no
Class-A pair has β ≠ 0, for all endpoints, unbounded intervals and every s.

**K-NI (green).** For f = g = x, G(ρ) = E[XY] = ρ and G′ ≡ 1. The step that writes 2π√(1 − ρ²)G′ as a
finite sum of Gaussian kernels at endpoint pairs uses that f′ and g′ are finite sums of point masses; for
f = x, f′ = 1, and 2π√(1 − ρ²)·1 carries the √(1 − ρ) term consistent with β′ = 1. The argument does not
exclude the linear readout.

## 5. P3, B1: single cells (EXCLUDED, every κ and M)

**Cell geometry.** In adapted coordinates v = ⟨Z, e₀⟩ and u = x cos θ − y sin θ = ⟨Z, e_{−θ}⟩, with
e_ψ = (cos ψ, sin ψ). A cell I × J (I, J among (−∞, −Mℓ_s), [jℓ_s, (j+1)ℓ_s), [Mℓ_s, ∞)) is the
intersection of a u-strip and a v-strip: a parallelogram with interior angles θ and π − θ, a half-strip,
or a wedge. Because the grid has offset 0, the origin is a grid vertex; it is never interior to a cell nor
interior to a cell edge.

**Lemma S (angular span).** For every cell C, the closure of its direction set {x/|x| : x ∈ C, x ≠ 0} is a
closed arc of length ω(C) < π.

*Proof.* If 0 ∈ cl C, then 0 is an endpoint of both I and J, 0 is a vertex of cl C, and C lies in the
wedge spanned by its two edges at 0, of opening θ or π − θ. Otherwise cl C is closed, convex and misses 0,
so ⟨x, n⟩ ≥ c > 0 on cl C for some unit n. Every limit direction d of the direction set has ⟨d, n⟩ ≥ 0,
and ⟨d, n⟩ = 0 only for limits along |x| → ∞, i.e. for recession directions of cl C. The recession cone of
a cell is the image of rec I × rec J: {0}, a ray, or a wedge of opening θ or π − θ, never containing a
line; so ±n^⊥ are not both limit directions. The direction set of a convex set missing 0 is connected, so
its closure is an arc in the closed half-circle missing at least one endpoint, of length < π. ∎

**Theorem B1.** For single cells A, B and every κ > 0, M, F_{A,B} is not of the form α + β cos(φ − φ₀)
with β ≠ 0.

*Proof.* Two closed arcs of lengths ω(A), ω(B) with ω(A) + ω(B) < 2π are disjoint after rotating one of
them by φ, for φ in an open set of measure at least 2π − ω(A) − ω(B) > 0. For such φ, A ∩ R_φB ⊆ {0},
which is μ-null, so F_{A,B} = 0 on an open interval. A first harmonic vanishing on an open interval is
identically zero, so β = 0. ∎

The proof uses only the rotation invariance of μ and μ({0}) = 0; within this unit it is stated under H-G.

**K-NI (green).** The linear readout f = g = x has support equal to the plane, not contained in any
sector of opening < π, so the vanishing-interval step does not apply; E[f(Z) g(R_φZ)] = s cos φ is not
excluded. The strict bound ω < π is used: for A = B = {v > 0} (span π each) the argument does not apply,
and that pair is excluded instead by §4 (K-SIGN).

## 6. P3, B2: unions in generic relative position (EXCLUDED, every κ and M)

**Regions.** A finite union of cells is, up to a null set, a closed polygonal region whose boundary
consists of finitely many maximal straight edges (segments, rays or full lines, all on grid lines) meeting
at corners (grid points at which the boundary is not locally one straight line). Every boundary point has
an even number of boundary branches (2 or 4): locally the region is a union of the sectors cut by the grid
lines through the point, and the boundary branches separate occupied from unoccupied sectors cyclically.
Edges lie in two directions only: v-edges on lines v = jℓ_s (normal e₀) and u-edges on lines u = jℓ_s
(normal e_{−θ}). Write a_v, a_u (b_v, b_u) for the numbers of v- and u-edges of A (B).

**Genericity (plan P3, literal).** The singular events of (A, R_φB) are those listed in plan §4 P3,
counted one per incidence: (i) a corner of one region on an edge line of the other; (ii) an edge of one
region parallel to, or collinear with, an edge of the other. B2 is the class of pairs for which at every
φ at most one such incidence occurs. Incidences holding for every φ (the origin, when it is a corner of
one region, on an edge line of the other through 0) are not counted here; counting them only shrinks the
class, so every statement below holds for that reading as well. If "edges" is read as the edges of the
constituent cells, every cell has edges in both directions, two parallel pairs occur at φ = 0 for every
pair, and B2 is empty.

If either region is empty or has full measure, F is constant by rotation invariance. Such a
pair already has β = 0.

**Lemma K (what B2 contains).** Every nontrivial pair in B2 has one of the two forms below.
- (S) A and B are both strip unions: each is {v ∈ I′} or {u ∈ J′} for a finite union of intervals;
- (RH) one of A, B is a half-plane bounded by a grid line, and the other is a wedge, a co-wedge (the
  complement of a wedge) or a crossing region (two opposite sectors of two crossing grid lines), with apex
  at a grid point p.

*Proof.* Under R_φ the v- and u-normals of B become e_φ and e_{φ−θ}. Edge pairs are parallel exactly at
φ ≡ 0 (v–v and u–u pairs), φ ≡ θ (A's v-edges with B's u-edges) and φ ≡ −θ (A's u-edges with B's
v-edges), modulo π; these angles are distinct because θ/π is irrational. Genericity gives
a_v b_v + a_u b_u ≤ 1, a_v b_u ≤ 1 and a_u b_v ≤ 1.

A region with a_u = 0 has only v-edges; an edge with an endpoint would need a u-edge at that corner, so all
edges are full lines v = jℓ_s and the region is a v-strip union. Likewise for a_v = 0. If A has both
directions, a_v b_v + a_u b_u ≤ 1 forces B to have one direction only, with one edge, and the matching
count of A equal to 1; the cross condition then forces A's other count to be 1. So a_v = a_u = 1 and B is a
half-plane. Symmetrically with A and B exchanged. Both regions having both directions gives
a_v b_v + a_u b_u ≥ 2.

A region with exactly one edge in each direction: a segment v-edge needs a u-edge at each of its two
corners, but the single u-line meets the v-line once; so the v-edge is a ray or a line, and likewise the
u-edge. A ray ending on a full line gives a corner with three branches, which parity excludes. So either
both edges are rays from a common corner p (a wedge of opening θ or π − θ, or its complement), or both are
full lines crossing at p, and the region is two opposite sectors (adjacent sectors would leave one line
off the boundary). ∎

**Transport formula.** Writing F(φ) = μ(A ∩ R_φB) and moving only R_φB, the normal velocity of a point on
an edge line at distance c from 0 is ±t, where t is the coordinate along the line from its foot point.
For this integral split a geometric edge at each crossing vertex so the outward-normal sign is
constant on each open piece. Incidence counting still uses maximal geometric edges. Near any φ at
which the clipping structure is fixed,

  F′(φ) = Σ_{smooth edge pieces e of R_φB} σ_e κ_e ∫_{e ∩ A} t g(t) dt,  κ_e = e^{−c_e²/(2s)}/(2π s),
  g(t) = e^{−t²/(2s)},

with σ_e = ±1, and ∫_a^b t g(t) dt = s(g(a) − g(b)).

**Lemma P (parallel incidence).** Let φ* be an angle at which the only singular incidences are parallel
pairs (ℓ_{A,j}, ℓ_{B,j}(φ)) of distinct edge lines, ℓ_{A,j} ⊃ e_{A,j} an edge line of A and
ℓ_{B,j}(φ) ⊃ e_{B,j}(φ) an edge line of R_φB. On one side of φ*, suppose that the escaping crossings of the
pairs that lie on both edges e_{A,j} and e_{B,j}(φ), for φ arbitrarily close to φ*, include exactly one
pair of minimal residue r_j = abs(c_{A,j} ∓ c_{B,j}) (sign as fixed by the orientation of the normals at φ*).
Then F_{A,B} is not real-analytic at φ*, and so not a first harmonic.

*Proof.* Work on the smooth edge pieces in the transport formula so that each active escaping
intersection has a single outward-normal sign. Edges of R_φB not in a parallel pair have, near φ*,
clipping endpoints that are corners of R_φB
(fixed t) or crossings with non-parallel edge lines of A (analytic in φ), and no crossing meets an edge
endpoint at φ*, since no corner-on-edge-line incidence occurs there (an incidence holding for every φ has
its crossing fixed at 0); their contributions are analytic.
For an edge e_{B,j}, the crossing with ℓ_{A,j} has coordinate

  t_j(φ) = (c_{A,j} − c_{B,j}⟨n(φ), n_{A,j}⟩)/⟨n(φ)^⊥, n_{A,j}⟩,

whose denominator is ±sin(φ − φ*) and whose numerator tends to c_{A,j} ∓ c_{B,j} ≠ 0 (the lines are
distinct): abs(t_j) → ∞. Choose T beyond the abs(t) of every other crossing on ℓ_{B,j}(φ*) and of the finite
endpoints of e_{B,j}. For φ near φ*, the integral over abs(t) ≤ T has a fixed membership pattern with
analytic endpoints and is analytic. On t > T, the membership 1_A along ℓ_{B,j}(φ) equals a constant m₊ on
(T, t_j), the same on both sides of φ* (it is fixed by the side of ℓ_{A,j} on which ℓ_{B,j}(φ*) lies and by
the other lines, all crossed below T), and changes at t_j by Δ_j ∈ {−1, 0, 1}, with Δ_j ≠ 0 exactly when the
crossing lies on e_{A,j}. So ∫_T^∞ = s m₊ g(T) + s Δ_j g(t_j) whenever t_j > T and e_{B,j} extends to
+∞, and likewise for t < −T. Hence

  F′(φ) = 𝒜(φ) + ℰ(φ),  ℰ(φ) = s Σ_j σ_j κ_{B,j} Δ_j g(t_j(φ)) on each side,

with 𝒜 analytic in a neighbourhood of φ* and the sum over the pairs whose crossing lies on both edges on
that side. Since t_j has a simple pole at φ*, each g(t_j) and all its derivatives tend to 0 there: ℰ is
C^∞ with zero Taylor series at φ*. Under the hypothesis, the term of minimal residue dominates the others
on that side (g(t_k)/g(t_j) = exp(−(t_k² − t_j²)/(2s)) → 0 when r_k > r_j), so ℰ ≠ 0 on that side
arbitrarily close to φ*. If F were a first harmonic, ℰ = F′ − 𝒜 would be analytic with zero Taylor series,
hence identically zero near φ*: a contradiction. ∎

For one parallel pair the hypothesis reads: on some side, the escaping crossing lies on both edges, i.e.
both edges are unbounded in the escape directions. The germ ℰ is infinitely flat, so it is invisible to
any test of finite differentiability; it is detected by analyticity alone.

**Theorem B2.** For every κ > 0 and M, no pair in B2 gives F_{A,B} = α + β cos(φ − φ₀) with β ≠ 0.

*Proof.* By Lemma K the pair is of type (S) or (RH).

(S) If both are v-strip unions, F = G(cos φ) and §4 applies. If A = {v ∈ I′} and B = {u ∈ J′}, then
R_φB = {⟨Z, e_{φ−θ}⟩ ∈ J′} and F(φ) = G(cos(φ − θ)); F is first harmonic iff φ ↦ F(φ + θ) is, and §4
applies unchanged. The other two combinations are the same with ±θ.

(RH) By K-TR (F_{B,A}(φ) = F_{A,B}(−φ)) and complement invariance (F_{A^c,B} = μ(B) − F_{A,B}; complements
have the same boundary, so stay in B2), take A = R a wedge or a crossing region with apex p and
B = H = {⟨x, n₀⟩ ≥ c}, n₀ ∈ {±e₀, ±e_{−θ}}. If p = 0 and c = 0, both are cones at 0, F(φ) is (1/2π) times
the measure of an intersection of arc unions and is piecewise linear, and a first harmonic linear on an
interval has β = 0. Otherwise: ℓ_H(φ) is parallel to the v-line ℓ_v of R at two angles, with opposite
normals, and coincides with it at both only if c = 0 and ℓ_v passes through 0; likewise for the u-line ℓ_u.
Both lines passing through 0 means p = 0. So some parallel angle φ₁ has ℓ_H(φ₁) parallel to and distinct
from an edge line ℓ of R. Along an edge of R on ℓ with direction d from p (a ray, or either half of a full
line), the crossing parameter λ = (c − ⟨p, n(φ)⟩)/⟨d, n(φ)⟩ has a numerator tending to a nonzero limit and
a denominator changing sign at φ₁, so λ → +∞ on one side: there the escaping crossing lies on R's edge, and
it lies on ℓ_H, a full-line edge. In B2 this is the only incidence at φ₁, so Lemma P applies with one
pair, and F is not a first harmonic. ∎

**The reviewed pairs.** Pair P: A = {v ≥ 3ℓ_s}, B = {u ≥ 0, v ≥ 0}. A has one edge (a v-line at distance
3ℓ_s from 0) and no corner; B is a wedge at 0. The events are one parallel pair at each of φ ≡ 0 and φ ≡ θ
(mod π); B's corner 0 never lies on A's line. So P is in B2, of type (RH), and Theorem B2 excludes it:
at φ = 0 the crossing of A's line with B's v-ray escapes along the ray on one side (Lemma P). Pair Q:
A = {v ≥ 3ℓ_s} ∪ {v ≤ −4ℓ_s}, B = {u ≥ 0, v ≥ 0}. At φ = 0 both lines of A are parallel to B's v-ray: two
incidences at one angle, so Q is not in B2; it is a B3 pair. It is excluded by Lemma P with two pairs: B's
v-ray lies on a line through 0 (c_B = 0), so t₁ = ±3ℓ_s/sin φ and t₂ = ∓4ℓ_s/sin φ have opposite signs, and on
each side of φ = 0 exactly one crossing lies on the ray (and on a full-line edge of A). No other incidence
occurs at φ = 0 (A has no corner or u-edge; B's corner 0 lies on neither line of A). So F_Q is not
analytic at φ = 0 and Q is not a first harmonic.

**K-NI (green).** For f = g = x, E[f(Z) g(R_φZ)] = s cos φ; the transport formula expresses F′ as a
boundary flux and does not apply to a non-indicator readout, so the argument does not exclude it. This
countercontrol passes for any argument confined to indicators, and it did not detect the gap in a
proof of B2 that omitted the parallel incidences. The indicator-level countercontrols K-STRIP and
K-PLACKETT (§9) do.

## 7. P3, B3: general finite unions (OPEN)

**Strongest partial results** (each a paper derivation, every κ, M):

1. B1 (all single-cell pairs, generic or not) and B2 are EXCLUDED.
2. **Complement invariance.** F_{A^c,B} = μ(B) − F_{A,B}, and finite cell unions are closed under
   complement, so first-harmonic status is unchanged by complementing A or B.
3. **Span condition.** If, for some choice of A or A^c and of B or B^c, the closed direction sets are
   contained in closed arcs of total length < 2π, the pair is EXCLUDED (§5 argument, with 2).
4. **Central symmetry.** If A = −A up to a null set, the circle slices satisfy a_r(α + π) = a_r(α), so
   â_k(r) = 0 for odd k, F̂(1) = 0 and F has only even harmonics; a first harmonic is then constant. The
   same holds for B. Such pairs are EXCLUDED.
5. **Equal reads.** For B = A, F̂(k) = ∫ ρ_s(r) abs(â_k(r))² dr ≥ 0 (§9, K-POLAR formula), with equality for
   all abs(k) ≥ 2 only if almost every slice is empty or full, i.e. A radial up to a null set, which a
   nontrivial polygonal region is not. EXCLUDED.
6. **Piecewise-linear case.** If no moving crossing occurs (e.g. M = 0, all cells wedges at 0), F is
   piecewise linear; a non-constant first harmonic is linear on no interval. EXCLUDED.
7. **Parallel-only angles (Lemma P).** A pair with an angle at which the only incidences are parallel
   pairs satisfying the residue condition of Lemma P is EXCLUDED. Pair Q (§6) is an example.
8. **Isolated corner and collinear events.** At an angle carrying exactly one incidence:
   - *(Lemma V)* if it is a corner q ≠ 0 of one region crossing the relative interior of an edge of the
     other transversally, with that edge parallel to neither boundary direction at q, let w be the
     normal speed of the edge line relative to q (the distance from q to the line's foot point, w ≠ 0)
     and K the local cone at q. Then F = F_reg + T·1{φ > φ*} (or 1{φ < φ*}) with F_reg, T analytic,
     T(φ*) = T′(φ*) = 0 and ΔF″(φ*) = ± γ(q) w² Λ(K), γ(q) = e^{−|q|²/(2s)}/(2πs). For a convex sector
     with rays at angles ψ₁, ψ₂ from the moving line, Λ = cot ψ₁ − cot ψ₂ ≠ 0 (triangle of area ½h²Λ at
     depth h, or half-line start point moving at rates cot ψ₁, cot ψ₂ on the two sides); for a reflex
     corner Λ(K) = −Λ(K′) with K′ the complementary sector; for two opposite sectors Λ = 2Λ(K′) by
     x ↦ −x. F is not C² at φ*;
   - *(Lemma C)* if it is a collinear overlap of two full lines, or of two rays from 0 with equal
     direction, F′ jumps by a nonzero amount: two full lines near coincidence differ by two thin wedges
     of positive Gaussian weights W₊abs(φ − φ*), W₋abs(φ − φ*) and F′ jumps by ±(W₊ + W₋); two rays from 0
     give a jump of magnitude (1/2π)∫₀^∞ (t/s)e^{−t²/(2s)} dt = 1/(2π) (for two half-planes through 0,
     F = (π − abs(φ))/(2π)).

   Either event alone at its angle excludes the pair. Note that a C-event with a corner at an end of the
   overlap is accompanied by a corner-on-edge-line incidence and is not isolated.
9. **Necessary condition.** An ATTAINED B3 pair has, at every angle at which F has a singular germ
   (finite-order or infinitely flat), several coincident incidences whose germs cancel identically.

**Exact gap.** Pairs not covered by 2–8 in which every angle carrying an incidence carries several, with
cancelling germs: equal-residue parallel pairs with opposite signs, corner and collinear events coinciding
with each other or with parallel pairs. Coincidences are forced at φ ≡ 0, ±θ (mod π) whenever the two
regions have parallel edges, and occur at further angles for special (κ, θ). Neither a cancelling design
nor a proof that cancellation is impossible was found within the cap.

## 8. P2: Class C (ATTAINED; law robustness OPEN)

**8.1 K-CARDIOID: the attainment pair (exact).** Let A = {x > 0} (polar angle α ∈ (−π/2, π/2); this is
{v > 0}) and B = {r < R(α)} with Γ(R(α)) = c(1 + cos α)/2, 0 < c < 1, where Γ is the radial distribution
function. Under H-G, Γ(r) = 1 − e^{−r²/(2s)} and R(α) = √(−2s ln(1 − c(1 + cos α)/2)), finite. Then

  F(φ) = μ(A ∩ R_φB) = (1/2π) ∫_{−π/2}^{π/2} Γ(R(α − φ)) dα
       = (c/4π) ∫_{−π/2}^{π/2} (1 + cos(α − φ)) dα = c(π + 2 cos φ)/(4π),

using ∫_{−π/2}^{π/2} cos(α − φ) dα = 2 cos φ. Here β = c/(2π) ≠ 0.

**8.2 N8 (holds).** The computation uses only radiality of μ and the existence of R with
Γ_μ(R(α)) = c(1 + cos α)/2, which holds for every radial law whose radial distribution function Γ_μ is
continuous (then Γ_μ(0) = 0 and the intermediate value theorem applies). Hence Class C attainment holds for
every F-stationary law on F1 with continuous radial distribution function, and H-G is omitted from the
attainment statement.

**8.3 Law robustness.** The question is posed within the Lemma R1 family (H-G with s > 0).

*The stated pair is law-tuned.* Built at s and evaluated under s′, with λ = s/s′, p = 1 − c/2,
q = c/2 (p > q > 0), the pair gives F = (1/2π) ∫_{−π/2}^{π/2} h(α − φ) dα with
h(α) = 1 − (p − q cos α)^λ. The half-circle factor kills the even harmonics k ≠ 0, so F is first harmonic
iff ĥ(k) = 0 for odd |k| ≥ 3. For λ = 1 and λ = 2, h is a polynomial of degree ≤ 2 in cos α, so the pair
is exact also at s′ = s/2 (with β = 2pq/π for λ = 2). Expanding (p − q cos α)^λ = p^λ Σ_n C(λ, n)(−q/p)^n
cosⁿ α, the cos 3α coefficient of h is p^λ Σ_{n odd ≥ 3} C(λ, n)(q/p)^n w_n with w_n > 0. For integer
λ ≥ 3 all terms are positive; for non-integer λ ∈ (0, 3) all odd n ≥ 3 exceed λ, and C(λ, n) has one sign
on odd n > λ. So ĥ(3) ≠ 0 for λ ∈ (0, 3) \ {1, 2} and for integer λ ≥ 3: the pair is not law-robust.

*Exact reduction of robustness (two directions).* In polar coordinates, with ρ_s(r) = (r/s)e^{−r²/(2s)}
and â_k(r) the k-th Fourier coefficient of the slice α ↦ 1_A(r, α),

  F̂_s(k) = ∫₀^∞ ρ_s(r) â_k(r) conj(b̂_k(r)) dr.

- (robust ⇒ circle pair) If F̂_s(k) = 0 for all s > 0 and |k| ≥ 2, the substitution t = r²/2 turns each
  condition into the vanishing of the Laplace transform, at every 1/s > 0, of the bounded function
  â_k(√(2t)) conj(b̂_k(√(2t))); by uniqueness of the Laplace transform, â_k(r) b̂_k(r) = 0 for almost every
  r, for each |k| ≥ 2 separately. Since F̂_s(1) ≠ 0, â_1(r) b̂_1(r) ≠ 0 on a set of positive measure. A
  countable union of null sets is null, so on a set of r of positive measure â_1(r) b̂_1(r) ≠ 0 and
  â_k(r) b̂_k(r) = 0 for every |k| ≥ 2 at once. Any such r gives subsets a, b of the circle with
  â_k conj(b̂_k) = 0 for all |k| ≥ 2 and â_1 conj(b̂_1) ≠ 0.
- (circle pair ⇒ robust) For such a, b, the cones over them give F̂_s(k) = â_k conj(b̂_k), independent of
  s (indeed of the radial law): an exact first harmonic with β ≠ 0 for every s.

So ATTAINED-LAW-ROBUST holds iff there are measurable a, b ⊂ T with
1_a ⋆ 1_b(−·) = α + β cos(φ − φ₀), β ≠ 0.

*Partial results on the circle problem.* No such pair exists among finite unions of arcs: the
correlation (1/2π)|a ∩ (b + φ)| is then piecewise linear. None exists if either set is antipodally
symmetric because its first harmonic vanishes. For an antipodally complementary set the nonconstant
even coefficients vanish. Complementarity alone does not give the higher odd coefficient support
needed to force the partner's higher odd coefficients to vanish. The general measurable case is OPEN.

**Class C label.** Attainment is established for every s (by the s-tuned pair of 8.1) and for every
F-stationary law with continuous radial distribution (8.2). ATTAINED-LAW-ROBUST is not established, and
ATTAINED-LAW-TUNED, which asserts that attainment holds only for particular s, is not established either,
since robustness is OPEN. Following plan P2 ("decide whether any other pair attains it for every s, or
record OPEN"), the label is recorded as ATTAINED, law robustness OPEN.

## 9. Controls

| Control | Result | Status |
| --- | --- | --- |
| K-QUBIT | (1 + cos φ)/2: G(ρ) = (1 + ρ)/2 affine; all Fourier coefficients with abs(k) ≥ 2 vanish; the criterion returns first harmonic | green |
| K-LIN | E[V₀V_φ] = s cos φ (§3), exactly first harmonic | green |
| K-NI | the Class-A, B1 and B2 arguments do not exclude f = g = x (§4, §5, §6). For B2 this control is weak: it passes for any indicator-only argument, and it did not detect a gap that omitted the parallel incidences; K-STRIP and K-PLACKETT guard B2 at indicator level | green (A, B1, B2) |
| K-STRIP (indicator countercontrol, B2) | A = {ℓ_s ≤ v < 2ℓ_s}, B = {3ℓ_s ≤ v < 4ℓ_s}: no corner and no collinear overlap, yet F = G(cos φ) is not constant (G(1) = 0 < G(0) = μ(A)μ(B)). At φ = 0 the four parallel pairs have residues 2ℓ_s, 3ℓ_s, ℓ_s, 2ℓ_s; the minimal residue ℓ_s (lines v = 2ℓ_s, v = 3ℓ_s, full lines) is unique, so Lemma P flags F as non-analytic at 0, in agreement with §4. The pair is not declared constant | green |
| K-PLACKETT (method control, Lemma P) | for A = {v ≥ a}, B = {v ≥ b} (s = 1), the escape term gives F′ = ±κ_B g(t×) with t× = (a − b cos φ)/sin φ, and b² + t×² = (a² − 2ab cos φ + b²)/sin²φ, so F′ = ±(1/2π) exp(−(a² − 2ab cos φ + b²)/(2 sin²φ)); Plackett gives d/dφ G(cos φ) = −sin φ φ₂(a, b; cos φ), the same function. The flat germ with residue abs(a − b) is the Plackett kernel term of §4 | green |
| K-SIGN | A = B = {v > 0} (0 is a grid line): G(ρ) = 1/4 + arcsin(ρ)/(2π), F = 1/2 − abs(φ)/(2π) on [−π, π] = 1/4 + (2/π²) Σ_{m odd} cos(mφ)/m²; k = 3 cosine coefficient 2/(9π²) ≠ 0; Hermite check c₃ = −1/√(2π) ≠ 0; classified not first harmonic | green |
| K-SQ | E[V₀²V_φ²] = s²(1 + 2cos²φ) = s²(2 + cos 2φ) (Isserlis); k = 2 coefficient s²/2 ≠ 0; classified not first harmonic. A moment, not a record probability; the J_F intensity is conserved on F1 | green |
| K-POLAR | half-plane cone: â_k = sin(kπ/2)/(πk), â₀ = 1/2; F̂(k) = abs(â_k)² gives 1/4 and cosine coefficients 2/(π²k²) for odd k, 0 for even k ≠ 0, reproducing K-SIGN. For the 8.1 pair, ∫ρ_s b̂_k dr is the k-th coefficient of c(1 + cos α)/2 (c/2, c/4, 0), so F̂(0) = c/4, F̂(±1) = c/(4π), F̂(k) = 0 for abs(k) ≥ 2, reproducing 8.1 | green |
| K-CELL | one bounded cell against itself: F̂(k) = ∫ρ_s abs(â_k)² dr ≥ 0; if 0 for all abs(k) ≥ 2, almost every slice is a {0, 1}-valued first-degree trigonometric polynomial, hence constant, so the cell is radial up to a null set; a slice just inside the largest vertex radius is a short nonempty arc, so F̂(k) > 0 for some abs(k) ≥ 2 | green |
| K-CARDIOID | 8.1 re-derived: F = c(π + 2 cos φ)/(4π) | green |
| K-TR | F_{A,B}(−φ) = μ(A ∩ R_{−φ}B) = μ(R_φA ∩ B) = F_{B,A}(φ); equivalently Pr(Z₀ ∈ A, Z_{−n} ∈ B) = Pr(Z_n ∈ A, Z₀ ∈ B) by stationarity. φ ↦ −φ and A ↔ B preserve every label; all class definitions are swap-symmetric | green |
| K-PAR | a = 2: C = s[[1, 1], [1, 1]], rank one, supported on u = v, fixed pointwise by F; F_{A,B} = μ(A ∩ B), n-independent. a = −2: supported on u = −v, mapped by −1; F_{A,B} has period 2 in n. F ∓ I ≠ 0 and (F ∓ I)² = 0: a nontrivial Jordan block, not conjugate to a rotation, so J_F does not exist (Theorem 1, parabolic case); no φ and no fringe reported | green |
| K-HYP | abs(a) > 2: the invariant covariances p[[1, a/2], [a/2, 1]] have determinant p²(1 − a²/4) < 0 unless p = 0; the only stationary centred Gaussian is the point mass at 0; nothing reported | green |
| K-EXACT | every EXCLUDED and ATTAINED label rests on a proof or a closed form (§4–§8); no floating-point computation supports any label | green |

No control is red; no label is voided.

## 10. Invariant checkpoints

| Invariant | Checkpoint | Outcome |
| --- | --- | --- |
| H-G is F-stationary on F1 | §3, F C Fᵀ = C | holds |
| the stationary family is the radial laws | §3 lemma | holds |
| φ is the J_F angle | §3, F = R_{−θ} in adapted coordinates | holds |
| criterion holds in both directions | §4, directions 1 and 2 | holds |
| classes, cells, subclasses and κ fixed before results | plan §1 unchanged: `PLAN.md` at `fa0c305` has the SHA-256 stated above; B2 is read from the plan P3 event list (§6, §11) | holds |
| label rules fixed before results | plan §5 unchanged; the Class C label choice is recorded in §8 | holds |
| no premise adopted | §2 reproduces the premise table, statuses unchanged | holds |
| cap respected | start and stop times per stage | per-stage times not recorded for the first pass (deviation from this checkpoint); cap respected, times below |

**Stage times (UTC, 2026-12-10; approximate, from the session clock).** Execution start 07:02. The
first pass covered P0–P2, K-PAR, B1, B2 and B3 together, 07:02–07:12, and start and stop times were not
recorded per stage, as the checkpoint requires; derivation checks 07:12–07:17; controls and RESULT
07:17–07:23. After the independent result review, the B2 repair (Lemmas K and P, K-STRIP, K-PLACKETT) and
the revision of this record ran 07:29–07:38. Total about 30 minutes, within the 120-minute cap. No
computation supports any statement in this record.

## 11. Readings of the plan

- **B2 genericity.** B2 is read literally from plan §1 and the event list of plan §4 P3: a corner of one
  region on an edge line of the other, or two edges parallel or collinear, one per incidence (§6). A first
  draft of this record used a narrower count, with corners only on edge segments, parallel incidences
  only for same-direction ray pairs, and line–line, line–ray and opposite-direction parallels omitted.
  That count departs from plan P3 and is not used: it admits pairs such as Q, whose only singular angle
  carries parallel incidences, and its B2 argument omitted those incidences. Under it B2 is not decided by
  this record; Q itself is excluded (§6).
- **Class C label.** The plan's labels ATTAINED-LAW-ROBUST and ATTAINED-LAW-TUNED each assert a decided
  robustness question. With robustness OPEN, the label is written "ATTAINED, law robustness OPEN", per the
  plan's instruction to record OPEN (§8). This is a reading of the frozen rule, not a new label.
- **Rotation convention.** μ(A ∩ R_φB) here and μ(A ∩ R_φ⁻¹B) in the plan differ by φ ↦ −φ (§3).

## 12. Scope

Each EXCLUDED label covers only its class, F1 and H-G (B1 also every rotation-invariant law without an
atom at 0). It does not cover reads at more than two ticks, unsharp readouts, multi-mode carriers, other
dynamics, or non-Gaussian radial laws for Classes A and B2. B2 under the literal reading contains only
strip pairs and wedge, co-wedge or crossing regions against half-planes (Lemma K). The Class C label
sources no read, law, detector, event exclusivity or Born rule, and does not select complex over real.
The two-path fixture is not analysed. Representing a fringe is not deriving it.

**For #866 planning** (as framed by the frozen Goal link): on F1 under H-G, finite-resolution two-tick
sharp reads in B1 and in B2 (literal P3 reading) are not a carrier of first-harmonic
phase dependence; B3 is OPEN, and the infinite-resolution route of Class C attains it with a law-tuned
pair.
