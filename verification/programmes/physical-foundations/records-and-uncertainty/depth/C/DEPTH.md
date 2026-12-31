# C. What survives a return, and who chooses the next test?

Second phase of WP-2, #2151, after the independent accounts were sealed. I read the selection and writer notes and the first accounts of A and B. The first section uses the writer's reciprocal model and its fixed-program bound as inputs. Sections 2 and 3 address a question from the writer about extending the biased-law scores. Section 4 gives my independent recovery and identification theorems. The two Lean files assume no reciprocal gate algebra. This is a research contribution, separate from opposition.

**Decision.** I found no violation of the fair-start conditional ceiling by a circuit of the listed reciprocal gates. There is an explicit violation if a scheduler can consult an erasable meter, even with the branch name stored at the end. There is also a genuine gain in *mean* inference for some biased laws by terminal choice of carrier alone. For a fixed word, a common exterior used for every candidate prevents that gain. The distinction depends on the experimenter's actual control and on the scoring rule.

## 1. Which adaptive experiment?

Write one carrier as (q,p). H interchanges the lanes and C(i,j) adds q_i to q_j and p_j to p_i modulo two. Fixed schedules may use all outputs again. A visible bit is persistent except at its designated write ports. Initially q is supplied, and p is uniform independent unless otherwise specified. Extra randomization is independent and can be fixed throughout an argument. I use the writer's fixed-word result that even knowing every final q outside a specified target gives at most 1/2 for its complete current content. All visible data available to an external judge are granted at that terminal cut. Giving the judge continuing power to see earlier values in the same way changes the experiment.

**An attempted return.** Start a target T at (0,h) and a meter M at (0,r). The word H(T), C(T,M), H(T) leaves T at (r,h) and M at (h,r). The old input to T is now fully known given q_M. Its current visible digit remains fair given that record. Reversing the whole word restores T and also the blank. Copying M to a third blank B with hidden label b before reversal changes p_M by b. Performing that reversal now leaves T at (b,h) and q_B at h. The uncertainty has moved to the hidden input of the latest copy. This is a failed attack. Ruling out all other words uses the writer's theorem.

**A real failure under a stronger control rule.** Restart from those same initial conditions with two visible blanks M and B. Supply a donor A with q_A=1.
1. Perform H(T), C(T,M).
2. If q_M=1, apply C(A,B). Otherwise idle for one tick.
3. Perform C(T,M), H(T).

T returns exactly to (0,h). The exterior q_B equals h and records the branch taken. The only consultation was of an *exterior* meter. The schedule uses five ticks including the idle, one donor, two blanks and the target. It succeeds in every run. The full switch is reversible, since q_M is unchanged while controlling it. But a conditional application of C chosen by q_M is an added physical operation. It is not synthesized by the declared H and C program. Storing a branch name at the end, or having each path individually be a feasible word, does not justify the switch. A passive scheduler could do still more simply by remembering h through H(T), H(T).

**A usable rule for stronger idealized controllers.** Freeze all independent coins and take a path a with its complete word W_a. Regard the word as running without decisions on *all* starts, even those that would choose a different path. Let Y_a(x) be the exterior readout on this forced run from x. Moving to a common finite supply prefix is legitimate for a finite tree with compatible supplies. Include any differences of control, timing, failure and waste that provide information. Require

    path(x) = a and Y_a(x) = Y_a(z)  imply  path(z) = a.

This says that the path event is a union of entire forced-word observation classes on the support. It suffices that each consulted bit can be recovered from the final exterior even on the forced runs. Two starts that would take different paths would have a first disagreeing reading before their schedules differ. Untouched exterior copies of the readings qualify. So does any recoverable encoding with the same property. In the five-tick failure, forcing either schedule gives a constant branch bit on B, independently of h. The two values of h therefore fail the implication.

On every nonempty actual cell (a,y), conditioning on a adds no restriction to the fixed-word cell Y_a=y. Any fixed-word conditional bound transfers, including a bound for a target chosen at that cut from the retained data, provided the same exterior condition holds for the chosen target. If postselection uses only this information, it averages the same bounds. Independent coins can then be mixed. A stopping time finite on acceptance is covered by splitting over its finite leaves under the corresponding common-law conditions. This supplies an *upper bound* for some granted external switching, without building the switching apparatus.

There is a quantitative check when the implication fails. If a fraction ρ of the forced cell actually chooses a, a fixed-cell success bound b implies at most min(1,b/ρ) on that actual cell. This follows by inclusion of the successes. For b=1/2, certainty requires discarding at least half that forced cell. The example above attains equality with ρ=1/2, despite accepting every actual run. The ratio compares the actual branch with a forced experiment. The physical rejection rate here is zero.

**Challenge timing.** A fixed program H(T), C(T,R) on two visible zeros leaves both carriers at the same fair two-bit state. Lock T. If a judge announces whether q_T or p_T must be *predicted*, and the rest of the apparatus may still be operated, leave R alone or apply H(R) accordingly. Its q gives the chosen answer perfectly. No intervention touched T after lock. Thus a 3/4 guessing ceiling from two alternative marginals needs both predictions committed, or the entire decoding context frozen. Programming prescribed answers at T is another task. Even for prescribed answers, accepting only when the matched exterior value is correct gives accepted accuracy 1, success probability 1/2 at either setting and unchanged fair setting counts. Acceptance must precede the challenge. Marginal balance alone does not enforce that chronology.

## 2. A sharp selection distinction for biased starts

Let x be the n-bit initial p vector with joint law μ, with q fixed. For a fixed word and a fixed output site use the writer's best mean **guess** score over such programs and unrestricted terminal decoding,

    F = (1 + max_{d≠0} TV(μ, μ shifted by d))/2.

This compares directions in the same stock. An independent mixture of fixed experiments cannot improve F. The writer's optimal conditional score μ_max/(μ_max+μ_min) also upper-bounds the protected switching model of §1 by applying it on each forced cell. For zero masses the conditional claim concerns positive events. The following examples disprove a corresponding extension of F. They use full support and every run is scored.

### Four sites, one word with a terminal choice

Index binary digits of x by masks 8,4,2,1. Give each of the sixteen labels one unit of mass and add one on each of

    0, 2, 5, 10, 11, 13, 14.

Normalize by 23. All q start at zero. Apply H at all four sites, so the terminal states are (x_j,0). Consult q_8. If zero, choose site 1 and guess its visible bit by q_4. Otherwise choose site 2 and guess its visible bit by 1 + q_4 q_1 modulo two. In both cases guess the hidden bit zero. The consulted sites are exterior to the selected site. Exactly the seven doubled labels and label 7 succeed, giving 15/23. Every nonzero fixed shift has TV numerator at most 5 over denominator 23, giving F=14/23. The four H operations and terminal scoring involve no earlier view. This is external naming and decoding. The second decoder is nonlinear.

### A second example with a fixed physical output under protected switches

Write u for the two high bits and v₁,v₂ for bits 1,2 respectively. Let

| u | 00 | 01 | 10 | 11 |
| --- | --- | --- | --- | --- |
| f_u(v) | v₁ | v₂ | v₁ + v₂ | v₁ |

Use μ(u,v)=(1+1[f_u(v)=0])/24. Again q starts at zero. A shift fixing u flips at most three of the four linear forms, counting multiplicity. A shift changing u compares distinct forms with disagreement probability 1/2 where they differ as functions of v, and compares the duplicated form at most twice. In either case at most 12 of 16 labels change weight. A shift flipping just v₁ attains 12. The largest TV is 6/24, giving F=15/24=5/8.

Apply H to both high sites. Retain their q undisturbed. For u=01 exchange the two data sites by three alternating C operations. For u=10 apply C(data 1,data 2). Otherwise idle. With padding this takes five ticks. At the same physical data site 1 the final q is zero and p is f_u(v). The prescribed value (0,0) succeeds with probability 16/24=2/3. Both consulted bits remain available even under forced execution of any of the four words. An external switch is essential to this description. Implementing the whole transformation by a fixed circuit of H and C would contradict F.

Another realization of the **guess score** applies H at all four sites. At u=01 choose data site 2, otherwise data site 1. Guess its visible value zero except at u=10, when the guess is q of data site 2. Its hidden value is zero. This is a single word with a terminal choice and affine decoders on each branch. It requires no internal conditional swap. In both examples the judge sometimes reads a would-be target when it is not selected. Such scoring grants no physical routing of the selected site to a common port.

**Why four is the first size for one common initial affine consultation.** Assume the first nonconstant affine bit of x is retained and the uniform half ceiling holds conditional on it. With n=3, its two fibres have four rows each. Fix all randomization. At most two rows per fibre can succeed. In each fibre at least two of the three nonzero shifts in the bit's kernel pair the two heaviest rows to the two lightest. Indeed only their mutual difference pairs the two heaviest together. The two fibres therefore share a maximizing shift. F is at least the mass of all four heavy rows and no such adaptive score exceeds it. For n=2 there is only one nonzero preserving shift. For n=1 exposing the unique initial bit already violates the assumed conditional ceiling. This minimality statement presupposes a common first affine bit when branching, including the fair reference on the entire cube. It does not classify nonlinear branch predicates.

## 3. Exact adaptive optimum and a common exterior

**External switches, arbitrary terminal guesses.** Assume n ≥ 1, fixed supplied q, arbitrary μ, closed stock and no uncounted data from outside. Controllers consult individual visible bits. On any fixed prefix every such reading and the final target pair are affine functions of x. Require protection on *all* hypothetical starts, so the uniform-start half bound holds on each refined leaf including its consulted bits and allowed terminal q. Allow external branching on the protected readings. Require an executable sequence of individual bit consultations, including those used to choose the target. Let B(C) be an unnormalized success mass on an affine cell C of hidden labels. Then the optimal mean guess over this controller class is B(the whole cube), where

    B({x,z}) = max(μ(x), μ(z))
    B(C) = max over affine hyperplane bisections of C of B(C₀) + B(C₁).

For the upper bound, freeze coins and resolve the decisions into affine bit queries, dropping those constant on the current cell. At a terminal cell the target is a nonconstant affine map, since a known target violates the reference bound. Choose a direction in this cell changing the target. Split further along forms vanishing on that direction until only pairs in that direction remain. In each pair at most one guess can be right with the old data. Thus the refined binary tree bounds the original score from above.

For attainment keep a prescribed final site among the unused sites. In the remaining p coordinates, any next nonconstant linear part can be sent to a chosen other site by invertible binary additions and swaps, with the reciprocal effect on q known. H there exposes the desired bit up to a known constant. Freeze that site permanently. The remaining p coordinates parametrize the chosen child cell bijectively. External choice of the next basis depends only on the saved bits. At the end the last p distinguishes the two remaining labels and the last q is known. Guess the heavier label. This uses n−1 H operations, at most quadratic many C operations by accumulating one sum at each step, n−1 protected controls and an external decoder. In particular an affine terminal predicate need not realize that decoder. This is a mean inference theorem. The optimal *physical preparation* with arbitrary prescribed values has no such attainment claim here.

**Fixed word, common exterior.** Even arbitrary selection and guessing from a fixed set of exterior q preserve F when all candidate targets are outside that set. Here is a linear argument needing only the writer's uniform multi-target bound. Let A be the candidate sites, and U the subspace of hidden shifts preserving all final q outside A. Restrict the two coordinate forms of each candidate to U, using the linear parts of the fixed word. For every subset J of A, the forms on J jointly have rank at least |J|. Indeed even the smaller shift space preserving q outside J must project to at least 2^|J| distinct J states by the uniform bound on a single prescribed joint value.

There is a choice of one independent form per site. For completeness, if a proper nonempty group has rank exactly its size, first choose its independent representatives by induction. Quotient out their span. Every remaining group's rank in the quotient is at least its size by applying the original condition to its union with the first group. Finish by induction. If no proper group is tight, take any nonzero representative of one site and quotient out its span. Every remaining group's surplus of at least one absorbs the loss. The single-site case is immediate.

Solve simultaneously for a shift d in U taking every chosen form to one. Every candidate changes while the entire common exterior remains fixed. On each pair x,x+d the same site and same guess are chosen. At most one succeeds, proving the bound by pairing masses. The fixed-site optimum is included if one may choose the exterior to contain all other sites. No claim of attainment for every prescribed smaller exterior is required. This identifies exactly which assumption the terminal examples above relax.

### How much can one physical success flag certify?

Take n initial hidden bits independent with Pr(0)=r, 1/2 ≤ r < 1. Suppose an eligibility decision uses k retained affine bits of the initial vector, 0 ≤ k ≤ n−1. Allow any acceptance function of those k bits. For the fixed-program claim require all k bits to be terminal exterior q records or affine combinations of them for the nominated target. The score is conditional on acceptance, averaging over all remaining data. Consider either a prescribed complete target value or a guess whose two coordinates are affine functions of the final exterior q. A different site and a different affine decoder may be designated on each control cell if all data used there are exterior to that site. Then

    Pr(correct | accepted) ≤ r^(k+1) / (r^(k+1) + (1−r)^(k+1)).

To prove this, take one nonempty accepted control cell given by Ax=a of rank j ≤ k. Write the two error bits as the target coordinates plus the prescribed or guessed coordinates. At least one bit is nonconstant on this cell. Otherwise every finer exterior record would determine the target, contradicting the fair-start fixed-word theorem applied to the same circuit and the full reference cube. This uses the reference theorem only for support. The probability calculation uses the biased law. Write b for the linear part of a nonconstant error bit. It lies outside the row span of A. There is a shift d with Ad=0, bd=1 and Hamming weight at most j+1. Indeed append b to j independent rows of A and solve using j+1 independent columns of that full-row-rank matrix with all other coordinates zero. In each pair x,x+d at most one row can succeed, and the larger mass divided by the smaller is at most (r/(1−r))^(j+1). Pairing and averaging over accepted cells proves the bound. More generally the same argument works on any menu of accepted affine cells of codimension at most k with affine errors on each cell and at least one error component varying there. This includes protected adaptive branches with at most k independent binary affine consultations under the full-cube assumption. The rank cost is per fully specified branch.

It is sharp for a prescribed (0,0). Start q at zero. For each of k other carriers i apply C(i,T) then H(i). This costs 2k contacts, one target and k auxiliary carriers. The target is (0,x_T) throughout and the k records read x_i+x_T. Accept on all zeros, an event of mass r^(k+1)+(1−r)^(k+1). On acceptance the target's probability of (0,0) is exactly the claimed fraction. Repeating on independent fresh blocks costs the per-trial resources divided by this mass on average, plus routing and selection. For k=1 the single q record is itself a flag, with acceptance on zero. For k>1 this construction grants the judge a joint test of records. A fixed affine circuit cannot compress that conjunction to a single affine flag on the full cube. No physical switch for simultaneous delivery is inferred.

With no flag the ceiling for an affine decoder is r. With one flag it is r²/(r²+(1−r)²), uniformly in the stock size. The score on a more detailed transcript can exceed either figure if more records enter the condition. Nor do these bounds cover an unrestricted nonlinear decoder reading additional records. In the very same experiment, using many differences and guessing x_T by majority gives mean success tending to one for r>1/2, even without rejection. A majority is correct whenever more than half of the independent references started at zero. In contrast, a branch-wise affine decoder may use additional exterior data even with a single flag, as long as the choice of affine rule uses only the charged control bits.

## 4. Recovery without assuming a finite world

Treat a deterministic trial as acting on a residual state s and giving a retained reading o plus a new state s′. Every later test can still use the earlier readings. The residual state must account for all resources still needed, including clocks, blanks, reference frames, displaced devices, control and the choice to freeze part of a memory. Trial outputs go to a protected log. If keeping the log restricts future experiments, those restrictions enter the residual state or rule out the theorem. The distinction between an outcome in the state and an outcome that can be *kept while acting on the state* is crucial.

### A. Replay up to identical future responses

Fix an equivalence E of contexts preserving primitive readings and respected by all ordinary transitions. One choice is equality of all possible finite intervention transcripts in the same full context. The following are sufficient.

* A plain action applies D_a. Tapping its signal sends the answer to protected storage, leaving the context at R_a(s) with E(R_a(s),D_a(s)).
* For a known k_a ≥ 0, applying D_a a further k_a times after the plain action returns to the same E class. All these applications remain available independently of the protected log.

Any finite adaptive trial can then be run with exactly its actual record while returning to the initial future class. Descend the decision tree by the observed readings. When a subtree has returned, apply the current action's remaining k_a plain repetitions. Congruence transports the subtree's return through that power. The tap condition then allows use of the period. For a list of trials, execute these returning trials in sequence. The log equals the list of all requested answers as evaluated separately at the original cut. This proves joint recoverability of counterfactual answers in this class. It does not force any desired class to be reachable.

For repeatable permutations on finite supports, use the least common multiple of their cycle lengths for each action. A forward trace a₁,…,a_m then takes exactly Σ(1+k_ai) action calls with this compiler, plus storage of its readings, marker positions and any path information needed to schedule the reverse. When k=0 no further call is needed after that step. The period may be chosen on the relevant quotient. One need not assume a finite whole world. Actual freedom to repeat with the same clock phase and interacting carriers remains necessary for this argument.

Two weakenings matter. For a finite ordered list it suffices to retain each outcome and preserve the answers of all *later* questions, without restoring the ones already answered. Induct along the list using only this one-way implication. More generally it suffices to keep the distinctions still needed for future diagnosis, even if their physical encoding changes. That is the next test.

### B. At most N−1 trials without returning

Assume every available trial respects E and any two different E classes can be distinguished by some trial. Suppose for all the chosen trial types,

    equal readings and E-equivalent residuals imply E-equivalent inputs.

This says a trial must report any distinction it destroys. The condition composes because previous results are retained. It holds, for example, if a trial reads the first bit of a queue and drops it irreversibly while the remaining queue is available. With an explicit length marker, successive reads distinguish all queues of bounded length. The queue need never be restored. This example uses effective loss in the residual system and is only a control on the criterion.

A fixed list of at most N−1 trials identifies the initial class among N ≥ 1 candidates. To add one new start to an existing survey, first run the old list. If the new log matches an inequivalent old candidate, the two residuals still differ. Append one trial separating them. Every other old candidate sharing that log was equivalent to the matched one and responds identically. This gives the induction. The list is fixed in advance even though a trial on the list can itself contain conditional actions. The N−1 count can be necessary, for example when the only primitive tests ask whether an unchanged state equals a particular candidate. The count concerns trials from the designated menu.

If the number of alternatives is finite and the elementary read-and-update operations already meet the displayed condition and respect E, it suffices that some finite programs distinguish each distinct pair. Their whole programs, with protected intermediate records, obey the condition by composition. Closure can fail if observing incurs an unrepresented resource cost. In the reciprocal example a final read used as a free persistent observation after which all the same operations on its support remain possible would grant precisely the extra ability at issue.

### C. An exact criterion with state-dependent access

For a weaker condition replace universally safe trials by a search over current uncertainty sets. For finite residual states and finite choices, each test must be legal on every candidate. Use E equal to the desired residual operational equivalence, with equivalent states giving matching outputs and equivalent successors under common legal actions. In a set K, call a trial safe there when equal outcomes and equivalent residuals imply equivalent inputs *within K*. Form its child set K_o of residual states after reading o, including every possible starting member of K giving that reading. Then

* At depth zero, K is solvable precisely when its members are already equivalent.
* At depth n+1, accept such a set or find a common legal trial, safe there, whose every child is solvable at depth n.

Necessity follows since an unreported merger gives the same continuation readings to a pair requiring distinction. Each subtree must distinguish its child set. Indeed if two residuals give the same subtree log, their parents in the same outcome cell give the same whole log, hence are equivalent, and therefore have equivalent residuals. Conversely compatible child plans plus safety give a complete decision tree. Empty sets are harmless. The recurrence is monotone. On a finite space of M states it stabilizes in at most 2^M set additions counted in rounds with a strict change. This is an exact all-branch criterion for identifying the initial E class. It permits resource loss, branch-dependent availability and tests unsafe on states already ruled out. It assumes protected earlier readings or a residual state accurately accounting for their retention.

For an arbitrary past label that is not a congruence, use candidate pairs (original label, current state). Stop when every candidate has the same label. Otherwise seek a common legal action whose child sets, formed by retaining labels and updating states, are all solvable. No further safe-test check is needed in this version because lost labels stay together in the child set. Require any desired return or reachability condition as part of the terminal predicate. This is a separate elementary backward induction. A uniform success guarantee without failure is stronger than existence on a postselected leaf.

### D. Limits and costs

The compactness argument of all three first accounts works for returning trials on a common compact support with continuous discrete responses and target. The set of differently labelled pairs is compact. Separating tests give an open cover, yielding a finite survey by part A. Part B alone does not justify executing the subcover in its original order on an infinite space because later distinctions can move to different tests.

**Counterexample to dropping return in the compact argument.** Take the compact two-sided binary tape with independent fair labels. Each trial reads any single coordinate of the current tape x into protected memory. Before another reading the following bijection is compulsory, for all i ≥ 0.

    y_{2i} = x_i + x_{−2i−1}
    y_{2i+1} = x_{−2i−1}
    y_{−i−1} = x_{−2i−2}

This is a family of disjoint reversible two-bit additions and fixed routing. The inverse gives x_i as y_{2i}+y_{2i+1}, and negative inputs are individual output bits. Both maps are continuous, and the independent fair law is invariant by independence of the blocks. The inverse is not an available control. Initial points are separated by single trials. No trial merges any inputs. All devices may return their results to the same observer. The resource restriction is one reading per compulsory update over an infinite background.

The initial target x₀+x₁ is still fair on every finite branch. After t updates its expression as a parity uses exactly 2^(t+1) distinct nonnegative current coordinates obtained by repeated binary subdivision of two indices. The reading made before update j+1, 0 ≤ j < t, uses at most 2^(t−j) current coordinates by the inverse formula. Even their union has size at most 2^(t+1)−2. Freeze the branch and its independent coins. Flip a target coordinate outside that union in the current tape. Pulling back gives another possible start of the same law. All earlier readings and hence choices are unchanged while the target changes. This proves fairness even with selection. For r simultaneous coordinate readings per update the same proof works for the initial parity of 2r distinct nonnegative coordinates. The example tests the scope of the theorem. Individual bits remain directly readable and the compulsory update is a real restriction. It supplies no claim about physical carrier preparation.

In contrast, without compact support even exact return may lack a uniform finite survey. Let the target be a bit and the only tests ask whether the state equals a specified member of a countably infinite set with infinitely many states of each label. They preserve the state and their readings. No finite tree can be exact because the all-negative branch leaves both labels. A finite list covering initial mass at least 1−ε gives average error at most ε.

For imperfect copying or return, suppose each of m trials, conditional on *every* successful prefix and the same reference start, produces the specified reading and stays in the required residual class except with probability ≤δ_i. Correct joint survey probability is at least ∏(1−δ_i), hence at least 1−Σδ_i. This needs conditional guarantees, without independence. A later selection event of mass α>0 can raise conditional error to min(1,Σδ_i/α). Small unconditional failure gives no uniform claim over rare branches. Likewise many agents holding records implement the menu only when their records can be preserved jointly and transported or pooled in the required time.

## 5. Separate controls on resource restrictions

**Directed admission.** In B's rule, for the selected active coordinate a and the other b, a fresh pair (u,v) supplies the new target (a,u) and the discharge (v,v+b), and a is exposed. I do not find a route through the allowed coordinate flips, interchanges, classical controls, swaps and further independent admissions that reassembles both coordinates. The product invariant after conditioning on the full history precludes the diagonal-pair steering attack between active devices. Given that history, a locked active target is independent of all remaining hidden inputs. With an independent challenge and no change to the target, processing the exterior alone even after announcement yields no improvement in all-run predictions. Late acceptance can fake certainty by calibrating a random coordinate and accepting only the matching challenge. This succeeds with probability 1/2. Undoing a probe on the same entrants fails the role condition. Its finite permutation order alone does not give a returning experiment. However even individually perfect entrant marginals are insufficient. Let the first and second entrants share their first hidden bit, with both second bits independent fair. Admit the first unused, then probe its first coordinate with the second entrant. Both retained hidden coordinates now equal the reported value. Two admissions including one probe suffice, with no recycling. Conditional freshness matters.

**Tree control from my first account.** On an actual forest of encounters, sum readings leave a free root per connected component and any new meeting joins separate components. In the trit version a returned triangle, if reachable, fixes all three labels. Compulsory forward motion prevents precisely such a return even though each local word can be reversed during a meeting. This is a routing restriction, distinct from reciprocal copying. Its observable laws for the stated start can be generated by fresh independent first sums. It provides no evidence against the recovery criterion when that criterion's access assumptions hold.

**What remains open.** The external controller classes are explicit grants of power. The universal physical question depends on which switches can be built, how separate observers retain evidence, and what counts as an allowed replacement. Neither local injectivity nor the visible persistence of a single digit settles those issues. I make no inference about silence or wider physical principles.

## 6. Audit and scope

Run from this directory with standalone Lean 4.33.0 and Python 3.10 or later, assertions enabled.

```
lean -j1 Survey.lean
lean -j1 Disclosure.lean
python3 -B selection.py
```

* Survey.lean proves the N−1 identification lemma `distinguish`, policy-tree restoration `replay_ok`, pooling `recover_all`, and finite diagnosis with operational return `copy_by_tests`, `diagnose`. The power witness is an assumption. No claim that a physical gate supplies protected storage is formalized.
* Disclosure.lean proves `exact_depth` in both directions. It separately proves `first_divergence`, `protected_branch` and the counting transfer `transfer`, `retained_bound` on arbitrary finite lists including integer weights. The latter theorem joins the forced reading test to the branch count for arbitrary trees. The meaning of a physical exterior and satisfaction of the off-path implication require an independent argument. These are deterministic tree theorems, with independent coin conditioning and measure arguments in prose.
* The files print their axiom dependencies. Only propext, Classical.choice and Quot.sound occur, with smaller subsets for several statements. Both use Std only. The tree induction permits arbitrary branching types. For bounded finite protocols take finite readings and finite depth.
* selection.py checks exactly the two named sixteen-row laws, all 15 nonzero shifts of each, both explicit selection rules, and the recurrence on all 291 nonsingleton affine cells and 645 distinct cell bisections per law. It checks 36 pairs of heavy subsets in the three-bit argument. For the flag test at n=4 and r=2/3, the predicted maxima by control rank 0 through 3 are 2/3, 4/5, 8/9 and 16/17. The script verifies them over 1, 30, 140 and 120 control cells and 15, 210, 420 and 120 cell bisections respectively, including splits into singletons in this test. The first witness was located by exploratory small arrays and sampling. All evidence for it here uses direct exact checks. No frequency estimate or classification is drawn from that search. The second witness and the bounds were derived before the final checks. See selection.log. No enumeration of gates or other hidden laws is claimed. The numerical checks do not prove the general recurrence, physical admissibility, or transversality argument.
