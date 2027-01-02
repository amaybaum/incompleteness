# XR: independent attack on "reciprocity" (P1A, section 3)

*Research draft, nothing adopted. One AI reader, who did not write P1A. My own new theorem (section 2) has no second reader.* Tags: [Lean] [proof] [finite] [numerical] [reading]. U universal, C construction, O open.

## 0. Result
1. **The theorem survives, in one reading of (1)** [proof, U]. (1) must speak of every *boundary* state. Read as "a cell in a complete (pure) state has no memory" the theorem is **false**: three-level quantum cells have that, an exact question and (R) for all questions [C, finite].
2. **"Three conditions become conclusions" is too much.** Gradual growth and undoing are written into (R) ("continuous group of undoable laws"). So is the quiet start (M_h h = 0 leaves the best state for h at rest). Only the *perfect* record is won, with roundness and three numbers, which were conclusions before.
3. **(R) is far stronger than needed** [proof, U]. One gradual contact is enough, without linear map, rates or reaction on the cell (section 2). This also weakens #2087: its record need not be perfect in advance.
4. **Given frame, (1) and (2), (R) and #2087's (3) to (5) are equivalent** [proof, uses #2087]. Back: (3) to (5) give all controlled flips and turns, these are dense in all unitary laws, limits are laws (F2), so every contact f⊗h exists. So P1A's "asks for more" is right for the wording, not for the content.
5. Classical mechanics: right in substance, "only" is wrong (section 4).

## 1. Steps a to g
| Step | Verdict | Remark |
|---|---|---|
| a | **correct** | gives M_u = 0 as well, so constants added to f or h do no harm |
| b | **correct** | the recorder stays in b_h: its h-value can't change and b_h is the only maximum. The maximum of a non-constant reading is always above 0, so "add a constant" isn't needed |
| c | **correct** | below |
| d | **correct**, more is true | M_f is skew and kills one line, so every even m is excluded [Lean `odd_of_ker`] |
| e | **correct** | no roundness is used in advance. The scalar product of b turns the direction o→v into a function; c holds for every non-constant affine function. The orbit directions are all of v^⊥ [Lean `directions`] |
| f | **correct** | f = z has negative values; use the reading e and undo the common turn. The contact keeps e because M_e e = 0 |
| g | **correct**, can be shortened | m = 7 passes a to e (octonions); a pair argument is needed. Section 2 does it without #2087's steps 4 to 7 |

**Step c in detail.** *Does the cell stay in b_p?* Yes, for all p in the plane: (p⊗u)' = (αM_f f + βM_f g)⊗h = 0, and b_p is the only state with the largest p. *Is y(t) exactly the turn?* Yes: on b_p⊗y the rate of k is f(b_p)·(M_h k)(y), by the first line of (R). *Do states with different f exist?* Yes: b_p is the only maximum on a compact body, so it moves continuously with p, from the maximum to the minimum of f. They need not be unique for a value of f. Corners of K do no harm; flat pieces would, but (1) excludes them. *Which form of (R) is used?* Only the two displayed rates on product states. They don't fix the motion of linked pairs, and that isn't needed here. Hidden pair numbers do no harm, since only products occur and (1) covers hidden links. The antisymmetry isn't used in c. Groups enter only through #2087's steps 9 to 11.

**An independent proof of m = 3 or 7** [proof, quotes Borel and Serre]. M_v is skew and one-to-one on v^⊥. Its rotation part is an almost complex structure on the sphere S^(m−1). Those exist only for m−1 = 2 and 6. For m = 5 it is elementary: every 3-form is a·e₃₄₅ + b·e₁₂₅, and e₁ has too large a kernel [finite]. This doesn't exclude 7. If equal motions act alike (M moves along with the turns), M is a Lie bracket and m = 3 follows; but (R) doesn't say so.

## 2. A stronger theorem from less
**Theorem X** [proof, U; core in Lean]. *Frame + (1), and one continuous path of undoable contacts C_t from "nothing", such that*
- *b₊ and b₋, two different sharp states of the cell, stay as they are, and the recorder is turned by V_t⁺ or V_t⁻;*
- *these turns differ at some time;*
- *a sharp state w ≠ b₊, b₋ of the recorder is quiet for both, all the way.*

*Then cells have three numbers, K is a ball and all its turns are laws. With (2) the cells are n quantum bits (#2087, steps 8 to 11, with its step 4 for the half turns).*

**Lemma Q (no quiet plane)** [Lean `no_quiet_plane`; that the four points exist is on paper]. *Let C keep b₋⊗y and take b₊⊗y to b₊⊗Xy, with X² = 1, X ≠ 1. Then the states fixed by X form at most a line.*
Proof. A quiet sharp s stays s for every x, since ½(b₊+b₋) is an inner point; so C(x⊗s) = B_s x⊗s. If a plane is quiet, take four sharp s in it with s₄ = Σcᵢsᵢ, all cᵢ ≠ 0. Comparing gives B_s = B for all, so C(x⊗o) = Bx⊗o. Take r sharp with Xr = r′ opposite to r. For sharp x the two results C(x⊗r), C(x⊗r′) show the cell on average in the extreme state Bx; so both do, and C(x⊗r) = Bx⊗ρ_x. Four sharp x in a plane with b₊ and b₋, and the same comparison, make ρ_x constant. But ρ is r′ at b₊ and r at b₋. ∎ No reading, no roundness and no perfect record is used.

*Proof of X.* G₀: connected part of the group of undoable one-cell laws; o its centre. N: all X for which a contact as in Q exists (any X, not only half turns); it is compact and normal in G. V_t⁻ is a one-cell law; undo it. So N° ≠ 1.
- *Rank.* By Q each half turn (X² = 1) in a torus of N° fixes at most one direction. Two different ones t₁, t₂ and t₁t₂ together allow only m ≤ 3. So the rank is 1: N° is a circle, SO(3) or SU(2).
- *SO(3).* A half turn fixes at least j directions in spin j (j+1 if j is even). So there is one block, j = 1, and m = 3. ∎
- *Circle or SU(2).* The element −1 fixes at most one direction, so all other weights are odd. Turns X near 1 on the path fix w, and odd weights allow no other fixed state; so w spans the fixed line of N°. N° is normal, so G₀ keeps this line and its two ends w, w′. Now read the contact the other way round: x⊗w → B_t x⊗w, x⊗w′ → B′_t x⊗w′. All B, B′ keep b₊ and b₋. If B_t = B′_t always, then o leaves the cell turned by B only, and the second half of Q gives a contradiction. Otherwise the turns B′⁻¹B generate a connected group; it holds a half turn that fixes b₊, b₋ and w, that is a plane. This contradicts Q with the roles exchanged. ∎

**For (R).** *One* contact (f, h) with M_h ≠ 0 is enough if the axes differ: {b_h, b_−h} ≠ {b_f, b_−f}. **For #2087.** "(3) perfect record" can become "the recorder notices something"; the perfect record then follows. Price: w is quiet all the way, not only at the end.

**The different axes are needed** [reading of #2087 F1 and K2; rates and linearity checked again]. The shared-axis world with m = 5 (also 7, 9, …) and a body that is no ball meets the frame, (1), (2) and (R) for f = h = the axis; there M_f fixes f only.

## 3. Is anything quantum smuggled in?
| Ingredient of (R) | Needed? | What happens without it |
|---|---|---|
| linear map question → motion | **no** | P1A uses it in a and e. Without it: each axis is the fixed line of a maximal torus, tori are conjugate, so G₀ still moves any axis to any other |
| "each question" | **no** | one contact with two different axes is enough; one shared axis is not |
| the cell is turned back at rate h | **no** | follows from Q: if nothing acted back, contradiction |
| rates in product form | **no** | any difference between "yes" and "no" is enough. A speed φ(f), φ increasing, isn't more general: laws are linear, so φ(f) must be αf+β on sharp states (m ≥ 2) [proof] |
| continuity | **yes** | real quantum bits with a controlled flip |
| undoing | **yes** for a recorder contact alone | worlds with unlinked mixtures only, any m ≥ 3: ask, forget, turn the recorder. With the full (R) one-cell motions can be undone by using f and 1−f |
| quiet third state w | **yes** | real quantum bits with a controlled turn (no w); shared axis (w = b₊) |
| (1) for all boundary states | **yes** | three-level cells |
| finitely many numbers | **yes** | classical spins |

*No single one does the work.* The strongest load is carried by (1) in the boundary reading together with "gradual, undoable, with a second quiet question". "Turned about its own question" already says a lot: in a finite compact body it alone excludes one, two and every even number of numbers. No complex numbers, Hilbert space or trace rule are put in.
*Only approximately* (O): for fixed m and fixed size of the pair space, normalised contacts with errors going to 0 have an exact limit, so other m need some minimum error [proof sketch, no number]. There is no bound that is uniform in m.

## 4. Counterexamples and classical mechanics
**Other worlds.** Every m ≠ 3: excluded if axes differ. Real quantum theory: M_f = 0 by algebra (two numbers). The gradual flip with a helper doesn't help: on the way the recorder isn't turned but shrinks. *Fewer joint states* (mixtures of products only): (R) fails; an undoable gradual law of that set can only turn each cell by itself: it moves sharp products to sharp products, and an affine map taking the boundary of K into itself is constant or onto [proof sketch]. *All tables with chances ≥ 0:* same group by duality, (R) fails [proof sketch for balls; numerical example]. So (R) picks the quantum set between the two. *Hidden hand:* P1A's sign argument is right. I found no non-quantum world with the frame, (1) for boundary states, (2) and full (R); by the theorem there is none.

**Classical mechanics meets (R): true with care.** The product rule is right. But polynomial energies need not run for all times (f = q²p reaches infinity at time 1), so they aren't one-parameter groups. Classical spins with energy f·h are a clean example. They don't meet (1) in the form used: smooth readings can have many maxima, and with infinitely many numbers the boundary reading is empty. So P1A compares with the *weaker* (1), which three-level cells meet too. "The *only* difference is finitely many numbers" must therefore be: *among the listed conditions, with (1) for complete states.*

**"Different mixtures can always be told apart": true, also with limited reading** [proof]. Let only x, y, z be readable and energies f·h be linear in both. The recorder then shows the mean of e^{iμt·f(ω)} for every t and direction f. That fixes the distribution along every axis, hence the whole mixture.
**No classical world with finitely many accessible numbers** [proof, U]. *Let every complete state ω of the cell have a definite f(ω) that drives the recorder, and let mixtures behave as averages.* The functions e^{iμt·f(ω)} are then readings of the cell. Finitely many numbers allow only finitely many values of f. Under a gradual motion f(ω_t) is constant, so all M_g f = 0. (1) isn't used.
*Way out:* a classical description of the *whole* in which a linked cell has no complete state of its own, for instance with pure states of n quantum bits as hidden states (memory: Beltrametti and Bugajski). It meets (R) with finitely many accessible numbers. So the exact divide is: **does each part have its own complete state that fixes its question?** "Finite" alone doesn't name it.

## 5. Lean and check
- `Turns.lean`: `range_skew`, `directions` (step e, linear part), `odd_of_ker` (no even m).
- `QuietPlane.lean`: `four_points`; `no_quiet_plane`: Lemma Q for an abstract pair space (hidden pair numbers allowed) from products, extreme and unlinked sharp states and one linear law.
- Both: Mathlib, no `sorry`, standard axioms only. `check.py`: 16 checks, about 1 s, all as expected.
- *On paper:* that (1) makes boundary states extreme; compactness, centre, scalar product; existence of the four points; step c as a statement about flows; the torus count and case split of X; the ball from the directions; all of #2087 steps 8 to 11 beyond its own Lean part.

## 6. Verdict and wording
**P1A's theorem: correct with one repair** (say "boundary state"). **Its headline: to be corrected.** Strongest wording I can defend:
> *Frame; a cell in any boundary state is linked to nothing; one exact question; one gradual undoable contact that leaves both answers of the cell alone, turns the recorder differently for them, and has a quiet recorder state other than the two answers. Then n cells are n quantum bits. Reciprocal contacts f⊗h with two different axes are the natural example, and all of them then exist.*

**Gain over the five conditions:** the perfect record is derived; the reaction on the cell is derived; a shorter road to three numbers. **No gain:** (1), F3, finitely many numbers, undoing and gradual time stay; no premise about the world disappears; nothing here is derived from OI.
**Avoid:** "one mechanism replaces three conditions"; "reciprocity isn't quantum structure, so nothing is put in" (it isn't quantum by itself, but with the rest it is equivalent to the conclusion); "classical mechanics differs only by infinitely many numbers"; "a fully known cell" without saying boundary; "needs each question".

**Strongest objection to my own part.** Theorem X rests on a fresh paper proof. A second reader should attack (i) the circle/SU(2) case, (ii) that all turns used belong to laws beside every group, (iii) the quiet state w′. Prior literature isn't checked.
