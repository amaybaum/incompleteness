# B1 – What must a vacuum be like for light?

Rule: X_{t+1}(r) = (R(S_t(r)) − X_{t−1}(r)) mod q, S = sum of six neighbours, R(m) = floor((m+1)/3).
"Unwrapped" means the same rule on the integers, valid while no value leaves 0..q−1.

## 1. Answer in five lines
1. A small disturbance feels the medium only through S mod 3. The one-step wave law holds in the mean exactly when the three remainders are equally likely, given what the disturbance has already done.
2. Quiet vacua fail. Flat and all "silent" backgrounds are deaf to small edits. Ramps carry waves along one lattice axis only, one cell per tick.
3. A noisy vacuum works. For a suitable noise the mean disturbance obeys the isotropic wave equation **exactly** (Lean). Even 1 % of ±1 noise ignites and then does it well (numerical).
4. Noise heats the field: spread² grows like 0.056·t. At fixed q the wave dies suddenly near 0.3 q² ticks (measured). A bound proportional to q² is proved for uncorrelated remainders.
5. The end state is uniform random, OI's counting measure. There light is dead: an *added* disturbance is exactly invisible to every later one-history observation (Lean).

**Coordinator's question.** Confining *every* finite error excludes signals from any finite source. Confining errors *sideways* does not: a wire one cell thick exists at every q ≥ 3 (Lean). See 3.9.

## 2. Results
| # | Statement | Status | Weakest point |
|---|---|---|---|
| A | Block noise: mean difference obeys 3(D_{t+2}+D_t) = Σ_nn D_{t+1} | [Lean] `mean_wave`; Z³ walk condition [proof] | needs about 3^N levels for N ticks |
| B | Even remainders are necessary and sufficient for the one-step law | [proof]; pass rules [Lean] | one step only |
| C | Thin noise (±1, even 1 % of cells): same wave, speed 1/√3, gain 0.99–1.03 | [numerical] | no proof that evenness persists |
| D | Uncorrelated remainders without wrap force t ≤ 13.5(q−1)²+2 | [proof] | that assumption |
| E | Actual death at 0.29–0.42 q² ticks, q = 16..64, by an avalanche of wraps | [numerical] | ratio drifts slowly with q |
| F | Counting measure: adding to a cell changes no later count, any q, any readout | [Lean] `pad` | the amount may not depend on that cell's own content |
| G | *Setting* a cell leaves an echo that does not travel; at t=2 it is −0.208 (q=8) | t=2 [finite]; decay [numerical] | decay not proved |
| H | Flat vacuum with abs(S−6d) ≤ 1: frozen for ever | [Lean] `pinned` | – |
| I | Silent vacuum (S divisible by 3) is deaf to small edits | [Lean] `deaf` | – |
| J | Middle-axis law: ramps and nested shapes ride one axis at one cell per tick | [Lean] `middle_axis`, `ride`; steep ramps [proof] | single-phase ramps only |
| K | Stable reversible integer **linear** rules on periodic media have only straight beams | [proof]; key lemma [Lean] `rigid` | does **not** cover the rounded rule |
| L | On silent media every finite edit falls behind the body-diagonal light front without bound | [Lean] `falls_behind` | gives no rate; other directions open |
| M | One-cell wire: one edit reaches cell k at tick 3k, surroundings never change, q ≥ 3 | [Lean] `wire` | infinite prepared active wire; speed 1/3, not light |
| N | q=2, and q=3 with b=1: any region touching each outside cell at most once is sealed for ever | [Lean] `compartments` | fails for q ≥ 4 |
| O | A chaotic patch in a flat vacuum spreads at ≈0.23 (axis), 0.33 (face), 0.38 (body) | [numerical] | short runs, one seed type |

## 3. Statements and proofs

### 3.1 The precise requirement (B)
Let e be the difference of two runs, m = Σ_nn e, ρ = S mod 3. Then e_{t+1} = R(S+m) − R(S) − e_{t−1}.
* +1 passes only if ρ = 1. −1 passes only if ρ = 2.
* Σ_{ρ=0,1,2} [R(ρ+m) − R(ρ)] = m for every integer m.

If ρ is uniform given the past of e, the mean of e_{t+1} is m/3 − e_{t−1}: the wave law. Conversely a mean response m/3 to m = +1 and to m = −1 needs P(ρ=1) = P(ρ=2) = 1/3. ∎

### 3.2 A vacuum where light is exact in the mean (A)
**Theorem.** Unwrapped rule. Slice 0 is arbitrary. The cells of slice 1 are independent and uniform on any 3^N consecutive integers. Change both slices by any fixed finite integer edit. Then the mean difference D obeys 3(D_{t+2}+D_t) = Σ_nn D_{t+1} at every site, for all t < N.
*Proof.* Add 3^t u to slice 1. By induction from R(m+3n) = R(m)+n, slice s ≤ t+1 changes by 3^{t+1−s} w_s, with w_0 = 0, w_1 = u, w_{s+1} = A w_s − 9w_{s−1}, A the neighbour sum. Both runs shift alike, so D is unchanged up to slice t+1. But S_{t+1} moves by A w_{t+1} ≡ A^{t+1}u mod 3. On Z³ let u be one unit at distance t+1 along an axis from the site. Exactly one walk of t+1 steps joins them, so the remainder moves by 1. The shifts by 0, 1, 2 times 3^t u, reduced mod 3^N, permute the noise. The reduction adds multiples of 3^{t+1}, which move no remainder used here. Averaging over the three shifts gives 3.1. ∎
* Lean proves it for any finite six-neighbour table, assuming some u with (A^{t+1}u)(v) ≡ 1 mod 3. For Z³ use a torus of side > 2N+2.
* The remainders at all sites and ticks 1..N are then independent and uniform. (A combination Σ c·ρ with last tick T is shifted by ⟨A^T c_T, u⟩ under 3^{T−1}u. Multiplication by A mod 3 is injective on finitely supported functions on Z³, so this is nonzero for some u.)
* No smallness, smoothness or direction is needed. The cost is q above 3^N. This is existence, not economy.

### 3.3 Cheap noise (C)
±1 noise on a flat background gives remainders 0.33/0.33/0.33 within 200 ticks, for densities 0.01 to 1. A wave of amplitude 3 on a 64³ torus keeps its amplitude within 3 % for 300 ticks in four directions. A **single** run is enough when projected on 64³ cells. At density 0.003 one of the two parity classes was still frozen at tick 1000. A lone unit never ignites (3.6).

### 3.4 Heating and reach (D, E)
Write S = 3R(S) + ρ̃ with ρ̃ in {−1,0,1}. The field is the free wave of the initial data minus ⅓ Σ_s K_{t−1−s} ∗ ρ̃_s. K_n has symbol U_n(a) (Chebyshev), a = (cos k₁+cos k₂+cos k₃)/3.
**Theorem.** If there is no wrap up to t, and the ρ̃ are uniform, uncorrelated with each other and with the initial data, then t ≤ 13.5(q−1)² + 2.
*Proof.* Var X_t ≥ (1/9)(2/3) Σ_{n=0}^{t−2} ‖K_n‖². From U_n² + U_{n−1}² − 2aU_nU_{n−1} = 1 and |a| ≤ 1 follows U_n² + U_{n−1}² ≥ ½. So the sum is at least (t−2)/4 and Var X_t ≥ (t−2)/54. Values in 0..q−1 have variance at most (q−1)²/4. ∎
In the long run ‖K_n‖² → W/2, W = ∫1/(1−a²) = 1.5164. So Var/t → W/27 = 0.0562 and the bound becomes 4.45 q² ticks, or 2.6 q² cells at 1/√3.
Measured: Var/t = 0.057 (q = 48, 64). One wrap kicks its neighbours by about q/3 and causes more wraps. The avalanche comes at t/q² = 0.42, 0.39, 0.35, 0.31, 0.29 for q = 16, 24, 32, 48, 64. At q = 48 the gain is 0.99 up to tick 460 and 0.00 ± 0.05 after tick 820. The drift suggests q²/log q in large volumes; that is a guess.

### 3.5 The counting vacuum (F, G)
**Theorem (one-time pad).** Uniform law on all pairs of slices of a finite lattice, any q. Evolve s ticks. Add to one cell any amount, which may depend on everything except that cell's present value. Every later observation (any cells, joint readouts, any later ticks) has exactly the same counts as without the act.
*Proof.* The step is a bijection. So is the act: the other cells are unchanged, hence the amount can be recomputed and subtracted. Sums over all states do not change. ∎ The vacuum is the key of Shannon's one-time pad.
This covers 3 | q, multi-site readouts and repeated acts. It goes beyond the arithmetic argument in em.md (3 ∤ q).
**The lead is false for *setting* a cell**, which is not a bijection:
* t = 1: exactly zero, since X_1 = R(S_0) − X_{−1} and X_{−1} is uniform and independent.
* t = 2: only the same cell responds. Exact correlation −0.229, −0.208, −0.205, −0.198 for q = 5, 8, 9, 16.
* t = 3..8 [numerical]: 0.013 on nearest neighbours; 0.06 (t=4), 0.010 (t=6), 0.003 (t=8) at home; then below noise.
* A ball of 257 cells set to a constant gives less than 0.03 levels at distance 8–10 in 12 ticks. Added to a ±1 noise vacuum, the same ball is heard there with peak 0.45; the exact linear wave gives 0.47.

Comparing two histories does not help. Their difference loses the wave within 5–9 ticks, because about 19 % of all cells wrap at every tick.

### 3.6 Quiet vacua (H, I)
**Pinned.** If |Σ_nn d − 6d| ≤ 1 everywhere and both slices equal d, then R(S) = 2d and nothing ever moves.
*Along an axis* a profile with steps 0, ±1 and no up-step next to a down-step is pinned. A wave A cos(2πz/Λ) with A ≤ Λ/2π has such a version (round it, clip crests one cell wide). So at fixed q every wavelength above about πq is frozen along an axis.
**Lead 1 fails for "any direction".** For d = f(x+y+z) the sum is a multiple of 3 and f_{t+1}(u) = f_t(u+1)+f_t(u−1)−f_{t−1}(u) exactly. Any shape moves at 1/√3 along (1,1,1), even at amplitude one.
**Deaf.** If S ≡ 0 mod 3 always, an edit with neighbour sums at most 1 in size obeys e_{t+2} = −e_t. It never moves.

### 3.7 Ramps (J)
**Middle-axis law.** Let (a_i,b_i) be real values at the two neighbours on axis i, with b₃≤b₂≤b₁≤a₁≤a₂≤a₃≤b₃+1. Then R(sum of the six floors) = floor(a₂)+floor(b₂).
*Proof.* The floors take two values n, n+1 in sorted order. If k of them are n+1, R(6n+k) = 2n + (0,0,1,1,1,2,2)_k. The jumps at k = 2 and 5 are exactly the entries a₂ and b₂. ∎
So X_t = floor(G(x,y,z+t)) is exact for *any* shape G whose z-difference is the middle one.
**Any slopes.** For floor(p·r+ωt+θ) only p_i mod 1 matters. In the phase s the sum is −3 plus the number of thresholds p_i, 1−p_i passed. R jumps at the second and fifth. The set is symmetric under s → 1−s, so both belong to the axis j whose slope has the middle distance to an integer. The ramp is exact for ω = ±p_j. ∎
Small smooth changes keep the threshold order. The effective law is ∂_t²F = ∂_j²F: weights (0,1,0) instead of (⅓,⅓,⅓). A ramp started at rest is not a solution and breaks into irregular growing motion.

### 3.8 Linear integer rules (K)
*Different rule class: exact superposition over the integers. Not the rounded rule.*
**Theorem.** Integer fields, linear, reversible, finite range, medium periodic in space and time. Let M(k), size n, be the one-period matrix. If no mode grows exponentially, every frequency branch is piecewise linear in k with at most n rational velocities at each k. None is |k|/√3 + o(|k|) at k → 0.
*Proof.* Entries of M are integer polynomials in z_j^{±1}, z_j = e^{ik_j}; det M is ± a monomial. Take z^N = 1. An eigenvalue λ is a nonzero algebraic integer whose conjugates are eigenvalues at conjugate roots of unity, all of modulus ≤ 1. By Kronecker λ is a root of unity, of degree ≤ n over Q(ζ_N). Let Nc be the least common multiple of its order and N. Then φ(c) ≤ φ(Nc)/φ(N) ≤ n, so c divides a constant C(n) and λ^C is an N-th root of unity. On a ball where branches are smooth write k = 2πx, λ^C = e^{2πig(x)}. Then g maps (1/N)Z³ into (1/N)Z for every N. So N(g(x+e_i/N) − g(x)) is an integer for infinitely many N at each rational x. Hence ∂_i g is an integer at rational points and, being continuous, constant. The torus splits into finitely many such regions. On an open cone of directions an affine function cannot equal |k|/√3 + o(|k|). ∎
Stability is needed: Y_{n+1} = 3Σ_nn Y_n − 16Y_n − Y_{n−1} has the right isotropic cone and blows up.

### 3.9 Can a vacuum confine errors and still carry signals?
**No, if every finite edit is confined.** A finite source built from the same lattice is itself a finite edit. Its effect is then confined too. This is true by definition, for any rule. Since the rule is reversible, errors never heal either: two different histories stay different.
**No, at light speed, on silent media (L).** *Theorem.* For every K there is a tick after which a finite edit has no trace at x+y+z ≥ t − K. By symmetry the same holds for all eight body diagonals.
*Proof.* Let the leading layer be u = x+y+z = t−c, with nothing ahead. Its cells obey f_{t+1}(r) = R(f(r−e₁)+f(r−e₂)+f(r−e₃)). The maximum M ≥ 1 cannot grow. A cell with value M needs at least two predecessors with value M. For each coordinate, at least one of those two has the *same* value of that coordinate. So the largest x, y, z among cells of value M never grow, while x+y+z grows by one per tick. After finite time no cell has value M. Repeat for M−1, and for negative values. The layer dies, and the next one behind becomes leading. ∎ So the exact body-diagonal waves of 3.6 need infinite cross-section.
**Yes, sideways, with a prepared wire (M).** Flat medium b, 1 ≤ b ≤ q−2. Let the line x=y=0 hold b+e, uniform along z, with e = 0,−1,−1,0,1,1 repeated. Every outside cell touches the wire at most once, sees a sum 6b±1 and stays at b. Change one cell of slice 0 by one level. At tick 3k exactly the cells −k, −k+2, ..., k differ. The signal runs both ways at 1/3 cell per tick for ever, and nothing outside the line ever changes. *Proof:* closed form in Lean (`base`, `pulse`); any one-dimensional solution with |e| ≤ 1 lifts (`wire_lift`).
**Protection (N).** At q = 2 (b = 0 or 1) and q = 3 (b = 1) cells cannot move more than one level. Then *any* set of prepared or damaged cells that touches each outside cell at most once is sealed. In our runs arbitrary 5³ blobs two blank layers away never touch the wire. At q = 8 the same blobs melt the medium and destroy the wire.
**So the trade-off is this.** Sideways confinement and unlimited transport coexist. Along the wire nothing protects: an error inside it is itself a signal. The wire is infinite, prepared, always ticking, and slower than 1/√3. It is not light. Light uses the opposite way: every error spreads in the noise vacuum, and only the mean is kept.

## 4. Controls, negative results, corrections
* Noise width 8 instead of 9, and a neighbour table violating the walk condition, both break the mean law (exhaustive).
* I first applied K to the rounded rule by treating ±1 units as particles. That is wrong, because +1 and −1 units cancel and pass at different remainders. Withdrawn. For the rounded rule on general periodic backgrounds I have no no-go for light.
* On small tori the uniform and the alternating modes drift like t³/volume. Spreads quoted remove the mean of each parity class.
* A wave with randomly rounded edges travels on a flat background too: it brings its own noise. Lead 1 concerns noise-free launches.
* A chaotic patch spreads through a flat vacuum more slowly than 1/√3 (O). It does not prepare the medium ahead of light.

## 5. Assumptions and resources left
* The noise vacuum fills all space and is prepared narrow. Nothing here explains that.
* C rests on runs up to 2000 ticks and side 64. D assumes uncorrelated remainders. A vacuum whose noise has no power on the light cone is not excluded.
* Reading one run needs an average over many cells. Estimate, not proved: noise in a packet of wavelength Λ after distance D is about 0.1·√(D/Λ) levels.
* Several-phase quasi-periodic vacua were not tested.

## 6. What this means
**For the other investigations** (briefs not seen).
* Devices on flat or silent backgrounds live in a vacuum where weak light does not exist. A device claim and a light claim must use the same vacuum.
* A device must survive ±1 noise at every cell, or it does not live in the vacuum that carries light.
* The wire is an exact signal line with full 3-D surroundings. At q = 3 it is also protected from outside damage.

**For OI** [reading].
* Probability by counting uses the uniform measure. There the mean of light is exactly zero for added signals. Light lives in a special narrow state. The two cannot be the same state. Counting *given* a narrow initial state is no contradiction, but that condition is an extra assumption and must be stated.
* The narrow state is used up in a time of order q². To let light cross D cells, q must be of order √D or more (under the assumption of D, and as measured).
* The factor ⅓ in the wave operator is here a derived average, for the rounded rule, in a chosen state. It is an example of the bridge SM §4.1 lists as unproved, not a general proof.

## 7. Best next step
1. Prove that thin noise keeps its remainders even, or find correlated noise that heats more slowly. This decides whether q² is a law.
2. Put a working receiver, not an outside average, into ±1 noise at q = 48 before tick 460.
3. Join wires (bends, branches, readout) at q = 3. A corner breaks the "touch once" condition, so this is a real test.

## Files
`check.py` (about 1 min; `--lean` also compiles Lean), `core.h`, `two.cpp`, `death.cpp`, `fire.cpp`, `Vacuum.lean` (pinned, deaf, mean_wave, pad), `Axis.lean` (middle_axis, ride, rigid), `Wire.lean` (wire, compartments, falls_behind). Axioms: propext, Classical.choice, Quot.sound.
Exploratory runs not repeated in `check.py`: echo values for t = 3..8, densities other than 1 %, 2000-tick runs, static ramps.
