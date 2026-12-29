# S2: when can an insider always defeat selective protection?
## Answers first
1. "No classical law can protect" is FALSE. A uniform, local, one-to-one, finite world with perfectly clean, freely copyable memory protects a record completely until a deadline (clock world, W2).
2. The strongest true statement I can prove is conditional on one number. Let d = the chance that "ask s, show the answer, put the record back" fails to put it back. Then one early transcript serves every late question with loss at most
   **min over k of [ sqrt(ln2 J/(2k)) + (k-1)d ] <= 1.5 (ln2 J d)^(1/3), and also at most (m-1)d** for m questions. J <= H(U) is the bits about U in the record. d=0 with enough time: no protection at all, even for infinitely many questions.
   It needs no finiteness, linearity, one-to-one law, energy, lattice, equilibrium or independence of the apparatus.
3. Hence protection with gap g needs **d >= max( g/(m-1), 8g^3/(27 ln2 J) )** per question, or no early reach, or too little time.
4. Equal preparations defeat protection without any putting back: with c equal records, gap g survives only if **c+1 <= ln2 H(U)/(2g^2)**. This holds in every world, classical or not, protecting or not.
5. Where d comes from: unknown bits. If the insider lacks only h bits (unknown part of fresh cells that kicks the record, or waste gone to the surroundings) and has the contacts to correct what is known, then d <= 1-2^(-h). Dirty memory protects only if the dirt is forced to react on the record. Clean memory defeats protection only if the record can also be put back in time.

## Statement and proof (PROVED)
**Objects.** One probability space: U; r = joint state of the record and of all apparatus used again; fresh batches X1,X2,...; any joint law, correlations allowed. "Ask" M(s,i) acts on (r,Xi), leaves a kept display y_s(r,Xi), and leaves r as it was except on an event Bad(s,i) computed at the starting state, P(Bad)<=d. It touches neither later batches nor kept displays. Late answer Z_s; payoff w_s(U,answer) in [0,1].
**Assumptions.** (A1) reach: M(s,i) is available before s is known, and (U, y_s(r,Xi)) is within e (total variation) of (U,Z_s). (A2) time for the asks made. (A3) putting back up to d. (A4) displays are kept. (A5) the late s is independent of the start. (A6) the insider knows law and prior and has cells and time to compute a best guess (only for part b). (A7) the world has one joint state r.
**Theorem 1.** (a) m questions asked once each give one transcript N with loss <= (m-1)d+e for every s at once. (b) For every k>=1, at most k-1 fixed, non-adaptive asks give N with loss <= sqrt(ln2 J/(2k))+(k-1)d+e for every s at once, where J = sup I(U:displays) <= I(U:r,X) <= H(U).
*Proof.* Ideal run: display i is Yi = y_{s_i}(r,Xi) with r the starting value. The real run equals the ideal run unless Bad(s_i,i) occurs for some i before the last ask. The first failure of the real run happens while r is still the starting value, so it is a failure of the ideal run; the chance is <= (j-1)d for j asks. No independence was used. A payoff in [0,1] changes by at most the total variation. (a) In the ideal run each y_s is itself in N.
(b) Before stage i, if some s has I(U : y_s(r,Xi) | N) > J/k, ask it. By the chain rule k such asks would give more than J, so this stops with j<=k-1 asks, and then I(U : Y_s | N) <= J/k bits for every s, Y_s being the answer the next batch would give. Let Y' be drawn from the law of Y_s given N alone. The relative entropy between (U,N,Y_s) and (U,N,Y') equals this information, so by Pinsker their total variation is <= sqrt(ln2 J/(2k)). Hence Y' earns at least late payoff minus that minus e; the best fixed guess from N earns no less than the random Y'. Add (j-1)d for the real run. QED
*Closed form.* Put k = ceil(x); the loss is <= sqrt(ln2 J/(2x))+xd; its minimum over x>0 is 1.5(ln2 J d)^(1/3). (a) and the closed form with e=0 give answer 3.
**Corollary 1 (equal preparations).** Records r1..rc equal in law and independent given U: ask i uses record i, nothing need be restored, d=0, k=c+1. Neither A7 nor restoration is used, only that kept displays have a joint law.
**Corollary 2 (several insiders, late builders).** The list of asks is fixed beforehand, so insiders may ask disjoint parts with no talk, one after another, and combine; order and authorship do not enter the proof. An insider built later only needs N.
**Lemma 1 (undo by repeating).** Region (record+apparatus) finite and sealed, contact F one-to-one: F^n = identity for some n. Read the display with a pick-up that leaves it as it was, then repeat F n-1 times: r returns exactly, d=0. The insider needs repetition, not an offered inverse. Price: time (n-1)t, and n can be huge. In an infinite region this fails (W3).
**Lemma 2 (unknown bits).** Let T be all that is needed to put r back (kick from a fresh cell, content of lost waste), V all the insider holds, h=H(T|V) bits, and let a correcting contact for each value of T be offered. Then d <= 1-2^(-h) <= h ln2. *Proof.* Correct for the likeliest t: success E[max_t P(t|V)] >= E[2^(-H(T|V=v))] >= 2^(-h) (Jensen). QED
So with offered corrections a gap g needs h >= log2(1/(1-d_min)), d_min from answer 3. T must stay hidden until the late question is answered: whoever learns T in time corrects then.
**Corollary 3 (time).** If one ask with putting back takes tau (contact + pick-up + return + travel), then k-1 = floor(T/tau) asks fit. With d=e=0 protection of gap g ends at the latest when T >= tau * ln2 J/(2g^2), or T >= m tau. For a finite sealed record with clean pick-up, protection by slowness always expires, by Lemma 1.
**Theorem 2 (price of the attack; finite states, one-to-one law).** Insider cells X, record R, surroundings E, any contact: I(U:X')+I(U:R')+I(U:E') <= I(U:XRE) + F, with F = log2|XRE| - H(XRE) = clean bits, correlations included.
*Proof.* Left side = sum H(.') - sum H(.'|U) <= log2|XRE| - H(X'R'E'|U) = log2|XRE| - H(XRE|U) = F + I(U:XRE). QED
So taking J' bits while leaving the record's bits in place costs at least J' clean bits per separate holder. With F=0 every bit gained is a bit gone. This is the only protection that follows from dirt alone, and it is global: a law that lets the known half of half-known cells act alone gives the attacker those halves as clean cells.

## Which assumption can fail alone (question 2)
Pair U=(u0,u1), letters 0..q-1, late payoff 1 in every world. Average loss (1-1/q)/2 means "one question only"; 1/4 for bits. PROVED unless marked.
| world | what fails | result |
|---|---|---|
| W0 open: display += u_s, record untouched | nothing | loss 0 after 2 contacts; protects nothing |
| W1 far or locked: record arrives after s, or is U+K with K sent late | A1 | nothing early, all late |
| W2 clock: record (u,c), c mod n; contact: if c=0 display += u_s; always c -> c+1 | A2 | one answer only for T<=n contacts; loss 0 from T=n+1 |
| W3 clock with c in all integers; or finite: asking s swaps u_(1-s) for a blank that flies off uncaught | A3, no return | one answer only, forever. If the insider catches the waste: loss 0 |
| W4 kick: asking u0 adds hidden x to u1 and conversely, P(x=1)=d | A3, supply unknown | average loss <= d/2 PROVED (ask both); no better: ALL CASES T<=4, d=1/10,1/4,1/2. Equals (m-1)d/2, Theorem 1 with random order. d=0: none |
| W5 lock: record (f,u). Asking s pairs (open,u,display 0) with (locked by s,u,display u_s); all else fixed | A4: display cannot be copied; clean, finite, inverse offered | loss (1-1/q)(1-2/q)/2, ALL CASES q=3,5, 3 to 5 cells all starting 0, any number of contacts; 0 for q=2 |
| W6 foretold: the record holds only u_s for the s that will be asked | A5 | late payoff 1, other answer absent |
W2: display changes only at contacts 1, n+1, ...; hence the claim. W3 likewise.
W5 fails as protection if copying is offered, or if cells in every known letter are supplied: tried in turn, the 0 cell first, they open the lock for sure and leave the first display in place. As a transcript is by definition copyable, A4 is then nearly part of the question.
A6: no protecting world found; (a) does not need it. A7: by definition no classical world violates it; Corollary 1 does without it.
**Harmless one by one is not enough.** Let W2 answer while c<b (n large, m>b>=2). Any one ask leaves every other single answer intact, yet only b answers are ever had. So A3 must speak of the state, not of pairs of answers.
**One uniform law for W0, W2-W4.** Each site has a resting layer (blank, record or memory) and a layer of movers (empty or (s, display, x)). One step: all movers shift right by one, then the same one-to-one rule acts at each site on (rester, mover). This is one-to-one, range 1, finitely many states per cell for finite n, and gives one contact per site and step. Memory rule: memory += display, mover unchanged. (W5 needs displays that come back: put it on a ring. I did not build steering there.)

## Physical or convenience (question 3)
Physical: reach (A1), time (A2), return of everything the record touched (A3), repeatable or invertible contacts, known supply, no foretelling (A5). Convenience: sealed finite region (only Lemma 1, Theorem 2), one-to-one (same), free computing (A6), payoff in [0,1].

## Noise, dirt, many insiders, renewal (question 4)
- Noise: put the noise coins into r and X; Theorem 1 is unchanged for random laws. Decay that would hit an untouched record anyway does not count in d (compare with the untouched record under the same coins).
- Noisy displays cost e once, not once per ask. An unknown target cell that does not react on the record spoils only that display.
- Several insiders: Corollary 2. An apparatus correlated with the source is already allowed.
- Renewal: with new records and a new supply, each run repeats Theorem 1 with that run's d. Without new clean cells Theorem 2 stops the attack. If the record is still restorable, the transcript can be undone after use, leaving only the final answer as cost (sketch, needs inverse contacts).

## What every protecting law must look like (question 5)
At least one of: (i) late answers use something not reachable early; (ii) an ask with putting back is slower than about 2g^2 T/(ln2 J); (iii) each contact irreparably changes the record with chance at least d_min, because unknown bits come in, bits leave uncaught, or no correcting contact exists; (iv) answers cannot be copied; (v) s is foretold. In addition always: fewer than ln2 H(U)/(2g^2) equal preparations reachable.
Good memory and protection are compatible (W2, W3 have clean copyable memory). The burden lies on how the record reacts to contact, not on spoiling the observer's memory.
These are necessary conditions, not sufficient ones.

## Control calculation (ctl.py, lock2.py; 2.6 s of 110)
- ALL CASES, exact fractions, best over all adaptive contact choices: W0 loss 1/2,1/4,0,0 (T=0..3). W2 n=2,3,5: 1/4 up to T=n, 0 at n+1, n+2. W4 d=0,1/10,1/4,1/2 up to T=4: d/2. Waste world up to T=3: 1/4 uncaught, 0 caught.
- W5: every sequence of contacts, search closed. My sheet expected only "loss positive"; q=2 turned out unprotected (loss 0 after 7 contacts), which refutes the sheet for q=2: the lock itself serves as a copier.
- CALCULATED: Theorem 1b with equal records, 5600 random cases, largest (loss - bound) = -0.0545; the false version with J/20 fails by 0.37. Theorem 2: 300 random contacts, none violated; plain copying gives equality; leaving out F fails by 2 bits.

## Open
- The powers in g^3/J and H(U)/g^2 are not shown best. J in the number of asks is needed: N independent bits asked singly need N asks at fixed gap. (m-1)d is reached for m=2.
- W5 formula for all q; whether some law keeps its record protected after unlimited renewals in a finite closed world (unknown bits must be stored somewhere).
- Whether irreparable change can follow from a natural principle rather than being written into the contact table.

## Put in by hand
Contact tables of W1-W6; timetable and order of movers; one contact per step; record kinds as cell labels; clean displays at the start; hidden kick bits x (W4), assumed fresh and independent; the place where waste flies (W3); prior and law known to the insider; the unavailability of other contacts in every protecting world. No quantum theory was used.
