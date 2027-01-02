# Critic K1 on second check 10 (exact sources; matter that feels h)

Own exact program: `k25.py`. "Argued" = my reasoning, not a written proof.

| Claim | Verdict |
|---|---|
| Q1 local source; Q2 coupled rule; Q3 rounded rule | CORRECT |
| Q4 construction without weight | CORRECT |
| Q5 obstruction | CORRECT WITH A CHANGED STATEMENT: a conditional derivation, not a theorem about all rules |
| Q6 formula, 1 − cos k | CORRECT for its model |
| Q7 lifetimes | Arithmetic right; "500 T_g" holds for one constraint only |

## 1. The exact source
**By hand:** every term matches, for any a and b. The staggered places fit and T is symmetric.
**By program:** both balances and all four constraints hold exactly, for OI's (1/3, 0) and for (2/7, −3/5). The rounded rule fails. Moving T_xy by one place breaks it.

**Which energy.** Σρ is the rule's known exact energy. ρ is one possible local density of it, and can be negative.

*Statement I would sign:*
> For x″ = a·(sum of neighbours) + b·x′ − x on Z^d there are explicit local ρ, P and symmetric T with ρ′ − ρ = D·P and P′ − P = D·T in every cell. Adding T to p′ makes free waves of OI's **unrounded** rule an exact source of the four **linear** constraints, if the start satisfies them. Tensor, coupling, real or fractional contents and start are supplied. The waves don't feel the tensor.

## 2. The obstruction
The core is sound. Two additions:
- *Two kinds only:* the text combines three packets. For two separate sets it also follows, by separating variables *(argued)*.
- *Radiation* can't carry off the missing energy: its energy is of order ε⁸, not ε⁴ *(argued)*.

*Own test:* for OI's wave law a general deflection that keeps Σω and Σk changes the source's totals. The misfit falls fourfold per doubling of wavelength (flow: 0.049 at 16, 0.012 at 32).

**What is assumed, not proved:**
1. Everything can be expanded in the wave strength ε. **Rounded and whole-number rules are therefore not covered.**
2. Broad packets stay bodies with fixed action.
3. Σω and Σk are kept. On a net this holds only for slowly varying fields.
4. The wave law is smooth, and the velocity really varies with k in all directions (missing in the text).
5. Corrections to the source are local.
6. Deflections occur in *all* directions at right angles to v₁ − v₂.

*Statement I would sign:*
> For finite-reach rules on a fixed net (d ≥ 2) that come from an action and can be expanded in the wave strength: **if** broad packets move as bodies with fixed action, **then** the four constraints with local corrections can't stay exact through second order while packets with non-zero source energy deflect each other in general directions.

## 3. Size and lifetime
**1 − cos k_i** is exact as the *average* missing fraction of the force for one plane wave. It assumes a slowly varying scalar field with Lap ψ = source, and source x². That model isn't the tensor theory, and its field equation isn't a finite-reach rule.

**Lifetimes for one per cent.** 0.13, 5 and 500 T_g at wavelengths 16, 100 and 1000 follow from the formula. Assumed: constant force of one sign, and second-order tensor corrections that remove all but the k² part. **Nobody has constructed these.**

**The scalar constraint can fail much earlier.** For wavelength 1000, lump size R = 10⁴ and T_g = 10⁶ ticks, the report's own formula gives about 4 T_g, not 500.

*Statement I would sign:*
> In a Newton-like model the constraints fail by a relative amount of order k² per unit of force. If suitable corrections exist, the vector constraint would stay good to one per cent for about 0.13, 5 and 500 gravitational times at wavelengths 16, 100 and 1000; the scalar one can fail much sooner. These are estimates.

## For a non-specialist
> On a grid, the bookkeeping of linear gravity can be kept perfectly while matter isn't attracted; once it is, small errors seem unavoidable for a broad class of rules, and they shrink for long waves but add up over time.

## Importance
Section 1 is a clean exact result. It isn't evidence for OI. **Biggest gap:** no second-order tensor model exists, so all lifetimes are conditional.
