# K2: second outside reading of D13
Rederived by hand before opening K1's report; no programs.

**Sections 0 to 6: all CORRECT. No gap found.** Section 2 needs two more sentences; section 4 has two shortcuts.

## Section 2
- **(T).** Fix the order: first p′_a with y′_n = η = G(s+u) − p_n, then y′_n with p′_a = u′. The second term, pulled back at y_a = u′, gives (T) exactly. *Add this.*
- **J ≥ 1.** q − n = −Je₁ + (J+1)e₂ isn't a unit vector. A doesn't see y_q, so y_q sets the sum at q − e₂ freely. *Add this.* All starting values of p_n occur, because η is free.
- **J = 0.** s changes while p_n is readjusted to keep η. Every state and every step w → w′ occurs, since A(c′) ignores p′_m.

## Section 3
By overlapping stretches f is affine on 2q − 1 places. It has at most q values, so it is constant.

**Taken from Lean:** only `window_three_mod`. After B, E is a sum of site densities reading {0, e₁, …, e_d}: two cells per axis, where Lean allows three. q ≥ 5 is used only here. For E∘F = κE, use Lean's statement on eigenquantities.

## Section 4
- **4b:** 4a gives −βyp = βpy, so β = 0 at once.
- **4c:** the y_n-part of 4a is p(a_n + b_nm)(y) + y·b_mn(p) = z(p)·y. Putting p = 1 gives b_nm = c·y − a_n.

## Section 6
The lemma holds as written. The clip rule follows in all three ranges, for whole B ≥ 0. Hirota's form follows after doubling the contents.

*Remark:* for the clip rule every term of E is ≥ |A − C| ≥ 0: a whole-number, nonlinear law with an exact *non-negative* energy.

## Tori, sides L_i ≥ 2w_i + 3 (w_i cells per axis)
1. Change one cell. The change of E∘F − E then depends only on contents within w_i + 1 cells of it, a box of 2w_i + 3 cells per axis, which fits into the torus.
2. So the same densities, repeated periodically on Z^d, are conserved under every one-cell change, hence under every finite change. By Theorem 3 their total never changes.
3. By the same box, no one-cell change alters E on the torus. So E is constant. ∎

At side 20: widths up to 8, as before, but now for every q ≥ 5.

## Statement I sign
> *Rule x″ = G(S) − x_before, S the sum of the 2d neighbours, d ≥ 2, infinite net; sums of real densities of one finite range, which may differ between cells.*
> *(a) Whole numbers, any G: a non-constant exactly conserved one exists if and only if G is affine, or all values of G agree modulo some m ≥ 2, or G(s) = α for all s ≠ dα.*
> *(b) G(S) = ⌊(S+1)/3⌋, contents mod q ≥ 5, S formed with representatives 0…q−1: none exists. The same holds on tori with sides ≥ 2w_i + 3.*
> *Proved on paper, read by two AI critics; only the short-window step of (b) is in Lean.*

*Not covered:* wider windows on tori, approximate or non-additive quantities, special starts, torsion, d = 1.

K1's report, read afterwards: I agree.
