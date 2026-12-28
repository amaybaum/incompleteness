# L1: words of contacts and the helper (package A, part 1). Module CellsHelper. End before 08:20 UTC
Goal: laws made of contacts at chosen places, and the lemma that turns a three-cell law with a returned helper into an ordinary recording contact.
1. **Places.** For a coherent contact G, a tree t and σ : t.L ≃ (node two s).L (or two.L) the law `rel σ`, `G.ext`, `rel σ.symm` on E t. Facts needed: keeps states; inverse; readings on untouched parts pass through (Coherent.part, move);
   a fresh sharp cell that isn't touched stays a factor (from Unlinked and `part` with the trivial reading, then linearly for all y).
2. **Package lemma.** A family of one-to-one laws L_R on ((pair, R), helper) (made of contacts at places) with a sharp helper start z0 such that
   (i) if cell 1 is in a or in a' (linked or not), the helper ends in z0 with certainty; (ii) started with a fresh recorder in a sharp b (and b'), L(X*b*z0) = φ(X)*b1*z0, L(X*b'*z0) = φ'(X)*b1'*z0 (φ one-to-one on states), and φ+φ' = 2D_a (this follows from (i), keeps, r);
   (iii) it keeps the statistics of e_a, records from a sharp r. Then there is `G : Record X a` with `Coherent Z G.toContact`, law X -> (the rest of L(X*z0)).
   *Why the helper always returns:* q(X) = chance that the helper is NOT in z0. q >= 0, linear, 0 when cell 1 is in a or a'. Any state X (cell 1 linked to R' = recorder and R) is φ(X0), X0 a state; φ(X0)+φ'(X0) = 2D_a X0 is a mixture of states with cell 1 in a, a'.
   So q(φX0)+q(φ'X0) = 0, so q(X) = 0. Here φ is the action of L on cell 1 with a FRESH recorder, applied to cell 1 of the pair: R := (actual recorder, R).
   Hint: existing `Record`/`Plain` lemmas in CellsTurn, CellsHidden (`after_neutral`, `fwdR_bwdR`, `after_branch`) do the same for contacts without helper.
3. **T1** (B2-helper.md): one question b with a coherent `Record X b` => every question a with a UNIVERSAL coherent `Rec` has a coherent `Record X a`: word g^-1 on (2,3); C13^a; g on (2,3); C13^a.
4. **T2 word** (needed by the assembly; A3.md step 2): for universal, corrected (E = 1: does nothing at all if the cell is in a, also to a linked recorder) C = C^a and universal g for b:
   F(x*y) = B(x)*y, B one-to-one symmetry of K, B b = b; R^-1 h(n) = −h(B n) with h(n) = g^-1(n*c), n with e_b(n) = 0, R the reversal of cell 2; h one-to-one. Then: if B n = −n for some n ≠ 0 the word W is, by 2, a coherent `Record X a` with blank b.
Do 1, 2, 3, 4 in this order. Write the statements of 2 to 4 first (with sorry) and tell the coordinator in Q5/L1/STATEMENTS.lean, so that the assembly can start.
