## Verdict: stands with corrections

Both class theorems, the local-gravity lemma and the density/response split are right. Two things must change. The "No" is stated more widely than it is proved. The item called "not decided" can be decided, and the answer is favourable.

## Required corrections

**1. Headline (§1).** Class P covers functions of which sites lie inside. The sentence says "every fixed local rule", and that is false.
- **Counterexample:** count the sites within Euclidean distance r of the surface. This is finite-range and translation-invariant, and uses only the lattice and the surface. By the tube formula its density is 2r/ε_lat³ for every normal. It also responds locally as δN = ηδA.

Replace the first two sentences of the answer with:
> "No, for every finite-range rule that reads only which lattice sites lie inside the surface, and for link counts with Σ|w(v)||v| < ∞ (proved). Yes, if the rule may use Euclidean distance to the surface: the number of sites within distance r has leading term 2rA/ε_lat³ for every smooth shape. That rule takes the area from the Euclidean metric and needs r as an extra input."

Add this rule under "Escapes". There, replace "so the lattice doesn't supply the area law" with "so the area comes from the Euclidean metric, not from the lattice sites alone".

**2. "A single nonlinear rule of infinite range is not decided" (§4).** It is decided: one exists.
- **Rule:** at each crossing link, take the largest ball in which the site pattern agrees with some half-space. Let n̂ be the normal of one such half-space. Give the link weight 1/(|n̂₁|+|n̂₂|+|n̂₃|).
- **Proof:** fix a radius ρ. For a smooth curved surface scaled up, the share of links whose ρ-ball pattern differs from that of the tangent half-space goes to 0. For the other links, n̂ is within O(1/ρ) of the true normal. The weights are bounded, so limsup |N/A − 1| ≤ O(1/ρ) for every ρ. Hence N/A → 1.

Replace with:
> "A single nonlinear rule of unbounded range can do it at leading order (proved for smooth curved surfaces scaled up). Its weights are chosen to reproduce Euclidean area; the lattice doesn't select them."

Also delete "That is a different rule for each size", or limit it to linear weights.

**3. "For this class the question left open at 120 is closed negatively" (§5).** This is too strong. Line 120 asks about the emergent description, not about site-pattern counts. Replace with:
> "No count in classes P and W supplies an orientation-independent density. Whether the emergent description carries one (120) stays open."

**4. ħ row of the table.** "Its density isn't needed" is true of the slope, but not of the formula cited. Line 166 uses ε² = A/N (114). Replace with:
> "The slope σ dN/dA fixes ħ. The formula at 166, with ε² = A/N, also needs dN/dA = N/A."

In the next row, write "equal σ dN/dA".

**5. "The local argument also needs a response that such counts lack" (§4).** Limit this to class P and convergent class W. The distance count has the response.

## Optional points

- Define δ as (max−min)/(max+min).
- "Not proved optimal" is too weak numerically. A minimax linear programme gives the same δ values. Non-negative weights reach the same optimum, so negative weights aren't needed.
- In the P theorem, say that the step from planes to curved surfaces is at leading order.
- *GR* already denies the patch-by-patch relation (176) and already says that the definition doesn't fix the response (114, 172). The first two "may not say" items confirm its text; they don't correct it.

## What may be reported

- **Proved:** both class theorems; the floor tan²(π/4N); zero leading local response where η is linear; the finite-values lemma, given its premises; the factor 1/(4λ), within the return's model n(A); the two positive rules above.
- **Computed:** the δ table; Gaussian scaling; spheroid ratios; bump tests.
- **Argued:** the table of conclusions; the black-hole case, which needs a round section in the lattice slice.
- **Imported:** injectivity of the cosine transform; the first law; flat Painlevé slices.
- **Assumed:** H-count, H-slope, and that the active count follows the area.
- **Open:** rotating or moving holes; what *GR* actually counts.

## What I repeated

- **Class P:** rederived. The return's script gives ratio 1.00002; small bump ΔA = 40.7 with no change in either count; large bump 4134 and 4941.
- **Class W, the floor, the |v|⁻⁴ logarithm and the 1.6 ratio:** rederived by hand.
- **Weights:** linear programme gives 0.26795, 0.07621, 0.04461, 0.01391, 0.00244. All agree.
- **Gaussian:** 0.043, 0.0099, 0.0024, 0.0006. Same scaling; I used other normals.
- **Record's 0.3:** confirmed by the shadow areas, 1.8π/6π.
- **Spheroid, axis ratio 0.5, along (001), (111), (125):** links/(1.5A) = 0.967, 1.025, 0.991. The distance count with r = 0.5, 1, 2 stays between 0.9995 and 1.0013 of 2rA. This control could have failed.
- **Gravity lemma:** checked. Multiplication by 1/η preserves a nine-dimensional space, so a continuous η is constant. It needs arbitrary T.
- **Line references:** the ones I checked support what they are cited for. The premises listed as "not in the passages" are indeed absent.
- **Not run:** the infinite-range rule. I only proved it.

## Exposure

- **Before the return:** I knew only the general programme, not this question or its answer.
- **My expectation, after TASK.md and TEXT.md:** link and finite-pattern counts fail; Euclidean-distance counts succeed; longer range improves the approximation; a fixed set gives no response. The return missed the second point.
