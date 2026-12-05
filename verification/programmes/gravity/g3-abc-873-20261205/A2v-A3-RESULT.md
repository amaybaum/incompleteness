# G3-A, A2(v) on C-EMG and A3 on C-LIN and C-RND (#873): draft result

**Status.** Drafting writer's result, paper-only, for one independent non-author review. Not committed, not posted. No computation, no manuscript change, no premise adopted. Nothing here is established (§A.46 item 1).
**Governing records.** `PLAN.md` rev4 and `STAGE0.md` (frozen) under `verification/programmes/gravity/g3-abc-873-20261205/` at `02429650` (research branch, not on `main`; governing, cited as provenance). Execution base `main` at `63a7fc63`. Main corpus line numbers are at that base.
**Goal link (§A.47).** #873, G3-A: decides, for C-EMG, C-LIN and C-RND, whether the interface energy or AW-EI-1's exits supply a physical energy, or which premise blocks it.
**Evidence layer.** Model-written paper derivation [EA-here], with inputs cited by layer. ENERGY-INV's D1, D2, D4 are model-reviewed paper derivations (`programmes/gravity/energy-inv-873-20261130/CHECKPOINT-S4-PART1.md` §2, §5, §6).

## 1. A2(v), C-EMG: does `a_* Ω_eff` have a local decomposition meeting E-c and E-e?

**What the class supplies.** Transition data at integer steps, T_ij(k) = |⟨i|U^k|j⟩|², carry e^{−i(θ_a−θ_b)k} only: the eigenphases of the visible evolution U mod 2π, up to (i) a common shift c (K-C2; `shift_modsq`, `OIBridge/BohrFrequency.lean:235`; GR:294 "the energy origin is a global phase") and (ii) one global reflection θ → −θ (entrywise conjugation of U leaves every |U_ij|² unchanged; GR:180-186, 294). No H-* condition, no branch and no passive oriented state is used.

**V1 (the candidate itself is circle-valued).** Without a lift, `a_* Ω_eff` assigns to an eigenmode a value in ℝ/2πa_*ℤ. A real value needs an integer n_a per mode (GR:86: "ω_a = θ_a + 2πn_a with n_a selectable per eigenmode"; Main:276). So E-b, for `a_* Ω_eff`, needs a lift. This is the circle analogue of SM:296's mod-q E, which K-TRIV rejects for the same reason (ENERGY-INV F1: no real ordering).

**V2 (no branch-free fixed rule survives) [EA-here].** Let a candidate assign f(θ_a) to the mode a, for one fixed f: ℝ/2πℤ → ℝ applied to every visible evolution.
- *Shift covariance.* Since the reconstruction is fixed only up to the common shift c, which can be any point of the circle, the candidate's differences are data-determined only if f(θ+c) − f(θ'+c) = f(θ) − f(θ') for all θ, θ', c. Then k(c) := f(θ+c) − f(θ) does not depend on θ, and k(c+c') = k(c) + k(c'). So f = f(0) + k with k a homomorphism ℝ/2πℤ → ℝ.
- *Torsion.* k vanishes on every torsion phase: if pθ ≡ 0 then p·k(θ) = k(0) = 0. Every eigenphase of a finite-order evolution is torsion, in particular of U_φ and of every permutation representation (Main:274-276, :662).
- *Regularity.* A Lebesgue-measurable homomorphism of the circle into ℝ is continuous, hence 0 by compactness. A non-measurable one is obtained only from a Hamel basis (axiom of choice); none is specified by the transition data, so it fails E-a.
- So f is constant and the candidate fails E-d. The principal branch, or any single-sheet cut, is a fixed rule that is not shift-covariant; that is why it is a branch choice.

**V3 (spectrum-dependent rules) [EA-here].** A rule may read the whole spectrum (for example, cut the circle at its largest gap and lift into one sheet). E-e is read here with its T4c clause: for separated regions, or non-interacting copies, totals add exactly. On m non-interacting copies of U the product mode (a, …, a) has phase mθ_a, so additivity requires f_{U^{⊗m}}(mθ_a) = m·f_U(θ_a) + λ·(size). If the rule's values lie, after removing λ·size, in a bounded set (every single-sheet lift lies in an interval of length 2π·a_*), then f_U(θ_a) − λ·(size)/m → 0, and E-d fails. An unbounded rule must assign winding numbers n_a beyond one sheet, which is a branch of log U (PLAN §3 item 9).
- *Not examined:* spectra whose phase group has rank exactly 1 (all phases integer multiples of one irrational phase, mod torsion). There n is recoverable from nθ₀ mod 2π and a lift is fixed up to μ. C-EMG supplies no such spectrum; it is non-generic. Recorded, not decided.

**E-c.** Given a lift, E-c asks whether Σ_a a_*(θ_a+2πn_a)P_a is a sum of local terms. Lifts differ by 2πK with K of integer spectrum commuting with U, so locality is a property of the lift, not of U. On the substratum the corresponding question (CT3) is open: `audits/physical-realization/continuous-time-audit.md` records the function-of-P route as dead at every width ≤ L−1 and a width-2 obstruction at q = 2 outside an arithmetic set, both finite-volume and computational, with the static local generator undecided. A locality-selected branch would be a further selection principle. A2(v) does not reach it.

**What fixes the zero.** Nothing in C-EMG. The common shift c is invisible (K-C2); a lift adds the choice of a uniform 2πk; and if a local decomposition were granted, a per-site constant λ gives E → μE + λN (K-C1, G-REF). The sign of μ is the reflection (ii). The zero is fixed only by a convention (offset unit 1, DZ) or a premise, consistent with GR:579.

**Label, C-EMG: NEEDS-PREMISE.** Named: **P-LIFT**, a real lift of the visible eigenphases (a branch of log U, PLAN §3 item 9), needed for E-b and E-e; for E-c, further, **P-LOCBR**, a lift selected by locality, which (S, φ) is not shown to supply. Every route that is not closed needs P-LIFT: V1 directly, V3's unbounded case directly. V2 and V3's bounded case are closed by proof. E-g holds by construction and does not discriminate (STAGE0 §5).
- *Reading for the reviewer.* Rule 1 is applied over the routes still open. On the stricter reading, where a route closed by proof bars rule 1, the label would fall to rule 5 only with the rank-1 case closed. It is not, so that reading gives OPEN.

## 2. A3: AW-EI-1's exits (`energy-inv-873-20261130/VERDICT-S5.md:91`, `:139`)

"Coarse-grained version" of a non-additive conserved function G is read in two forms: (a) a block sum Σ_B g(s|_B), a real finite-range density; (b) region functions G_V = f(I_V) of additive region totals I_V. Other forms are not covered.

**A3-T (torsion lemma) [EA-here], any class.** Let I_V be region totals of local densities valued in a finite abelian group Γ (for example SM:296's E, Q_B, P_C mod q), and G_V = f(I_V) real. Suppose E-e holds with zero boundary term for separated regions, and states on separated regions can be chosen independently (full phase space). Take a value a realized on a region A, and 2·ord(a) pairwise separated translates carrying the same restriction. Then f(0) = ord(a)·f(a) = 2·ord(a)·f(a), so f(a) = 0. Hence G ≡ 0 and E-d fails. This covers the integer lift ℓ(E_V) (which therefore fails E-e) and regional forms of cos(2πE/q). If Γ = ℝ^k, additivity on the realized ℤ-module makes f linear, giving no quantity beyond the totals already present. V2 is this lemma's circle form.

**A3-Q (quasi-local densities, C-LIN) [EA-here].** Class P rule, d ≥ 2, α a unit mod q (prime q by D2; composite q by D4, which gives the same "no finite orbit" statement). Let ρ = Σ_r ρ^{(r)}, with ρ^{(r)} on W_r = {0..r}^d and σ_R := Σ_{r>R}(2r+3)^d‖ρ^{(r)}‖_∞ → 0. Suppose its total is exactly conserved on infinitely many tori (E-c with V a torus, ∂V = ∅). Then:
- *Class sums are F̂-invariant.* Take L ≥ 2R+6. By Lemma B and D1's proof, a character χ̂ in S_δ (span δ ≤ R+2) has coefficient C^{≤R}_{F̂⁻¹δ} − C^{≤R}_δ in Q^{≤R}∘F − Q^{≤R}. In the tail it has coefficient at most 2σ_R: at most (r+3)^d translates of χ̂ fit in a window, and each Fourier coefficient is at most ‖ρ^{(r)}‖_∞. With |C_γ − C^{≤R}_γ| ≤ σ_R, this gives |C_{F̂⁻¹δ} − C_δ| ≤ 4σ_R for every R, so the two are equal.
- *All class sums vanish.* |C_γ| ≤ σ_{span γ−1} → 0. D2/D4 make every F̂-orbit of classes infinite, so each orbit reaches unbounded span. C is constant on orbits, so C_γ = 0 for every nonzero class.
- *Sub-extensive fluctuations.* Under the uniform measure, densities on disjoint windows are independent. The two bounds give Var(Q_L)/N ≤ (2Σ_{r>R}(2r+1)^{d/2}‖ρ^{(r)}‖_∞)² → 0. The total has no extensive configuration dependence.
- *Gap G-QL.* Whether C ≡ 0 forces Q_L to be exactly constant on each torus (a quasi-local Lemma C) is not proved. Lemma C's termwise construction needs decay faster than q^{−(r+1)^d}. Any residual sits in characters of span ≥ (L−2)/2, at torus scale and orbit-function-like. Non-summable tails are not examined.

**Sector-only invariants.** C-LIN (class P) and C-RND are posed on the full phase space, so a quantity conserved only on a sector fails E-c at V = torus off the sector. Restricting the class to a sector is a class change and needs a selection of the sector (a premise). It also breaks K-TRIV. On the uniform sector u_x = u, v_x = v, invariant under any translation-invariant rule, the update is one invertible map of (ℤ/q)², of finite order, for both the exact and the rounded rule. Σ_x g(s_x), with g an orbit indicator of that map, then meets E-b to E-e on the sector, with zero flux. So E-d's trivial space, defined on the full phase space, does not reject orbit functions once a class is restricted to a sector. A sector exit therefore also needs a sector-relative triviality, which is a criterion change, and that is the owner's (STAGE0 §6).

**Other couplings and site identifications.** They lie outside C-LIN and C-RND as fixed. Using one is a new rule, or a selection under ledger item (viii) (Main:740), which is a §A.50 item 6 premise. Enumerating identifications needs computation: stop, owner.

**Labels.**
- **C-LIN: OPEN.**
  - Closed: (a) by D3 (a finite-range density exactly conserved is trivial); (b) by A3-T; sector-only, in class, by E-c.
  - Narrowed: quasi-local densities by A3-Q, to G-QL plus non-summable tails.
  - Premise-bound: sector restriction; other couplings and identifications.
  - Not every route needs a premise and the class proof is incomplete, so neither rule 1 nor rule 5 matches. The cap PARTIAL-E (STAGE0 §5) is not reached: no candidate meets E-a to E-e.
- **C-RND: OPEN.**
  - (a) is a finite-range real density, which is A2(iii)'s question. Its enumeration is an owner stop (G3-W1's 47 classes are a consistency check only, K-A2).
  - A3-T applies to any finite-group totals the rounded rule has; none is known on `main`.
  - A3-Q does not transfer: the rounded rule is not a group endomorphism, so there is no character reduction.
  - The sector and coupling findings are as for C-LIN.

## 3. Controls

| Control | A2(v) C-EMG | A3 C-LIN / C-RND |
| --- | --- | --- |
| K-TRIV orbit functions | Not reachable: candidates are functions of the phases | Rejected on the full space. On sectors they pass E-b to E-e, so the restricted criterion set is defective (finding) |
| K-TRIV mod-q E | Circle analogue rejected (V1); real functions zero (V2) | A3-T: every real function of mod-q totals that meets E-e is 0 |
| K-TRIV coboundaries, N | Zero shift = λN freedom | D3 / Lemma C; quasi-local, C ≡ 0 (G-QL open) |
| K-A1 MOD-Q-ONLY | n/a | Consistent, and extended to quasi-local class content |
| K-A2 | n/a | Not used as input |
| K-A3 Gibbs shell | Not reinstated: no configuration-diagonal state used | n/a |
| K-C1 | μ (its sign is the reflection) and λ both free | No candidate |
| K-C2 | Holds; it drives V2 | n/a |
| §3 items 1-9 | None used; item 9 is the named premise | None used |

## 4. §A.31 pressure tests (favourable readings)

- "E-g passes on C-EMG." It does so by construction (STAGE0) and is not evidence.
- "Eigenphases add mod 2π over composites, so a native additive charge exists." It is circle-valued; V2 and V3 close every real version that needs no lift.
- "Rank-1 spectra fix the lift." This is non-generic and not supplied by C-EMG. Recorded, not used.
- "Quasi-local densities escape MOD-Q-ONLY." They escape only through torus-scale characters with sub-extensive variance (A3-Q). This is not an energy candidate unless G-QL is decided.
- "Uniform-sector densities meet E-b to E-e." They are orbit functions, which K-TRIV rejects; the finding is a defect of sector-restricted criteria, not a candidate.

## 5. Corpus search (§A.19) and off-`main` trace (§A.42 item 8)

- Searched `papers/`, `book/` and `verification/` on `main` for branch selection, local logarithms, Floquet, antiunitary orientation and quasi-local conservation. That search found the continuous-time audit, GR:180-186 and GR:294, and ENERGY-INV's out-of-scope list. No record found decides A3-Q, A3-T, V2 or V3.
- Novelty relative to the literature is not assessed. Two external results are related and were not read here: the measurable-homomorphism fact is standard, and the Floquet / QCA index literature concerns locality of logarithms.
- PLAN.md and STAGE0.md at `02429650`: governing records, off `main`; their landing is the plan's matter. No other off-`main` reference.

## 6. Productivity (PLAN §8)

The gem bar is met. A3-Q (C ≡ 0, and Var = o(N)) and V2 (shift covariance forces a homomorphism of the circle) are strictly stronger than §1 and constrain candidates. The sector finding exposes a hidden assumption in E-d: its trivial space is defined relative to the full phase space. A3-T is ELABORATING (F1 generalized).
