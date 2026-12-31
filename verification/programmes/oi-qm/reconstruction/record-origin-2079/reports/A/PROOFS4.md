# Proofs, fourth task: "every state is made from products" (MADE) in place of LT
MADE: every state of n cells is a mixture (or limit) of states that available laws make from products of sharp cells. LT, P(pair), P(beside), P(limit), b, c, L1–L3, T1 as in PROOFS.md and PROOFS3.md. Contacts one-way.

## R. World of tagged real bits: MADE, 1, 3, 5, a–d, P in full; e fails
**True picture.** A cell is a real quantum bit (real vectors, numbers X, Z; body = disc) and a tag f∈{1,2}. Tags are seen only together with the hidden numbers: a state of n cells is the list of
- the numbers <S> for strings S of 1, X, Z, Y with an even number of Y's (these fix a real quantum state), where
- a string whose Y's sit on the cells of a set D≠∅ is written into the slot (f_i)_{i∈D}, all other slots of D being 0.
Write q(ψ,f) for the list of a real pure state ψ with tags f. Body of n cells: all mixtures of the q(ψ,f).
**Laws.** Turns of one cell in the disc, tag kept. Contacts of type (s,t): apply C=diag(1,1,1,−1) and set the two tags to s, t. They read every slot alike, so they are linear on the lists: q(ψ,f)→q(Cψ,f'), also inside a larger system. For the question of another a: turn, contact, turn back.
**Checks.**
- 1: the disc isn't a segment; the usual questions. 5: laws act on the true picture, with one-way natural extensions. Conditional states after any reading of the true picture that is a function of the list are mixtures of q's. Regrouping and products: clear; a single real bit has <Y>=0, so a free cell shows no tag.
- 3: if the cell shows a sharp a, each term has ψ=a⊗ψ', and no string with Y on that cell contributes; so the term is a⊗q(ψ',f').
- b, c, d as for the quantum contact C with a=Z, w=Z, r=X, on both sides.
- **Every q(ψ,f) is extreme.** Let q(ψ,f)=Σλ_k q(ψ_k,f_k), λ_k>0. Adding up slots gives the real states: ψ_k=ψ. For a string on D with <S>≠0 in ψ the unit slot f|D is a mixture of the slots f_k|D, so f_k=f on D. So all terms are equal. And every extreme state is some q(ψ,f), since these form a compact set.
- P: laws send q(ψ,f) to one q(ψ',f'), for any number of cells beside; limits too, by compactness. P holds in full.
- **MADE:** C and turns generate all turns of real n-cell vectors (known, for n≥2), so every ψ is reached (up to limits). Then contact each cell twice with a partner (C²=1) using the types wanted: ψ is unchanged and every tag pattern is reached.
- **e fails.** ψ=C(r⊗r) has <YY>=1. Contacts of type (1,1) and (2,2) make q(ψ,11)≠q(ψ,22) from r⊗r; the next contact makes them equal. Rank 10 of 13. [check4.py, exact, for a general real ψ]
**Observable?** The frame allows a joint reading that sees the tag, e.g. with chance (1+<YY in slot 11>)/2; it lies between 0 and 1. Then the loss is a plain fact of this world. With readings of single cells and the available laws alone nobody ever sees a tag. ∎

## B. What survives without LT, and what is enough in its place
**B1. Hypotheses.** 1, 3, 5 (one-way), b, c, P(pair), P(beside), P(limit). No LT, no MADE. **Statement.** A limit P=P² of repetitions of g returns every product of sharp states; its extension beside any number of cells returns every product of sharp cells.
*Proof.* Check that PROOFS3 uses LT only where 3 and local readings do.
(i) One-cell readings separate cell states: a difference v≠0 seen by no question would give a sharp b on the chord through c along v with e_b(b)=e_b(c)=1/2.
(ii) L2: in "a⊗t goes to a⊗s⊗ρ" cell 1 shows a and cell 2 shows s (naturality with the empty reading), so by 3 twice the result is a⊗s⊗ρ'; naturality with readings of cell 3 and (i) give ρ'=ρ. The rest is unchanged, so U, U' are symmetries.
(iii) L3 uses 3 and (i) only: P(x⊗y)=Qx⊗y. P(limit) and L1 give Q=1.
(iv) Beside: naturality shows that every single cell of a product of sharp cells keeps its state; by 3 the whole is the same product. ∎
**B2. Hypothesis NC** ("nothing covert", for laws of several cells): a limit of sequences of available laws that returns every product of sharp cells does nothing to any state. **Statement.** B1's hypotheses + NC ⇒ e and f. *Proof.* NC gives P=1 for the pair and for the pair beside any cells; T1(iii). ∎
**B3.** LT ⇒ NC (products of sharp cells span). NC doesn't imply LT: real quantum bits. There laws act by real orthogonal matrices; one that returns all product vectors up to sign is ±1; the closed set of laws has only such elements. World R violates NC: two contacts of the same type return all products and rewrite tags.

## C. What an inside observer can notice
**Means assumed:** any number of cells, fresh sharp cells, all available laws in any finite order, readings of single cells, statistics without error, and preparing the same state again. Call z in E_n *silent* if every such test gives 0 on z (tests may bring fresh cells).
**C1.** Silent parts can be divided out. Laws, conditioning by one-cell readings, products and regrouping carry silent parts to silent parts, because each of them followed by a test is again a test. Bodies stay convex, compact and spanning. 1 holds since one cell has no silent part (i). 3: if the image of x shows a sharp cell, so does x, so x is a product, and so is its image. a, b, c, d, 5 and MADE pass over (joint readings that see silent parts are dropped).
**C2.** P doesn't pass over automatically. An extreme state of the smaller body is the image of an extreme t (its preimage is a face), and g(t) is extreme, but the image of g(t) might be a mixture. In R it passes over: the result is real quantum theory, where P and e hold.
**C3.** LT needn't hold after dividing. Real quantum bits have no silent part, yet LT fails, and the observer notices it: (1+YY)/4 and (1−YY)/4 agree in all joint readings of single cells; after the contact, YY has become XX and the questions of X agree always or never. LT holds after dividing exactly when any two states with the same joint one-cell readings keep them the same under all laws ("what local readings miss never comes to matter").
