# Critic K2 on direction 3
Program: `e1.py`, 0.4 s. The proofs are mostly right. Two headlines say too much: "one η" is assumed in another form, and #1309 is not absorbed by #1068.

## 1. One temperature, one η

**2(i), no first law: CORRECT, but nearly empty.** With energy as the only label there is one settled state per energy. S(E) and A(E) are then functions of one variable, so "one number" is automatic. The number may still change with E: this gives neither S = ηA nor one η.
*Missing hypotheses:* the hidden part has fully settled at even weight, and no energy is trapped locally. Two separate horizons (hole and cosmological) have two temperatures, so they fall outside.

**2(ii): an identity.** Both sides use dS = βdE. The proof compares areas *before* settling but entropies *after* it. State that S is the settled value.

**2(iii): CORRECT, with conditions.** S = f(A) holds locally. A global statement needs connected sets of equal area. A hidden premise: the potentials Φ in the first law must equal the statistical ones. That is what "slow work keeps S" means.

**2(iv): CORRECT but circular.** Given (iii), β = f′(A)/(Kκ). So

> temperature depends on κ alone **if and only if** S = ηA + constant.

The premise is equivalent to the conclusion; the packet requires this to be said. Check on charged holes: S = aA + bA² satisfies the first law and the slow-work clause exactly, but its temperature isn't a function of κ alone (`e1.py`).

*Is it the Unruh or Hawking input?* The clause is weaker: no ħ and no formula, only "κ alone". But the version used for OI, β = 2πc/(κa\*) with one a\*, is the thermal period (F4/F5) plus a universal action (F8 in kind). It isn't independent.

*Consequence for H-count:* "the constant density needn't be a separate assumption" must be changed. *GR* line 42 *derives* one ħ for all horizons from a common density. D3 assumes one a\* and derives the density. This is an **exchange of assumptions, not a saving**.

*Exceptional cases:* uncharged or pure de Sitter families (one label); κ = 0; places where A and κ aren't independent (Q = 0). One η holds per *connected* family only. A black hole and de Sitter need a connecting family.

## 2. Silent entropy

**Theorem 1: CORRECT**, elementary, for finite reversible laws. The first part is stream E's claim 1. Frozen bits on all links drop out exactly.

**"Entropy that grows with a moving boundary can't be silent": CORRECT** when the extra states sit above each full state and the total is finite. Finiteness is a restriction OI has retired (F9). State it.

**Table against `GR.md`:**

| Line | D3 | My verdict |
|---|---|---|
| 58, 94, 166: temperature, ħ | slope | right |
| 326: ε/√σ = 2l_p | slope | right for this *combination* only |
| 120: ε_lat = √(6σ) l_p | **missing** | needs *every* crossing link to respond with σ. Slope alone gives no lattice spacing |
| 336: 1/4 | slope and amount | right to split them |
| 644 (U2) | whole amount | right |
| 50, 686: 10¹²² (C3, S1) | whole amount | **wrong kind.** This is memory capacity. Frozen bits that never act back enlarge the whole amount and give no memory. It needs *active* capacity; neither slope nor amount proves it |
| 444–446: E_s = S·T, ρ_s = ρ_crit | **missing** | uses the whole amount. A silent constant would change ρ_s |
| A.6, Page curve | whole amounts | A.6 is an inequality for any sectors; only identifying it with horizon entropy needs amounts. The Page curve needs the *mixing* dimensions |
| 720–722: equipartition | neither | right |

**Consequence:** ħ and the slope form of 1/4 survive a silent layer. The amount S = A/4, ε_lat and line 444 don't follow from rates. Nothing published is refuted: *GR* line 58 already allows an energy-independent constant.

## 3. Obstruction for held shapes (Theorem 3)

**The core is CORRECT:** no translation-invariant boundary term of finite range follows A_g, for any constant metric. My check: a linear density gives the same flux through any two patches with one edge. The area changes at order R², because H_g ≠ 0. The fast-fading version rests on D/P3–P4, which I only read.

**But the entropy statement is almost self-defeating.** It asks S_U(U) + s_b(X) = ηA_g(X) for *all* U. So S_U must be constant, and the interior has no temperature at all. Any interior with a temperature violates this without geometry.

*Changed statement:* "Let s_b (or E_b) be a boundary term of the stated class. Then s_b = ηA_g + constant + o(R²) for all smooth convex shapes forces η = 0." Drop U.

*Novelty:* the step from the Euclidean metric to any constant one is small, but useful. Not covered: metrics that depend on the state or position. That is GR's own case.

The cube, corner value (−0.634 L²) and l = 2 formula are CORRECT. The capacity run is too noisy to show the 1/a rule, but doesn't contradict it. "Links differ by 6% at every large size" is the limit; the run itself gives −10%, −1%, −5%, −7%.

## 4. General relativity
**Mostly fair.** The correction on bumps is right and important: every cut of a stationary horizon has the same area. The boosted hole and the Gauss–Bonnet constant are right too.
**One mismatch:** in GR, energy and outside field fix the area. U can't vary at fixed shape and area. So Theorem 3 doesn't test GR. It tests fixed-space boundary terms.

## 5. Does #1309 reduce to #1068?
**Only for global, settled horizons, and only with the κ clause added.** A first law alone gives S = f(A).

What remains of #1309:
1. **Local patches.** Jacobson's argument needs dS = ηdA for small, *unsettled* patches in every direction (*GR* 176). Theorem 2 treats one closed settled boundary and doesn't reach this.
2. **The carriers.** A supplied first law with smooth area and σ per crossing link contradict each other for flattened horizons (1.448 against 1.537 per area). *GR* 120 and 176 stay limited to spheres.
3. **Amounts** and the lattice spacing.
4. **The area itself:** which area do signals measure?

*Suggested sentence:* "For settled horizons the direction question becomes the question whether first law and temperature use the same smooth area. For local patches it stays open."

The next question it recommends is good.

## Importance
Moderate. The split between slope and amount is clean and useful. Theorem 2 organises known thermodynamics; it isn't a new origin of S ∝ A.

## Required changes
1. State the equivalence in 2(iv); withdraw "needn't be a separate assumption".
2. Restrict the #1309 claim to settled horizons.
3. Correct C3/S1; add lines 120 and 444.
4. Restate Theorem 3 without U.
