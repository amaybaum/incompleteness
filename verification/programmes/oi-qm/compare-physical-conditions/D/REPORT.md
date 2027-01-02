# D · A strong-link test with no tomography assumption

**Goal link** — #1973 M2–M4. Given a recording contact in Main §3.2, can local readings certify its strong link without first assuming that local readings distinguish all states?

**Answer.** Under R1 and the stated affine product, measurement and conditioning rules, an exact R3 recording experiment leaves just **one** product-mixture prediction for the entire joint table. Comparing one additional joint entry with that prediction can certify R4 for this contact. A family of error bounds below makes this a finite diagnostic when the response ranges can be certified. No particular OI apparatus or actual violation is inferred.

## Competing routes and what each supplies

* [Chiribella, D'Ariano and Perinotti, Postulate 1](https://arxiv.org/pdf/1011.6451v3#page=11) ask for a pure extension of each state and reversible equivalence on a fixed purifying system. This does not exhibit the required R3 interaction on two like cells. Their local distinguishability axiom is a separate input. Deriving a contact by first finishing their reconstruction would transfer all its assumptions.
* [Müller and Masanes, Postulate 4 and Theorem 2](https://arxiv.org/pdf/1206.0630v4#page=10) use an interacting continuous reversible group for two direction bits with additional constraints on composition and directional encoding. A nonproduct transformation need not itself record the specified question. In particular a swap on like cells can transfer an input while changing the original response. This example tests the recording implication for a single operation, not their full axioms.
* [Navascués et al., §§3–4](https://arxiv.org/abs/1403.4621) give a correlation set strictly beyond quantum correlations with closure under classical operations. This warns against inferring a full theory from one score or a closure property. No claim here about information causality. Distinguish the set of product mixtures of allowed **cell states** from Bell-local models with arbitrary simultaneous response tables.

The baseline already has a two-correlation qubit example in the two-facts-2083 ACCOUNT and a proof in OIBridge/CellsLinksModel.lean. CellsLinks.lean defines StrongLink by the full table against the convex hull of products. The calculation here targets an arbitrary recording table and local calibration, including nonorthogonal questions. No priority claim.

## Exact reduction

Fix one R3 contact with ready state r for question P. Denote its perfectly recorded input endpoints by a₁,a₀ and the pointer question by Q. Use binary readings on separate cells, affine joint probabilities with the specified marginals, and product factorization. Put p = P(x) on the input. All statements below concern the state after the contact unless indicated.

1. Let m(x) be the probability of different P,Q answers. The contact and fixed ready preparation make m affine. R3 gives m(a₁)=m(a₀)=0. For every sharp x, its opposite x′ satisfies m(x)+m(x′)=0 by R1. Nonnegativity forces m(x)=0, and the same holds in the interior by convexity. Thus Q also has mean p. This step needs neither tomography nor a new assumption of repeatability.
2. The pointer states b₁,b₀ with Q equal to 1 and 0 respectively exist by R3. They are unique. A nonconstant affine effect attains either extreme only on the relative boundary. R1 makes every boundary point extreme, so an exposed face at either end cannot contain two points. The P endpoints are unique directly.
3. In a product component with local means s,t, disagreement is s(1−t)+(1−s)t. It vanishes only at (1,1) or (0,0). In a mixture giving m=0 it must vanish in every positive-weight component. Uniqueness fixes those products and the first marginal fixes their total weights to p and 1−p.
4. Therefore, for **any** two extra local binary readings E,F the only possible product-mixture value of their joint yes probability is

       J₀ = p E(a₁) F(b₁) + (1−p) E(a₀) F(b₀).

   For a sharp input x, one pair E,F with observed J ≠ J₀ certifies R4. Conversely if all entries agree, that very mixture reproduces the entire table. This proves an equivalence for that input and contact. A finite search with no discrepancy does not prove agreement for all readings.

**Test of hidden differences.** Conditioning on Q fixes the first endpoint and conditioning on P fixes the second, whenever the outcome has positive probability. Consequently all single margins and all cross entries involving P or Q match the displayed mixture. At an intermediate sharp input the inverse contact could separate the actual state from the mixture of the two actual endpoint outputs: the inverse recovers x versus the nontrivial mixture of a₁,a₀, distinguished by the R1 reading for x. This uses a *later* intervention, which does not certify R4. It illustrates why R6 cannot substitute for a test on the unprocessed joint table.

## A quantitative check using four setting pairs

For E let U = E − E(a₀) − [E(a₁)−E(a₀)]P. Define V analogously from F,Q,b₀,b₁. These are signed linear combinations of effects, not claimed physical questions. The score W is their joint bilinear expansion, computed from (E,F), (E,Q), (P,F), (P,Q) and their margins on identically prepared trials. Cross entries from step 4 give W = J−J₀ for perfect records. No such simplification is assumed with noise.

Suppose single-cell calibration valid on **all** allowed local states gives, for some k, α, β ≥ 0,

    U² ≤ k P(1−P) + α,        V² ≤ k Q(1−Q) + β.

Then every mixture of products satisfies

    2 |W| ≤ k m + α + β.

Indeed 2|uv| ≤ u²+v² on each product and s(1−s)+t(1−t) = m_product − (s−t)². Average over the same mixture. For given uncertainties use a lower bound on |W| and upper bounds on the entire right side. Count missing replies in those intervals. This test requires a common preparation independent of setting, complete local calibration including references, and consistent joint probabilities. A violation in an imperfect installation excludes that mixture description. It cannot prove that the installation meets exact R3.

For any positive slack, a finite k exists on compact cells: U vanishes on both P endpoints. On the compact set U² ≥ α > 0 the denominator P(1−P) is bounded away from zero if the set is nonempty. Repeat for V and use the larger bound. Thus at zero disagreement every nonzero residual can be separated with finite k and sufficiently small positive slack. This existence proof gives no experimental calibration procedure. Zero slack need not admit a finite k for arbitrary shapes.

**Sharp control.** In a Bloch disk with perpendicular binary axes Z and X take P=Q=(1+Z)/2 and E=F=(1+X)/2. Then k=1, α=β=0 work, and a product of two +X states saturates the inequality. The ideal quantum controlled flip with a blank in the Z basis and a +X input gives W=1/4 and m=0. The equal mixture of 00 and 11 gives W=0 and the same record statistics. Mixing the ideal entangled state with maximally mixed noise at visibility v yields W=v/4 and m=(1−v)/2, hence detection for v>1/2. The two-axis Bell-pair table itself has a Bell-local explanation: share two independent fair signs and output the requested one at each wing. The hidden sign assignments are outside the calibrated local disk. No Bell violation or microscopic source follows.

## Proof boundary

[Record.lean](Record.lean) uses Lean 4.33.0 and Std. The ordered-ring lemmas check the midpoint implication, product endpoint constraint, uniqueness of every competing finite mixture's diagnostic value and the one-sided quantitative bound for arbitrary finite weighted lists. Apply the latter also with U negated. In the uniqueness lemma the u field holds one component's joint diagnostic, whereas in the bound it holds its first residual. The endpoint conditions on that diagnostic are hypotheses. Convex geometry, conditioning, affine expansion, calibration, source comparisons and the quantum illustration are paper steps. No full representation theorem has been invoked to prove the test.

**Disposition.** The criterion is derived in the conditional R1/R3 setting. A physical supply of contacts, the calibration envelope and a positive measured discrepancy remain unresolved. Local tomography is unnecessary for this test. Proof of all permitted operations, or of the Bell limits, is a separate obligation.
