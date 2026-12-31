# C · A collision, a durable copy and a misleading first arrival

Independent first return for WP-2 #2153, #1973 M1 and M4.

**Exposure.** I received the adversarial brief, the common protocol, the supplied issue record (about #2151) and the named portions of the two prior records, including the earlier controller, copy correction and reuse tests. No access to the other current leads' work, scientific communication with them, external material or prior conversation. I wrote PRETEST.md in stages while reasoning, all before the first program test. The last section predicts the strongest physical construction. The sharper finite-opportunity timing bound below came after the first timing check.

**Main results.** A reversible velocity exchange can make two surviving copies and return the same specimen in five ticks. All moving slots can be full. Even the positions and identities at the end then give no clue which collision occurred. A clean version changes just the outside answer bit in the moving frame. In a comparison law with the same data contacts there is a half bound for any separately certified release. Scoring the first among recurrent, transient opportunities can instead approach certainty. This is a different test requiring careful handling even in the comparison law.

## 1. Law first

Use the complete law in PRETEST.md. On the two-sided line, every site applies its fixed material symbol first. Every moving slot then translates one site right, at every integer tick. The three straight lanes have names T, D, B. Write L and R for transverse lanes 0 and 1. The names specify locations, with no privileged input. Empty slots pass through longitudinal transport like any slots. H exchanges q and p. C(i,j) adds q of i into q of j and p of j into p of i. A missing participant suppresses that contact. F(i) runs C(i,L) and then C(i,R) wherever present. It is a single tile acting on a radius-one group of lanes, with no other action there. The two additions commute.

On a drift tile the comparison law R has no transverse motion. J lets a lone particle move by its q modulo two but jams two particles. E lets each particle advance by q. On attempted entry into a stationary particle, both stay and exchange velocities, each retaining its own p. Two moving particles pass one another, changing places. The exact full-occupancy consequence of E for L and R is

    ((a,l),(b,r))  →  ((b,l),(a,r))     if ab = 0
                    →  ((1,r),(1,l))     if ab = 1.

Only the last case exchanges identities. This rule conserves particle count, the number moving transversely and the multiset of p during drift. No energy conservation claim for driven data contacts follows. Drift is an involution even on vacancies. Every other local letter is its own inverse. Undoing a whole tick would first translate left, then apply the same local letters. The forward law does not supply a leftward control. Untidy installations and wrong inputs require no controller to resolve a collision.

The difference J versus E on a full cross section is solely the drift collision rule. In particular the experiment does not postulate a command to read a meter and then choose between C and idling. The **extra physical hypothesis** is that the ordinary visible data bit serves as the transverse velocity in a drift region. H and C can therefore affect later motion. Elastic exchange here is a specified discrete microscopic rule. It has no derivation from more general principles. The distinction between a bit that drives motion and one that cannot is substantial.

The apparatus is a finite string of occupied tile sites with those symbols, remaining sites absent or idle. Each installed tile has an arbitrary pair of data bits, its q supplied and p fair independent like those on every moving particle. Neither bit couples in this model. All q, occupations, lane structure and symbols are supplied in advance. The product law is on every p. Analytic identities below hold pointwise except where probabilities are stated. Tile labels cannot be reprogrammed, manufactured or read as hidden state by this law. No interaction makes or fills matter from an empty site. This is autonomous operation after installation, with an externally supplied installation. The clock is the common discrete propagation law. There is no additional clock, scheduler, actuator, power register or fuel in the state. Free translation and indefinite operation of a tile are idealizations. Count prepared symbols, biased visible digits, vacancies, particles, travel, ticks and output space. No cost in physical energy units can be inferred.

## 2. Five ticks in the filled lattice

Put the named specimen in straight T at coordinate x with (a,u), any supplied a. Initialize both transverse q to zero, p to l,r. These are two ordinary visible blanks. D and B may have any contents. Use these five successive tiles in E.

| Tick | Tile | T | L | R |
|---|---|---|---|---|
| 0 | input | (a,u) | (0,l) | (0,r) |
| 1 | H(T) | (u,a) | (0,l) | (0,r) |
| 2 | C(T,L) | (u,a+l) | (u,l) | (0,r) |
| 3 | drift | (u,a+l) | (0,l) | (u,r) |
| 4 | C(T,L) | (u,a) | (u,l) | (u,r) |
| 5 | H(T) | (a,u) | (u,l) | (u,r) |

For u = 0 the transverse particles rest. For u = 1 one hits the other. Neither changes position relative to the frame. This matters because the second C must see exactly the original l to remove the first kick. It sees a cleared visible lane in both cases. The old T particle exits at (x+5,T) with both bits exact. No choice of release time, postselection or external computation is involved. Every attempt delivers, and both exterior marks are correct. The future C(R,L) resets L completely and leaves R at (u,r+l). A later C(R,B) with a visible zero in B writes u into B. Every such use as a source leaves q of R intact. Repeated use can affect p of R.

With q of L initially t and q of R zero, the final visible pair is (u,t+u), still sufficient. With q of L zero and q of R **one**, the final T is (a+u(l+r),u) and q of R is u. Restoration then has probability 3/4. Remove R entirely, and supply B at visible zero as an arrival detector by C(R,B). Only u = 1 sends a particle into R. Absence still gives q of B zero at the appointed time. B is correct for every start, but T is (a+ul,u), again restored on only 3/4. This explicitly counts nonarrival. One cannot condition on the actual microscopic success by looking at B alone.

After tick 4, releasing too early leaves (u,a), which coincides with the input only for u = a. An idle delay after tick 5 leaves every answer intact. Two consecutive drifts in place of one cancel. So does a second immediate execution of the five-tile word, which is a palindrome of involutions in the moving frame. The second execution erases the two answers. In J at full occupancy or in R even a single execution gives identity.

This is a failure of protection with a fixed external word. On the tested inputs the effective collision exchanges only visible coordinates. On general states no unconditional permission to exchange just these coordinates has been assumed. Freezing the actual elastic collision on a proposed path would still require just such a nonreciprocal exchange. A replay test whose frozen contacts must be H,C cannot excuse that extra operation.

## 3. Reset while a later recipient keeps the result

For distinct straight lanes X,Y use this six-tile sequence in E, with q of L and R initially zero.

    C(X,L), drift, C(R,Y), drift, C(R,Y), C(X,L)

Write a for q of X and w for p of Y. The two drifts move a over and back as a velocity exchange with zero, without moving either particle. The two C(R,Y) use source q values a then zero. They add w to p of R twice, cancelling. The two C(X,L) use the same p of L, also cancelling. Thus the sole change is adding a to q of Y, even if all hidden values are adversarial. Call this sequence A(X,Y).

H(T), A(T,B), H(T) takes eight ticks and adds u just to q of B. Initialize B and D visibly zero. Continue with A(B,D) and A(D,B). At tick 14 both copies exist, and at tick 20 B is reset. The only change to **all** bits of the five moving particles is that D now reads u. T is untouched after tick 8. Every p, even that of the output, is back. The device has 20 installed tiles and five occupied moving lanes. It can deliver T at tick 8 while keeping a usable mark and relaying it without a further contact with T. There is no herald error and the yield is one. Another receiver can use the answer by the same physical addition. Erasing every change including the sole record would preclude the claimed retained evidence.

Successive prepared frames at consecutive sites can traverse the same installation one tick apart, indefinitely given the corresponding material and space. Translation and the local rule separate these frames exactly. A finite train of n frames reaches its last output in 20+n−1 ticks from entry of the first. No programmed dependence between frames or clean manufacture of new visible blanks is demonstrated. On this line there is no literal return to the same axial coordinate. One can apply consecutive copies of a module to the **same** particles. Reapplying the eight-tile operation to its own input frame toggles the answer back to zero. If the line were instead closed into a periodic track of 20 columns, an isolated frame would return to its starting locations with the indicated changes, and its second circuit would erase D. That is a change of boundary, not the initial line. On the infinite line the particle cannot return to its original address because each tick moves it one site to the right. Demanding identical contents of the entire starting cross section, or of the channel containing the stored bit, also changes the question.

## 4. Separate attacks on routing and heralds

**One vacancy.** In either J or E place a lone meter initially at L with q = 1 and p = v, and B,D visibly zero. Run

    H(T), F(T), drift, F(T), H(T), C(L,B), C(B,D).

Its intermediate q is 1+u. Hence u = 0 sends it right, while u = 1 keeps it left. The second F finds the meter in either position and reverses the first F on the bits. At tick 5 both T and the meter have their original bits. The meter's location still records u. At ticks 6 and 7 B and D each acquire q = u. A missing contact leaves the supplied zero. Both marks survive on their straight lanes in idle future regions. A meter on the opposite starting side or the other detector reverses the decoding. With even drift count the result loses dependence on u. With q of the meter initially zero the final detector never receives a visible one. A positional indication may remain even then. If the meter is absent throughout, the two zero reports certify nothing.

Forcing either spatial route regardless of the temporary q gives that route and its constant reports on **all** starts. Actual route membership cannot be recovered under that forcing, even though it is encoded on the real runs. The path implication from #2152 fails. Adding a second drift before reversal also hides the history of the first motion, and route replay can fail without a win. The empty neighbouring slot and the specified propagation law are resources. The filled E test removes the need for the vacancy.

**An actual herald.** Initialize (q of L,R,D,B) = (0,1,1,1), with p of L,R equal to v,w. In E perform

    H(L), drift, H(T), C(T,L), H(T), C(L,B), C(R,D).

The drift gives q of L,R equal to 1,v and p of L equal to vw. The output B reads u, D reads 1+v, T holds (a+vw,u). The accepted half D = 1 has zero error for either u. On D = 0 the error is 1/2. Overall success is 3/4. D is a real mark that can drive a subsequent C, with both classes delivered. No automatic removal of rejected frames is implied. A string of n fresh frames has all n heralds positive with probability 2^(-n) and zero conditional error. A physical conjunction or sorter is a further task. This is a control on rare scoring.

**A failed reuse.** Instead run H(L), drift, C(D,R), drift. The successive transverse inputs to drift are (v,1) and (1,v+1). Exactly one exchanges the two p entries. R is now (1,0), irrespective of the prior hidden inputs. H(T), C(T,R), H(T), C(R,B) then delivers correctly on every start. Changing the donor to zero reduces restoration to half. Directly running these eight tiles a second time on their own output gave zero simultaneous wins in all 64 tested starts. The first output has used the calibration. The clean sequence in §3 avoids this weakness.

## 5. Which timing claims survive in R?

In R all addresses, vacancies, encounter times, failure to arrive and sequence of actually applied contacts are determined by the supplied structure. Likewise in J on a completely full moving lattice. Even the actions of an installed internal controller belong to the resulting fixed H,C word. The standard fair-start proof in #2152 CONTACTS §3 then applies to every fixed finite cut. For a finite relevant stock, fixing all exterior q leaves two equiprobable current T states. In this model the frame dynamics alone suffice, and unrelated frames are independent given the supplied structure. Extra finite pooling and arbitrary ideal end decoding do not strengthen the score. Success in the present task implies the complete current pair (a, predicted u), so the half bound applies. Mere knowledge of old u gives no such success.

This argument does impose a physical restriction. Structural symbols and transport in R have no coupling from the data lanes. There is no derivation that all motion must satisfy it. Changing that one part can defeat the bound. Even in R, no passive observation of an earlier q followed by an independent choice at a later time has been granted.

**Operational release test.** Suppose each actual first delivery at time t is identifiable by exterior evidence at that cut. Require a separately readable answer there. The delivery events are disjoint. Apply the fixed-cut bound to each event and sum over finite times. The conditional ceiling is 1/2 on any positive accepted collection so certified, however rare. Nonarrival does not count as a success. No internal path replay assumption is needed here. Alternatively, if a released T and retained evidence are stable and cumulative delivery up to time t can be read outside at t, apply the bound at t and take increasing finite horizons. This also handles unbounded completion time. This argument requires identifiable retention of the successful delivery conditions. It supplies no score at a putative infinite terminal instant. Further reentry that overwrites evidence or changes the released T requires a new cut.

**A tempting weaker test.** At m predetermined times let an exterior condition be true or false and let a guess be available from the current exterior. Score only the first true occurrence, even when no surviving instrument distinguishes it from a later repetition. The judge needs no stored explanation in that scoring rule. The best possible conditional success for this weaker test, allowing at most k affine flag bits per opportunity, is

    1 − 2^(-min(m,k+1))

for m ≥ 1 and sufficient apparatus width. It is 3/4 even with one physical flag bit and two opportunities. This concerns an analyst identifying the first occurrence, **not** a successfully constructed first-arrival latch.

Proof of the upper bound. Freeze independent choices. Let S be the mass already counted, N the new first hits, e the incorrect mass among those new hits. At the current cut all true flags together have mass at most S+N. At most half this total can be correct, so N−e ≤ (S+N)/2. Thus the next accumulated mass is at most 2S+2e. Starting from zero, the total accepted mass after m times is at most 2^m times total errors. Separately, the first opportunity with any positive hits has hit probability at least 2^(-k), since the k tested affine bits are uniform on an affine support. At least half of this mass is wrong. Total acceptance is at most one. Both inequalities survive independent mixtures. The second also works at countably many times. Even without a common k, the earliest positive event forces positive error. These arguments require exterior conditions and guesses at the individual cuts, with no hidden-dependent prefilter.

Construction. Take d = min(k,m−1) auxiliary lanes with visible zeros and hidden vector v. Supply a visible one in D. The specimen T is (a,u). At time zero expose all v by H on the auxiliaries, accept if all zero and guess one from D. Here “time zero” means the first checkpoint after those d actions. Undo. At checkpoint j from 1 through d, apply C(j,T), H(j), C(D,j), then H to each auxiliary of index greater than j. T is still (a,u) because the source q in C(j,T) was zero. Lane j reads 1+v_j+u. Accept if all the exposed later v are zero, using lane j as the guess. Undo each checkpoint before beginning the next. The last condition is empty and always true. The entire timed list, including reversals, takes d(d+1)+6d local letters. Extra times can be ignored. Each fixed checkpoint has half success among its hits. On a **new** hit after the first checkpoint, v_j must be one because the preceding opportunity was missed. Thus every such guess is correct. Only v = 0 with u = 0 fails. The construction needs d+2 lanes, fitting the original five for d ≤ 3. Unbounded sharpness uses the explicit width extension of R allowing additional straight lanes with the same H,C rule. It does not follow at fixed width from more time alone.

The earlier, slower pretest scans every vector x, exposing v+xu by applying C(j,T) for each set x_j and then H on every auxiliary. Each all-zero event has probability 2^(-k), conditional success 1/2 with guess one. After reversal, toggling a one on B by another one in D gives fallback zero. The same single starting pattern is wrong in the first-hit accounting. Here 2^k+1 opportunities and k+3 lanes suffice.

**Why the score is misleading.** For k = 1, let v be the first hidden auxiliary bit. Retain its first exposed q by C(L,R) into a genuine blank with p = r. Undo H(L), then use C(L,T), H(L) for the next consultation. The retained prior q is v and the new signal is v+u. But T is now (a+r,u). Even when both signals identify u, restoration fails half the time. A clock that knows earlier nonarrivals, a destructive one-shot detector or a sorter capable of rejecting reentries must be included in the tested law. A sequence of transient opportunities can be scored as if a first hit were known. This leaves unanswered who can act on that first hit while retaining the evidence. Under identifiable disjoint release the half bound already excludes such an improved score in R.

## 6. Checks and limits

Run `python3 -I -B check.py` and compare with check.txt. All checks are exact. Each particle in the calculation has a passive identity. Common translation is tracked by the step count. Data bits of spectator tiles are factored out since no letter changes or consults them.

* The 100,000 involution cases are all 5^5 occupancy and bit patterns times 29 common letters and three drifts. Arbitrary tag names amount to renaming the initial occupied lanes. The two C contacts of a fan are evaluated before any translation.
* The controls use all 64 choices of a and five p. A temporary H then C gives (u,a+v) and (u,v). Restoring only H leaves (a+v,u). Full reversal removes the evidence. A further physical copy with hidden b before reversal leaves (a+b,u). The stipulated switch offers both fixed schedules, the correct conditional choice and its complement. Only the correct conditional choice always writes the answer in that control. It is an added primitive.
* The lone-meter test uses both possible initial sides, both detector sides, both initial meter q, every active p, both a, three laws and zero through three drifts. The first attempt incorrectly expected total identity when the meter was missing. Even with both visible outputs zero, the final C(B,D) changes p of B by p of D. The corrected 16 cases check this explicitly.
* The full test iterates all 1,024 five-particle states, restricting assertions to the indicated initial q. All six ordered straight-lane additions, the short and clean circuits, direct reuse, adverse starts and delays are tested in their stated domains. Calibration includes all 64 starts per indicated visible setting. These are checks on particular constructions. They imply no minimality.
* The slower timing scan covers k = 1 through 7, factoring out unused p of the two donor and report lanes. The nested construction covers d = 0 through 7 with all p and fixed initial q. Width varies explicitly for these two scans. The analytic inequalities handle arbitrary finite supports of the stated kind. There is no simulation claim about unlimited time or size.

These are conditional contrasting completions and a challenge to the operational definition of release. The obstruction depends on the comparison law and the stock assumptions. The wins depend on actual kinetic coupling. Neither identifies a mandatory physical law, constructs the apparatus from unprepared stock, or settles the other premises of the earlier exclusion.
