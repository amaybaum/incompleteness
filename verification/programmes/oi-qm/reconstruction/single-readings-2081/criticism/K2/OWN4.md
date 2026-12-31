# K2 own work, assignment 4 (before opening A's proofs)
**Attempts to break it.** T, T2, real bits (controlled J), classical bits: all have a contact recording from every sharp start. No m=3 world found; instead a proof:
1. Theorem C + "can fail" => every question has b, c, d, e, f (recorder part V has eigenvalues 1 and -1). K is a ball, half turns, all SO(m).
2. m even is impossible: conjugating V by turns of the recorder gives laws a*x->a*x, a'*x->a'*Rx for R in the closed normal subgroup made by V; it contains -1 for m even (m=2: product of two reflections). Universal recorder.
 So m odd >= 3, and all conditional turns C_R, R in SO(m), are laws. (Composites use fresh partners and turns of the recorder.)
3. Pair: E = 1 + T + H, T = V1+V2+V12. Half turns of cell 1 are -1 on H (steps 1-5 of THEOREM.md, step 6). m of them: sigma = +1 on T, -1 on H. Turns act trivially on H.
4. G = closed group of all pair laws, compact, invariant scalar product, T perpendicular to H (sigma). Average of a product state over G is fixed by turns and sigma, so it is c*c: fixed by all.
 Lie algebra splits by sigma. Odd part maps T<->H, is a submodule of (V1+V2+V12) x H; the three are inequivalent under turns of BOTH cells (also m=3) and of real type,
 so it is a sum of V_i x H_i. If not 0: rotation by pi in the plane (v,h) alone: x*y -> (-x,y,xy) or (x,-y,xy) or (x,y,-xy): chance -1/2. So the connected part G0 keeps T and H.
5. C_R in G0 mixes V2 with V12, and C_R with R = half turn about w sends n*c to Bn*w: V1 with V12. So T is irreducible for G0. The normal closure N of the turns in G0 is trivial on H, not on T.
6. Any contact g: gT is irreducible, so gT = T or gT inside H (T has no copy in H by N). If gT in H: g^-1 S g is -1 on T, x*y -> (-x,-y,-xy), chance -1/2. So gT = T, gH = H.
7. n cells: something hidden stays hidden under every contact (5, applied to each result on the others), so it is never seen; counting rule => 0. LT for all groups.
**So true.** Counting rule doesn't hide it: T and real bits have no silent numbers and fail LT.
