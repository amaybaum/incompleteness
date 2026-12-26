# Branch A: proofs
One author, not yet reviewed. No novelty claimed. Recorded results are marked by file name.

**Setting.** Net Z^d (a finite torus works the same way). Micro states: ALL s in the product of the cell alphabets, posit (viii). 0 is a chosen calm state, the same in every cell.
- A quantity is *located* at v with range r if it depends only on cells within r of v. (Finite memory of a local law adds "speed × memory" to r, if the law can be run back; otherwise count the window's start state. So finite memory is included.)
- B is a cube of side L. "Shell" is a set of cells read at the surface; it lies at distance > r from the deep part of B. E_B(s) = Σ_{v in B} e_v(s).
- *Finite disturbance:* a state that differs from 0 in finitely many cells.

## P0. Free planting (one line, used everywhere)
Pick cells v_1..v_n further than 2r apart and any states s_1..s_n. There is a state that equals s_i within r of v_i and equals 0 elsewhere. So located quantities at the v_i take all their combinations. This is only (viii).

## P1. Exact condition for reading a located density at the surface
Let e be located, e_v(0) = 0, with values in any abelian group. Equivalent:
(a) for every cube B the total E_B is, for all states, a function of the cells within 2r of the surface of B;
(b) every finite disturbance has total Σ_v e_v = 0.
*(a) ⇒ (b).* Let s be a finite disturbance. Take B so large that the shell and the outside look like 0. Then E_B(s) = E_B(0) = 0, and e = 0 outside B.
*(b) ⇒ (a).* Given s and B, let s^B be s inside B and 0 outside. This is a finite disturbance, so Σ_v e_v(s^B) = 0. For v in B at depth > r, e_v(s^B) = e_v(s). So the deep part of E_B(s) equals minus the sum of e_v(s^B) over v within r of the surface, on either side. That sum depends only on cells of B within 2r of the surface. Add the near-surface terms of E_B, which depend on cells within 2r too. ∎
*Reading:* on free cells the readable densities are exactly those of which no finite body carries a net amount. Conservation is not used.

**P1+ (positivity).** If in addition the values are real or whole numbers and e_v ≥ 0 = e_v(0), then e = 0 on every state.
*Proof.* Let e_v(s) > 0. Take t = s within r of v, 0 elsewhere. Then the total of t is ≥ e_v(t) = e_v(s) > 0, against (b). ∎
Lean (`A.lean`): `positive_readable_constant`. It is stronger: any index set, any region, any set of cells read, no translation symmetry; one region around each v is enough.

**P1++ (no local positivity).** Under (a), no finite disturbance of 0 has any net energy, positive or not. So no body made in calm surroundings carries energy.

**Near counterexamples.**
- *Drop positivity:* h = one free whole number per link, e = div h (net outflow). (a) holds; e isn't constant. Lean `signed_control` in one dimension.
- *Drop "0 attains the least value everywhere":* one bit σ per cell on a line, e_x = 1 + σ_{x+1} − σ_x ≥ 0. Then E_B = |B| + boundary. e varies and is ≥ 0, but every body carries net zero above the background.
- *Drop "true sum":* h in Z/q, e_v = div h mod q written as 0..q−1. For all states E_B mod q is the flux mod q. The true sum is not readable (P1+).
- *Drop the product:* the kept classes of energy-proofs.md P1, P2.
- *Drop "located":* P3.

**Any quantity, also non-additive.** If M(s) = F(cells of the shell) for all product states, M does not depend on any other cell. So no quantity "of the interior" can be read. (One line. It covers a total mass that isn't a sum.)

## P2. Error version
Let e be located with range r, e ≥ 0 = e(0). Suppose some state gives e_v ≥ ε > 0, at each v of a set of n places in the deep part of B that are more than 2r apart (with translation symmetry n is about (L/(2r+1))^d).
**Claim.** If two states with equal shell always have |E_B(s) − E_B(s')| ≤ δ, then δ ≥ nε. So every estimate from the shell is wrong by at least nε/2 on some state: volume, not surface.
*Proof.* Plant all n lumps (P0). The shell is calm; E_B ≥ nε, against E_B(0) = 0. ∎ Lean: `planted_le_error`, `excess_le_error`.
*Shell history.* If influence travels ≤ c cells a tick, the history of the shell over T ticks depends only on cells within cT. The same claim holds with the deep part shrunk by cT. (Exact case recorded: energy-proofs.md P5iii. Also for irreversible laws.) Watching for T < L/(2c) − const leaves a volume error of the remaining core.

## P3. Non-located definitions
**P3a (how long the tails must be).** h_l is ANY function of the state. Let a(ρ) bound the change of h_l when only cells further than ρ from l are changed. Let |E_B − Σ_{l in ∂B} ±h_l| ≤ δ for all states. Let e ≥ 0 = e(0), and let e_v change by at most η(r) when only cells further than r from v are changed. Let some e_v(s) ≥ ε. With v in the middle, R its distance to the surface:
 ε ≤ η(r) + |∂B|·a(R−r) + 2δ.
*Proof.* t = s within r of v, 0 elsewhere. E_B(t) ≥ e_v(t) ≥ ε − η(r). E_B(0) = 0. The flux differs between t and 0 by at most |∂B| a(R−r). ∎
So a(R) ≥ const/R^{d−1}: **the inverse-square tail in d = 3.** Exponentially weak tails are excluded as well as finite range. The power is reached for finite disturbances by the net Coulomb field h = −grad(G∗e), d ≥ 3 (published).
**P3b (bounded registers).** Let |h_l| ≤ K, defined in any way: long range, whole history, anything. Let E_B = signed sum of h over ∂B, for all states, up to δ. Then nε ≤ 2dK·L^{d−1} + δ. With n = ⌊L'/(2r+1)⌋^d (L' side of the deep part) this fails for L larger than about 2dK(2r+1)^d/ε.
*Proof.* Plant n lumps. ∎ Lean: `bounded_flux_no_volume` (A2.lean). So with finite alphabets and all states, a flux law for positive energy fails *whatever* the definition of h. (The F1 class of the records has E_B ≤ K·(surface links): exactly the states it removes.)
**P3c (renaming).** Let h = H(s) be a non-located function. If the h's are to be things one finds at their places, the free states are the pairs (s,h), and "h = H(s)" picks a subset of them. An identity in s alone is then a restricted class in (s,h). If they are not found at their places, nobody at the surface has them: by P1+ the shell cells tell nothing. So this is a new name for the restriction, not an origin.
**P3d (accumulated flow).** e kept with located current j; h_l(t) = sum of j_l since t0. Then E_B(t) = E_B(t0) − net h, for all states, any such law. E_B(t0) is a free volume quantity (P2). Only if every finite state empties B in the far past does "inflow since −∞" equal E_B(t); one resting body refutes it. (Counterpart of energy-proofs.md P5iv.)

## P4. Counting states (S) and calm
**P4a.** Let y be located, range r, translation symmetric, not constant. With all cells outside the deep part of B fixed, y takes at least 2^n different patterns inside B, n ≈ (L/(2r+1))^d. *Proof.* y_v has two values, on s and s', say. If changing only cells within r of v can give both values with calm far surroundings: plant s or s' at each of n places (P0). It can, since y_v sees only those cells. ∎
So: volume, or a constant. **P4b.** Always #patterns of y in B ≤ Π(alphabets of the cells that feed B). So for finite cells an area law for all states holds as soon as only ~area many micro cells feed the region. Conversely, by P4a, not for located y in cells of the same net.
**P4c (calm).** The same planting puts any located disturbance at n places. "Few disturbances" is never an identity.

## P5. Emergent places that aren't micro cells
**Condition R:** in every state the derived values in B are determined by the derived values on the shell of B.
*R gives:* every quantity in B is readable at the surface (E, and everything else), and #patterns ≤ (alphabet)^{shell size} (S).
*Example.* Micro net Z², any law φ of range 1, all states allowed. Derived picture on Z²×{0,1,2,…}: Y_t(x,z) = value of cell x at tick t−z. In a box the values are fixed by the oldest face and the side faces, since the law fills in the rest. So R holds, all micro states allowed; φ may be any interacting law.
*Price.* (i) Derived sites aren't a product; the net isn't the cubic net of (viii), (x). (ii) All motion in z is a rigid shift. (iii) *R excludes local action:* a change of derived values inside B only, with the shell unchanged, is impossible (one line). So no contact between two bodies inside B that leaves every enclosing surface alone. (iv) R is the statement "all is written on the surface": it contains S and more than E.

## P6. Light as an identity
D_i f(n) = f(n+e_i) − f(n), D̄_i f(n) = f(n) − f(n−e_i), Δ = Σ_i D̄_iD_i = (sum over six neighbours) − 6. All commute. curl_f, div_f, grad_f use D; curl_b, div_b, grad_b use D̄. Then div_b curl_b = 0, div_f curl_f = 0, curl_b grad_b = 0, curl_f curl_b w = grad_b div_f w − Δw.
**Micro law.** Three numbers w = (w_1,w_2,w_3) per cell, in Z/q with q not divisible by 3, or real: the selected form (xiii),
 w(t+1) = α Σ_{six neighbours} w(t) − w(t−1), α = 1/3 (inverse of 3 mod q). So w(t+1) − 2w(t) + w(t−1) = αΔw(t).
**Derived fields.** G(t) = curl_b w(t); B(t) = curl_f G(t); E(t) = −[G(t+1) − G(t)]. Located, range ≤ 2, from two slices (range 3 with w(t+1) written out).
**Claim.** For ALL starts: div_b E = 0; div_f B = 0; B(t+1) − B(t) = −curl_f E(t); E(t) − E(t−1) = α curl_b B(t).
*Proof.* The first three are identities. Fourth: E(t) − E(t−1) = −curl_b αΔw = α curl_b(curl_f curl_b w − grad_b div_f w) = α curl_b B. ∎
*Two waves.* For wave vector k put D̄_i → d_i = 1 − e^{−ik_i}. curl_b w has values in a plane (dimension 2) for every k ≠ 0. The third micro wave, w = grad_b χ, gives G = 0. Micro: 3 numbers per cell and slice; distinguishable: 2 per wave vector and slice. Real values: 2cos ω = (2/3)Σcos k_i, speed 1/√3 at long waves; bounded for each k except double roots at k = 0 (there G = 0) and k = (π,π,π).
*Blemish.* Near k = (π,π,π) there is a copy of the massless branch, alternating in time. Its two polarisations are perpendicular to about (1,1,1), not to the direction of travel. It comes from the two nets that never meet (links.md, section 3).
*Other α:* an extra term −(6α−2)G appears on the right of the fourth equation: massive. Divergences stay zero.

**P6b (which interactions keep it).** Let w(t+1) = αΣw(t) − w(t−1) + N, with N any function of G(t), G(t−1) and of other cells m, and let m's update read w only through G. Then (G, m) evolves by itself, div G = 0 always, and the part grad_b χ of w is never noticed.
*Proof.* Apply curl_b: G(t+1) = αΣG(t) − G(t−1) + curl_b N. ∎ Matter then enters only through curl_b N, whose divergence is zero: the current is a pure magnetisation; **no net electric charge exists.** The third identity still holds; the fourth gets a source.
*div G = 0 itself holds under ANY rule for w.* What can fail is closure: rounding each component, or a term w², makes the hidden part act on G (chk.py: 20 of 20 tests each).

## P7. Law P: moving charges with Gauss's law as an identity
Free whole numbers E, A on each link of the cubic net; all values allowed. ρ := div_b E. F = curl_f A. One tick:
1. E ← E + curl_b g(F), g any function; 2. A ← A + E; 3. link by link in a fixed order (direction; even, odd): if a chosen condition on F at a square beside the link (n → m) holds, E_link ← E_link + ρ(m) − ρ(n).
*Step 3* gives ρ(n) ← ρ(m) and ρ(m) ← ρ(n), all else unchanged. It is its own inverse: ρ(m) − ρ(n) changes sign. F is not touched by step 3. Steps 1, 2 are shears. So the law is local and one-to-one on ALL states. ρ is only rearranged; flux through ∂B = Σ_B ρ in every state, by definition of ρ.
*Two-way:* F steers the charges; a hop changes E, and then A. A enters only through F, so A → A + grad χ (fixed in time) is a symmetry. Without hops the long part of E is a frozen background, and the long part of A drifts unseen; with g linear the rest is two transverse waves.
*Signs:* charges of both signs occur everywhere. "ρ ≥ 0" is a restriction (P1+).
**Floor.** Let e_v = |ρ_v| + m_v, m ≥ 0 located, arbitrary. Then |flux through ∂B| ≤ E_B in every state. Equal only if B holds one sign and m = 0. Σ|ρ| is kept by law P. *This is a kept positive count; nothing makes it the generator of motion.*

## P8. K
A state-by-state identity can't say "only one of f, g is known": in each state both have values, and knowing is a property of a class of states of object and device.
*Refutation as an automatic consequence:* let f, g be located at an object, let all device states be allowed (so also two blank cells), and let the contacts include d ← d + f and d ← d + g (one-to-one, local). Then both are recorded. Needed for K: a shorter list of contacts AND a restricted preparation (recorded: links.md T4, common.md section 2).
What an identity does give: a part that is *never* readable (P6b: grad_b χ). That is "never", not "one or the other" (same type as common.md, section 1 item 4).

## Check
`chk.py`, 0.24 CPU s, exact whole numbers, 4³ torus, free random starts, q = 5, 7, 11. P6: 0 failures in 378 tests; α = 1 fails the massless equation 54 of 54. P6b: 0 of 20 for two allowed laws, 20 of 20 for two forbidden ones. P7: 813 charge moves, flux and exact reversal without error, both directions of influence seen.
