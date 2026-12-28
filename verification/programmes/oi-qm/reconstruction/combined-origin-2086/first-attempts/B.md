# Strand B: when does recovery certify entanglement?
**Short answer.** At equal chances of a, a later difference proves a strong link exactly when it shows *without bringing the two cells together again*. That is equivalent to R4. Gradual contacts with one "blind" recorder start give R4 and R5. Neither premise comes from OI.

**Notation.** z_x = g(x⊗r). P = chance of a. A = directions n of the cell with e_a(n) = 0. *Visible*: seen by comparing single-cell readings. *Looks separate*: visible numbers equal those of a mixture of p⊗q.

## 1. When a difference proves a strong link
**B1 (proved on paper).** Assume the frame, R1, R2 and a contact of R3 with start r; undoing isn't needed. Then
- (i) agreement is perfect for every x;
- (ii) each cell read alone depends only on P;
- (iii) z_x looks separate exactly when it looks like P a⊗r₁ + (1−P) a′⊗r₁′.

So if x, y have equal P and z_x, z_y differ visibly, at least one is strongly linked.

*Proof.* (i) Each chance of a mismatch is linear in x, never negative, and zero at a and a′. So it is zero at c, inside K, hence everywhere. (iii) K is symmetric about c and strictly convex, so the recorder reading is 1 only at r₁ and 0 only at r₁′. In a mixture of p⊗q without mismatch every term is a⊗r₁ or a′⊗r₁′. (ii) After "yes" on one side the other is in a (or r₁). ∎

**B2 (proved on paper).** For given a, g, r these are equivalent:
1. R4;
2. some x, y with equal P differ visibly after the contact;
3. some such difference can be recovered by treating the two cells apart, with fresh cells and messages, but no new contact between them.

*Proof.* 2⇒1 is B1. 1⇒2: compare the linked z_x with the start P a + (1−P) a′. 3⇔2: such treatment is linear in the visible numbers. ∎

The difference sits only in a question complementary to a, *compared* with one complementary to the record.

**Exactness is needed.** If "yes" is certain in two states p, p̃, then p⊗r₁ and p̃⊗r₁ agree perfectly, differ, and aren't linked. If K is smooth, the recorder's question needn't be exact; the recorder may be many cells.

**Joint processing (proved on paper).** Any difference, however found, shows that z_x or z_y is not a mixture of p⊗q *as a state*. It proves a *strong* link for all x, y exactly when the process brings no hidden part of g(A⊗r) to light. For g⁻¹ this fails in world T. So R1–R3 already give inseparable states; R4 adds that they show.

**Outside help.** Fresh cells add nothing beyond joint processing. An outsider who touched the cells can fake a difference: they read b with result k, toss a coin s, prepare a or a′ by s, and keep k⊕s. Pair and outsider together then show a difference without a link. The valid test compares x and y at equal *joint* chances of (a, outside result). A visible difference then proves a strong link in some group sorted by that result, not in the unsorted pair.

## 2. Replacing R4 and R5
**B3: a blind start gives R4 (proved on paper).** Replace R4 by: *for one contact of R3 some sharp recorder start w ends in the same state for a and a′.* Only the recorder is read.

*Proof.* The recorder's end state is linear in x and equals a sharp w₁ at a and a′, hence everywhere. By R2, g(x⊗w) = Bx⊗w₁ and g(x⊗w′) = B′x⊗w₁′. By B1(ii), averaging over r and r′ removes A from the cell. The pairs r, r′ and w, w′ have the same midpoint, so B′ = −B on A. Hence g(n⊗r) + g(n⊗r′) = 2Bn⊗(w₁−c), visible and not zero. So one of the perfect starts r, r′ shows a difference; use B1. ∎

Conversely, R4 gives a blind start for some question (account, steps 3–4).

**B4: gradual contacts give R4 and R5 (on paper; uses account steps 5–7).** Strengthen R3: *g ends a continuous path of undoable pair laws, starting from nothing, each keeping the chances of e_a.* Add **either** a blind start for some question **or** that m is odd. Then R1–R3 imply m = 3, R4 and R5. With R6 the whole theorem follows.

*Proof.* The recorder's relative turn V is joined continuously to 1, so det V = 1. If m is odd, V keeps a direction: a blind start. If m = 2, a blind start forces V = 1, which records nothing. So m ≥ 3, and B3 gives R4. Steps 5–7 make K a round ball with m ≤ 3. Perpendicular questions give exactly 1/2. ∎

*Limit:* gradual contacts and R4 don't give R5. Real quantum bits have a gradual, perfect, strongly linking record: a controlled turn by iσ_y. Its axis isn't a question there. "Blind start" says that it is.

**B5: gradual records must link visibly (proved on paper).** Let K be a ball. Let laws g_t = exp(tX) of the pair keep a⊗y and send a′⊗y to a′⊗e^{tJ}y, with Jr ≠ 0. Then for small t > 0 and sharp n at right angles to a, g_t(n⊗r) is strongly linked.

*Proof.* Let m be the direction of Jr. The correlation (a,m) has size t|Jr|/2 + O(t²). The correlation (n,r) is 1 at t = 0 and never above 1, also for t < 0, since g_t can be undone. So it is 1 − o(t). Separate cells obey |(a,m)| ≤ 1 − |(n,r)|. ∎

This needs no perfect record, R5 or R6. The link is proved on the way, not at the perfect record. *Open:* does "gradual" alone give R4 for even m ≥ 4?

**No real gain:** "contacts never reveal hidden differences" also gives R4 (apply g⁻¹). For all groups, with rule 2, it *is* local tomography.

## 3. World T
I had only its summary. The following holds wherever R1–R3 hold and R4 fails for g from every sharp start:
- Every g(n⊗y), n in A, y in V, is hidden: at least (m−1)(m+1) numbers, 8 for m = 3.
- The information is in neither cell and in no comparison. Only processing both cells together brings it back.

*Picture (matrix model, computed).* Cell questions are anticommuting Σᵢ; Γ reverses them all. The record moves Σₙ⊗1 to Σₙ⊗Γ. The information lies between the cell and *what turns the recorder*, which nobody can read. **Caution:** this model breaks R2, so it isn't world T.

|What forbids hiding|Independent reason?|
|---|---|
|hidden stays hidden|no; nearly the result|
|blind start|partly: a recorder that can be set not to record|
|gradual contact|yes: continuous time. Excludes world T with three numbers; with two or four, links would show on the way (B5)|

The model with four numbers has a gradual record. Halfway its correlations sum to √2 (limit 1). It breaks R2 too, so the open question stays open.

## 4. Errors
Let K be a ball, mismatch at most ε, and nᵢ, mᵢ perpendicular questions complementary to a and to the record.

**B6 (proved on paper).** If z looks separate, Σᵢ|⟨nᵢmᵢ⟩| ≤ 2ε. So at equal P a difference above **4ε** in one such correlation proves a strong link. *Proof:* √(1−s²)·√(1−t²) ≤ 1 − |st|; average. ∎

*Best possible.* Tilt both cells by θ from the record axis, sin²θ = 2ε: (θ,θ) for x, (θ,−θ) for y, mixed with their images under a↔a′. This gives +2ε and −2ε, for |2P−1| ≤ √(1−2ε).

- One cell alone differs by at most 4√(ε(1−ε)) in any state. Separate cells reach this, so it never certifies.
- In joint processing, a chance difference above 4√ε + 2ε proves inseparability as a state (not sharp).
- Perfect quantum value: 2. The ball must be tested on single cells.

## 5. Status
Gradual contacts and blind starts are extra premises: a one-to-one law on finitely many states isn't gradual.

**Strongest objections.** B4 needs e_a kept all along the path, and exact R1, R2. B5 assumes a ball. Given R1–R3, a blind start is equivalent to R4, only easier to test.

**Failed.** "Gradual + R4 gives R5"; a gradual rival with four numbers; world T from matrices.

Programs: `tm.py`, `exact.py`, `r2.py`, 20 s. No Lean.
