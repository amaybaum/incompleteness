# A finite obstruction to a real system passing through a complex register

This paper builds on D's protected stream and its non-author critic's variable-register analysis. It gives an explicit error threshold even if unlimited **finite** register size is available. There is also a finite table for the three-level case. No elementary system is identified as real or complex by assumption outside the hypotheses under test.

## Statement

Take the full real r-level state cone, r≥2, with real symmetric matrices, ordinary trace and all rank-one preparations. A register is an arbitrary finite complex matrix system. Let E encode into the register and D decode, both positive linear trace preserving on their respective ordered spaces. Require the register map ED to remain positive with one idle complex qubit, on **all** positive block inputs. Composition is read right to left. This is a 2-positivity hypothesis on that composite, with physical content only if those preparations and extensions are available.

Choose a coordinate plane with projection P. Write x and z for real Pauli X,Z on this plane, zero elsewhere. Let h=(DE)* on real observables. If

    ‖h(P)−P‖ ≤ ε,      ‖h(A)−A‖ ≤ ε for every A=c x+s z,  c²+s²=1,

then **ε>1/20**. Norms of real observables here are operator norms. Thus at least one binary effect P or (I+A)/2 on some input gives probability error greater than 1/40. This constant is a lower bound. Optimality is open.

For r=3, test only the six input states on basis vectors and normalized positive pair sums. Test each against the effects P, (I+x)/2, (I+z)/2 before and after return. Some returned probability must differ from the corresponding ideal by **more than 1/300**. Indeed, if each error is at most t, the real symmetric error matrix of each effect has diagonal bounded by t and off-diagonal by 2t. Maximum absolute row sum bounds its norm by 5t. The signed observables then have errors at most 10t, and every indicated combination at most 10√2 t. With t=1/300 this contradicts the theorem. This tests a specified physical round trip. The conclusion requires genuine real preparations and effects, linearity and independent verification of the extension premise. A failed pulse or register reset can also cause a discrepancy.

## Proof

Work on observables. Put d=D*, e=E*, T=d e and h=e d. Extend maps complex linearly. The complexification of the real symmetric observables consists of complex symmetric matrices. Positivity of d only on real positive matrices is needed. Both maps are unital, preserve adjoints and contract the norm of self-adjoint elements. By trace duality T is unital 2-positive, so

    Δ(U,V) = T(U*V) − T(U)* T(V)

has Δ(U,U)≥0 by applying T to a positive two-by-two block with identity corner. Thus any state f makes fΔ a positive semidefinite scalar form. Also any unital positive map between the spaces here satisfies the square inequality on self-adjoint H. For a spectral decomposition, write the images of the projections as F_j. The sum of (λ_j I−image(H)) F_j (λ_j I−image(H)) is the defect. This does not assume an associative algebra of real symmetric observables.

### The missing direction

Write X=d(x), Z=d(z). Both are contractions. For any A in the circle, A²=P, so

    P−2ε I ≤ h(A)² ≤ e(d(A)²) ≤ h(P) ≤ P+ε I.

The first inequality uses the difference of squares in norm. Taking A=(x±z)/√2 and subtracting bounds gives

    ‖e((XZ+ZX)/2)‖ ≤ 3ε/2.

Put C=e((XZ−ZX)/(2i)), a **real symmetric** observable. For any real unit vector v in the plane choose c,s with Av=v. The orthogonal combination B=−s x+c z satisfies vᵀBv=0. In the register state f_v=vᵀe(·)v, f_v(d(A))≥1−ε. The imaginary part of f_v(d(A)d(B)) is unchanged by subtracting the identity from d(A). Its absolute value is at most √(2ε) by Cauchy–Schwarz because f_v((d(A)−I)²)≤2ε. The oriented commutator is unchanged by this rotation, hence ‖PCP‖≤√(2ε). The reality assumption matters here. Real-vector expectations would miss an imaginary antisymmetric direction in a complex theory.

Positivity of (X±iZ)*(X±iZ) and X²,Z²≤d(P) give −h(P)≤C≤h(P). Thus the perpendicular compression of C has norm at most ε. The cross block has norm at most √ε since C=h(P)^(1/2) K h(P)^(1/2) with K a self-adjoint contraction on the support. This factorization follows by first observing that C kills the kernel of h(P) from the two positive inequalities, then conjugating by the inverse square root. For ε≤1/20, the block-diagonal and off-diagonal parts give

    ‖T(XZ)‖ ≤ (1+√2)√ε + 3ε/2 < .615.                         (1)

We applied d to the real and imaginary self-adjoint parts separately.

### What the idle qubit demands

Now set f=f_v for a real unit +1 eigenvector of z and g=f T. Let a=f(T(X)²), q=f(T(XZ)*T(XZ)). Since h is contractive on symmetric observables, ‖h²(x)−x‖≤2ε and similarly for z. Consequently

    g(Z) ≥ 1−2ε,        1 ≥ a ≥ vᵀ h²(x)² v ≥ (1−2ε)².

The middle inequality is the square inequality for e applied to T(X). Split g(Z) into three terms

    f(T(X) T(XZ)) + fΔ(X,XZ) + g((I−X²) Z).

By scalar Cauchy–Schwarz the first absolute value is at most √(a q). The other two are at most

    √[(g(X²)−a)(g(Z X² Z)−q)]  and  √[(1−g(X²))(g(Z²)−g(Z X² Z))].

For the last term use the positive form given by I−X². Cauchy–Schwarz on the pair and g(Z²)≤1 give

    1−2ε ≤ √(a q) + √((1−a)(1−q)).                              (2)

For ε≤1/20 the two unit vectors (√a,√(1−a)) and (√q,√(1−q)) in the first quadrant have angular distance at most arccos(.9). The first is itself within arccos(.9) of the first axis. Hence √q≥2(.9)²−1=.62, contradicting (1). No limit, closure of the set of physically achievable returning operations or bound on the number of qubits was needed.

## What would change the inference?

* Drop the idle qubit. The isolated inclusion and transpose average in D/FIRST.md give perfect return with ordinary positivity. The two-slot antisymmetric test gives a negative matrix expectation of −1/4 for that particular attempted extension.
* Use the full complex r-level system. An isometry into a large enough register with compression and a trace-preserving reset on the complement gives zero error. The real-vector step now fails.
* Use a classical trit. Diagonal encoding and reading the diagonal work perfectly with the qubit. Thus the return test alone cannot establish elementary complex coherence.
* Give the apparatus an input-dependent memory bypass, restrict correlated inputs to products, make either map preparation dependent, or compare only a postselected success branch. The proof then lacks a stated premise. Exact constant-probability branch normalization is treated separately in D.
* Finite statistics alone cannot force all extension inputs to be physical. For an illustration under independent Bernoulli trials and known ideal probabilities, simultaneous sampling radius 1/1200 on 18 entries has failure probability at most .01 for N≥ceil(1200² ln(3600)/2) per entry by Hoeffding. The benchmark families with zero versus greater than 1/300 maximum discrepancy can then be separated at 1/600 in the absence of additional nuisance shifts. This is an expensive trusted-interface thought experiment, with no protected data or claim about a built device.
