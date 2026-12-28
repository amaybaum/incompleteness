# One question, one quiet gradual record: n quantum bits
**Status.** Complete paper proof by one author, no critic yet. Every step uses only the listed hypotheses and frame; two readings of the frame are flagged at the end.

## Setting
K: states of a cell, a body with m numbers; V its linear span. *Sharp*: on the boundary. *Law*: linear, takes states to states beside any other cells, touches only its own.
**Frame facts.**
- (F1) Products are bilinear. Readings of a part fix its state, so ΣZᵢ⊗vᵢ=0 with independent vᵢ gives Zᵢ=0.
- (F2) Limits of laws are laws; a law followed by a reading is a reading.
- (F3) What a contact does to its cells doesn't depend on unread cells.

**(1)–(5)** as in the task: unlinked; question e, states a, a′; contact g; path g_t; quiet start w≠a, a′.

## 1. Boundary states are extreme — (1), F1
Let b=½(x+y) be sharp, x≠y. For p≠q the state ½(x⊗p+y⊗q) has first part b, but differs from b⊗½(p+q) by ¼(x−y)⊗(p−q)≠0. This contradicts (1). So K has no flat pieces, and:
- (A) a non-constant affine function is largest at one state only. So only a gives certain "yes", only a′ certain "no".
- (B) ½(a+a′) is an inner point. So a chance linear in x that is 0 at a and a′ is 0 for all x. And if a contact leaves the recorder in the same sharp s for a and a′, it does so for all x; by (1) the result is Bx⊗s.

## 2. The contact on a, a′ — (1), (3), (4), (5), A
g_t keeps e, so g_t(a⊗y)=a⊗U_t y and g_t(a′⊗y)=a′⊗U′_t y. With fresh cells in a, a′ these are one-cell laws, undoable as g_t is. Follow g_t by U_t⁻¹ on the recorder: now
> a⊗y→a⊗y, a′⊗y→a′⊗V_t y, V₀=1. Put V=V₁.

Then Vw=w, and for the sharp start r some reading f has f(r)=1, f(Vr)=0.

*Groups.* G: all undoable one-cell laws. 𝒞: all undoable contacts C that keep e and act as a⊗y→a⊗y, a′⊗y→a′⊗X_C y. Both are compact (F2). G keeps a centre o and a scalar product. G₀ is its connected part; V lies in G₀. N: directions n with e(n)=0; its dimension is m−1.
If m=1, continuity gives V=1, but Vr≠r. So m≥2.

## 3. One quiet axis — (1), (3), B, F1
**Claim.** If C in 𝒞 records e perfectly from a sharp r, the states fixed by X=X_C form at most a line.

*Records.* Every start X^k r is perfect, with reading f∘X^{−k}. By (B) answer and record agree for all x. So given the record, the cell is in a or a′ (A). Hence the cell alone ends in **Dx=e(x)a+(1−e(x))a′**, and Dn=0 on N. The mean r̄ of all these starts is fixed by X, and inner, as ½(r+Xr) is.

*Quiet sharp s:* C(x⊗s)=B_s x⊗s by (B), with B_s in G.

*Suppose the fixed states contain a plane through r̄.* Take sharp s₁…s₄ in it: s₄=Σcᵢsᵢ, all cᵢ≠0, as no three are on a line. Linearity in s gives Σcᵢ(B_{s₄}−B_{sᵢ})n⊗sᵢ=0. So B_s n=Bn for all s there, and C(n⊗r̄)=Bn⊗r̄. But the cell part is Dn=0, while B is one-to-one and N≠0: contradiction. ∎

So V fixes exactly the line through o and w. It meets the boundary in w and w′.

## 4. The half turn — step 3
Here r̄=λw+(1−λ)w′. On N: 0=D=λB+(1−λ)B′. Both keep lengths, so λ=½ and B′=−B. B, B′ keep a and a′. So **H=B⁻¹B′ keeps a, a′ and reverses N**. Its fixed line aa′ contains o.

## 5. H lies in G₀ — (4), F2
By (4), g lies in the connected part of 𝒞, hence in a torus 𝒯 of it. The turns X_C, C in 𝒯, commute with V, so they keep its fixed line. They are connected to 1, so they fix w and w′. Hence C(x⊗w)=B_C x⊗w for all C in 𝒯, continuously from B₁=1. So B is in G₀, likewise B′, and H. ∎

## 6. All turns of one block — (5)
Split the directions into irreducible blocks of G₀.
*One block W holds both axes.* A maximal torus T containing H keeps the line aa′, so it fixes it, and nothing else. A fixed vector splits along the blocks; so aa′ lies in one block W, the only one with a fixed vector of T. The same holds for V, ww′ and another maximal torus. All these are conjugate in G₀, so ww′ lies in W too. By (5) the lines differ. T turns the rest of W in planes, so k=dim W is odd, k≥3.

*G₀ contains SO(W), acting trivially elsewhere.* Let u be the unit vector along aa′, O its orbit under G₀. For h in G₀, hHh⁻¹H turns only the plane of u and hu, by twice their angle. Let S be the closed group of such products, 𝔰 its Lie algebra. Then u∧u̇ is in 𝔰 for u in O and u̇ tangent to O. Let M_u be spanned by u and all x⊥u in W with u∧x in 𝔰. Brackets give so(M_u)⊂𝔰. Along a path in O, u moves by turns from so(M_u), and these leave M_u as it is. So M_u is constant and contains O, which spans W. ∎

## 7. Three numbers, ball — (3), step 3, like cells
The turns X_C, C in 𝒞, form a group, normal in G (turn the recorder before and after). V isn't ±1 on W: it fixes one line only. So some commutator of V with SO(W) isn't 1. It is a turn X_C and lies in SO(W). As SO(k) is simple for odd k≥3, *every* element of SO(W) is some X_C.
Take the half turn of a plane of W containing aa′. It takes a to a′. So this contact, started in a, records perfectly with e. It fixes m−2 directions. By step 3, m−2≤1. So **m=3, G₀=SO(3), and K is a ball** with centre c=o.

## 8. All questions, all records — F2
For sharp u=Ra put e_u=e∘R⁻¹. On the ball e_u(x)=½(1+u·x). Turning the cell in 𝒞: for every sharp u and every X in SO(3) there is an undoable contact with u⊗y→u⊗y, u′⊗y→u′⊗Xy, keeping e_u.

## 9. Local tomography — (1), (3), F1, F3
**Claim.** Joint single-cell readings fix the state of every group. Induction: let it hold for R; X is a state of (cell 1, R). (R is one cell at first: F1.)

*Decided half turns.* Fix w. Take the contact for e_u whose turn is the half turn about w. Beside R the recorder still ends in w from w, so it is unlinked: X⊗w→AX⊗w, X⊗w′→A′X⊗w′, with A, A′ laws beside R. Follow it by A⁻¹: X⊗w→X⊗w, **X⊗w′→H_uX⊗w′**, H_u the half turn about u. Do this for x, y, z in turn; call it Γ, and J=H_zH_yH_x.

*Hidden numbers are reversed.* Let Z be a difference of states with all joint single-cell readings zero. Start the recorder in r⊥w: a perfect record. After "yes" cell 1 is in u, so by (1) this part is u⊗Y, where Y is R's part for "e_u yes" (e_u is kept, given any result on R). For Z, Y shows zero in all single-cell readings, so Y=0 by induction; likewise for "no". Averaging over r, r′ gives (A+A′)Z=0. So H_uZ=−Z, and **JZ=−Z**.

*But J=1.* On a free cell J=1, so Γ leaves y⊗w, y⊗w′ and y⊗c alone. For sharp y and any r: Γ(y⊗r)+Γ(y⊗r′)=2y⊗c, so cell 1 stays in y (extreme), and Γ(y⊗r)=y⊗s_y. Linearity in y (compare x+x′=y+y′) makes s_y=s the same for all y. The map r→s is an undoable law fixing w. So for r⊥w, s is sharp and s⊥w. Beside R the recorder ends in the same s (F3), so by (1) Γ(X⊗r)=X₁⊗s, Γ(X⊗r′)=X₂⊗s′. Adding,
> X⊗w+JX⊗w′=X₁⊗s+X₂⊗s′.

Centre, w-direction and s-direction are independent; the w-part gives JX=X. So Z=JZ=−Z=0. ∎

## 10. The contact is the controlled flip — step 9
States of n cells are now tensors. Write 1 for the centre, letters for directions. Let Γ_u be the first contact of step 9, for u. It fixes 1⊗1, u⊗1, 1⊗w, u⊗w. For n⊥u, r⊥w it exchanges n⊗1 with n⊗w, and 1⊗r with u⊗r.
*The rest.* Γ_u(n⊗r)=:Λ. The image of the sharp product (1+n)⊗(1+r) is 1+u⊗r+n⊗w+Λ. Here u and r agree perfectly, and so do n and w. So each answer u, n leaves the recorder sharp, and each answer r, w the cell. This leaves Λ=κ·(u×n)⊗(w×r), |κ|≤1. Γ_u² leaves y⊗w, y⊗w′ alone, so by the argument of step 9 it is 1⊗M; from u, M=1. So Γ_u²=1, and the numbers κ of (n,r) and (u×n, w×r) have product ±1. So |κ|=1, and by continuity κ is constant.
κ=1 is the controlled flip of quantum bits. If κ=−1, describe the recorder by its mirror image; this turns κ into 1.

## 11. n quantum bits
Identify x with ½(1+x·σ) for cell 1; for all others the same, or mirrored if κ=−1. All cells are alike, so the contacts of cell 1 with each other cell are then controlled flips. With all one-cell turns they generate a dense set of the unitary laws on n quantum bits.
- *Every density matrix is a state:* these laws take a sharp product to all pure states (limits); mix.
- *Every state X is a density matrix:* a law followed by a sharp product question is a reading. So tr(PX)≥0 for all pure projectors P.
- *Trace rule:* a reading of one cell is affine with values in [0,1], so tr(E·), 0≤E≤1. Product states span; so joint readings are tr(E₁⊗…⊗E_n·). ∎

## Flags
- **Quoted:** elements of compact connected groups lie in tori, maximal tori are conjugate; SO(k) is simple for odd k≥3; controlled flips and turns generate all unitaries.
- **F2 works hard** (steps 2, 5 to 8, 11). If "law" means *buildable*, closure under limits is an extra premise.
- **F3 and (3) "beside linked cells"** carry step 9. It needs them for all contacts built here; composition gives that.
- **(1) includes hidden links.** Read only for visible ones, step 9 fails.
- **"Like cells":** recorder and cell share K, e and laws. Otherwise "w≠a, a′" has no meaning and step 7 stops.
- (5) is needed at the end of the path only.

## Hypotheses
|Hypothesis|Steps|World that survives without it|
|---|---|---|
|(1) unlinked|1–3, 9|three-level quantum systems (kept for extreme states only)|
|(2) question|all|not separable: without e, (3) to (5) have no content|
|(3) undoable|2–7, 9|cells B^m, any m≥2|
|(3) beside linked cells|2, 9|none known that breaks only this|
|(4) gradual|2, 5|real quantum bits, controlled flip|
|(5) quiet start|3–6|real quantum bits, controlled real turn|
|(5) w≠a, a′|6|shared-axis worlds, m=5, 7, 9, …|

The worlds are taken from the other reports, not rechecked here. Quantum bits meet everything.
