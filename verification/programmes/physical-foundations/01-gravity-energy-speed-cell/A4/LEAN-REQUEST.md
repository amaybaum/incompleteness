# A4: statements for the Lean agent
`A4.lean` compiles (exit 0; at most propext, Classical.choice, Quot.sound). Please check it and, if time permits, add:
1. **Many forces.** For n sources (`dot` of FLD4): if w_i>0 for all i, D_i ≥ 0 for all i and D_j>0 for one j, then dot w D > 0. (`ordered_never` is n = 3.)
2. **Necessity half of T6(c).** If some combination E = Σ_k t_kD_k has E_i ≥ 0, E_j > 0, then no w with all w_i > 0 has dot w D_k = 0 for every k.
3. **Uniqueness of the tuned law.** In an ordered field, one species: b+f(b)=v, b′+f(b′)=v, |f(b)−f(b′)| ≤ L|b−b′|, L<1 ⇒ b=b′.
4. **Four-way symmetry.** A quadratic form Σ_μ a_μ p_μ² on four variables, unchanged when variables 0 and 1 are exchanged and under permutations of 1, 2, 3, has a_0=a_1=a_2=a_3.
Not suitable for core Lean: T3 and T5 (Bessel functions, integrals). Only their final algebra is formalised.
