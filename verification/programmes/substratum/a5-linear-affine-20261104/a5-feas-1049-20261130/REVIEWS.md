# Independent reviews of the A5 feasibility study

The full texts of the independent non-author model reviews of this unit, in the order delivered. For each review the message the reviewer returned to the coordinating session is given, followed, where the reviewer wrote a separate review file, by that file. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** 7 local path references, each marked inline as "[local path redacted]", and 1 local git ref name, marked "[local ref name redacted]".

**Normalizations.** 96 headings inside the reviews are rendered as bold labels. No other character of a delivered text is changed.

***

## 1. Review of the dependency audit, with the active-thread dependency check: audit draft (sha256 `0684f4e8…`), written at `main` `1430568f`. Verdict: overall verdict ACCEPT-WITH-CORRECTIONS

Delivered to the coordinating session at 2026-11-30 19:41 UTC.

**Message as delivered.**

**Review of the A5 dependency audit: overall verdict ACCEPT-WITH-CORRECTIONS. No step of any active thread needs to pause.**

The review file is `[local path redacted]`, sha256 `6cbf637f7129eb4fbdd2cba8617ce0891fd575258a413da6ca143c5192b8ede9`, 200 lines. It contains no local paths, no `---` rules, no CR and no invisible characters, and it is written in neutral register. It gives exact old → new corrections to the audit for each item. All line citations were checked at `1430568f`.

**Task A**

**F1: CONFIRMED-WITH-QUALIFICATION.**
- No step of SM's observer-level route uses A5, either directly or through a cited lemma or kernel module. That covers Theorem 1a, Lemma 1c, Corollaries 1a/1b, Theorem 1, SM:312, Proposition 4b and Theorems 4, 5 and 7. The cited Lean modules contain pure mathematics.
- **What Koopman linearity actually derives (Theorem 1a, Lemma 1c (i)/(ii)):**
  - an exact projection identity with memory kernels;
  - cubic-symmetry equivariance of those kernels;
  - isotropy of any quadratic term that survives (Corollary 1a).
- **What carries the physics is posited at observer level.** The main posit is an exact memoryless second-order linear closure of the site fields (Lemma 1c (iii): K_0 = −I, K_{m≥1} = 0). This is emergent physical linearity, not Koopman linearity.
  - Neither a generic bijection nor the exact mod-q linear rule supplies this closure exactly, because the mod-q update is a sawtooth function of the real coordinates.
  - The closure presupposes neither a linear nor a nonlinear substratum.
- **Missing from F1:** SM itself states the gauge results at substratum level.
  - SM:428 and SM:511 place the U(3)×U(2)×U(1) stabilizer "at the substratum … before any trace-out". On that reading the substratum carrier must be complex-linear.
  - The determination Proposition (SM:1432) fixes "linearity stipulations" in the substratum constitution.
  - So SM is internally inconsistent about the level, and F1 holds only on SM:312's reading.

**Level-preservation criterion (§4.2): CONFIRMED-WITH-CORRECTIONS.**
- The memory-cited [O] fact is: a map commutes with every reduction mod 2^m exactly when it is 1-Lipschitz for the 2-adic metric, and integer polynomials have this property. It follows in two lines from the definition of the metric, so it can be relabelled [EA].
  - It holds for integer *coefficients*, not integer-*valued* polynomials: x(x−1)/2 fails at the first level.
- An affine map preserves the cosets of 2^m·V, not the subgroup itself.
- A single B1 rule reads only its one fixed level m; the audit's "from arbitrarily deep levels" applies only to B2 and FIXED-SCALE-1.
- W1 is confirmed and holds more widely: for every q = 2ⁿ (n ≤ 16) and every level m, changing one neighbour from 0 to 2^m changes the output mod 2^m.

**Affine extensions.**
- R7 is CONFIRMED, with one precision: the affine channel is the linear channel conjugated by the Weyl translation X^{c_V}. Weyl images pick up signs, so Lemma 2 (iii)'s "with no phase" no longer holds; the criterion and corollaries are unchanged.
- R20 is CONFIRMED.
- R5, R9, R25 and R28 are confirmed.
- R12 is conditional: A6 compatibility needs an offset-transport law the corpus does not state.
- R24 is corrected: the kernel route needs only a fixed point, and the rounded rule has one (F(0) = 0).
- R23 is not an exception for affine dynamics, because BFSS is non-affine. It fails only if A5 is weakened to approximate linearity.
- F6's corrected count: affine dynamics suffices unconditionally in 8 of the 11 positive rows (R5, R7, R9, R17, R20, R23, R25, R28). R24 holds for a restricted class, and R11 and R12 hold only under unstated readings.

**Computations**
Each check is a standard-library script with exact arithmetic, run with `python3 -I`. The countercontrols are non-vacuous. My first C4 countercontrol matched vacuously; I moved its offset before the recorded run.

| Script | sha256 of script | sha256 of output |
|-|-|-|
| `c1_level_preservation.py` | `cfcc5029…e12a` | `e4ece26b…ced2` |
| `c2_w1_rounded.py` | `0ae61705…b0e0` | `a2d914bc…19b2` |
| `c3_f2_product_models.py` | `ce22e850…c8c3` | `028a7def…c3ac8` |
| `c4_affine_rows.py` | `79ef7c7b…650a7` | `f2df5ae0…a03cea` |

All are in the same `a5rev` directory; full digests are in the review file.

**Task B: no undisclosed material A5-dependent premise in any thread**

| Thread | A5-dependent material | Disclosed? | Material? |
|-|-|-|-|
| BRIDGE-2 | Several items, all disclosed except one EVIDENCE row citing `ensemble_underdetermined`, which assumes A5. No link consumes that row. | Mostly | No; verdict is GAP. Recommend adding the hypothesis to that row. |
| BELL-PHYS | None. The Bell corollary reads the nearest-neighbour stencil, not additivity, and H-Bell is out of scope. | n/a | No |
| AOP-INTERFACE-2 | None | n/a | No |
| COMPLEX-PHYS | Λ-L cells rely on linearity at the lift, labelled as approximate linearity, never fundamental. | Yes | No |
| APPROX-2 | None | n/a | No |
| SUBSTATE-1 | Results about the linear wave map, used only as countermodels and explicitly scoped. | Yes | No |
| GRAV-PHYS | GR:128's linear criterion and the Main:298 linear update decide two sub-branch rejections (uniform law; H-CONE-EM). The scope is stated in PLAN and S3 but not in the VERDICT-S5 label lines. | Partly | No; headline is OPEN-STEP + NO-CONSUMER. Recommend scope wording before landing. |

**Read-only breach**
I wrote to the local checkout once in error: I created five local refs under `refs/review/` pointing at the fetched PR heads. I deleted them straight away, and none remain. No push or other remote or GitHub write was made.

**Full review file** (sha256 `6cbf637f7129eb4fbdd2cba8617ce0891fd575258a413da6ca143c5192b8ede9`, as delivered).

**Independent review of the A5 dependency audit (#1049): F1, the level-preservation criterion, the affine extensions, and the active-thread dependency check**

**0. Standing**

- **Reviewer.** Independent model reviewer; not the author of the audit. Read-only: no git or GitHub write, no manuscript, Lean, premise or registry change.
- **Authority.** Owner decisions at #1049 comment 7289373663 (`amaybaum`, coordinating session, 2026-11-30): independent review of F1, the level-preservation criterion and the affine extensions; active-thread dependency check, pausing only a specific step if a material dependency problem is found. No A5 retirement, replacement premise or SUBSTATE-NL work is authorized, and none is proposed here.
- **Material.** The audit draft `A5-DEPENDENCY-AUDIT.md`, sha256 `0684f4e8a3aaa4c5dff5532978623eab2837d4d5ab2aa4ad5ddbc7bc9203df26`, written at `main` `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` (D). All line citations below (`Main:n`, `SM:n`, `Sub:n`, `GR:n`, `Str:n`) are to `papers/*.md` at D and were read there.
- **Verification level.** Minimum sufficient, as directed: source reading at D, hand algebra, and four small exact computations (standard library only, run with `python3 -I`), listed in §4 with script and output digests. No Lean build. Evidence labels: [K] kernel on `main`; [EA] exact algebra; [EC] exhaustive finite computation; [P] paper derivation; [O] external, not re-read.
- **Five notions of linearity** (owner, Q3), used throughout: *fundamental update linearity* (A5, `def A5`: additivity of the substratum map F); *affine dynamics* (`AFF`); *cross-level linearity* (linearity of the map from substratum observables to observer-level observables, for instance a conditional expectation); *Koopman linearity* (linearity of f ↦ f∘φ, automatic for every bijection); *emergent physical linearity* (an observer-level dynamics that is itself a linear evolution law on a physically identified field).

**1. Task A, item F1: the observer-level route and A5**

**Verdict: CONFIRMED-WITH-QUALIFICATION.**

**1.1 Step-by-step trace (SM at D)**

| Step | What it uses | A5 or a consequence of A5? |
|-|-|-|
| SM:222 setting | The substratum bijection is fundamental; "a real/complex wave operator is an observer-level lift whose derivation must be stated separately" | No |
| Theorem 1a (SM:242 to :248) | Koopman operator U of any bijection; a linear projection P; [U, R_g] = [P, R_g] = 0. The proof is block algebra (Mori–Zwanzig) | No. Uses Koopman linearity and cross-level linearity of P. The commutation [U, R_g] = 0 requires the substratum map to commute with the spatial symmetry, which is the isotropy posit, not A5 |
| Lemma 1c (i), (ii) (SM:252, :254) | An invariant measure (counting measure, which every bijection preserves, or the stated hypothesis H-μ(φ,Θ) on ℤ^d); P_μ a conditional expectation; block inversion of λ − U | No |
| Lemma 1c (iii) (SM:252) | "the standard second-order companion realization of Theorem 1": U = ((A, −I), (I, 0)) on (current field, retarded register), K_0 = −I, K_{m≥1} = 0 | No A5. This is a posited observer-level linear dynamics (see §1.3) |
| Corollary 1a (SM:258 to :266) | Translation invariance and O_h equivariance of a scalar kernel; moment conditions | No. Kernel `ohInvariant_iff`, `rem_littleO`, `rem_bigO` (`OIBridge/CubicIsotropy.lean`) are pure invariant theory and analysis; the module imports no substratum structure |
| Corollary 1b (SM:270 to :276) | Observer-level Markov part scalar, translation invariant, nearest-neighbour, O_h-equivariant, constant-preserving; observer-level centre-freeness p_0 = 0 | No. All posited at observer level; SM:276 states the conditionality |
| Theorem 1 (SM:278 to :282) | Corollary 1b plus "the reversible second-order temporal update" | No A5; the temporal form is posited at observer level |
| SM:312 multi-component update | "stated on the observer-level branch of Corollary 1b ... observer-level field values, not the ℤ/qℤ alphabet"; the K-component linear update, D = −I_K, C = 0, M^(j) = M | No A5 on this reading; the linear form is posited at observer level |
| Theorem 4, Lemma 4a (SM:318 to :332) | Plane waves of the posited matrix branch | No |
| Proposition 4b (SM:334 to :336) | M = μI_6; "the finite-alphabet rule act[s] identically and independently on the six components"; counting measure; component-complete observer | No A5. It uses a substratum-level product hypothesis (component independence), which is not additivity |
| Theorem 5, Theorem 7 (SM:340 to :376) | H-link, H-cust; Schur's lemma; character computation (kernel `theorem_7` and others in `OIBridge/LinkDecomposition.lean`, `QuarterTurn.lean`, `Averaging.lean`, pure representation theory) | No, on the SM:312 reading |
| Local promotion (SM:114; Sub:163) | A6, covariance with the link coupling transported | Not A5 of F as such, but the kernel's A6 interface is typed additively: `linkF N M c i = Σ_j M i j (c j)` with `M : ι → ι → (V →+ V)` (`OIBridge/BackgroundIndependence.lean`), so the kernel's link-coupled update is additive by construction (audit row R12) |

**1.2 Places where the corpus states the same results at substratum level**

The trace finds three passages that the audit's F1 does not list, in which SM itself places linearity at the substratum:

- **SM:428** (Remark, the substratum–emergent layer split): "The SM gauge group ... lives at the substratum: on the H-link + H-cust branch it descends from the commutant (stabilizer) U(3) × U(2) × U(1) of the O-equivariant condensate Σ ..., a literal algebraic structure on the lattice, existing before any trace-out is performed." A unitary stabilizer acting on the components of a substratum configuration requires a complex-linear structure on the substratum carrier, which ℤ/qℤ does not carry; on this reading the gauge construction presupposes a linear substratum (stronger than A5).
- **SM:511**: "At the bijection level, V_K = V_3 ⊕ V_2 ⊕ V_1 is correct and the stabilizer U(3) × U(2) × U(1) acts block-diagonally on it." Same reading.
- **SM:1432** (the determination Proposition, which the audit places in R11): "Fix the substratum constitution C — the spatial dimension, the Bravais type, the wave-equation dynamics with its nearest-neighbor and linearity stipulations, and the alphabet". As stated, the Proposition takes substratum linearity as an input.

SM:312 and SM:428/:511 therefore place the gauge construction at different levels. F1 holds for the SM:312 reading; it does not hold for the statements at SM:428, :511 and :1432 as written. This is a cross-document consistency finding inside SM (§A.25 step 2), not a refutation of F1.

**1.3 What the route establishes without A5, and what carries the physics**

**Derived, for every bijection (Koopman and cross-level linearity only):**
- the exact projected identity with memory kernels K_m = B D^m C, and the O_h equivariance of every kernel when φ and P commute with the symmetry (Theorem 1a);
- invariance of the canonical Markov part under measure-preserving visible-fixing relabellings, and the reading of the observer dispersion as the zero set of the resummed Schur complement 𝒟(λ) on finite configuration spaces or Fourier fibres (Lemma 1c (i), (ii));
- for any scalar, translation-invariant, O_h-equivariant kernel with finite second moment, isotropy of the quadratic symbol (Corollary 1a); this is negative content and fixes neither sign nor nonvanishing of the quadratic coefficient (SM:264).

**Posited at observer level (what carries the physics):**
1. *Exact memoryless second-order linear closure* of a site-indexed real observable family: K_0 = −I, K_{m≥1} = 0, D = 0 (Lemma 1c (iii), "the reversible second-order temporal update" of Theorem 1). This is emergent physical linearity. It is not a consequence of Koopman linearity: Koopman linearity makes U linear on the space of all functions of the state, but the companion form requires the span of the site-linear observables to be exactly U-invariant. For U x_i = x_i ∘ φ to be a real-linear combination of coordinate functions, the update must be real-linear in those coordinates. A generic bijection does not satisfy this, and neither does the exact mod-q linear rule, whose update (αΣx_j − x_i′) mod q is a sawtooth, not a linear function, of the real-valued coordinates [EA, elementary]. The posit therefore presupposes neither A5 nor a non-linear substratum; it is a linearity hypothesis about the trace-out that no rule is shown to satisfy (SM:232).
2. Scalar field, nearest-neighbour locality and constant preservation of the Markov part (Corollary 1b). Constant preservation is automatic for the canonical projection P_μ (U1 = 1, P_μ1 = 1); nearest-neighbour locality is not (SM:226).
3. Observer-level centre-freeness p_0 = 0 (SM:276).
4. Nondegeneracy b_A ≠ 0, supplied by the normalized branch (SM:268).
5. For the gauge chain: the observer-level K-component linear update (SM:312), H-link with m = 1, H-cust's condensate clause, the charged matter action, and A6 for the local promotion.

**Owner's caution applied.** The mathematical fact that every reversible system induces a linear Koopman evolution enters the route only at Theorem 1a and Lemma 1c (i), (ii). It yields an exact identity with memory, not a wave equation. Every step from that identity to the massless Klein–Gordon branch, the 1/√d speed, the 2σ/15 coefficient, the Lorentz argument, Theorem 6's mode count and the six-link stabilizer consumes item 1 and items 2 to 5 above, all posited at observer level, together with the open bridge SM:232. The route therefore establishes that these results are *conditional on observer-level hypotheses that do not reference A5*; it does not establish that the observer-level wave or gauge dynamics is physically realized by any substratum, linear or not.

**Not checked here.** F1's last sentence cites A5-PHYS §5.1 and (h3), which are off `main` (PR #1690). This review did not read them; F1's conclusion about SM does not depend on them.

**1.4 Corrections to the audit text (old → new)**

1. §1.6 F1, second sentence.
   - Old: "They consume Koopman linearity, which holds for every bijection, and observer-level hypotheses posited at that level."
   - New: "They consume Koopman linearity, which holds for every bijection, only in Theorem 1a's exact projection identity and in Lemma 1c (i) and (ii). Every step that turns that identity into a wave or gauge law consumes observer-level hypotheses posited at that level, chiefly an exact memoryless second-order linear closure of a site-indexed observable family (Lemma 1c (iii): K_0 = −I, K_{m≥1} = 0). That closure is emergent physical linearity, not Koopman linearity, and it is not supplied exactly by a generic bijection or by the exact mod-q linear rule."
2. §1.6 F1, third sentence.
   - Old: "A5 enters the propagation and gauge results only through Sub:159's substratum-level form selection (R9) and through the offset reading of the stabilizer (A5-LA D3)."
   - New: "A5 enters the propagation and gauge results through Sub:159's substratum-level form selection (R9), through the offset reading of the stabilizer (A5-LA D3), and through SM's own substratum-level statements of the gauge results: SM:428 and SM:511 place the U(3) × U(2) × U(1) stabilizer at the substratum before any trace-out, and the determination Proposition (SM:1432) fixes 'linearity stipulations' in the substratum constitution C. On SM:312's observer-level reading these are not consumed; as stated at SM:428, :511 and :1432 they are, and the two readings are inconsistent within SM."
3. §1.2 row R10, column "How it uses A5", the hypothesis list.
   - Old: "The hypotheses are a Koopman operator of a bijection, a linear observer projection, and observer-level conditions: scalar, translation-invariant, nearest-neighbour, O_h-equivariant, constant-preserving Markov part, observer-level centre-freeness, reversible second-order temporal form"
   - New: "The hypotheses are a Koopman operator of a bijection commuting with the spatial symmetry, a linear observer projection commuting with it, an invariant measure (counting measure, or H-μ(φ,Θ) on ℤ^d), and observer-level conditions: scalar, translation-invariant, nearest-neighbour, O_h-equivariant, constant-preserving Markov part, observer-level centre-freeness, nondegeneracy b_A ≠ 0, and an exact memoryless reversible second-order linear closure (K_0 = −I, K_{m≥1} = 0)"
4. §1.2 row R11, column "How it uses A5", append after "(c) ...":
   - New text: "; (d) SM:1432 states linearity as part of the substratum constitution, and SM:428 and SM:511 place the stabilizer at the substratum, which presupposes a complex-linear substratum carrier."
5. §5 question 1.
   - Old: "SM's observer-level route (R10, R11), which does not consume A5"
   - New: "SM's observer-level route (R10, R11), which does not consume A5 on SM:312's reading but is restated at substratum level at SM:428, :511 and :1432"

**2. Task A, item 2: the level-preservation criterion (§4.2)**

**Verdict: CONFIRMED-WITH-CORRECTIONS** (all four claims hold; three statements need precision).

**2.1 Every additive or affine rule over ℤ/2ⁿ preserves each digit level**

- **Additive.** Any group endomorphism f of V = (ℤ/2ⁿ)^Λ satisfies f(2^m v) = 2^m f(v), so 2^m V is fully invariant and f descends to V/2^m V. This holds for Λ infinite as well. [EA] Exhaustive control C1a: all 4096 endomorphisms of (ℤ/8)² (integer 2 × 2 matrices mod 8), levels m = 1, 2: zero failures of subgroup invariance and zero failures of affine descent.
- **Affine.** An affine map x ↦ Ax + c does not map 2^m V into itself unless c ∈ 2^m V; it maps each coset of 2^m V into a coset, which is what descent to the quotient requires. The audit's "an affine map does as well" is correct in conclusion and imprecise in statement.
- **Inverse.** The inverse of an additive or affine bijection is additive or affine, so the backward step also descends, as NATIVE-PADIC-1's forward-and-inverse statement requires.
- **Scope.** Digit levels exist inside one site only when q has a prime-power factor p^k with k ≥ 2; for q = p^k the same argument holds with p^m V. For prime q there are no intra-site levels.

**2.2 Integer-polynomial nonlinear rules also preserve it; the external fact**

- **The fact cited from memory** ([O] in §4.2 and §6) is: *a map on ℤ₂ (or on ℤ/2ⁿ) commutes with every reduction mod 2^m if and only if it is 1-Lipschitz for the 2-adic metric, and integer polynomials are such maps.*
- **Check.** The equivalence is immediate from the definition of the 2-adic metric: |f(x) − f(y)|₂ ≤ |x − y|₂ says exactly that x ≡ y mod 2^m implies f(x) ≡ f(y) mod 2^m for every m. A polynomial with integer coefficients has the property because x ≡ y mod 2^m implies x^k ≡ y^k mod 2^m. This holds in several variables, so a site update F given by integer-coefficient polynomials in the neighbour values, in the second-order form x(t+1) = F(x(t)) − x(t−1), descends to every level in both time directions. The fact is therefore [EA], not [O]. (In the literature these maps are the compatible maps, or T-functions; the naming is [O] and nothing rests on it.)
- **Precision required.** The statement holds for integer *coefficients*, not for integer-*valued* polynomials: x(x − 1)/2 is integer-valued and fails at level 1 (0 ↦ 0, 2 ↦ 1). The 1-Lipschitz class is strictly larger than the polynomial class.
- **Computation C1.** C1b: 40 of 40 random integer-coefficient polynomials in three variables of degree ≤ 3 are compatible with every level on (ℤ/16)³. C1c (countercontrols): x(x − 1)/2, ⌊(x + 1)/3⌋ and a bit swap are not compatible. C1d: on all 256 maps ℤ/4 → ℤ/4, compatibility and the 1-Lipschitz property agree in all 256 cases (64 compatible).

**2.3 FIXED-SCALE-1, B1 and B2 are 𝔽₂-linear on product levels and transfer information across levels**

- **Confirmed** from the definitions on `main` (`recursive-substates/README.md` rows B1, B2; `fixed-scale-skew/REPORT.md`, T(a, r, c) = (a ⊕ r ⊕ c₀, r, Sc)). Computation C3: B1 for m ∈ {1, 2, 3, 5}, cyclic B2 for n ∈ {3, 5, 8} and cyclic FIXED-SCALE-1 for L ∈ {3, 5, 7} are exhaustively 𝔽₂-linear; B1's readout b₀ depends on b_m; B2's coordinate 0 at time t equals initial coordinate t; FIXED-SCALE-1's a_t equals a₀ ⊕ (t mod 2) r ⊕ c₀ ⊕ … ⊕ c_{t−1}, so it depends on c_{t−1}. Read as digits of ℤ/2ⁿ, B1 and B2 are not compatible with the digit quotients.
- **Why linearity does not suffice there.** In an 𝔽₂-vector space the only fully invariant subgroups are 0 and V, so product-coordinate levels are never fully invariant; a linear map need not preserve them. This supports the audit's "for product-coordinate levels it is not sufficient".
- **Precision required.** "they transfer information from arbitrarily deep levels" overstates B1: a single B1 rule reads the one fixed level m it is built with (README: "Only the specified finite level m is accessed"); B2 and FIXED-SCALE-1 read successively deeper levels over unbounded time.

**2.4 Witness W1 for the rounded rule**

- **Confirmed.** R_q (SM:294: x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q on representatives 0, …, q − 1, six neighbours at d = 3), q = 4, previous value 0, all neighbours 0 except one set to 0 or 2: outputs 0 and 1, whose low bits differ, while the inputs agree mod 2.
- **Strengthening (C2).** For every q = 2ⁿ with 2 ≤ n ≤ 16 and every level 1 ≤ m < n, changing one neighbour from 0 to 2^m changes the output mod 2^m, so deeper digits reach every low level in one step, including at SM's q = 2^16. At q = 4, every one of the 128 mod-2 classes of single-site inputs (previous value and six neighbours) has a non-constant low output bit; the linear controls (α = 1, α = 3) have none.
- **Scope.** W1 is a one-step, single-site statement. Multi-step cross-level transfer for R_q remains unexamined, as the audit states.

**2.5 Corrections to the audit text (old → new)**

1. §4.2, first bullet.
   - Old: "On (ℤ/2^n)^Λ every additive map is ℤ-linear and maps 2^m·V into itself, because 2^m V is a fully invariant subgroup; an affine map does as well. Hence every A5 or `AFF` rule descends to every quotient mod 2^m, and deeper digits never reach a readout that factors through it [EA-here, standard]."
   - New: "On (ℤ/2^n)^Λ every additive map is ℤ-linear and maps 2^m·V into itself, because 2^m V is a fully invariant subgroup; an affine map x ↦ Ax + c maps each coset of 2^m V into a coset. Hence every A5 or `AFF` rule, and its inverse, descends to every quotient mod 2^m, and deeper digits never reach a readout that factors through it [EA]. For q = p^k the same holds with p^m V; for prime q there are no intra-site levels."
2. §4.2, second bullet's first sub-bullet.
   - Old: "Any rule that commutes with the level quotients, for instance one given by integer polynomials site-wise (a 1-Lipschitz map on ℤ₂ in the inverse limit), also has no deep-to-shallow transfer [O]."
   - New: "A rule commutes with the level quotients exactly when its site map is 1-Lipschitz for the 2-adic metric (by the definition of the metric). Site maps given by polynomials with integer coefficients (not merely integer-valued ones: x(x − 1)/2 fails at level 1) have this property, so such nonlinear rules also have no deep-to-shallow transfer [EA]."
3. §4.2, second bullet's second sub-bullet.
   - Old: "B1, B2 and FIXED-SCALE-1 are linear over 𝔽₂ on product groups whose levels are coordinates, and they transfer information from arbitrarily deep levels."
   - New: "B1, B2 and FIXED-SCALE-1 are linear over 𝔽₂ on product groups whose levels are coordinates, and they transfer information across levels: B1 from the one fixed level m it is built with, B2 and FIXED-SCALE-1 from successively deeper levels over unbounded time. In an 𝔽₂-vector space the only fully invariant subgroups are 0 and V, so coordinate levels are not preserved by linearity."
4. §4.2, W1 bullet: replace "[EA-here]" by "[EA], with exhaustive single-site census [EC]" and append: "For every q = 2ⁿ and m < n, a neighbour value 0 versus 2^m changes the output mod 2^m."
5. §6, last row.
   - Old: "| [O] items (integer-polynomial and 1-Lipschitz maps on ℤ₂) | §4.2 | External, from memory, unchecked |"
   - New: "| Integer-coefficient polynomial and 1-Lipschitz maps on ℤ₂ | §4.2 | Proved in two lines and checked by exact computation in the independent review; no external support needed |"
6. §4.4, nonlinearity bullet: "No corpus result states the general criterion; §4.2 states it here [EA-here, unreviewed]" → "No corpus result states the general criterion; §4.2 states it here [EA], independently reviewed for the statements in §4.2".

**3. Task A, item 3: the affine extensions and the count in F6**

**3.1 Rows checked**

| Row | Audit claim | Check | Verdict |
|-|-|-|-|
| R7 | An affine 𝔽₂ update changes only phases of the Weyl images; the entanglement-breaking criterion is unaffected | With offset c = (c_u, c_v), the visible output is A i + B h + c_V and the hidden output is C i + D h + c_H. The hidden-output equality condition C(i − i′) = 0 is unchanged, so Φ_aff = Ad_{X^{c_V}} ∘ Φ_lin. Each Weyl image is multiplied by (−1)^{b·c_V}; the index set, G, Lemma 1, the Theorem and Corollaries 1 and 2 are unchanged; Lemma 2 (iii)'s "with no phase" no longer holds. C4: exact equality of channels for all matrix units on rings L = 3, 4, 5 with |R| = 1, 2 and random offsets; countercontrol (offset on v₀, no conjugation) fails as it must | CONFIRMED, with a precision (correction 1 below) |
| R20 | Under `AFF` the V × B component is A(v, b) + Ld + c and the coset argument of GR:128 is unchanged | The fibre of a value is empty or a coset of ker L, whatever c is. Fraction 0 iff L = 0, otherwise ≥ 1 − 1/\|im L\| ≥ 1/2. C4: 900 random affine maps over ℤ/2 and ℤ/4, zero violations | CONFIRMED |
| R5 | `AFF` suffices for G_φ^K = G_φ, and L4 needs only the affine form | First differences of x ↦ Lx + c are L applied to the difference | CONFIRMED |
| R9 | `AFF` gives the form α Σ x_j + b | An affine symmetric f over ℤ/q splits as Σ_j α_j x_j + b; transitivity of the cubic group on the 2d neighbours forces equal α_j | CONFIRMED |
| R28 | `AFF` descends to the level quotients | §2.1 above; C1a | CONFIRMED |
| R25 | Affine closure is degree ≤ 1 (A5-LA B3.4) | For additive coarse C, C∘Φ = C∘L + C(β) | CONFIRMED (as A5-LA states it) |
| R12 | "additive links with an affine F are compatible" with A6 | `linkF` is additive by construction, so the kernel's A6 interface types F itself as additive. For F = linkF + b, A6 covariance holds only under an offset law that transports b (A5-Q3 E2 or E3, neither in the corpus) or with b fixed by every gauge transformation (E1 forces b ∈ Fix(AddAut V)); A5-Q3 ASSESSMENT on `main` | QUALIFIED: conditional on an unstated offset law |
| R24 | Weaker assumption "`AFF` with a fixed point (A5-LA B3.1)" | The kernel route `not_ensembleDetermined_of_fixedPoint` needs only a fixed point and a second state, for any permutation; A5 is used only to obtain φ(0) = 0. A5-LA B3.1 covers uniform-offset affine rules *without* a fixed point. The rounded rule R_q fixes the zero configuration (F(0) = ⌊1/3⌋ = 0), so the kernel conclusion already holds for it | CORRECTED (correction 2 below) |
| R23 | The single exception: `AFF` does not serve the Structure classification criterion | BFSS is quartic (Str:300), hence non-affine (A5-LA D11). Replacing A5 by `AFF` leaves Structure's A5 leg unchanged. The leg fails only if A5 is weakened to approximate or effective linearity, which is what R23's own text says | NOT AN EXCEPTION for `AFF` (correction 3 below) |
| R11 | `AFF` serves only given an unstated stabilizer reading | A5-LA D3 on `main` | CONFIRMED as stated by the audit |

**3.2 Corrected count**

Of the 11 rows with a positive use of A5, `AFF` suffices without further condition in 8 (R5, R7, R9, R17, R20, R23, R25, R28); in R24 for affine rules with a fixed point or a uniform offset, and for any rule with a fixed point, general `AFF` not being on record; and in R11 and R12 only under readings the corpus does not state (the stabilizer reading; the offset-transport law). No row fails for `AFF` outright.

**3.3 Corrections to the audit text (old → new)**

1. Row R7, column "Weaker assumption".
   - Old: "`AFF`: an affine 𝔽₂ update is Clifford (A5-PHYS §2.4) and changes only phases of the Weyl images, which do not affect the entanglement-breaking criterion [EA-here]"
   - New: "`AFF`: with offset c, the one-step visible channel is Ad_{X^{c_V}} ∘ Φ_lin (c_V the visible part of c; the hidden part does not enter); each Weyl image acquires the sign (−1)^{b·c_V}, Lemma 2 (iii)'s phase-free display changes accordingly, and the index set, G, the Theorem and Corollaries 1 and 2 are unchanged [EA, checked by exact computation in the independent review]"
2. Row R24, column "Weaker assumption".
   - Old: "`AFF` with a fixed point (A5-LA B3.1)"
   - New: "any rule with a fixed point (the kernel route through `not_ensembleDetermined_of_fixedPoint`; the rounded rule qualifies, F(0) = 0); uniform-offset `AFF` rules without a fixed point by A5-LA B3.1"
   and column "Effect of removing A5": "N" → "P for every rule with a fixed point, including the rounded rule; N for fixed-point-free non-affine rules". If the row is then coded P, the counts line reads 22 P, 5 N, 5 I; if it keeps a split code, the counts line states the split.
3. Row R12, column "Weaker assumption".
   - Old: "additive links with an affine F are compatible"
   - New: "additive links with an affine F = linkF + b are compatible only under an offset law that transports b (A5-Q3 E2 or E3, not in the corpus) or with b fixed by every gauge transformation"
4. §1.6 F6, first sentence.
   - Old: "Of the 11 rows in which A5 enters a proof positively (R5, R7, R9, R11, R12, R17, R20, R23, R24, R25, R28), `AFF` suffices in 10, all but R23 (a classification criterion); in R11 only given an unstated stabilizer reading, and in R28 a non-affine rule that commutes with the level quotients also suffices."
   - New: "Of the 11 rows in which A5 enters a proof positively (R5, R7, R9, R11, R12, R17, R20, R23, R24, R25, R28), `AFF` suffices without further condition in 8 (R5, R7, R9, R17, R20, R23, R25, R28); in R24 for affine rules with a fixed point or a uniform offset, and for any rule with a fixed point; in R11 only given an unstated stabilizer reading; in R12 only given an unstated offset-transport law. R23 fails only if A5 is weakened beyond `AFF`, to approximate or effective linearity. In R28 a non-affine rule whose site map is 1-Lipschitz for the 2-adic metric also suffices."
5. §1.3 row R23, column "Weaker assumption": "n/a" → "`AFF` (BFSS is non-affine, A5-LA D11)"; and §3 obligation 7 unchanged.
6. §3 obligation 6: "restating them for `AFF` (sketches exist: A5-LA B3.1, B3.4; R7 and R20 here)" → "restating them for `AFF` (A5-LA B3.1, B3.4; R7 and R20 here, independently reviewed); R24 already holds for every rule with a fixed point".

**4. Computations**

All four scripts use the Python standard library only and exact integer or rational arithmetic; each was run with `python3 -I`, and each output is reproduced by rerunning.

| Script | sha256 of script | sha256 of output | Result |
|-|-|-|-|
| `c1_level_preservation.py` | `cfcc50291f43de5d63d3e7724f8a374aea9ad3127d4f5980017f144978c3e12a` | `e4ece26bf0030ad6d9dd89567c09d4ceb63de36dd8037b397ea697c290aeced2` | C1a 4096 endomorphisms of (ℤ/8)², 0 and 0 failures; C1b 40/40 compatible; C1c three countercontrols not compatible; C1d 256/256 agree, 64 compatible |
| `c2_w1_rounded.py` | `0ae617057e71a9e35db440c09c43e1f2b6024d9b7bafaa27becdcb596deab0e0` | `a2d914bc51b08a20e0e244f2721440e8e55888f2fdbb7544d2dd31cff6f519b2` | W1 outputs 0 and 1; all levels differ for n = 2 to 16; census 128/128 classes non-constant for R_q, 0 for linear controls |
| `c3_f2_product_models.py` | `ce22e85040a87fef20224355a2e8fd3d4d48329397bd1d2989da00f234382c62` | `028a7defa9c3176d0cefe3d71c647f982271869847685f40113302a9a00c3ac8` | B1, B2, FIXED-SCALE-1 𝔽₂-linear, transfer as stated, not digit-compatible |
| `c4_affine_rows.py` | `79ef7c7bad4126ef7f676026c160fe37a244548c6e2e14ff7228ec01afe650a7` | `f2df5ae091ce040c10489386c5977db801c83bd318460a550a73583941a03cea` | R7 channel identity on four ring cases, countercontrol fails; R20 900 maps, 0 violations; R_q fixes zero |

Controls are non-vacuous: C1c, C2's linear controls and C4's countercontrol each return the opposite verdict to the claim they bracket. (A first draft of C4's countercontrol placed the offset on u₀, which the hidden input already randomizes, and so matched vacuously; it was moved to v₀ before the recorded run.)

**5. Task B: dependency check of the active threads**

Heads read: BRIDGE-2 `2a86c79a7cfbf5add4670b6d1cfbb52665e3f631`; BELL-PHYS `55e3593f982d32201ea69435db61ceeb677b31db`; AOP-INTERFACE-2 (PR #1682) `b6342450fadd107cc3a9d09038788e758db539fc`; COMPLEX-PHYS (PR #1683) `b19aa238a8652f665de0a6769ef64dcc28ae154f`; APPROX-2 (PR #1686) `4d8a7126b84d255b5b526bbaf2374f90f6190be0`; SUBSTATE-1 (PR #1684) `3fbac95d2babf84c42edab40df574b218d3bc8e3`; GRAV-PHYS (PR #1685) `07e21da63b4c66ba91ed1d3af1a64226b9050117`.

| Thread | A5-dependent premise found | Disclosed? | Material? | Step to pause |
|-|-|-|-|-|
| BRIDGE-2 (executing) | (a) L1 carries ledger (vii) as a posit (H). (b) PT-8: L9 reads (vii) upstream; the field route through COMPLEX-CARRIER-1 rests on the lift and A5. (c) The LIFT record (obstruction for the linear rule (q, α, d) = (2, 1, 3)) supports L20 at U*. (d) EVIDENCE row "`ensemble_underdetermined` (StochasticInterface): (Obs, μ) is not sourced" cites a kernel theorem whose hypothesis is A5 (audit R24) without stating it | (a) to (c) yes; (d) no | No. No link closes; the verdict is GAP, PROVISIONAL-ON-INPUTS. (b) and (c) only keep links at H or U; (d) is consumed by no link. The `substratumGen_not_qm` countermodel used at CK-3 is defined by `IsMonomial` and does not use A5 | None. Recommended annotation of the EVIDENCE row: "hypothesis A5; the conclusion holds for every rule with a fixed point" |
| BELL-PHYS (executing) | None. The Bell–lattice Corollary (Main:424, :426) reads the nearest-neighbour stencil of (xiii), not additivity (audit R4, confirmed by reading). H-Bell, whose route B lies outside (vii) (audit R6), is excluded from the unit. COMP-DYN reads (viii) and a cross-site dependence, not A5 | n/a | No | None |
| AOP-INTERFACE-2 | None. COMP-2 r1 is cited only for marker AW-COMP2-1 (read resolution must be stated), as provenance | n/a | No | None |
| COMPLEX-PHYS | Λ-L cells carry LIN, LIFT and H-bridge; COMPLEX-CARRIER-1's theorems are stated for the real lift of the linear rule. PLAN §3 reads LIN as approximate linearity at the lift, never fundamental; the headline SELECTED-MODULO cells are at Λ-C and use no A5 or lift | Yes | No. The Λ-L use is consistent with §1.3: the lift is a posited observer-level linear operator, to which COMPLEX-CARRIER-1's mathematics applies whatever its source | None |
| APPROX-2 | None. "The native linear rule" appears only as one of two open alternatives at the lattice node; the additive-noise class NC-A is a property of the noise channel, not of the rule; the χ² argument uses only that a bijection preserves χ²(·‖U) | n/a | No | None |
| SUBSTATE-1 | NG-R, NG-p and Lemma AV are results about the linear wave map on ℝ/ℤ and ℤ_p (Lemma AV uses F-stability of (pℤ_p)^{2L}, the level preservation of §2.1). They serve as countermodels for H-HAAR-SHELL and Q-HC, and the slope-route statement is scoped to "the free linear wave map", "outside this scope it is not tested" | Yes | No. A countermodel refutes a universal hypothesis without A5 as a premise; the positive-sounding "cannot be transferred" is explicitly scoped to the linear class | None |
| GRAV-PHYS | GR:128's linear criterion (audit R20: A5 or `AFF`; open for non-affine rules) and the Main:298 linear update decide two sub-branches: H-MEAS's uniform law "REJECTED (C-LIN, fraction ≥ ½)" and H-CONE-EM "REJECTED in exact and counting form" | Partly. PLAN and CHECKPOINT-S3 state "under (vii)" and "for the Main:298 update"; VERDICT-S5 §2's label lines do not carry that scope | No. The G-BD headline is OPEN-STEP + NO-CONSUMER and no result on `main` consumes G-BD; the rejections hold for every affine update (R20, §3.1) and are open for a non-affine one | None. Recommended scope wording before landing: "Uniform law: REJECTED for the selected update under (vii), and for any affine update (C-LIN, fraction ≥ ½); open for a non-affine update", and the same qualifier on H-CONE-EM |

Two further observations, not A5-premise problems:
- GRAV-PHYS VERDICT-S5 lists "a real additive invariant beyond N for the exact rule" as open and unowned; ENERGY-INV T2 (owner-accepted, off `main`) answers it within its class (finite range, d ≥ 2). This is a propagation item for the GRAV-PHYS record once ENERGY-INV lands.
- Under F1 as qualified here, the statement in Str:329 that "Wave-equation linearity plays an essential role" in the reconstruction holds for the Sub:159 route and for SM:428, :511 and :1432 as written, not for SM's observer-level route. This bears on audit row R23 and on F5, and is recorded for propagation only.

**6. Overall verdict**

**ACCEPT-WITH-CORRECTIONS.**
- F1: CONFIRMED-WITH-QUALIFICATION. SM's observer-level route and the SM:312 gauge construction use no A5, directly or through a cited lemma or kernel module. What they establish without A5 is an exact projection identity with memory and the isotropy of any surviving quadratic symbol; the wave and gauge dynamics rest on observer-level posits, chiefly an exact memoryless second-order linear closure, which is emergent physical linearity and not Koopman linearity. SM itself restates the gauge results at substratum level (SM:428, :511) and takes substratum linearity as an input of the determination Proposition (SM:1432); F1 must name these.
- Level-preservation criterion: CONFIRMED-WITH-CORRECTIONS. The fully-invariant-subgroup argument, the integer-coefficient polynomial case (now [EA]; the [O] item is a two-line consequence of the definition of the 2-adic metric), the 𝔽₂ product-level models and W1 all hold; affine maps preserve cosets rather than the subgroup; B1 reads one fixed level; W1 extends to every level and every q = 2ⁿ.
- Affine extensions: R7 and R20 CONFIRMED. F6's count is corrected: `AFF` suffices unconditionally in 8 of the 11 rows, R23 included, with R24 restricted and R11 and R12 conditional on unstated readings; R24 holds for every rule with a fixed point, the rounded rule included.
- Task B: no active thread uses an A5-dependent result as an undisclosed material premise. No step is paused. Two wording recommendations (BRIDGE-2 EVIDENCE row; GRAV-PHYS VERDICT-S5 label scope) are made for the records' authors.

***

## 2. Diff check of audit revision 1 and plan review: `fa42ac51`. Verdict: audit revision 1 is CONFIRM with two small record fixes; the plan is REVISE and not ready to freeze

Delivered to the coordinating session at 2026-11-30 19:52 UTC.

**Message as delivered.**

**A5-FEAS at `fa42ac51` (draft PR #1691): audit revision 1 is CONFIRM with two small record fixes; the plan is REVISE and not ready to freeze**

The review is in `[local path redacted]` (sha256 `674a6f775cd90cc43f58601f3cfe00e5d3c6f02e59be5009cbcb05e68e05aa29`). Every correction below is written there as exact old → new text. The file has no CR, no invisible characters, no local paths and no `---` rules.

I read the branch only through `git fetch` and `git show FETCH_HEAD:<path>`. I created no refs and made no GitHub writes. The only non-standard refs in the checkout (`refs/tmp-ignore`, `[local ref name redacted]`) predate this session.

Files reviewed:
- `A5-DEPENDENCY-AUDIT.md`: blob `099d6fc2`, sha256 `95681aa7…`
- `A5-FEAS-PLAN.md`: blob `1e38a13a`, sha256 `58793835…`

**Task 1: audit revision 1 against my review — CONFIRM, with two record-keeping revisions**

All my corrections are applied verbatim at the right sites and logged as C1 to C17. The counts are consistent: 21 P, 5 N, 5 I, plus R24 split, for 32 rows. No [EA-here] or [O] item remains outside §7 and the label legend. Nothing else changed in substance.

Two revisions:
1. **§7 attribution.** The ENERGY-INV paragraph still says another writer's edit is "put to the owner". You have said that edit was yours and only updated the status, so the paragraph should name you and drop that sentence.
2. **Missing log rows.** Add C18 and C19 to cover the author's own changes:
   - the owner-decision bullet and the Terms rewrite in §0;
   - §5 Q1 and Q3 marked as decided;
   - two sentences added to F1 (the dependency is recorded as unresolved, and the open items are now the closure posit plus the SM:232 bridge);
   - R20's layer cell.

**Task 2: plan review — REVISE**

| Item | Verdict | Reason or fix |
|-|-|-|
| Outcomes | **BLOCK** (fixable in text) | See the three defects below. |
| Controls | REVISE | K3 and K4 preserve framework machinery rather than physical results. K7 lacks the scale and normalization the owner's ruling c.7282352470 requires. K6 has no stated answer on the linear rule. |
| "Most basic" criterion | REVISE | See below. |
| Q-A | REVISE | Label fix, as under Outcomes. |
| Q-B | REVISE | Exact computations at small q support only the computed instances; a leading-order "recovered" label needs a paper derivation. |
| Q-C | CONFIRM | Questions are separate, the finite level-preservation test comes first, and the inverse-limit step is gated. Add one thing: fix the matched control in the C1 commit; I suggest the linear rule with α = 3⁻¹ mod 2ⁿ. |
| Outcome 3 / §6 | REVISE | The prediction and its tolerance must be committed before any S3 computation, with the member's parameters fixed in the same commit. "Can be made to fit anything" needs a working test: reject if both the prediction and its negation are reachable within the allowed parameters. |
| Five linearity notions | CONFIRM | One precision in the first Part I bullet: Theorem 1a also uses the linear projection (NL3). |
| BRIDGE-2's gaps | CONFIRM | Used as inputs only, not as success criteria. |
| Scope and proportion | CONFIRM | |
| Authority | CONFIRM | |
| Part I decision summary | REVISE | Heading A calls findings "Established" that are on the audit branch or in accepted records not on `main`; §A.46 items 1 and 7 do not allow that. Also replace the non-standard label "[K route]". |
| Hygiene | REVISE | A §A.42 item 8 trace table of off-`main` references is missing. |

**Outcomes — three defects:**
- **Wrong logic in the labels.** "NEEDS-NL1" is defined as a proof under NL1 plus a countermodel outside it. That shows NL1 is sufficient, not that it is necessary, yet O1 ("NL1 physically necessary") is read from it. The fix is to report a sufficiency boundary separately and define necessity labels NEC-NL1 and NEC-NL2 that require a proof covering the whole class.
- **O1 is unreachable, and O2 absorbs affine cases.** An affine offset changes no physical quantity that ignores offsets, so no physical control can be labelled NEEDS-NL1. Meanwhile O2 ("only effective linearity needed") currently counts NEEDS-NL2 items, although the audit's own Terms classify NL2 as fundamental.
- **O3 is unreachable, and one case falls through.** Every on-record Q-B member (W4, W3, X1) reduces to R_q, which carries the MS3 provenance flag, so no unflagged recovery is possible. Separately, a member recovered without the flag but lacking a §6 prediction currently lands in "no outcome" instead of O2.

The fixes I give:
- an exclusion clause so O2 applies only when O3's conditions are not all met;
- a statement at freeze of which outcomes are reachable;
- a new owner question 6 asking whether Q-B may add one fixed test member that is non-affine and not built from the linear formula.

**"Most basic" criterion — four problems:**
- The order of its three rules is ambiguous.
- The way hypotheses are counted can be tuned; it should be fixed at freeze.
- No outcome rule actually uses it.
- The import guard and MS3 flag should apply to NL1 derivations exactly as to alternatives (owner, c.7282352470).

I also recommend stating at freeze how the criterion ranks the classes on the current record. On the known answers it already ranks NL1 below the general class plus the NL5 closure, so that should be visible before results come in.

**Overall**

Audit revision 1 is CONFIRM with the two revisions above. The plan is REVISE: it should not be frozen until the Outcomes and Q-A/Q-B corrections are applied. After that, a targeted re-check of the revised §4 and §5 is enough; a further full review is not needed (§A.41).

**Full review file** (sha256 `674a6f775cd90cc43f58601f3cfe00e5d3c6f02e59be5009cbcb05e68e05aa29`, as delivered).

**Review of A5-FEAS at `fa42ac51` (draft PR #1691): audit revision 1 diff check and plan review**

**0. Standing**

- **Reviewer.** Independent model reviewer, author of the review of audit revision 0 (sha256 `6cbf637f7129eb4fbdd2cba8617ce0891fd575258a413da6ca143c5192b8ede9`); not the author of either file reviewed here. Read-only: the branch was read with `git fetch` and `git show FETCH_HEAD:<path>`; no ref, local or remote, was created, and no GitHub write was made.
- **Objects.** At `fa42ac51e930c5cd5c598aad63c0cbd34e3189a3`, under `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/`:
  - `A5-DEPENDENCY-AUDIT.md`, blob `099d6fc2244c73ee230acf77018ba02c8d944783`, sha256 `95681aa71eeb38ff84759d9367ccce89e4b659e287b31630faded25ce8954bd9`;
  - `A5-FEAS-PLAN.md`, blob `1e38a13a6bf6c276c9695aa61909f67315e7eb5f`, sha256 `58793835e4b4a1c0d60849954827069d4b2d0d403c926dd0229d4b7595331882`.
- **Owner records read.** #1049 c.7289373663, c.7289574909, c.7289631044, c.7282173659, c.7282352470; #914 c.7289698432; #873 c.7289372272 (timestamps match those quoted).

**Task 1. Diff check of audit revision 1 against the review**

**Verdict: CONFIRM, with two record-keeping revisions.**

Every correction of the review is applied, with the review's wording, at the stated site, and logged as C1 to C17:

| Review correction | Site in revision 1 | Log | Check |
|-|-|-|-|
| F1 sentences 2 and 3 | §1.6 F1 | C1, C2 | applied verbatim |
| R10 hypothesis list | R10 | C3 | applied; the "Linearity needed" cell is restated in the five notions, consistent with the review |
| R11 item (d) | R11 | C4 | applied |
| §5 Q1 qualifier | §5 Q1 | C5 | applied; the owner decision is added |
| §4.2 bullets 1 to 3, W1, §4.4, §6 | §4.2, §4.3, §4.4, §6 | C6 to C10 | applied; no residual [EA-here] or [O] item remains outside §7 and the label legend |
| R7, R24, R12, F6, R23, §3 obligation 6 | as named | C11 to C16 | applied; R24's effect is the split code, which the review allowed |
| Counts | §1.5 | C17 | 21 P, 5 N, 5 I and R24 split: 32 rows, consistent |

Nothing else changed in substance. The other changes are the owner decisions of c.7289373663 (§0 bullet, §0 Terms, §5 Q1 and Q3 marked decided), the ENERGY-INV acceptance, the two disclosure recommendations and two propagation items carried from the review, and small editorial carries of the corrections (R20's layer cell; F1's added sentences "This is recorded as an unresolved dependency." and "the load-bearing open items are the closure posit and the rule-agnostic bridge SM:232"). All are consistent with the review and with the owner records.

**Revisions.**

1. §7, ENERGY-INV paragraph. The coordinator has stated that the edit between `0c5c42fa` and `0684f4e8` was its own and only updated ENERGY-INV's status.
   - Old: "Between revision 0's hand-off and the review, another writer changed three passages of the revision-0 file to state the acceptance: rows R22 and §2, and the sentence after §2's table. The file the review read (sha256 above) contains those changes; the author did not make them. Revision 1 keeps them and completes the propagation: R22's layer cell, §2's review cell and §4.3. The writer and the record of that change are put to the owner (§5 does not list it as a scientific question)."
   - New: "Between revision 0's hand-off and the review, the coordinator changed three passages of the revision-0 file to state the acceptance (rows R22 and §2, and the sentence after §2's table); it changed nothing else. The file the review read (sha256 above) contains those changes. Revision 1 keeps them and completes the propagation: R22's layer cell, §2's review cell and §4.3."
2. §7 table: log the author's carries that are not review wording. Append:
   - "| C18 | §0 owner-decision bullet; §0 Terms; §5 Q1, Q3 | (absent); three-way Terms; Q1 and Q3 open | owner decisions of c.7289373663 recorded; five notions defined (author) |"
   - "| C19 | §1.6 F1, closing sentences; R20 layer cell | 'the load-bearing open item is the rule-agnostic bridge SM:232'; [EA-here] | 'This is recorded as an unresolved dependency.'; 'the load-bearing open items are the closure posit and the rule-agnostic bridge SM:232'; [EA], reviewed (author, consistent with C1, C2, C10) |"

Hygiene: no CR, no invisible or non-ASCII space characters, no local paths, no `---` rules.

**Task 2. Plan review of A5-FEAS-PLAN.md (revision 0)**

**Overall for the plan: REVISE. The plan is not ready to freeze until the Outcomes and Q-A/Q-B corrections below are applied.**

**2.1 Outcomes: BLOCK (fixable by the text below)**

Three defects make the verdict space partly predetermined, contrary to "No outcome is expected or preferred".

- **(a) NEEDS-NL1 is a sufficiency boundary, not necessity.** "Proof under NL1, and a countermodel in NL2 \ NL1" shows that NL1 suffices and NL2 does not guarantee the item. It does not show that a rule outside NL1 cannot satisfy it. O1 ("NL1 physically necessary") then rests on a necessary → sufficient inversion, and on Q-B's failure over the on-record members, which the owner's ruling (c.7282352470: reject only that member unless the obstruction covers the class) does not permit to stand for a class.
- **(b) O1 is unreachable as written, and so is NEEDS-NL1 for any physical control.** An affine offset changes no offset-blind physical quantity, so no physical control has a countermodel in NL2 \ NL1. The plan's own known answers make K1 to K4 hold for every bijection and K5 fail for scalar NL1 members. Since the audit's Terms count NL1 and NL2 together as "fundamental", O2 must not absorb NEEDS-NL2 items.
- **(c) O3 is unreachable, and the O2/O3 boundary misfiles one case.** Q-B admits only on-record members. W4, W3 and X1 all reduce to R_q (A5-PHYS REPORT §5.4, rows W4, W3, X1), which carries the MS3 flag, so no unflagged RECOVERED label is reachable. Separately, a member that is RECOVERED unflagged but has no §6 prediction fails O2 ("no unflagged RECOVERED") and O3, and is reported as "No outcome", although it is the case "only effective linearity is necessary".

Corrections:

1. §4 Q-A, labels.
   - Old: "  - NEEDS-NL1: proof under NL1, and a countermodel in NL2 \ NL1.\n  - NEEDS-NL2: proof under NL2, and a countermodel among level-preserving or reversible rules outside NL2."
   - New: "  - SUFF-⟨class⟩: the largest of NL1, NL2, level-preserving and all reversible rules in the (xiii) form for which the item is proved for every member. This is a sufficiency boundary; it is reported and is not an input to §5.\n  - NEC-NL1 (NEC-NL2): a proof that every reversible rule in the (xiii) form that satisfies the item, under the stated bridge rule and the item's other hypotheses, lies in NL1 (NL2). A countermodel outside a class shows only that the class does not guarantee the item; it is not a necessity proof."
   - Old: "- *Verdict.* The list of NEEDS-NL1 items."
   - New: "- *Verdict.* The lists of NEC-NL1 and NEC-NL2 items, and the SUFF class of every item."
2. §5 table, rows O1 to O3.
   - O1 "Established when". Old: "Q-A labels at least one of K1 to K6 NEEDS-NL1, and Q-B gives no RECOVERED label that covers it. Stronger justification also needs a physical motivation that is not a group operation or a distinguished state (A5-PHYS found none)". New: "Q-A labels at least one of K1 to K6 NEC-NL1 or NEC-NL2 (reported separately)". Consequence. Old: "retain A5 with stronger justification". New: "retain A5 (its affine form if only NEC-NL2 items occur), with the necessity proof as the stronger justification; whether a physical motivation beyond the proof exists is reported (A5-PHYS found none)".
   - O2 "Established when". Old: "Q-A labels every one of K1 to K6 NONE, NEEDS-NL5-ONLY or NEEDS-NL2 (a NEEDS-NL2 item is reported as a separate affine finding), with none UNDETERMINED; Q-B gives no unflagged RECOVERED label". New: "Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY, with none UNDETERMINED, and the O3 row's conditions are not all met".
   - O3 "Established when". Old: "Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY; Q-B gives ...". New: "Q-A as for O2; Q-B gives ...". The rest of the row is unchanged.
3. §5, after "The first matching row, read top to bottom, is the verdict. No row is preferred." add: "Reachability at freeze. On the record at D, O1 needs a class-wide necessity proof, and O3 needs an unflagged Q-B member. Every on-record member (W4, W3, X1) reduces to R_q, which carries MS3, so O3 is unreachable within this plan unless the owner admits one test member (owner question 6). The verdict space is stated at freeze as either {O1, O2, O3, no outcome} or {O1, O2, no outcome}."
4. §8, add: "6. May Q-B add one test member, fixed and named at freeze, that is non-affine and not constructed from the linear formula (A5-PHYS N-b), as a test object and not a premise? Without it, O3 is unreachable by construction (§5)."

**2.2 Controls: REVISE**

K1, K2, K5 and K6 have suitable evidence layers. K1 to K4 hold for every rule in the (xiii) form, so they preserve results and do not discriminate between classes. That is acceptable, provided it is stated. The defects:

1. **K3 preserves machinery.** The Bell ceiling of Main:424 is a theorem about OI's screened completions, and the observation is CHSH > 2.
   - Old: "| K3 | Microscopic causal cone and the Bell ceiling of Main §3.3 | [P] | the alternative's stencil and (xiii) form |"
   - New: "| K3 | Bounded-speed causal propagation and operational no-signalling | empirical, raw/direct [O]; corpus route: the causal cone of Main §3.3 [P] | the alternative's stencil and (xiii) form give the cone; the Bell ceiling (Main:424) is a theorem about screened completions and is reported, not preserved |"
2. **K4 preserves a posit-level property, not an observed result.** Microscopic time-reversal invariance is the (xiii) form, while T is violated in observed weak processes.
   - Old: "| K4 | Time-reversal invariance of the second-order form (SM Theorem 17) | [K] | (xiii) form only |"
   - New: "| K4 | The strong-CP bound on θ̄ (neutron electric dipole moment) | empirical, raw/direct [O]; corpus route: SM Theorem 17 [K] and θ ∈ {0, π} (SM:643, :667) [P] | (xiii) form for the corpus route; the θ = π branch is stated as the corpus states it |"
3. **K7 needs a scale and a normalization** (owner ruling c.7282352470: "Specify the relevant energy scale and normalization").
   - Old: "the measured couplings as empirical targets (owner ruling of #1049 c.7282352470)"
   - New: "the measured couplings α_s(M_Z), sin²θ_W(M_Z) and α(M_Z) in the MS-bar scheme, with any GUT normalization stated, as empirical targets (owner ruling of #1049 c.7282352470)"
4. **K6 has no stated answer on the linear rule.**
   - Old: "Every control is run on the exact linear rule first, as a known-answer control: K1 to K4 hold; K5 fails for scalar members under H-bridge (A5-PHYS §5.1); K7 is open."
   - New: "Every control is run on the exact linear rule first. Known answers: K1 to K4 hold, for every rule in the (xiii) form, so they do not discriminate between classes; K5 fails for scalar members under H-bridge (A5-PHYS §5.1). K6 has no known answer (the linear rule's leading-order lift is a free field; whether its trace-out has interacting emergent fields is open), so it is recorded at S1 and is not a known-answer control; K7 is open."

**2.3 "Most basic" criterion: REVISE**

The criterion is stated before results, but four points leave room for tuning or make it decorative.

1. **Rule order is ambiguous.** Rules 1 and 3 can conflict when the class with fewer hypotheses uses an import. Old: "1. prefer the class with the fewest additional named hypotheses, counted as ledger items plus observer-level posits;\n2. on a tie, prefer the largest class (the weakest substratum restriction);\n3. a hypothesis that restates observed content (K5 or K7) at the level where it is to be derived counts as an import (A5-PHYS (h3)), and a class that needs one is not ranked above one that does not." New: "Applied in this order:\n1. a class that needs an import (a hypothesis that restates observed content, K5 or K7, at the level where it is to be derived; A5-PHYS (h3)) ranks below every class that does not;\n2. then prefer the class with the fewest additional hypotheses, counted one per entry of the hypothesis list fixed at freeze (ledger items (i) to (xvi) and the named observer-level hypotheses of SM: H-μ(φ,Θ), nearest-neighbour locality, observer-level centre-freeness, the Lemma 1c (iii) closure, H-bridge clauses, H-link, H-cust); a hypothesis not on the list counts one per named clause, and clauses are not bundled;\n3. on a tie, prefer the largest class."
2. **Symmetry with A5.** Add after the list: "The import guard and the provenance flag (MS3) apply to NL1 derivations exactly as to alternatives (owner, c.7282352470: 'A5 must not receive preferential treatment'): a derivation in which Sub:159 adopts A5 and the wave form then follows is checked for MS3 in the same way as R_q."
3. **Where it is used.** At present no §5 rule consumes §3. Add: "§3 selects the class named in the O2 or O3 consequence, and the class to which an O1 consequence applies."
4. **Its value on the present record.** Add: "The criterion's ranking on the record at D, before Q-A to Q-C, is stated at freeze, so that later results show what they changed." On the known answers it already ranks NL1 below the general class plus the NL5 closure, since A5 adds a ledger item and does not supply K5. Stating this makes the choice visible rather than discovered.
5. Scope: "level-preserving rules" → "rules preserving the digit levels of ℤ/p^k (q = p^k, k ≥ 2), relative to the readout's level structure".

**2.4 The three questions: Q-A REVISE (§2.1 item 1); Q-B REVISE; Q-C CONFIRM with one addition**

- **Q-B.** Small-q exact kernels support only the computed instances; a leading-order label needs a derivation. Add to Method: "Exact computations at small q and L support only the instances computed; a RECOVERED-LO label requires a paper derivation of the leading-order kernel, and computations serve as checks of it." The reachability point is §2.1 item 3.
- **Q-C.** Pre-registered separately. C1 is the finite level-preservation test, C2 is gated on multi-step transfer, and C3 is paper-only and gated on C2. The common property is fixed at C1 before C2, with a matched control. Addition to C2: "The matched control is fixed in the C1 commit. The default is the exact linear rule with α = 3⁻¹ mod 2ⁿ, the level-preserving rule closest in form to R_q (3 is a unit mod 2ⁿ)."

**2.5 Outcome 3 and §6: REVISE**

The prediction requirement and its countercontrol are present. Hard-to-vary needs the timing and the adjustability test made operational. Old: "- be stated before it is computed;" New: "- be stated, with its tolerance, in a commit that precedes any S3 computation on the member, which fixes the member's parameters (q, background, bridge reading) at the same commit;". Old: "A candidate that can be adjusted to fit any outcome is rejected." New: "A candidate is rejected if, within its admissible parameter range, both the prediction and its negation are attainable. A postdiction against an internal established result counts on the consistency axis only (§A.23)."

**2.6 The five linearity notions: CONFIRM, with one precision**

NL1 to NL5 are defined and used consistently. NL4 is never read as NL5 (Q-B targets NL5; K2 is NL4), and NL5 is never read as NL1 (O2 names the NL5 closure). Precision for Part I A, first bullet. Old: "Koopman linearity, automatic for every bijection, is all these use." New: "These use at most Koopman linearity (NL4), and for Theorem 1a a linear projection (NL3); the causal cone and Corollary 1a use no linearity of the dynamics." Also label M1 as "(NL5 at leading order)".

**2.7 BRIDGE-2's gaps: CONFIRM**

They are cited (#914 c.7289698432), reported only, and expressly not success criteria. Q-C does not test a reconstruction, and §9 excludes one.

**2.8 Scope and proportion: CONFIRM**

There is one plan review and one result review. Resources are bounded (q ≤ 16, 2^24 states, d ≤ 3, horizons ≤ 16), and there is no Lean, CI dispatch or new tooling. An invariant → checkpoint table is present (§A.41).

**2.9 Authority: CONFIRM**

Nothing authorizes retirement, a premise, or a manuscript, ledger, Lean or registry change. §A.50 items 2, 5 and 6 are stated. Item 2 is applied conservatively, since the plan changes no ledger item, and that is appropriate. SUBSTATE-NL is excluded.

**2.10 Part I decision summary: REVISE**

The items are placed correctly as established, unresolved or candidate in content, but the heading over-states standing.

- Old: "### A. Established (reviewed audit; layers as stated)". New: "### A. Findings of the reviewed audit (on the audit's branch, not yet on `main`; layers as stated; §A.46 item 1)".
- Old: "- **What the exact linear rule cannot do.** All four records are owner-accepted, model-reviewed and off `main`:". New: "- **What the exact linear rule cannot do (accepted, off `main`, not established; §A.46 item 7).** All four records are owner-accepted and model-reviewed:".
- Old: "[K route]". New: "[K] lemma, [EA] application".

B1 to B6 and M1 to M5 are placed correctly.

**2.11 Hygiene: REVISE (one item)**

There are no CR characters, invisible characters, local paths, `---` rules or prohibited register. **Missing:** a §A.42 item 8 trace. The plan relies on off-`main` content: A5-PHYS §5.1, §5.4, N-b, N-c, H-bridge and (h3); COMP-2; STRING-2; MIX-PHYS; ENERGY-INV; and the audit revision 1 itself, on this branch. Add a short table, "Reference | used for | provenance / support on `main` / support off `main` (gap)", with owner question 4 as the remedy named for the gaps.

**Overall verdict**

- **Task 1 (audit revision 1):** CONFIRM, with two record-keeping revisions (§7 attribution; C18 and C19 log rows).
- **Task 2 (plan):** REVISE. Not ready to freeze. Outcomes is BLOCK until §2.1's corrections are applied. They replace the sufficiency-based NEEDS labels by necessity labels, stop O2 from absorbing NEC-NL2 items, fix the O2/O3 boundary, and state reachability, with owner question 6 on an unflagged test member. Controls, the "most basic" criterion, Q-A, Q-B, §6, Part I and hygiene need the stated textual revisions. Q-C, the five notions, BRIDGE-2, scope and authority are CONFIRMED. A targeted re-check of the revised §4 and §5 suffices; no further full review is needed (§A.41).

***

## 3. Re-check of plan revision 1: `069ce5db`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 19:54 UTC.

**Message as delivered.**

**Re-check of plan revision 1 at `069ce5db`: ACCEPT-WITH-NITS, so the plan can go to the owner**

All corrections from my plan review and both audit record fixes are applied verbatim, and nothing else changed in substance. Two wording nits remain; neither changes a decision rule, and both can be applied before freeze without another review.

I read the branch only with `git fetch` and `git show`, created no refs (`refs/review` is still empty), and made no GitHub writes.

| Check | Result |
|-|-|
| Q-A labels: SUFF versus NEC-NL1 and NEC-NL2 | CONFIRM. SUFF is a sufficiency boundary and is reported only; it feeds no outcome rule. The NEC labels require a proof that every rule satisfying the item lies in the class. A countermodel is explicitly not treated as a necessity proof. |
| O1 to O3 | CONFIRM. O1 fires on NEC-NL1 or NEC-NL2, and its consequence covers the affine-only case. O2 accepts only NONE or NEEDS-NL5-ONLY and now carries the exclusion "the O3 row's conditions are not all met". |
| Closed fall-through | CONFIRM. A member recovered without the MS3 flag but lacking a §6 prediction now lands in O2, not "no outcome". A flagged recovery also lands in O2. First-match order O1 → O2 → O3 → no outcome; the outcomes are mutually exclusive. |
| Reachability statement | CONFIRM. It is the review's text, plus owner question 6. |
| Controls K3, K4, K6, K7; §3 criterion; Q-B; Q-C matched control; §6 | CONFIRM. Applied verbatim. |
| Part I | CONFIRM. Applied verbatim. |
| Off-`main` reference table (§10) and correction log (§11) | CONFIRM. Classifications are correct, and the gaps are remedied by owner question 4. |
| Audit §7 attribution; log rows C18 and C19 | CONFIRM. Verbatim; the audit diff touches only those lines. |
| Writer's open point: unscoped "level-preserving" | Yes, it should be scoped, as a nit. It appears unscoped at Q-A Method (line 99) and in the SUFF label (line 102). Old: "NL1, NL2, level-preserving and all reversible rules". New: "NL1, NL2, rules preserving the digit levels of ℤ/p^k (as scoped in §3) and all reversible rules". M3 (line 43) and Q-C C2 (line 128) are fine as written, since Q-C fixes q = 2ⁿ. |
| Nit: Q-A Method names no necessity search | Old: "and the smallest class in which a countermodel exists." New: "the smallest class in which a countermodel exists, and whether a necessity proof (NEC-NL1, NEC-NL2) exists." |
| Anything else in substance | None. The diff contains only the logged corrections and the standing line. |
| Hygiene | Clean in both files: no CR, invisible characters, local paths or `---` rules. Plan sha256 `5f7cc839…`, audit sha256 `347c0725…`. |

There is also one optional wording change you could make: the O1 row could be titled "O1: NL1 or NL2 physically necessary", to match its NEC-NL2 branch.

***

## 4. Joint review of plan revision 2 and test rule X-NL: `4461c87c`. Verdict: REVISE — not ready for freeze as written

Delivered to the coordinating session at 2026-11-30 20:14 UTC.

**Message as delivered.**

**Joint review of plan revision 2 (`4461c87c`) and X-NL: REVISE — not ready for freeze as written**

The plan can go to the owner for freeze and execution approval once the old → new corrections in the review file are applied. A diff check is enough; no further full review cycle is needed. Within this plan O3 is unreachable: X-NL fails Q-B by its own definition, and P-X is not independent. That finding stands as is; nothing should be engineered to change it. As the owner says, X-NL failing does not establish that A5 is necessary.

The full review is `[local path redacted]` (sha256 `9427ee006445779e19029d633a248f68623954fcb2c60bbf10e7255f4a1e217f`; no CR, invisible characters, local paths or `---` rules). I worked read-only, created no refs (`refs/review` is empty), and the writer's `xnl_check.py` reproduces its stated output.

My two checks are in `.../[local path redacted]/a5rev/xnlrev/`:
- `x1_separability.py` (sha256 `f62211b7…`, output `0733da87…`) tests whether X-NL is affine under any relabelling.
- `x2_qb_and_px.py` (sha256 `2a08bcbc…`, output `e312ba6b…`) tests Q-B at the declared background and the P-X countercontrol.

| Item | Verdict | Finding |
|-|-|-|
| 1. Owner rulings, safeguards, Inconclusive, O3 not an authorization | CONFIRM | OQ-1 to OQ-6 are quoted and applied faithfully. One nit: Q-B's Method still says computations are "for R_q" only; it should say "for each member". |
| 2. B-LW (weaker bridge) | CONFIRM | Independently motivated by the long-wavelength content of K5, fixed in advance, reported separately, and it does not favour X-NL. Nit: say how rounding ties are broken. |
| 3a. X-NL reversible | CONFIRM | Bijective by the second-order form. |
| 3b. X-NL genuinely nonlinear (owner emphasis 1) | Decided: yes | See below. |
| 3c. Not built from the linear formula | CONFIRM | It uses neither the ℤ/q neighbour sum nor rounding. |
| 3d. Motivation (m1)–(m4) | REVISE | (m2) silently assumes each output digit depends on one input level only; that assumption is what builds in the 𝔽₂ⁿ structure. (m3), "no privileged level", holds for the spatial part F but not for the full step, because subtraction carries upward. |
| 3e. Parameterization | CONFIRM | No tunable parameter. |
| 3f. Interface | REVISE | See below. |
| 4. P-X (owner emphasis 2) | BLOCK as an O3 prediction; do not credit | See below. |
| 5. Alternatives paragraph | REVISE | See below. |
| 6. Proportion, standing, §A.50, hygiene | CONFIRM | |

**3b. Genuine nonlinearity.** The complete second-order map is not affine under any abelian group structure on the alphabet (ℤ/2ⁿ, 𝔽₂ⁿ or any other), under any site-wise relabelling, or under site-dependent relabellings, for every n ≥ 2.
- The witness: write f(u, a, b) = ρ(a ⊕ b) − u mod 2ⁿ for the second-slice output as a function of the old value u at a site and two neighbour values a, b. Then f(0,0,0) = f(1,2,0) = 0, but f(0,0,2) = 1 while f(1,2,2) = −1. That rules out every separable form h₀(u) + h₁(a) + h₂(b), whatever the relabelling.
- `x1_separability.py` confirms this for n = 2 to 5. Its three separable controls (ℤ/q sum, XOR, relabelled sum) correctly show no violation.
- So the nonlinearity is not an artefact of choosing ℤ/2ⁿ or 𝔽₂ⁿ. Its source is that the spatial part is 𝔽₂ⁿ-linear while the second-order subtraction is ℤ/2ⁿ-linear, and the two group structures are incompatible (carries).
- It is genuine, but it is a mismatch of two linear structures rather than a motivated interaction. Its physical weight depends on whether (m2)'s digit-wise assumption is itself justified.
- The plan line "AFF_* membership undetermined" should be replaced by this result.

**3f. Interface.** There are two problems.
- **Representatives conflict.** The background c = 0 conflicts with A5-PHYS §4's lift, whose representatives are {0..q−1}, so the (L0) box is empty. Declare centred representatives instead.
- **Q-B is already decided by the definition.** At c = 0, a unit deviation at one neighbour changes F by q/2. That happens under B-H, and under B-LW for any smooth admissible field with odd neighbour parity. The bridge clauses (L1)+(L3) bound the change by q/4, so X-NL is NOT-RECOVERED under both readings. `x2_qb_and_px.py` gives −32768 against a bound of 16384 at n = 16.
  - The cause is structural: the rotation carries the parity digit to the most significant digit.
  - The plan's sentence "small-amplitude behaviour neither derived nor computed" is wrong; its own non-additivity line already gives F(1) = 2^{n−1}.

**4. P-X.**
- At t = 1 it holds exactly by construction: the readout is (m4) plus a uniform hidden prior, and the 27 readouts have rank 27 over the hidden bits.
- The countercontrol claim "point mass at every tick" is false. The linear rule is deterministic only at the centre at t = 1 (rank 26), and exactly uniform from t = 2 (rank 27). It therefore satisfies P-X too for 2 ≤ t ≤ 16.
- P-X does not separate X-NL from other mixing rules such as R_q, which per audit W1 also moves deeper digits to the readout in one step.
- The postdicted observation is reproduced by the linear rule through spatially hidden degrees of freedom.
- No minimal change within X-NL makes P-X independent.

**5. Alternatives.**
- The selection weighed the Q-C property above Q-B.
- Polynomial rules were dismissed only for a Q-C reason.
- Threshold rules were dismissed for needing an order on ℤ/q, which X-NL's own Q-B interface also uses.
- The opposite rotation direction is not listed.
- Any member labelled RECOVERED-LO has a linear leading order by definition. "Not constructed from the linear formula" must therefore mean provenance of the definition, not absence of a linear leading order.

**Deeper question (owner emphasis 3).**
- A5 is additivity over a declared group, ℤ/q, that no posit derives. SM:240 uses ℤ/q subtraction, and A5-PHYS classifies the relevant reading as representational.
- The structure-independent and testable content is AFF_*/LIN_*: existence of a site-wise relabelling onto some abelian group in which the rule is affine or additive. Site-wise locality is what keeps this non-vacuous.
- The plan's NL1 and NL2 are relative to ℤ/q, so a NEC label could record a choice of description rather than a property of the dynamics.
- I recommend carrying this explicitly:
  - state each NEC label also relative to LIN_*/AFF_*;
  - exclude from O1 any necessity that holds only for the declared ℤ/q;
  - add an owner question: should a retained A5 be stated relative to ℤ/q or as the relabelling-invariant LIN_*/AFF_*?

**Against the owner's decision table:**
- Rule genuinely nonlinear: yes.
- Prediction independent: no, so P-X is not credited toward O3.
- Candidate suitable: no, as an O3 route; the finding is kept. X-NL remains useful as a Q-C test member.

**Decision needed from the owner before freeze**, written as the replacement for §8 question 1:
- freeze with verdict space {O1, O2, inconclusive}, keeping X-NL for Q-C; or
- direct a re-selection of the candidate, with its criteria fixed and reviewed before any Q-B or prediction property is computed.

**Full review file** (sha256 `9427ee006445779e19029d633a248f68623954fcb2c60bbf10e7255f4a1e217f`, as delivered).

**Joint targeted confirmation of A5-FEAS-PLAN revision 2 and test rule X-NL (#1049)**

**0. Standing**

- **Reviewer.** Independent model reviewer; not the plan's writer. Read-only: the branch was read with `git fetch` and `git show`, no ref was created, and no GitHub write was made.
- **Object.** `A5-FEAS-PLAN.md` at `4461c87c67628e9976b942bcc236ab775e7f28e3` (sha256 `b32e72e64142ee893e9b54eb9a29431b9a752a757e561b7252a42fc33a3455f2`), diffed against `b080f932`. The owner's rulings are at #1049 c.7290295264 (2026-11-30T20:01:44Z), with the owner's emphases relayed by the coordinator.
- **Writer's check re-run.** `xnl_check.py` (sha256 `df920d5b…`) reproduces its stated output.
- **Reviewer's computations.** Standard library only, exact integer arithmetic, run with `python3 -I`:

| Script | sha256 of script | sha256 of output |
|-|-|-|
| `x1_separability.py` | `f62211b7868ec80e120868ecf4788dfed45741a6206fd5b5f0b1d81910b081bf` | `0733da8726e43af0855cde046f1de1a70664b240449fe5c2332eee93cbcfb432` |
| `x2_qb_and_px.py` | `2a08bcbcc263357ccb09a0e71792fe4b686574995ff3099e6da3cb130d99f27d` | `e312ba6bb72295514aaa1a206804b22f43f3397840d84c95272d9d2b2f5b9a4e` |

**1. The rulings: CONFIRM**

- OQ-1 to OQ-6 are quoted exactly and applied at the sites §8 lists.
- The four safeguards are in the header.
- "Inconclusive" is a permitted row of §5.
- O3's consequence states that O3 is not an authorization, and that K7 remains an obligation before any retirement.
- The owner's sentence that a failed candidate is not evidence against nonlinear dynamics is carried into Q-B's verdict.

One minor point. Q-B's Method still names computations "for R_q" only. Old: "small exact computations of the projected kernel K_m for R_q at small q and L (§7)". New: "small exact computations of the projected kernel K_m for each member at small q and L (§7)".

**2. B-LW: CONFIRM**

- **Motivation.** The motivation is independent of every member: K5's observed content is long-wavelength.
- **Fixed in advance.** The class, ℓ ≥ 8 and the C² bounds are fixed before results. The scale ℓ ≥ 8 is a stated choice, not a derived one, and it is not revisable.
- **Neutrality.** B-LW only enlarges what can pass relative to B-H. Its results are reported in separate columns, and it does not favour X-NL: §4 below shows that X-NL fails under it.

One small fix. Rounding ties should be settled: after "y_k the nearest integer to A·g(k/ℓ)" add "(ties to the even integer)".

**3. X-NL**

**3.1 Reversibility: CONFIRM**

The rule is bijective by the (xiii) form, with inverse x(t − 1) = F(x(t)) − x(t + 1).

**3.2 Genuine nonlinearity (owner emphasis 1): decided, not representation-dependent at site level**

The complete second-order map is not affine under any abelian group structure on the alphabet, under any site-wise relabelling (one relabelling of the pair alphabet for every site, as in `AFF_*`), or under site-dependent relabellings. This covers ℤ/2ⁿ, 𝔽₂ⁿ and every other abelian structure on the 2ⁿ symbols (or on the 4ⁿ pair symbols). It holds for every n ≥ 2, n = 16 included.

**Proof [EA].**
- If φ were affine in such coordinates, the second-slice output at site i, as a function of u_i, v_j and v_k (neighbours j ≠ k, everything else fixed), would be σ⁻¹(h₀(u) + h₁(a) + h₂(b)) for an injective σ and an abelian group H.
- Then f(u, a, b) = f(u′, a′, b) implies f(u, a, b′) = f(u′, a′, b′).
- With f(u, a, b) = ρ(a ⊕ b ⊕ r) − u mod 2ⁿ and r = 0, the following witness violates this:
  - f(0, 0, 0) = 0 = ρ(2) − 1 = f(1, 2, 0);
  - but f(0, 0, 2) = ρ(2) = 1, whereas f(1, 2, 2) = ρ(0) − 1 = −1.
- Since ρ(2) = 1 for every n ≥ 2, the witness is symbolic in n.

**Computation X1.** X1 finds the violation for n = 2 to 5 and r ∈ {0, 1}. Three controls show no violation, as they must: (a + b − u) mod q, which is separable over ℤ/q; ρ(a ⊕ b ⊕ u), which is separable over 𝔽₂ⁿ; and (ρ(a) + ρ(b) − u) mod q, which is ℤ/q-separable after relabelling the inputs.

**Answer to the owner's question.** X-NL's nonlinearity is not an artefact of choosing ℤ/2ⁿ or 𝔽₂ⁿ. No site-wise algebraic re-description removes it. Its source is precise:
- the spatial part F is 𝔽₂ⁿ-linear;
- the temporal part of the ledger's (xiii) form is ℤ/2ⁿ subtraction;
- the two group structures are incompatible: 𝔽₂ⁿ is not cyclic, and the proof reduces to exactly that.

So the nonlinearity is genuine, but it comes from a mismatch between two linear structures, joined by carries, rather than from a motivated interaction. Its physical significance rests on whether (m2)'s digit-wise structure is physically motivated (§3.4). Under arbitrary *global* relabellings of the whole state space the question loses content, since locality is what makes `AFF_*` a real restriction (§6).

**Correction.**
- Old: "Membership of `AFF_*` under site-wise relabellings (A5-PHYS K6) is undetermined. The fixed-point count is not decisive: on small rings it is a power of 2."
- New: "X-NL is not in `AFF_*`, nor in its site-dependent version, for any abelian group and any n ≥ 2 [EA]: as a function of u_i and two neighbour values it is not separable, by the witness f(0,0,0) = f(1,2,0) = 0 while f(0,0,2) = 1 ≠ −1 = f(1,2,2) (independent review). Its spatial part is 𝔽₂ⁿ-linear and its temporal part ℤ/2ⁿ-linear; the nonlinearity is the incompatibility of the two."

**3.3 Not built from the linear formula: CONFIRM**

X-NL uses neither α Σ over ℤ/q nor rounding. It does use the (xiii) temporal subtraction, as every ledger rule does, and the 𝔽₂-linear XOR.

**3.4 Motivation: REVISE**

- **(m2) has an unstated assumption.** "(m2) to (m4) fix F up to the direction and step of the rotation" holds only if each output digit depends on the neighbours' digits at a single level, with no carries. That assumption builds in the 𝔽₂ⁿ product structure. Parity's uniqueness among symmetric Boolean functions is correct ([EA], standard), but it applies only after that assumption.
  - New text, added to (m2): "(m2) assumes that each output digit depends on the neighbours' digits at one level only (digit-wise independence, the 𝔽₂ⁿ product structure); this assumption is what makes F 𝔽₂-linear."
- **(m3) holds for F but not for the dynamics.** The (xiii) subtraction mod 2ⁿ carries from lower to higher levels and does not commute with ρ.
  - Old: "(m3) No privileged level: F commutes with the cyclic relabelling of digit levels."
  - New: "(m3) No privileged level in F: F commutes with the cyclic relabelling of digit levels. The complete step does not, because the (xiii) subtraction mod 2ⁿ carries from lower to higher levels."
- **Timing.** The motivation is stated before any K5 or P-X computation, as far as the record shows (§12 disclosure).

**3.5 Parameterization: CONFIRM**

There is no tunable parameter. The complement sibling is reported alongside.

**3.6 Interface: REVISE**

- **Q-B representatives conflict.** The background c = 0 conflicts with A5-PHYS §4's state lift, which uses representatives {0, …, q − 1}. Under (L0), A ≤ c = 0, so the box is empty.
  - Old: "The declared extension is A5-PHYS §4's state lift."
  - New: "The declared extension is A5-PHYS §4's state lift with representatives [−2^{n−1}, 2^{n−1}) in place of {0, …, q − 1}; (L0) is read for those representatives."
- **The Q-B result is fixed by the definition [EA].** The sentence "its small-amplitude behaviour has been neither derived nor computed" does not hold: the plan's own non-additivity line gives F(1) = 2^{n−1}.
  - **B-H.** At c = 0, the deviation y = e_j gives F̃(c + y) − F̃(c) ≡ q/2 (mod q). But (L1) and (L3) force this difference below q/4.
  - **B-LW.** For any A ≥ 1, the admissible g = (1 + sin x₁)/(2A) gives y ∈ {0, 1}. At a site on the level set, one x₁-neighbour is 0 and the other five neighbours are 1. The neighbour parity is then odd and the difference is again q/2, against q/4.
  - Computation X2(a) confirms both cases at n = 16 (−32768 against q/4 = 16384).
  - The cause is structural: ρ carries the parity digit to the most significant digit, so a unit deviation produces a half-alphabet jump. (m3)'s "no privileged level" is incompatible with the amplitude reading by significance that every bridge reading uses.
  - **Result.** X-NL is NOT-RECOVERED under B-H and B-LW at its declared background.
  - Old: "Whether X-NL has an NL5 leading-order description is the open question Q-B tests; its small-amplitude behaviour has been neither derived nor computed."
  - New: "X-NL has no NL5 leading-order description at its declared background under either bridge reading: a unit deviation, or a smooth B-LW deviation with odd neighbour parity, changes F by q/2, whereas (L1) and (L3) bound the change by q/4 [EA, independent review]. Q-B records this at S3 as NOT-RECOVERED for X-NL; by the owner's ruling it rejects this member only."

**3.7 Verdict on X-NL**

X-NL is genuinely non-affine at the site level, so the owner's first condition holds. It is suitable as a Q-C test member, since it does not preserve the digit levels.

It is unsuitable as a route to O3: it fails Q-B by construction, independently of P-X. Following the owner's table, that finding is kept and nothing is engineered to change it. As the owner states, a failure of X-NL does not establish that A5 is necessary.

**4. P-X (owner emphasis 2): BLOCK as an O3 prediction; do not credit it**

1. **It follows from the selection property.** At t = 1, X-NL's readout digit is digit 1 of the neighbour XOR, combined with a prepared bit. Digit 1 is uniform by the hidden prior, so P-X holds exactly at t = 1 by construction. The 27 readouts have rank 27 over the hidden digit-1 bits (X2(c)), so their joint law is exactly uniform. This is (m4) restated under the prior.
2. **The countercontrol does not discriminate as stated.** The exact linear rule's lowest digit is level-preserving, but the hidden low digits outside R are uniform under the stated preparation. The plan's claim "its readout law is a point mass at every tick" is false. X2(b) on an 11³ torus:
   - at t = 1, the centre is deterministic and the 27 readouts have rank 26;
   - from t = 2, the centre is exactly uniform and the 27 readouts have rank 27;
   - so the linear rule also satisfies P-X for 2 ≤ t ≤ 16.
   The two rules differ only at t = 1, which is the one-step cone. That difference is a fact about level structure and causal range, not a postdicted physical quantity.
3. **No discrimination from other mixing rules.** R_q also moves deeper digits into the lowest digit in one step (audit W1, every level and every q = 2ⁿ). With a uniform hidden prior it is expected to meet P-X in the same way. P-X therefore does not separate X-NL from competing nonlinear dynamics.
4. **The observation is reproduced without X-NL.** "Outcomes of identically prepared finite records are not determined by the prepared record" is reproduced by the linear rule through spatially hidden degrees of freedom. So it is not "a quantity that the exact linear rule gets wrong or leaves undetermined" (§6, second bullet).
5. **Reject test.** It has the right form (prediction and negation within the admissible range), but it is moot.
6. **Minimal change.** None within X-NL. Any randomness statement it supports reduces to its selection property (m4) together with the prior. **O3 is unreachable through X-NL**, both through P-X and through Q-B (§3.6). This is an honest outcome, not a defect to engineer away.

Corrections:
- §4b P-X, countercontrol. Old: "By level preservation (NATIVE-PADIC-1; audit §4.2), its lowest-digit readout is a deterministic function of the prepared low-level content, so its readout law is a point mass at every tick." New: "By level preservation, its lowest-digit readout is a function of the initial lowest digits; under the stated preparation it is deterministic at the centre at t = 1 only, and exactly uniform from t = 2 (independent review, exact computation)."
- §4b, independence caveat. Replace it with: "The joint review judged that P-X is not independent under §6: it follows from (m4) and the hidden prior, it separates X-NL from the linear rule only at t = 1, and it is not expected to separate X-NL from other mixing rules such as R_q. It is not credited toward O3."
- §5, reachability paragraph.
  - Old: "The verdict space is {O1, O2, O3, inconclusive}. O3 through X-NL also needs its prediction P-X (§4b) to count as independent; if the joint review judges that it does not, the verdict space is stated at freeze as {O1, O2, inconclusive}."
  - New: "X-NL fails Q-B at its declared background under both bridge readings (§4b), and its prediction P-X is not independent (joint review). O3 is therefore unreachable through X-NL, and, R_q carrying MS3, unreachable within this plan. The verdict space at freeze is {O1, O2, inconclusive}, unless the owner directs otherwise before freeze (§8, question 1)."
- §8, question 1. Replace it with: "1. X-NL fails Q-B by its definition and P-X is not independent, so O3 is unreachable within this plan. Should the plan freeze with verdict space {O1, O2, inconclusive}, keeping X-NL as a Q-C test member, or should a different candidate be selected first, with its selection criteria fixed and reviewed before any property bearing on Q-B or on a prediction is computed?"

**5. Alternatives paragraph: REVISE**

The paragraph is not fully fair. X-NL was selected for a Q-C property, (m4), while O3 depends on Q-B. Specifically:
- Integer-polynomial rules are dismissed only for level preservation, which bears on Q-C and not on Q-B.
- Threshold rules are dismissed for needing an order on ℤ/q, yet X-NL's own Q-B interface reads amplitude through centred representatives, which is an order.
- The opposite rotation direction is not listed.
- The paragraph does not say that any member labelled RECOVERED-LO has a linear leading-order part by definition. So "not constructed from the linear formula" can only mean provenance of the definition (MS3), not the absence of a linear leading order; read otherwise, it would make O3 unreachable by definition.

Corrections:
- Old: "X-NL was chosen as the minimal rule in the ledger's lattice and (xiii) form whose defining properties are stated independently of the wave equation and which tests cross-level transfer natively."
- New: "X-NL was chosen as the minimal rule in the ledger's lattice and (xiii) form whose defining properties are stated independently of the wave equation and which tests cross-level transfer natively. The selection weighed Q-C's question above Q-B's: integer-polynomial rules were set aside for Q-C reasons only, threshold rules for needing an order that X-NL's Q-B interface also uses, and the opposite rotation direction was not examined. Any member with a RECOVERED-LO label has a linear leading-order part by definition; 'not constructed from the linear formula' refers to the provenance of the definition (MS3), not to that leading order."

**6. The deeper question (owner emphasis 3)**

**A5 presupposes a declared group structure.** A5 is formalized as additivity over the alphabet group (`def A5`; V an additive group), and the ledger declares that group to be ℤ/q. No posit derives that group structure from a physical property:
- SM:240's affine criterion uses ℤ/q's subtraction;
- A5-PHYS's PM1(1a) is classified REPRESENTATIONAL ("the verdict uses V's subtraction");
- A5-PHYS found that every reading forcing linearity names a group operation or a distinguished state.

**What is invariant.** The structure-independent content is membership of `AFF_*` or `LIN_*`: the existence of some site-wise relabelling onto an abelian group in which the rule is affine or additive. That property is non-trivial and testable, as X1 shows for X-NL, and site-wise locality is what keeps it non-vacuous. A global relabelling could make almost any permutation "linear".

**The gap in the plan.** The plan's classes NL1 and NL2 are defined relative to the declared ℤ/q. A NEC-NL1 or NEC-NL2 label could therefore record a property of the chosen description rather than of the dynamics.

**Recommendation: carry this as an explicit question.** Insert in §4 Q-A, after the labels:
- New: "Each NEC label is also stated relative to `LIN_*` and `AFF_*` (some site-wise relabelling onto an abelian group). A NEC-NL1 or NEC-NL2 item that does not survive as NEC relative to `LIN_*` or `AFF_*` is reported as dependent on the declared group structure of the alphabet, which no posit justifies, and does not count toward O1."

Also add an owner question:
- "3. Should A5, if retained, be stated relative to a declared group structure on the alphabet, or as the relabelling-invariant property `LIN_*` or `AFF_*`?"

**7. Proportion, standing, §A.50 and hygiene: CONFIRM**

- **Proportion.** One joint review, as the owner directed; bounded resources; no tooling.
- **Standing.** Accurate. §A.50 items 2, 5 and 6 are stated.
- **Disclosure.** The §12 disclosure is complete; the writer's check is reproduced.
- **Hygiene.** No CR, invisible characters, local paths or `---` rules.

**8. Overall verdict**

**REVISE. The plan is not ready for freeze and execution approval as written. It becomes ready once the corrections in §1 to §6 are applied; a diff check suffices, and no further full review cycle is needed.**

Against the owner's decision table:

| Owner's condition | Finding |
|-|-|
| Is the rule genuinely nonlinear? | Yes: non-affine under every site-wise abelian structure. Its source is a mismatch of two linear structures. |
| Is the prediction independent? | No: P-X is not credited toward O3. |
| Is the candidate suitable? | Unsuitable as an O3 route: it fails Q-B by its definition. The finding is kept. It remains a valid Q-C test member. |

Consequence: within this plan O3 is unreachable. The owner either freezes with the verdict space {O1, O2, inconclusive}, or directs a re-selection with criteria fixed before any Q-B property is computed (§4, question 1). As the owner states, a failure of X-NL does not establish that A5 is necessary.

***

## 5. Diff check of plan revision 3: `75edbb17`. Verdict: ACCEPT once one disclosure line is added to §13

Delivered to the coordinating session at 2026-11-30 20:18 UTC.

**Message as delivered.**

**Plan revision 3 (`75edbb17`): ACCEPT once one disclosure line is added to §13 — then it can go to the owner for the §8 Q1 decision, freeze and execution approval**

Every correction from my joint review is applied verbatim, the §8 options are stated neutrally, and nothing else changed in substance. The one gap is in §13: it discloses `x1` and `x2` but not the third pre-freeze computation (`x3`) I ran for the owner's transfer question. No further review is needed after that line is added. I worked read-only and created no refs.

| Check | Result |
|-|-|
| Every joint-review correction applied verbatim | CONFIRM. All of them: Q-B Method covers each member; B-LW rounding ties; (m2) and (m3) restated; centred representatives in the interface; the separability result; the NOT-RECOVERED finding; the corrected P-X countercontrol and P-X not credited; the alternatives sentence; the relabelling-invariance clause in Q-A; owner question 3. The O1 row additionally counts only NEC labels that survive relative to `LIN_*`/`AFF_*`. That is the author carrying my Q-A clause into §5, and it is consistent with it. |
| §13 disclosure of my pre-freeze computations | REVISE. The `x1` and `x2` entries and their digests are accurate. `x3` is missing; add the bullet below. |
| Reachability paragraph and §8 Q1 | CONFIRM. Options (a) and (b) are stated neutrally, and the verdict space is given under each option without preferring either. |
| New owner question on ℤ/q versus `LIN_*`/`AFF_*` | CONFIRM. Stated as question 3. |
| Author change "O3 could be reached only through X-NL" | CONFIRM. Accurate as a counterfactual, and the next sentence correctly says O3 is unreachable. |
| X-NL unchanged; nothing else changed in substance | CONFIRM. The definition, parameters and P-X are byte-identical to revision 2. |

Bullet to add under §13's disclosure item:
"  - `x3_transfer.py` (sha256 `4b162f883a77de0fe8082f53d6890794a86bf59223772eea7bdb316f13808e59`, output sha256 `fec976518d604e4955bf70c14e3cfb7852783020d3e7ffca7fb2187505b8c535`): whether X-NL's cross-level transfer carries usable information about single deep variables to the readout (exact at t = 1; sampling at n = 4 on a 9³ torus for t ≤ 6)."

**The three X-NL properties the owner asked about**

**1. Is the nonlinearity intrinsic?** Yes, at the level of site-wise descriptions.
- No site-wise relabelling onto any abelian group makes the complete map affine. This covers ℤ/2ⁿ and 𝔽₂ⁿ, for every n ≥ 2 [EA].
- Its source is that the spatial part is 𝔽₂ⁿ-linear while the second-order subtraction is ℤ/2ⁿ-linear, and the two group structures are incompatible.
- So it is genuine, but it comes from a mismatch between two linear structures rather than from a motivated interaction.

**2. Does the cross-level transfer carry usable information, or only scramble it?** On present evidence it scrambles.
- **At t = 1 (exact).** The 27 readout bits on R are rank-27 parity functions of 81 hidden digit-1 bits. No single hidden bit can be recovered from them, even jointly. Information reaches the readout only as parities masked by other uniform hidden bits.
- **For t ≤ 6 (sampling [N]: n = 4, 9³ torus, 60 000 samples per class).** I measured how well the centre's readout history distinguishes the value of one deep bit (TV distance; 1 = perfectly, 0 = not at all).

| Target | TV |
|-|-|
| Positive control: parity of the centre's neighbours' digit 1 | 1.000 |
| Negative control: linear rule, which carries exactly 0 | 0.015 (sampling noise floor) |
| X-NL: centre digit 3 | 0.018 |
| X-NL: centre digit 2 | 0.017 |
| X-NL: neighbour digit 1 | 0.018 |
| X-NL: neighbour digit 3 | 0.017 |

  All four X-NL targets sit at the noise floor. So deep digits reach the readout as randomness, not as a decodable record of specific deep variables.
- **Scope.** This holds under P-X's uniform hidden prior, for the centre's history over six ticks. The joint law over all 27 sites beyond t = 1 and longer horizons were not tested.
- This is consistent with P-X holding "almost automatically", and with P-X adding no explanatory value.

**3. Does the independent prediction add explanatory value?** No.
- P-X follows from the selection property (m4) together with the uniform hidden prior.
- It separates X-NL from the linear rule only at t = 1: from t = 2 the linear rule is exactly uniform too.
- It is not expected to separate X-NL from other mixing rules such as R_q.
- It is not credited toward O3.

**Overall**

X-NL is genuinely non-affine. As an O3 route it is unsuitable: it fails Q-B by its own definition, its cross-level transfer scrambles rather than records, and P-X is not independent. This negative finding should stand as is, without changing the candidate to get a better result. X-NL remains a valid test object for Q-C.

***

## 6. Review of the selection criteria, plan revision 4: `4f37e90f`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 20:31 UTC.

**Message as delivered.**

**Selection criteria in plan revision 4 (`4f37e90f`): REVISE**

The criteria are sound in structure, and every defect is fixable with text changes. Once they are applied, a diff check is enough before the bounded selection round starts. No candidate should be evaluated before then.

I worked read-only: no refs, no GitHub writes, no computation on any candidate, and no candidate named or considered.

The full review, with exact old → new text for every change, is `[local path redacted]` (sha256 `499384aa03529c2644fb7a85b0f318534790543c1be4630eea0f417ca20aae15`; hygiene clean).

| # | Item | Verdict | Finding |
|-|-|-|-|
| 1 | §0 motivation | REVISE (one row) | External analogies are kept apart from internal findings, statuses are correct, and nothing in §0 is a premise, success criterion or evidence. The X-NL row overstates my `x3` result. It should say: no single deep digit is recoverable from the 27 readouts at t = 1 (exact), and none is detectable in the centre's readout history for t ≤ 6 (sampled, at the noise floor), both under a uniform hidden prior. |
| 2 | §1a readings | CONFIRM | R-MOD, R-INV, R-INV-P and R-INV-E are stated correctly, and every Q-A label is reported under both readings. O1 counting only R-INV-surviving necessity is a decision rule that follows the owner's stated preference, not an adopted posit. |
| 3 | X-NL | CONFIRM | §4b is byte-identical to revision 3. Its negative findings are kept, and P-X is not credited toward O3. |
| 4 | D1–D6 | REVISE (D3); D5 note | D1, D2, D4 and D6 are well-defined, fixed and checkable from the definition. D3: a separability witness proves non-affinity but is not the only way, so requiring it could exclude genuinely non-affine rules; require a proof, with the witness as one sufficient route. D5 stays separate from usable transfer. It is an owner-motivated admission requirement that serves Q-C and narrows the pool slightly; it should say so. |
| 5 | D7 | Keep, reworded | See below. |
| 6 | Preference order and bounded round | REVISE | Item 1, item 4 and the round itself (at most six candidates in one list commit, R_q and X-NL excluded, a "no candidate" result allowed, no relaxation, no second search) are confirmed. Item 2's length count depends on how the definition is written; fix the set of primitive operations now. Item 3, "most independently established principles", is writer judgment; make it a count over a fixed list. The exclusion list is incomplete; add it below. |
| 7 | Candidate prediction | REVISE | The commit must come before any computation on the candidate other than the D1–D7 checks, not just before S3. The writer currently chooses which other mixing rule to compare against ("R_q or X-NL"); require the prediction to differ from both. |
| 8 | Reachability | CONFIRM | O1, O2, O3 and inconclusive are each reachable. No selection property decides any outcome, and none is favoured. |
| 9 | Separation of selection from success | REVISE | Changes to the success criteria are cross-references plus the owner-directed scrambling clause in Q-C. That clause is a decision rule but has no measurable definition. I propose a total-variation (TV) threshold, fixed now: for some deep variable fixed at C1, the TV distance between the readout-history laws given its two values exceeds 0.1 at some t ≤ 16, and exceeds the same statistic on the matched level-preserving control by more than its error. |
| 10 | Hygiene | CONFIRM | |

**Additions to the exclusion list (item 6):**
- Nothing from Q-C beyond D5 may be evaluated: no multi-step transfer, and none of the C2 phenomena (real conserved quantity, records, stable structures).
- Properties named in a candidate's motivation are stated during selection, not verified.
- The list commit names the classes and records it drew from, and no candidate is listed because of an anticipated Q-B, K5 or prediction property.

**D7 recommendation: keep it, reworded**

**What D7 is.** When the bridge conditions (L1) and (L3) hold at a background, they imply a bound of D7's form there. So D7 is essentially a necessary condition for a RECOVERED label, derived from Q-B.

**Does it steer toward O3?** No. It only removes candidates for which O3 is impossible by definition, as it was for X-NL. Passing D7 does not make recovery likely: the exact linear rule with α = 1 passes D7 and fails K5. D7 touches nothing that O1 or O2 depends on.

Given the owner's requirement that O3 be genuinely reachable, D7 is a legitimate admissibility condition. Dropping it would allow a repeat of the X-NL situation.

**Two defects in the current text.** D7 quantifies over every q = 2ⁿ, but D1 fixes only q = 2^16, so the rule family is undefined. And D7 does not say it is derived from Q-B.

Exact new text:

"D7 *Interface admissibility.* The definition specifies the rule for every q = 2ⁿ, n ≥ 2. On the centred representatives of §4b, with ⟨r⟩ the centred representative of a residue r, there is a constant K, fixed by the definition and the same for every q = 2ⁿ, such that |⟨F_i(c + y) − F_i(c)⟩| ≤ K·max|y| for every background c in the list commit and every deviation y with max|y| ≤ q/8. D7 is derived from Q-B: (L1) and (L3) at a background imply a bound of this form there, so D7 excludes only candidates whose Q-B failure follows from the definition. It is the only selection condition derived from a success criterion, and it is checked by paper argument from the definition, never by computing a Q-B quantity."

The existing sub-bullets and owner question 4 can stay as drafted. The owner decides.

**Full review file** (sha256 `499384aa03529c2644fb7a85b0f318534790543c1be4630eea0f417ca20aae15`, as delivered).

**Review of the candidate-selection criteria, A5-FEAS-PLAN revision 4 (#1049)**

**0. Standing**

- **Reviewer.** Independent model reviewer, not the writer.
- **Constraints observed.** Read-only, no refs created, no GitHub write. No computation was run on any candidate, and no candidate was named or considered.
- **Object.** `A5-FEAS-PLAN.md` at `4f37e90f9b2a9a316deb71d06bdd99992815c74d`, sha256 `8bb500cefb89a6cbb678170e4940e435053c455f6c775ea7edbadae70e690c83`, diffed against `ddcf414d`.
- **Authority read.** Owner decisions at #1049 c.7290887284 (2026-11-30T20:25:15Z), and the two safeguards relayed by the coordinator.

**Per-item verdicts**

| # | Item | Verdict |
|-|-|-|
| 1 | §0 motivation | REVISE (one row) |
| 2 | §1a, the two readings | CONFIRM |
| 3 | X-NL | CONFIRM |
| 4 | D1 to D6 | REVISE (D3, D5 note) |
| 5 | D7 | KEEP, REWORDED (exact text below) |
| 6 | Preference order and the bounded round | REVISE (order items 2 and 3; exclusion list) |
| 7 | Candidate prediction | REVISE |
| 8 | Reachability | CONFIRM |
| 9 | Separation of selection from success | REVISE (the scrambling clause needs an operational definition) |
| 10 | Hygiene | CONFIRM |

**1. §0 motivation: REVISE**

The external analogies [O] are kept separate from the internal findings, and §0 states that it is not a premise, a success criterion or evidence. The internal findings carry their correct status, with one exception: the X-NL row overstates my computation's scope.

- Old: "| X-NL: its cross-level transfer carries no usable information about single deep digits to the readout (exact at t = 1; sampled at n = 4, 9³ torus, t ≤ 6) | a reviewer's computation before freeze, not an execution result (§13) |"
- New: "| X-NL: under a uniform hidden prior, no single deep digit is recoverable from the 27 readouts at t = 1 (exact), and none is detectable in the centre's readout history for t ≤ 6 (sampled at n = 4 on a 9³ torus, at the noise floor) | a reviewer's computation before freeze, exact at t = 1 and numerical after; not an execution result (§13) |"

**2. §1a: CONFIRM**

- **The readings.** R-MOD, R-INV, R-INV-P and R-INV-E are stated correctly. Every Q-A label is reported under both readings, and R-INV results name P or E.
- **Neither reading is adopted.** O1 counts only necessity that survives under R-INV (revision 3). That is a decision rule reflecting the owner's stated preference, not a posit, and O1's consequence reports which reading holds.
- **Observation, not a defect.** The ledger's ℤ/q is declared, not independently justified (§0). An R-MOD result therefore does not by itself qualify as R-INV-P.

**3. X-NL: CONFIRM**

§4b is byte-identical to revision 3. Its NOT-RECOVERED finding and the non-crediting of P-X are preserved. X-NL is recorded in Q-B and kept as a Q-C test object.

**4. D1 to D6**

**D1, D2, D4, D6: CONFIRM.** Each is well-defined, fixed, and checkable from the definition.

**D3: REVISE.** A separability witness of X-NL's kind is sufficient for non-membership of `AFF_*`, but it is not necessary. A rule can lie outside `AFF_*` while every three-coordinate slice of its local map is separable. Requiring that particular witness could exclude genuinely non-affine candidates.

- Old: "D3 *Not affine under any relabelling.* Not in `AFF_*`, nor in its site-dependent version, for any abelian group: shown by a separability witness of the kind used for X-NL (joint review §3.2)."
- New: "D3 *Not affine under any relabelling.* Not in `AFF_*`, nor in its site-dependent version, for any abelian group, shown by a proof from the definition. A separability witness suffices: input coordinates and values with f(x, b) = f(x′, b) but f(x, b′) ≠ f(x′, b′) for the local map restricted to those coordinates (joint review §3.2)."

**D5: CONFIRM, with a note.** D5 is well-defined. It is kept separate from usable transfer, which (ii) and the exclusion list both place after freeze.

D5 is an owner-motivated admission requirement serving Q-C, not a neutral one, and it narrows the pool for Q-B. In practice the narrowing is small: a level-preserving rule with a linear leading part must contain a linear symmetric neighbour term, which D4 excludes. I recommend adding after D5's text: "D5 serves Q-C and is required by the owner's preference (c.7289631044); it is not a property on which any outcome is decided."

**5. D7: keep, reworded**

**What D7 is.** If (L1) and (L3) hold at a background, then |F̃(c + y) − F̃(c)| ≤ |L y| + εA on the box. So D7 is close to a *necessary condition* for a RECOVERED label at that background, and it is derived from the success criterion.

**Does it steer?** It raises the chance that O3 is possible for the selected candidate, but only by excluding candidates for which O3 is impossible by definition, as it was for X-NL. Passing D7 does not make recovery likely: the exact linear rule with α = 1 passes D7 and fails K5. D7 touches no O1 or O2 condition.

Under the owner's requirement that O3 be genuinely reachable, it is a legitimate admissibility condition, provided it is disclosed as derived from Q-B and is the only success-derived condition admitted. Dropping it would allow a repeat of the X-NL situation.

**Two defects in the present text.**
- D7 quantifies over every q = 2ⁿ, while D1 fixes q = 2^16. The definition must therefore specify a family.
- D7's origin in Q-B is not stated in its own text.

**Exact rewording.**
- Old: "- D7 *Interface admissibility.* On the centred representatives of §4b, with ⟨r⟩ the centred representative of a residue r, there is a constant K, fixed by the definition and the same for every q = 2ⁿ, such that |⟨F_i(c + y) − F_i(c)⟩| ≤ K·max|y| for every background c in the list commit and every deviation y with max|y| ≤ q/8."
- New: "- D7 *Interface admissibility.* The definition specifies the rule for every q = 2ⁿ, n ≥ 2. On the centred representatives of §4b, with ⟨r⟩ the centred representative of a residue r, there is a constant K, fixed by the definition and the same for every q = 2ⁿ, such that |⟨F_i(c + y) − F_i(c)⟩| ≤ K·max|y| for every background c in the list commit and every deviation y with max|y| ≤ q/8. D7 is derived from Q-B: (L1) and (L3) at a background imply a bound of this form there, so D7 excludes only candidates whose Q-B failure follows from the definition. It is the only selection condition derived from a success criterion, and it is checked by paper argument from the definition, never by computing a Q-B quantity."

Keep the two existing sub-bullets. Owner question 4 stays as drafted.

**6. Preference order and bounded round**

**Order item 1: CONFIRM.**

**Order item 2: REVISE.** "Counted from the definition as written" lets the writer's choice of notation set the count. Fix the primitive set now.

- Old: "2. Then the shortest definition: the fewest primitive operations in F, counted from the definition as written."
- New: "2. Then the shortest definition: the fewest occurrences in F of the primitives +, −, ×, ⊕, ∧, ∨, ¬, digit shift or rotation, comparison, min, max and floor division by a constant, each occurrence counting one, after the definition is written over these primitives only."

**Order item 3: REVISE.** "The most independently established physical principles, as listed in the list commit" is the writer's own judgment. Make it a count against a fixed list.

- Old: "3. Then the motivation that rests on the most independently established physical principles, as listed in the list commit."
- New: "3. Then the motivation that names the most entries of this fixed list, each entry stated as a property of the definition: an exact conservation law, an exact symmetry beyond (x) and (xi), information preservation beyond bijectivity, an exact scale relation."

**Order item 4 and the bounded round: CONFIRM.** The round is well specified:
- one list commit of at most six candidates, before any check;
- R_q and X-NL excluded;
- exclusions recorded with reasons;
- a "no candidate" result, with O3 then unreachable;
- no relaxation of the requirements and no second search.

**Exclusion list: REVISE (it is incomplete).** It does not exclude the Q-C phenomena or a candidate's motivation claims.

- Add to "What may not be evaluated during selection": "- any Q-C quantity beyond D5: multi-step transfer (C1 (ii)) and the C2 phenomena (a real conserved quantity, record formation, stable localized structures);"
- Add after the motivation paragraph: "A property named in a motivation is stated, not verified, during selection; it is checked after freeze, and a failure is reported."
- Add to the round's step 1: "The commit also names the classes and records the list was drawn from, and no candidate is listed for an anticipated Q-B, K5 or prediction property."

**7. Candidate prediction: REVISE**

**Fixed timing.** "Before any S3 computation" leaves S1 and S2 open.

- Old: "**The selected candidate's prediction.** Before any S3 computation on the candidate, one commit fixes all of the following:"
- New: "**The selected candidate's prediction.** Before any computation on the candidate other than the D1 to D7 checks, one commit fixes all of the following:"

**Comparison rule.** "At least one other mixing rule (R_q or X-NL)" lets the writer choose the easier comparison. Both rules are already in the plan.

- Old: "and at least one other mixing rule (R_q or X-NL);"
- New: "and each of the other mixing rules in the plan, R_q and X-NL;"

The rest is workable: a reasoned expectation is committed, verified at S3, and not credited if any comparison gives a value within tolerance.

**8. Reachability: CONFIRM**

- O1 depends only on Q-A's necessity proofs (under R-INV). Selection does not touch it, and it is reachable in principle.
- O2 is reachable whenever Q-A is NONE or NEEDS-NL5-ONLY throughout and O3 fails.
- O3 is reachable through an admitted candidate. It is not assured: D7 removes only definitional failure.
- Inconclusive remains.
- No selection property decides any outcome. I find no favouring.

**9. Separation of selection from success: REVISE**

The success criteria are unchanged except for cross-references, the candidate's addition to Q-B's members, O1's reporting clause, and one substantive owner-directed addition to Q-C: the scrambling clause.

That clause is a decision rule, but it is not operational: "converts deeper information into scrambled randomness" has no measurable definition. Fix one before freeze.

- Old (Q-C): "Transfer that only converts deeper information into scrambled randomness counts neither as record formation nor as observational access (§4c)."
- New: "Transfer counts as record formation or observational access only if, for some deep variable fixed in the C1 commit, the total-variation distance between the laws of the readout history given its two values exceeds 0.1 at some horizon t ≤ 16, under the stated hidden prior, and exceeds the same statistic on the matched level-preserving control by more than its sampling or exact error. Transfer that does not meet this counts neither as record formation nor as observational access (§4c)."

The 0.1 threshold and the horizon are choices fixed at freeze. They mirror the statistic of the reviewer's `x3`, whose noise floor at N = 60 000 was 0.015.

**10. Hygiene: CONFIRM**

No CR, no invisible characters, no local paths, no `---` rules. Neutral register.

**Overall verdict**

**REVISE. The criteria are sound in structure and can be fixed in text.**
- Keep D7, reworded as above.
- Fix D3, preference items 2 and 3, the exclusion list, the prediction's timing and comparison rules, the scrambling definition and the §0 X-NL row.

After these, a diff check suffices before the bounded selection round may start. No candidate may be evaluated until then.

***

## 7. Diff check of plan revision 5: `83c7decd`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 20:32 UTC.

**Message as delivered.**

**Plan revision 5 (`83c7decd`): ACCEPT**

Every correction from my criteria review is applied verbatim. §8 marks D7 as pending owner decision and records the Q-C TV criterion as owner-visible, and nothing else changed in substance. The plan can go to the owner for the D7 decision. Once that is made, the single bounded selection round may start.

I worked read-only: no refs created (`refs/review` is empty), no candidate named or computed. Plan file sha256 is `e0709fc9…`; it has no CR, invisible characters, local paths or `---` rules.

| Check | Result |
|-|-|
| §0 X-NL row (scope of my computation) | Verbatim |
| D3 (proof required; separability witness as one sufficient route) | Verbatim |
| D5 note (serves Q-C, decides no outcome) | Verbatim |
| D7 reworded text (q = 2ⁿ family; derived from Q-B; checked by paper argument only) | Verbatim |
| Preference order items 2 and 3 (fixed primitive set; fixed list of property types) | Verbatim |
| Exclusion list (Q-C quantities beyond D5) | Verbatim |
| Motivation properties are stated, not verified, during selection | Verbatim |
| List commit names its sources; no candidate listed for an anticipated Q-B, K5 or prediction property | Verbatim |
| Candidate prediction committed before any computation other than D1–D7 | Verbatim |
| Prediction must differ from the linear rule, R_q and X-NL | Verbatim |
| Q-C TV criterion (> 0.1 at some t ≤ 16, beyond the matched control by more than its error) | Verbatim |
| §8 Q4: D7 marked pending owner decision (keep reworded / drop), before the round | Confirmed |
| §8 item 5: TV criterion recorded as an owner-visible change to a success-criterion decision rule, with its origin and the 0.015 noise floor | Confirmed |
| §15 change log | Accurate and complete |
| Nothing else changed in substance | Confirmed. The diff contains only the items above, the standing line and §15. X-NL §4b, Q-A, Q-B, §5 and §6 are untouched. |

One non-blocking nit: the standing line still lists "an independent review of the criteria" among the steps that follow, although that review is done. It could read "The steps that follow are: the owner's decision on D7; one bounded selection round; a joint check of plan and candidate; and presentation of both to the owner for freeze and execution approval."

***

## 8. Joint check of plan revision 6 and the selection round: `c8dbe82d`. Verdict: REVISE (text only), then to the owner

Delivered to the coordinating session at 2026-11-30 21:11 UTC.

**Message as delivered.**

**Joint check of plan revision 6 and the selection round (`c8dbe82d`): REVISE (text only), then to the owner**

The plan, the list and the selection of S1 all hold. S1's prediction P-S1 is **not credited** toward O3, so O3 is unreachable within this plan and the verdict space at freeze is **{O1, O2, inconclusive}**. After the text edits listed below and a diff check of them, the plan and S1 can go to the owner for freeze and execution approval with that verdict space stated plainly. No second selection round is permitted.

The full check, with exact old → new text, is at `[local path redacted]` (sha256 `88233695abc4e2796e752f3446879071647f938c9f9ebdc6e708099460e77efd`; hygiene clean).

I worked read-only and created no refs. I computed no Q-B, K5, prediction or Q-C quantity. I did run one definitional check, which I disclose here: `s1_defchecks.py` (sha256 `1ada6206…`, output `0250453b…`). It covers the D3 witnesses for S1, S2 and S4; D5 for S1 at every level, n = 2, 3, 4 and 16; and D7 at c = 0 for S1, S2 and S3, exhaustively over deviations up to q/8 at n = 4 and 5. Every check returned true.

| # | Item | Verdict | Finding |
|-|-|-|-|
| 1 | Plan revision 6 | CONFIRM | The standing line is right, §8 Q4 is marked decided with the owner's words, and the Q-C qualification quotes c.7291778542 verbatim. It is consistent with the clause it qualifies: the TV test is necessary, and record formation also needs C4. Nothing else changed. |
| 2 | List commit | CONFIRM | The list was committed at `8b9f93ab` before the result commit `c8dbe82d` and is unchanged since; file hashes match. The classes are sourced. The disclosures are honest: the prior knowledge they disclose concerns admissibility only. No candidate was listed for an anticipated property. |
| 3 | D1–D7 for S1–S5 | CONFIRM | Every PASS and FAIL is correct; see below. |
| 4 | Preference order | CONFIRM | Item 1 is a tie. At item 2, S1 comes first under both readings of primitive arity (5 against 11 and 11, or 1 against 3 and 7). It was applied mechanically. |
| 5 | P-S1 | **NOT CREDITED** | See below. |
| 6 | Reachability | — | At freeze: {O1, O2, inconclusive}. R_q carries MS3, X-NL fails by definition, and P-S1 is not credited. An uncredited candidate is not evidence against nonlinear dynamics, nor for A5's necessity. |
| 7 | Overall | REVISE (text only) | Edits listed at the end. |

**Item 3, the D1–D7 checks in detail:**
- **D3.** The witnesses for S1, S2 and S4 are valid for every n ≥ 2. S3's coset argument is valid: a sum of order-2 subgroups has power-of-2 order, which contradicts the 7 output values. It is silent at n = 2, as the writer disclosed.
- **D4 for S3.** The writer's reading matches D4's text (a sum of indicators, not of values). It does not affect the selection.
- **D5 for S1.** It does couple levels downward at every level after one step. Neighbour values (2^m, 1, 0, …) and (0, 1, 0, …) agree mod 2^m, yet the maximum is 0 against 1 mod 2^m.
- **D7 for S1, K = 1.** Correct on centred representatives. S2 (K = 2) and S3 (K = 6) are also correct. S4 fails, and S5 fails D2 and D4.
- **Is S1 a genuine alternative?** Yes: it is non-affine under every site-wise abelian structure and not built from the linear formula. But it does not remove the representational dependence the owner asked about; it relocates it. S1 keeps the declared group ℤ/q in the second-order subtraction and adds a declared order on the representatives. Its order covariance holds for F, not for the complete step. This belongs in the plan.

**Item 5, why P-S1 is not credited:**
1. **Distinguishing requirement unmet.** §4c requires the commit to state why the quantity should differ from the linear rule and from each of R_q and X-NL. It states a reason only against the linear rule. This alone decides non-crediting.
2. **As written it holds for every rule.** Any telescoping density, such as ρ = h(v_i) − h(v_{i+ê₁}), is "non-constant" with a conserved sum (identically 0). At the 2×1×1 windows fixed for n ∈ {2, 3} this holds for every rule, including the linear countercontrol.
3. **The reject test does not work for an existence claim.** A density found in a small window is also one in a larger window, so holding at a larger window and failing at a smaller one is expected, not a sign of fitting. Combined with point 2, the test would fire by construction.
4. **The GR:58 reading imports its meaning.** Any conserved additive quantity can be called "the" energy (GRAV-PHYS C-ZERO), so the postdiction "energy conservation" is near-tautological unless a property singles energy out.

What survives is a genuine, risky question: does a non-affine rule have a real local conserved quantity that the linear rule lacks? It can be tested in Q-C C2 without credit. Ruling: not credited; O3 is unreachable through S1. This is the round's result, preserved without a second search.

**Text edits needed:**
- P-S1's wording should require a sum that is not constant on phase space (that is, not a constant plus a telescoping difference). This corrects the statement before any computation, not after testing.
- Add a joint-check ruling to the result's §4.
- Replace the plan's reachability paragraph so it states that S1 was selected, that P-S1 is not credited, and that the verdict space is {O1, O2, inconclusive}.
- Name S1 in Q-B's member list and in §7's invariant row.
- Add a sentence on S1 relocating the representational dependence from a declared group to a declared order.

**Full review file** (sha256 `88233695abc4e2796e752f3446879071647f938c9f9ebdc6e708099460e77efd`, as delivered).

**Joint independent check: A5-FEAS-PLAN revision 6 and the bounded selection round (#1049)**

**0. Standing**

- **Reviewer.** Independent model reviewer; not the writer.
- **Constraints observed.** Read-only, no refs created, no GitHub write. No Q-B, K5, prediction or Q-C quantity was computed.
- **Objects at `c8dbe82d845418b7ad77cf70eec78a2009c634f9`.** sha256 verified at both commits:

| File | sha256 |
|-|-|
| `A5-FEAS-PLAN.md` | `fc8eb2752867ed2b…` |
| `A5-SELECTION-LIST.md` | `80fc62d0f8bb1113…` |
| `A5-SELECTION-RESULT.md` | `c0f3e10801e03514…` |

- **Authority read.** Owner decisions at #1049 c.7291778542 (2026-11-30T21:00:20Z) and c.7290887284.
- **Disclosed definitional check.** One script was run on the definitions only, using the standard library, with `python3 -I`. It checks D3's witnesses for S1, S2 and S4; D5 for S1 at every level for n = 2, 3, 4 and 16; and D7 at c = 0 for S1, S2 and S3, exhaustively over neighbour deviations |y| ≤ q/8 at n = 4 and 5.
  - Script `s1_defchecks.py`: sha256 `1ada6206bc6d033fe402ad7ac8bfff9dfb138f28171c163799955c20baeb2968`.
  - Output: sha256 `0250453b165f4a91c4a71d297998aac2a248fe0ad1fadf4d875a4c0d20359075`.
  - Every check returned true.

**Per-item verdicts**

| # | Item | Verdict |
|-|-|-|
| 1 | Plan revision 6 | CONFIRM |
| 2 | List commit | CONFIRM |
| 3 | D1 to D7 for S1 to S5 | CONFIRM, every PASS and FAIL correct |
| 4 | Preference order | CONFIRM, robust |
| 5 | P-S1 | **NOT CREDITED** toward O3 |
| 6 | Reachability | Verdict space at freeze: {O1, O2, inconclusive} |
| 7 | Overall | REVISE (text only); then to the owner |

**1. Plan revision 6: CONFIRM**

- The standing line lists the remaining steps correctly.
- §8 question 4 is marked decided, "keep reworded", and the owner's words are quoted exactly.
- The Q-C qualification quotes c.7291778542 verbatim. It is consistent with the clause it qualifies: "only if" makes the TV test necessary, and the qualification states that it is not sufficient for record formation, which also needs C4.
- `git diff 83c7decd 8b9f93ab` shows only these changes and §16. The list and plan are byte-identical between `8b9f93ab` and `c8dbe82d`.

**2. List commit: CONFIRM**

- **Order of commits.** The list was committed at `8b9f93ab` (21:03:30Z), before the result commit `c8dbe82d` (21:08:32Z), and is unchanged since.
- **Sources.** The classes are sourced: max-plus and ultradiscrete systems [O], threshold networks [O], compatible maps and T-functions [O], and SM:112. Each candidate is the simplest member of its class. Excluding the digit-wise class (X-NL) and the floor-division class (R_q's construction) is consistent with §4c.
- **Disclosures.** The disclosures are honest. The prior knowledge they disclose concerns admissibility (D2, D4, D5, D7), not Q-B, K5, prediction or Q-C properties, which §4c permits. No candidate is listed for an anticipated property.

**3. D1 to D7: CONFIRM**

All checks are correct, confirmed by paper argument and, where noted, by the definitional script.

- **D3 witnesses.**
  - S1: f(0,0,0) = 0 = f(1,1,0), but f(0,0,2) = 2 ≠ 1 = f(1,1,2).
  - S2: the four zero neighbours give min = 0, so f is the same as for S1.
  - S4: f(0,0,0) = 0 = f(0,1,0), but f(0,0,1) = 0 ≠ 1 = f(0,1,1).
  - Each witness is valid for every n ≥ 2.
- **D3 for S3: the coset argument is valid.**
  - Varying one neighbour's pair symbol gives an output coset of im(A_ij) of size 2.
  - The sum of six order-2 subgroups of an abelian group is an elementary abelian 2-group, so its order is a power of 2.
  - The output takes 7 distinct values when q ≥ 8, which is a contradiction.
  - At n = 2 the argument is silent, as the result states. The plan's member is n = 16.
- **D4 for S3.** The writer's reading matches D4's text, "no neighbour sum α Σ over ℤ/q": S3 sums indicators of the values, not the values. It does not affect the selection.
- **D5 for S1.** Neighbour values (2^m, 1, 0, …) and (0, 1, 0, …) agree mod 2^m, but the maximum is 2^m ≡ 0 against 1. A digit at level m therefore changes the output's low m digits in one step, at every 1 ≤ m < n. This is coupling of levels only; usable transfer is a post-freeze question.
- **D7 at c = 0.**
  - S1 (K = 1): if any neighbour deviation is negative, ⟨F⟩ = −(smallest negative magnitude); otherwise F = max y.
  - S2 (K = 2) and S3 (K = 6): confirmed, and the exhaustive check at n = 4 and 5 agrees.
  - S4 fails: with a = 2^{⌊(n−2)/2⌋}, the ratio a²/a grows with n, so no q-uniform K exists.
  - S5 fails D2 and D4.
- **Is S1 a genuine alternative?**
  - It is non-affine under every site-wise abelian structure (D3).
  - It is not built from the linear formula (D4).
  - It has no free parameter.
- **What S1 does not do: it does not remove the representational dependence the owner asked about. It relocates it.** A5 needs a declared group on the alphabet. S1 keeps the declared group ℤ/q in the (xiii) subtraction and adds a declared order on the representatives (A5-PHYS PM6(6b): an order on ℤ/q is a declared choice). The writer records both points, including that order covariance holds for F and not for the complete step. They should be carried into the joint verdict as stated (§7 below).

**4. Preference order: CONFIRM**

- **Item 1 is a tie.** None of S1, S2 or S3 adds a named hypothesis, and each uses the canonical representatives (S3 through its half threshold).
- **Item 2.** S1 is first under the binary-arity reading (5 against 11 and 11) and under the n-ary reading (1 against 3 and 7). The order was applied mechanically, and the selection does not depend on the reading.

**5. P-S1: NOT CREDITED toward O3**

1. **The distinguishing requirement is not met.** §4c requires the commit to state why the predicted quantity should differ from the linear rule and from each of R_q and X-NL. The commit gives a reason only for the linear rule (ENERGY-INV T2). It states that no reason is available for R_q or X-NL, so the requirement is unmet. This alone decides non-crediting.
2. **The statement as written is trivially true for every rule.** "A non-constant real-valued density ρ … such that Σ_i ρ is exactly conserved" is met by any telescoping density, such as ρ = h(v_i) − h(v_{i+ê₁}), at the 2 × 1 × 1 windows fixed for n ∈ {2, 3}. Its sum is identically 0, so it is conserved by every rule, the linear countercontrol included. As written, P-S1 does not discriminate at those cells.
3. **The reject test is not a working adjustability test.** Existence of a conserved density grows with the window: a 1 × 1 × 1 density is also a 2 × 1 × 1 density. Holding at a larger window and failing at a smaller one is therefore expected, not a sign of fitting. With item 2, the test would fire by construction.
4. **The GR:58 reading imports its meaning.** Reading an arbitrary conserved additive sum as GR:58's shell energy assumes the identification it needs. Any conserved quantity in the span can serve as "the" energy (GRAV-PHYS C-ZERO), and "energy conservation in isolated systems" is matched by any conserved quantity. Without a stated property that singles out energy, such as positivity or a role as the generator of time translation, the postdiction is near-tautological in its interface.

**What survives.** The content of P-S1 is a genuine, risky structural question: does a non-affine rule admit a real local conserved quantity that the linear rule lacks? It belongs to Q-C step C2 (a real conserved quantity), where it can be tested without crediting.

**Ruling.** P-S1 is not credited toward O3. O3 is unreachable through S1. This is the round's result. It is preserved, not engineered around, and no second search is started (owner, c.7291778542).

**Text corrections** (A5-SELECTION-RESULT.md §4; no computation has been run, so this corrects the statement and does not adjust it after testing):

- Old: "there exists a non-constant real-valued density ρ on the window W of the two-slice state such that Σ_i ρ(x around i) is exactly conserved by one step on the torus."
- New: "there exists a real-valued density ρ on the window W of the two-slice state such that Σ_i ρ(x around i) is exactly conserved by one step on the torus and is not constant on the torus's phase space (ρ is not a constant plus a telescoping difference)."
- Append to §4: "**Joint check ruling.** P-S1 is not credited toward O3: the commit states no reason for a difference from R_q or X-NL (§4c), the reject test is not a working test for an existence claim over nested windows, and the GR:58 reading does not single out energy among conserved quantities. P-S1's content is tested in Q-C step C2 as a real conserved quantity, without credit."

**6. Reachability**

The verdict space at freeze is **{O1, O2, inconclusive}**.
- R_q carries MS3.
- X-NL fails Q-B by definition, and P-X is not independent.
- S1's prediction is not credited.
- O1, O2 and inconclusive remain reachable, as before.

As the owner states, an uncredited or failed candidate is not evidence against nonlinear dynamics in general, nor evidence that A5 is necessary.

**Text correction** (A5-FEAS-PLAN.md §5, reachability paragraph):
- Old: "If the selection round gives "no candidate", the verdict space at freeze is {O1, O2, inconclusive}; otherwise it is {O1, O2, O3, inconclusive}, stated at freeze."
- New: "The round selected S1 (A5-SELECTION-RESULT.md). Its prediction P-S1 is not credited toward O3 (joint check): its commit states no reason for a difference from R_q or X-NL, as §4c requires. O3 is therefore unreachable within this plan, and the verdict space at freeze is {O1, O2, inconclusive}. S1 remains a Q-B member and a Q-C test object. Neither an uncredited nor a failed candidate is evidence against nonlinear dynamics in general, or for the necessity of A5."

**7. Overall verdict**

**REVISE (text only). Then the plan and S1 can go to the owner for freeze and execution approval**, with the verdict space {O1, O2, inconclusive} stated plainly.

Changes needed:
- the two corrections above (§5 and §6);
- Q-B's member list and §7's invariant row naming S1;
- a sentence in the plan recording that S1 relocates the representational dependence from a declared group to a declared order, and keeps ℤ/q in the (xiii) step.

A diff check of these edits suffices. No second selection round is permitted.

***

## 9. Diff check of the joint-check edits: `640a1d2c`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 21:13 UTC.

**Message as delivered.**

**Joint-check edits at `640a1d2c`: ACCEPT — the plan can go to the owner for freeze and execution approval**

Every edit from my joint check is applied verbatim and nothing else changed in substance. The plan goes with S1 as a test object and the verdict space {O1, O2, inconclusive}. Two non-blocking standing-line nits are below. I worked read-only: no refs and no computation.

| Check | Result |
|-|-|
| Reachability paragraph (§5): S1 selected, P-S1 not credited, verdict space {O1, O2, inconclusive}, no-evidence sentence | Verbatim |
| Relocation sentence (declared group → declared order; ℤ/q kept in the subtraction; order covariance for F only) | Applied, in plan §5 and in the result file |
| Q-B member list and the §7 invariant row name S1 | Applied |
| §13 disclosure of `s1_defchecks.py`, with digests | Applied, accurate |
| P-S1 not credited; joint-check ruling added to the result's §4 | Verbatim |
| Corrected P-S1 wording excludes telescoping | Yes. The sum must be non-constant on phase space, which excludes every coboundary, not only the named telescoping example. |
| Verdict space | {O1, O2, inconclusive} |
| Nothing else changed in substance | Confirmed. The diff is limited to the above, §17 and the standing lines; S1 is unchanged and no second search is started. |
| Writer's addition in Q-C C2 (P-S1's question as C2's real-conserved-quantity test for S1, under C2's gate, no credit) | **Keep.** It carries my ruling's "tested in Q-C step C2 … without credit" into the plan. It stays under C2's existing gate, so it runs only if C1 finds multi-step transfer. It changes no decision rule and credits nothing toward O3. |

The two nits are stale step lists:
- The plan's standing line still lists "one bounded selection round … ; a joint check of plan and candidate" as remaining steps, though both are done. Suggested text: "The step that follows is presentation of the plan and S1 to the owner for freeze and execution approval."
- The result file's standing line still says "A joint independent check of the plan and this result follows (§7, S0c)." That clause can be deleted, since its own standing line already records the check.

***

## 10. S6 independent result review: checkpoint S5 at `e028755c`. Verdict: REVISE (text only). INCONCLUSIVE stands.

Delivered to the coordinating session at 2026-11-30 23:44 UTC. The full review is `A5-S6-REVIEW.md` in this directory (sha256 `48ca9c153a2711b6f940eb07dc992ff0ec241d856d39b6485821a8138186f28e`), committed at `f44fcc75`; it is not repeated here.

**Message as delivered.**

S6 independent result review of the A5 feasibility study (#1049) is done. **Overall verdict: REVISE (text only). INCONCLUSIVE stands.** No item is a BLOCK.

**Deliverable**
- File: [local path redacted]
- sha256: `48ca9c153a2711b6f940eb07dc992ff0ec241d856d39b6485821a8138186f28e`
- Checked clean: no CR characters, no `---`, no invisible characters, no local paths.
- Contents: a per-item table with exact old→new text, the re-run digests, the reviewer's own independent computations, and §A.31 notes.

**Re-runs.** I re-ran s1_controls, s3_qb, s4_c1 and s4_c2, plus x1, x2 and xnl_check. Every output is byte-identical to its committed `.out` file, and every script digest matches its checkpoint table. I did not re-run `s4_c2_rc.py` in full.

**Confirmed**
- **Rules and controls.** The first match of frozen §5 is Inconclusive, and the controls ran before the labels that depend on them. The frozen files are unchanged at e028755c, and the chain from 47964c9d is linear.
- **S2 (Q-A).**
  - K1 to K3 NONE.
  - K5 NEEDS-NL5-ONLY. Its NEC refutation by R_q is sound, conditional on A5-PHYS §5.4, which has model review only. B-H implies B-LW.
  - K7 UNDETERMINED.
  - B1 and B2 RESOLVED-OBSERVER; B4 and B5 OPEN.
  - R9, R17 and R23 are excluded correctly; the operative reason is that O1 counts only K1 to K6.
- **K6 UNDETERMINED was challenged toward O2 and holds.**
  - The frozen plan itself gives no known answer even for the linear rule.
  - The gauge route runs through B4 and B5 (open) and through the state-dependent substratum coupling of SM §6.1.
  - The gravity route rests on SM:144 (open) or GR:162's single-cone condition.
  - An observer-level proof would have to import K6's own content.
- **S3.** All labels confirmed, including S1's two obstructions and X-NL's second obstruction. No S3 label, and no S2 or S4 label, depends on the single-site evaluations above q = 16.
- **S4.**
  - C1 results confirmed. Adding S1 to C1 is within the frozen plan's intent, was disclosed before C2 ran, and cannot affect the verdict because Q-C enters no §5 row.
  - The RC method correction came before any RC computation and preserves the criterion.
  - **All 20 RC cells are genuine proofs.** Constants and telescoping densities satisfy every equation. Rank mod p is at most the rank over ℚ, and every cell reached exactly (unknowns − trivial). Sampling only drops equations, so a full-rank certificate from sampled states is sound. A rank deficit alone would prove nothing, but none occurred.
  - My own independent builder (different prime and seed) reproduces 4 of the 5 cells. Positive controls (F ≡ 0, and the antisymmetric rule) return NOT ABSENT, so the method can detect presence. The n = 3, 2×1×1 cell was not rebuilt independently.
  - TV and SL values were reproduced exactly by independent code. The RF voiding is legitimate and neutral, though its stated ground needs rewording.

**Main REVISE items**
1. **K4 is inconsistent with K6.** S2 labels K4 NEEDS-NL5-ONLY while saying it inherits B4 and B5, the same grounds that make K6 and K7 UNDETERMINED. SM Theorem 21 also says the construction does not fix θ̄; H-top and H-det are open. Recommend K4 → UNDETERMINED, so O2 fails on K4 and K6. The frozen plan's "K1 to K4 hold" and S1's K4 known-answer row overstate SM §5 in the same way. The verdict is unchanged.
2. **Alphabet-bound disclosure is incomplete.** It omits the n = 5 (q = 32) evaluations: x1 is exhaustive there (about 10⁶ evaluations), and S1's witness also runs at n = 5. S1's own statement that all its runs are within the bound is inaccurate.
3. **X-NL's interface was not disclosed as a deviation.** C2 ran X-NL in C1's common setting, not in the Q-C observer interface frozen in §4b.
4. **The gate's scope.** EL holds for R_q at q = 2^16 by paper; SL, Π and access were computed at q = 4, where B-H's (L3) rules out EL. The co-occurrence therefore holds only for R_q as the q = 2ⁿ family, not on any one instance. C3 step 2's sentence on SL is inaccurate for the same reason.
5. **x2 (a) rounding.** At k = 0 the profile value is exactly 1/2; B-LW rounds ties to even, x2 rounds up. With B-LW's rounding the parity is still odd, so the label is unchanged.
6. **Smaller fixes.**
   - The R-INV-P/R-INV-E wording is too broad; results that use no group structure hold under any structure.
   - C-PHYS should be [EA], not [EC].
   - F1 needs a witness for each direction of its equivalence (§A.34); F4, F5 and F6 need their scope stated.
   - The D3 witness and C-XNL are support, not provenance.
   - The method commit did not record the digest of `s4_c2.py` before it was run.
   - The two owner directions given off GitHub need quoting with author and time before landing (§A.42 item 7).

**Disclosure on the read-only rule.** No commits, writes or GitHub writes were made. However, I ran `git fetch origin main` to read A5-PHYS and UNIV-1 on `main`. That updated the local remote-tracking ref `refs/remotes/origin/main` and FETCH_HEAD. The sanctioned fetch of the research branch has the same side effect on its own tracking ref.
