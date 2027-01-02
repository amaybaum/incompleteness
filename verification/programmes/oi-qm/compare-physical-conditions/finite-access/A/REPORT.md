# A · Where two answers can actually meet

#2177 · Goal #1973 M1–M5 · Accepted input 46d6c5d3ff651a854656e11e2c66137551ff8cca

**Finding.** An exact spacetime separation blocks the proposed parity reading by any single microscopic decision on the original matched layout. Putting both bits in one connected part of the **same** dynamics overcomes it. A prepared switch selects a first-bit reading or a parity reading at the same site and tick. On three available programmed inputs the answers exceed the single-qubit bound. Even without the two refined preparations, one jointly readable pair of pointers would suffice to challenge the qubit model on the four original input laws.

The constructions use the rounded cubic comparison law in SM §4.2 with q = 2, a jointly programmable pair of initial slices and the matched code of [the accepted analysis](../../successors/ACCOUNT.md). They do not extend to the selected linear rule by inference. The controls have specific geometry, auxiliary bits and timing. Inhabitants' manufacture of those resources remains open.

## 1 · Why a complete microscopic description can mislead

Colour a site at position (i,j,k) and time t by the parity of i+j+k+t. The update of that value reads the same site two ticks earlier and six neighbours one tick earlier. **All seven parents have its colour.** Induction gives exact dependence on only the same colour at the initial two slices. This holds for arbitrary local functions of these parents. [Colour.lean](Colour.lean) proves the abstract induction and the cubic instance.

In the accepted matched code, z is at (0,0,0) on slice 0 and x is at (1,3,0) on slice −1. Their colours are opposite. The copies of the random reference r and 1−r lie one per colour. With r independently fair and the joint law of all same-colour auxiliary variables conditional on that colour’s message bit common across preparations, each colour sees just one message bit plus independent resources. No change within one colour ever reaches a variable of the other. On the uniform and parity-one laws the marginals in either colour coincide. Every individual output in either colour has the same law on those two inputs. In particular no one-colour apparatus can implement L = z XOR x on all inputs. A fixed colour with z can still distinguish the two proposed parity components A and B by P = z if they are supplied separately. It cannot check their common parity.

Equal marginal laws of the apparatus alone would be insufficient. The independent review supplied an explicit counterexample. At (−2,0,0) place a current bit y=z for parity one, y=1−z for U, and independently fair for the other preparations. It has identical fair marginals. With blank older target at (−1,0,0), at tick 1 that target equals yz, giving probabilities 1/2 and zero. The information is in the preparation-dependent correlation. The fixed programs above satisfy the stronger requirement.

This protection survives arbitrarily long delays, physical timing records, repeated and adaptive questions, references, detector fabrication, permutations performed by this dynamics and recovery of all displaced information **within a colour**. Any comparison terminating in a scalar event of the underlying update still has only same-colour ancestors. Changing the input law to supply a helper containing the missing answer within that colour breaks the marginal premise. A hypothetical external cross-colour action breaks the dynamics premise. A stop time defined by an analyst who sees both colours need not be a clock constructed in one of them. The physical split also holds backwards when the usual inverse update is used.

**Pressure test at one site.** Add current unit markers at (0,2,0), (−1,0,0) and older unit markers at (0,2,0), (−1,1,0). Keep the original matched input coordinates and zero elsewhere. The site (0,1,0) then contains 1−x at tick 4 and z at tick 5. The joint two-slice state there carries both answers. With separate access to its times 5 and 4 as the two settings, the words 10,11,00 would give a score of 5 below. There is still no microscopic event combining the two colours. Treating both slices as an accessible four-outcome measurement, or letting one experimenter choose and pool both times, requires an operational argument. The split excludes a joint scalar use, without ruling by definition on every distributed notion of a record. Under one-colour access alone, all single-specimen continuations factor through a classical bit, with a trivial diagonal-qubit realization of their input dependence if the auxiliary conditional laws are common. This restriction also loses the desired parity capability. It cannot explain the full benchmark.

## 2 · A physically different layout with the same logical contact

The distinction is testable by rearranging the initial geometry. Give the line (i,0,0) current controls, markers and older targets on these four disjoint triples.

| Control site and value | Marker site and value | Older target site and value |
|---|---|---|
| 0, z | −2, 1 | −1, u |
| 6, 1−r | 4, 1 | 5, x |
| 14, r | 16, 1 | 15, v |
| 22, 0 | 20, 0 | 21, w |

All unspecified sites are zero. Blank means u=v=w=0. This has the same matched map in two ticks as before, with the first register changing x to x XOR (1−r), and the second changing u to u XOR z and v to v XOR r. Every pair returns in four ticks. The copies r and 1−r and both message bits now belong to one colour. A transfer from the old layout to the new one by physical shuffling has **not** been established. The new layout is another preparation and is compared using the same logical carrier. The preserved map alone would still leave some benchmark readings unbuilt.

**Selectable detector.** Use the same input sites 0,5,6,14 just given. Replace the other sites of the contact by the following apparatus for a direct reading. Let s=0 request P, s=1 request L and k=0,1 select the short or extended apparatus. Here are all nonzero or variable coordinates. Each trial uses a single s and k.

| Slice | Fixed ones | Other site → value |
|---|---|---|
| −1 | −1,1,3,7 | 5 → x, 9 → k |
| 0 | 8 | −2 → k, 0 → z, 2 → s, 6 → 1−r, 10 → k, 14 → r |

A line with zero exterior remains on the line. Every exterior site sees at most one occupied neighbour. The new on-line value equals the older bit XOR the AND of the two current neighbours, by the rounding rule. No signal escapes either end of the initialized interval. Direct evaluation gives

- For k=0, at tick 6, site 2 contains z XOR (s AND x). For s=1, site 1 at tick 7 carries the complement of the answer and site 0 at tick 8 carries the answer. Thus a later physical interaction uses the result.
- For s=1 and either k, sites 2,4 hold z,x respectively at tick 2. Site 3 at tick 3 contains 1−zx. The two pointers actually affect the same later variable. A stored four-valued transcript is a further requirement if the entire pair is to be read on every trial.
- For k=1, site −1 carries 1−z at tick 1 and z at tick 3, independently of s. On the parity-one population this separates A and B. Site 8 holds x at tick 10 and site 9 holds 1−x at tick 11. At tick 12 that label is on the older slice at 9, while site 2 holds the selected answer. At tick 13 site 9 holds x. This transfers the component information into a separate physical register during interrogation. No erasure, stable archival memory or repeated loading is inferred.

**Preparation and selection.** One step of physical loading is possible. Keep slice −1 as above. In place of externally specifying slice 0, initialize slice −2 at the following sites only.

| Site | −2 | 0 | 2 | 4 | 6 | 8 | 10 | 14 |
|---|---|---|---|---|---|---|---|---|
| Value | k | 1−z | 1−s | x | (1−r) XOR x | 1−k | k | r |

The autonomous update produces exactly slice 0, including a blank at 4. Programming two switches h=1−z and x gives A for 00, B for 11 and C for 10. A common source switch a coded as h=x=a supplies parity one with A and B selected by a=0,1. A fair a gives the parity mixture. The reference r is fair and independent throughout. Neither an inaccessible label nor a selection of successful detector outputs is used. A fixed source program or a tagged mixture may be chosen before the setting. The early flag records the distinction internally and both components are scored. Conditional selection from the flag alone does not establish an on-demand source. On-demand selection here requires the codewords.

The preparation **cost** includes repeated x, its correlation with the encoded reference, and, for parity, matching h and x. The loading step implements the boundary map from those supplied programs. It does not make those correlations from a single raw control, generate fair randomness, take apart an unknown specimen or manufacture the detector. If the available stock lacks those programs, the refined-source experiment has no established implementation. The unrefined test in §4 needs only the original four source laws on this layout.

**Accounting and failure.** The programmed interval has 17 sites on two slices, with a fixed known phase, zero exterior and no further timed input. A sufficient finite background is the union of the backward cones of the reported outputs, expanded by one extra slice for the loading step. For example the interval thickened by 16 lattice steps on each initial slice suffices through tick 14. Exact empty space forever is unnecessary. There is no cost model here converting initialized sites into physical energy or available stock. Removing just the older unit at 3 from the short detector at the boundary causes four wrong parity outputs in eight words. No discarded trials. The fixed trial length and off-code failure illustrate why this is a prepared finite experiment.

At the (−1,0) cut all dependence on the preparation is in **one distributed codeword** (z,x,r) with its redundant complement. The apparatus setting changes only site 2 at that cut. The carrier has eight possible words. The two bits z,x suffice for these direct outputs. No single-bit or qubit physical size is attributed to the actual specimen. The cut is an input to a local interaction, not a demonstration of transport through a narrow channel. The switch value depends only on s even through loading. Access to the earlier source, a preparation-dependent clock or extra copies past the cut would change the test. Output statistics below count all trials at a predetermined tick, with any failures to be registered explicitly or mapped to a fixed binary answer.

## 3 · The three-preparation witness and stronger error bounds

**Sources checked.** [Gallego, Brunner, Hadley and Acín](https://arxiv.org/pdf/1010.5064#page=3), eqs. (3),(7), use signed expectations and give the classical bit, qubit and trit thresholds. [Hendrych et al.](https://arxiv.org/pdf/1111.1208#page=2), p. 2, use the four-input witness I4. The displayed repeated positive outcome in that preprint's definition of the expectation would give zero identically. Use the signed difference in Gallego et al. and [Ahrens et al.](https://arxiv.org/pdf/1111.1277#page=3), who explicitly test I3. Their optical experiments provide no evidence about construction in this lattice.

Use columns 1=L and 2=P, outcomes +1 for a bit one and −1 otherwise. E is twice the positive probability minus one. I3 is the absolute value of E11+E12+E21−E22−E31.

| Input | z,x | E1 | E2 |
|---|---|---:|---:|
| A | 1,0 | 1 | 1 |
| B | 0,1 | 1 | −1 |
| C | 0,0 | −1 | −1 |
| U | uniform | 0 | 0 |

Use either C or U as the third row. The scores are 5 and 4 respectively. With a classical bit two rows must coincide for any deterministic strategy, bounding the signed absolute score by 3. A trit can identify the three preparations and reach 5. For qubits decompose each binary observable into a mixture of a projective spin measurement and constant answers by its two eigenvalues. With two spin directions m,n the first four terms are at most ‖m+n‖+‖m−n‖ ≤ 2√2 by the parallelogram law. Add at most one from the third input. A constant **first** observable +1 can make the first four terms 4, but the fifth then subtracts 1. Constant −1 cannot help the positive score. A constant second observable cancels out of the first four, leaving at most 2. Reversing both answers handles the negative score. Perpendicular m,n with inputs along m+n, m−n and −m attain 1+2√2.

If every scored probability differs by at most e, the signed score decreases by at most 10e. Strict exclusion is guaranteed below (5−1−2√2)/10 or (4−1−2√2)/10 respectively. These are **11.71573 and 1.71573 percentage points**. Rounding up as an inclusive tolerance would be unsafe.

**Exact distance for five probabilities.** A more powerful test uses the same data. Let a=(1−1/√2)/2. Let T be mean error over the first four A,B cells relative to their ideal deterministic answers and b the third input's positive probability on L. If w is the total weight of constant-positive first observables, the preceding spin argument gives

    T ≥ a(1−w),     b ≥ w,     T + a b ≥ a.

This inequality survives classical shared randomness. Let c be the target b, either 0 or 1/2. A qubit fit with maximum error e implies e ≥ a(1−c)/(1+a). This is exact. Use weight w=c+e of constant-positive L with P projective and A,B prepared as opposite P poles. In the remaining weight use the perpendicular optimum above. The first four errors equal a(1−w) and the last equals w−c. In the U case the unused second probability also agrees by choosing an unbiased P response on U in both branches.

| Required data | Exact minimax error in probability points |
|---|---:|
| Five scored probabilities with C | 12.77396 |
| Five with U, freely represented as a third state | 6.38698 |
| Five with U forced to be the four-word mixture in each branch | 10.17457 |
| All six probabilities with C | 14.51117 |

For the constrained U case the A,B contributions give b ≥ (1−e)/2+w/2, because both other words also answer positively on the constant branch. Thus w ≤ 3e and e ≥ a/(1+3a). Take w=3e in the preceding construction, taking both remaining words at −m on the spin branch and P-unbiased on the constant branch. This also matches the unscored P probability on U. The mixture constraint requires a physically controlled uniform choice of these very programs independent of the shared random variable. A mere label U imposes no such constraint.

**Exact distance for six probabilities with C.** Here even the unscored answer on C is required. Write j1=(E11−E32)/2, j2=(E12−E31)/2, j3=(E21−E22)/2. All targets are one. Let v be the unique root of 8v³−12v²+3=0 in (0.65,0.70) and put β=1/(4v²−1). Every allowed qubit fit obeys

    j1 + β j2 + 2 j3 ≤ 3.

For a constant first observable the upper bound is max(3,β) by optimizing each other entry separately. The second-constant case gives the same bound. For two spin observables use t=‖m−n‖/2. Maximization over the three states gives √((1+β)²−4βt²)+2t. This concave expression has derivative zero at v, since the square root there is 2βv. Its maximum 2(1+β)v is 3 by the cubic. Consequently e ≥ β/[2(3+β)].

For attainment put u=√(1−v²), d=1−2v², f=√(1−d²). Use spin axes (u,v) and (u,−v) in a plane, states (f,−d),(0,1),(−f,−d) for A,B,C. The two signed contributions to each j are equal. Their three values are uf−vd=v, uf+vd=v+2vd and v. Mix with total weight 2vd/(1+2vd) of two equally likely constant strategies. One answers + on L always and +,−,− on P. The other answers − on P always and +,+,− on L. Both are bit strategies. Their average gives signed pairs (1,0,1) in the three groups. After mixing all six signed values equal 3/(3+β). The decimal check is supplemental to the algebraic proof.

## 4 · One comparison on the original four laws

This test needs no permission to prepare A or B separately. On U and the three original laws Z+, X+, parity+, read a pair (z,x) jointly. Label outputs 00,01,10,11 by 0,1,2,3. Nonuniform preparation i is uniform on the two words excluding 0 and i. The score gap is

    Pr(0 | U) − sum over i=1,2,3 of Pr({0,i} | i) = 1/4.

For a qubit the gap is at most zero. In a basis diagonalizing the first effect let E0=diag(q,t), q ≥ t. For each other effect Ei let bi be its lower diagonal element. The probability of the forbidden event on any state is at least the smaller eigenvalue of E0+Ei. This is at least its determinant, since both eigenvalues are in [0,1]. Expansion gives det(E0+Ei) ≥ q(t+bi) by positivity of Ei. Summing and using Σbi=1−t gives at least q, bounding the U term. This works for any number of other outcomes. It is consistent with the single-measurement simulation theorem of [Frenkel and Weiner](https://arxiv.org/abs/1304.5723). No trace relation between different preparations is used.

Each of the four events changes by at most the total variation of its row. Thus the **exact maximum-row TV distance is 1/16**. To attain it with a classical bit and shared coins, choose each pair {0,k}, k=1,2,3, with probability 1/16. Report 0 on U or preparation k and k otherwise. Choose each pair of nonzero words with probability 13/48, reporting uniformly among pair members allowed by the input. Each branch needs only a bit. The resulting U row has mass 3/16 on 0, and each other row puts mass 1/16 on 0 and 15/32 on each allowed word. This fit is for this single setting with four freely represented preparations. Additional mixture constraints, settings or common channels can increase distance.

On the relayout, the two physical pointers at tick 2 and their interaction at tick 3 justify a joint-state test if their pair counts as a delivered output. The certified scalar discriminator in §2 avoids that readout assumption at the cost of refined inputs. On the original split layout the two-slice test requires the extra operational assumption in §1.

## 5 · Scope and verification

- These qubit bounds allow a common classical random seed independent of fresh inputs and settings. For each seed the detector and all its conditional processing are fixed across preparations. Independent auxiliary systems and repeated internal processing of the same specimen can be absorbed into one measurement for each setting. With adaptive histories require the same conditions conditional on the past and fresh choice of trial type. A second independently prepared specimen, preparation-dependent helper, prior entanglement, signals from source outside the specified carrier, or a setting known to the source requires a new bound. Never select trials after the detector responds. A clock, losses or waste carrying input information count toward the carrier.
- Binary witnesses use only a finite list of probabilities. For a fixed independent sample of n trials per cell, simultaneous two-sided uncertainty at failure level α over m binary events is at most √(log(2m/α)/(2n)) by Hoeffding and a union bound. Subtract that uncertainty and any justified systematic error before claiming a positive gap. Finite samples alone do not establish exact underlying probabilities. A laboratory and a self-built score accumulator have not been demonstrated.
- The single-qubit violations persist under adding other allowed tests whenever the same cut, shared representation and experiments remain available. They permit larger quantum descriptions. Ordinary classical processing has not been excluded. Access to the two programs with equal parity but opposite P makes the diameter of the parity-certain set one in operational TV, or at least 1−2e in the e-near-certain set with e error on P and L. Under the Main §3.2 setting, R1 precludes distinct states on the maximum face of a nonconstant normalized affine question because a boundary midpoint would have to be uniquely exposed. The relayout violates that consequence. The split restriction hides too much to furnish this explanation of R1. No infinite precision or extra microscopic structure was used.
- Run `python3 -IB check.py` and `lean -j1` separately on each of Colour.lean, Pointer.lean and Exclusion.lean, using Lean 4.33.0. [Pointer.lean](Pointer.lean) checks the 17-bit line, loading, two settings and flags. The cubic reduction is analytical, with an independent sparse 3D calculation on eight split inputs, 64 relaid pairs and 32 loaded detector histories. [Exclusion.lean](Exclusion.lean) proves the determinant estimate, sum, finite mixtures and 1/16 lower bound given the spectral scalars. Matrix diagonalization, operational interpretation, exact upper constructions and tilted six-entry optimization are analytical. The checks use only propext, Classical.choice and Quot.sound at most. No priority claim or empirical endorsement.
