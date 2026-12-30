# H1 – Causal horizon and recurrence

Rounded rule: X' = (R(sum of six neighbours) − X_old) mod q, R(m) = floor((m+1)/3). "Wave speed" = 1/√3 cell per tick. "Content" = the two slices on a region.
A1 is never used. K1, K2, K3 as in the brief. **K2µ** means: an event horizon *for all microscopic influences*, not only for waves.

## 1. Answer in five lines
1. A finite region returns, for all states of the world at one common time, **iff** its content is a function of a finite memory that updates itself. A finite region alone (K1, K3) never gives this. On Z³ the rounded rule forbids it for every finite region.
2. A strict event horizon (K2µ) gives it back in weakened form: the content becomes periodic after a transient, and lost facts stay lost. The price: finite content, a time-independent law and new cells whose content is fixed by the patch. The final cycle may be an empty patch.
3. The microscopic structure does **not** respect the emergent horizon. One changed cell can be read at one cell per tick for ever, √3 times the wave speed (Lean). In the wave-carrying noise vacuum this front is there, but its probability is 3^−t.
4. A bounded hidden speed k has its own horizon, k times larger, in every expanding background that has one for k = 1. Unbounded links have none. So "hidden for ever" needs bounded links, and it holds only behind the larger horizon.
5. A static lattice has no event horizon at all. Behind a strict one there is no hidden-to-visible influence, so (C1) and (C4) fail there. OI cannot use "inside/outside the strict event horizon" as its memory-bearing partition.

## 2. Results
| # | Statement | Hypotheses | Tag |
|---|---|---|---|
| 1 | Common return ⇔ finite self-updating summary | world map onto, finite content (K1 + density, or K3) | [Lean] `common_return_iff` |
| 2 | On Z³ (rounded rule, q ≥ 2) no finite region returns for all states | none | [proof] from kernel `rounded_no_wall` |
| 3 | Strict horizon: periodic after a transient, merged contents never separate, number of contents never grows | K2µ + finite content + stationary law + determined filling | [Lean] `patch_*` |
| 4 | Fresh inflow: return only if the inflow has no effect; never P-indivisible; entropy never falls | K1 + independent inflow | [proof] |
| 5 | Fresh inflow of full support: the counting law is the only limit, for every finite region of the rounded rule | as 4 | [proof] with kernel theorem |
| 6 | Content of a region recurs almost surely, mean time ≤ 1/P(content); all information about it can still be lost | K1 + invariant law, static lattice | [proof], known type |
| 7 | One changed cell is read at distance T after exactly T ticks, same background for all T, every q ≥ 2; earlier it is silent | prepared terrace | [Lean] `one_cell`, `silent` |
| 8 | Any bit string moves along an axis at one cell per tick | prepared terrace | [Lean] `ride` |
| 9 | Noise vacuum: beyond 0.690 cells per tick along an axis (1.194 wave speeds) an edit is exponentially invisible; at the very front exactly 3^−t | fair independent remainders | [proof]; [numerical] control |
| 10 | Horizon for speed k = k × horizon for speed 1, for every scale factor and every slower observer | bounded k, expansion supplied | [Lean] `inside`, `outside` |
| 11 | Σ1/a = ∞ (static lattice), or unbounded k: no horizon | – | [Lean] `no_horizon`, `all_speeds` |
| 12 | Microscopic horizon = octahedron around the wave ball, touching it on the 8 body diagonals. Volume and area 3√3/π = 1.654 times larger, cut links 6/π = 1.91 times | cubic rule in comoving cells | [proof] |
| 13 | Strict horizon as partition: (C1), (C4) fail | K2µ | [proof] |

**What OI drew from a finite total state set, and what comes back**

| Old result | Closed region | Strict horizon, blank or determined filling | Fresh inflow | Finite memory outside | Real infinite surroundings (rounded rule) |
|---|---|---|---|---|---|
| Common return φ^L = id, index L | yes | only after a transient | no | yes | no (2) |
| P-indivisibility over the recurrence cycle (needs one non-permutation step) | yes | on the final cycle, if two visible values survive and overlap | no, always P-divisible | yes | not from return. By echo in 3 steps for q=2, q=6 (SM §4.2) |
| CP-indivisibility (Main §3.2) | through the line above | same | not from this source | same | same echo cases |
| Finite deterministic description | yes | yes, exact forward | stochastic only | yes | no |
| Bijection as "restriction to the eventual image" | trivial | **physically realised** by the late patch | – | trivial | – |
| Counting law | selected | not favoured | **derived as attractor** (5) | selected | invariant; convergence open for the rounded rule |
| Cycle length, orbit capacity log₂p | yes | bound: number of contents | no | content × memory | no |
| N−M facts hidden; "one half" | needs K3 only, no return and no A1. One half only for N = 2M | same | same | same | same |
| Conserved energy shell, H-count | not supplied | not supplied | not supplied | not supplied | no local energy (SM §4.2) |

A closed region needs a wall. By result 2 the rule makes none that works in all states.

## 3. Statements and proofs

**3.1 Return [Lean].** φ: X → X onto, X of any size, see: X → C, C finite. *There is n > 0 with see∘φⁿ = see iff there are a finite K, e: X → K, σ: K → K, out: K → C with e∘φ = σ∘e and out∘e = see.*
Proof. ⇒: e(x) = (see x, see φx, …, see φ^{n−1}x) is a finite summary and σ is the cyclic shift. ⇐: φ is onto, so σ maps e(X) onto itself, hence permutes it and has finite order. ∎
The second half is Main's theorem. The converse is new here: a common return *is* a finite summary, with at most |C|ⁿ values. The theorem also holds on any class of states that φ maps onto itself.

**3.2 No region of Z³ returns.** If see∘φⁿ = see, the set {content = c} would be kept by n updates for every initial state. `rounded_no_wall` (Main repository, q ≥ 2) says such a set is empty or everything. ∎ For the selected linear rule the contents of a convex region become independent, which excludes return as well.

**3.3 Which surroundings.** Write c' = F(c,u) with inflow u. For a second-order rule every fixed u **permutes** the contents: (p,c) → (c, F−p).
* *Consequence.* The present content and the full inflow record together fix the first content. Nothing is lost to somebody who keeps the whole inflow record. Loss needs an unknown inflow, a finite memory, or cells that leave.
* *Finite outside memory* m, u = υ(m), m' = G(m,c): (c,m) is a finite summary, so 3.1 applies.
* *Fresh inflow* (independent, law ν, independent of the start): Γ_t = Γ₁ᵗ. This is P-divisible. Γ_n = 1 needs Γ₁ to be a permutation (stochastic-inverse lemma), so F(c,u) does not depend on u on the support of ν. Γ₁ is an average of permutations, hence doubly stochastic, so entropy never falls. ∎

**3.4 The counting law as attractor.** *Rounded rule on Z³, B finite, inflow fresh with full support. Then every initial law of the content tends to the uniform law.*
Proof. If not, some power Γ₁^τ has a proper closed set P. For a doubly stochastic matrix the complement is closed too. So content ∈ P before iff ∈ P after τ updates, for every inflow word, and thus for every initial state of the world. `rounded_no_wall` excludes this. ∎
ν need not be uniform. Main's Lemma 3 *selects* the counting law by a principle. Here it follows, but from fresh inflow, which real surroundings do not strictly give (SM §4.2, return of erased information). For the selected rule with uniform surroundings the content of a convex region is exactly uniform after ℓ+1 updates [Lean in SM: `no_return_independent`].

**3.5 Strict horizon [Lean].** *see(φx) = G(see x) with C finite. Then (a) there are T, p > 0 with see φ^{t+p}x = see φ^t x for all t ≥ T and all x; (b) equal contents stay equal; (c) the number of occurring contents never grows.* No property of φ is used, so φ may be a bijection.
*Why this models K2µ.* An event horizon says that nothing outside can influence the inside later. So the content inside is a function of the content inside before. Two additions are needed. G must not depend on time (exact de Sitter). Expansion at fixed cell size creates cells, and their content must be determined by the patch, for example blank.
*Arrow.* For any law of the start: H(c_{t+1}) ≤ H(c_t), and the lost part H(c₀|c_t) = H(c₀) − H(c_t) never falls. For any fact w the whole observable future gives I(w; c_t, c_{t+1}, …) = I(w; c_t), which never rises. These need only see(φx) = G_t(see x), so also hold for changing expansion. The world map stays reversible: what the patch loses is outside.
*Relation to earlier results.* "What finite capacity hides" says *some* facts are hidden, not which. With a strict horizon *this* fact is gone for ever, without a saturated port. SM §4.1.2 gives the same loss without a horizon, but only for the linear rule in uniform surroundings and a convex region. SM §4.2 shows that the rounded rule in static space does give facts back. There a true horizon, or unknown inflow independent of w, is needed.
*Limits.* The direction is put in with the horizon, not derived. With new cells in the *uniform* state entropy rises instead (3.3). So the fate of the patch depends on what new cells contain. Blank cells cost readiness log q each (SM §4.1.3).

**3.6 Recurrence without a finite universe.** Let the law of the world be invariant (independent uniform values are, for both rules). By Poincaré and Kac, a content c with probability P(c) comes back for almost every state, with mean time at most 1/P(c), i.e. q^{2|V|} for the uniform law. The times depend on the state of the world, so no Γ_n = 1 follows (already noted in the A1 records). *The content recurs, the information need not.* This needs a static background. With a strict horizon and an invariant law, G would permute the occurring contents, so nothing would be lost.

**3.7 Terrace [Lean, `Terrace.lean`].** Let m: Z → Z rise by 0 or 1 per layer. *X_t(x,y,z) = 1 if x + m(z+t) ≥ 0, else 0, solves the rounded rule on Z³ for every q ≥ 2.*
Proof. Let s = x + m(z+t) and let d₊, d₋ ∈ {0,1} be the rises above and below. The neighbour sum is 2[s≥0] + [s+1≥0] + [s−1≥0] + [s+d₊≥0] + [s−d₋≥0]. For s ≥ 1 it is 6, for s = 0 it is 4 or 5, for s = −1 it is 1 or 2, for s ≤ −2 it is 0. R gives [s+d₊≥0] + [s−d₋≥0] each time. ∎ (A bounded case of the ramps in N28/B1, J, there on the integers without wrap.)
*One cell.* Let m = −1 up to layer 0 and 0 above. Change only the cell (0,0,0) from 0 to 1. Inside the cone of (0,0,−T) the changed state equals the terrace with the kink one layer earlier. So that cell reads 1 at tick T instead of 0, for every T. By `cone` nothing can be seen earlier. ∎
Hence on Z³ there is no event horizon along an axis: a change at any distance T is read at tick T.

**3.8 Noise vacuum.** *Let the remainders ρ = (neighbour sum mod 3) be independent and fair, in space and time.* This holds exactly for N ticks in the unwrapped rule when slice 1 is independent and uniform on 3^N consecutive integers.
(Proof of that: write slice 1 in base 3. ρ_t depends on digits 0..t−1, and on digit t−1 through Aᵗd_{t−1} mod 3. The transpose of Aᵗ is multiplication by a nonzero Laurent polynomial over F₃, hence injective, so ρ_t is fair and independent of the lower digits, thus of all earlier ρ.)
Let e be the difference of two runs, m its neighbour sum. Then e_{t+1} = R(ρ+m) − R(ρ) − e_{t−1}. R is monotone and its increments sum to m over ρ = 0,1,2, so the mean of |R(ρ+m) − R(ρ)| is |m|/3. Hence E|e_{t+1}| ≤ ⅓Σ E|e_t(neighbours)| + E|e_{t−1}|.
Weight by exp(μ·r): Σ_r e^{μ·r}E|e_t(r)| ≤ K e^{ω(μ)t}, sinh ω = ⅓Σcosh μ_i. For μ = 2.465 along an axis ω/μ = 0.6891. **So the probability that any cell with r₁ ≥ vt differs is at most K·exp(−2.465(v−0.6891)t).** The distance between the laws of any reading there obeys the same bound. The analogous numbers are 0.6199 for face diagonals (1.074 wave speeds) and 1/√3 for body diagonals.
At the front cell (t,0,0) only one neighbour can differ, and it passes with probability 1/3. After a one-unit edit the front lives with probability exactly 3^−t. ∎

**3.9 Horizons.** Steps are at most k/a_s in comoving length, χ(t) = Σ_{s≥t} 1/a_s. *An observer with speed v ≤ k and limit position L can be reached from x at t if |x−L| < kχ(t), and only if |x−L| ≤ kχ(t).* [Lean]
In the continuum: comoving radius k∫_t^∞ c dt'/a, and kc/(aH) in de Sitter; physical radius kc/H, constant in time. Volume k³, area k². The centre is the limit point, so the observer's own motion does not matter.
*Preferred frame.* The formula assumes that "speed k" is measured in the comoving frame (H-frame of GR). There is then one global time order and no causal loop. This breaks de Sitter symmetry down to the symmetries of the flat slicing, including the one that keeps physical distances fixed. So the k-horizon is stationary and the same for all comoving observers. With the *static* frame of one observer instead, dr/dt = k·c(1−H²r²/c²), and nothing crosses r = c/H for any k, even infinite. But that frame singles out one centre. **So the size of the hidden-influence horizon is a statement about the preferred frame.** (Known in Lorentz-violating gravity as a separate or "universal" horizon [literature, from memory – to be checked].)
*Lattice shape.* After T ticks the cone is |x|+|y|+|z| ≤ T; the wave ball has radius T/√3, exactly the inscribed ball. Ratio (4/3)T³ / (4π/3)(T/√3)³ = 3√3/π, not k³ = 5.2.
*What plays the role of expansion?* A rule that is the same at every tick and transmits somewhere has none (3.7). One needs Σ(reach per tick, in comoving cells) < ∞. Two ways: links that act ever more rarely, or new cells inserted in every gap. With insertion rate h per tick a signal of k cells per tick crosses only gaps below k(1+h)/h. OI's rule contains neither. A graph that depends on the state (SM §3.1) would allow it, but no rule for it is given.

**3.10 Strict horizon against (C1), (C4).** Let V be everything inside the microscopic horizon and H the rest. Then V' = G(V). No visible transition depends on H, so (C1) fails, and equal present contents have equal futures, so (C4) fails. Correlations in the initial data do not help. ∎ If new cells are filled freshly the process is Markov and (C4) still fails.

**3.11 A Bell remark.** Take wings that a later observer can both see; their separation at t can approach 2χ(t). If k < 2, some such pairs exceed kχ(t). No hidden influence from one setting ever reaches the other wing, however long one waits. Under the other hypotheses of Main §3.3 (screened, independent settings) |S| ≤ 2 for them. The bare rule has k = √3 at most. Main's laboratory case needs about 17. [proof under those hypotheses]

## 4. Negative results and controls
* Finite capacity alone gives no return and no permanence of a chosen fact.
* A toy world with *one* reversible rule shows all three behaviours. Only the state of the reservoir differs. Blank: contents 16, 8, 4, 2, 1, entropy falls. Uniform: entropy rises to the counting law. Finite loop: common return, P-indivisible. So on a fixed lattice "no inflow" is a property of the state, not of the rule. Only a causal horizon makes it structural.
* In that toy the final cycle is a single blank state. Eventual recurrence can be empty.
* In the uniform state an *added* change is unreadable for one-history readers at any speed (SM §4.2). Influence outruns waves; readable influence there is nil.
* The transient in 3.5 can be as long as the number of contents, far beyond any test.
* I first compared volumes by k³. For the cubic rule this is wrong (3.9).

## 5. Assumptions
* Imported physics: expansion, a(t), de Sitter geometry. With Ω_m = 0.315, H₀ = 67.4: event horizon 16.7, particle horizon 46 Gly comoving. For k > 2.8 all matter ever seen can still influence us by hidden links; for k = 17 the horizon is about 284 Gly.
* 3.8 needs the narrow noise vacuum. At fixed q it wears out (N28/B1), so the bound is proved for limited times only. Persistence for cheap noise is only measured there.
* 3.7 needs a prepared terrace. One background must be infinite for all T, or of size about T for one T. No stability is shown.
* K3 from gravity is not needed in 3.5: K2µ and finite cell density suffice.

## 6. Meaning
* **For OI.** The hypothesis that replaces "finite universe" is not the cosmic horizon as such. It is *bounded hidden speed plus expansion*. (Range R cells per tick means k = R√3 at most.) Bell completions with unbounded links remove both the recurrence of 3.5 and "hidden for ever".
* GR §2 uses the horizon of waves. Between c/H and kc/H there are cells that waves cannot connect to us but microscopic influences can. This shell is the only place behind the wave horizon that could satisfy (C1) and (C4). In the noise vacuum its effect is exponentially small in distance beyond 1.194 (axes). The alternative is to put the hidden sector inside the patch.
* The capacity count of a "causal boundary" is ambiguous by 1.65 in area or 1.91 in links. GR's formula for ħ is unaffected, since area cancels.
* A warning: terraces are readable signals at √3 times the emergent light speed. If such patches can be prepared, emergent no-signalling is not exact in this rule.
* **For H2.** Lifetime supply depends on what new cells contain: determined filling gives none, uniform filling gives unlimited noise that carries no past facts. **For H3.** An area bound must say which horizon it counts.

## 7. Best next step
Write one reversible local rule with cell insertion and decide what new cells contain. Then test whether the wave speed, the microscopic speed and 3.5 survive together. Second: decide whether a terrace patch can be made and kept inside the noise vacuum.

Files: `Terrace.lean` (core Lean), `Horizon.lean` (Mathlib), `check.py` (3 s), `explore/`.
