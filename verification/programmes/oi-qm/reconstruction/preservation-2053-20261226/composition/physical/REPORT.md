# #868 | An isolated reference and a delayed receiver

Option B, physical breadth. 26 December 2026. The conclusion concerns the specified models. It changes no premise or status.

**Main finding.** The rounded rule N1 in three dimensions sends a small but exact signal from one site to a diagonal neighbour four ticks later, even in a completely random uniform world. For binary cells the later value disagrees with the earlier one with probability 33011/65536. For L the corresponding probability is 1/2. No tuning or supplied contact is involved in that single signal.

Two successive signals exist in the receiver's two physical state entries. An analyst who reads both can distinguish the reviewed even and odd mixtures, including with an independent fixed even companion. **No scalar in the law can perform the last comparison between sectors.** Equally, the law has not supplied the sorting of starts into those two mixtures. It would be a mistake to credit the comparison as a native experiment or the missing comparison as a restriction on contacts alone.

## 1. Domain checked before the comparison

The handover's rounds/3-negativity/coord/RULECHECK.md checks the two formulae. Its E3/PROOFS.md S0 gives the colour argument. For the memory conventions use rounds/1-memory-2027/coord/TEST.md together with CORRECTION-1.md. The earlier floor(S/3) experiments concern a different function. The selected L and candidate N1 remain conditional models.

At each integer site of the cubic lattice take two entries x(t−1), x(t). Initially t=0. The same law applies everywhere. If S is the sum over the six axis neighbours at t in representatives 0 to q−1, then

    x_i(t+1) = f(S) − x_i(t−1) mod q
    L     f(S) = S
    N1    f(S) = floor((S+1)/3).

Use q=2 then 3. All cones are finite, with no torus returns. Each argument of a scalar at (i,t) has the same colour sum(i)+t modulo 2 as that scalar. By induction, either law carries the two sets of entries independently as functions. Statistical independence is a separate matter. This proof uses a bipartite graph, no current centre and no outside switches, writing, logic or timing connecting the colours. It works at every size and finite time. A single physical site holds one entry from each colour. Having that pair is different from being able to act on a function of both. A multidimensional code might retain information in correlations. The argument alone does not decide what counts as an observer reading such a code.

On both initial slices use uniform independent symbols, independent symbols with 0 favoured at 2/3, or an equiprobable common H=0,1 with independent draws conditional on H favouring H at 2/3. Split the remainder equally. All three give every finite assignment positive probability. Each update is a bijection of slice pairs with local inverse, since the previous centre is the same f(S) minus the next centre. Thus **every finite assignment at every later slice pair still has positive probability**. Extend an assignment to a whole pair, invert, and prescribe only the finite part of its initial past needed to reproduce that assignment. For uniform inputs the later slice pair is itself independent uniform. On a sufficiently large even torus the update permutes a finite uniform set. Every desired finite joint law agrees with that on the infinite lattice when all initial cones embed without overlap from rounding the boundary. Neither proof grants a physical inverse operation.

## 2. First discriminator, a correlated reference

Consider a purported binary answer in two local contexts compared with one calibrated reference setting. Allow deterministic dynamics with any finite memories, local random seeds, settings, success indicators and retained notes. Randomisation can be included in the local state. Put the cut at a **fixed** choice-time pair. Assume disjoint finite deciding patches on this pair for the two completed local transcripts, including their flags and all edits before the two records are fixed. Conservatively take the complete causal past of each up to the cut. Exclude later alteration of what is compared. These conditions are stronger than just forbidding one setting from signalling to the other apparatus.

For a local context a and a fixed opposite setting r, write L_a and R_r for nonempty sets of local patch assignments meeting each setting and its own success condition. Their product has full support by section 1. On this product, perfect agreement requires

    left(l) = right(u)   for every l in L_a and u in R_r.

Fix u, then l. Both functions are constant on those sets. The same R_r for both contexts forces the same constant. This excludes **nonconstant perfect matching** in this class even if a local success rule is allowed. Any positive-probability mismatched inputs survive. No assumption of independent settings is needed for this particular exclusion. To use matching in a contextuality argument, independence on the common hidden ensemble would still be needed. Missing settings, missing flags, different calibrations or an editable record cannot supply that argument.

Distinguish three geometries.

* If initial cones are disjoint, product starts give independent local transcripts. With common H, independence holds conditional on H only. The common cause has full conditional support and cannot by itself give perfect nonconstant matching.
* If the deciding patches are disjoint at the later cut, their initial cones may overlap. The full-support argument still applies on that cut to unfiltered starts. In the uniform case there is even independence on that pair. In the biased or shared cases it is generally only support that follows.
* If the patches overlap in K, fix K. With local settings and successes, the same product argument applies to the private remainders at each supported K. Any exactly matching answer must then be a function of the common data on each jointly supported setting pair. Comparing contexts additionally needs the same supported K and the same reference procedure. It can vary with K. No bound on the residual correlation follows just from absence of signalling.

A joint herald, a chosen experimental start, a variable trigger selected from earlier records, or a supplied exact copy may remove the product support. A herald retained as an ordinary local flag on a disjoint patch is already covered. A historical condition external to those flags need not be. With an exceptional binary copy source, equal nonconstant data are immediate at two distant places. With a known previous receiver zero, a common bit entering one neighbour and other neighbours summing to zero in L or one in N1, the next receiver copies it for q=2,3. Both the exact copying source and these known surroundings are additional resources. This case is distinct from an **independent** companion in Theorem F.

[The overlap control](HISTORY.md) gives explicit N1 starts for both alphabets, private settings and later uses of the records. They have positive, very small probability. A family of other starts provably disagrees. Only externally sorted trials supply the stated guarantee. The nine-observable assignment test is therefore not licensed by this comparison. Other isolated arrangements with common data remain open.

## 3. A diagonal signal without sorting the surroundings

Put O=(0,0,0), I=(1,0,0), J=(0,1,0), R=I+J. Seek the joint law of A=x_O(0) and B=x_R(4) with independent uniform starts. At the intermediate pair X=x(1), Y=x(2) all entries are independent uniform, **before** conditioning on A. The common neighbours of O,R are exactly I,J. The common neighbours of I,J are exactly O,R.

Let S_O be the sum of the four private X neighbours of O. Let S_I,S_J be the sums of the four private Y neighbours of I and J respectively. Let S_R be the sum of the four private neighbours of R on slice 3. Then, with each derived symbol reduced modulo q,

    A   = f(S_O + X_I + X_J) − Y_O
    Z_I = f(S_I + Y_O + Y_R) − X_I
    Z_J = f(S_J + Y_O + Y_R) − X_J
    B   = f(S_R + Z_I + Z_J) − Y_R.

These formulae give an exact count with only 20 independent symbols. The four named X,Y entries and the three first groups of four private values are disjoint. For each of the remaining four sites v at R, x_v(3) is a shift of −X_v conditional on all Y. Those X_v are independent of everything already used. The four shifted symbols are therefore jointly uniform and independent of the first 16, although the shifts themselves may overlap. This is why one may sum over four private groups. Enclosing the local region or keeping a one-sided observation point leaves this calculation unchanged when there are no additional actions or conditions.

### Binary proof

Write h(b)=(−1)^b and g(w)=h(f(sum w)) on six independent bits. Write c0 for its mean and c2 for the average of g(w)h(w_1)h(w_2). Complement symmetry g(1−w)=g(w) kills the single-bit terms. The conditional mean of g with two bits b,d fixed is therefore c0+c2 h(b)h(d). In N1, 14 of 64 words have g=+1, those of weights 0,1,5,6. Their pair signs sum to 2(1+4−2)=6. Hence c0=−9/16 and c2=3/16. For L both are zero.

Let P=h(X_I)h(X_J), Q=h(Y_O)h(Y_R). Let G_I and G_J denote the signs of the neighbour functions on Y at I,J. After averaging the O,R private groups the desired expectation is

    E[ Q (c0+c2 P) (c0+c2 P G_I G_J) ].

P is independent and fair on ±1. Q is fair too. This leaves c2² E[Q G_I G_J]. Conditional on Y_O,Y_R the two remaining private groups are independent, each giving mean c0+c2 Q. The result is

    d = E[h(A)h(B)] = 2 c0 c2³ = −243/32768 in N1, zero in L.

Both A and B are fair. Consequently B agrees with A with probability (1+d)/2 given either A. A single external bit inversion predicts A with probability 33011/65536 in N1. Neither the prediction nor its evaluation is presumed available to a cell. There must be some fixed surroundings in which varying just the initial A changes B. Otherwise this product source would give zero correlation. It is not evidence for an ability to impose the variation.

### Independent arithmetic route within this work

[receiver.py](receiver.py) sums multiplicities of the four private groups directly, without using the sign identity to obtain the channel. `receiver.log` gives all counts. Rows are source values and columns are receiver values. The binary N1 joint counts out of 2^20 are

    260200  264088
    264088  260200

For ternary N1 the conditional probability matrix, with common denominator 14348907, is

    4785425  4735145  4828337
    4735145  4878617  4735145
    4828337  4735145  4785425

L gives uniform rows for q=2 and q=3. This null result concerns that one channel. It says nothing against other readings or known initial fields. The computation and algebra here have one author. Independent reproduction is still required.

## 4. From the signal to the parity comparison

Let the target be (x_O(−1),x_O(0)) and the receiver pair (x_R(3),x_R(4)). Time translation by one tick gives exactly the same channel for the earlier entries. The two channels use opposite sectors, disjoint on the initial slices. With uniform independent starts the pairs (earlier source, earlier output) and (later source, later output) are independent. **Given the two source values**, the receiver law is the product of the corresponding two conditional rows. This uses the unconditional joint count above and conditioning afterwards. Assuming that the intermediate slices stayed independent uniform after sorting the target would be incorrect.

Externally class the four binary starts as U, the uniform mixture on 00 and 11, and V, the uniform mixture on 01 and 10. Both occur with probability 1/2 before sorting. The same initial law for all unused entries is essential. For either hypothesis, put a reference at a translate by (0,0,64), give it the same fixed procedure U, and use the translated receiver. The disjoint initial pasts make the reference independent, including for unlike classes. With a uniform unsorted reference use the same translation. These are analyst-defined subensembles. No native choice or success flag is assumed.

| Event | U probability | V probability | Status |
|---|---:|---:|---|
| One binary receiver entry is 0 | 1/2 | 1/2 | Physical scalar |
| Two entries of that receiver agree | (1+d²)/2 | (1−d²)/2 | Joint reading required |
| Two coordinate sums modulo 2, formed from the two receivers, agree | (1+d⁴)/2 | (1−d⁴)/2 | Joint reading and fixed U companion required |
| Same sum test with unsorted uniform companion | 1/2 | 1/2 | Null control |
| Coordinate sums agree using the source entries directly and a U companion | 1 | 0 | Supplied joint test |

Indeed the two conditional signs have means d times their source signs. Multiply them, using conditional independence. The independent U reference contributes a further d² for the third row. Equality means positive product. In either hypothesis the full two-entry law has uniform marginals with equal mass on each word of a given parity, so these probabilities specify the full distribution. Identical input laws always give identical rows. For q=3 the same direct computation checks the labelled control of uniform pairs (a,a) against (a,a+1) with an independent diagonal companion. It uses ordinary external sums only, without claiming a general one-companion theorem.

The binary gap for the local pair is 59049/1073741824. With the two noisy receivers and the fixed companion the gap is 3486784401/1152921504606846976. **Each gap is nonzero, but neither is a single native outcome.** The first read needed is access to both incoming values as a single decision, or to both through a common store. In the companion case two separated receiver pairs must also be brought into a common comparison. Reading both entries of a site and using their equality to actuate a latch would suffice for the first. For the second, comparing the two parities after transport or forming both sums and comparing them would suffice. The two-colour proof forbids a scalar descendant of both sectors in either law. A mathematical event on a decoded tuple, the integral state of a site, an external instruction to overwrite it, and a conditional act by a subsystem are different capabilities.

### Physical reach and the limit of the result

The receiver entries are present together at tick 4. Each value is retained for the following tick as the previous entry and can affect a neighbouring update immediately. For a change 0 to 1 of a single input, holding the other inputs fixed, N1 changes that update for sums of the other five equal to 1 or 4 in the binary case, and congruent to 1 modulo 3 in the ternary case. Unconditioned uniform frequencies are 5/16 and 1/3. L always changes it. This is sensitivity of a receiving site, **not** the probability of a successful end-to-end read. In the unconditioned uniform world that next neighbour also has an independent previous value which masks the signal of any one present input. No sustained store, independent actuator, feedback, retiming, reset, editing protection or complete decoder follows. The earliest scalar continues to affect the law even once the full pair has ceased to be the receiver's state. No claim is made that its information has disappeared from the world.

The entire two-entry comparison needs 129 initial entries on slice 0 and 63 on slice −1 per copy. Geometry and costs are in [CHECKS.md](CHECKS.md). The selected and candidate rules thus differ on a specific native information channel. The separation by joint reading is conditional on extra access. The remaining physical question is whether an observer whose operations are defined entirely inside the law can prepare the classes and use their relational information. No contextuality or quantum restriction follows.

## 5. Selection and source checks

At a fixed target and tick, if one event selecting a preparation is determined by a single sector, the opposite entry still has full support for every allowed baseline. This follows from full finite support on the joint slice pair or by conditioning on H. More generally, selecting one event per sector and requiring both gives rectangular support for the target entries. Neither procedure selects precisely U or V, whose supports are nonrectangular. This applies to fixed finite events. Changing the designated site, time, sector or mixing labels by an outside decision requires a fresh audit. For independent initial sectors, even after a fixed separate selection in each, each sector evolves separately. No exact source of the reviewed preparations from such a criterion was found.

With uniform starts, any event confined to one sector has equal law in U and V, including an entire finite history of one sector under the same background and fixed reference. Its target marginal is the same, and the rest of that sector has the same independent distribution. Giving a tester more time, apparatus or own data confined to that sector does not change this. It is a statement about the **whole initial sector law**. Equality of one-site marginals alone does not suffice.

For product-biased binary starts, parity sorting gives 00 weight 4/5 within the even class. The odd class is balanced. The reviewed comparison is already lost at the marginal level. External thinning could rebalance but would be another supplied resource. For the shared cause H the ideal two tables return on parity sorting. They no longer come with a common independent world. Given H=0 and an even target, its first bit is 0 with probability 4/5, against 1/2 for odd. The corresponding probabilities under H=1 are complements. A same-sector spectator with the same conditional bias therefore equals the first target bit with probability 3/5 versus 1/2. If that spectator is the first entry of a separately parity-sorted even reference under the **same H**, the probabilities become 17/25 versus 1/2. Thus even remote sorted targets and references need not be independent. This equality statistic is a tuple diagnostic. A fixed single symbol still has uniform law in each shared-cause class by simultaneous binary complement symmetry of L and N1 on both slices. The spectator calculation does not by itself implement a detector. No uniform midpoint calculation was transferred to the biased or shared law.

The direct channel is a candidate for non-author checking. Novelty is testable, with priority unresolved. Rigour is supported by the algebra and exact counts. Scientific consequence is supported for #868's question of acquisition under N1. Physical relevance is supported for the receiver entry and testable for any stronger claim. Independence is supported for the unsorted signal. A claim of native joint discrimination fails the access requirement. A failure of the exact counts or geometry would reverse the channel verdict. A same-law method preparing the two classes and demonstrably conditioning a later action on the relation would change the access verdict. No depth attempt or successor is initiated here.
