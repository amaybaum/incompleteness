# A5-FEAS (#1049): stage S4, step C3 checkpoint (Q-C, paper only)

**Standing: execution of the frozen plan, stage S4, step C3. Model-written; not reviewed (the result review is S6).** C3 is run because C2 returned COMMON-PROPERTY-SUPPORTED (CHECKPOINT-S4-C2 §3).
- It is bounded and paper-only (owner OQ-5). No computation was run.
- A broader SUBSTATE-NL investigation stays deferred.
- Per the frozen plan, C3 "decides nothing about C1 or C2". Uncountability is treated as a separate ingredient.
- Nothing is adopted, and nothing is credited toward O3.

**The finite statement under test** (C2, §A.31-qualified). On R_q:
- the property Π (non-preservation of digit levels, with multi-step transfer) co-occurs with EL (a leading-order NL5 description under B-H, flagged MS3);
- it also co-occurs with SL (confined structures for t ≤ 6, radius 2);
- the matched linear control has neither.

The co-occurrence tracks R_q, not Π: X-NL and S1 have Π without either phenomenon.

**Question (frozen C3).** Does this finite statement extend to the inverse limit, the profinite substate space lim ℤ/2ⁿ = ℤ₂ at each site?

## 1. Argument

**Step 1. A family with Π is not a projective system [EA].**
- A dynamics on the inverse limit, obtained as the limit of finite members φ_n, requires compatibility: π_{n,m} ∘ φ_n = φ_m ∘ π_{n,m} for m < n. Here π is reduction mod 2^m.
- Compatibility of a site map with every reduction is equivalent to the site map preserving the digit levels, which is the 1-Lipschitz property for the 2-adic metric (audit §4.2, [EA], independently reviewed).
- Π is precisely the failure of that property (C1 (i): R_q, X-NL and S1 fail at every level tested; for R_q, at every level and every q = 2ⁿ by W1).
- Hence the R_q family, and every member with Π, defines no dynamics on ℤ₂^Λ as a limit of its finite members.
- The same holds for X-NL and S1.

**Step 2. R_q's family has an archimedean limit, not a profinite one [P].**
- About the background c = q/2, for deviations small against q, R_q's deviation dynamics is exactly the integer rule y(t + 1) = ⌊(Σ_nn y(t) + 1)/3⌋ − y(t − 1) (UNIV-1 Lemma 2.1; A5-PHYS §5.4; S3's exhaustive identity check).
- The window of validity grows with q. As q → ∞, the deviation dynamics converges, on every fixed finite region and time horizon, to this integer rule RZ on ℤ^Λ.
- EL is a statement about small archimedean amplitudes: (L0) to (L3) read magnitudes through representatives.
- SL, as tested, concerns small deviations about the same background.
- So the finite statement extends, as far as it extends at all, to the archimedean integer limit, not to the profinite limit.

**Step 3. EL has no counterpart on ℤ₂ [EA].**
- The bridge readings B-H and B-LW measure the size of a deviation by its magnitude on representatives.
- On ℤ₂ a deviation is small when it is highly divisible by 2. A deep-digit change is 2-adically small but archimedeanly large, of order 2^m.
- The two notions of "small" are incompatible on ℤ, so (L0) to (L3) have no 2-adic reading.
- EL is therefore undefined, not false, for a dynamics on ℤ₂^Λ.
- SL, a support statement, is defined in any limit, but R_q's instance concerns the archimedean regime.

**Step 4. Uncountability is not an ingredient of the finite statement.**
- The extension that exists (RZ, Step 2) has a countable alphabet, ℤ, at each site.
- The profinite limit, which is uncountable at each site, admits no limit of the R_q family (Step 1).
- The finite statement neither uses nor supplies an uncountable substate space.

## 2. C3 result

| Question | Result | Layer |
|-|-|-|
| Does the C2 co-occurrence extend to the profinite inverse limit, as a limit of the same family? | **No.** A family with Π is not a projective system (Step 1). | [EA] |
| Does it extend to some limit? | It extends, at most, to the archimedean integer limit RZ, where EL and SL are statements about small amplitudes (Step 2). | [P] |
| Does a continuous, non-compatible map on the profinite limit carry both an amplitude-type linear regime and cross-level coupling? | **Open.** No such map is on record. EL is undefined on ℤ₂ under the present bridge readings (Step 3), so the question would first need a 2-adic notion of leading-order linearity. | — |
| Role of uncountability | none in the finite statement (Step 4) | [P] |

**§A.31.**
- *Favourable reading:* "the co-occurrence extends to the recursive limit". It does not, for the profinite limit (Step 1).
- *Unfavourable reading:* "cross-level coupling is impossible in the recursive limit". That is not shown either:
  - non-compatible continuous maps on ℤ₂ exist and couple levels (the B2 and FIXED-SCALE-1 type, on `main`);
  - only their combination with EL is undefined.
- Neither reading is adopted.

## 3. Candidate observation for recursive-substate research (a candidate only)

The corpus uses two notions of "deeper level":
- digit depth, which is profinite (the substate programme's inverse limits, NATIVE-PADIC-1);
- amplitude scale, which is archimedean (the bridge readings, EL).

R_q's coupling of levels arises from a threshold acting on archimedean magnitude, which mixes digits. This suggests, as a candidate only, that cross-level coupling of the R_q kind is a coupling between digit levels induced by amplitude structure, rather than a property of a profinite tower. A recursive-substate model that sought both cross-level coupling and effective linearity would have to state which notion of level it uses. No such model is proposed here.

## 4. Record

No computation was run. The inputs are:
- the audit's §4.2 [EA];
- UNIV-1 Lemma 2.1 and A5-PHYS §5.4, on `main`;
- S3's identity check;
- the C1 and C2 results;
- the B2 and FIXED-SCALE-1 records on `main`.
