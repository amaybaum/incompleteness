# Proofs, direction 5

## 0. Setting
Rule on Z^d, d ≥ 1, values in {0,…,q−1}: x_{t+1} = G(S x_t) − x_{t−1} mod q, G(s) = ⌊(s+1)/3⌋, S = sum of the 2d neighbours' representatives. State (p,y) = (x_{t−1},x_t), F(p,y) = (y, G(Sy)−p). E = Σh_n real, one common finite window; h_n may differ from cell to cell. Notation (mixed differences, D-sets, δ, Δ, A, B) as in stream B, section 1.
Window: at most w cells along axis 1, any finite size W along the others. ℓ(x) = x_1 + ε x_2 + ε² x_3 + …, ε so small that the transverse part is below 1/4 on all vectors used. x_1 is called the 1-part.
A *unit step* is v → v+1 with 0 ≤ v ≤ q−2 (no wrap). Unit steps generate all changes of one value.
**Q(w):** Q = 6 for w ≤ 3. For w ≥ 4 let j = ⌊(w−2)/2⌋, Q(w) = (j+1)·3^j + 4.

**Theorem.** If q ≥ Q(w), every conserved E is constant (no finite change alters it).

| w ≤ | 3 | 5 | 7 | 9 | 11 | 13 | 15 | 17 | 19 | 21 |
|---|---|---|---|---|---|---|---|---|---|---|
| Q | 6 | 10 | 31 | 112 | 409 | 1462 | 5107 | 17500 | 59053 | 196834 |

So 2^16 = 65536 covers w ≤ 19.

## 1. Known steps, q ≥ 6 (stream B, checked by K2)
D_pp = D_yy. If D_yy ≠ ∅ then ℓ(Δ) ≥ ℓ(δ)+1, so the 1-part D of Δ satisfies 1 ≤ D ≤ w−1. If D_yy = ∅ then E is constant: a real function on Z/q with zero second differences is constant, so E doesn't depend on y, nor (D_pp = D_yy) on p. If Δ = e1: contradiction (B, 1b; it uses only 2e1 ∉ D_pp). Replacing E by E∘T if needed, A ≢ 0. So assume D_yy ≠ ∅ and Δ ≠ e1.
A(c)[p_n: a→a'; y_m: v→v'], n−m = Δ, doesn't depend on p_i with ℓ(i−m) > ℓ(Δ) or ℓ(n−i) > ℓ(δ), nor on y_i with ℓ(i−m) > ℓ(δ) or ℓ(n−i) > ℓ(Δ).

**Symmetry.** Let R be x → −x. E∘T∘R is conserved, has the same δ, Δ, and its A is the A of E with the two arguments exchanged (up to sign): "right p forward in time" becomes "left y backward in time".

## 2. Transport, any left change
Let the tip step a → a+1 be a unit step, b ≤ q−2, and y_{n+e1} = b in c with (Sy)_n ≡ 1 mod 3. Then for *every* v, v'
**(T)** A(c)[p_n: a→a+1; y_m: v→v'] = A(Fc)[p_{n+e1}: b→b+1; y_{m+e1}: φ(v)→φ(v')], φ(v) = G(v+r) − u, where r = the other neighbours of m+e1 and u = p_{m+e1}.
*Proof.* As in B, step 3: the changes y_{n+e1}: b→b+1 and y_m: v→v' don't interact in c (distance Δ+e1). Their images share no cell, because Δ ≠ e1. After F only three pairs count. The step b→b+1 raises G at n by exactly 1, so y_n rises by 1, i.e. p_n goes a+1 → a in the pre-image. The sum of the three pairs is 0; this is (T). ∎
b may be chosen freely in its residue class, since A(c) doesn't depend on y_{n+e1}. No left pre-image is needed: **the left change is only carried forward.** This removes the growing 3^i of the older proof.

## 3. Lemma N
Let j = ⌊(D−1)/2⌋ and q ≥ Q(D+1). Take a state c, a unit tip step and a unit left step v→v+1. Suppose the left step doesn't wrap under the first j maps φ (it becomes a unit step again, or 0). Then A(c)[…] = 0.

*Proof.* Slices: y of c is slice 1; after s−1 steps, slice s. For the tip path (n+s−1 at slice s−1) let the *lag* of site i at slice s be n+s−i_1 (1-part, n_1 = n). The left change sits at lag λ = D+1 at every slice and at a fixed transverse place ω. The value next to its path enters the map from slice s to s+1 through r, at lag D−1 and the same ω.
*Control cell.* At slice 1 and place ω: lag 0 if D−1 is even, lag 1 if odd. A doesn't depend on it: its distance from m has 1-part D+1 or D, minus nothing else, so ℓ exceeds ℓ(δ). Its influence moves at most one cell per step. So at slice s it reaches lag ≤ 2(s−1) (+1 in the odd case), and that extreme lag only at ω, along one path. There exactly one summand of S changes, and the subtracted value of slice s−2 doesn't.
Hence the first j maps φ don't depend on the control cell. At slice j+1 it reaches lag D−1: this is the neighbour ρ in the next map. (For j = 0 the control cell is ρ itself.)
*Tip.* Later tip inputs b_s, and b_1 if the control cell isn't the tip input itself, are adjusted to the residue required in (T). They reach smaller lags only, so they don't disturb ρ. If the control cell is b_1 itself, it must keep its class; then it takes at least N = ⌊(q−1)/3⌋ values, 3 apart.
*Counting.* G is non-decreasing with fibres of at most 3 consecutive numbers, and its range over one value is an arc shorter than q. So one step sends a set of values that consists of k runs of consecutive numbers to one with at most k+1 runs and at least a third of the size. The class of b_1 has N members and its first image N consecutive residues, i.e. at most 2 runs. A free control cell gives at least as much: q/3 ≥ N. After j ≥ 1 steps ρ takes at least N/3^{j−1} values in at most j+1 runs. If N > (j+1)3^{j−1}, two adjacent values ρ, ρ+1 occur. This is q ≥ (j+1)3^j + 4. For j = 0: if Δ ≠ e1 the control cell is not b_1, and all q values occur.
*End.* The left step at slice j+1 is a unit step v*→v*+1 (or already 0), the same for all choices. Of two adjacent ρ at least one makes v*+r ≢ 1 mod 3. Then φ(v*) = φ(v*+1), and by (T), used j+1 times, A(c) = A(…)[…;0] = 0. ∎

**Lemma N'** (symmetry of section 1). If the *tip* step doesn't wrap under the first j *backward* maps a → G(a + rest) − (value two slices earlier), then A(c)[unit; unit] = 0.

## 4. Going round the wraps
For a unit tip step let ω(c,a) ∈ {1,…,j} be the first backward map at which it wraps, ω = ∞ if none. (If it becomes 0 earlier, A = 0 by the backward form of (T); count this as ∞.) Claim: A = 0 for all unit pairs. Downward induction on ω. ω = ∞ is Lemma N'.
Let ω ≤ j. By (T), A(c)[a→a+1; v→v+1] = A(c_1)[b→b+1; v_1→v_1'], with an *arbitrary* change on the left, perhaps a wrap. Split it into unit steps v'→v'+1. For each of them the tip step b→b+1 at the state c_1 with y_{m+e1} = v' has as its first backward map b→b+1 ↦ a→a+1, without wrap (y_n and the p's aren't altered, as Δ ≠ e1). The further backward maps start from F⁻¹ of that state. It differs from c only at p_{m+e1}. This can enter the r-th backward map only if D−1 ≤ 2r. For r ≤ j−1 this is false, since 2(j−1) ≤ D−3. So the first ω−1 of them, and the ω-th if ω ≤ j−1, are those of c. Hence each new pair has first wrap ω+1 ≤ j, or none within its first j maps (if ω = j). By induction all are zero. ∎
So A ≡ 0, a contradiction. This proves the theorem. ∎
*Where wraps went:* each wrap met on the left makes the tip's own wrap one step older; after j steps it's out of reach.

## 5. Time-dependent quantities
**Statement.** Let E_t, t = 0,1,2,…, have one common finite window (densities may depend on cell and time) and E_{t+1}∘F = E_t. (a) Whole numbers, any abelian group, c ≥ 3: every E_t is constant. (b) Values mod q, real, q ≥ Q(w): the same.
*Proof.* Let D* be the set of vectors that occur in the D-set for infinitely many t. The windows are common, so the sets are finite, and for t ≥ T₀ only vectors of D* occur. Each argument uses finitely many steps, forward and backward: apply it at large t. Everywhere "E at c = E at Fc" becomes "E_t at c = E_{t+1} at Fc". Only zero or non-zero of differences is used. D_pp(E_t) = D_yy(E_{t+1}) gives D*_pp = D*_yy. For the reversal use E'_t = E_{s−t}∘T on a finite stretch of times. So all interactions vanish for large t.
(b) Then D*_yy = ∅ and E_t is constant for large t, hence E_0 = E_t∘F^t too.
(a) For large t, E_t = Σp_nB^t_{nm}y_m + α^t·p + β^t·y + const. Comparing p-terms: B^t = −(B^{t+1})ᵀ, α^t = −β^{t+1}. The rest: Σ_m b_m^{t+1}(y)G(Sy)_m + β^{t+1}·G(Sy) + α^{t+1}·y = β^t·y + const. Add 1 at a where S is flat on N(a): Σ_m B^{t+1}_{am}G(Sy)_m is the same for all such y. Changing one G(Sy)_m (B, step 5; c ≥ 3) gives B^{t+1} = 0. Then changing one G(Sy)_m gives β^{t+1}_m = 0. So α^t = 0 as well, and E_t is constant for large t, hence for all t. ∎
*Consequences.* No sign-changing quantity (E∘F = −E): same window, same Q(w). Kept by F^k: put E_t = E∘F^{−t}, periodic in t. The common window grows by up to 2(k−1) cells: Q(w+2k−2) suffices. Whole numbers: no condition.
*Check of K2's proof:* correct. To be added: the common window for all t; B' = 0 holds for the *later* time, which suffices; for one-sided time the argument must be run at large t.
