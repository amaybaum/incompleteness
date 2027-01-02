# XE1: opponent's report on E1 (quantum universality)

*Research draft, nothing adopted. One AI opponent, files only.* Tags: [Lean] [proof] [finite] [numerical] [reading]. "Memory" = literature not looked up.

## 1. Result in short
- **Theorem 5 is true, but its written proof has two gaps.** §2 gives a complete short proof. It also shows more: no symmetry is needed when the best two ellipsoids of each carrier share one centre.
- **Theorem 2 is true** and its limit can be completed. It says less than E1's summary suggests (§3).
- **"The ceiling isn't reached" is wrong as a general sentence.** A quantum start with exclusive questions gives exactly 2√2 for every random choice of planes.
- **The strongest untested flow, hidden fast influence, fails in its smallest case.** It ends at 4 or falls towards 0. It doesn't stop at 2√2.
- **Recommendation: stop** universality as a selector of quantum mechanics.

## 2. Theorem 5
**Gaps.** (1) The pair part can split even if each carrier is irreducible (two turns in a plane), so one scalar b isn't enough. (2) The inner condition isn't convex once the centre may move. "Linear outside, convex inside" holds for a fixed centre only.

**Statement.** Take the best pair of similar ellipsoids c+E ⊂ body ⊂ c′+λE for A and for B. Assume that c = c′ can be chosen for each. Let Ω contain the product states and allow the product tests. Then 1+λ(Ω) ≥ (1+λ_A)(1+λ_B).

**Proof** [proof; averaging step in Lean, `Cert.average`].
1. *Contact weights.* Put the common centre at 0 and make E the unit ball. Tests read 1+⟨e,x⟩. At the optimum no small change of shape or of either centre helps. So there are weights μ on touching tests (|e| = 1) and ν on touching states (|x| = λ_A) with means E e = 0, E x = 0 and E xxᵀ = λ_A² E eeᵀ. For an irreducible symmetry group without a fixed direction they are simply the two orbits.
2. *Products.* Use μ_A×μ_B for tests w = (e, f, e⊗f) and ν_A×ν_B for states z = (x, y, x⊗y). Put v = (λ_A e, λ_B f, λ_Aλ_B e⊗f). All means vanish. All cross terms vanish, since each contains a mean. So E vvᵀ = E zzᵀ. On the pair part this is a product of two moment matrices; **whether that part splits plays no role.**
3. *Outside.* Let c+E_P ⊂ Ω ⊂ c′+λE_P be any choice, with quadratic form P. Then λ² ≥ E (z−c′)ᵀP(z−c′) ≥ E zᵀPz = E vᵀPv. Moving c′ only hurts.
4. *Inside.* For each w: ⟨w,v⟩ ≤ (1+⟨w,c⟩)·√(vᵀPv), and ⟨w,v⟩ = λ_A+λ_B+λ_Aλ_B =: C is constant.
5. *Average.* E⟨w,c⟩ = 0. The function 1/√t is convex, so 1 ≥ C/√(E vᵀPv) ≥ C/λ. ∎

- *Hidden pair numbers change nothing.* Forget them: this is a linear map, it sends similar ellipsoids to similar ellipsoids, and product tests don't see them. Ω itself need not be symmetric.
- The same proof works for n carriers: 1+λ ≥ ∏(1+λ_i).
- Checks: moments for four pairs of polygons; two irregular hexagons with point reflection only (1.2487 and 1.1754 give 3.8918); a free search over all ellipsoids and centres never got below the bound.
- *Open:* bodies whose best ellipsoids can't share a centre.
- *Reading.* The bound is reached by classical letters and by quantum systems. So it excludes rounding as the source of the pair, not quantum pairs. It separates neither classical from quantum.

## 3. Theorems 2 and 3
**Limit** [proof]. After division by the means, S is the mean of |g_i·Mh_j| over i, j. This mean is Lipschitz in M with constant mean|g|·mean|h|. The settings form a compact set for a fixed number m of accessible directions. Convergence at each M and a finite net give uniform convergence. The denominators converge in the same way. The best table is solved exactly for every weight and setting, so no uniformity over tables is needed. The same works for stable weights with α > 1, which have finite means. Theorem 3 is right as a lower bound.

**What it leaves out.**
- *Order of limits:* m is fixed, then N → ∞. With m = N the sharp questions return and S = 4 [finite].
- *Tables are chosen after the weights.* A table fixed before gives S → 0 [proof: variance ≤ 4/N² at fixed settings; Lipschitz net]. The values concern states prepared for the instrument.
- *Is the parent fair?* "All tables" is the largest pair body over cube-shaped carriers. So π/√2 bounds **every** pair law over cubes. But the cube is one carrier among many. It isn't "the" beyond-quantum world.
- *Three sides:* (π/2)² is computed at right angles. 500 random settings gave nothing larger beyond sampling error; a proof of the maximum is missing.
- *Quantum start.* E1 tested independent random observables of large matrices. Take instead D exclusive questions and measure along random directions, scaled to values ±1. Any right-angled pair a side gives S = 2√2 exactly, since (CHSH operator)² has top value 8 [proof; checked for D = 5]. Random directions become right-angled for large D. So the end value depends on the start *within* quantum theory too.

## 4. Flows not tested by E1
| Flow | Could it leave classical tables? | Finding |
|---|---|---|
| (i) undoable joint dynamics, few mean numbers | not between separated sides | means follow a closed classical law [memory, not proved here] |
| (ii) hidden fast influence | **yes**: outside the general barrier | most promising; decided below |
| (iii) weak contacts, environment never returns | no | theorem below: no selection |
| (iv) stationary or low-energy limits | no, if the sides don't influence each other | not computed |

**(ii) Tables** [finite, exact]. Side B learns A's setting (one hidden bit); both share a coin. All 16 sign tables occur, with no visible signal and S = 4. Mixtures fill the whole cube of tables. If each side reads majorities of three, S = 4 stays. Equal entries 0.9 and 0.707 fall below 2 and on towards 0. Nothing stops at 2√2.
A visible remainder of 2 % grows to 41 % in the majority of 729 copies. So grouping makes unscreened influence *more* visible. Screening must be exact, or have its own reason.

**(ii) Dynamics** [proof; numerical]. Store amplitudes as deviations from even chances. Hidden random permutations act on them as signed permutations. Every matrix unit is an average of signed permutations. So near the identity **every** real linear law occurs, up to a common loss. A quantum law is one choice. A 10 % random disturbance usually keeps one turning pair (451 of 500 runs), but two pairs with a common loss never survived (0 of 500); the slower loser wins. Chances are linear in the amplitudes, so there is no Born rule. This is a toy model, not a refutation of Slagle and Preskill. It gives no support to their stable fixed point.

**(iii) Theorem** [proof]. Let one contact act as T_ε = 1+εL+O(ε²) for both signs of ε and map the body into itself. After t/ε contacts the limit is e^{tL}, and it maps the body onto itself. *Proof:* T_{t/n}ⁿ → e^{tL}; the same holds for −t, which is the inverse. ∎
So the main part does become undoable, in **every** theory. It is unitary only if the body was already quantum. Finite classical letters have L = 0. Balls with 2, 3 or 5 numbers and classical rotors turn equally well [numerical for the balls]. After t/ε² contacts a random turn leaves a classical record.

## 5. "Not more than quantum" and permanent coarseness
**Q4.** Supported in part. *General:* local flows never lead from classical to nonclassical tables. *Not general:* the ceiling. It needs two sides, few and typical numbers, light tails, and tables linear in both. Heavy tails, m ~ N and hidden influence all pass it.
**Q5.** OI's finite observer doesn't supply the reason. Finite memory gives *few* numbers, not *typical* ones. A sharp question among N costs about log₂N bits to name; a random mixture needs N weights. Two sharp questions a side already give S = 4. What is needed is a **prohibition**: no body can address a fine question. That isn't derived.
Experiments with fine instruments come close to 2√2 [memory]. This refutes "cubes plus light random weights" (2.22). It doesn't refute the mechanism logically: a start that is already round stays at 2√2 at every fineness. But then roundness is put in, and coarseness explains nothing.

## 6. Verdicts
| Claim of E1 | Verdict | Correct wording |
|---|---|---|
| Proposition refuted for five flows | stands | "for these five; hidden influence and weak contacts fail too, in the smallest cases" |
| Theorem 1, Theorem 4 | stand | the ceiling is for two sides and linear tables |
| Theorem 2, π/√2 | stands, limit completed | "largest value over cubes, m fixed, state adapted to the instrument" |
| Three sides (π/2)² | value stands, maximum open | "reached at right angles" |
| Theorem 3 | stands | lower bound only |
| Theorem 5 | true, proof replaced | common centre is enough; symmetry isn't needed |
| "The ceiling isn't reached" | **wrong in general** | "not by classical or cube starts, nor in the runs with independent random observables; exclusive quantum questions reach it" |
| "Few typical numbers can't explain one carrier and the pair" | right, narrower | "rounding doesn't explain the pair; quantum pairs meet the bound with equality" |
| Universality explains at most why nature isn't more than quantum | **too strong** | "In the flows examined, coarse access gives at most a two-sided ceiling, under typicality. No examined flow selects quantum mechanics." |
| Coarseness needs a permanent reason | right | finite memory isn't one; a prohibition would be |

**Further round: none; stop.** Of all this one hook is worth passing on. The *prohibition* "readings of many copies never exceed S = 2" picks out the quantum agreement tables for two questions a side (E1, flow a). It is a requirement, not a flow, and it needs a physical reason.

Files: `check.py` with `check.log` (21 checks, a few seconds), `Cert.lean` with `lean.log` (no `sorry`, standard axioms). On paper only: the contact weights, the limits in §3, the theorem in (iii).
