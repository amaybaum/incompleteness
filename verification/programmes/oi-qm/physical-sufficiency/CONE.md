# A retained symbol that predicts its entire causal future

**A × B · #2092 · #1973.** This is a conditional positive answer for a particular infinite classical world. It gives a physical description before choosing future tests. Once a site forms, even knowledge of its **complete causal past** gives no further information about the joint law of everything its signals can reach. Another experiment in the same law shows what a previously placed device can add. The result depends as much on the distribution of fresh matter as on the update.

## 1. A graph, one operation and no assigned receiver

Use two disjoint simple squares. Number a vertex by bits $(j,b,x)$ for component, side and within-side index. Two vertices are adjacent exactly if their components agree and their sides differ. At every integer site place a graph endomorphism S. At every tick replace each site by its own map composed with its left neighbor's map, neighbor acting first. There is no other rule. This extension was chosen after finding the [one-square obstruction](FORMATION.md#4-a-sharp-negative-result-about-reuse), with that limitation in view. It is a selected model. It has no special reader lookup, timing intervention or supplied measurement register.

A connected square must go to one component with the sides preserved or exchanged. Its four indices are otherwise unconstrained. Hence the 4,096 symbols have the form

$$
S(j,b,x)=(f(j),d,w(j,b,x)),\qquad d=b\oplus g\oplus rj .
$$

Call the site **formed** when its image is a single edge $E=(L,s_0,s_1)$ with endpoints $(L,d,s_d)$. This is rank two. Then $f=L$ is constant, the output index is $s_d$ and only the two bits g,r remain besides E. All $8\cdot4=32$ such maps occur. An endomorphism hits both sides, so future right multiplication can never change E. Left multiplication can send an edge to another edge but never separate its endpoints into different components. A formed site therefore stays formed and forces formation of the next site to its right in a single tick.

When neighboring sites are formed, the right site i updates by

$$
E_i'=E_i,\qquad r_i'=r_{i-1},\qquad
g_i'=g_i\oplus g_{i-1}\oplus r_i L_{i-1}.
$$

The last product is consequential. The earlier square law prevented all new external uses of its permanent image after one further tick. Here a permanent component choice can be read on repeated occasions. The two other endpoint bits are excluded. [Twin.lean](Twin.lean) checks the alphabet, edge dynamics, cone propagation and permanent exclusion for the deterministic law. The probabilities and information statements below are paper proofs.

## 2. Formation without a single finished initial site

For iid uniform symbols one initial edge map in the backward cone suffices. Thus the probability of still being unfinished at time t is at most $(127/128)^{t+1}$. The fraction is **32/4096 = 1/128** already formed. A preliminary count of 1/32 in the private planning note omitted the full within-side constraint and is withdrawn.

More strongly, choose iid uniform **rank-three** maps. None is formed. There are 448. A rank-three image lies in one square, with two vertices on one side and one on the other. Count two output components, four choices of phase pair, two choices of fixed side, two fixed vertex choices and 14 nonconstant assignments on the other side. Let $T_i$ denote first formation. Then

$$
\Pr(T_i>t)\le 2^{-t}.
$$

The product word at time t starts with the entire preceding word at i. Its farthest factor $X=S_{i-t}(0)$ occurs once, at the right end. Reveal all earlier factors first. A prefix already formed remains so. Otherwise the prefix has rank three, since it begins with a rank-three map and cannot increase rank. For the final product to retain rank three the prefix must be injective on the image triple of X. In each input square at most **one** of its sides can be mapped to two distinct vertices because one output side is a singleton. The doubled side of the independent triple is fair given its component by symmetry. Thus survival costs at least a factor two per step. The exact first-step survival is $2/7$ by direct counting. All fixed sites finish almost surely by countability. The same proof does not imply a common finishing time for an infinite lattice.

**Exact tail from independent review.** For $t\ge1$ the unfinished probability is in fact
$$
8(14^{-t}-28^{-t}).
$$
Call the component and doubled side of an image triple its type. A letter accepts a type if it separates the two input indices on that side. Its output type is uniform and independent of its acceptance set. Indeed input side flips, independently in each component, randomize which input sides can double without changing the image. The 14 equiprobable nonconstant assignments to a doubled output side give eight separating a prescribed eligible pair, and four separating both. Thus acceptance has probability $(1/2)(8/14)=2/7$ for one type and $(1/4)(4/14)=1/14$ for two from different components. Opposite sides of one component cannot both be accepted.

Number the letters starting at 0 and moving left. The word for time t lists the binary digit sums of $0,\ldots,2^t-1$ by recursive concatenation. Its consecutive pairs are exactly $j\to k$ with $0\le j<t$, $1\le k\le j+1$. Incrementing after a string of trailing ones gives this range, and placing the remaining ones above the first zero realizes every pair. A product survives at rank three precisely if every consecutive pair does. A surviving suffix has the whole image of its first letter. Hence letter j must accept all types at indices 1 through $j+1$. After the first constraint the survival weights for one and two distinct types seen are $(a,b)=(2/7,0)$. Each new independent type and next acceptance set update the weights to $(a/14,(a+b)/28)$. From one type, repetition costs $1/4$ and a different component costs $1/2$. From two types, only repetition of either works. Solving gives the displayed sum. The first three values are $2/7,3/98,1/392$. [Independent finite check](survival_check.py) through t=12.

A third useful ensemble is iid uniform over **all unfinished maps**. Here too every site forms almost surely. A consecutive pair of prescribed rank-three maps can have rank-two product. Disjoint pairs supply independent positive-probability trials. An edge once formed propagates a site per tick and stays fixed in place as well. This ensemble also permits a component acquired from elsewhere, as shown below. In a population consisting exclusively of rank-three maps the final component was already fixed locally at initialization. One should not count it as a newly acquired bit in that ensemble.

## 3. The cone theorem

Fix site 0 and time t. Its past cone contains the initial sites $-t,\ldots,0$ and their descendants feeding it. Its strict future cone is every site $0,\ldots,s$ at time $t+s$ for each $s\ge1$. The different shapes follow from one-way nearest-neighbor dependence. Condition on the entire past cone with positive probability and a formed present site. Nothing is assumed hidden *within* that past for the predictor. The future experiment itself cannot consult an unaccounted copy of the past. The histories include more information than a local reader necessarily has.

**Theorem.** For any of the three independent ensembles above the whole strict future has the same law for any two such pasts with the same $(E,r)$ at the present site. These four named bits are also necessary as a statistic of reachable pasts in the sense that distinct values give disjoint future laws. The full present S includes a fifth bit g, which is unnecessary for this passive strict future. If the present may also be read or used in a decision, keep g as well.

Here is the exact generator of the conditional law.

* The left edge of the growing cone keeps E at each step and takes a new independent fair pair $(g,r)$.
* Every new rightmost site keeps the original **r bit**, receives a new uniform edge E and a new fair g. These four fresh bits are independent of the left arrivals and of all earlier cone observations.
* Apply the displayed deterministic update to every interior point using the preceding row. Row one consists solely of the two boundary sites.

Consequently even a single next row reveals E on the left and r on the right. There are at most 16 strict-future laws, all reachable in the full iid model. Every row adds exactly six conditional bits of entropy after accounting for its past, regardless of its width. For the fixed receiving site alone the corresponding numbers are eight laws and two fresh bits per tick.

### Proof and exact role of the surroundings

The following two distributional tests on a fresh independent endomorphism X suffice.

1. For each formed F, $F\circ X$ has the same edge as F and a uniform pair of phase bits.
2. X maps any fixed **ordered** adjacent pair uniformly onto the 16 ordered adjacent pairs.

These are also necessary for this specified fair boundary law for arbitrary formed starting symbols by taking one step. They are not necessary for every possible form of predictive sufficiency. Any distribution invariant under both input and output graph automorphisms passes. Independent side interchanges on the two input components act transitively on the phase pairs. Output automorphisms act transitively on ordered edges. Conditioning an iid single-site uniform law on a rank set preserves these invariances.

Proceed in increasing s. At each step expose just the two new initial sites $-t-s$ and s outside the previously exposed interval. The new left boundary is a product with the far-left fresh symbol appearing **once and last**. The preceding product starts with the previous formed left site and so is formed with the same edge. Test 1 supplies the two independent bits, even conditional on all previously exposed initial material.

At the advancing right edge the fresh symbol at s occurs **once and first**. All remaining factors together form a map onto one edge because the suffix includes the preceding right boundary acting first. Every left multiplication of a formed map keeps its r bit: a constant phase offset on the one occupied component can change g but not the difference between the two input components. Test 2 sends the oriented endpoints independently of everything exposed to a uniform ordered edge. This yields the stated uniform E and g. The two fresh draws are independent and no interior point needs any other material. This proves the joint recursion by induction. Cylinder probabilities determine the entire infinite record. In particular measurement of correlations across sites, adaptive subsampling, arbitrary waiting and any common measurable processing cannot improve the prediction by retaining the earlier cone.

This argument works at a finite stopping cut if the selection of location and time, for each possible cut, uses only that cut's past. Conditioning on a scan of unused exterior material can bias the arrivals. A finite interval with formed endpoints also works with its **whole current block** retained, taking its two outward boundaries and its deterministic interior. Interior sites need not be formed.

### How strong is the allowed observer?

For the native autonomous law the theorem gives every later microscopic variable reachable by forward propagation from the cut. A reader using just some of these variables cannot outdo that comparison. Others may have their own initial records. Jointly conditioning on a previously established reference outside the past cone is an enlargement of the experiment. One must certify its joint initialization and possible return.

A stronger mathematical experiment lets a controller keep its own matched memory, inspect all newly reached cone states and replace some maps before the next step. Provided both outer boundary sites remain formed, no observations outside the growing cone are used and unexposed exteriors stay native, the product proof still works. At the left edge the incoming site has a fresh last factor. At the right edge the incoming exterior has a fresh first factor. Use the **current** boundary E and r after control. The two fresh laws must hold jointly conditional on the controller tape, cut selection and previous revelations. Equal marginals on the tape do not suffice. A tape containing the phase $g_X$ of the unused initial factor can be fair for both values of b in the bias example below even under uniform supply, and jointly with the next phase recover b. Interior updates can depend on all available records under a common policy. This handles construction and renewal from received material subject to the same restrictions. It does not provide a microscopic implementation of these arbitrary writes. Comparing active policies that can consult their own previous transcripts requires matching that policy memory as well. A hidden register that can be reported tomorrow is already part of the predictive problem.

The forbidden influence on within-side indices is stronger than statistical hiding. For equal present right states with site zero formed, vary all upstream maps keeping their component and side actions identical pointwise. These projected actions evolve autonomously. At the formed boundary internal indices are erased. Induction gives identical states on the entire right half-line at all times. Previously different indices may even persist next door as permanent endpoint choices. This conclusion needs no random supply. It fails for a higher-rank boundary or an added means of reading the excluded material.

## 4. Repeated causal use, even starting with no formed site

A passive observer's statistical knowledge of a bit differs from what that bit does inside the mechanism. On formed neighbors a physical product contains $r_i L_{i-1}$. If a permitted observer has the two successive right phases and the simultaneous incoming phase, then whenever $r_i=1$,

$$
L_{i-1}=g_i'\oplus g_i\oplus g_{i-1}.
$$

With iid unexplored supply a fresh gate is fair at a fixed receiving site, giving arbitrarily many enabled updates almost surely. A single-site observer without the incoming phase can instead see perfectly fair innovations. A joint probe can add just the missing bit. The algebra does not build such a probe. The following intervention-free example verifies a causal effect through **actual allowed starts**, including the difficulties of changing other records at the same time.

Write j for component, b for side and x for index. Under the uniform unfinished ensemble condition three consecutive initial maps as follows. Leave h fair, keep the exterior iid and use the same exterior in the two comparisons.

| Site | Map at tick zero | Rank |
|---|---|---:|
| −1 | $(j,b,x)\mapsto(h,b,x)$ | 4 |
| 0 | $(j,b,x)\mapsto(j,b,0)$ | 4 |
| 1 | $(j,b,x)\mapsto(0,b,bx)$ | 3 |

The probability of the specified two choices at a fixed triple is $2/4064^3$. At tick one site zero has newly acquired the permanent edge $(h,0,0)$, while the receiver at site one always has edge $(0,0,0)$. Both have zero g,r. Thus no initial role was completed. The conditional event is rare. In an infinite fresh line disjoint trials of this initial pattern occur almost surely. No engineered intervention or new global randomness occurs in subsequent updates.

**Failed shortcut.** In the first comparison I assumed that changing the acquired component alone upstream would keep all later sender phases matched. A coupled trajectory falsified this. The earlier site also keeps the changed output component and can transmit that difference again to the sender's next phase through the one-way coupling. The corrected test tracks both differences.

Let $D_t,F_t$ denote the XOR of the two histories' g bits at sites 0 and 1 respectively. At −1 the component remains h and that site's **phase functions** agree between histories. Its own component choice cannot enter its own phase update, and the left exterior is identical. At sites 0 and 1 the r bits are identical across histories. Write $r_t$ for the sender r at t and $u_t$ for the receiver r. Direct composition on the occupied component at −1 gives, for $t\ge1$,

$$
D_{t+1}=D_t\oplus r_t,\qquad
F_{t+1}=F_t\oplus D_t\oplus u_t,\qquad u_{t+1}=r_t.
$$

This remains true before −1 reaches rank two because its output component is already constant. Initially $D_1=F_1=r_1=u_1=0$. By the left-boundary test $r_t$ for $t\ge2$ are successive independent fair bits. Thus $D_t$ for $t\ge3$ are iid fair by triangular inversion. For $t\ge2$, $F_{t+1}=F_t\oplus D_{t-1}$.

Now demand **at that instant** identical complete receiver symbols, identical sender symbols except for L, and an enabled transfer. This is $F_t=D_t=0,\ u_t=1$. Equivalently $F_t=0,\ D_{t-1}=1,\ D_t=0$. For $t\ge5$ expose the three new D values from $t-2$ through t conditional on all earlier D. The first determines whether $F_t=0$, the remaining two determine the other conditions. Success probability is exactly $1/8$. Take disjoint triples to obtain infinitely many successes with probability one, since each next conditional failure probability is $7/8$. At each success **the next receiver states differ**. This is a repeatable use of one acquired distinction under common drives. It does not assert that the two cumulative histories of the receiver have always agreed, or that the receiver itself can detect both counterfactual histories.

The same fresh supply determines both the formation conditions and the incoming uncertainty. Repeated uses of this one coupled variable are not a sequence of independent preparations of the original source. The capacity to record effectively, the capacity to infer the stored bit from a marginal, and the ability to choose a preparation are distinct.

## 5. Where replacement fails

### An unfinished gate

Let P preserve component and side everywhere, preserving x on side zero and writing zero on side one. Let J interchange sides. Two initial pairs $(S_0,S_{-1})=(P,I)$ and $(J,J P)$ have the same site zero symbol P at tick one. At tick two the outputs are $P X$ and $P J P X$ respectively with X a fresh upstream map. The former depends on at least one within-side input index with probability $3072/4096$, the latter never does. This event is a question about the local physical table. Thus a complete local symbol before formation can fail to screen the past even in this same rule with the same full iid law.

### A single preview or bypass

For a formed zero site with $r=0$, the next phase is its g XOR the incoming g at −1. At a fresh cut a detector given the whole formed map, including its g, and that preview bit predicts perfectly where the whole formed map alone predicts fairly. If the detector retains only E,r, the unobserved local g may still mask the next phase even with a preview. For a direct comparison take t=0 and condition on that bit as part of the earlier experimental history. The current zero map stays the same. The new bit did not belong to its causal past. Equally, an already available log of a downstream neighbor's pre-contact state may remove the random mask on the right. Neither a new same-law receiver constructed entirely in the cone nor an arbitrarily long wait within the cone gives this advance knowledge. The stronger assertion quantifying over every possible pre-positioned detector fails for the smaller summary.

### Bias on the first step and accumulation over time

Perturb the uniform full-alphabet law at each site to $(1-\delta)U+\delta\,\delta_I$ for $0<\delta<1$. Use two initial maps at 0 and −1 both formed on the same fixed edge with r=0 and identical phase b, either both zero or both one. Their product is identical. At tick two the phase at site zero is $b\oplus g_X$, with X the new far-left map. Its probability gap between these two histories is $\delta$. Full support, independence, propagation speed, the rule and the reader all remain intact. Uniformity of the fresh inputs has mathematical content.

More generally suppose each conditional left and right boundary draw given everything exposed has TV defect at most $\epsilon_L,\epsilon_R$ from its ideal law in sequential revelation. A coupling that stays matched until first failure bounds the s-step error versus the ideal generator by $1-[(1-\epsilon_L)(1-\epsilon_R)]^s$. The gap between two real histories is at most twice this, capped at one. The bound includes all adaptive decisions subject to the same causal restrictions. Small one-step errors do not give a uniform infinite-time guarantee.

A sharp qualitative warning already occurs on the one-square phase factor, Rule 60. Start with independent bits of probability $p\ne1/2$, $0<p<1$, even arbitrarily close to fair. Compare histories with both initial bits at 0 and −1 equal to b. At tick one the retained bit is zero in both. In characteristic two,
$(I+\mathrm{shift})^{2^k}=I+\mathrm{shift}^{2^k}$. Thus site zero at times $2^k,\ k\ge1$, gives **independent** bits with probabilities p and $1-p$ in the two histories. Their empirical averages converge to different values almost surely. TV of the infinite records is one. A time-resolved observer using k samples and a threshold at one half has each error at most $p(1-p)/(k(p-1/2)^2)$ by Chebyshev, at the expense of a clock, a count and exponential waiting time in k. This last decoder is a proposed apparatus capability. The bare local law has not supplied it.

## 6. What is proved physically?

The proof specifies the material arriving at both boundaries. In a directed classical model one can get autonomous formation, irretrievable loss of some distinctions to downstream tests, predictable replacement of an entire history, and repeated gated influence of another stored bit. Removing spatial access, perturbing the arrival law and adding a previously built apparatus are different changes. In particular a bit can cause arbitrarily many real transitions without enabling better prediction from a smaller observer's past.

The example explains no privileged choice of an observer boundary, no ability to manufacture arbitrary operations, no heat sink or repair mechanism and no quantum state cone. Its causal and preparation conditions are additional model properties. The distinction between a pre-existing record and a record newly made within a certified region is essential to the conclusion.

[twin_check.py](twin_check.py) checks the finite counts in this note and compares 128 seeded pairs of histories over 48 updates. The infinite claims use the proofs above.

## 7. A sharp physical test on the supply

An independent derivation identifies a more general boundary condition. Regard the alphabet as any finite monoid of maps of a finite set. Use its minimum possible rank for formation, and let $\ker F$ mean the partition by equality of F's outputs. With a fresh iid letter X require

$$
\mathcal L(F X)\text{ depends only on }\operatorname{im}F,\qquad
\mathcal L(X F)\text{ depends only on }\ker F
\quad\text{at minimum rank}.
$$

These are two tests on **one draw**, with no prescribed uniform law. Right multiplication preserves a minimum image by inclusion and the rank bound. Left multiplication preserves the kernel by refinement and the same bound. In the two-boundary proof the prefix multiplying the new left letter therefore has the old image. The suffix applied before the new right letter has the old kernel. The displayed tests give exactly the conditional distributions needed for the recursion. The same first-row argument proves minimality of the pair (image, kernel). In the two-square case the kernel classes are defined by $b\oplus r j$, so this is exactly $(E,r)$. The earlier uniform boundary conditions give a particularly simple generator. The tests do not force a uniform letter distribution. For example mix the uniform alphabet with formed symbols having a fixed edge, a fair g and r zero. From that second population, FX keeps the output edge of F with fresh fair g and zero selector. XF has the selected fixed edge with fresh fair g and the selector of F. Both tests hold, including for a mixture with full support.

**Necessity for the two-square alphabet with iid full support.** Even if one retains the entire formed map, requiring replacement at time one forces both tests. For a fixed formed F, take initial site zero and its neighbor to be $(F U^{-1},U)$ for an arbitrary graph automorphism U. Their product is F. The next left child has law $\mathcal L(F U X)$, which must be the same for every U. Right multiplication by automorphisms is transitive on all rank-two maps with fixed image, since independent swaps of the two input sides choose either ordering on each component. For the right child use the alternative pair $(U,U^{-1} F)$. Its law is $\mathcal L(X U F)$, also independent of U. Left multiplication by automorphisms can send the ordered endpoints to any ordered edge, proving transitivity at fixed kernel. All these histories have positive probability by full support. The same proof works in another monoid if its permutation units have these two transitivity properties.

Thus **under these hypotheses, one-step tests on individual pieces of matter are equivalent to replacing a whole past for all later times**. They are linear constraints on the probabilities of fresh physical letters. They can hold without a universal support law, but the stated necessity argument requires the alternative histories. In particular, uniform rank-three preparation omits the identity. One cannot infer the full-support necessity argument merely from its positive sufficiency result.

For all three uniform populations in §2 every minimum-rank map can occur by tick one. First produce any pair giving rank two. Left multiplication of the site-zero letter and right multiplication of the farthest input by arbitrary automorphisms preserve the chosen ranks. These extreme factors occur only once, so at a fixed positive time this action is transitive on the 32 formed apex maps and preserves probabilities. Conditional on formation the 16 summaries are equiprobable, and the missing absolute side choice stays fair even after the whole passive strict future is seen.

### When no finished letters are supplied

For the two-square alphabet necessity also holds for a law positive on **all unfinished** letters, even requiring sufficiency only at first formation at tick one. For a fixed F write the two initial letters A,B with $AB=F$. The next children are $FBX$ and $XAF$ with independent fresh X's.

* To vary FB, let B preserve component, twist the two sides independently by input component and set the index to zero. Let A on indices zero undo these twists and implement F. Extend to index one by copying this action except for changing one output index to its twin. A has rank three and B has rank four. FB runs through all maps with the given image.
* For a prescribed C with $\ker C=\ker F$, choose rank-three B with F's side action landing in the component opposite to the image E of F. Let A collapse that component onto E preserving sides. On E prescribe A so $AF=C$, possible by kernel equality and adjacency. The two unused vertices can be filled in consistently with that side action and with at least three output vertices in total. Thus both letters are unfinished.

These reachable histories force both tests. This argument does not cover a supply restricted to rank three. Alternative tests for that support are left as a research lead.
