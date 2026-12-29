# One explicit error bound for all real matrix systems

This is an additional derivation for the real example in D. It uses the norm and maps from GROWING.md, this time at one finite register size. It is independent of the argument by subsequences. The constants are deliberately conservative.

Let V=Sym_r(ℝ), r≥2, with its ordinary real positive cone and trace. Consider any positive deterministic E,D to and from a complex matrix register, with ED passing the full idle-qubit test. Put ε=‖h−1_W‖ in the state-evaluation norm on W, where h=D E in the dual order, that is, h=(DE)*=e d, d=D*, e=E*. Then

    ε > 1/500.

Equivalently the worst trace-norm discrepancy on a real input state exceeds 1/500. This is a bound on states with the ordinary full mathematical trace norm. With restricted physical tests a separate comparison of norms is needed.

## Three estimates

Write a ⋆ b=e(d(a)d(b)) for the product at this size. For real self-adjoint arguments the norm is the usual real symmetric operator norm. The complex norm is the largest absolute evaluation on a real state. The norm of h−1_W on complex inputs equals its norm on real inputs, because the real part after a scalar phase rotation can realize the absolute value of a chosen evaluation, without increasing the input norm. Duality on the real part gives the trace-norm interpretation.

First, on real contractions a,b,

    ‖a ⋆ b‖ ≤ 1,
    ‖a ⋆ a − a²‖ ≤ 2ε,
    ‖a ⋆ b + b ⋆ a − (ab+ba)‖ ≤ 8ε.

The first bound follows from unital positivity of d on self-adjoint inputs and contractivity of e into the evaluation norm. For the second, the usual square inequality for a unital positive map on one Hermitian input applies to both d and e. The spectral projections of a real symmetric input are real, and the proof by spectral sums in D III applies with either real or complex output. Thus

    h(a)² ≤ a ⋆ a ≤ h(a²).

Both endpoints are within 2ε of a² in operator norm. For the third bound polarize the square estimate at a+b and a−b, whose norms are at most 2.

Second, for real contractions a,b,c the associator satisfies

    ‖(a ⋆ b) ⋆ c − a ⋆ (b ⋆ c)‖ ≤ 2β,
    β = 2ε + √(3ε).

For clarity, take T=d e, X=d(a), ‖X‖op≤1 and ‖T(X)−X‖op≤ε. With Δ as in GROWING.md, unital 2-positivity and Schwarz give 0≤e Δ(X,X)≤3ε I by expanding eT=h e and using the two norm bounds on X. For any matrix contraction Y, 0≤e Δ(Y,Y)≤I. Scalar Cauchy-Schwarz after evaluating in any real state gives ‖e Δ(X,Y)‖≤√(3ε). Expanding this expression gives ‖e(XY)−e(X T(Y))‖≤β. Its adjoint gives the corresponding right estimate. Compare both bracketings to e(d(a)d(b)d(c)) to obtain the claimed 2β.

Third, let p be the projection onto the first two real coordinates. In that corner let x be diag(1,−1), z the interchange matrix, each zero elsewhere. Then x²=z²=p and xz+zx=0. Put

    u₀=x ⋆ z,     w=(u₀+u₀*)/2,     y=(u₀−u₀*)/(2i).

Here w and y are real symmetric, ‖w‖≤4ε by the Jordan estimate above, and ‖y‖≤1 by the evaluation norm. I claim

    ‖xy+yx‖, ‖zy+yz‖ ≤ κ = 4β+12ε.

For the first inequality expand

    2i (x ⋆ y + y ⋆ x)
      = x ⋆ (x ⋆ z) − x ⋆ (z ⋆ x)
        + (x ⋆ z) ⋆ x − (z ⋆ x) ⋆ x.

Three associator estimates reduce this to (x ⋆ x) ⋆ z − z ⋆ (x ⋆ x) up to error 6β. Replace x ⋆ x by z ⋆ z at cost at most 8ε since each is within 2ε of p. The result has norm at most 2β by the associator on z,z,z. Divide by 2 and use the 8ε Jordan estimate on x,y. Interchanging x,z changes the sign of y, proving both inequalities.

## Size contradiction

The diagonal entries of p y p are bounded in magnitude by κ/2 from the x inequality, and the off-diagonal entry by κ/2 from the z inequality. Hence ‖p y p‖≤κ by the row-sum bound. With q=I−p, the off-diagonal block p y q has norm at most κ because p(xy+yx)q=x p y q and x is an isometry on p. For any real state v supported on q,

    |v(y)| ≤ |v(x ⋆ z)| ≤ √(v(x ⋆ x) v(z ⋆ z)) ≤ v(h(p)) ≤ ε.

Here the middle inequality is scalar Cauchy-Schwarz for the matrix state v e. Thus ‖q y q‖≤ε. Splitting y into its diagonal blocks and its self-adjoint off-diagonal part gives ‖y‖≤2κ+ε, also valid when q=0.

Finally, pz=zp=z, so the real part of p ⋆ z is within 4ε of z. Its norm is at most ‖p ⋆ z‖. The associator on x,x,z and the square estimate imply

    1−6ε−2β ≤ ‖x ⋆ (x ⋆ z)‖
             ≤ ‖w‖+‖y‖ ≤ 5ε+2κ.

This entails 1≤35ε+10β=55ε+10√(3ε), impossible for ε≤1/500. The bound simultaneously covers the rebit and real three-level cones, with no dependence on the complex register size. It requires the exact positivity tests and a uniform return error. It does not convert a finite sample of calibration data into those hypotheses.

## Positive and negative controls

The notation h throughout is the dual map (DE)* on observables. A simple physical family illustrates the distance from the conservative bound. Embed the real r-level states into an r-slot complex block. After compression apply

    Λ_t(X) = t (X+Xᵀ)/2 + (1−t) Tr(X) I/r,       0≤t≤1,

and reset any surplus input mass to a fixed real state. In the r-slot block the Choi matrix is t (|Ω⟩⟨Ω|+swap)/2 + (1−t) I/r, with Ω the unnormalized sum of matching basis pairs. Its least eigenvalue is (1−t)/r−t/2 on the antisymmetric space, so complete positivity holds through t=2/(r+2). Above that value even a two-slot Bell input and its antisymmetric test give the negative probability (1−t)/(2r)−t/4. At the threshold the worst return trace-norm error is 2(r−1)/(r+2), by convexity and evaluation on a pure real state. The bound proved above leaves considerable room for improvement.
