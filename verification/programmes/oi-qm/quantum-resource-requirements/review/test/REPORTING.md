# What the autonomous error condition must include

This note is part of the non-author E review. It gives a counterexample to an observable-history interpretation of E lines 46 and 209–219. It does not contradict the stronger assumption that the filtration includes the actual reporting errors. The autonomous state machine is deterministic outside at most three exceptions, as required. No error feeds back to that machine. The reporter has hidden memory. A memoryless reporting channel would exclude this construction.

## A deterministic improvement and the valid stochastic bound

Write \(X_t\) for the machine bit, \(Y_t\) for the displayed bit and \(F_t=1[X_t\ne Y_t]\). Let \(B,r,N,L,K\) have E's meanings. Call a window clean when none of its L transitions is exceptional. At least \(C=N-L+1-rL\) windows are clean. Each exception invalidates at most L windows. The truth bits of a clean window are fixed by its start state even if two windows lie in different segments. Hence if \(C>B\) there must be a repeated true window. With at most K flips anywhere its observed distance from its mate is at most \(2K\). A sufficient length is
\[
                     N=B+(r+1)L .
\]
This is 576 instead of 771 for the proposed numbers. E's length is sufficient. The improvement exploits the same deterministic rule throughout all segments.

At the original length 771, rejection requires every reported pair to have distance greater than eight. For each start state at most one clean window can contain at most four reporting flips, or the triangle inequality forces a close pair. Thus at least \(260-64=196\) windows contain at least five flips. Each flip occurs in at most 128 windows, so rejection implies at least \(\lceil196\cdot5/128\rceil=8\) flips. This is a necessary condition, with no claim that eight suffice.

If for each t
\[
 \Pr(F_t=1\mid\mathcal F_{t-1})\le 10^{-5},\qquad
 F_0,\ldots,F_{t-1}\ \text{measurable in }\mathcal F_{t-1},
\]
iteration on every specified set of j indices bounds the chance of all j flips by \(10^{-5j}\). A union bound gives E's \(2.241025410624\cdot10^{-13}\) at \(j=5\) or \(2.986008687511518\cdot10^{-22}\) at \(j=8\). It is sufficient to require the hazard bound given the actual flip history. One stronger physical version requires the bound conditional on the entire true bit string and earlier errors, assuming no reporter feedback. A weaker alternative sufficient for E's original union is a bound on each joint probability for five specified indices. These are separate transfer assumptions from the two calibrations on known bits.

For power, E legitimately conditions on reported past alone. For a fixed pair of windows and positive lag, the earlier comparison bit is already reported whenever the later one arrives. With both bit probabilities bounded above by .55 the conditional chance of mismatch is at least .45. In addition to E's union over eight possible unconstrained positions, the mismatch count stochastically dominates a binomial with 128 trials and success probability .45. For example, sample the binary mismatch at each later bit by a fresh uniform draw, with the interval of length .45 always giving a mismatch. The reported process can be generated with its original conditional laws in this construction. This gives a sharper bound using the binomial lower tail at eight before union over pairs. The null and power conditions involve different filtrations.

## Failure if only the displayed history and current genuine bit are conditioned on

The following construction has the exact rate
\[
 \Pr(F_t=1\mid Y_{<t},X_t)=e,\qquad e=1/6{,}400{,}000 ,
\]
for every positive-probability displayed history and current genuine bit. The same per-value law holds on independent known-input calibration trials. Despite the smaller rate, at least \(6.07\cdot10^{-10}\) of measurement runs reject the autonomous model. This is far above E's individual autonomous probability allowance under the weaker reading. It is not a refutation of the overall numerical family allowance, which has slack from other arms.

Use zero-based times 0 through 770. A fixed 64-state machine starts at 0, emits the bit of the following word indexed by its state, and advances by one modulo 64.

    0010010001001110011111110011100100010111001001001100010110001001

At an exceptional time t a phase assignment a means emitting the bit at \((t+a)\bmod64\) and setting next state to \((t+a+1)\bmod64\). The following schedules produce words A and B, where the letter B here denotes a word only.

* A assigns 49 at 104 and 16 at 217.
* B assigns 43 at 434, 15 at 547 and 52 at 666.

Let s be 331 and let D be the positions before s at which A and B differ. The word \(y=A_{<s}B_{\ge s}\) has minimum pair distance nine over all 207,046 pairs of 128-bit windows. D has 129 members and begins at 105. These finite statements are reproduced by splice_verify.py using mismatch prefix sums at each lag, separately from the integer-window search in splice_search.py.

For each \(t\in D\) other than the first, form a decoy \(A^{(t)}\) with exactly one more output flip at t in A, and unchanged next state. This is another allowed exceptional transition. Choose the machine's intervention schedule privately, giving B probability \(p=1/257\) and each of the 128 decoys probability \(2p\). All schedules use the same transition function and initial state, at most three exceptions and no reporting feedback. The reporter need not be told the private schedule. The first differing true bit reveals whether the true word is B, since no decoy changes that bit.

Use ordinary independent flips of probability e except for the following rule. At a later \(t\in D\), if the displayed prefix is \(A_{<t}\) and the true current bit is \(B_t\), only B and \(A^{(t)}\) are possible. In this context force the flip for B. For the decoy, use probability
\[
            e\left[1-\frac{1}{2(1-e)^{k-1}}\right],
 \qquad k=|D\cap[0,t)|.
\]
All these probabilities are between zero and e because \(1\le k\le128\). No future true input is needed. All words and schedules may be hardwired in the reporter, whose memory does not affect the tested machine.

To verify the claimed observed-history law, in that context the B path has joint mass \(pe(1-e)^{t-k}\). It needed the first ordinary flip, all forced flips and no spontaneous disagreement elsewhere. The decoy has joint mass \(2p(1-e)^t\), since all earlier true bits equal the required displayed prefix and the unusual branch was never taken. The ratio of the former mass to the sum is \(q=e/(e+2(1-e)^k)\). The adjusted decoy probability equals \((e-q)/(1-q)\). Thus the conditional flip probability averaged over these hidden histories is exactly e. Every other observed context already uses e. The true previous bits or previous flips reveal information omitted from the weaker conditioning. For instance at a later trigger the earlier genuine disagreement identifies the forced path.

The specific rejected record y occurs on the B path with probability at least \(pe(1-e)^{771-129}>6.07\cdot10^{-10}\). Independent calibration at rate e passes with probability \((1-e)^{6{,}400{,}000}\ge1/4\), since \((1-1/m)^m\) increases for \(m\ge2\) by differentiating its logarithm. The joint event therefore still has probability over \(1.5\cdot10^{-10}\). The setup test does not restore the claimed reporting tail under this reading. One fixed causal reporting rule suffices. Disable all special behavior unless the genuine prefix agrees with one of the allowed true schedules through the current tick. No science prefix is removed by this change. A calibration consisting of constant known-bit blocks never agrees with the prescribed nonconstant initial motif by the first possible trigger, so all its trials use independent e-flips. The same holds if each calibration test starts fresh. The gate may check the last t+1 genuine bits at every candidate trigger, using a counter started with the block. The reporter need not read a test-mode label or the private schedule. This construction requires memory in the reporter and does not claim that such an adversarial reporter describes ordinary laboratory hardware.

**Required repair.** State the conditioning sigma field explicitly, including prior actual flips, or adopt a physically stronger reporting model with independent faults across ticks conditional on the true trajectory. Keep transfer of the conditional bound from calibration as an independent premise. If this was the intended meaning of “condition in time order”, no change to E's probability is needed. A test of reported bits alone cannot supply it.

## Verification of the probability adjustment

The follow-up prefix_flow.py independently propagates integer probability masses of all 129 genuine schedules along the one relevant displayed prefix. With \(m=6{,}400{,}000\), each time-t prefix mass has denominator \(257m^t\). At a forced context the B mass b contributes \(mb\) flip numerator units for the next denominator instead of b. Subtracting the extra \((m-1)b\) from that time's decoy flip numerator balances the rate. The procedure checks nonnegativity, agreement with the analytical adjustment, and the correct aggregate hazard for all 460 positive-probability pairs of time and current true bit along the relevant prefixes through time 330. Once the prefix differs or the splice has been reached all further flips have rate e by definition. It recovers the reported probability lower bound without sampling. These controls test this explicit reporter. They give no estimate of any real laboratory error law.
