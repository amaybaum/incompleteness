# Strand A: undoing
Paper proofs, unread by others; `check.py` is exact, its controls fail. K2, Kn: states of 2, n cells. LT: local tomography. *Law*: linear map taking states to states, also when linked.

**Short answer.** Undoing follows if a contact's visible law is exact for every number of uses and the whole returns. OI alone doesn't give it. The theorem needs less: recovering the cell *and* which of two opposite starts the recorder had. With LT and half turns this forces quantum bits; recovering only the cell doesn't.

## A1. A contact that never wears can be undone
**Statement.** W: finite-dimensional state space of the whole. Φ: one-to-one linear map of W, powers bounded in both directions. A: linear preparation of the rest beside each pair state. π: looking only at the pair. π, Φ, A take states to states; πA=1. D: degree of Φ's minimal polynomial (≤ number of hidden states;≤d²−d+1 for a quantum whole of dimension d). If one linear g has **πΦⁿA=gⁿ for n=1,…,D** (same rest, never renewed), then g maps K2 one-to-one onto itself.

**Proof.** ΣpⱼΦʲ=0 gives Σpⱼgʲ=πΣpⱼΦʲA=0. The roots of p are simple, of modulus 1, so g is diagonalisable with such eigenvalues. So g^{n_k}→1 and g^{n_k−1}→g⁻¹ for some n_k→∞. Powers of g keep K2, so g⁻¹ does. ∎
Linked cells can be counted in the pair. It also holds for compact hidden states, Φ an isometry, continuous readings, all n.

**Reason.** To undo, go on repeating; no reversed law is needed. The reconstruction already repeats contacts freely; new is that *one* finite apparatus serves every use.
**From OI?** Only one-to-one; return and closure are extra.
**Hidden in the preparation.** The rest starts alike for every pair state and never looks used.
**Failure.** Infinite whole: shift of two-sided strings of fair digits, digit 0 visible. Always πΦⁿA=gⁿ, yet g erases everything. Fresh apparatus each time is the same case.
**Objection.** D is huge; no observer checks this. Exact ball cells need the compact or quantum version.

## A2. One use
**Statement.** Let linear A₀, A₁ (πAᵢ=1) prepare the rest "ready" and "finished". If ΦA₀(x)=A₁(g x) for all x in K2, g is undoable.
**Proof.** g is one-to-one, as Φ, A₀ are. For y in K2, y=g(v) for a vector v; A₀(v)=Φ⁻¹A₁(y) is a state, so v is one. ∎
Up to ε: h=πΦ⁻¹A₁ undoes g up to ε, at any size.
**Test.** If the rest is made of cells with R2 and is certainly found in *one sharp state* afterwards, it is unlinked, so g is undoable.
**Converse.** If sharp pair states are unlinked with the rest and K2 is no direct sum, undoable implies the rest learns nothing (g(x)⊗ρₓ is linear, so ρₓ is constant). Otherwise a classical rest can copy harmlessly.
**What goes wrong.** Two prepared wholes, still different, look alike on the pair; the difference sits in the rest or its links. An unchanged-looking rest isn't enough: (x,s)→(x+s,s).
**Equivalent when g(K2)⊂K2:** undoable; onto; |det g|=1; no two states become harder to distinguish; one law h with hg=1 on K2.
**Objection.** An inside observer may not have the whole's reversed law.

## A3. Errors and size
- Closed up to δ for all n: if Φᴺ=1, g^{N−1} undoes g up to δ.
- **Size alone gives nothing below D uses.** Hidden ω in Z_D, D≡3 mod 4 prime, law ω→ω+1, visible bit "ω is a non-zero square". For *every* n=1,…,D−1 the chance of "yes" is ½−1/(D−1) from yes and ½ from no (difference sets; computed for five D). The record looks erased, then returns completely.

So f(d)→0 is false for few uses. The useful measure is A2's: how surely the rest ends sharp.

## A4. World B^m: every condition but undoing
Cell: ball in R^m, m≥3. States of n cells: all of V^{⊗n} non-negative on product questions. Laws: maps whose duals take product questions to mixtures of such. Contact for a, with w⊥a:
- ι(x)=1 + x₀(a⊗1+1⊗a) + a⊗a + x⊥⊗w;
- ι′(x)=1 + x₀(a⊗1−1⊗a) − a⊗a + x⊥⊗w;
- g(x⊗y)=e_a(y)ι(x) + (1−e_a(y))ι′(x).

**Legal:** ι gives at least 1+uv+x₀(u+v) − √((1−x₀²)(1−u²)(1−v²))≥0, by Cauchy, as (1+uv)²−(u+v)²=(1−u²)(1−v²).
**Holds:** R1, R2, R5, R6, LT; R3 but for undoing; strong link (two correlations of size 1; separate cells reach sum 1).
**The cell is recoverable:** read w on the recorder; on "no" make a half turn about a. This returns every x, linked too, from both starts. Another law reads the start from a⊗a. Doing both fails.
**So** the theorem fails if R3 asks only recovery from the prepared start, or of each distinction separately. At m=3, K2 is still too large.
**Objection.** Fact 1 speaks of an *undoable* contact, so it fails formally; its statistics hold.

## A5. A weaker R3 that suffices
**Statement.** Assume the frame, like cells, R1, LT, and:
- (H) the half turn about each sharp question is a law of one cell;
- (S) for *one* sharp a there are laws g, h of the pair and opposite sharp r, r′: g keeps e_a, records it perfectly from r, and **hg(x⊗y)=x⊗y for all x and y∈{r, r′}**.

Then m=3 and Kn is exactly the density matrices of n quantum bits. R4, R5 and full undoing aren't assumed. (S) is strictly weaker: in quantum bits g may first dephase the recorder.

**Proof.**
1. By H, K is a ball (account, step 6), and half turns generate at least SO(m).
2. Perfect record and recovery give sharp b with g(a⊗r)=a⊗b, g(a′⊗r)=a′⊗b′, g(a⊗r′)=a⊗b′, g(a′⊗r′)=a′⊗b. For n⊥a, g(n⊗r)=1+a⊗b+L(n). Positivity near the zeros a⊗b′, a′⊗b puts L(n) in a⊥⊗b⊥, norm≤1.
3. Pull "n and r" back through h: up to a factor, 1+a⊗b+N(n), N of the same kind. Certainty gives ⟨N,L⟩=2.
4. T=a⊗b+L and R=a⊗b+N have norm≤1, ⟨R,T⟩=3. Let pᵢ be products of their ordered singular values; S=Σpᵢ≥3. Proper turns bring the chance down to (1−S+2p_m)/4 or less. It must be≥0, so p_m≥1, all pᵢ=1, S=m≤3. **So m=3**, R=T orthogonal.
5. The turned g(x⊗r) are all pure two-bit states in Schmidt form; the pulled-back questions are all pure projectors. So K2 is exact up to a mirror. A mirrored copy map would, after reading the recorder, mirror one cell of a linked pair, against step 4. A mirrored pair rule fails for three cells: copy 1 to 2 and 3, read 1 across a; pair 2–3 has the wrong mirror form.
6. Copy the control; merge the copy with the target by h in a turned frame, accepting "r". This is the controlled flip with constant chance ½ (checked). So the flip, hence every unitary, keeps Kn. All pure states and projectors follow. ∎

So full undoing comes out. For each m≠3 some recovery error is unavoidable (compactness; not computed).
**From OI?** No. A1 or A2 could supply (S).
**Objection.** LT excludes real quantum bits by hand; H needs its own reason.

**Use of undoing in the theorem:** steps 1–5 from several starts; 6 (H could replace it); 7 only one-to-one; 9 in full.

## Open
- A5 without LT, from R2, R4–R6.
- A5 without H: step 3 alone allows other links (m=4, L(n)(e,f)=e·(f×n)).
