# Operator correspondence

## Result and dependencies

Op.promote in Promote.lean compiled without warnings on launch 174510628569-op. It takes an arbitrary linearly ordered field R with the specified scalar square roots, r in R with r*r=3, and w in Maximal.quant, and returns Quantum.Gram (Wigner.matrix r w). The conclusion is about twice the operator, exactly as in Wigner. No Archimedean hypothesis or sign condition on r enters. This is only the forward implication. It does not establish the converse, product and test correspondence, maximality, or physical availability.

The substantive theorem already exists as Factor.positive in priors/Factor.lean, a prior Codex dependency listed as inherited. Its SHA-256 is f21c40b49fc5c56f8e6e62840d48953a09dd6efa2c7832a5947df1c537d71e46, matching prior/Factor.lean in priors/PINS. The new wrapper supplies the project interface. Scope.Roots R and Factor.Roots R both unfold to existence of a scalar square root for each nonnegative element. Maximal.quant w supplies q.1, the unit-mass proof, and q.2, the two inequalities in Family.Q. These are the two inputs to Factor.positive after roots, r, hr and w. There is no event or matrix conversion.

## Why it works

Let B denote Wigner.matrix r w, t its trace, E = t² − tr(B²), d = det B. The inherited trace_eq, square_eq and det_eq give t = 2, E = 4 − 12 S₂ ≥ 0, d = 8(3L − S₃) ≥ 0. The cyclic upper entries 01, 12 and 20 are the offdiagonal function on rows 2, 0 and 1 respectively. Reversed entries are their conjugates. Wigner.trSq uses Bᵢⱼ Bⱼᵢ, and determinant takes the real part of the signed triple products. For this Hermitian matrix these are the ordinary invariants.

Factor.sq A sums the three pureM outer products of the columns of A. It is AA* for every A. Write P = BB* − tB. Factor.identity checks the following exact polynomial on all Hermitian triples of real diagonal entries and complex off-diagonal entries, then wig_identity specializes it to B.

    (tE + 2d) B = 2 PP* + E BB* + 2td I.

Each summand is Gram by column sums, the identity matrix and nonnegative scaling. A nonnegative scalar multiplies a pure outer product by scaling its vector by any square root of that scalar. When tE+2d > 0, gram_cancel applies the inverse scalar to finish. Otherwise E=d=0, so the diagonal of PP* vanishes. Each diagonal entry sums six real squares, forcing all entries of P to vanish by sq_zero. Now tB=BB* and one cancels t>0. This covers rank one and avoids the spectral theorem. Over the real numbers Gram supplies a positive semidefinite matrix because its quadratic form is a finite sum of squared moduli. Dividing by two preserves positivity and gives trace one. This last interpretation is a written correspondence.

## Direct controls on paper

* The uniform row x=0 gives diag(2,0,0), with E=d=0. A point at (0,0) alone gives B₀₀=B₁₂=B₂₁=2 and all other entries zero. It has E=−8 and d=−8, failing both tests.
* For a phase-sensitive signed example put w(0,1)=−1/9 and all other entries 5/36. Mass is one, S₂=1/6, S₃=13/648 and L=25/1944 (four lines through the special cell, eight others). B has diagonal (1/3,5/6,5/6), entry B₁₂=(1+ir)/4, B₂₁=(1−ir)/4 and other off-diagonal entries zero. In Scope.atom the phase index for (i,j)=(1,2), y=1 is 2. Twice the perturbation −1/4 times phase 2 gives precisely B₁₂. Transposing changes that imaginary sign. The 12 block has determinant 25/36−1/4=4/9, so d=4/27=8(3L−S₃). The normalized determinant is d/8=1/54. Here E=2 and tE+2d=116/27>0. This example checks the positive-coefficient branch independently of the singular line and signed example in POSITION.md.

## Evidence and cost

POSITION.md prerecords the intended implication and controls. The coordinator suggested the polynomial approach. Before locating Factor.positive, a second check of the same identity compiled in trial/Cubic.lean on launch 174433337344-op, consuming 15.608599 Lean CPU seconds. It is archived as a redundant trial, excluded from the deliverable import closure. The build of Promote.lean used 0.430720 Lean CPU seconds, for 16.039319 total and no failures by this role. The inherited inventory records propext, Classical.choice and Quot.sound for Factor.positive. Full type, axiom reporting, independent kernel replay, non-author review and owner acceptance are left to the coordinated verification stage. The substantive implication should receive historical attribution. No dissent on the statement as narrowed to polynomial quant implying Gram.
