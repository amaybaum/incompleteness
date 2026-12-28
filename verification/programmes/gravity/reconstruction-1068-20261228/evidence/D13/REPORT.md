# Report D13: which rules of OI's form have an additive energy?

Processor time 59 of 60 s. Two sealed sheets; the predictions held in every run that finished. Proofs in `PROOFS.md`, unreviewed.

Rule: x″ = G(S) − x_before, S = sum of the 2d neighbours, G **arbitrary**. "E" = a non-constant sum of densities of one finite range, exactly conserved. Densities may differ from cell to cell.

## 1. Whole-number contents, d ≥ 2: complete answer *(proved on paper)*
> **Theorem 1.** An E with real (or any torsion-free) values exists if and only if
> - (i) G is affine, G(s) = as + b; or
> - (ii) all values of G agree modulo some m ≥ 2; or
> - (iii) G(s) = α for all s except possibly the single place s = dα.

- **The conjecture is therefore false, but only just.**
- *(ii)* is trivial: residues mod m follow x″ = b − x and never notice their neighbours.
- *(iii)* is a surprise. Example: G(0) = 1, otherwise 0. It keeps Σ(−1)ⁿ y_n·(sum of p around n), where p and y are the contents before and now. This isn't positive, so no physical energy. Checked in d = 1, 2, 3; moving the special place by one destroys it.
- *Consequence:* for a non-constant **monotone** G that takes two neighbouring whole numbers, only slope ±1 remains.

*Method.* The outermost coupling of E travels one cell per tick. In d ≥ 2 a second neighbour, sideways, can shift the sum without touching anything else E sees. So the coupling can't depend on where G is evaluated. That forces G to be additive. No flat spots or monotony are needed.

**Values modulo m.** If G is affine modulo m, the usual quadratic energy is kept modulo m. The converse holds if E couples more than nearest neighbours; otherwise it's open.

## 2. Real contents, d ≥ 2 *(proved on paper)*
> **Theorem 2.** Let the densities be measurable and G continuous and not constant. E exists if and only if G is affine.

*With a pole* there is an exception: G(S) = α + κ/(S − dα) keeps the quantity of case (iii), as long as no sum hits the pole.

## 3. OI's finite rule: the window limit falls for d ≥ 2 *(proved on paper; last step in Lean)*
> **Theorem 3.** Rule ⌊(S+1)/3⌋ − x mod q on Z^d, **d ≥ 2, q ≥ 5**. Every conserved real additive quantity of **any finite window** is constant.

- Direction 5 was limited to 19 cells for q = 2¹⁶. That limit remains only for d = 1.
- *Reason:* the same sideways step makes a function on q values rise evenly over 2q − 1 places, which is impossible. What remains couples only neighbouring cells. Lean covers that for q ≥ 5.
- The same holds for E∘F = κE. So critic K2's corollary, that every such wave loses strength, then holds for every window.
- For sums formed modulo q, d ≥ 2: E exists only if all values of G agree modulo some divisor m ≥ 2 of q. This matches the known absence of real energies in the linear rule mod q.

*Exact ranks* (d = 2, equal and alternating densities): contents mod 3, four functions G that aren't constant, 6-value windows: no E. Constant G, the control: 178. A fifth function ran out of time. Rounded rule at q = 4 and 5, 4-value windows: none. Contents mod 2, two 10-value windows: none; two more and the d = 1 control didn't finish.

## 4. One dimension is different
**The coordinator's memory is right** *(proved; checked)*. Hirota's equation has this form, with G(s) = 4 arctan(λ tan(s/4)). Its hyperbolic version drifted by 10⁻¹⁴ in 200 ticks.

**There are whole-number exceptions too:**
> G(s) = s clipped to [−B, B] keeps E = Σ max(|A − C|, |A + C| − 2B), with A = y_left + y_right and C = p_n + p_{n+2}.

- 3,000 random starts: no violation. The same expression fails in d = 2 in every run.
- *So clipping, a hard nonlinearity, keeps an energy-like quantity in d = 1, while rounding doesn't* (direction 5). In d ≥ 2 both destroy it.
- *Which step fails:* d = 1 has no sideways neighbour. A full list there is open.

## 5. Meaning for OI
In two or more dimensions **not rounding but practically any nonlinearity of G destroys** additive energy. Rounding is one case. The reason is the form: one function of the *sum*. Energy as kinetic plus pair parts needs a separate push per link, −ΣV′(x_n − x_m), plus continuous time or an implicit tick *(from memory)*. So OI must change the form of its rule, use slope ±1, or accept an approximate energy.

## Limits
- Not covered: approximate, non-additive or infinite-range quantities; special starts; operators that aren't functions of the contents; rules with an extra function of the cell's own content; finite nets.
- *Strongest objection:* section 2 of the proofs rests on exact bookkeeping of what the outermost coupling can see. A slip there would hit all three theorems. The rank tests cover small windows only.

## Known results *(from memory, provisional)*
Discrete sine-Gordon: Hirota; Faddeev and Volkov. Clipped forms: ultradiscrete literature. I can't check whether Theorems 1–3 are new.

## Level and inputs
Impossibility for a stated class, with exact exceptions. Supplied: the form of the rule; F9.

## Recommended question
**Which reversible tick rules with one function per *link* keep an exact additive energy on whole numbers in d ≥ 2?** *Shown wrong* by extending Theorem 1 to all rules x″ = Σ_links G(x_n, x_m) − x.

**First for the critic:** `PROOFS.md` section 2, cases J ≥ 1 and J = 0. Then 4c.
