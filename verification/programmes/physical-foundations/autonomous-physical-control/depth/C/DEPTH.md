# C · What a first arrival can certify

WP-2 #2153, #1973 M1 and M4. Second stage after the independent returns were sealed. I read A and B's first accounts, my first account, the coordinating candidate and its Observation and Loop proofs. B's returning charge and the coordinating proposal motivated checking a return of the **actual pulse that operates a receiver**. This document supplements the first return.

**Decision.** I find two operational qualifications that matter for the proposed exclusion. A physical declaration of delivery needs a way to identify the declaration when it occurs. Remembering which transient opportunity came first can buy almost perfect scores even in the fixed-word laboratory. Separately, altering just the height boundary of the coordinating surface permits perfect delivery on an open longitudinal line. Both effects survive accounting for the receiver's hidden bit, in different ways.

Under the protocol's categories, E's autonomous collision below is a B result, as is the returned-stream variation. C and D apply to the conditional obstruction and contrast. I have no A result. Physical necessity, formation of the apparatus and applicability to the broader exclusion remain open.

## 1. Name the event as well as the specimen

In one trial the initial target has bits (a,u), with supplied a and independently fair u. At the claimed delivery the same body must have (a,u) and the exterior must predict u. A correct joint claim implies the complete current pair is (a, prediction). This implication allows the #2152 point bound to be used. Even an exact prediction of an old u does not by itself meet the test.

At a fixed time let a **hit** be a displayed offer, correct or incorrect. The hypothesis for the timing analysis is that among all hits at that time at most half are correct. It follows under the comparison law R in my first account when both the condition and guess use only current exterior evidence. It also follows on the protected surface under the coordinating assumptions. It is essential to count the starts with an earlier offer too. No bound of this form is assumed for the winning laws.

* A first delivery recognizable from the exterior at its own cut has the half bound. For each time use the event of actual first delivery, then add the disjoint inequalities. This covers physical latches, exits to an identified receiving port, address choices identified outside the specimen, and decisions based on genuine earlier nonarrival signals. A label that recurs and looks the same on reentry may fail to identify the event.
* A stable release that remains recognizable at every later finite horizon has the same bound by applying the fixed-cut result to cumulative delivery. If the same target and evidence are preserved, increasing horizons cover all finite releases. A later overwritten mark requires the first formulation or another proof.
* The analyst who recalls an erased flag may instead score just the **first hit**. This is a well-defined functional of a trajectory. Whether a physical controller can use it is a separate question. The following limits quantify the difference.

Failure ever to hit contributes no success. Conditional scores below divide by the probability of any hit when positive. The disjoint argument works however small that probability is. With an independent prior mixture of installations, use the same inequality on each component before dividing.

## 2. Sharp retrospective bounds

Fix m ≥ 1 opportunities in order. Each may produce no hit, a correct hit or an incorrect hit. Allow at most r **additional** hits per start after its first. Define

    W(1,r) = 1
    W(n,r) = 1 + W(n−1,r) + … + W(n−min(r,n−1),r).

A sum with no terms is zero. Write N for total mass ever hitting, E for mass whose first hit is wrong. Then

    N ≤ 2 W(m,r) E.

This is sharp with adequate space and arbitrary current exterior predicates. With no reentry it gives conditional error at least 1/2. With at most one reentry it gives at least 1/(2m). With unrestricted recurrence it gives at least 2^(-m). These count **opportunities**, which can take many ticks each.

**Proof.** Give time i weight W(m+1−i,r), with numbering from 1. These weights decrease weakly. After a first hit of weight w the sum of all later hit weights on that trajectory is at most w−1. Let G and B be the total weights of correct and incorrect hits on the trajectory. A correct first hit gives G ≥ B+1. An incorrect first hit gives B ≤ 2w−1. Thus pointwise the indicator of any hit plus B is at most G plus 2W(m,r) times the indicator of a first error. The fixed-time hypothesis gives total G at most total B. Sum the pointwise inequality. Arrival.lean proves this argument, including the count of visits.

**A second limit.** Suppose each nonempty flag event has probability at least 1/D. The earliest positive event has incorrect mass at least 1/(2D), all first errors. Hence N ≤ 2D E. In R, a decision from at most k current exterior affine bits has D = 2^k. On the full fair cube every nonempty value cell is a translate of the kernel of those bits, of codimension at most k. The acceptance function can be arbitrary on them. Counting a single *name* for an arbitrary nonlinear predicate of many work bits would not justify k = 1.

The event bound also survives public branching when the half and minimum probabilities are imposed at each opportunity conditional on its public prefix. At a node with a positive offer the local argument already pays for the entire subtree. With no positive offer continue. At a public split add the two inequalities on the corresponding initial rows. There is no minimum probability requirement for the split itself. Arrival.public_limit verifies this tree argument. On the protected line one may condition on the expanded history of legitimately charged readings. At each fixed history the admissible starts satisfy affine constraints on a fair finite input cube. The work updates are affine after fixing choices, giving the same cell argument for k current affine bits. A random unobserved mixture of preparations must first be decomposed or given its own probability floor. Remembering an arbitrary temporary H output for free can violate the conditional half hypothesis.

For countably many fixed opportunities there is still a first positive event whenever N is positive. Thus perfect retrospective accuracy is impossible even without a common D. A uniform D gives the bound above. Increasing finite prefixes also extend the finite-tree estimate with common D. There is no assertion of an observation at infinite time.

### 2.1. Attainment with m opportunities and k flag bits

Without a further visit cap the exact retrospective success ceiling is

    1 − 2^(-min(m,k+1)).

Put d = min(m−1,k). Use T, d visible-zero auxiliaries with hidden vector v, and a visible one D. Initially expose v by H on the auxiliaries. Offer on all zeros and guess one using D. Undo. For each j = 1,…,d in order do the following.

1. Apply C(j,T), H(j), C(D,j). Since q of j was zero, T is unchanged. The signal at j is 1+v_j+u. D is unchanged because p of j at the last contact is zero.
2. Use H on each auxiliary after j. Offer when these later visible bits are all zero, with the signal at j as guess. The final condition is empty.
3. Undo all the contacts, including all exposures. The next opportunity occurs regardless of the current flag.

A new hit after the initial one forces v_j = 1, since the preceding offer failed. Exactly one row of (u,v) is wrong on its first hit, namely all zeros. All rows hit. Every individual cut still has half correct among its hits. The n+1-opportunity calculation for n auxiliaries, including the entire fair cube of u,v, is proved by Arrival.Nested.sharp. Collision.timing_probe verifies the local interaction and inverse. A supplied q of T or p of D never enters the score. Extra times can offer nothing. With one local letter per step, forward and reverse cost d(d+1)+6d ticks. The original five-lane law fits d ≤ 3. Additional straight lanes or the surface's extensible data slots are needed at large d.

The simplest nontrivial case has one physical flag bit. Expose v, offer on zero, then undo. The next opportunity unconditionally offers 1+v+u. An analyst with the earlier flag gets 3/4. As a failed attempt at retention, copy that first v into a fresh material blank with hidden b before undoing. Restoring the auxiliary orientation now leaves q = b there. The next C into T changes T to (a+b,u). A record that tells which guess to trust no longer gives an exact delivery. This particular failure is checked in the first return. The disjoint bound rules out all improved separately declared first releases in R.

### 2.2. Attainment for every visit cap

Take m−1 auxiliaries, with coordinates numbered 1 through m−1, and index the opportunities by t = 0,…,m−1. A label is a possible v. Start by offering on v = 0 and guessing one. Say that label zero is born at time zero. For each later t choose all previously born labels b with age between one and r. For each such b add a new label b + e_t born at t, where e_t toggles just coordinate t. The children are distinct and new, since all prior labels were zero at t. This is an advance specification of the events, independent of the actual input. Every label born with n opportunities left including its birth accounts for W(n,r) labels in its descendant tree. Its children are born in the next min(r,n−1) opportunities and have disjoint descendant trees.

At t expose all coordinates, using the three-letter probe above for coordinate t and H on the others. The current guess is 1+v_t+u. Offer exactly when the coordinates **other than t** match one of the chosen parents with coordinate t omitted. This selects each parent and its child for both values of u. Every parent is wrong at this time and each child right. Undo. Each label has at most r extra hits. The root contributes the only first error. There are 2W(m,r) hitting rows among 2^m equiprobable rows, giving yield W(m,r)/2^(m−1). Nonmembers never hit. This is the stated optimum conditional on hitting. The predicate may require a joint comparison of many current q values. No cost-free physical implementation of that comparison or of first-hit memory is inferred.

With at most one reentry a smaller code works. Take n = min(m,2^k) distinct k-bit labels b₀,…,bₙ₋₁. At time zero offer on v = b₀ and guess one. At each later used time j expose y = v + (bⱼ+bⱼ₋₁)u. Apply C(i,T) from each selected zero before H on all auxiliaries. Offer when y is in the pair {bⱼ₋₁,bⱼ}. Choose a bit differing between the two labels and add the corresponding bit of bⱼ to that output as the guess. It equals u for the new label and 1+u for the old. T remains exact. Any change of output convention is included in reading the flag. The score is 1−1/(2n) at yield n/2^k. This attains both limits jointly for this cap. I have no general joint sharpness claim for intermediate caps with small k.

All these words can be run with shutters closed on the coordinating line, using a nearest-neighbour chain of exterior data to bring each participant next to T and back. Three alternating C operations exchange two data pairs. Leave T's own slot fixed. At most a linear number of such exchanges in the occupied interval is needed per nonlocal pair operation. Supply the corresponding fixed tapes and enough finite time. Thus the signals can exist on the actual line. Calling the earliest apparently good signal the delivered answer without accounting for the apparatus that recognizes it is exactly the missing step.

## 3. Independent challenge to the coordinating surface

**One-way stream.** I find no break under the stated fresh independent s, paired shutters, fixed contact order and one-way vertical geometry. The charged control history can include x at each open site. The two contacts give a kick s_i+s_(i−1) there. For each finite active block on the line one freely chosen boundary bit and these differences determine all the other s bits, giving independent fair kicks. A broken ring with any missing opening is a union of such paths. In the infinite line even a completely open row has this property on every finite subset. A finite experiment uses a finite past cone. The simulation can retain charged observations even if the original machine forgets them. A raw observation of a temporary q between unrelated reciprocal operations has no such justification.

For a chosen crossing at tick t the entrance pulse must start at height −t with lane l_in + (t mod 2) r so that its actual arriving lane is l_in. The timing is supplied by the motion and tape locations. One cannot use the initial lane as the entrance lane without that correction. There is no independent branch that toggles a shutter halfway through the two contacts. A detector after the second contact changes s. With no return or further access this cannot affect the work later. Treating it as still unused on a later visit would be a mistake.

**Changing only the vertical boundary.** Keep the longitudinal line open. Close the height coordinate of the pulses to a period P ≥ 1, leaving instruction tapes open. Keep one pulse per height and column, with the same local rule and arbitrary hidden bits. This is an explicit change of the model. The following solution works for every P when the receiver may be deployed on the selected tick.

Use X₀ = (a,u) as the named body, X₁ = (0,v) as neighbour and O₀ = (0,z) as receiver. Open only shutters 0 and 1 at ticks 2 and P+2. All other shutters stay closed. Deploy only O₀ on tick 2. The central pulse entering column 0 then must have r = l = 1. At the initial cut it has height −2 modulo P and the same r,l, owing to two prior free flights. The boundary pulses at −1 and 1 can have either velocity and lane. All other surface data are spectators.

| Tick | Physical action |
|---|---|
| 0 | H on X₀ |
| 1 | C from X₀ to X₁ |
| 2 | Two open shutters, receiver deployed |
| P+2 | Same two shutters, no receiver |
| P+3 | C from X₀ to X₁ |
| P+4 | H on X₀, completing the return |
| P+5 | C from O₀ to X₁, using the record |

Other steps are idle on the work. Both X visible coordinates at the sweeps are u. The central pulse moves to lane u and finishes with r = 1. It writes u into O₀. Its hidden bit becomes s₀+uz. Boundary hidden bits stay unchanged. Let e be the sum of the two boundary s bits before the first sweep and e′ their sum before the second. After the inverse fanout and final H the actual X₀ holds

    (a+e+e′,u).

This equality holds for arbitrary second pulses. The central hidden bit enters both kicks at each sweep and cancels from the delivered error. Under cyclic return, e′ = e. X₁ holds (0,v+uz) before the final use. O₀ still holds (u,z). The final C makes X₁ a second readable mark without touching X₀. The target has occupied the very same fixed slot throughout. Accuracy and yield are one on every allowed input. No contact with a hidden lane, programmable mid-sweep routing or postselection is used. With fresh independent waves instead, the error is exactly half for this attempted return.

This uses three active surface slots, three pulse columns of P heights, two pairs of shutter openings, one deployment, five ordinary H or C operations and P+6 ticks including later use. Use nearest-neighbour O₀ to X₁ contact in the stated local menu. No conflicts occur. The rest of the material continues to travel. Keep shutters and receiver off for indefinite retention. As in the proposed surface law, longitudinal hardware, all other columns, slots, phases, tape positions and power-free motion by law are supplied. No construction from disorder or restoration of all pulses follows. In particular, the receiver kick is real waste. This test needs no assumed correlation between independent hidden inputs.

If deployment means a permanent receiver instead, even P ≥ 4 suffices. Prepare the other pulses in column 0 with r = 0. They cannot change the receiver's q during the inactive ticks. After the first central contact its lane is u and its velocity one. On the second encounter its outgoing lane is u + (P−1 mod 2) + (1+u), zero for even P. It misses the receiver. Its next encounter is after the final C. The mark on X₁ then remains usable through closed shutters whatever happens to O₀. This timing variant is an analytical calculation with finite checks. My first attempt with a single open port had no cancelling interior pulse. In that configuration a receiver kick on a returning boundary pulse can itself spoil restoration.

## 4. Five ticks and clean use in the separate gas

The law, installation, blocked and empty cases and adverse tests in my first return still apply. In E a visible bit is the transverse velocity at a drift tile. A moving particle facing a stationary one exchanges velocities and stays on its own site with its own p. Two movers exchange whole particles. In a full frame with transverse q of L,R equal to zero the word

    H(T), C(T,L), drift, C(T,L), H(T)

returns the same T and sets both L,R visible bits to u with all hidden bits and identities intact. At the crucial drift either neither moves or a collision exchanges velocities. No exchange of particle labels occurs in this word. The two reciprocal contacts therefore see the same original hidden bit of L. T moves longitudinally from x to x+5, always in straight T. A further C(R,L) clears L entirely and preserves R's visible mark while changing its hidden bit. J on a full frame instead jams both particles and the five tiles give identity. Choosing velocity coupling and the collision rule is genuine extra physics.

The two-drift visible addition, its eight-tick use, exact reversal, relay and clean 20-tick version in the first account are verified with passive arbitrary labels in Collision.lean. Only the final answer q changes in the five-particle moving frame in the clean version. No return of the entire line to its former positions is claimed. In the separate seven-tick herald test the two transverse labels can actually exchange. For initial visible L,R,D,B equal to 0,1,1,1, write v,w for the hidden L,R inputs. The bits delivered are (a+vw,u), the mark reads u and the herald reads 1+v. The accepted half has zero error. The other half has error 1/2. T's label is preserved in both cases. This herald does not automatically route the accepted bodies away. The readout and timing assumptions have not been relaxed to improve that result.

## 5. Verification and corrections

Use Lean 4.33.0 with Std and Python 3.10 or later. From this directory run

```sh
lean -j1 Collision.lean
lean -j1 Arrival.lean
lean -j1 Return.lean
python3 -I -B adversary.py | cmp - adversary.txt
```

* Collision proves the tagged drift involution including vacancies, the filled-frame words, the indicated signal identities, certification and the single timing probe. It suppresses the common translation and permanent tile data.
* Arrival proves the visit, time and minimum-event bounds on arbitrary finite lists including multiplicities, with an extension to public branching. It verifies the nested sharp witness on lists enumerating all u,v with each supplied width. Conversion from affine readings to a minimum-event probability, the arbitrary-cap lower construction, geometry, mixtures and countable extensions are on paper. No theorem assumes that the analyst's entire trace is stored inside the world.
* Return checks two open neighbouring shutters, all arbitrary first and second pulse banks in the target error formula, the detector's change to s, the auxiliary waste and the designated output for any number of intervening free flights. It omits the global clock assembly, translation of unselected rows and deployment alternatives. The printed declarations in the three files use only subsets of propext, Classical.choice and Quot.sound.
* The exact program executes the periodic schedule at each P = 1,…,6 on all 2,048 choices of a,u,v,z, three selected hidden pulse bits and both boundary velocities and lanes. The permanent-receiver variation repeats the same input checks at P = 4, 6, 8. Inactive center-column pulses have velocity and lane zero, so no deployed contact reaches them. Other spectator data are fixed. The timing tests cover every m = 1,…,8 and r = 0,…,m−1 on the full cube of m bits, and the compact one-reentry codes at m = 1,…,33 with the smallest adequate width. At each individual cut every observed exterior class has one correct and one incorrect row. It checks reversal, counts, visit caps, first errors and yield. These are exact checks of the specified constructions.

The first account recorded the corrected missing-meter test. I found no further first-result correction. The new restrictions on the interpretation of k and the distinction between individual and first events matter when transferring those claims to a different controller. Initial Lean attempts included failed reductions of record fields, a missing case for an empty schedule, and count rewrites that did not apply under a function. The corrected files are the verification basis. No broader physical inevitability or application to other tasks has been established.
