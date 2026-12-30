# An autonomous echo with one surviving record

**Question and criterion.** Can an observer inside the dynamics physically undo its measurement and still use the result? I use a fixed elapsed time and specify which degrees of freedom must come back. Exact return means equality on each realised history, including when the initial state is correlated with arbitrary inert references. A usable record has a fixed physical readout whose success increases over what was possible from its initially accessible fields. The observer includes a mobile controller, temporary registers, an archive and an actuator. No external agent chooses when to reverse.

I find an exact microscopic echo outside one register. Even a genuinely stochastic result can survive there. I also obtain a sharp bound on how long the record can remain valid if the same closed machine must keep returning. This separates a single echo, indefinite retention and a complete physical reset.

## A local world

Use discrete ticks and a ring of 2D sites, with D at least 5. Every site carries a static tag, a stationary bit (an L-valued digit on tag A, L at least 2), a right-moving belt bit, and two directed pulse slots. Each slot contains either nothing or a pair of bits (b,c). Allowed tags are mirror, idle, S, E, F, A, N, P, T, J and Q. These are all physical states in one finite alphabet for each fixed L.

At each tick apply the optional Q readout below, scatter at every site, then shift each mobile field one site in its direction. The local rule is uniform and time independent. Mirrors exchange the two pulse slots. At J the stationary bit toggles by the belt bit each tick. Idle and Q sites do nothing during scattering. At other sites process an occupied right slot first, then an occupied left slot. Empty slots have no effect.

* S exchanges its bit with b. E toggles its bit by b. F toggles its bit by c.
* A, N, P and T are archive gates. On right arrival first update their stationary value a. A adds b modulo L. N and T toggle a by b XOR n, with a fresh independent bit n equal to one with probability 1/4. P sets a to b.
* Next, on either arrival direction toggle c by the indicator of nonzero a. On left arrival at T only, finally exchange a with the passing belt bit.

Q is an optional switch. At site i with an archive immediately to its right, Q toggles its stationary bit by the archive's decoded bit if exactly one of sites i−1 and i contains a right pulse. Use the state at tick start. This reversible preliminary operation acts only on Q bits. The complete rule still has radius one.

The random transition is part of the law. It has no implicit accessible seed. If randomness instead comes from another machine, its state also counts in any claimed return. Apart from P each scatter for fixed coin choices is a permutation, including on collisions. Inversion undoes shifts, then actions in reverse order. Coin choices can be sampled in advance for all sites and ticks, so on finite rings without P the transition matrix has all row and column sums one. P deliberately permits merging histories.

Place mirrors at 0 and D, S at 1, an archive at j with 3 ≤ j ≤ D−2, E between S and the archive, F between the archive and D. Use idle elsewhere. A readout variant replaces the last E by Q. Start a single right pulse entering 1, an empty belt (all zeros) and no J. A blank archive (a=0), c=0 and one ready F bit (zero) suffice for an explicit readout. Initial b and all other work bits can be dirty.

## What comes back

The pulse takes x from S by exchange, physically replacing it with b. The E bits toggle by x. A ready bit acquires a trace. At time j−1, counting from zero before scattering, the pulse updates a and takes its decoded value into c. An F register initially zero now acts on that value. At D the mirror sends the pulse back. The F operations cancel in reverse order. At time 2D−1−j the archive clears the added contribution to c. E and S then undo their operations and the mirror at zero restores the pulse orientation. At time 2D every stationary field except the archive, both pulse slots everywhere and the belt return exactly for A, N or P. All joint correlations on the returned fields follow immediately.

There is a stronger check than equality at the end. Locate the pulse on the edge entering its next site. Pair each outward edge with the same edge traversed inward. Off the archive the entire stationary state matches at each pair, and the payload matches with direction reversed. Indeed the mirror starts the pairing, each F, E or S scatter is its own inverse, and on the inward archive crossing the unchanged decoded digit exactly undoes the toggle of c. This holds on either stochastic branch. With Q it holds for an initially blank archive, as justified below. Thus the physical disturbances retrace their sequence. The write itself remains outside that reversal. There is no claim of reversing the full transition law or the history of the surviving archive.

With N initially blank the outcome y = x XOR n predicts a fair x with success 3/4 and is random even for a fixed complete initial state. Both F during the excursion and the archive after it carry y. With P, x is retained indefinitely and controls F again on every later cycle. Its overwrite is a genuine irreversible primitive. An injective implementation on arbitrary old archive bits would have to leave two distinguishable states somewhere for fixed x. A prepared blank removes that ambiguity on the first write. Persistence still requires merging across times, as below.

**Can the archive itself be used after the echo?** Install Q at j−1 from the outset. It toggles by the *old* decoded value twice, as the right pulse enters j−2 and j−1. Both operations precede the write. Q therefore returns exactly, and with a blank archive is undisturbed throughout the first cycle. In the second cycle an initially ready Q displays the retained result for one tick, controlled by the archive even if the result differs from x. For nonblank starts this brief read need not retrace on the inward leg. The checkpoint equality still holds.

With T on an infinite line the returning pulse deposits y on the belt, leaving a blank at the archive. Each new cycle consumes a fresh zero from upstream and produces a new noisy result about the same x. After k cycles results occupy positions 2j+1+2Dr for r from 0 through k−1, newest first. This follows by shifting once on the deposit tick and on every subsequent tick. Everything else returns at those checkpoints. For a concrete use **after** return, choose D < 2j+1 and put a J at 2j+1. On the very next tick the first result toggles that stationary switch. Later the switch counts as another output. A sufficiently large ring implements any fixed finite run before wraparound. Indefinite streaming assumes an infinite blank supply. It does not produce fresh independent source bits.

## When the boundary grows

Let U be all fields available to the decoder, Y the recorded outcome, and p0 the best success at predicting Y from the initial U. For any fixed decoder, its final success is at most

    p0 + Pr[U changed].

On unchanged histories its guess would have been identical initially. The same bound holds replacing the probability by total variation between the two joint laws with Y, by considering the decoder's success event. For U consisting only of blank binary A with a fair source the gain and both bounds on the gain equal 1/2. A complete pathwise reset admits no new usable information. If the source itself is accessible, predicting x already succeeds initially. Even then the fresh outcome at N could only be guessed with probability 3/4 before the draw. Timing, a future control schedule or a hidden reference used by a decoder belongs in U.

A trap is to verify only distributions. Let x and a preparation label z be independent fair bits and initialise binary A to x XOR z. Each field separately looks identical for both labels. One echo leaves x alone and exposes z in A. Even the unconditional joint law of x and A returns. Conditioning on the preparation or tracking an external copy reveals the change. Access to the initial pair already distinguished the labels perfectly. In general identical preparation laws on the entire backward causal region of a readout give identical results, since the same random transition acts on both. Mixing cannot increase total variation, by the triangle inequality. A narrower test of preparation equivalence gives no such protection.

## A sharp lifetime cost

Consider any finite time-homogeneous Markov world sampled once per cycle. Write its full state as (R,A), with archive A of m possible states and everything else in R. Start from s_x=(r_x,a0) for each possible message x with common blank a0. Use one fixed decoder d(A). Call a checkpoint good for x if R=r_x and d(A)=x. Let q_x(t) be the probability that **every** checkpoint from 1 through t is good. Assume first that the cycle matrix has all row and column sums one. Then for any horizon K,

    1 + sum over x unequal to d(a0) of sum_{t=1..K} q_x(t) <= m.

For such an x its good set G excludes the starting state s. Fix v in G. Reverse each length-t path from s ending at v that remained good after departure. With the transposed transition matrix its probability product is unchanged. The reversed path first hits s at t, so summing over all lengths and these paths gives at most one from v. Sum over v, then over x. Each G uses only the archive values decoding to x and the blank contributes separately. For random first outcomes use the same start for each x and further restrict q_x(t) to paths with outcome x. This bounds joint probabilities. Conditional probabilities require division by the outcome probability. For any strictly positive stationary law π, the reverse probabilities from v to u are π(u)P(u,v)/π(v). The same proof bounds the single-message sum by π(G)/π(s). If h different nonarchive states are tolerated per message, the uniform bound per message grows to h times its archive count, provided the start is excluded.

For n bits guaranteed through K consecutive returns this gives m ≥ 1 + (2^n − 1)K. For a single bit, m must be at least K+1. Tag A with L=K+1 realises equality. For x=0 it stays zero. For x=1 its successive values are 1 through K and then zero. More generally if every start is recurrent, a guaranteed nondefault message needs at least K good states even without uniform weights. A first good successor can reach the start again. A shortest path to leave G visits no good state twice, giving a positive-probability exit by checkpoint |G|+1. P evades this argument because the blank for x=1 is transient. The theorem does not constrain an isolated late read with intervening failures.

There is also a capacity cost for *distinct* inputs. With n independent fair source bits X in R, exact return of R, and a mixture of permutations, entropy of (R,A) cannot decrease by concavity. Hence H(A_final | R) is at least H(A_initial | R). Perfect decoding of X from the archive then requires log2 m at least n + H(A_initial | R), using mutual information with R. Parallel binary echoes with blank archives attain n. Spare clocks, garbage and displaced tape cells cannot be omitted from the partition.

## Predictions before running the check

For D=6 and j=3 I expect exact edge pairing for all active stationary bits and payloads at A, N and P, including either N outcome. L=4 should give exactly three guaranteed positive checkpoints. A moving tape should place its first output at 7, usable one tick later. The lifetime sum through eight cycles should never exceed two for three-state matrices with entries in half units and both sums one. Dropping the column condition should permit eight. I expect identical single-field preparations to reveal their label under the correlation test.

After the first checks I added the local Q readout to test whether the result itself can control an action after restoration. For D=6 and j=4 with a blank archive I predict a matching first echo followed by Q showing the old result at tick 14 and resetting at tick 15, even if the next noise bit differs.

## Results and limitations

All predictions passed. The check compares 768 histories, 64 five-cycle tape paths and both delayed readouts. The independent lifetime test enumerates matrices directly, without assuming any gate implementation. Among the 21 balanced matrices the maximal sum was two. Of 195 others, 91 exceeded two and the largest sum was eight. The failures of the proposed bound outside its hypotheses are expected. No check failed. Enumeration covers a small instance and complements the path argument.

The strongest objection is that an archive is part of the observer and writing it is part of the measurement. Under that accounting even a perfectly retraced apparatus leaves a physical change and the total operation fails full reversal. Allowing an exception for a record is substantive. The lifetime theorem quantifies the expense of that exception even when all clocks and environmental traces come back. These are conditional results in an explicitly constructed classical world. Its stable tags, isolated links, synchronised motion, supply of blanks and optional irreversible gate are assumptions. Nothing establishes their universal availability or that all physical preparations admit jointly readable classical values. No heat or energy bound follows without another model.

**Inspection and exposure.** I used my assigned brief, my own calculations and the local files in this directory only. No prior programme work, other investigators' material, network sources or repository contents were consulted. The checks use only Python's standard library.
