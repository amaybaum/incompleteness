# H3 – Boundary information and gravity

Class **K** used throughout: X_{t+1}(r) = F(values of the six neighbours at t) − X_{t−1}(r) mod q on Z^3, any function F.
It contains the linear rule (F = sum) and the rounded rule (F = R(sum)). Content of V = both slices on V, 2|V| symbols.
|∂V| = number of cells of V with a neighbour outside. A = area in units of the lattice spacing squared. No A1 is used.

## 1. Answer in five lines
1. No. Locality, reversibility and causal access bound the **flow** through a surface by its area. They do not bound the **stock**. In the linear rule a box can be completely written and completely read through two faces in one crossing time (Lean).
2. Renewal gives a true area law, and a finite inner reserve cannot evade it: records that must be renewable within T ticks obey N ≤ T·|∂V|, exactly attained (Lean). But "area" here is flow times T. Records that need no renewal can fill a volume for ever, also under the rounded rule (Lean).
3. The area coefficient is proportional to the renewal time T. Two observers have the same coefficient if and only if they have the same T (Lean). So this law cannot supply gravity's universal coefficient, unless a universal microscopic time is added.
4. The "one mode per area" of GR.md (H-count) does not follow. It equals what crosses in about one tick. Reading it as the energy-dependent entropy of everything outside is a separate hypothesis.
5. The step "changes of capacity constrain geometry" does not go through at present. Six premises are missing (section 3.8). One tempting choice, the lattice flow count itself, is excluded for matter at rest in the lattice frame.

## 2. Results

| # | Statement | Uses K1–K3? | Tag |
|---|---|---|---|
| A | Stock: q^{2V} contents. Flow: at most \|∂V\| symbols per tick each way, for every rule of class K | none | [proof] |
| B | Linear rule, any box of even length L: two faces and L ticks write any content over any other, by exactly one inflow; two-face records of L ticks and contents correspond one to one | none | [Lean] `write_any`, `read_any` |
| C | Hence no bound c·area on stored, on written-and-read, or on sent-in-and-answered content (round trip 2L ticks) | none | [Lean] `no_area_bound`, [proof] |
| D | Rounded rule: a prepared bundle of wires carries about L³/100 bits out of a cube of side L in about 3L ticks | none | [proof] from a Lean wire, [finite] |
| E | Rounded rule, q ≥ 3: a store with 9 values in every seventh cell stays for ever with no exchange | none | [Lean] `store_for_ever` |
| F | Fresh symbols for ever need \|S\| ≤ \|I\| per tick, however large the finite interior is | finite region | [Lean] `fresh_forever` |
| G | Records renewable within T exist iff b^N ≤ q^{AT}. With b = q: N ≤ A·T | finite region | [Lean] `renewable_iff`, `records_iff`, `stock` |
| H | Same coefficient for two observers iff same T | finite region | [Lean] `universal_iff` |
| I | Real noise at a size-independent rate h per record would give N ≤ A(log q − H_in)/h. In class K such noise cannot last | finite region | [proof] |
| J | Correlation between region and rest: 0 in the counting measure; grows by at most the surface per tick; can reach the full content | none | [proof]; growth [finite] |
| K | Inner surface cells per area: max\|n_i\|, sphere average (3√2/π)·arctan(1/√2) = 0.8312. Links: 3/2 | none | [proof], [finite] |
| L | With the flow count as local entropy density, the horizon heat balance has no solution metric for a fluid at rest in the lattice with ρ+p ≠ 0 | imported heat balance | [proof] |

## 3. Statements and proofs

### 3.1 Flow and stock (A)
One step changes a cell of V in dependence on the outside only if it lies in ∂V, and then through one value in Z_q. So, given the content now, the next content takes at most q^{|∂V|} values.
Conversely, the outside sees V only through the values on ∂V. In τ ticks it can distinguish at most q^{min(τ|∂V|, 2|V|)} contents. ∎
*Sharp:* for the linear rule on a box, result B attains it for every τ ≤ L (two-face version; ranks 2abτ in `check.py`). For balls up to r² = 30 the one-tick inflow has rank |∂V| exactly [finite].
*Rounded rule:* it passes less. A face cell with one outside neighbour gets between ⌈q/3⌉ and ⌊(q+1)/3⌋+1 values per tick: 3 or 4 at q = 8 [finite, q < 40]. The flow coefficient depends on the rule, not only on the area.

### 3.2 A box is written and read in one crossing time (B, C)
Layers 1..L, L = 2m, G = the finite commutative group of values of one layer. The rule along the axis is
X(t+2,k) + X(t,k) = X(t+1,k+1) + X(t+1,k−1) + Δ(X(t+1,k)), where Δ may be any function. It may depend on t and k. It contains the neighbours in the layer and the cells beside the box.
**Theorem (writing).** For all contents (a,b) at times 0,1 and (c,d) at times L,L+1 there is exactly one inflow at layers 0 and L+1 during ticks 1..L that turns the first into the second.
*Proof.* Uniqueness: the start fixes layer k at times t ≤ min(k, L+1−k). The end fixes it at times ≥ L+1−min(k, L+1−k). For the two middle layers this is all times. The equation solved for X(t+1,k−1), or for X(t+1,k+1), carries this outwards layer by layer, to layers 0 and L+1. Existence: there are as many inflows, |G|^{2L}, as contents. ∎
**Theorem (reading).** With a known outside, the values at layers 1 and L during ticks 0..L−1 determine the content, and every such record occurs once.
*Proof.* March inwards: layer k is known at times k−1..L−k from the left, and likewise from the right. At times m−1 and m all layers are known. Run back. ∎
For a cube: 2L³ symbols through 2L² cells in L ticks. The flow bound is saturated.
**No-go, precise form.** *Class: reversible nearest-neighbour rules of type K with a finite alphabet on Z³. (i) For every rule of the class the stored symbols are 2|V|, so no constant c bounds them by c·area for all finite regions. (ii) There is a rule of the class, the linear one, for which no c bounds the symbols that can be written and read back from outside, nor those sent in and answered within a causal diamond.* So locality, reversibility and causal access together do not imply any area bound on stored or accessible content.
Part (ii) concerns the class. A particular rule could still obey a bound on accessible content. The rounded rule, with prepared guides, does not (3.3).
*Repeatable reading with restoration (question 2b).* Read the content s in L ticks, then write s back in L ticks. The outside keeps s and the region is as before. This repeats for ever. So "distinguish and leave as found" also gives a volume.

### 3.3 The rounded rule (D, E)
**Store [Lean].** Mark the cells with x+2y+3z ≡ 0 mod 7. Every cell has at most one marked neighbour. Put v+a, v+b with a,b ∈ {−1,0,1} on the marked cells and v elsewhere, 1 ≤ v ≤ q−2. Every neighbour sum is 6v+s with |s| ≤ 1, and R gives 2v. So the displacements run a, b, −a, −b, a, … for ever. Capacity ln 9/7 = 0.314 nat per cell. No renewal, no exchange.
**Transit [proof + finite].** N28/A1 has a pulse on one column between two resting guide columns (`Wire.lean`, exact on Z³). Repeat it with transverse period 5×5: no cell and its neighbours then touch two wires. Pulses four layers apart on one column meet in a common neighbour sum only as (−1)+(+1) = 0, the same result as R(±1) = 0 for each alone. So the superposition is exact.
Density: one bit per 100 cells. The bits move out at speed 1/3 through one face. `check.py` replays 80 random bits with the raw rule at q = 8.
*Limit:* the guides are prepared. That one can address all records of the store E individually from outside is **not** shown. Reading one compact record repeatedly without changing it is only [finite] (N28/A1, read gate).

### 3.4 Sustained observation (F, G, I)
**Flow law [Lean].** A region with finite content C, any update C×I→C and any readout to S. If every sequence of k fresh symbols can occur for every k, then |S| ≤ |I|.
*Proof.* |S|^k ≤ |C|·|I|^k for all k. If |S| ≥ |I|+1, take k = |C||I|: (|I|+1)^k ≥ |I|^k + k|I|^{k−1} > |C||I|^k. ∎
So the clause "no internal supply" is not needed as a hypothesis. A finite reserve only delays the limit.
**Export [Lean].** `export_bound`: in a reversible update that removes any error pattern of a set E and leaves the region among its contents, |E| ≤ number of outflow symbols.
**Stock law [Lean].** Call records renewable within T if from every content every record value can be set within T ticks. Such records, with N cells of b values behind A cells passing q values per tick, exist iff b^N ≤ q^{AT}. A delay line of length T attains it.
This is the honest content of "sustained records scale with area". It is Little's law: stock = flow × lifetime. The slab of thickness T shows it natively in the linear rule (3.2). For T of the order of the crossing time the stock is a volume.
**Noise version [proof].** Let each of N records suffer fresh independent noise of entropy h per tick, from outside the dynamics. Let the inflow have entropy H_in per surface cell, independent of the past. If the content stays finite, then N·h ≤ A·(log q − H_in).
*Proof.* The joint map is injective, so after k ticks H(content, all outflow) = H(start) + k(A·H_in + N·h). It is at most 2|V| log q + kA log q. Divide by k. ∎
Three consequences:
- *The premise fails inside OI.* A rule of class K has no such source. All freshness comes from the start (at most 2|V| log q) and through the surface. After about 2|V| log q/(N·h) ticks, a time independent of size when N ∝ V, volume noise must fade to a surface rate. So the attractive argument "errors in the volume, export through the surface" assumes something the dynamics forbids.
- *Chaos is not covered.* Predetermined but complicated disturbances carry no fresh entropy. Their repair is limited by the skill of the device, not by this theorem.
- *In the counting measure the coefficient is zero.* There H_in = log q. The inflow has no free capacity, and nothing can be exported net. A sustained observer needs a non-uniform inflow. This agrees with the readiness budget of SM §4.1.3.

### 3.5 The candidates of question 2

| Requirement | Result |
|---|---|
| (a) access within fixed τ | true: ≤ τ·\|∂V\|·log q; sharp; coefficient τ log q |
| (b) read and restore | no area law; volume in 2L ticks |
| (c) sustained, renewed within T | true: N log b ≤ T·A·log q; sharp; coefficient ∝ T. Without the renewal clause false (store E) |
| (d) send in and get an answer | no area law; volume in 2L ticks |
| (e) correlation with the outside | depends on the state, see 3.6 |

### 3.6 Correlation across the surface (J)
*Zero:* the counting measure is a product over cells and is stationary. The mutual information between V and the rest is 0 at all times, not proportional to area.
*Growth:* let a, b be the values on the inner and outer surface. The next contents are functions of (V,b) and of (W,a). So I(V′;W′) ≤ I(V;W) + H(a) + H(b): at most a surface per tick. ∎
*Volume:* linear rule mod 2, X_0 = 0, X_1 uniform, cube 6³ in a 12³ torus: 0, 304, 416, 432 bits after 0..3 ticks. The content is 432 bits [finite].
*Area law:* for a state that is a Markov field of range one on the two slices, I ≤ 2|∂V| log q. This property of the state would have to be derived. OI has not selected such a state.

### 3.7 Horizon version (K, H)
For radius R and renewal time T the count is 0.8312·4πR²·T·ln q nat (scalar cell, spacing 1) as an upper bound.
- T fixed: ∝ R². T ∼ R/c, the natural time of the horizon: ∝ R³, a volume. In numbers about 10^122 × 10^61 = 10^183 against 10^122.
- GR.md §3.1 counts links, (3/2)σA. This equals the flow bound at T = 1.80 σ/ln q ticks (scalar cells), or T = σ/ln q ticks when each link has its own component. With σ ≤ ln q this is at most 1.8 ticks. **H-count uses numerically the amount that crosses in about one tick, but calls it a stock.**
- H-count says more. It says that the energy-dependent entropy of the *whole hidden sector* is this count, that it follows the area when energy is exchanged, and that the deep sector adds nothing. Nothing in A–K gives this. The deep sector has volume entropy in class K. The one-tick count is a property of the cut, not of an energy shell.
- With a true event horizon (K2) nothing comes back in. Then |I| = 1, and `supply` gives |S|^k ≤ |C|: the renewal coefficient is **zero** in the long run and the lifetime supply is at most the initial content. That is finite, but it is a volume count, about 2|V| log q.
- A fixed lattice Z³ has no event horizon for its microscopic influences. Expansion enters only through the emergent description. [reading]

**Universality [Lean], [proof].** `universal_iff`: equal stock per area iff equal T. At equal T, different record alphabets give the same capacity in nats, A·T·ln q, up to rounding. So what is universal, for a given rule and orientation of the surface, is the flow A ln q per tick.
A universal area coefficient follows only if every observer has the same T. The only distinguished value is T = 1 tick. No observation requirement forces it, since store E needs no renewal at all.

### 3.8 Is the route to gravity open?
**What is circular in GR.md.** The paper mostly says so itself; listed here for clarity.
- §2.3: the horizon, κ, the Schwarzschild–de Sitter area A(m) and the first law c²κ dA/(8πG) = −dm are taken from Einstein's equations. The slope of entropy in energy is this first law times the assumed density σ/ε².
- §3: G is an input. ħ = c³ε²/(4Gσ) only renames the unknown ε²/σ. The KMS time 2πc/κ is imported.
- §5: the 1/4 is 2π/8π, KMS normalisation over Einstein normalisation. The count cancels. It would be 1/4 for any count.
- Using S = A/4 or 10^122 (conditions C3, S1) to argue for gravity would therefore be circular.

**The heat-balance argument [literature, from memory – to be checked].** Given a Lorentzian metric, a conserved T_ab and the temperature ħκ/2πc, demand δQ = T δS with δS = η δA on every local causal horizon. Then T_ab k^a k^b = (ħη/2π) R_ab k^a k^b (c = 1) for all null k. If η is constant, Einstein's equation follows with G = 1/(4ħη) and Λ free. Conversely, Einstein's equation with constant G gives this balance with exactly that η wherever R_ab k^a k^b ≠ 0.
So, *given the metric, the flux and the temperature*, the missing premise is exactly: **a local response δS = η δA with one η for all points, directions and observers.** It is necessary and sufficient.

**The lattice flow count cannot be that η (L).** Let the entropy density of a patch with normal n be η₀f(n), f = max|n_i| (cells) or |n_1|+|n_2|+|n_3| (links). Take a fluid at rest in the lattice, T_ab k^a k^b = ρ+p for k = (1,n).
The balance requires R_00 + 2R_0i n_i + R_ij n_i n_j = 2π(ρ+p)/(ħη₀ f(n)) for all n. The left side is smooth on the sphere. The right side has kinks, at n_1 = n_2 ≥ |n_3| or at n_3 = 0. So no R_ab exists unless ρ+p = 0. ∎ This sharpens the remark in GR §3.2, where only a direction-dependent G is noted.

**Missing premises.**
1. A Lorentzian metric with local horizons, the same for all fields (emergent Lorentz invariance).
2. A local temperature ħκ/2πc for every accelerated observer. This is a property of the state. The counting measure does not supply it.
3. A conserved energy flux. The rounded rule has no exact finite-range local energy (SM, theorem *no local energy with real values*, q ≥ 5, d ≥ 2). It must be emergent.
4. An entropy that is a *stock* responding to energy, δS = δQ/T. Results A–G give a flow limit, and an upper limit. An inequality with slack fixes no geometry: every history with N ≤ cA satisfies it.
5. One η for all points, normals and observers. By H and L neither renewal nor the lattice count gives this.
6. Local equilibrium (no shear or expansion at the patch), and no volume contribution from the deep sector.

*Decision:* route (c) → gravity is closed as it stands, because T enters the coefficient and an inequality is not a heat balance. A thermodynamic route is not excluded. It would start from a derived state with an isotropic area law (3.6), not from record capacity.

## 4. Counterexamples and negative results
- Area bound from locality alone: false (B). With restoration or a causal diamond: false (3.2). For sustained storage: false (E).
- Marching fails for the rounded rule. In one dimension, q = 4, L = 4, only 4096 of 65536 contents are distinguished in 4 ticks, 49729 in 40 [finite]. So B is a property of the linear part, and D needs preparation.
- At density 2/7 the store fails (control).
- A calm region in a hostile vacuum is eaten from outside at 0.23–0.38 cells per tick (N28/B1, [numerical]). Its natural lifetime is then ∝ size. With T ∝ L the stock law gives a volume again.

## 5. Assumptions
Finite q; a finite region; two time slices; a known outside for reading; free control of the outside for writing. Lean covers any cross-section with a finite group. Section 3.8 imports general relativity, the Unruh/KMS temperature and Jacobson's argument. The link between lattice spacing and Planck length uses GR's own calibration.

## 6. Meaning
**For OI.** Structure §7.7 calls the holographic bound open. For microscopic contents the answer is **no**. With GR's calibration, A/4l_P² = 9σL² for a cube. The linear rule stores, writes and reads 2L³ ln q, which is larger from L = 6 on for every q and σ ≤ ln q. The rounded store exceeds it from L = 29 (σ = 1). A bound can hold only for a restricted class of emergent states, for instance through gravitational collapse, which must then not be used to derive gravity.
The table in Structure §7.7.4 ("A/4 law: structural consequence of partial-trace observation") is too strong. The trace gives a flow ∝ area. H-count supplies the area entropy.
**For the other two parts.** Use "area" only for rates. Without inflow (K2) the lifetime supply is finite but of volume size. K3 is needed for 10^122. For Bell or recurrence arguments the useful tools are `supply` and `fresh_forever`.
**The gem.** The clause "no internal supply" can be dropped, and size-independent fresh volume noise is impossible in a deterministic local world. Large quiet stores are therefore protected, not threatened, by locality.

## 7. Best next step
Ask which invariant or slowly changing laws of the rounded rule are not products, and whether their mutual information across a surface has an *isotropic* area coefficient. The small-noise vacuum of N28/B1, with nearly exact waves, is the candidate. Only such a state could supply premises 2, 4 and 5 together.

Files: `Volume.lean`, `Renewal.lean` (Lean 4.33 with Mathlib; axioms propext, Classical.choice, Quot.sound), `check.py` (about 1 s).
