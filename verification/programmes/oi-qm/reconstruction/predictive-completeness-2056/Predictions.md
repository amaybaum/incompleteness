# One advance record and five alternatives

Written arguments for #2056. All statements use one classical record R drawn before fresh independent uniform x,y. Keep all trials. Assume regular conditional laws almost everywhere and no-signalling (NS) **given R** unless stated otherwise. An independent private random seed may be absorbed into R. A quantum record means that every conditional law admits a bipartite quantum realization. State and measurements may depend on r. Where a common implementation is needed it is stated. These are hypotheses on laws, without an assumption that any observer can extract the label.

Write s = J−2I on five labels, 0≤t≤1. Flip Bob for the other ray. The full law is (1+ab t sᵢⱼ)/4. In a branch with Alice and Bob means α,β and products C the four probabilities are (1+aαᵢ+bβⱼ+abCᵢⱼ)/4. Denote by d and o the mean diagonal and mean other products, D=(1+d)/2 the diagonal agreement probability. Use

    S = (2J−5I)·C = 40o−15d,      L = (5J−13I)·C = 100o−40d.

Thus S=55t and L=140t on the ray. K counts |αᵢ|=1, p is the mass of K=5. G is mean success guessing Alice from R and x, optimized by taking the sign of each conditional mean. Thus 10G=5+E Σ|αᵢ|. Only the law of the chosen measurement is used. An equality of distributions for a different choice of source need not be information available on this source.

## The two reference endpoints

For a deterministic Alice list a with nonnegative sum m (reverse both sides if needed), choose Bob's best signs columnwise. The maximum L is Σ|5m−13aᵢ|, giving 60,36,60 for m=1,3,5. A fixed Alice list under conditional NS already makes the branch local, by sampling Bob's marginal for each label independently. Thus L≤60 locally, equivalently 5o−2d≤3. At t=3/7 mix common fair constant signs with weight 2/7 and a uniform signed list of sum ±1 opposed by its negative otherwise. In the latter d=−1 and o=1/5 by squaring the list sum. Reveal all lists. Local uniform noise with its lists revealed fills the lower interval.

For a quantum branch dilate binary contractions to reflections on a common larger space (blocks A,−A with both off-diagonals √(I−A²) on each wing), purify and set uᵢ=Aᵢψ, vᵢ=Bᵢψ, using real parts for products. H=(2J−5I)/5 is symmetric orthogonal. Then

    25−S = (5/2) Σⱼ ‖vⱼ−Σᵢ Hᵢⱼ uᵢ‖².

Also L≤65 by Cauchy since 5J−13I acts by 12 and −13 on the constant and perpendicular modes. Therefore t≤5/11 and 140t≤60p+65(1−p). This gives the entire quantum envelope p≤min(1,13−28t) for t≤5/11. A record distinguishing a mixture of the two endpoints attains the linear segment. Attainment at the upper end follows below. This envelope does not follow from the observed table alone.

## Rigidity and a sharp guessing rate

At 5/11 every quantum branch saturates S. Set M=ΣAᵢ/5. Equality gives Bᵢψ=(2M−Aᵢ)ψ and the inverse Aᵢψ=Σ Hᵢⱼ Bⱼψ. Use normal tensor-product states, allowing infinite dimension, with any purifying system on Bob's side. The Alice density ρ commutes with Aᵢ. Indeed for every bounded Alice X, move Aᵢ on the ket to its self-adjoint Bob mirror, commute it past X, and move it back on the bra. This gives tr ρXAᵢ=tr ρAᵢX. Squaring the Bob equation using commutation yields (2M−Aᵢ)²=I on the Alice support, since an Alice operator killing ψ vanishes there. Hence

    {M,Aᵢ}=2M²,       [M²,Aᵢ]=0.

Split the positive density eigenspaces, each finite-dimensional, further by M²=λI. The density is constant on each such block. Use normalized trace τ on each and weight by its probability, summing over the countably many nonzero blocks. This argument assumes normal tensor states and does not claim an arbitrary commuting-algebra extension.

* At λ=1, Σ(Aᵢ−M)²=5(I−M²) shows all Aᵢ=M. A definite sign there makes every sign definite, including Bob's.
* For 0<λ<1, Nᵢ=Aᵢ−M anticommutes with M and has square (1−λ)I. Both are invertible. Conjugating one by the other negates it, so each has trace zero, and τ(Aᵢ)=0.
* At λ=0, ΣAᵢ=0. For Pᵢ=(I+Aᵢ)/2 we have ΣPᵢ=(5/2)I. Any triple sums to at least I/2. Its ranges span the space, so its three normalized ranks total at least one. Thus the complementary pair has rank sum at most 3/2. Repeating with I−Pᵢ gives the opposite bound 1/2. Consequently the five means τ(Aᵢ) sum to zero and each singleton and each pair sum has modulus at most one. The smaller of the strictly positive and strictly negative groups has at most two members. So Σ|τ(Aᵢ)|≤2. Two certain signs here must be opposite.

For a definite sign on the whole conditional state every positive block has that same definite sign. Three definite signs exclude the last two cases, hence imply K=5 with all ten answers aligned. Exactly two exclude λ=1 as well. The branch value tr ρM² equals ΣCᵢⱼ/25 because the two averages act identically on ψ. Its population mean is 3/11. These facts prove

    K ∈ {0,1,2,5},     p ≤ 3/11,     P(K=2) ≤ 8/11,     E K ≤ 31/11.
    10G ≤ 5 + E(2+3λ) = 86/11,     G ≤ 43/55.

The latter uses convexity of absolute value when a block is hidden. It controls soft predictions too. The density and rank argument is a post-disclosure written proof. Bias.lean checks the rank-sum, sign, weighting and rational arithmetic implications only. Triples.md gives a separate proof for certainty under weaker score controls.

### Full witnesses and what the record reveals

Use an aligned fair common sign with probability 3/11. Otherwise choose two Alice labels, assign opposite scalar signs with fair orientation and give the three remaining labels coplanar trine reflections (unit Pauli X,Z combinations at angles 0,120,240 degrees). On a maximally entangled qubit pair Bob uses negative transposes. Thus d=−1 on this part, the scalar pair has product +1 across different labels, trine pairs +1/2, and cross pairs zero. Choose an unordered pair uniformly or include a preferred i and sample its partner uniformly. In the second construction an off-diagonal involving i averages 1/4. A pair avoiding i lies in the trine half the time, so also averages 1/4. Both constructions therefore give t=5/11, with fair marginals. Revealing branch, labels and orientation attains all four maxima above. The trine needs no assignment of three simultaneous scalar outcomes.

Keeping only the preferred Alice sign σ and forgetting the branch gives K=1 on every trial. Alice's other means are σ/11 and Bob's means are −5σ/11 at i and +5σ/11 elsewhere. The products stay unchanged because reversing both signs preserves them. Coarsening preserves quantum realizability by a direct sum. Forget everything for K=0. Exactly two on every trial is impossible. One can even maximize G without maximizing E K. In the nonaligned part choose a uniform two-set U and independently one uniform scalar position in U with sign + and one outside with sign −. Reveal U alone on this part. The scalar pair with orientation is uniform, so the aggregate products are unchanged. The means on that part are 1/2 inside and −1/3 outside, giving absolute sum two but K=0. This post-disclosure challenge distinguishes the two optimizations.

### How many named settings can be guaranteed?

For each named setting a preferred realization exists. Two guaranteed distinct settings on one joint quantum record are impossible. In every branch they would be aligned or opposite with Bob opposite on the zero block, giving cross-product +1 in either case, contradicting 5/11. The same obstruction holds for two alternative ensemble readings of **one unchanged state with the same measurements**. Each reading ensuring i decomposes the state into supports invariant under every Aⱼ by the mirror argument. On each support Aᵢ is scalar. Thus [Aᵢ,Aⱼ] has zero squared norm in the original state and vanishes on its Alice support. Two such i would yield simultaneous reducing sign subspaces. Projecting into them preserves the outcome table on average and supplies the impossible joint quantum record. This uses the same unconditional state, including expectations on operator products. Mere observed table agreement is weaker.

B's countercontrol shows why. Give two fair signs σ,τ agreement probability 6/11. Fix A₁=σ, A₂=τ. The first two correlation rows are products with Bob's means. If equal, Alice's last three means are σ/6 and Bob's are (0,0,5σ/6,5σ/6,5σ/6). In the last three rows use products 5/6 in columns 1,2 and zero elsewhere. If opposite, use remaining means zero on Alice, Bob means (−σ,−τ,0,0,0) and on remaining rows products zero in columns 1,2 and sᵢⱼ elsewhere. The probability formula verifies positivity, NS and the target after averaging. Either sign **alone** gives the preferred one-sign quantum law. The refinement cannot be quantum. Neither separate conditional quantum tables nor separate realizations imply a joint quantum description.

## No-signalling guessing

For K=5 the L score is at most 60. Otherwise its algebraic bound is 140. Therefore p≤q=min(1,7(1−t)/4). For guessing on each branch use

    140−L ≥ Σ |5−13δᵢⱼ| |αᵢ−sᵢⱼβⱼ| ≥ 16 Σ|αᵢ|.

The first inequality bounds the absolute difference of expectations by the expected absolute sign difference. For the second threshold both vectors at the same level z uniform in [0,1], keeping their signs if the magnitude exceeds z and zero otherwise. Expected absolute differences are unchanged, including opposite signs. For a ternary Alice vector u with k nonzeros and sum h, optimizing each Bob column over 0,±1 costs min(5k+3|uⱼ|,28−|5h−13uⱼ|). Sum over j and minimize over h=−k,−k+2,…,k. The six minima are 0,28,56,76,80,80. Thus L+160G≤220 after averaging. For t≥3/7 take the revealed local endpoint with weight q and use a fair perfect-product box C=s otherwise. This attains both p=q and G=(1+q)/2, including 21/22 and 43/44 at 5/11, 7/8 and 15/16 at one half. For t below the local endpoint reveal all local lists. Through t=1/2 a preferred setting i can be fixed under NS by using a fair sign σ there, Bob means tσsᵢⱼ, and other Alice means zero (use products ts on remaining rows). Positivity follows from 2t≤1. Under NS a branch with K≥4 is already local. Sample the only possibly uncertain Alice output first and sample Bob per setting from the corresponding conditional pair, using NS to preserve every other row with its fixed sign. Consequently the maximum mass of K≥4 is also q. This conclusion does not require Bob to be certain.

Unconditional fairness and no-signalling alone supply none of these record bounds. A single advance sign and a remote response depending on x can reach p=1 at the target, as in Access.md. That control violates conditional NS.
