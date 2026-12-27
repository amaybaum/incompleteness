# A: proofs (one author, no critic yet; no novelty claimed; own unless marked)
Setting. Finite set of N cells in Z^d, at most q states a cell, H = sum of terms of range r, bounded, values in steps of δ, lowest value 0. Ω(E) = number of configurations with H = E, s = ln Ω. "All states allowed" = no hard rule. ln natural. b = slope of s. A ledge of the counted system may be fixed ("pinned").

## P1. The exact dividing line: local descents
A *k-descent* from x: change at most k cells in at most m clusters of fixed size so that H drops by exactly δ. M = number of ways to do or undo such a change ≤ C·N^m·q^k (C depends on k, m, the cluster size).
**Theorem 1.** Let f be the share of the states of energy E+δ that have a k-descent. If f>0,
 s(E+δ) − s(E) ≤ ln M + ln(1/f), that is f ≤ M·exp(−[s(E+δ)−s(E)]).
*Proof.* Choose one descent per state that has one. Each state of energy E is hit at most M times. So fΩ(E+δ) ≤ MΩ(E). ∎ (Lean `descent_bound` in D.lean: f: X→Y, no y hit more than M times ⇒ |X| ≤ M|Y|.)
**Corollaries.** (a) Every state has a descent (f = 1): step slope ≤ m ln N + k ln q + const. (b) If one step is worth bδ ≫ m ln N + k ln q, nearly no state of the shell can hand over δ by a change of k cells. (c) Take descents along connected sets of ≤ n cells instead: M ≤ N·C_d^n·q^n. So if every state has such a descent, bδ ≤ ln N + n(ln q + ln C_d): the rearrangement behind one step must involve n ≥ (bδ − ln N)/(ln q + ln C_d) cells. For b ~ R and fixed δ this is a line, n ~ R.
*Classes with f = 1:* cells with energies 0,1,..,k each; energy = number of contents that can be removed one by one; group flux (P5). *Not:* conserved lines, two phases.
**Average slope, no hypothesis.** [s(E)−s(E₀)]/(E−E₀) ≤ N ln q/(E−E₀). So a slope ~R on N ~ R² cells needs E−E₀ ≤ const·R. If H is a sum of non-negative terms with least non-zero value δ, only ~R of the ~R² cells carry energy: a share ~1/R.

## P2. Counterexample "chains": slope ∝ length, all states allowed, concave
Cells A or B₁..B_g (q = g+1). Straight chain of L cells, A pinned beyond both ends, energy J per A|B neighbour pair along the chain. N_c chains side by side, no coupling between them. Step δ = 2J.
One chain: Ω₁(0) = 1, Ω₁(δ) = Σ_{l=1..L}(L−l+1)g^l ≥ g^L. **One step unlocks L ln g: a bounded system, fixed step, every state allowed, range 1.**
Many chains: Ω(nδ) ≥ binom(N_c,n) g^{nL}. Upper bound: a configuration with n intervals of B is fixed by 2n wall places and labels, so for g ≥ 2 and n ≤ N_c, Ω ≤ binom(N_c(L+1),2n) g^{nL}. Hence s = n L ln g + O(n ln(N_c L/n)): linear in E, slope L ln g/(2J) + O(ln).
*Concave:* one chain is a sum over L cells with n = 0..⌈L/2⌉ intervals; checked exactly (whole numbers) that Ω(n)² ≥ Ω(n−1)Ω(n+1) for L = N_c = 8, 16, 32, g = 2, n ≤ L+1 *(computed, not proved in general)*.
Numbers, L = N_c, g = 2, step slope at mid-fill: 7.1, 12.6, 23.6 for L = 8, 16, 32 (L ln 2 = 5.5, 11.1, 22.2).
**Closed and homogeneous version.** Closed rings of odd length L; cells a, m, b₁..b_g; free neighbour pairs aa, mb, bm; every other pair costs δ. E = 0: only "all a" (the pattern m b m b needs an even length). One bad pair: Ω(δ) = L(g^{(L−1)/2}+g^{(L+1)/2}). Slope ≥ (L/2) ln g. (Checked L = 5..33.) No pinning, no marked cell, no hard rule. For even L the rich pattern is already at E = 0.
**Marked cell.** Hard rule: no A beside B; one marked cell pays δ if B. Ω(0) = 1, Ω(δ) = g^N: one step, the whole volume. With rule violations at price Jδ instead of forbidden: Ω(δ) ≥ g^N still.

## P3. Counterexample "droplet": s ~ E²
Plane box L×L, A pinned outside, cells A or B₁..B_g, energy = number of A|B links (J = 1; E is even). n = E/2 ≤ 2L, W = 2L(L+1) links.
**Theorem 2.** ⌊n²/4⌋ ln g ≤ s(E) ≤ ⌊n²/4⌋ ln g + E ln(eW/E). *So s = (ln g/16)E² + O(E ln L).*
*Proof.* Lower: a filled rectangle a×c with a+c = n, a = ⌊n/2⌋. Upper: let the B set occupy ρ rows and γ columns. Each such row and column holds at least two walls: E ≥ 2(ρ+γ), so |B| ≤ ργ ≤ n²/4. The set is fixed by its wall links (A outside): at most binom(W,E) ≤ (eW/E)^E sets. ∎
So for E ≫ 16 ln(eW/E)/ln g the big droplet dominates; slope ≈ E ln g/8, s″ ≈ b/E, as in GR.md:58. At E = 4L everything is B; then s can grow by at most L² ln(1+1/g) in all.
*Computed* (exact transfer, control: brute force for L = 3 and total 3⁹): L = 12, g = 16: (s(E+4)−s(E))/4 = 4.80, 7.56, 10.31, 13.03, 15.57 at E = 12, 20, 28, 36, 44, against (E+2)ln g/8 = 4.85, 7.63, 10.40, 13.17, 15.94. From E = 48: 0.57, 0.37.
**General rule.** Entropy η per cell on a D-dimensional blob, energy only on its (D−1)-dimensional rim: s ~ E^{D/(D−1)} (leading order, for the blob alone). D = 1: one step, everything. D = 2: E². D = 3: E^{3/2}, slope ~ radius, but E ~ R², s ~ R³. Entropy and energy on the *same* surface with fixed J per cell: at most N·c^a shapes of a cells, so s = (a)(ln g + O(1)) + O(ln N): constant slope.
**Not on a closed surface.** Without a pinned surrounding all-B has E = 0 and Ω(0) ≥ g^N: s−s(0) ≤ N ln(1+1/g) for every E. With one pinned A cell, plane torus: Ω(0) = 1, Ω(4) ≥ g^{N−1}: a jump of volume size, then little. The stretch s ~ E² needs a rim as long as R around the sheet.

## P4. Shape
**P4a.** Independent cells whose level numbers g_j form log-concave sequences without gaps: Ω is their convolution, again log-concave (published): s is exactly concave.
**Theorem 3 (cut and paste).** All states allowed, box of side L, any fixed surroundings. There is D = const·L^{d−1} such that, with Ē = (E₁+E₂)/2 and W = number of configurations with |H−Ē| ≤ 2D,
 **ln W ≥ ½[s(E₁)+s(E₂)] − ½ ln(L+1).**
*Proof.* D bounds (i) the change of H when one lattice layer is changed, (ii) the error in H(z)+H(w) = E₁+E₂ when two states x, y are cut along one plane and the halves exchanged. Both concern O(L^{d−1}) bounded terms. Let H(x) = E₁, H(y) = E₂, z_t = x on the first t layers, y on the rest, w_t the other way round. H(z_0) = E₂, H(z_L) = E₁, steps ≤ D, so some t has |H(z_t)−Ē| ≤ D and then |H(w_t)−Ē| ≤ 2D. (x,y) → (t,z_t,w_t) can be undone. So Ω(E₁)Ω(E₂) ≤ (L+1)W². ∎
**Corollary.** s = aE²+c exactly on [0,E*], steps δ. Take E₁ = 0, E₂ = E* = 2Ē, Ē ≥ 2D: aĒ²·2 ≤ a(Ē+2D)² + ½ln(L+1) + ln(4D/δ+1). For aĒ² ≫ ln(L D/δ): Ē ≤ 2D/(√2−1)·(1+o(1)). **So a stretch s ~ E² is at most about 10D = const·L^{d−1} long in energy.** For a surface layer (d = 2, side R): const·R. The droplet attains this order (E* = 4L). GR's E ~ R has exactly this order.
*Drop "all states allowed":* the marked cell with hard rule; two rigid sectors. The pasted state need not exist.
**P4b. One system against a family.** System R: s_R(E) concave in E ≥ 0. Family point E_R = aR, s_R(E_R)−s_R(0) = cR².
**Theorem 4.** Shell slope s_R′(E_R) ≤ cR/a = **half** the family slope d(cR²)/d(aR) = 2cR/a. (For s ~ E^p on the family: 1/p.) *Proof.* Concave: E·s′(E) ≤ s(E)−s(0). ∎ (Lean `concave_slope`, `half_slope`.)
The chains filled up (N_c ~ R) take the value half up to logarithms: s = E·L ln g/2J, family s ~ E². The droplet has one function s(E) for all sizes, so shell and family slope agree.
*Escape:* s_R concave only near E_R, or the family's zero of energy not a state of system R. This happens at fixed Λ: recorded d²s/dm² = −2β/E at m = 0. With E_H = const − m the horizon is *concave* in its own energy, with the full slope β. Check: m ends at m* = R/(3√3 G); there s has dropped from S to S/3. Concavity asks drop ≥ βm* = 2S/(3√3) = 0.385 S; true drop 0.667 S. No conflict with Theorem 4, since E = 0 isn't on this curve.
**P4c. Must the area move?** If s = σA+c with σ, c constant, then s′ ≠ 0 iff A changes with E: immediate. So A can't be the fixed boundary of a fixed region; it must be a quantity that states of one shell system can have in different sizes. With a fixed set of cells either σ depends on E, or A counts *unlocked* cells (droplet, chains).

## P5. Flux
**Group flux.** Flux in a finite abelian group Γ on the links, net outflow of x = given function of content m_x, free sides. For each content the flux patterns are a coset of the source-free ones: the same number Z. So s(E) = ln Z + ln(number of contents of energy E). ln Z ~ volume, silent. If contents have energies 0..k, slope ≤ ln N + const by P1.
**Whole-number flux |h| ≤ K with loops** (class G of r2-C P4): not cosets. Computed for K = 1, contents 0/1, plane L = 2..7 (control: brute force L = 2): zero-energy entropy 7.4..53, steps 1.2, 2.0, 2.6, 3.0, 3.4, 3.7 for E = 0→1, below ln L². Contents alone: ≤ E ln(eN/E)-type bound recorded. *A logarithmic bound for all E and sizes: open.*
**Directed flux (no loops possible).** Layers t = 1..L; a line entering at layer 1 goes to x or x+1 at each layer; at most one per site; hard rule in = out; energy 1 at entry only. Ω(0) = 1, Ω(1) = (number of free entries)·2^{L−1}. In separate strips of width L: s ≥ n(L−1)ln 2. Energy can't be removed at one place: the whole line must go. Slope ∝ L.
So: "energy can't be removed at one place" matters only if its removal also takes multiplicity along the line. With free loops it doesn't.

## P6. Step that shrinks with size
R²·a cells, each 0 or ε₀/R. s = aR² h₂(u), u = E/(aRε₀): slope (R/ε₀)ln((1−u)/u), concave. Slope ∝ R with ordinary local descents, since δ·b = O(1). The factor 1/R per cell is put in. By Theorem 4 its shell slope at fixed u is at most half the family slope; fixed zero-point included.
In general Theorem 1 with f = 1 reads **δ ≤ T·ln M**: only quanta up to about ln M times the temperature can be handed over locally.

## P7. What a small visible system sees
Uniform counting on the shell: P(e) = Ω(E−e)/Σ. Droplet L = 12, g = 16, E = 40, b = 13.69 (from s(44)−s(36)): ln P ratio for e = 4, 8, 12: −52.1, −98.8, −140.0. exp(−be): −54.7, −109.5, −164.2. With +be²/2E: −52.0, −98.6, −139.6. So GR's formula with s″ = b/E holds in this local system.
**Bath.** Weight exp(s(E)−βE) with s convex has no maximum inside. Computed with β = b(40): all weight at E ≤ 8. β = 8: all at E ≥ 40. At β = L ln g/4: 0.43 and 0.57 at the ends, below 10⁻⁶ in between. So the growing slope exists on the energy shell, with visible parts of heat capacity below |b²/s″| = bE = 2(s−s₀). Chains: concave, stable in a bath, but filled partly only for β within O(1)/2J of L ln g/2J.

## P8. The four quantities
| example | T | s(E) | D if only walls or contents are read | slope b |
|---|---|---|---|---|
| free cells | N ln q | E ln(N/E) | same | ln(N/E) |
| droplet | N ln(g+1) | E² ln g/16 | ≤ E ln(eW/E) | E ln g/8 |
| chains | N ln(g+1) | E·L ln g/2J | ≤ E ln-type | L ln g/2J |
| group flux | volume | ln Z (volume) + contents | contents | log |
The droplet with g = 1 (shapes only), L = 12: slope falls from 1.24 to 0.77. So the growing slope is carried by labels inside B that a reader of the walls can't distinguish. Uniform counting includes them; if only distinguishable states counted, the slope would be logarithmic.
**A moving law exists** (example, not a proposal): at checkerboard ticks a cell with equally many A and B neighbours swaps A↔B₁, and any B cell permutes its labels by a rule read off its neighbours' labels only if this can be undone (e.g. always the cyclic shift). One-to-one, local, keeps H exactly. That it reaches the whole shell isn't claimed.
