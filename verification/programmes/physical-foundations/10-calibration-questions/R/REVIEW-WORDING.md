# Review

**Verdict: accept after the required corrections.** The central results hold, but four passages say more than their support or omit a needed condition.

## What I checked
- **Exchange argument:** correct. Expanding the commutator to first order in g gives (h_m−h_n)W_mn=0 on resonance. A transfer of ω then gives (a_L−a_P)ω=0.
- **Finite-range counts:** correct for functions of which sites lie inside. The density is a sum of widths **n**·(v−v′), which is linear while the order of the **n**·v is fixed.
- **Weighted links:** correct. Summability makes the measure finite, and injectivity then excludes a nonzero constant.
- **Slope formula:** the coefficient 1/144 and the units are right. I re-derived it for the full field and for one chiral half with transport term v∂ₓ, and confirmed the algebra symbolically.
- **First-order shift aκ/4:** consistent with my hand estimate, a mixing amplitude of aκ/8 entering twice.
- **(FVB):** every bijective update satisfies it. Saying so assumes nothing.

I didn't rerun the de Sitter numerics or open [62] and [63].

## Required

**R1. Changes 5, 6 and 14: the class of counts is missing.** GR 120 itself says that counting sites within a fixed Euclidean distance follows the area of a curved surface. That count also has finite range, so the short statements are too broad.

- GR 120, replace "No fixed count of finite range removes this dependence." with:
  > No nonzero count of finite range that reads only which lattice sites lie inside the surface removes this dependence.
- GR 176, replace "No fixed count of finite range supplies the first (§3.1)." with:
  > No count of finite range that reads only which lattice sites lie inside the surface supplies the first (§3.1).
- Ch. 7, line 59, replace "No fixed count of finite range has the same density for every orientation; on a sphere in the lattice frame every such count follows the area [GR §3.1]." with:
  > No nonzero count of finite range that reads only which lattice sites lie inside the surface has the same density for every orientation; on a sphere in the lattice frame every such count is proportional to the area at leading order [GR §3.1].

**R2. Change 6: the deformation needs a condition.** The count is unchanged only while all normals stay in one cone of linearity. In my link-count test a small bump left the count at 1.500, but a large one raised it to 2.352. The area also need not change. Replace "Where the density of such a count is linear in $\mathbf n$, a deformation of the patch that keeps its boundary changes the area but not the count, at leading order." with:
> If the density of such a count is linear in $\mathbf n$ on an open cone, a deformation of the patch that keeps its boundary and keeps all normals in that cone can change the area but does not change the count, at leading order.

**R3. Change 9: the operator ordering is missing.** With the symmetric ordering (vp+pv)/2, the shift for one chiral half is 7/4 of the stated formula. Replace "For one chiral half on a flow exactly linear in $x$," with:
> For one chiral half, $(\partial_t+v\,\partial_x)\phi=-i\,\Omega(-i\partial_x)\phi$, on a flow exactly linear in $x$,

**R4. Changes 8 and 9 disagree.** Line 674 first says that the estimate holds under H-Hawking. It later says that (ii) and (iii) don't specify the entry state, and that one such state gives a first-order shift. Replace "This is an estimate, not a bound, and it holds under named conditions, not universally — call them **H-Hawking**:" with:
> This is an estimate, not a bound. It presumes that modes enter at the cutoff in an adiabatic state, and it holds under named conditions, not universally — call them **H-Hawking**:

This states a condition of the estimate and leaves H-Hawking unchanged.

## Optional
- **O1, GR 104:** define the symbols. After "$gX+O(g^2)$" add: ", where $W$ is the coupling, $X$ the first-order part of the energy, and the states are common eigenstates of $\Omega_P$ and $\Omega_L$".
- **O2, GR 104:** the argument links one probe to one kind of matter. "An exchange process with each kind of matter would be sufficient for it" is more exact.
- **O3, GR 120:** add that the count is zero where all or none of the sites in range lie inside. Otherwise it has no density per area.
- **O4, GR 674:** say that $a$ is the lattice spacing, since $a_*$, $a_P$ and $a_L$ are action scales.
- **O5, GR 674:** write "is found numerically to shift the slope". The evidence says that no one else had checked this computation.
- **O6, SM 178:** "giving corrections of order" could read "giving estimated corrections of order", to match lines 156 and 174.

## Prohibited effects
I found no adopted premise, changed prediction or settled substratum question. Bijectivity appears only as a sufficient condition for (FVB). The overstatements in R1–R4 are the only strengthening beyond the evidence. Apart from R1 and R4, the passages agree, and the register is neutral.

## Exposure
Beforehand I knew only the repository name, the account owner's name and BRIEF.md. I recalled no assessment of this work. I noted the doubts behind R1–R3 before opening EVIDENCE.md and REVIEWS.md.

**Accept after the required corrections.**
