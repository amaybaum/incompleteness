# The main proof: one question, one quiet gradual record, n quantum bits

**Status.** Complete proof on paper, read line by line by a second author; Lean coverage in `LEAN.md`. The changes that reader asked for are included and were read again.

## The frame
- **States** of n cells form a closed bounded convex set, given by finitely many numbers. K: the set for one cell, a body with m numbers; V: its linear span. States are written with one extra coordinate, the total chance 1; so V has m+1 dimensions, and a *direction* is a difference of states up to a factor. *Sharp*: on the boundary of K.
- **Like cells.** All cells have the same K, questions and laws, and can be relabelled.
- **F1, parts.** Parts can be prepared separately (products x⊗y, linear in each factor) and read jointly; the order of readings on different parts doesn't matter. Reading one part doesn't influence the other. After a result the rest is in a possible state. Readings of a part fix its state. *So ΣZᵢ⊗vᵢ=0 with independent vᵢ gives Zᵢ=0.*
- **Laws** are linear maps that take states to states, given for their cells alone and beside every group. A law followed by a reading is a reading. *Undoable*: another law reverses it, beside every group.
- **F2, limits.** Limits of laws are laws. This costs nothing: if only some laws can be built, call their limits laws too.
- **F3, company (a real premise).** *The actions of a law beside different groups fit together: reading or ignoring further cells, before or after, makes no difference. A separately prepared cell stays as it is.*

## The hypotheses
1. **Unlinked.** If one cell of a group is in a sharp state b, the state of the group is b⊗(state of the rest).
2. **Question.** One question e has e(a)=1 and e(a′)=0 for some states a, a′.
3. **Record.** A contact g, a law of a cell and a recorder cell, can be undone and keeps the chance of e for every state of the pair. For some sharp r, a reading f of the recorder is 1 after g(a⊗r) and 0 after g(a′⊗r).
4. **Gradual.** There is a continuous path of undoable contacts g_t, 0≤t≤1, all keeping the chance of e. g₀ does nothing, and g₁=g.
5. **Quiet start.** For some sharp w other than a, a′ the recorder ends in the same state after g(a⊗w) and g(a′⊗w).

**Theorem.** *The states of n cells correspond one to one, linearly, to the density matrices of n quantum bits. Joint readings made cell by cell have the chances tr(E₁⊗…⊗E_n ρ), with 0≤Eᵢ≤1.*

**Compactness.** An undoable law gives one linear map for each group size. These maps and their inverses keep a bounded set that spans, so they are bounded. There are countably many sizes; so a diagonal choice from any sequence of undoable laws gives a limit for all sizes at once, again an undoable law. Hence the images of such groups of laws on one cell, or on a pair, are compact matrix groups. Tori and Lie algebras are used for these images only.

## 1. Boundary states are extreme — (1), F1
Let b=½(x+y) be sharp, x≠y. For p≠q the state ½(x⊗p+y⊗q) has first part b, but differs from b⊗½(p+q) by ¼(x−y)⊗(p−q)≠0. This contradicts (1). So K has no flat pieces, and:
- (A) A non-constant affine function is largest at one state only. So only a gives certain "yes", only a′ certain "no"; both are sharp.
- (B) ½(a+a′) is an inner point. So a chance linear in x that is 0 at a and a′ is 0 for all x. And if a contact leaves the recorder in the same sharp s for a and a′, it does so for all x; by (1) the result is Bx⊗s.

## 2. The contact on a, a′ — (1), (3), (4), (5), F3
g_t keeps e, so g_t(a⊗y)=a⊗U_t y and g_t(a′⊗y)=a′⊗U′_t y, by (A) and (1). With fresh cells in a, a′ these are undoable one-cell laws, beside any group. Follow g_t by U_t⁻¹ on the recorder. Now
> g_t: a⊗y→a⊗y, a′⊗y→a′⊗V_t y, V₀=1. Put V=V₁.

Then Vw=w. The record stays perfect: some reading f has f(r)=1, f(Vr)=0.

*Groups.* G: the images on one cell of all undoable one-cell laws. 𝒞: the images on a pair of all undoable contacts C that keep e and act as a⊗y→a⊗y, a′⊗y→a′⊗X_C y. Both are compact. G keeps a centre o and a scalar product on directions. G₀ is its connected part; V lies in G₀. N: directions n with e(n)=0, of dimension m−1.
If m=1, continuity gives V=1, but Vr≠r. So m≥2.

## 3. One quiet axis — (1), (3), F1, F2
**Claim.** If C in 𝒞 records e perfectly from a sharp r, the states fixed by X=X_C form at most a line.

*Records.* Every start X^k r is perfect, with reading f∘X^{−k}. By (B) answer and record agree for all x. So given the record, the cell is in a or a′ (A). Hence the cell alone ends in **Dx=e(x)a+(1−e(x))a′**, and Dn=0 on N. The mean r̄ of all these starts (a limit) is fixed by X. It is inner: ½(r+Xr) is inner by step 1; the powers of X lie in a compact group that keeps K, so the points X^k½(r+Xr) stay away from the boundary; and r̄ is also their mean.

*Quiet sharp s:* C(x⊗s)=B_s x⊗s by (B), with B_s in G.

*Suppose the fixed states contain a plane through r̄.* It cuts K in a body without flat pieces. Take sharp s₁…s₄ in it: s₄=Σcᵢsᵢ with all cᵢ≠0, as no three are on a line. Linearity in s gives Σcᵢ(B_{s₄}−B_{sᵢ})n⊗sᵢ=0. So B_s n=Bn for all sharp s there, and C(n⊗r̄)=Bn⊗r̄. But the cell part is Dn=0, while B is one-to-one and N≠0: contradiction. ∎

So V fixes exactly the line through o and w. It meets the boundary in w and w′.

## 4. The half turn — step 3
Take C=g₁, B for w, B′ for w′. Here r̄=λw+(1−λ)w′, so 0=D=λB+(1−λ)B′ on N. Both keep lengths, so λ=½ and B′=−B there. B, B′ keep a and a′. So **H=B⁻¹B′ keeps a, a′ and reverses N**. Its fixed states form the line aa′, which contains o.

## 5. H lies in G₀ — (4)
By (4), g₁ lies in the connected part of 𝒞, hence in a torus 𝒯 of it. The turns X_C, C in 𝒯, commute with V. So they keep the segment ww′, and, being connected to 1, both its ends. Hence C(x⊗w)=B_C x⊗w for all C in 𝒯, continuously from B₁=1. So B is in G₀; likewise B′, and H. ∎

## 6. All turns of one block — (5)
Split the directions into irreducible blocks of G₀.

*One block W holds both axes.* A maximal torus T containing H keeps the line aa′. Being connected it fixes it, and nothing else, as H fixes nothing else. Fixed vectors split along the blocks. So aa′ lies in one block W, and no other block has a vector fixed by T. V, too, lies in a maximal torus, which fixes ww′. All maximal tori are conjugate in G₀, which keeps W; so ww′ lies in W. By (5) the lines differ. T turns the rest of W in planes, so k=dim W is odd, k≥3.

*G₀ contains SO(W), acting trivially elsewhere.* Let u be the unit vector along aa′, O its orbit under G₀. For h in G₀, hHh⁻¹H turns only the plane of u and hu, by twice their angle. Let S be the closed group of all such products, 𝔰 its Lie algebra. Then u∧u̇ is in 𝔰 for u in O and u̇ tangent to O. Let M_u be spanned by u and all x⊥u in W with u∧x in 𝔰. Brackets give so(M_u)⊂𝔰.
Let u_t move along a path in O. The turns R_t generated by u_t∧u̇_t, with u_t=R_t u₀, lie in S; so M_{u_t}=R_t M_{u₀}. Their generators lie in so(M_{u_t}) and keep M_{u_t}, so it doesn't move. Hence M_u is one space, contains O, and is W. ∎

## 7. Three numbers, a ball — (3), step 3, like cells
The turns X_C, C in 𝒞, form a group, normal in G: turn the recorder before and after. V isn't ±1 on W, as it fixes one line only and k≥3. So some commutator of V with SO(W) isn't 1. It is a turn X_C and lies in SO(W). SO(k) is simple for odd k≥3, so *every* element of SO(W) is some X_C.

Take the turn by 180° within a plane of W that contains aa′; it leaves everything at right angles to that plane alone. It keeps K and o, so it exchanges a and a′. So this contact, started in a, records perfectly, read with e. It fixes m−2 directions. By step 3, m−2≤1. So **m=3, G₀=SO(3), and K is a ball** with centre c=o.

## 8. All questions, all records — F2
For sharp u=Ra, R in SO(3), put e_u=e∘R⁻¹. On the ball e_u(x)=½(1+u·x). Turning the cell in 𝒞 gives, for every sharp u and every X in SO(3), an undoable contact with u⊗y→u⊗y, u′⊗y→u′⊗Xy that keeps e_u.

## 9. Local tomography — (1), (3), F1, F3
**Claim.** Joint single-cell readings fix the state of every group. Induction: let it hold for R (one cell at first: F1). X is a state of (cell 1, R).

*Decided half turns.* Fix w (any sharp state now). Take the contact for e_u whose turn is the half turn about w. The recorder goes from w to w, also beside R (F3). By (1) it is unlinked: X⊗w→AX⊗w, X⊗w′→A′X⊗w′, with A, A′ undoable laws beside R. Follow with A⁻¹; the recorder stays as it is (F3):
> X⊗w→X⊗w, X⊗w′→H_uX⊗w′, H_u=A⁻¹A′, on a free cell the half turn about u (step 4).

Do this for x, y, z in turn. Call the whole Γ, and J=H_zH_yH_x.

*Hidden numbers are reversed.* Let Z be the difference of two states with the same joint single-cell readings. Start the recorder in r⊥w: a perfect record. After "yes" cell 1 is in u, so by (1) this part is u⊗Y. Given any result on R the contact acts as on free cells (F3) and keeps e_u; so Y is R's part for "e_u yes" before the contact. For Z, all single-cell readings of Y vanish, so Y=0 by induction; likewise for "no". Averaging over r, r′, that is over w, w′, gives (A+A′)Z=0. So H_uZ=−Z, and **JZ=−Z**.

*But J=1.* On a free cell J=1. So Γ leaves y⊗w, y⊗w′ and y⊗c alone. For sharp y and any r, Γ(y⊗r)+Γ(y⊗r′)=2y⊗c. So cell 1 stays in y (extreme), and Γ(y⊗r)=y⊗s_y. Linearity in y (compare x+x′=y+y′, with x, y, y′ independent) makes s_y=s the same for all y. The map r→s is an undoable law that fixes w. So for r⊥w, s is sharp and s⊥w. Beside R the recorder ends in the same s (F3), so by (1) Γ(X⊗r)=X₁⊗s, Γ(X⊗r′)=X₂⊗s′. Adding,
> X⊗w+JX⊗w′=X₁⊗s+X₂⊗s′.

Centre, w-direction and s-direction are independent, so the w-part gives JX=X (F1). So Z=JZ=−Z=0. ∎

## 10. The contact is the controlled flip — step 9
States of n cells are now tensors. Write 1 for the centre, letters for directions. Let Γ_u be the contact of step 9 for u, followed by A⁻¹. It fixes 1⊗1, u⊗1, 1⊗w, u⊗w. For n⊥u, r⊥w it exchanges n⊗1 with n⊗w, and 1⊗r with u⊗r. Left to find: Λ=Γ_u(n⊗r).

*Form.* For signs δ, ε=±1 the sharp product (1+δn)⊗(1+εr) goes to 1+εu⊗r+δn⊗w+δεΛ. The correlation of u with r is ε(1+δΛ_ur), of n with w δ(1+εΛ_nw). No correlation exceeds 1, for either sign. So Λ_ur=Λ_nw=0, and both agreements are perfect. So each answer to u or n leaves the recorder in the sharp state of that answer, and each answer to r or w the cell. This fixes all numbers but one: Λ=κ·(u×n)⊗(w×r), |κ|≤1.

*Size.* Γ_u² leaves y⊗w, y⊗w′ alone. By the argument of step 9 it is 1⊗M, and M=1, as Γ_u keeps u⊗y. Applying Γ_u twice takes n⊗r to κ₁κ₂ n⊗r, where κ₁ belongs to (n,r) and κ₂ to (u×n,w×r); the signs of the double products cancel. So κ₁κ₂=1 and |κ|=1. κ depends continuously on n and r, so it is one constant sign. Get the contacts for other u, w by turning both cells, and those for other pairs by relabelling; this doesn't change κ.

κ=1 is the controlled flip of quantum bits. A mirror image of one cell changes κ into −κ.

## 11. n quantum bits
Identify x with ½(1+x·σ), in the same way for all cells. By step 9 and F3 a contact acts on a group as Γ_u⊗1. Controlled flips from cell 1 to each other cell, with all turns of single cells, generate a dense set of the unitary laws on n quantum bits.

*If κ=1:*
- *Every density matrix is a state.* These laws take a sharp product to all pure states (limits); then mix.
- *Every state X is a density matrix.* A law followed by a sharp product question is a reading. So tr(PX)≥0 for every pure projector P.

*κ=−1 is impossible.* Let 𝒬 be the density matrices of three cells, μᵢ the mirror of cell i. Mirroring all three keeps 𝒬 (complex conjugation, up to turns). Contacts from cell 1 to 2 and 3 become controlled flips when cell 1 alone is mirrored. By the argument just given, the states are μ₁𝒬. Cells are alike, so with cell 2 in the lead they are μ₂𝒬. So μ₁μ₂, and hence μ₃, keeps 𝒬. But the mirror of one cell takes a fully linked pair to a matrix with a negative eigenvalue. Contradiction.

*Trace rule.* A reading of one cell is affine with values in [0,1], so it is tr(E·) with 0≤E≤1. Product states span; so joint readings are tr(E₁⊗…⊗E_n·). ∎

## What to watch
- **Quoted:** in compact connected groups every element lies in a torus and maximal tori are conjugate; SO(k) is simple for odd k≥3; controlled flips and single turns generate all unitaries.
- **F3** and "undoable beside every group" carry steps 2 and 9. No reason for them is known in a one-to-one law of a hidden whole.
- **(1) includes links that no single-cell reading shows.** Read for visible links only, step 9 fails.
- **Like cells:** otherwise "w≠a, a′" has no meaning and step 7 stops.
- Everything here is exact. For errors see `ROBUSTNESS.md`.

## Where each hypothesis is used
|Hypothesis|Steps|World that survives without it|
|---|---|---|
|(1) unlinked|1–3, 9|three-level quantum systems; there only extreme states are unlinked|
|(2) question|all|not separable: without e, (3) to (5) say nothing|
|(3) undoable, like (4)|2–7, 9|cells B^m (balls with any m≥2 numbers)|
|(3) with F3: beside other cells|2, 9, 11|none known that breaks only this|
|(4) gradual|2, 5|real quantum bits with the controlled flip|
|(5) quiet start|3–6|real quantum bits with a controlled real turn|
|(5) w≠a, a′|6|shared-axis worlds, m=5, 7, 9, …|

Quantum bits meet all hypotheses: if the answer is "no", turn the recorder about w by an angle growing to π. See `RESULTS.md` for the worlds, `VERIFY.md` for who read what.
