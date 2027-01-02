# C · Which sharp questions can a closed apparatus record?

**Verdict.** Even granting R1, one independent physical law can exclude R3. If the effective pair dynamics must respect a symmetry moving one question off its axis, there is a strictly positive error floor for that question. A separate asymmetric controller removes the immediate covariance premise. For a continuous symmetry, a finite reversible processor with the locality properties below still cannot implement an exact reversible record, even if the controller is spent. These are conditional obstructions. OI does not impose that symmetry or processor model.

Source for OI throughout: amaybaum/incompleteness, `0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc`, `papers/Main.md` lines 404–415, “State spaces from reversible records” and theorem, and §3.4 on the distinct instrument completion problem. [Initial predictions](FIRST.md) preceded the literature checks. The two arguments below are deductions for this setting, with no priority claim.

## 1. Two preparations of the same midpoint

Use Main's convex setting and R1. Write A for the first-cell question, a,b for its unique yes and no states and o for their midpoint. Let g,h be reversible single-cell transformations acting jointly as G on pairs, respecting products and marginals. Assume a deterministic affine pair process F commutes with G. Suppose x=ga lies outside {a,b}. Then y=gb is its antipode. Indeed R1 makes K centrally symmetric by reflection of its boundary and convexity. Its center is unique by boundedness and every affine automorphism fixes it. Thus x+y=a+b in affine coordinates. Write B=A∘g⁻¹, with unique endpoints x,y. Rotated scores below require only affine state evaluations.

**Claim.** F cannot simultaneously preserve A on every pair input and give a perfect binary record P on the second output for a,b with a common second input r.

For input s⊗r let M(s) be the probability that A and P disagree on the outputs. This is an affine joint event. Perfect recording and preservation give M(a)=M(b)=0, hence M(x)+M(y)=0. But B is certain yes on the first output for x⊗r by covariance and preservation on a⊗h⁻¹r. That marginal must equal x. Any positive-weight conditional first state given P must also be x, by uniqueness of the maximizer of B and the undisturbed average. Since 0<A(x)<1, each such branch has a positive chance of disagreement. Contradiction.

This proof uses neither R2, contact invertibility, local tomography, nor a symmetry-invariant pointer. It uses the ability to change the second input in the preservation clause. Checking only the working blank loses that step. If every allowed contact is covariant, R3 forces g to preserve each antipodal pair. On a connected symmetry group the action on every sharp state is then trivial by continuity, hence trivial on K.

### A quantitative test

For i=x,y put Bₓ=B, Bᵧ=1−B and let Dᵢ be the first-output loss of certainty 1−Bᵢ on input i⊗r. Define

$$
k_i=\min_{z\in K}\big[1-B_i(z)+\min(A(z),1-A(z))\big]>0.
$$

Compactness gives a minimum. The first term vanishes only at i, where the second is positive. On every pointer branch the wrong-answer probability is at least the inner minimum evaluated on its conditional state. Average over branches to get kᵢ≤M(i)+Dᵢ. Define rₐ,rᵦ as wrong-pointer probabilities at the original endpoints and dₐ,dᵦ as their first-question losses maximized over the two blanks r,h⁻¹r. Let cₓ,cᵧ bound the absolute discrepancies in Bᵢ between F and GFG⁻¹ on i⊗r. Using the union bound and midpoint equality yields

$$
k_x+k_y\le M(a)+M(b)+D_x+D_y
\le r_a+r_b+2(d_a+d_b)+c_x+c_y.
$$

Thus an asymmetric reference must produce a measurable covariance defect or leave errors. For a covariant processor with program p the c terms can each be bounded above by the maximal probability difference between p and its rotated version over the corresponding apparatus tests. If kinematics disallows those readings use the supremum over all affine [0,1] functionals. An invariant program gives c=0.

On a Euclidean ball with standard questions along unit vectors n,m, minimizing the two affine alternatives gives k=1−√((1+|n·m|)/2) for both endpoints. For perpendicular axes and exact covariance, a uniform bound on each readout and disturbance error must be at least k/3 ≈ 0.09763. If instead bounding the probability error of **every event** versus an ideal R3 contact, M(a),M(b),Dₓ,Dᵧ are each at most that bound (for D use the original endpoints and rotated blank by covariance). The floor is k/2 ≈ 0.14645. These are lower bounds, with no optimality assertion.

## 2. What if a reference breaks the symmetry?

Assume R1–R2, a connected group acting continuously by reversible transformations, and a fixed reversible processor U covariant on pair plus a finite-dimensional controller. All extra resources, including used references and retained waste, are in its initial product program p, independent of the unknown pair input. Suppose its pair marginal implements an exact contact F. Require that the contact and inverse extend locally to the controller, respecting pair marginals and taking independent products to independent products, including any hidden coordinates. Also require linear unnormalized conditioning on a cell reading with the remaining group retained. These locality and conditioning properties are explicit here to avoid inferring equality of hidden states from joint readings. Use the analogous assumptions for conjugate contacts. Inverting maps in the proof is mathematical, with no laboratory ability to run them backwards assumed.

**Finite-program obstruction.** If F is an R3 recorder for A, no such implementation exists when the connected action moves a.

1. **A common fixed input.** For the first endpoint a, R2 identifies the whole face A=1 with a⊗K. F preserves it onto itself since its inverse preserves A too. Thus the induced affine automorphism of K fixes o. Likewise on b⊗K, so F fixes O=o⊗o. Covariance gives programs pₜ for the conjugates Fₜ=GₜFGₜ⁻¹. Each fixes O.
2. **Residual program.** Fix t. Apply the local inverse Fₜ⁻¹ after U. For every sharp product z=u⊗v the resulting state is z⊗qᵤᵥ by R2 twice. For fixed v compare the decompositions of o⊗v from u,u′ and w,w′ where w is any sharp state off that axis. Conditioning on the u question and retaining the controller gives qᵤᵥ=λq𝓌ᵥ+(1−λ)q𝓌′ᵥ with λ strictly between zero and one. The opposite outcome swaps the coefficients. Hence the difference between qᵤᵥ and qᵤ′ᵥ is a strict contraction of the w difference in any norm. Interchanging the axes forces both differences to vanish. Their averages coincide. Such a w exists by R1. Repeating on the second cell proves independence of both u and v. Undoing the inverse gives U(z⊗pₜ)=Fₜ(z)⊗qₜ, also for O by mixing. No constancy across t is assumed.
3. **Recovery and finite spectrum.** The linear map R taking q to the controller marginal of U⁻¹(O⊗q) obeys R(qₜ)=pₜ. For a fixed sharp product z and any linear functional L on the pair consider the linear map on the span of programs defined by p↦(L⊗id)U(z⊗p) followed by R. For this contraction either assume the ordinary injective linear embedding of the product tensor space **or simply restrict L to a first-cell reading** and use unnormalized conditioning and discard. The latter suffices. Each pₜ is a nonzero eigenvector with eigenvalue L(Fₜ(z)). A finite matrix has only finitely many distinct eigenvalues. A continuous function on a connected group with that range is constant.
4. In particular, the original first question has identical values under all conjugates on sharp products. Apply this to the inverse group element to obtain preservation of B on x⊗r,y⊗r by F. The midpoint contradiction applies.

This charges even a consumed asymmetric program. The argument does not rule out growing reference families, stochastic success branches, disconnected programming or a processor lacking the stated inverse and locality. It does not require a tensor expansion of every pair state. Compare [Miyadera and Takakura, §3.2, Theorem 3.7](https://arxiv.org/pdf/2205.08940#page=12) on distinguishability of programs for distinct reversible dynamics in their GPT setting. Here one fixed product center, sharp-product probes and first-cell conditioning suffice. No distinguishability theorem is assumed.

## 3. Checks, physical scope and repair

- [Loveridge and Busch, §4, theorem and Eqs. (28)–(30), §4.2, §5](https://arxiv.org/pdf/1012.4362#page=4) treat a discrete sharp quantum observable and bounded additive conserved generators in the displayed theorem. Accuracy plus either repeatability or the Yanase condition implies commutation with the system charge. For a qubit, preserving the question fixes both eigenstates. R3 thus invokes the repeatability side even with a pointer that breaks the symmetry. The paper's approximate bounds have their own hypotheses. Section 1 above uses conditional probabilities instead of importing a quantum noise measure.
- **Positive and negative controls.** For like qubits with charge Z on each, controlled-Z commutes with Z⊗I+I⊗Z, preserves Z on every pair and records Z on a |+⟩ blank read in X. Preparing and reading X require a phase standard if those steps too must be symmetric. This is an exact contact witness for one axis, not a fully closed preparation/readout cycle. Replacing the control basis by X records X but breaks conservation. SWAP conserves and transfers X perfectly, destroying first-cell preservation. Identity conserves and preserves but gives a constant pointer. Direct matrix tests gave respectively 0, 2, 0, 0 for the operator norm of the charge commutator. The X-preservation defects measured by commutators with the first X projector were 1, 0, 1, 0.
- **Stress test.** For diagonal unitaries diag(1,exp(iπj/20),exp(iπl/23),−1), j=0…19, l=0…22, take n=(sin α,0,cos α), m=(0,sin α,cos α), α=πs/20, s=1…9, the same blank and X pointer. With projectors (I±n·σ)/2 and similarly for m, evaluate disagreement as the sum of the two crossed joint probabilities. In 4,140 cases the two averaged disagreements agreed within 10⁻¹² and the minimum of mean M plus mean D minus k was 0.0122549352. This samples commuting gates and does not certify tightness.
- [Woods, Silva and Oppenheim, §IV D, Result 4 and Eqs. (19)–(20)](https://arxiv.org/pdf/1607.04591#page=9), [§VII, Definition 1](https://arxiv.org/pdf/1607.04591#page=12) and §X C use a prepared coherent clock and a designed interaction. They bound reduced system error outside the pulse window and clock marginal disturbance after a period. A time-independent interacting Hamiltonian conserves itself. That does **not** imply conservation of a selected sum of free local charges. The target coupling and clock state are supplied. For ideal event probabilities, a trace-norm bound ε costs at most ε/2 per event. If the actual read time falls outside the valid post-pulse interval with probability p, charge up to p additional error, assuming the conditional guarantee on good runs. A small returned marginal alone gives no exact independent reusable controller.
- **Discard and reset.** Use one normalized affine experiment, including misses and timeouts. Give a failure a fixed fallback binary answer and retain a first output, or specify replacements. Each unconditional loss is bounded above by (1−f) times accepted loss plus f with input-specific failure probability f. Renormalizing successes can destroy midpoint equality. Charge new blanks, branch records, reference alignment, timing, waste storage and any reconditioning in the next program. Including coherent repair in U does not defeat §2 when its hypotheses hold. Asymmetric external resets, unbounded reference size or switching to a relational encoded question change the premise or the target.

**Implication.** The transferable result is a test excluding proposed mechanisms, conditional on an independently motivated symmetry and on R1. Neither source derives R3 or the operational instrument algebra. A candidate must identify which symmetry survives at the cell level, exhibit the working reference and full contact, or state a weaker approximate target with a separate stability argument for the reconstruction.

[Lean](Apparatus.lean) checks the weighted branch aggregation, the general inequality from its scalar premises and the exact conditional contradiction. It does not formalize the GPT premises, the program argument, or the quantum examples. Ran `lean/bin/lean -j1 work/C/Apparatus.lean` successfully. All three printed theorems depend on no axioms.

## M1–M5 decision

| Target | What C establishes |
|---|---|
| M1 physical measurement | A necessary performance test and a single-axis interaction. The latter requires a supplied sharp blank and reading. |
| M2 operational qubit | R1 plus an independently imposed moving symmetry obstructs universal R3 under the stated implementation models. No derivation of R1 or of a qubit. |
| M3 universal reconstruction and composition | The obstruction already holds on product probes. Passing them does not verify a reversible extension on spectators or universal composition. |
| M4 conditions and inclusion | Inclusion of a physical mechanism in the R3 class requires both nondisturbance and a record. SWAP and identity separate these. No independence claim for the other R hypotheses. |
| M5 classical emergence and departures | A preferred record axis can survive. Classical emergence does not follow. The error floor diagnoses violation of the apparatus assumptions if crossed, with no predicted departure from quantum theory. |

## Reproduce the numerical checks

Python with NumPy. The matrices are in the computational basis.

```python
import math
import numpy as np
I = np.eye(2, dtype=complex)
X = np.array([[0,1],[1,0]])
Z = np.diag([1.,-1.])
Y = -1j*Z@X
T = np.kron
def P(A):
    return (I+A)/2
H = T(Z,I)+T(I,Z)
cz = T(P(Z),I)+T(P(-Z),Z)
cx = T(P(X),I)+T(P(-X),Z)
swap = np.eye(4)[[0,2,1,3]]
for u in [cz,cx,swap,np.eye(4)]:
    print([np.linalg.norm(u@v-v@u,ord=2) for v in [H,T(P(X),I)]])
    for A in [Z,X]:
        print([np.trace(T(I,P(i*X))@u@T(P(i*A),P(X))@u.conj().T).real
               for i in [1,-1]])
worst, count = 1, 0
for theta in np.arange(20)*math.pi/20:
    for phi in np.arange(23)*math.pi/23:
        U = np.diag([1,np.exp(1j*theta),np.exp(1j*phi),-1])
        for alpha in np.arange(1,10)*math.pi/20:
            A = math.cos(alpha)*Z+math.sin(alpha)*X
            B = math.cos(alpha)*Z+math.sin(alpha)*Y
            M = T(P(A),P(-X))+T(P(-A),P(X))
            k = 1-math.sqrt((1+math.cos(alpha)**2)/2)
            def avg(Q):
                return sum(np.trace(M@U@T(P(i*Q),P(X))@U.conj().T).real
                           for i in [1,-1])/2
            D = sum(np.trace(T(P(-i*B),I)@U@T(P(i*B),P(X))@U.conj().T).real
                    for i in [1,-1])/2
            assert abs(avg(A)-avg(B)) < 1e-12
            worst = min(worst,avg(A)+D-k)
            count += 1
print(count,worst)
```
