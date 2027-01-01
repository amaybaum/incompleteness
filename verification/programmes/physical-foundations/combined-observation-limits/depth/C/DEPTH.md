# C · Can a crew choose a favourable disturbance?

## Result and scope correction

In one eight-case family three restrictions together give exact sum loss **1/8**. Relax any one and the infimum becomes zero. In a broader family I derive a formula for arbitrary stationary supplies with timed cues and returning byproducts. A second test handles active, potentially incompatible interrogations of the first spent carrier. Both positive results require a physical accounting of every available path.

Use the same fair independent old pair, one specimen, one ordinary committed record, independent late request and unconditional scores as before. Each digit alone is obtained exactly. The only specimen port takes at most one packet at each opportunity. Call the selected old digit U and the other V. The first active contact returns $m\oplus U$ for known incoming payload m and changes the specimen, in that order, to

$$
(1\oplus U,\ V\oplus R_t\oplus m).
$$

Keep the flag change, suppression test, exterior construction, clocks and isolated audit from the first experiment. Let $G=\inf[(1-A)+(1-B)]$. Extra resources below are stated changes to the model. No claim of physical sourcing.

The first report's entropy-rate test requires the closed track and independence of exterior resources from that track. Even perfectly independent fair kicks can now give zero loss. The new causes include a cue statistically independent of the kick itself and a byproduct with no useful marginal signal. Also distinguish a bound on elapsed opportunities from a bound on actual contacts. Idle times can be part of a strategy.

## 1. A minimal combination in a fixed class

Install three switches behind the same sensor. Prepare all of the following independently of the target and each other. Supply a stream of independent fair bits, one spare fair bit, independent fair flags $F_t$ and independent pairs of fair noise bits. Each noise pair's product is 1 with probability $1/4$. All switch settings use this same stock. The settings are physical alternatives fixed for the entire trial, outside the crew’s control.

* Use the stream as the successive kicks, or use the same spare bit every time.
* After each active contact return $R_t$ if $F_t=1$ and a marked blank otherwise. Either keep the flag private until contact or announce $F_t$ just before the choice to contact. A noncontact gives no return.
* Capture the **first** active kick in a private latch feeding a public reader. Either store one reading corrupted by one noise product and replay it on every request, or take a fresh product on every request and apply it to the original latch. No direct tap of the latch or noise inputs.

These are local switches. An initially clear occupied bit permits capture only on the first valid strobe. Store its new value by adding old occupancy OR strobe to a fresh blank, swapping it into position and sending the old value down a private exit. Copy the incoming kick into a blank on that first strobe only. The error gate adds the noise product to an output copy. All bit additions are modulo two. In the replay setting retain that copy and supply further copies of it. In the other setting retain the original and route each fresh result out. A prealigned rail supplies the flag before the corresponding choice only in the announcement setting. Clocks, blanks, the private exits and the absence of other sockets are physical conditions of this example. Use one common update and set the switches before launch. All exterior builders, crews and their waste are included.

**Fresh kicks, no announcement, one corrupted reading.** Fix all exterior seeds. No decision before the first contact depends on its private bits. Even giving away every later kick and later flag, the first kick is either known from a clean mark or has best error $1/4$ from the corrupted mark. Apart from the sealed audit, old V enters all later accessible states through $W=V\oplus R_t$ only. U and W are jointly fair and independent of the private supply. The complete conditional ambiguity is therefore the uncertainty of the first kick. At fixed observed marks and independent later stock, compare $(V,R_t)$ with $(1-V,1-R_t)$. The two possibilities have the same W and the same later observations. Their weights already sum over hidden noise inputs, which can differ between them. A clean mark gives one possibility zero weight. Otherwise the smaller mass must be lost. Two zero-payload contacts on different coordinates give U and W. Correct W by the clean reading if present and by the corrupted one otherwise. The exact loss is $(1/2)(1/4)=1/8$. The attaining common record gets both digits right with probability $7/8$ and its equal-prior request accuracy is $15/16$.

| Single relaxation | Successful strategy |
|---|---|
| Reuse the spare bit | Three alternating reads recover the common kick exactly. |
| Announce the flag | Wait for the first 1 among k opportunities, using the last opportunity anyway. Reserve one further contact. Loss is $2^{-k}/4$, including all failures. Unlimited waiting gives almost sure finite success. |
| Renew the noise | Take an odd number of readings and use majority. Conditional on a missing clean return the error tends to zero by the variance bound for independent samples. |

Every further relaxation permits at least one of these strategies. With fresh kicks no fixed finite cap attains perfection in these variants. With positive probability every available flag is zero, and finite noisy reports have positive likelihood under both kicks. An unbounded number of independent noisy rereads alone still gives no exact almost surely finite decision on missed clean returns. These are removal tests **within the eight cases**. They confer no necessity on R1–R5 or on the particular hardware outside this family.

## 2. Timed side information

Here is a sharp enlargement that allows memory, references, byproducts, missed signals and arbitrary choice of the first opportunity. Use a stationary two-sided law on the following private table. The crew enters at opportunity 1. Indices before 1 describe the preparation law only.

| Entry | Earliest access |
|---|---|
| $C_t$ | A finite cue in time to choose whether to probe at t. All pre-contact references and timing information enter here. |
| $R_t$ | The kick in the contact equation. There is no unlisted direct read. |
| $B_t$ | A mark available after an active contact at t. No active contact means no mark. |
| $D_t$ | A finite or countable stream from the spent material when the **first** contact is at t. Its finite prefixes can be collected while retaining the other records. |

Use finite alphabets per slot with explicit nulls. Arbitrary correlations are allowed. The table, the old pair and the crew’s independent seeds have a joint product law. Shared references correlated with the supply belong in the table. The table must be passive. Choices can uncover entries but cannot change them or the future supply. No other path leads from the private apparatus to exterior data. Include any precalibration contact with the specimen as the first contact. If tapping material without such a contact is possible, include that observation among the cues if it is available alongside the others. Exclusive alternatives require separate treatment.

**Timing matters.** The matching result requires every finite cue rule to be implementable and the needed finite observations to be obtainable together. One concrete timing convention uses fixed opportunity ticks $(t+1)^2$, with the cue arriving t ticks earlier and each contact mark arriving one tick after that contact. Two private shift rails, prepared with those spacings, feed the cue socket and the sensor. Only a slot pulse enables a contact. Outside the slots the specimen holds. The next cue cannot be tapped before its public arrival. Any fixed finite controller can wait to a late enough block that the gaps accommodate its computation, transport and memory writes. Stationarity is in opportunity index, independent of the chosen block. The extra time and rail length are paid. A finite first return or a retained latch with its own clocked reader fits this arrangement. General streams require their own compatible reader. A dense fixed clock with an arbitrary last-moment table is not justified by merely allowing a large circuit.

### Finite calculation

For this finite version start with no prior cues. Use n successive opportunities, $n\ge2$, every cue through n and the agreed finite readings of the first spent carrier. Allow time to receive all resulting messages before commitment. Exclude new cues or additional source contacts after slot n. For a first contact at t grant

$$
S_{t,n}=(C_1,\ldots,C_n,\ R_{t+1},\ldots,R_{n-1},\ B_t,\ldots,B_n,\ D_t).
$$

Only the agreed finite part of $D_t$ is used here. Put $L_{t,n}=\min_b\Pr(R_t\ne b\mid S_{t,n})$. The optimum loss over this block, given timely control, is

$$
\min_{\tau} \mathbb E L_{\tau,n},
$$

where $\tau$ stops by $n-1$ using cues received so far. A single last contact costs at least half, so there is no advantage in waiting beyond that. The slot index of the first contact is itself fixed by the cue history once the strategy and its seeds are fixed. For an arbitrary crew fix its extra seeds. Before first contact its history is determined by the cues. From U, W and the granted data, reconstruct the post-contact specimen and reply. At each later slot these and the new public information determine the next command. An idle command leaves the specimen unchanged. Until the last slot, each active command has a granted kick giving the new pair and an available side mark. This induction reaches the input to the last contact. Its reply uses the pre-contact pair. The final kick cannot affect that reply, although its side mark may still be informative. U and W are independent of all granted table entries even with an address chosen from the cues. At each fixed table the two fair old bits undergo just a permutation and a possible bit flip. Thus predicting V costs at least the stated conditional error.

For equality alternate addresses from the chosen time through n with zero payload. The first two replies are U and W. With chronological replies z, every interior kick satisfies $R_{j+1}=1\oplus z_j\oplus z_{j+2}$. All indicated marks are now available. A finite majority table corrects W. This implements a stopping rule and both decoders on one physical record. Compare the stopping cost averaged over all extensions of the current cue prefix with the expected optimal continuation cost. Taking the smaller at each prefix gives the finite minimum. Giving away inaccessible potential outcomes would invalidate the equality argument.

### Unbounded finite installations

Define the fields of information

$$
P_t=\sigma(C_j:j\le t),\qquad
S_t=\sigma(C_j:j\in\mathbb Z,\ R_j:j>t,\ B_j:j\ge t,\ D_t).
$$

Here $S_t$ contains all cues, all strictly later kicks, all marks from t onward and all first-carrier observations for a start at t. Use shift-related versions of the conditional expectations and put

$$
L_t=\min_b\Pr(R_t\ne b\mid S_t),\qquad
d_t=\mathbb E[L_t\mid P_t],\qquad
M=\inf_{t\ge1}d_t.
$$

Then **$G=\mathbb E M$**. In particular a positive gap is equivalent to positive probability that every opportunity has $d_t\ge\delta$ for some fixed $\delta>0$. This is a statement about the prepared side process and access law. It involves no optimization over teams.

*Lower bound.* The enhanced tuple argument gives at least $\mathbb E[1_{\{\tau=t\}}L_t]$ on each first time t after fixing independent seeds. Its event is in $P_t$, so replace $L_t$ by $d_t$. Sum over t. Never contacting or never committing cannot improve this bound. The same reasoning covers arbitrary finite stopping without a common cap. No report at an ideal limiting time is credited.

*Why the crew can target the infimum.* The infimum of $d_j$ over $j\ge t$ increases weakly with t and has constant law, hence stays equal almost surely. The infimum over $j\le t$ decreases weakly and likewise stays equal. Taking the union of the corresponding half-lines shows that each equals the infimum over all integer j, simultaneously at all t. Consequently M is measurable using even the past field $P_t$. It may be random. Replacing it with the smallest value across unrelated preparations can give the wrong answer.

*Finite implementation.* For $\epsilon>0$, the event $d_t\le M+\epsilon$ is past-measurable and occurs at least once in the first T slots with probability at least $1-\epsilon$ for sufficiently large finite T. Approximate its indicator by a finite recent-cue table and a best $S_t$ decision by a finite side-data table, each with mismatch probability below $\epsilon/T$. Such approximations hold because events approximable in probability by finite cylinders form a sigma-algebra. Complementation preserves error, and a countable union first reduces to a finite union up to arbitrarily small mass. Shift the same tables along the T slots.

Start late enough to collect the needed cue history. Pick the first approximate hit and use an arbitrary fallback at the end if none occurs. Except on probability at most $2\epsilon$, the selected index has $d_t\le M+\epsilon$. Its selection event is past-measurable, so the ideal posterior decision costs the expectation of this selected $d_t$. Substituting the implementable finite decision adds at most $\epsilon$ by a union bound over T. Alternating contacts supply every required finite part. Let $\epsilon$ decrease to zero. No unbounded memory or exact knowledge of the infinite past is required on one run.

### Attempts to break the result

* **Unrelated preparations.** With probability half the crew is always told each upcoming fair kick, otherwise never. The mode is public. The global lowest error is zero but $G=1/4$. Redrawing the mode independently at each slot instead gives zero infimum.
* **Every finite opportunity imperfect.** Let the public cues be independent fair digits and let k count the consecutive ones ending now. Give only one reading of the first spent carrier with crossover $2^{-k-1}$ on a fresh fair kick, using noise independent conditional on the cues. Then $d_t=2^{-k-1}>0$ almost surely at every t. Disjoint blocks show arbitrarily long runs occur almost surely, so $M=0$. Waiting for k ones makes the loss arbitrarily small. No almost surely finite first contact has zero loss.
* **Recycled waste.** Take independent fair kicks and $B_t=R_{t-1}\oplus R_t$. The first mark alone is useless even given later kicks. The second mark and the kick recovered by the third alternating read reveal the first kick. Tracking the first departing object alone misses this route.
* **Nonarrival.** With fresh fair kicks, a retained first kick of 1 produces a pulse at delay j with probability $2^{-j}$ for $j\ge1$. A 0 never produces one. At cap n, a pulse means 1 and silence is best called 0. The unconditional loss is $2^{-n-1}$. No finite silent history certifies 0. A clock and an actual monitored output are essential.
* **Incompatible ports.** Let a retained carrier offer either a fair Z or $Z\oplus R$ and be spent on use. Each alternative costs half for predicting a fresh fair R. A table granting both would predict zero error. Installing a second collector before destruction changes which observations coexist.

## 3. When the spent carrier answers active questions

For this separate extension use fresh fair kicks with no advance cue. The only extra route is a powered reader of the first spent carrier, independent of other starts given its kick. Permit any finite feasible decision tree of interrogations, with all timing, missing outputs, resets, hidden memory and consumption reflected in the conditional response laws. Its operation can coexist with the two ordinary reads of U,W. Ordinary future randomness including later kicks is independent of this experiment. Fixing it and U,W just selects a policy. Conversely a chosen tree can be implemented alongside the two reads. The exact sum loss is therefore the optimal equal-prior error for the two possible response laws of this reader. This conclusion needs the stated realizability and independence. It does not combine incompatible ports.

At a history and chosen action let the conditional next-label probabilities under the two kicks be $p_i,q_i$. Complete the law arbitrarily on prefixes impossible for that kick. Write $b=\sum_i\sqrt{p_iq_i}$. Define an auxiliary path law Q taking label i with probability $\sqrt{p_iq_i}/b$ when $b>0$ and arbitrarily when $b=0$. Multiply the successive b's along the path to obtain H, starting at 1. For terminal probabilities $P_x,Q_x'$ under the actual kicks and best terminal error e, multiplication gives

$$
a=\mathbb E_Q H=\sum_x\sqrt{P_xQ_x'},\qquad
2e=\sum_x\min(P_x,Q_x'),\qquad
2e\le a,\quad a^2\le4e(1-e).
$$

The last bound is Cauchy applied to square roots of the smaller and larger masses. A branch with disjoint support contributes zero regardless of how the auxiliary path continues. The auxiliary law is a calculation only.

**Sharp survival test.** A uniform gap exists exactly when some $c,\eta>0$ give $Q(H\ge c)\ge\eta$ for every feasible finite tree. Sufficiency gives $G\ge(c\eta)^2/4$. Conversely if $G>0$ then $a\ge2G$ and $0\le H\le1$ give $Q(H\ge G)\ge G$. Truncating an unbounded finite stopping procedure and charging all unfinished cases as failures preserves a uniform exclusion in the limit. The criterion uses conditional laws of the **joint history**. A chance of extremely informative paths alone is insufficient. For example a public switch drawn only after the first contact may block all readings of the spent carrier with probability one third and otherwise allow unrestricted fresh readings. Even arbitrarily good discrimination on the active branch leaves loss at least one sixth.

Suppose the entire menu consists of successive independent binary rereads with any finite prefix available. For crossover $\nu_j$ at read j set $s_j=1-2\nu_j$. The factors are $\sqrt{1-s_j^2}$. Reading the full prefix dominates stopping early. The gap vanishes exactly if some $|s_j|=1$ or $\sum_j s_j^2$ diverges. Indeed $x\le-\log(1-x)\le x/(1-x)$ for $0\le x<1$. When $s_j=1/(j+1)$ starting at 1, the squared product through n is $(n+2)/(2(n+1))$, giving $G\ge1/8$. For $s_j=1/\sqrt{j+1}$ it is $1/(n+1)$ and loss tends to zero. Replays of a single corrupted bit have factor one after the first reading. Treating them as independent rereads would reverse the diagnosis.

## Verification and boundary

The standalone Lean file proves the paired intervention, bilateral influence, preservation of the collision under a common continuation, the optimal finite weighted loss with abstentions, recovery of every interior kick and finite affinity inequalities with exact integer-scaled root weights. In particular the protected switch table has 4 unavoidable errors in 32 equiprobable cases at fixed U and initial packet, even with the enhanced view. Its 18 printed statements use at most `propext` and `Quot.sound`. Physical factorization, the stationary selection argument, general probability statements and the passage to limits are paper arguments.

The Python check compares microscopic adaptive optimization with the separate stopping calculation. It includes 728 weight assignments, all eight switch settings at three slots and three reads, the run example with its unobserved earlier run integrated out, joint and separate access to two ports, rational response trees and pulse censoring. A preliminary set of six worlds produced too few distinct optima because its side records separated the relevant alternatives. The retained set includes conflicting alternatives. These finite checks do not infer the absence of other paths.

I would require an account of which cues precede the first physical interaction and which byproducts can actually be collected together before applying any numerical exclusion. The three restrictions above are minimal only under their declared switch choices. General active control of the supply before the first interaction remains outside these two tests.
