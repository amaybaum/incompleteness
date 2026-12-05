# G3-A, A2(v) on C-EMG and A3 on C-LIN and C-RND (#873): draft result

**Status.** rev1, WIP / UNVERIFIED. rev0 was committed at `1e8f8214`; rev1 answers its independent review (REVISE: B1, B2, N1–N8). Paper-only, for re-review. No computation, no manuscript change, no premise adopted. Nothing here is established (§A.46 item 1).
**Governing records.** `PLAN.md` rev4 and `STAGE0.md` (frozen) under `verification/programmes/gravity/g3-abc-873-20261205/` at `02429650` (research branch, not on `main`; governing, cited as provenance). Execution base `main` at `63a7fc63`; main-corpus line numbers are at that base.
**Goal link (§A.47).** #873, G3-A: decides, for C-EMG, C-LIN and C-RND, whether the interface energy or AW-EI-1's exits supply a physical energy, or which premise blocks it.
**Evidence layer.** Model-written paper derivation [EA-here], with inputs cited by layer. ENERGY-INV's D1, D2 and D4 are model-reviewed paper derivations (`programmes/gravity/energy-inv-873-20261130/CHECKPOINT-S4-PART1.md` §2, §5, §6).
**Reading of E-e used throughout.** For separated regions or non-interacting copies, totals add exactly. This is ENERGY-INV's T4c clause (`energy-inv-873-20261130/PLAN.md:76`), the case ∂A ∩ ∂B = ∅ of E-e. V3 and A3-T depend on it.

## 1. A2(v), C-EMG: does `a_* Ω_eff` have a local decomposition meeting E-c and E-e?

**What the class supplies.** Transition data at integer steps, T_ij(k) = |⟨i|U^k|j⟩|², carry only e^{−i(θ_a−θ_b)k}: the eigenphases of the visible evolution U mod 2π.
- They are fixed at most up to at least two invisible transformations: (i) a common shift c (K-C2; `shift_modsq`, `OIBridge/BohrFrequency.lean:235`; GR:294); (ii) one global reflection θ → −θ (entrywise conjugation of U leaves every |U_ij|² unchanged; GR:180, :294).
- That these exhaust the residual freedom holds only conditionally, on H-BG and the reconstruction hypotheses (GR:186; GR:178). Only their invisibility is used here.
- No H-* condition, no branch and no passive oriented state is used.

**V1 (the candidate itself is circle-valued).** Without a lift, `a_* Ω_eff` assigns each eigenmode a value in ℝ/2πa_*ℤ. A real value needs an integer n_a per mode (GR:84: "ω_a = θ_a + 2πn_a with n_a selectable per eigenmode"; Main:276). This is the circle analogue of SM:296's mod-q E, which K-TRIV rejects (`energy-inv-873-20261130/VERDICT-S5.md:96`: no real ordering).

**V2 (no branch-free fixed rule survives) [EA-here].** Let a candidate assign f(θ_a) to the mode a, for one fixed f: ℝ/2πℤ → ℝ applied to every visible evolution.
- *Shift covariance.* The common shift c can be any point of the circle, so data-determined differences require f(θ+c) − f(θ'+c) = f(θ) − f(θ') for all θ, θ', c. Then k(c) := f(θ+c) − f(θ) is independent of θ and additive, so f = f(0) + k, with k a homomorphism ℝ/2πℤ → ℝ.
- *Torsion.* If pθ ≡ 0 then p·k(θ) = k(0) = 0. This alone settles every evolution whose phases are all torsion, including U_φ and every permutation representation (Main:274, :662).
- *Regularity.* A Lebesgue-measurable homomorphism of the circle into ℝ is continuous, hence 0 by compactness. A nonzero discontinuous homomorphism cannot be constructed without a choice principle (a Hamel basis). None is specified by the data, so it fails E-a.
- So f is constant and fails E-d. The principal branch, or any single-sheet cut, is a fixed rule that is not shift-covariant; that is why it is a branch choice.

**V3 (spectrum-dependent rules) [EA-here].** A rule f_U may read the whole spectrum, for example by cutting the circle at its largest gap.
- *Additivity.* Write g_U := f_U − λ·size_U. On U^{⊗m} the product modes (a,…,a) and (b,…,b) have phases mθ_a and mθ_b. Exact additivity gives g_m(mθ_a) = m·g_U(θ_a). Hence g_U(θ_a) − g_U(θ_b) = [g_m(mθ_a) − g_m(mθ_b)]/m.
- *Bounded width.* If the width of g_{U'} over modes is at most B uniformly in U', then every difference of g_U is O(1/m), so it is 0, and E-d fails. Every single-sheet lift has B = 2πa_*.
- *Unbounded width.* The rule must assign winding numbers beyond one sheet. Such an assignment is a branch, forbidden by PLAN §3 item 9 unless the data select it.
  - *Rank 1.* If the spectrum's phase group has rank 1 (all phases integer multiples of one irrational θ₀, mod torsion), n is recoverable from nθ₀ mod 2π. A multi-sheet lift is then fixed by the data up to μ, and it is not a forbidden branch.
  - *Not decided.* Whether C-EMG's visible evolutions can have rank-1 spectra, and whether E-e on composites of independent generators fixes or excludes the lift at rank ≥ 2. Finite order of U (all phases torsion) would exclude rank 1. It holds for permutation representations, but this note does not show it for C-EMG's visible evolution as such.

**E-c.** Given a lift, E-c asks whether Σ_a a_*(θ_a+2πn_a)P_a is a sum of local terms. Lifts differ by 2πK, with K of integer spectrum commuting with U, so locality is a property of the lift. On the substratum the analogous question (CT3) is open (`audits/physical-realization/continuous-time-audit.md`: the function-of-P route is dead at every width ≤ L−1; a width-2 obstruction holds at q = 2 outside an arithmetic set; both are finite-volume and computational). A lift selected by locality would be a further selection principle.

**What fixes the zero.** Nothing in C-EMG.
- The common shift is invisible (K-C2).
- A lift adds the choice of a uniform 2πk.
- If a local decomposition were granted, a per-site constant gives E → μE + λN (K-C1, G-REF), and the sign of μ is the reflection (ii).
- The zero is therefore fixed only by a convention (offset unit 1, DZ) or a premise, consistent with GR:579.

**Label, C-EMG: OPEN.**
- *Closed by proof:* V2, and V3 for rules of bounded width.
- *Need a premise:* V1 and V3's unbounded case at rank ≥ 2 need **P-LIFT**, a real lift of the visible eigenphases (a branch of log U, PLAN §3 item 9), as far as is shown here; whether E-e on composites fixes the lift at rank ≥ 2 is the undecided item of V3 above. E-c further needs **P-LOCBR**, a lift selected by locality, which (S, φ) is not shown to supply.
- *Undecided:* the rank-1 route, which needs no forbidden branch. Rule 1 therefore does not match, and with no complete proof rule 5 does not either.
- *E-g* holds by construction and does not discriminate (STAGE0 §5).

## 2. A3: AW-EI-1's exits (`energy-inv-873-20261130/VERDICT-S5.md:91`, `:139`)

A "coarse-grained version" of a non-additive conserved function G is read in two forms: (a) a block sum Σ_B g(s|_B), which is a real finite-range density; (b) region functions G_V = f(I_V) of additive region totals I_V, with f independent of V, as for a translation-invariant candidate. Other forms, including an f_V that depends on V, are not covered.

**A3-T (torsion lemma) [EA-here], any class.**
- *Statement.* Let I_V be the region totals of local densities valued in a finite abelian group Γ (for example SM:296's E, Q_B, P_C mod q), and G_V = f(I_V) real. Suppose E-e holds exactly for separated regions, and states on separated regions can be chosen independently (full phase space). Then G ≡ 0, and E-d fails.
- *Proof.* Take a value a realized on a region A, and 2·ord(a) pairwise separated translates carrying the same restriction. Then f(0) = ord(a)·f(a) = 2·ord(a)·f(a), so f(a) = 0.
- *Coverage.* This covers the integer lift ℓ(E_V), which therefore fails E-e, and regional forms of cos(2πE/q).
- *Real-valued totals.* If I_V = Σ_{x∈V} ρ_x is real, additivity makes f a homomorphism on the group generated by the realized values. So G_V = Σ_{x∈V} f(ρ_x) is again the total of a real local density, which for C-LIN falls in the density classes already treated (D3 and A3-Q); for C-RND the reduction points to A2(iii).
- V2 is this lemma's circle form.

**A3-Q (quasi-local densities, C-LIN) [EA-here].** Class P rule, d ≥ 2, α a unit mod q (prime q by D2; composite q by D4, which gives the same no-finite-orbit statement). Let ρ = Σ_r ρ^{(r)}, with ρ^{(r)} supported on W_r = {0..r}^d and σ_R := Σ_{r>R}(2r+3)^d‖ρ^{(r)}‖_∞ → 0. Suppose the total is exactly conserved on infinitely many tori (E-c with V a torus, ∂V = ∅).
- *Class sums are F̂-invariant.* Take L ≥ 2R+6. By Lemma B and D1's proof, a character χ̂ in S_δ, with span δ ≤ R+2, has coefficient C^{≤R}_{F̂⁻¹δ} − C^{≤R}_δ in Q^{≤R}∘F − Q^{≤R}. In the tail its coefficient is at most 2σ_R: at most (r+3)^d translates of χ̂ fit in a window, and each Fourier coefficient is at most ‖ρ^{(r)}‖_∞. With |C_γ − C^{≤R}_γ| ≤ σ_R, this gives |C_{F̂⁻¹δ} − C_δ| ≤ 4σ_R for every R, so the two are equal.
- *All class sums vanish.* |C_γ| ≤ σ_{span γ−1} → 0. D2 and D4 make every F̂-orbit of classes infinite, so each orbit reaches unbounded span. C is constant on orbits, so C_γ = 0 for every nonzero class.
- *Variance.* On a torus with L ≥ 2R+2, write Q_L = Q^{≤R} + Σ_{r>R} Q^{(r)}.
  - The nonconstant part of Q^{≤R} is Σ_γ C^{≤R}_γ S_γ. Here C^{≤R} = −C^{>R}, with C^{>R}_γ := Σ_{r>R} C^{(r)}_γ, because C ≡ 0.
  - The S_γ are orthogonal with ‖S_γ‖₂² = N (Lemma B), so sd(Q^{≤R}) = √N·‖C^{>R}‖_{ℓ²}.
  - The triangle inequality gives ‖C^{>R}‖_{ℓ²} ≤ Σ_{r>R}‖C^{(r)}‖_{ℓ²}.
  - Cauchy–Schwarz per class (at most (r+1)^d representatives in W_r) with Parseval gives ‖C^{(r)}‖_{ℓ²} ≤ (r+1)^{d/2}‖ρ^{(r)}‖_∞.
  - Under the uniform measure, functions of disjoint windows are independent. Each window overlaps at most min(N, (2r+1)^d) translates, so sd(Q^{(r)}) ≤ √N(2r+1)^{d/2}‖ρ^{(r)}‖_∞.
  - Taking R = ⌊(L−6)/2⌋ → ∞ as L → ∞ gives sd(Q_L)/√N ≤ Σ_{r>R}[(r+1)^{d/2} + (2r+1)^{d/2}]‖ρ^{(r)}‖_∞ → 0.
  - So Var(Q_L) = o(N): there is no extensive fluctuation over typical configurations.
- *Gap G-QL.* Whether C ≡ 0 forces Q_L to be constant over all configurations on each torus (a quasi-local Lemma C) is not proved.
  - Lemma C's termwise construction bounds each coboundary by dr times the Fourier ℓ¹ norm of ρ^{(r)}. That norm is at most √(q^{2(r+1)^d})·‖ρ^{(r)}‖₂ = q^{(r+1)^d}‖ρ^{(r)}‖₂, since W_r carries q^{2(r+1)^d} characters. The construction would close G-QL when Σ_r r·q^{(r+1)^d}‖ρ^{(r)}‖_∞ < ∞ (sketch: the exchange of the sums over r and γ, and the telescoping of coboundaries on tori where windows wrap, r ≥ L, are not written out).
  - Any residual dependence on atypical configurations lies in characters of span ≥ (L−2)/2, at torus scale and orbit-function-like.
  - Non-summable tails are not examined.

**Sector-only invariants.** C-LIN (class P) and C-RND are posed on the full phase space, so a quantity conserved only on a sector fails E-c at V = torus off the sector. Restricting the class to a sector is a class change and needs a selection of the sector, which is a premise.
- *K-TRIV breaks on a sector.* Take the uniform sector u_x = u, v_x = v, which any translation-invariant rule preserves. There the update is one invertible map of (ℤ/q)² of finite order, for both the exact and the rounded rule. Σ_x g(s_x), with g an orbit indicator of that map, meets E-b to E-e on the sector with zero flux.
- *Consequence.* E-d's trivial space is defined relative to the full phase space, so it does not reject orbit functions once a class is restricted to a sector. A sector exit therefore also needs a sector-relative triviality, which is a criterion change and the owner's (STAGE0 §6).

**Other couplings and site identifications.** They lie outside C-LIN and C-RND as fixed. Using one is a new rule, or a selection under ledger item (viii) (Main:740), which is a §A.50 item 6 premise. Enumerating identifications needs computation: stop, owner.

**Labels.**
- **C-LIN: OPEN.**
  - Closed: (a) by D3; (b) by A3-T; sector-only invariants, in class, by E-c.
  - Narrowed: quasi-local densities, by A3-Q, to G-QL plus non-summable tails.
  - Premise-bound: sector restriction; other couplings and identifications.
  - Neither rule 1 nor rule 5 matches. The cap PARTIAL-E (STAGE0 §5) is not reached: no candidate meets E-a to E-e.
- **C-RND: OPEN.**
  - (a) is A2(iii)'s question (finite-range real densities). Its enumeration is an owner stop; G3-W1's 47 classes are a consistency check only (K-A2).
  - A3-T applies to any finite-group totals the rounded rule has; none is known on `main`.
  - A3-Q does not transfer: the rounded rule is not a group endomorphism, so there is no character reduction.
  - The sector and coupling findings are as for C-LIN.

## 3. Controls

| Control | A2(v) C-EMG | A3 C-LIN / C-RND |
| --- | --- | --- |
| K-TRIV orbit functions | Not reachable: candidates are functions of the phases | Rejected on the full space. On sectors they pass E-b to E-e, so the restricted criterion set is defective (finding) |
| K-TRIV mod-q E | Circle analogue rejected (V1); real fixed-rule functions are constant (V2) | A3-T: every real function of mod-q totals that meets E-e is 0 |
| K-TRIV coboundaries, N | Zero shift = λN freedom | D3 / Lemma C; quasi-local, C ≡ 0 (G-QL open) |
| K-A1 MOD-Q-ONLY | n/a | Consistent, and extended to quasi-local class content |
| K-A2 | n/a | Not used as input |
| K-A3 Gibbs shell | Not reinstated: no configuration-diagonal state used | n/a |
| K-C1 | μ (its sign is the reflection) and λ both free | No candidate |
| K-C2 | Holds; it drives V2 | n/a |
| §3 items 1-9 | None used; item 9 is the named premise of the premise-bound routes | None used |

## 4. §A.31 pressure tests (favourable readings)

- "E-g passes on C-EMG." It does so by construction (STAGE0) and is not evidence.
- "Eigenphases add mod 2π over composites, so a native additive charge exists." It is circle-valued. V2 and V3's bounded case close every real version; the rank-1 route is left open, not credited.
- "Rank-1 spectra fix the lift." This is undecided for C-EMG and is the reason the label is OPEN. It is not used as a candidate.
- "Quasi-local densities escape MOD-Q-ONLY." They escape at most through torus-scale characters, with no extensive fluctuation over typical configurations (A3-Q). This is not an energy candidate unless G-QL is decided.
- "Uniform-sector densities meet E-b to E-e." They are orbit functions, which K-TRIV rejects; the finding is a defect of sector-restricted criteria, not a candidate.

## 5. Corpus search (§A.19) and off-`main` trace (§A.42 item 8)

- Searched `papers/`, `book/` and `verification/` on `main` for branch selection, local logarithms, Floquet, antiunitary orientation and quasi-local conservation. The search found the continuous-time audit, GR:180-186 and GR:294, and ENERGY-INV's out-of-scope list. No record found decides A3-Q, A3-T, V2 or V3.
- Novelty relative to the literature is not assessed. Two related results were not read here: the measurable-homomorphism fact is standard, and the Floquet and QCA index literature concerns the locality of logarithms.
- PLAN.md and STAGE0.md at `02429650` are governing records off `main`, and rev0 is at `1e8f8214`; their landing is the plan's matter. No other off-`main` reference is made.

## 6. Productivity (PLAN §8)

The gem bar is met.
- A3-Q (C ≡ 0, Var = o(N)) and V2 (shift covariance forces a homomorphism of the circle) are strictly stronger than §1 and constrain candidates.
- The sector finding exposes a hidden assumption in E-d: its trivial space is relative to the full phase space.
- A3-T is ELABORATING (F1 generalized).
