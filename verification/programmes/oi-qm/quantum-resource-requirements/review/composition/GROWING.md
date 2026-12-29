# Approximate return with a growing register and a fixed system

Independent extension of D, FIRST.md III. The compactness argument in D for a fixed register is valid. A different compactness argument uses only the dimension of the system being returned. It gives a stronger result if the sentence at line 160 is read as indicating a general obstruction to drawing conclusions for increasing register sizes.

## Claim

Let A have a fixed finite real span V, a closed generating cone with compact normalized base K, and unit u. For arbitrary finite register sizes m_n let E_n,D_n be positive deterministic linear maps to and from Herm(m_n), respectively. Assume D_n E_n tends to identity on a spanning set and that E_n D_n is 2-positive for each n. The latter is just the full idle-qubit hypothesis. No idempotence at finite n is assumed. Then as an ordered vector space with unit functional A is a direct sum of complex matrix state cones with the sum of block traces. This gives an abstract conclusion. It gives neither exact physical attainment of a return nor a complexity bound. V and its operational cone must stay fixed in the proof.

## Compactness on the fixed dual

Let W be the complexification of V*, with conjugation denoted by *. Its self-adjoint part is V*. Use the norm

    ‖x‖ = max_{v in K} |v(x)|,

where v(x) denotes evaluation, extended complex linearly. Write d_n=D_n* from W into M_(m_n), and e_n=E_n* in the opposite direction. These are unital positive maps, preserving adjoints. In operator norm ‖d_n(x)‖op ≤ 2‖x‖ by real and imaginary parts and positivity. Conversely ‖e_n(B)‖ ≤ ‖B‖op since v e_n is a matrix state. Put

    h_n=e_n d_n,      T_n=d_n e_n,      ε_n=‖h_n−1_W‖.

Here 1_W denotes the identity map. Finite-dimensional convergence on the spanning set implies ε_n→0. The unital map T_n is 2-positive by trace duality, so it satisfies the Schwarz inequality and is an operator-norm contraction. The products

    x ⋆_n y = e_n(d_n(x) d_n(y))

are uniformly bounded bilinear maps on W, with norm at most 4. Extract a subsequence converging in coefficients, hence in norm, to a bilinear product ⋆. Its unit is u because h_n→1_W, and * reverses multiplication. It remains to prove associativity and identify its positive cone.

## Approximate multiplication under e_n

Temporarily drop subscripts. For matrices X,Y define

    Δ(X,Y) = T(X*Y) − T(X)* T(Y).

For each v∈K the scalar form v e Δ is sesquilinear and positive semidefinite by Schwarz. It therefore obeys scalar Cauchy-Schwarz even though a matrix of several such defects need not be positive. Take X=d(x), ‖x‖≤1. Then ‖X‖op≤2 and ‖T(X)−X‖op≤2ε. Consequently

    ‖e Δ(X,X)‖
      ≤ ‖(h−1_W)e(X*X)‖ + ‖T(X)*T(X)−X*X‖op
      ≤ 4ε + 8ε = 12ε.

For arbitrary Y, positivity gives 0≤v e Δ(Y,Y)≤‖Y‖op². Scalar Cauchy-Schwarz followed by the maximum over v gives

    ‖e Δ(X,Y)‖ ≤ √(12ε) ‖Y‖op.

Expand the difference e(X*Y)−e(X*T(Y)) into (1_W−h)e(X*Y), e Δ(X,Y), and e((T(X)−X)*T(Y)). Thus

    ‖e(X*Y)−e(X*T(Y))‖ ≤ (4ε+√(12ε)) ‖Y‖op.

The adjoint gives the corresponding estimate for a d(x) on the right. They apply to matrices Y depending on n. For ‖x‖,‖y‖,‖z‖≤1, the two bracketings of the ⋆_n product differ from

    e_n(d_n(x) d_n(y) d_n(z))

by at most 4(4ε_n+√(12ε_n)) each, using the appropriate product of two matrices as Y. The associator goes to zero, so ⋆ is associative. The displayed estimate also proves convergence to the same trilinear limit for either bracketing along the chosen subsequence.

## Faithful matrix realization and order

Choose finitely many states v_i spanning V and let ω be their equal-weight average. Then

    (x,y) = ω(x* ⋆ y)

is a positive definite inner product. Each state gives a positive semidefinite form by passage to the limit of v_i e_n(d_n(x)* d_n(y)). Its value on x,x is at least |v_i(x)|² by scalar Cauchy-Schwarz against the unit. The spanning property proves definiteness after averaging.

Left multiplication L_x on this inner product space gives a faithful unital representation since L_x u=x. Associativity proves L_(x*)=L_x*. If a is positive in V*, then d_n(a) is positive, so

    (x,L_a x) = lim ω e_n(d_n(x)* d_n(a) d_n(x)) ≥ 0

by the trilinear estimate. Conversely if L_a is positive, its positive square root is a real polynomial in L_a in finite dimensions. This polynomial is L_b for some b∈W. Thus a=b* ⋆ b by faithfulness, and these squares are positive in V* by their defining limit and closedness. The order is exactly the matrix order in this unital finite-dimensional *-algebra. Decomposition into full complex matrix blocks as in D III and duality give the claim.

For a fixed cone outside this class, the return error in the fixed norm must therefore have a strictly positive infimum over all such deterministic encoder and decoder pairs and all finite register sizes. This consequence is qualitative. The associator estimate alone does not calculate that gap or imply a uniform estimate over changing cones. No third-party source was consulted, and no novelty claim is intended.
