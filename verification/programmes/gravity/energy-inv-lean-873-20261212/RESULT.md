# Result: ENERGY-INV algebraic core, Lean Module 1 (#873, Workstream B)

**Outcome label: PARTIAL-M1.** Module 1 (A-1 to A-7 with A-5p) and controls C-1 to C-3 are kernel-checked. Module 2 was not authorized and stays paper. SUCCESS, as the plan defines it, would also need B-1 to B-9a and C-4 to C-8. No fallback of §6 or §9 was used.

File: `verification/programmes/gravity/energy-inv-lean-873-20261212/EnergyInvCore.lean`, SHA-256 `d0fd5972d00eb64c840071dc49685dda91247efcdefc37922fd97b017abe72d0`, 595 lines, Mathlib only. Axioms: `propext`, `Classical.choice` and `Quot.sound` only (see BUILD.md).

## Items

| Item | Lean name | Status |
|---|---|---|
| A-1 | `EnergyInvCore.Fhat_det` | proved |
| A-2 | `EnergyInvCore.Fhat_mulVec_injective` | proved |
| A-3 | `EnergyInvCore.coeff_trace_pow_axis` | proved |
| A-4 | `EnergyInvCore.trace_eq_of_eigenpattern` | proved |
| A-5 (D2, any integral domain) | `EnergyInvCore.no_eigenpattern_domain` | proved |
| A-5p (D2, `ZMod p`) | `EnergyInvCore.no_eigenpattern_prime` | proved |
| A-6 (D4, `ZMod q`, α a unit) | `EnergyInvCore.no_eigenpattern_zmod` | proved, by the planned additive-order reduction |
| A-7 (orbit form) | `EnergyInvCore.no_finite_orbit_zmod` | proved |
| C-1 (d = 1, α = 1) | `EnergyInvCore.control_C1` | proved |
| C-2 (α = 0) | `EnergyInvCore.control_C2` | proved |
| C-3 (q = 6, α = 2) | `EnergyInvCore.control_C3` | proved |
| B-1 to B-9, B-9a | — | not done (Module 2, not authorized) |
| C-4 to C-8 | — | not done (Module 2) |

## Departures from the §3 signatures

Departures 1 to 3 are notational and change no definition, hypothesis or conclusion. Departure 4 adds two conjuncts to C-3's conclusion, which only strengthens that control. The independent result review found no departure that changes A-1 to A-7.

1. **A-3.** In the pinned Mathlib `AddMonoidAlgebra` is a structure with field `coeff`, so `(Fhat α ^ n).trace ((n : ℤ) • e j)` is written `(Fhat α ^ n).trace.coeff ((n : ℤ) • e j)`, and likewise at `-((n : ℤ) • e j)`.
2. **`mono`.** Where Lean could not infer its coefficient ring, it is given: `mono (K := K) y` (or `ZMod p`, `ZMod q`). The term is the same.
3. **Binders.** `α` is implicit in A-5 and explicit in A-1 to A-3; the plan has it as a section variable.
4. **C-3.** The first component of κ is the constant 3, written `three6 := single 0 3`. The relation is stated in A-6's form, `F̂²κ = mono 0 • κ`, where `mono 0 = 1`. Two conjuncts are added: `(2 : ZMod 6) ≠ 0` and `¬ IsUnit (2 : ZMod 6)`.
5. **Procedural deviation (§11).** The plan's step of committing a definitions-and-statements header before proving was not done, because this run had no repository writes. The independent result review compared the statements with plan §3 instead and found no departure changing A-1 to A-7.

As planned, A-5's domain form goes beyond D2's stated hypothesis (q prime) but not beyond its proof; A-5p is the prime-field statement.

## Kernel-checked versus paper

**Kernel-checked.** Let d ≥ 2 and n ≥ 1. Over any integral domain K with α ≠ 0, and over `ZMod q` (q ≥ 1) with α a unit, no nonzero κ ∈ (K[ℤ^d])² satisfies F̂ⁿκ = xʸκ, where F̂ = [[0, −1], [1, α Σ_j (x_j + x_j⁻¹)]]. Over `ZMod q` with α a unit, for m < n and κ ≠ 0, F̂ⁿκ ≠ xʸF̂ᵐκ. The controls show that the following hypotheses cannot be dropped:
- d ≥ 2 (C-1);
- α ≠ 0 (C-2);
- the unit condition, for composite q, cannot be weakened to α ≠ 0 (C-3).

**Paper.** These remain paper results, premises or hypotheses:
- Module 2: the single-torus conservation theorem (B-1 to B-9a) and its controls C-4 to C-8;
- D1 and its converse;
- Lemma C, D1′ and Lemma P;
- the D5 currents and the T1 inventory;
- that the substratum update is this linear rule;
- every energy criterion (E-a to E-g).

The ENERGY-INV record is unchanged. Whether A3-Q's orbit step may cite A-7 is the plan's owner question (a).

## Physical scope

Kernel certification establishes the stated mathematical implication about Laurent polynomial matrices. It does not establish physical energy. Nothing here identifies a quantity with physical energy, states a gravitational sourcing condition, or changes a label, posit or headline. The result is on the consistency axis only (§A.23).
