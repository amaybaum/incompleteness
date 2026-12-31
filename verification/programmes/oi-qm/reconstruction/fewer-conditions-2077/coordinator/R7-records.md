# Records force roundness and free turning (coordinator, 21:50 UTC)
Aim: remove principle 1 ("every sharp state can be turned into every other", the ball, continuity of turns) in favour of a statement about records.
## Premises
Cell: compact convex body K, finite dimension, not a segment, affine probabilities.
**(Q) Exact questions.** For every boundary state a there is an opposite boundary state a' and an outcome e_a with e_a(x)=1 only for x=a and e_a(x)=0 only for x=a'. A fair mixture of a sharp state and its opposite is always the same state c ("nothing known").
**(Rec) Every sharp question can be recorded, and the recording can be switched off.** For every a there is a contact g_a of the cell with a partner cell of the same kind (affine on pair states) such that
 (off) for some sharp state w of the partner the cell comes out as it went in, for every x: marginal of g_a(x,w) = x;
 (record) for some sharp state r of the partner and some yes/no reading f on it afterwards: f agrees with certainty with e_a on the cell read afterwards, and the statistics of e_a are unchanged, for every x; the same for the opposite state r' (with f reversed).
Not assumed: that g_a is reversible, continuous, that cells can be turned, that K is round, that pairs are fixed by joint local readings.
## Theorem R7. K is a ball, and all turns SO(d) of the cell are available (up to limits none needed), by contacts with partners prepared in w'.
Proof.
1. Given the result f=yes the cell answers e_a with certainty, so it is in a; f=no: in a'. So the cell comes out in D_a(x) = e_a(x) a + (1-e_a(x)) a'. Same for r'.
2. For fixed x the outgoing state of the cell is affine in the partner's state y: E_y(x). By (Q) r+r' = w+w' (=2c). So E_{w'} = E_r + E_{r'} - E_w = 2D_a - 1. Call it S_a. It maps K into K. D_a^2=D_a, so S_a^2=1: S_a is a symmetry of K. It fixes the segment [a,a'] and reflects every x through the point D_a(x) of it.
3. S_a c: D_a(c) = (a+a')/2 = c since e_a(c)=1/2. So c is fixed by all S_a. The group generated is bounded; take an invariant inner product, origin c. S_a is orthogonal: +1 on the line of a, -1 on its orthogonal complement (a reflection through a line, "half turn"). c is an interior point: if it were on the boundary it would be a sharp state with an opposite c', and c=(c+c')/2 gives c=c', a contradiction with e_c=1, 0.
4. Every direction u contains exactly one boundary point a(u)=|a(u)|u, so half turns about ALL lines are there. For directions u, v take m=u+v (or any line perpendicular to u if v=-u): the half turn about m takes u to v, so it takes a(u) to a(v), and |a(u)|=|a(v)|. K is a ball.
5. The product of the half turns about m1 and m2 is the turn by twice their angle in their plane. These generate SO(d). d>=2 since K isn't a segment. QED
Linked cells: by "a pair stays a pair" (cell + fresh partner in w', given any result elsewhere: x_E ⊗ w') S_a acts on the conditional state as on a free cell, so all turns are available while linked.
## Consequences
With g_a reversible (records can be undone) it is a non-local reversible law: from x⊗r it makes a perfect correlation although x⊗r was a product (x=not a, a').
(A) (Q) + (Rec, reversible) + pairs fixed by joint local readings + a pair stays a pair => n complex quantum bits (R5). Three numbers, the ball, free turning, continuity of turns and of interaction are all conclusions.
(B) with "nothing covert" in place of local readings: n real or n complex (D3, with K1's repair: CNOT-like records work in both directions? to be checked); three questions decide.
## Checks
- Qubit: g=CNOT with the cell as control: r=0, r'=1, f=z; off: w=+, w'=- gives S_z = phase flip = half turn. ok. Real bits the same.
- World T_m (R6): only z can be recorded: violates Rec for all other questions. So it shows Rec is needed for all a.
- Classical bit: K is a segment. Classical trit: boundary points on edges have no exact outcome: Q fails.
- Square cell (gbit), cube: vertices/edges: e_a=1 only at a fails for edge points. Q fails.
## Weak points
- "off": the same contact must be neutral for a partner in some sharp state. In quantum theory true for CNOT. As a premise it says: whether a record is made depends on the partner's state only.
- (Q) says a lot: strictly convex, smooth, centrally symmetric body.
- Known relatives (memory): Alfsen-Shultz symmetries 2(P+P')-1 and Niestegge's use of them; to be searched.
- Rec for all of a continuum of questions is where continuity enters.
