# Independent plan review: gravity.md (#873, uniform native offsets on the F3 reference ring)

Reviewer: independent, non-author. Read-only. Sources checked: `main` at `38e8460358ac91c4408cd7b5dde82321aad001bb`;
branch `preserve/gravity-flavour-neutrino-873-1293-20261210` at `5cbbb949fb097e7f8af046340f1733cbf1b7b9e0`
(`GRAVITY-EXCHANGE-NEXT-RESULT.md`, plan, reviews); `energy-inv-873-20261130/VERDICT-S5.md`;
`g3-abc-873-20261205/{CRITERIA-REV1,STAGE0,A2-ii-iii-RESULT,A2v-A3-RESULT}.md`; `grav-src-873-20261205/RESULT.md`;
`G3-COUPLING-FEASIBILITY.md`; `A5-LINEAR-AFFINE.md`; `papers/GR.md`; #873 comments 7441887622, 7441359325,
7576725623; #1783 comment 7443138984.

Reviewer cross-checks were done by hand and with a throwaway exact-arithmetic script (an unretained reviewer diagnostic script:
F3 Gaussian elimination and a sympy nullspace over the 3^w window tables). They are review evidence only and
are not a result of the plan.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The question is bounded, paper-only, and adopts no premise. It keeps G3-B open and G3-C gated, and it does not
decide the A2(ii) limit definitions. The S5–S7 core (does an offset-blind density register the scored exchange,
and can the observer subtract an unknown offset from its declared record) is new and decidable. Four defects
block execution:
- the decision rule is not fully decidable or well ordered as written;
- the central object (blindness on 𝒮_w modulo coboundaries) is not well defined;
- the 𝒜_C conditionality points the wrong way, and part of S3 duplicates results already on `main`;
- the "nonlinear readout" framing is imprecise.

## Verified facts (no finding)

- Ring rule, translation laws `r'_j = r_{j−1}`, `ℓ'_j = ℓ_{j+1}`, H, `F_j`, the continuity law, the four-row table and
  the collision F₋₆ ∈ {0, −1} on one record: match GRAVITY-EXCHANGE-NEXT-RESULT at `5cbbb949`.
- Donor set J, stocks `(0, e_{∓5} − e_{∓7})`, `b = δ = 0`: match COMMON-F3-INTERFACE-NEXT-RESULT on `main`.
- VERDICT-S5 §2–§3 match the plan's account: d = 1 EXISTS; T4b NOT-MET; T4d MET at q = 5, 7 for `½(ℓ(a)² + ℓ(b)²)`
  and NOT-EVALUATED at q = 2; headline EXISTS-MATHEMATICAL-ONLY; d ≥ 2 NONE-IN-CLASS / MOD-Q-ONLY.
- CRITERIA-REV1 §1 route (b) and STAGE0 §6 do bar a G3-C-motivated criterion from discharging SEL. The plan's
  "no new premise / cannot discharge SEL" statement is correct.
- The 𝒜_abs baseline and the 𝒜_C conditional alternative: quoted correctly from A5-LINEAR-AFFINE §6 Q1
  (#1049 c.6624263637).
- #873 c.7576725623 says "The adjacent-record successor needs its own execution decision". c.7441359325 records
  linearity as a restricted model assumption. Both are quoted correctly.
- A2(ii): the plan takes no limit and makes reaching the question a stop. It does not decide the owner's
  definitions. (See N2 for a stale citation.)
- Reviewer algebra, exact:
  - the kernel of `(p,c) ↦ (r,ℓ)` on the 32-ring is the 2-dimensional staggered family `p = (a,b,a,b,…)`,
    `c = (b,a,…)`; rank 62;
  - the image constraints are `Σ_{j even}(r_j − ℓ_j) = Σ_{j odd}(r_j − ℓ_j) = 0`;
  - so the only uniform characteristic backgrounds are `r = ℓ = u` (16 ≡ 1 mod 3), and `(u,v)` with u ≠ v is not
    admitted;
  - a uniform state `(a,b)` is a period-3 orbit for a ≠ b.

  The plan's O-K / O-U expectations are therefore sound.

## Blocking findings

**B1. The seven-way rule is not fully decidable and not well ordered.**
- (a) UNDECIDED (rule 2) covers only S3 and S5, but rules 5–7 need S6 and S7. If S6 or S7 is incomplete, no rule
  applies correctly.
- (b) Rule 6 is a negative existence claim ("no fixed decoder … determines it"). As written it is the default
  whenever S7 does not exhibit a decoder. It must instead require a collision pair (two support points with
  equal record and pair values and unequal Φ) for every admissible pair set.
- (c) UNDECIDED precedes R-COUPLED, although R-COUPLED needs only S3. An unfinished S5 would then mask a decided
  R-COUPLED.
- (d) The quantifiers are inconsistent:
  - rule 4 quantifies over basis elements;
  - rule 5 quantifies over "every blind element", including silent ones;
  - rules 6–7 refer to an undefined "it".

  With several blind elements (there will be at least four; see B3), mixed outcomes have no label.
- (e) Rule 5 rests on "every O-V block tested", while C6 needs only "at least one block", chosen after the fact,
  with no fixed cuts or time window. One accidental zero would issue R-BLIND-OVER (finite → universal). It is
  also unstated whether the O-V edge flux is absolute (`F[O-V]`) or relative (`Φ[s; O-V]`).

**B2. "The O-U-blind subspace of 𝒮_w" is not well defined.**
- Blindness, `G(x + u·1) − G(u·1) = G(x) − G(0)`, is not invariant under adding coboundaries. For example,
  `δh = h(x₂) − h(x₁)` is blind only if h is constant (`h(y+u) − h(y)` would have to be constant, and summing it
  over the orbit forces zero).
- So an element of the quotient "modulo constants and coboundaries" has blind and non-blind representatives.
- The plan also fixes no flux convention for w = 2 windows, which straddle the cut. Which anchor's window is the
  crossing at `−6 | −5` changes every S5 number.

**B3. The 𝒜_C conditionality is reversed and vacuous. Part of S3 is already on `main`, and R-COUPLED is decidable now.**
- (a) Reviewer derivation (exact, both u = 1, 2):
  - w = 1 blind functions are constants (this is C3 / A3-T);
  - w = 2 blind functions are exactly `f(m_{j+1} − m_j)`. Iterating `G(x+u·1) − G(x) = c` three times gives
    3c = 0, so G is invariant under the diagonal shift.
  - For non-constant f these are non-trivial modulo constants and coboundaries, because a real coboundary
    `h(x₁+d) − h(x₁)` that is independent of x₁ forces h constant on ℤ/3.

  So the O-U-blind space has dimension 2 per mover (4 in all), R-COUPLED (rule 3) cannot fire, and
  H-COUPLED (O-U) and H-BLIND (O-K, O-λ) are already decided. The witness for H is x = −u:
  `n(0) − n(u) = −1 ≠ n(−u) − n(0) = 1`. The "either outcome constrains the count" yield argument (§2) is
  therefore wrong for S3 and S4. The open content is S5–S7.
- (b) This duplicates corpus results the plan lists as hits but does not engage:
  - A5-LINEAR-AFFINE §3.3.1 / §5 item 2 already states that a single site has no non-trivial configuration
    readout in 𝒜_C, and that the 𝒜_C diagonal readouts are functions of values modulo uniform constants. The
    offset-blind class is exactly the 𝒜_C-diagonal class.
  - A2-ii-iii-RESULT §1.4 and CRITERIA-REV1 item (b) already record that the domain-wall counter
    `1[y_n ≠ y_{n+1}]` passes on uniform states and has "no energetic content". The plan's blind elements are
    that counter and its signed variants on the movers.
- (c) Every O-U-blind element is a mover-difference function, so the "readout annotation" is always true. The rule
  "any R-BLIND-* label whose elements need such a readout is stated conditional on 𝒜_C" mislabels the logic.
  - 𝒜_C ⊆ 𝒜_abs, so a blind density is readable under the baseline interface, and its existence and its
    registration need no 𝒜_C condition.
  - What would need 𝒜_C is the reading that the observer's accessible exchange is restricted to offset-blind
    content, and S7's question of what the record can or cannot determine about u.
  - Under 𝒜_abs the record can in principle see the uniform background. That is where the conditionality
    belongs.

**B4. The claim "offset coupling arises only from the nonlinear readout map" is half right.**
- Correct: given linearity (a conditional model assumption, C2), `(s+B)' − B' = s'`. So any B-dependence of Φ
  comes from the readout G, not the dynamics.
- Incorrect or imprecise:
  - (i) The criterion is translation-covariance of G along the offset, `G(x+B) − G(B) = G(x) − G(0)`, not
    linearity. Nonlinearity is necessary but not sufficient: the blind elements `f(Δm)` are nonlinear.
  - (ii) Over F3 there is no non-constant real additive readout (the A3-T torsion argument). So "nonlinear" does
    not discriminate between readouts there.
  - (iii) In S7 the offset also enters through the *linear* record map: the holder pairs shift by B. For O-K,
    every density in 𝒮 is trivially blind, because it depends only on (r,ℓ), while the records still change.
  - (iv) The §2 "hidden assumption" is misframed. For translating fields, every local G is transported with flux
    G. Transport is a property of the dynamics. What depends on the readout is offset-sensitivity.
- Even over ℝ (S8), the blind quadratics `(m_{j+1} − m_j)²` are nonlinear.

## Non-blocking findings

- **N1. GR citations drift and one is wrong.**
  - At the stated base, §6.2 begins at GR:342. The representational/physical distinction is GR:356, and §8.3
    "Common offsets" is GR:582. The plan's :354, :364 and :579 are from an older `main`.
  - GR:364 (old) / :366 (base) is the ρ_QFT/ρ_classical identity. Wolpert [9] is not cited anywhere in the GR body.
  - Drop the Wolpert attribution to GR, or cite Wolpert's paper directly as the plan's own motivation.
- **N2.** The A2(ii) citation should add the later owner selection: C-every, fixed microscopic rule (#1783
  c.7443138984, item 4). Note also that O-U is exactly the C-some reading's Σ (uniform cycles). The plan must not
  let "uniform = vacuum / slowly varying" enter its interpretation. §8 already disclaims vacuum; keep it so.
- **N3.** C4 protects only against O-λ. O-K is equally trivial for every element of 𝒮. Extend it: blindness only to
  O-λ and/or O-K is not counted.
- **N4.** C3 is the same computation as S3 at w = 1 (it reproduces the claimed formula), so it is not an
  independent countercontrol. Add explicit planted controls:
  - H must fail O-U blindness at the stated witness;
  - a known diagonal-invariant w = 2 density must be found blind by S3's procedure;
  - a w = 2 non-invariant density, e.g. `n(m_j)n(m_{j+1})`, must be found coupled.
- **N5. Notation.** ℓ is used both for the left mover and for the lift `ℓ(·)` (S4, from VERDICT-S5). The plan's w
  (mover window) is not ENERGY-INV's w (sites of (u,v)), where one mover value is already w = 2: dimension
  `(q−1)·2/ord α = 4` at q = 3, "0 at w = 1". State the conversion so the "window width > 2" stop is unambiguous.
- **N6.** O-V should be defined in (p,c), as a restriction of `p = a, c = b` to a fixed V. Its (r,ℓ) edges then
  differ from a u-block at the two edge sites, which must be derived rather than assumed.

## Required changes (exact)

1. **Rule 2.** Replace it with: "UNDECIDED: the step that the first otherwise-applicable label needs (S3 for
   rule 3; S3 and S5 for rule 4; S6 for rule 5; S7 for rules 6–7) is not completed with proof within the cap; the
   gap is named." Move it after rule 3, or make it label-relative as stated.
2. **Rules 4–7.** Restate them on linear subspaces of the blind space 𝒲:
   - Sil: elements with equal relative flux across all reviewed preparations at the three fixed cuts;
   - Vnull: elements with zero O-V edge flux on every preregistered block;
   - Dec: elements whose S7 Φ is a fixed function of the declared record plus the minimal added pairs.

   Then:
   - R-BLIND-SILENT iff 𝒲 = Sil;
   - R-BLIND-OVER iff 𝒲 ≠ Sil and every element outside Sil lies in Vnull (𝒲 ⊆ Sil ∪ Vnull);
   - R-BLIND-READABLE iff Dec ⊄ Sil ∪ Vnull, stating the pairs;
   - R-BLIND-UNREADABLE otherwise. This needs an exhibited collision pair for each admissible added-pair set,
     else UNDECIDED.
3. **O-V.** Fix in the plan, before execution:
   - the O-V block(s) V, e.g. one stated interval containing −5;
   - its (p,c) definition and the offsets (a,b);
   - the cuts and the update steps at which edge flux is read;
   - whether the flux is absolute or relative.

   Make C6 test exactly those blocks.
4. **S3.** Define blindness on representatives. Fix a flux anchor convention for w-site windows, e.g. density
   `G(m_j, …, m_{j+w−1})` with crossing at cut `j+w−1 | j+w` for r (mirror for ℓ). A class counts as blind iff
   it has a blind representative. K-TRIV is applied to that representative.
5. **Prior results and yield.** Cite A5-LINEAR-AFFINE §3.3.1 / §5 item 2 and A2-ii-iii-RESULT §1.4 /
   CRITERIA-REV1 item (b) as prior results for S3: the blind class is the 𝒜_C-diagonal class, and it contains the
   domain-wall counter. Remove the claim that either S3 outcome is open. Make S3 and S4 a short re-derivation /
   replay. Restate the yield as S5–S7.
6. **Productivity test.** Exclude facts derivable directly from C3, A3-T or A5-LINEAR-AFFINE §3.3.1. H-COUPLED
   alone, or "blind elements are difference functions" alone, is CONFIRMING.
7. **Readout annotation.** Replace it with: "Existence and registration of blind elements are stated under 𝒜_abs.
   Any statement that the observer's accessible exchange is limited to offset-blind content, or that the record
   cannot determine u, is conditional on 𝒜_C (A5-LINEAR-AFFINE Q1). S7 states the determinable offset parameters
   under each."
8. **Coupling claim.** Replace the §2 sentence on the "nonlinear readout" with: "Under linearity of the ring rule
   (a conditional model assumption), the excitation dynamics superpose, so any offset dependence of a relative
   flux comes from the readout map. It occurs exactly when the readout is not translation-covariant along the
   offset, `G(x+B) − G(B) ≠ G(x) − G(0)`. Nonlinearity is necessary but not sufficient. In S7, offset dependence
   also enters through the linear record map." Restate the §2 "hidden assumption" accordingly: transport is
   dynamical, and offset-sensitivity is a property of the readout.
9. Apply N1–N6: correct the GR line numbers and the Wolpert attribution; add the #1783 c.7443138984 citation;
   extend C4 to O-K; add the N4 planted controls; resolve the ℓ and w notation; define O-V in (p,c).

No change is needed to the scope, stops, budget, deliverable placement or the no-premise / SEL statements.
