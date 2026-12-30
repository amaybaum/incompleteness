# A · How much setting dependence could substitute for a remote response?

## Main result and interpretation

For the proposed table and **uniform observed setting pairs**, suppose a common pre-choice variable specifies a deterministic response for each setting pair. Charge p for its probability of specifying any cross-wing dependence. One can substitute a setting bias for p on the observed trials. With two private, conditionally independent setting coins, each outcome probability at least (1−b)/2 for every value of that variable, the exact minimum is

    p_min = max(0, (1−9b) / [16(1−b)(1+b)²])        (0 ≤ b < 1).

At p=0 each generator can retain a 4/9 probability floor on both outcomes. This is a sharp threshold. Looking only at the CHSH score would give b ≥ 1−√(15/16), far too weak. In fact the score-only threshold is attainable for a different box with the same CHSH. The full target also takes at least **0.00297195194020359 bits** of setting information without remote response under conditional independence, versus **0.00159259655807437 bits** with an arbitrary joint generator. Both lower endpoints are attainable to within 10⁻¹⁷ bits. These costs quantify a negative control. Forcing the four settings externally with the pre-choice ensemble held fixed destroys the setting-selection resource.

All these claims concern causal models for a stipulated test. The target is a prediction conditional on other premises. The matching examples supply the probabilities, shared variables, choice rule, response tables and any remote access. They derive no microscopic law, no spin state space, no contact dynamics and no physical mechanism limiting that access to the quantum set. In particular the examples tuned for observational no-signalling need not retain it in finer subensembles. A rule allowing all response tables also admits a PR box. Here the signs are the original physical outcomes. REUSE reverses Bob to use the positive CHSH convention.

## Definitions and reduction to a finite problem

Use signs ±1 for responses and order K=XY as 00,01,10,11 indexed 0..3. The desired winning products are s=(−,−,−,+). Put q_i=P(AB ≠ s_i | K=i), Q=Σq_i. The target gives

    q=(0,1/8,1/8,11/16),   Q=15/16,   δ=1−Q=1/16.

An unbiased table gives mass q_i/2 to each losing outcome and (1−q_i)/2 to each winner at i. The signed CHSH score is 4−2Q. Other frustrated sign patterns follow by relabelling. The bounds below for Q≤1 concern the entire unbiased table. I give an exact finite program and a separate counterexample for biased marginals.

Let λ include the pre-choice common causes and every random seed needed to specify a deterministic response table. Independent extra response coins can be sampled in advance. If a seed is shared with a choice mechanism, all choice conditions must be checked **after** conditioning on that seed. Fresh private choice seeds stay out of λ. A full deterministic prestate fixing K has H(K|prestate)=0. Charging that state instead assigns two bits even to an ordinary uniform independent trial. The intervention model needs a response-relevant variable with stable potential outcomes under each replacement of the choices. A conditional representation neglecting additional paths from the setting seeds into the responses need not have that meaning.

Write P_i(λ)=P(K=i|λ), D_i=4P_i. The pooled D has each entry 1. The remote flag R is 1 if either output changes for some counterfactual change of the other setting alone, and p=E R **before** observing K. The private generator condition is P(K|λ)=P(X|λ)P(Y|λ). It allows the conditional biases to depend on the same λ. Neither pooled independence X ⟂ Y nor local fresh randomness by itself implies K ⟂ λ.

Local deterministic products contain an even number of minus signs. They lose once or three times. Any singleton loss is implementable since changing that sign of s gives a factorizable matrix. A perfect remote response uses A=C, B=−C(−1)^(XY) with a shared fair C. Multiplication of both outputs by a common independent fair sign ensures the exact unbiased marginals without changing the costs.

**Reduction.** For a lower bound keep one loss of each local table and replace every remote table by a perfect one. This can only reduce each conditional loss to q'_i ≤ q_i. Conversely any such packing suffices for Q≤1. If Q'=Σq'_i < 1, mix it with a choice-independent local singleton mixture of weight θ=(Q−Q')/(1−Q'). Its required singleton proportions are [q−(1−θ)q']/θ, a probability vector when θ>0. Cases θ=0 or Q'=1 already match. Use an independent mixture flag with identical pooled setting laws. This preserves floors and reduces or preserves p and mutual information. Thus all the following packing optima are exact and use all trials.

For **any** desired 16 output probabilities, use one nonnegative weight w_ht per extremal choice law h and deterministic table t among 256. Minimize Σ w_ht R_t subject to

    Σ_{h,t} w_ht D_hi 1{t(i)=o} = P_target(o|i)     for every i,o.

Normalization follows by summation. For a joint floor D_i≥L, the four rows are D_hi=L+4(1−L)1{h=i}. For private product coins the corner h favors each of its two bits with probability (1+b)/2. Write H=(1+b)², M=1−b², L=(1−b)² for this case. The row D_hi equals H,M,L at Hamming distance 0,1,2. Both reductions are exact. A simplex decomposes into its vertices and a product of biased coins decomposes by independently mixing each bias between endpoints. Retain the decomposition index in λ. This refinement is legitimate for floors and p. It can raise mutual information, so it is **not** used for the information optimization.

### Independent choices and arbitrary no-signalling marginals

For a no-signalling table with Q≤1, the exact p under measurement independence is δ even with biased outputs. For each losing outcome at each i, assign its observed mass to the unique singleton local table losing there with that pair of outputs. After subtraction a signed no-signalling residual of mass δ is supported entirely on winners. Its signed marginal means obey a_x=s_xy b_y around a frustrated cycle and hence vanish. Every winning pair therefore has mass δ/2. This proves positivity and gives the decomposition. If every oriented CHSH inequality holds, a direct local gluing proof works. For fixed y, coupling A₀,A₁ conditional on B_y allows disagreement in the interval

    [ max(|a₀−a₁|, |E₀y−E₁y|)/2, 1−max(|a₀+a₁|, |E₀y+E₁y|)/2 ].

Here a_x are means. The endpoints follow by maximizing and minimizing the overlap of two Bernoulli events separately for each B_y. The intervals overlap by the CHSH inequalities and feasibility for each y. The common disagreement and fixed means specify the same pair law for A₀,A₁. Sample the two B's conditionally on that pair to glue a local table.

## Closed floor laws for every unbiased table with Q≤1

### Arbitrary joint generator

For 0<L≤1 require D_i≥L on all types. Then

    p_min = [1−Σ_i min(q_i/L, [q_i+3(1−L)]/[4−3L])]_+ .

To see this, allocate mass z_i to each singleton. Each contributes at least L z_i to q_i. After removing the common floor, a residual (1−L)z_i must go somewhere, and the other three settings can accept at most 3(1−L)/4. The unavoidable extra conditional loss is 4(1−L)[z_i−3/4]_+. These independent lower bounds are simultaneous. If all z_i≤3/4, route residuals to all settings except their own losing cell. The remote mass can route anywhere. Every singleton row passes the capacity cut and any two distinct local rows together can reach all four columns, so the fractional matching cuts suffice. If a row exceeds 3/4, first fill all three other columns with it and send the balance of all rows to that one column. Inverting the bounds gives the formula. L=0 permits fully determined settings.

For the target the active branch is p_min=[1−15/(16L)]_+. This gives optimal joint minimum probability 15/64 at p=0. Applying only this joint bound with L=(1−b)² misses the extra constraint from private conditional independence.

### Private product generators

Set r=(1−b)/(1+b) for 0≤b<1. For b>0 the pooled uniform law fixes each corner mass to 1/4 by invertibility of the binary symmetric channel on both bits. For b=0 any table can be randomly split among equivalent corners. Let x_hi be the local fraction at corner h assigned to the singleton losing i. Then

    Σ_i x_hi ≤ 1,    Σ_h D_hi x_hi / 4 ≤ q_i,    x_hi ≥ 0.

Minimize the unassigned fraction. Ordinary finite LP duality gives

    p_min = max_{y≥0} (Σ_h min(1,min_i y_i D_hi)/4 − Σ_i y_i q_i).

This has a closed solution. Write v_i=1/4−q_i/L. Then

    p_min = max(0,
                Σ_i max(v_i, r v_i),
                max_j [v_j + r Σ_{i adjacent to j} v_i + r² v_{opposite j}] ).

Indeed α_h=min(1,min_i y_i D_hi) lies in [0,1] with α_h≥r α_k for neighbours. For every such α, the smallest multipliers supporting it are y_i=α_{opposite i}/L. The antipodal row requires this much and the neighbour inequalities suffice for every other row since D_hi increases by 1/r per step toward i. The resulting minima recover α. The objective becomes Σ_i α_{opposite i}v_i. At a nonzero vertex each connected component of tight neighbour ratios must touch 1, otherwise scale that component up and down slightly. For 0<r<1 all coordinates are thus integer powers of r and lie between r² and 1 by the diameter of the square. A value r² forces the unique 1 at its antipode and r at both neighbours. Otherwise the values are 1 or r. All listed candidates are feasible. At r=1 all coordinates agree. The case b=1 again admits deterministic settings.

### Target, errors and matching witnesses

For the proposed table take y=(1/L,1/M,1/M,1/H) in the product dual. Its row minima are D_{h3}/H. This proves the opening formula as a lower bound. More generally allow each conditional output distribution to deviate in total variation by at most ε. The **exact robust minimum** for 0≤b≤1/9 is

    p_min(ε) = [(1−9b)/(16(1−b)H) − 4ε/M²]_+ .

Each loss rises by at most ε and Σy_i=4/M². To attain the positive branch set q'=q+ε in every cell, preserving unbiased marginals. At corner opposite i for i=0,1,2 assign fraction 4q'_i/L to singleton i. Reserve fraction 4p_min at h=11 for the perfect remote response. Assign every remaining fraction to singleton 3. Capacities hold since L≥64/81, ε≤1/64 on this branch and p_min≤1/16. The first three losses match directly and the fourth matches by equality in the weighted bound. When the bound reaches zero use the first ε giving zero. For b≥1/9 use b=1/9 with ε=0. The arbitrary joint floor result with errors is [1−(15/16+4ε)/L]_+, by the joint formula applied to q+ε up to its zero. The largest z_i remains below 3/4 on this branch. Thus absent setting dependence, ε=1/64 exactly erases the required remote component.

A score-only product argument uses P_i≥L/4 and gives Q≥(1−p)L. It is sharp when each of the four corners assigns fraction 1−p to its antipodal singleton and p to a perfect remote table. The resulting equal losses differ markedly from the stipulated q. This explains the failure of the aggregate bound here.

### A counterexample to dropping the marginal assumption

Use output bits and encode the pair as 2A+B. Mix a perfect unbiased PR table of weight 1/16 with the following local tuples, in setting order,

    t₁=(1,0,1,0) at 1/8,    t₂=(1,1,3,3) at 1/8,    t₃=(1,1,1,1) at 11/16.

This is no-signalling with precisely the same q. At b=1/9 the unbiased cost is zero while this table costs **99/3200**. Every setting has positive probability on every type. Checking the 16 local tables shows only these three can avoid forbidden outcomes everywhere. None can emit code 2 at settings 0,1,2, each of which needs it with probability 1/32. Therefore the remote mass must cover these three demands. Weight them by (a,1,1) with a=1/5. A remote row supplies at most max_h(aD_h0+D_h1+D_h2)=aH+2M=aM+H+L. Thus p≥(a+2)/(32(aH+2M))=99/3200.

An exact assignment uses remote tuple (2,2,2,1) at corner fractions (aw,w,w,0), w=(1/8)/(aH+2M). Place fraction 1/(2L) of t₁ at h=10 and the same fraction of t₂ at h=01. Fill the rest with t₃. Substituting the four corner weights recovers each of the sixteen cells. An earlier attempted counterexample with one local tuple losing at exactly one setting pair mixed with PR failed. The three zero losses then already enforce the sole singleton label even for the unbiased table. The stronger example above uses several loss locations.

## Minimum choice information

Keep the pooled uniform settings and an upper budget p on remote mass. Drop the floor for this optimization. Measure mutual information I(K, λ) over the **whole** variable used to declare conditional independence. The following numbers are in bits. Brackets are outward rational certificates for the full target. The comparison columns give the cheaper optimum for the CHSH score alone.

| p | joint, full | private product, full | joint, score | product, score |
|---|---|---|---|---|
| 0 | [0.00159259655807437, 0.00159259655807438] | [0.00297195194020359, 0.00297195194020360] | 0.000952793132 | 0.001454952782 |
| 1/32 | [0.00040920555079454, 0.00040920555079455] | [0.00075176687731829, 0.00075176687731830] | 0.000244159142 | 0.000369583908 |

At p≥1/16 both full minima vanish. At intermediate budgets the following variational characterization is exact. Mixing witnesses gives convex upper interpolation. Each certified dual point gives an affine lower bound valid for every budget. The four certified numbers do not depend on an unverified optimizer or a uniqueness assumption.

Represent the conditional distribution P of K by three moments x=E(2X−1), y=E(2Y−1), z=E[(2X−1)(2Y−1)]. For setting i with signs (s,t), D_i=1+s x+t y+st z. Use the simplex D_i≥0, or impose z=xy for product coins. Put J(P)=Σ P_i ln(4P_i), so that E J=I ln 2. For the product case J=φ(x)+φ(y) with φ(x)=[(1+x)ln(1+x)+(1−x)ln(1−x)]/2.

For arbitrary moment prices e₁,e₂,h and loss penalties γ_i≥0, define

    F(P)=J(P)+e₁x+e₂y+hz,
    U=min_{i,P} [F(P)+γ_i D_i],     W=min_P F(P).

Then U≥W. Any admissible model has

    I ln 2 ≥ (1−p)U+pW − Σ_i γ_i q_i .

This follows by conditioning on each response type, selecting one local loss and using the pooled zero moments. Taking the supremum gives equality by finite-dimensional convex separation. In detail, mix the moment, loss, remote-flag and J vectors of the four singleton types and the perfect remote type over their compact conditional laws. This convex hull is compact, with at most ten atoms needed by Carathéodory in dimension nine. Extend it upward in loss, remote and cost coordinates. Separate a point at zero pooled moments, q, p and cost strictly below the optimum. A feasible point at the same constraints forces the separating cost coefficient positive, so normalize it to 1. Upward extension forces the loss and remote coefficients nonnegative. Optimizing the remote coefficient τ≥0 in min(U,W+τ)−pτ gives τ=U−W. The packing reduction supplies exact q. For the symmetric target interchange of wings permits e₁=e₂=e and γ₁=γ₂. Since q₀=0, singleton 0 can instead be restricted to P₀=0.

### Reproducible certificates

The candidate support was labels 1,2,3,remote with masses m,m,1−2m−p,p, and moments

    (a,b,u), (b,a,u), (c,c,v), (d,d,w).

The letters here are optimization variables independent of the floor section. For products set u=ab, v=c², w=d². One can use numerical root fitting for the two loss equations, two independent pooled moment equations and equality of active local minima. For a joint law a penalized minimum is a Gibbs distribution proportional to exp(−e(s+t)−hst−4γ_i 1{cell=i}). For a product law solve the stationary equations using φ'=atanh. These numerical roots only propose candidates.

**Lower proof.** certify.py reads fixed rational approximations. In the joint case the gradient of the penalized objective at candidate P has components ln(4P_j)+1 plus the linear prices. Convexity gives a global lower bound by subtracting the gradient range from the value at P. For products the diagonal Hessian entries are at least 1 and the off-diagonal entry is h+stγ_i. The script checks absolute value below 1 on each tested type. Subtract twice the sum of the two absolute gradient components, bounding the full box including endpoints by continuity. The remote case uses zero penalty. The excluded singleton 0 must have P₀=0, so J≥ln(4/3)>1/4. Its penalized value is at least 1/4−2|e|−|h|. The least local lower bound still exceeds the remote lower bound. Every log is enclosed by the series for 2 atanh((x−1)/(x+1)) through degree 65 plus a geometric remainder, using only Fraction arithmetic.

**Upper proof.** Rounded rational candidates may miss the pooled moments or q. Give them total mass 1−10⁻²⁰. The script verifies for each setting that the missing joint losing probability lies between zero and its missing total probability. Fill each missing mass by local types with that setting fixed, selecting a singleton winning or losing there as needed. Each repair costs at most two bits and contributes no remote weight. Symmetrize the outputs with the fair sign. This exactly repairs the entire table. If strict freshness is desired, the repairs also admit product laws with both bits nondegenerate. The missing masses are positive, the three nonzero conditional losses strictly interior and the remaining one zero. Use four near-deterministic product corners and solve the nonsingular setting matrix for the four repair masses. Within corner i=1,2,3 vary the fraction assigned to singleton i, assigning the balance to another singleton among 1,2,3. At corner 0 assign singleton 1. At the deterministic limit the three remaining loss equations are diagonal with positive coefficients and interior solutions. By continuity this persists for small positive coin noise. No type loses at 00. The same two-bit upper bound holds.

**Score comparison.** Let t=Q/[4(1−p)] and use binary entropy h₂. At the budgets in the table, the score-only minima are

    (1−p)[2−h₂(t)−(1−t)log₂3],      (1−p)2[1−h₂(√t)].

For the joint case entropy is maximized at a specified singleton probability t by spreading the remaining mass equally. For products the minimizing pair of probabilities of the singleton's two bits is (√t,√t). One global proof prices the singleton probability uv at γ=ln((1−√t)/√t)/√t in nats. The sum of the two negative binary entropies plus γuv is strictly convex on the square since the diagonal curvatures are at least 4 and here 0≤γ<4. Its stationary point is the quoted pair. For both cases the nonnegative tangent price bounds the mean cost for any local mix, with remote rows having nonnegative cost and at least 1−p local mass. Equal mixing of the four rotated singleton solutions and uniform remote choices attains the bounds.

**An accounting loophole.** Coarsening λ to the response table alone can destroy conditional independence of the two coins. Any joint channel can be refined by drawing a common variable encoding the setting pair and then generating it deterministically on each wing. Charging only the unrefined response variable then recovers the cheaper joint information. With strict but unrestricted positive probabilities an analogous approximation uses nearly deterministic corners on full-support joint channels. The product lower bound applies to the variable for which factorization is actually required.

## Physical access, memory and attacks

For the exact target and the product floor the same witness gives two additional sharp resource bounds.

* Count the two indicators that the actual A or B would flip on replacing the other setting at fixed λ. Conditional on a remote table at least one own-setting value enables such a flip. Its probability is at least (1−b)/2. The mean sum of indicators is thus at least p_min(1−b)/2. At h=11 implement the winning product with A=C(−1)^X and B=−C(−1)^{X(1−Y)}. Only B flips and only at Y=0, attaining equality.
* Suppose all nonlocal influence is carried by a deterministic classical interactive transcript T given λ and local settings. Include silence, timing and all signalling channels. In a fixed protocol tree the first nonconstant transmission on a remote table must identify one binary setting since prior messages were fixed. Thus H(T|λ)≥p_min h₂((1−b)/2). Sending X on the remote branch above attains this conditional entropy. At full independence the entropy cost is 1/16 bit and sensitivity is 1/32 per trial. These are model-specific information and counterfactual costs. No conversion to energy, minimal graph speed or hidden transcript observability follows. Counting only manifest messages while using silence as a free symbol evades a naive message-count interpretation. The restrictive transcript premise need not hold for general microscopic models.

For sequential trials include the complete past in the pre-choice conditioning. The setting conditions must hold after this inclusion. At any private product floor with 0≤b<1 fix y=(1/L,1/M,1/M,1/H) as above, write D for the trial's conditional law times four, and score the observed trial by

    Z = 4 [1{K=11}/H − y_K 1{loss}] .

For a local table E[Z|past,λ]≤0 since y_i D_i≥D_3/H at every corner and hence on their mixtures. For a remote table this expectation is at most 1. No conditional uniform-setting assumption is needed for this inequality. Z lies in [−4/L,4/H]. For a fixed N and predeclared b, conditional Hoeffding bounds show that with probability ≥1−α,

    mean R ≥ mean Z − (4/L+4/H) √(ln(1/α)/(2N)) .

Apply the conditional bound to Z−R with R fixed at the pre-choice step. Adaptive hidden memory and intertrial contact are allowed. The aggregate target under uniform pooled settings has expected score exactly the untruncated product expression. A history known to the devices that predicts supposedly fresh choices invalidates the premise if the floor is checked only on pooled data. Choosing b or a stopping time after inspection needs separate simultaneous calibration. Discarding trials by setting or outcome alters the law under test. Missing outputs require an explicit complete scoring convention. Under pooled uniform settings all the earlier single-trial bounds also apply to a random trial with the history and time in λ, so the information being charged includes any predictability from the schedule.

**Joint-law analogue of the physical costs.** For the arbitrary joint floor use L/2 in place of (1−b)/2 in both physical bounds. The same conditional arguments apply since each single-bit probability is at least L/2. For 15/16≤L≤1 set z_i=q_i/L with residual remote mass p=1−Σ z_i. In the earlier residual routing proof assign all the remote residual to 11. This mass fits since p≤1/16. To see that the remaining local residuals fit, check the same matching cuts including a remote row that can reach only 11. For any singleton i other than 11, the combined mass z_i+p is at most 3/4. For 11 itself, the union with the remote row reaches every setting. These are all the extra cuts. Each remote type then has P(X=0)=P(Y=0)=L/2, attaining both bounds at once. For smaller L the required remote weight vanishes.

**A second distinction for serial data.** For a uniformly chosen trial T with history H_T and pooled uniform K, charging the full variable gives the chain rule

    I(K, (T,H_T,λ_T)) = I(K, (T,H_T)) + I(K, λ_T | T,H_T),

where I here denotes mutual information between the two indicated arguments. The certified lower bound on the left applies to the second term alone only after subtracting the first. For example, a known deterministic schedule balanced across time has the full two bits in the first term. With genuinely uniform fresh settings given the past, the first term is zero. If in addition they are independent of pre-choice response variables, no information trade is available.

The strongest physical caveat is intervention. If the same λ law is sampled under all four external replacements, response opportunities cannot be selected by the settings. Then the setting dependence tradeoffs collapse to the independent bound. Conversely if the observed runs use a common source biasing which settings occur, the full local mimic here remains possible despite uniform independent observed setting bits and private fresh coin draws. A physically justified shielding or independence premise must address exactly this conditioning. Neither access nor choice dependence explains why one particular response kernel should occur.
