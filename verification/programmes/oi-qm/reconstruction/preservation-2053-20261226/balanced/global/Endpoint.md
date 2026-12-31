# Full-law challenge to the five singleton endpoint

Coordinator check and quantitative strengthening of the endpoint correction found in Dilution.md. This is a robustness check inside the first depth candidate. It needs no calibration on batches and no comparison across physical devices. Settings are chosen on one common state with commuting instruments on the two wings, a standard quantum requirement. We use the Hermitian effects of those instruments. The same Bob singleton measurement must be used for all Alice choices.

For the exact centered five ray at t ≥ 0 write B_j for the five Bob sign contractions and Q=(2J−5I)/5. Set T_i=Σ_j Q_ij B_j. Quantumly Σ_i E(T_i²)=Σ_j E(B_j²)≤5 by orthogonality. Only the Bob observables with the same label have to be the same operators. Neither commutation on a wing nor an identity between Alice singleton and joint measurement operators is used. Write R_i=|T_i|, the positive square root of T_i². This uses the ordinary spectral calculus for bounded self-adjoint operators, under which R_i dominates both ±T_i and commutes with everything commuting with T_i. It is a proof tool. Bob need not measure it.

Alice's singleton i gives E(A_i T_i)=b=11t/5 and hence E(R_i)≥b by summing the positive effects for the two signs against R_i∓T_i. Now allow, for each i, one pair query with any k≠i and gains (11,1)/√122. Each sign pair has probability 1/4. The required conditional Bob means are

    E(B_j | s,d) = t(11s M_ij + d M_kj)/√122,     M=J−2I.

Since Q M = (10I+J)/5, the two equal-sign cells give E(T_i|s,s)=s a with a=√122 t/5. Thus, denoting by P_i the sum of the two equal-sign effects, x=2E(P_i R_i)≥a. Write y=2E((I−P_i)R_i), so x+y≥2b. Both groups have mass half. Positivity gives

    2E(T_i²) ≥ x²+y² ≥ a²+(2b−a)².

For the first inequality take the expectations of P_i(R_i−x)² and (I−P_i)(R_i−y)². For the second, use the tangent at (a,2b−a). The linear correction equals 4(a−b)(x−a)+2(2b−a)(x+y−2b), nonnegative since b≤a≤2b. Summing yields

    [121 + (√122 − 11)²] t² ≤ 25.

This is strictly stronger than the singleton cap. In particular there is an excluded **interval**, even in the closure of quantum laws for this finite menu, since the linear witnesses persist under limits. More explicitly the inequalities before substituting exact means use E(A_i T_i) and E((P_++ − P_--)T_i), continuous in the table. For approximating tables one may keep the same tangent constants and use the actual equal/unequal probabilities multiplying the constant terms in the two square expansions. Those probabilities converge to 1/2, so the same bound follows in the limit. Exactly five additional Alice settings suffice, e.g. cyclic successors. The looser endpoint-only argument in Dilution.md avoids absolute values.

This is an upper bound, without an assertion of sharpness. A common quantum realization for the **shared two-sign statistics** exists at least up to 1/√6 by the Clifford construction in Dilution.md. That statement does not require all independent local preparations in the larger operational theory to be represented affinely on the very same state support. By contrast the eight singleton endpoint admits the whole stated two-sign law. The five half-strength source is still excluded already on singletons. Minimality for binary product tables is unchanged. This test concerns a larger outcome alphabet and does not by itself classify biased binary probabilities.
