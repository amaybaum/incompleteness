# Five settings under independent repeated use

Independent first attempt frozen 2026-12-26 17:30:31 UTC, before comparison.

## Result and exposure

Yes for the table of raw product expectations. A single instance already gives a nonquantum table with five settings on each side, so the two lower bounds on the numbers of settings are sharp for this resource and these operations.

I read only the supplied blinding scope and the A-adaptive brief, in that order, in addition to the assignment. I know the general idea of maximal correlation under wirings, conditional expectation arguments and the vector formulation of binary quantum correlators. I have no known earlier exposure to a proposed solution for this particular instance. No references, other attempts, experimental inputs, numerical searches or proof software were used. The argument for adaptive orders below is self-contained and uses the constant absolute value of the single-instance correlation.

## Fixing the model

Write x,y for final settings, and F,G for the two final signs. Condition first on the common advice and both complete private random tapes. The tapes can implement setting- or history-dependent random decisions by deterministic functions of fresh independent uniforms. This uses independence of the underlying randomness from the boxes and the choice of final settings, and locality of its use. After conditioning we have deterministic local trees, with the same mixture weights for all (x,y). The argument below bounds centered correlations in each such branch. Shared advice could invalidate that bound if left in the averages.

Take a finite supply of independent, identically specified boxes with fixed port pairing. Finish any stopped local tree by reading all its remaining ports in a fixed order at dummy inputs, ignoring those replies. No-signalling and one read per port allow this padding. For the moment fix x,y as well. Label boxes by i, not by the order of interrogation. Write A,B for the two complete vectors of signs indexed by i, and T_i,S_i for the ordered local histories just before querying i. These include the information that i is next. The inputs X_i,Y_i are functions of T_i,S_i respectively. Set

    r = 1/2,       s_i = 1 − 2·1{X_i = Y_i}.

The conditional probability of the completed pair of transcripts, expressed in box-indexed coordinates a,b, is

    P(a,b) = 4^(−n) ∏_i (1 + r s_i a_i b_i).

Indeed the single-pair law follows from the two uniform marginals and the product expectation. In any interleaving preserving the local trees, the first port read on a box returns a uniform sign. The second returns its sign according to that pair law conditioned on the first sign and both inputs. Multiplying the two factors for each independent box gives the displayed expression, independent of interleaving. The histories in each factor are evaluated on the proposed transcripts. Conversely this prescription samples a normalized law. The lack of communication, timing information, joint access to several ports, accessible seeds and postselection is important for this description.

One may therefore sample all of A first, or all of B first. Each side's box-indexed vector separately consists of independent fair signs, since its own adaptive tree only permutes the order of fresh fair draws. In particular each next local sign has mean zero given its local history. The two sampling orders also give

    E[B_i | A,S_i] = r s_i A_i,       E[A_i | B,T_i] = r s_i B_i.       (1)

In the first identity the full A and the Bob prefix determine s_i. In the second the full B and the Alice prefix do. Neither identity conditions on the future of the side whose next sign is being sampled.

## A norm calculation for crossed and random orders

Successive conditional expectations of G along Bob's tree give

    G − E G = Σ_i h_i(S_i) B_i,       Var G = Σ_i E[h_i²].

Indeed the change at any node is a mean-zero function of a fair sign, hence a multiple of it, with coefficient half the difference of the two continuation means. The changes are orthogonal in chronological order. Regrouping the pathwise sum and the sum of squared changes by the queried indices is valid because every index occurs exactly once.

Put Z_i = h_i(S_i) s_i A_i. By (1),

    E[(F − E F)(G − E G)] = r E[(F − E F) Σ_i Z_i].                  (2)

The key point is that the Z_i are orthogonal even though their coefficients can involve records from both sides. Fix distinct i,j and let D be the event that Bob queries j before i. On D, S_i determines S_j, B_j and both Bob inputs. In the first step below, the multiplier of s_i A_i, including the event indicator, is measurable given A,S_i, taking it to be zero off D. In the next step, all factors outside s_j A_j depend only on B.

    E[1_D Z_i Z_j]
      = r^(−1) E[1_D h_i h_j B_i s_j A_j]
      = E[1_D h_i h_j B_i B_j]
      = 0.

The first equality uses E[B_i | A,S_i] from (1). The second uses E[s_j A_j | B,T_j] = r B_j because s_j² = 1. The last uses the fresh mean-zero sign B_i given S_i. Interchanging i and j gives zero also on the complementary order event. No condition on Alice's relative order was imposed. This avoids treating a random ordering as an independent fixed permutation.

Now E[Z_i²] = E[h_i²]. Thus E[(Σ_i Z_i)²] = Var G, and Cauchy–Schwarz in (2) gives

    |Cov(F,G)| ≤ (1/2) √(Var F Var G).                              (3)

This includes zero variances. The proof did not need a general theorem for other resources.

## From (3) to quantum product expectations

Return to all final settings within this branch. The local means p_x = E F and q_y = E G depend only on the corresponding local setting, by the local transcript laws. Write d_x = √(1 − p_x²), e_y = √(1 − q_y²). For C_xy = E[FG], let

    c_xy = (C_xy − p_x q_y)/(d_x e_y)    if d_x e_y > 0,
    c_xy = 0                              otherwise.

In the latter case at least one sign is constant almost surely, so C_xy = p_x q_y exactly. Consequently C_xy = p_x q_y + d_x e_y c_xy and |c_xy| ≤ 1/2 throughout.

Suppose Alice has m ≤ 4 settings, exchanging sides if needed. Use orthonormal vectors k_0,k_1,...,k_m,k_* and form

    u_x = p_x k_0 + d_x k_x,
    v_y = q_y k_0 + e_y (Σ_x c_xy k_x + √(1 − Σ_x c_xy²) k_*).

Each column has squared norm Σ_x c_xy² ≤ m/4 ≤ 1. These are unit vectors and u_x · v_y = C_xy. They work simultaneously for every Bob setting.

For completeness, six real coordinates suffice here. On three qubits take the six Hermitian matrices given, for l = 1,2,3, by putting Pauli Z before slot l, Pauli X or Y at slot l, and identity after it, using tensor products. They square to identity, pairwise anticommute, have zero trace and are orthonormal for the normalized trace inner product. The linear combination L(u) with real unit coefficients u is a sign observable. Measuring L(u_x) and L(v_y) transposed on a maximally entangled pair of dimension eight gives normalized trace of L(u_x)L(v_y), hence C_xy. Missing coordinates are zero.

Finally mix the branch tables with their setting-independent weights. For finite trees and finite setting sets there are finitely many distinct deterministic policies even if the advice is continuous. Equivalently the average of the unit-vector Gram matrices is positive semidefinite with diagonal one, hence again a finite unit-vector Gram matrix. The same Clifford construction with more slots works in any finite dimension. If finite stopping is interpreted as almost sure termination without a uniform bound, one can truncate both trees locally after N queries, returning a fixed sign if unfinished. At each fixed pair of settings the error is at most twice the probability of either truncation, tending to zero. Compactness of the set of positive semidefinite unit-diagonal matrices on the finite set of all settings gives the same conclusion. This last extension assumes the same independent supply and ordinary sequential access throughout.

## What the table does and does not specify

The construction realizes product expectations with zero means. A sign-pair law with specified means is

    P(a,b | x,y) = (1 + a p_x + b q_y + ab C_xy)/4.

If both final marginals are unbiased, the quantum table realization therefore gives the entire law. If every setting is either unbiased or deterministic, one may also replace the deterministic observables by the required signed identities, leaving the unbiased subtable unchanged. With general biases the common coordinate in the vectors is only a device for obtaining C_xy. It does not force any operator to be the identity and need not reproduce the original means.

Here is a test of this distinction, independent of the wiring question. Write J_m for the all-ones matrix and H = J_4 − 2I_4, O = H/2. Take p_x = 7/25, q_y = 0 and C = (12/25)H. The law above is positive and nonsignalling. Its standardized covariance matrix is O, so it satisfies (3) and has quantum product expectations. Yet the full law cannot be quantum.

Indeed take commuting projective sign observables U_x,V_y on a purified state ψ. This incurs no loss for quantum binary measurements. Each Hermitian contraction M can be made a sign observable on a doubled local space by using diagonal blocks M,−M and both off-diagonal blocks √(I−M²), with the ancilla initially in the first block. Set P_x = (U_x − p I)/d with p = 7/25 and d = 24/25. The vectors P_x ψ and V_y ψ all have norm one, with cross inner products O_xy. Orthogonality of O implies

    Σ_y ‖V_y ψ − Σ_x O_xy P_x ψ‖² = 4 + 4 − 2·4 = 0.

Thus D_y = Σ_x O_xy P_x satisfies D_y ψ = V_y ψ and by commutation D_y² ψ = ψ. Summing and using orthogonality again gives Σ_x P_x² ψ = 4ψ. But P_x² = I − (2p/d)P_x, forcing Σ_x P_x ψ = 0. Its inner product with each V_y ψ is the corresponding column sum of O, equal to 1. This contradiction shows why (3) and positivity alone are insufficient to infer the full-law claim. I have not shown this illustrative law is attainable by these wirings, and draw no conclusion about all biased full laws of the protocols.

## Falsification attempts and sharp scope

* For a direct adaptive stress test, let Alice start at box 1 and choose the order of 2 and 3 by A_1. Let Bob start at 3 and choose the order of 1 and 2 by B_3. Use fixed inputs for the first three boxes. Set a' = A_1 A_2 A_3 and b' = B_1 B_2 B_3. On box 4, Alice uses labels 1,2 for a' = +1,−1 while Bob uses labels 2,1 for b' = +1,−1. Then s_4 = a'b'. Return a'A_4 and b'B_4. The marginal signs are fair and the correlation is exactly 1/2, saturating (3) despite crossed random orders and reuse of the whole record. Earlier transcripts cancel in this example. The order-event calculation above is the check against more general attempts where the histories do not cancel pointwise.
* The sharp test for an outward violation is the principal four-by-four table O itself. For any real orthogonal m-by-m W and quantum table C, the entrywise inner product ⟨W,C⟩ is at most m. Indeed quantum correlators are inner products of vectors of norm at most one obtained by applying local sign observables to the state, taking real parts if necessary. Cauchy–Schwarz on the m vectors on each side, after mixing one list by W, gives the bound. The single-instance four-setting restriction attains ⟨O,O⟩ = 4. Any strict increase in this functional would falsify the conclusion. The proof excludes it.
* With all five labels the table is C = J_5/2 − I_5. The orthogonal reflection W = 2J_5/5 − I_5 gives ⟨W,C⟩ = 11/2 > 5. Thus both parties need at least five final settings to exhibit nonquantum product expectations from this supply, and one direct use suffices at (5,5).

This proves a setting-count minimum for binary product expectations obtainable under the stated wirings of this particular resource. It does not minimize settings among arbitrary nonquantum resources, settle arbitrary biased distributions, or cover extra resource types, communication, postselection, correlated copies or access beyond the specified ports. The main dependency is the independent nonsignalling transcript law, and the decisive algebraic feature is the common correlation magnitude with uniform one-port marginals.
