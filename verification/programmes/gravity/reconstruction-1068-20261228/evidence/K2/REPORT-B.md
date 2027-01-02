# Critic K2 on stream B, first report
Programs: `b1.py` to `b3.py`, 50 s. I tried to break Theorem 1 and failed.

## 1. Theorem 1 (whole numbers, c ≥ 3): CORRECT
Checked line by line, for any abelian group and cell-dependent densities.

- **Step 1: holds.** Changing y_{k−e1} by ±c moves each neighbour by exactly one. Only y_k and p_{k−e1} can meet y_n; the others lie beyond δ.
- **Generic ℓ: fine.** All D-sets are finite, so ties can be avoided. ℓ(δ) = 0 forces δ = 0.
- **Step 2: holds.** N(n+e1) and N(n−e1) share only n. The step in p_{n+e1} is flat before *and* after b → b+c.
- **Step 3: only three pairs contribute.** For p_{n+e1} with y_l, ℓ(l) ≤ ℓ(k) with equality only at l = k. For y_j with p_{k−e1}, equality only at j = n. For y_j with y_l, the vector exceeds δ unless j = n, l = k. The base points in (T) are right. Slip: "distance Δ+2e1" should read Δ+e1; the conclusion stands.
- **Step 4, the critical one: holds.** A at c₀ doesn't depend on p_j, since 2i·e1 ∉ D_pp. The value at n−r·e1 is reached from p_j only if r ≥ i, so earlier steps don't change. In the chain only one summand depends on p_j at each stage, so every whole number is reached. The right-hand change may grow without limit. That does no harm here, but it stops the finite version. Signs don't matter.
- **Step 5: holds, with torsion.** Only integer multiples of group elements occur; 2β = 0 is not divided by 2 but finished by changing one G. c ≥ 3 is really used. The sites must be set in order of *rising* ℓ; "earlier ones" should be "later ones".
- **d = 1, 2:** no step fails. N(2m−a) ∩ N(a) = {m} in every d.

**It can be strengthened.** Let E_t have one bounded range and E_{t+1}∘F = E_t. Steps 1 to 4 use only zero or non-zero. In step 5 the y-terms give ΣB'_{am}G(Sy)_m = constant, so B' = 0, then β = α = 0. *So no additive quantity is kept by F^k for any fixed k, none alternates in sign, and none has explicit time dependence.* (My proof, unreviewed.)

**Words to correct**
- "Destroys *every* additive conserved quantity" needs "of finite range, as a function of the configuration".
- "Rounding removes the energy": the c = 1 energy is indefinite for d ≥ 2 (SM §4.2). It is a formal control, not a lost physical energy.

**Novelty:** clearly beyond Theorem R (polynomials only). Important: it closes the class of finite-range additive energies for the whole-number rule.

## 2. Finite alphabets
**1b (c = 3, r = 1, q ≥ 6, thin windows): CORRECT.** Steps ±3 fit for one sign; the base swap covers the other. b ∈ {0,1,2} always finds a flat place. Wrapped steps are sums of unwrapped ones. Real values are essential in the last line.

**The bound on q isn't just technical. New exact counterexample at q = 4, d = 1:** with χ = +1 on {0,1} and −1 on {2,3},

> E = Σ_n (−1)^n χ(p_n)[χ(y_{n+1}) − χ(y_{n−1})]

is conserved. All 65,536 states of a ring of 4 were checked, plus 200,000 states each on rings of 8 and 12, without a violation. The same formula fails at q = 5 and 6 (`b3.py`). It uses 2-cell windows and is real.

**Consequence for the table:** its "excess 0 at q = 4" tests only densities equal in every cell. The theorem claims cell-dependent ones. So that check doesn't test the theorem's class, and exceptions aren't limited to q = 2, 3. My own search gives:

| d = 1 | Excess |
|---|---|
| q = 4, 5, 6; 2 cells; uniform | 0 |
| q = 4, staggered in space; or sign-changing in time; or kept by F² | 1 each |
| q = 5, the same three | 0 |
| q = 4, values mod 2 | 1 |
| q = 5 (mod 2, 5), q = 6 (mod 2, 3) | 0 |
| q = 3, 3 cells | 8 |
| control without rounding, q = 4 | 6 |

q = 4 with 3 cells ran out of time: undecided.

**1c: plausible, not fully proved: UNDECIDED.** The shrinking-window argument looks sound. Missing are an explicit induction (which windows, both E and E∘T in each round) and any value of K. It says nothing certain about q = 2^16 with windows of 3 or more cells on every axis. **So for OI's finite rule the result isn't yet general.**

## 3. Physical meaning
**Not excluded:**
- approximate, infinite-range, non-additive or restricted-start energies;
- finite rule, wide windows;
- **missing in the report:** local operators that aren't functions of the configuration. OI's quantum generator is of this off-diagonal kind. Theorem 1 only removes the diagonal part;
- on a finite system, functions of the orbit. They always exist and are useless as energy.

**The linear rule modulo q offers no substitute.** The records already settle this for d ≥ 2 (`energy-inv-873`, VERDICT-S5): no real additive quantity, only energies modulo q. Such an energy has no order and no positivity. Its shells are almost equally large (p = 5, ring of 3: 3000 to 3250 states), so the slope of ln Ω is practically zero. It can't supply a temperature.

**Published statements**
- *GR* §2.3 (line 58) and lines 104, 638, 720 use a conserved shell with additive split Ω_H(E − e_i). They call it assumed, so nothing is contradicted. But for the whole-number rounded rule no finite-range additive energy can supply it.
- *SM* line 883 proposes the uniform measure on the shell of a real conserved energy. If the rounded rule is meant, that energy can't be additive with finite range (whole-number version).
- *SM* line 350 leaves approximate energies open. That remains right, and it's now the main route.
- *Argued:* no Gibbs state with non-constant finite-range energy is stationary, because F would map it to one with energy E∘F⁻¹.

I would not write "OI has no energy". Neither *GR* nor *SM* fixes the rounded rule as OI's law; it is a candidate.

## 4. Theorems 2 and 3
**Theorem 2: WRONG as an explanation; its conclusion is empty as stated.** The constraint div D = ρ holds *always*, and K may be any finite-range function. Take K = D. Then ρ = 0·h + 0 + div D for *every* source, charge or baryon number included. So (U) holds trivially for ρ, κ = 0 is always allowed, and nothing ties the source to energy. The corollaries fall with it.
*Repair:* demand (a) and (U) also on states that violate the constraint, and forbid terms in K linear in D. Then the theorem is correct, but nearly a restatement: (U) says energy is the only candidate. Also, a finite-range current doesn't stop flux escaping at infinity; that must be assumed.
**GR** fails (U): baryon number is conserved, yet its source is universal. So (U) isn't necessary. GR also has no invariant local energy density. Its self-source pattern fits.

**Theorem 3: CORRECT, textbook.** The class excludes GR, as admitted. "Source fixed by Theorem 2" must go. Hence "attraction and universality pull apart" is shown only for this small class.

Results 4 and B2: CORRECT, elementary.

## Required changes
1. Keep Theorem 1; fix the two slips; add time-dependent quantities.
2. Report the q = 4 counterexample and relabel the table.
3. Mark 1c as a sketch.
4. Repair or withdraw Theorem 2, and points 3 and 4 of "Least addition" with it.
5. Name off-diagonal operators as open.

**Next step worth most:** wide windows at q = 2^16. For 3^i below about q/2 the growing change still fits (i ≤ 9). The open point is only the wrap of the left-hand unit step.
