# K1 OWN4 (written before R6 and B)
**1.16 TRUE, own model.** Cell = level system C + C^m (m+1 levels), P = projector on C^m, z = 1-2P, x(v)=|0><v|+|v><0|, v in C^m=R^{2m}.
(1+w z+x(u))/2 >=0 iff |u|^2+w^2<=1, and every ball point is a state (qubit in span of |0> and v). U(m) acts on C^m. Gate = (-1)^{P1 P2}: diagonal in the levels:
x1 -> x1 z2, x2 -> z1 x2, x1x2 -> (x1z2)(z1x2) = (Jx1)(Jx2) since x(v)z = +-i x(iv)-type, z's fixed. Span {1,z,x}^n is invariant => numbers close, "local tomography" by restricting the readings.
So every word is unitary: all probabilities in [0,1] for any n, any order; CHSH 2 sqrt2 from the sub-qubits; g invertible on the body => sharpness kept.
CONSEQUENCES: (i) it is ordinary quantum theory of (m+1)-level systems with restricted readings: not a post-quantum world. (ii) STRONGER: exp(i theta P1P2) also keeps the span: the contact can be CONTINUOUS. (iii) U(m) commutes with the gate:
no new non-local group arises from g K g^-1; that is why 1.13 isn't contradicted. (iv) m=1 is the usual qubit with z-turns only: also there the world isn't full qubit theory.
**1.17 TRUE.** Prepare max. entangled 13 and 24 independently, apply L on 12. Reading 3,4 leaves 12 in products a x b (independent composition), L acts on them, so the 4-cell joint local numbers form the Choi operator C of Lambda (a x b -> M part of L(a x b)).
Laws of 13,34,24 (tree => orientations fit) generate SU(16) on the 4-cell local numbers (needs: they act there as on ordinary cells also given readings elsewhere) => every rank-one projector is a reading => C>=0 => CP. Lambda is a map on products only: not multiplicative under composition.
**1.18 TRUE, own short proof, only local procedures.** Near the identity channel of 12 mix: p id + (1-p) N1 = N2 as quantum channels, N1 = full depolarising, N2 = random local Pauli measurements and fresh local preparations (its Choi operator is
(1+small sum of Pauli products)/16, separable over all four parts). OP: same on 12 with further numbers. N1, N2 output mixtures of products, so for EVERY state w of 12: w lies in the affine span of products. Dimension 16 => nothing further. No laws, no 34 needed.
**OP:** says a procedure on cells is fixed by its quantum description on the ordinary readings, even on the hidden numbers. That is "local process description suffices" = operational non-contextuality for transformations; my proof shows OP => local tomography in three lines, and local tomography => OP trivially. So equivalent, not weaker;
circular in strength, not in form.
