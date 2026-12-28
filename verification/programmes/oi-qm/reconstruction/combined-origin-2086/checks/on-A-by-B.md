# Check of A4 and A5 (by B)
I couldn't break either. Paper check, plus exact computation (`checkA.py`, 2 s).

## A4, world B^m
|Item|Verdict|
|---|---|
|g is a law, also linked|**Right.** Dual of g on a product question E: ι\*(E)⊗e_a + ι′\*(E)⊗(1−e_a), both parts non-negative. 8,000 exact product questions for each m = 3, 4: none negative.|
|R1, R5, LT, frame|**Right.**|
|R2, any group|**Right.** For each result on the rest, the unnormalised cell states sum to a; a is extreme, so each is a multiple of a.|
|R6|**Right**, by LT, whatever contacts exist. *Change:* say that "rule 1" in words fails, since g isn't undoable.|
|keeps e_a, record, linked action|**Right.** g(a⊗a) = a⊗a, g(a′⊗a) = a′⊗a′.|
|strong link|**Right.** g(n⊗a) = 1 + a⊗a + n⊗w: correlations sum to 2.|
|cell recoverable|**Right**, from both starts (exact).|
|undoing fails|**Right.** g has rank m+3 of (m+1)². So it isn't one-to-one.|

**No contact here is undoable and records (proved; A only implies it).** An undoable g maps K2 onto itself. So its dual permutes the extreme rays of the mixtures of product questions, the products e⊗f of sharp questions. Two of them share a factor exactly when the smallest face holding both has infinitely many extreme rays. So g is a change of each cell alone, perhaps with a swap. The first records nothing; the second doesn't keep e_a.

## A5, weaker R3
|Step|Verdict|
|---|---|
|1|**Right.**|
|2|**Right with a line added.** First-order zeros at a⊗b′ and a′⊗b remove all mixed terms. They leave k(a⊗1 + 1⊗b) in L(n). Only "keeps e_a" gives k = 0. Then positivity near a⊗b′ gives norm ≤ 1.|
|3|**Right.** The factor is 1/4. N gets its form from positivity alone. ⟨N,L⟩ = 2 already excludes m = 2.|
|4|**Right.** ⟨R,T⟩ = 3 gives S ≥ 3. S − 2p_m ≤ 1 gives p_m ≥ 1; all pᵢ ≤ 1.|
|5|**Right with a detail.** N(n) = L(n) for every n, and the pulled-back "a and r" has no perpendicular part. So all pure projectors are questions. Exactly four copy maps exist (pair type × direction). Computed: one survives; step 4 excludes two; one falls only with three cells. This uses "like cells": one common frame for all.|
|6|**Right.** Accepting r gives the flip/√2 exactly.|

**Change to "full undoing comes out".** Undoing is a symmetry of the states. As a *certain* law it needs turns that depend on a result: r′ gives the flip after half turns on both cells (exact). Or say "with chance ½".

**Is (S) weaker than undoing? Yes.** Undoing gives hg = 1 everywhere. (S) asks it on x⊗r, x⊗r′ only; the dephased contact in quantum bits meets (S) and isn't one-to-one. **But A5 isn't a weaker theorem overall:** it adds LT (stronger than R6 as used) and H (which full R3 yields). It should be called "undoing traded for LT + H".

**Errors for m ≠ 3:** right for each fixed m, by compactness, if LT, H and exact questions are kept.
