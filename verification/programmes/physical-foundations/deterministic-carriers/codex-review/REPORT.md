# C1. Review of four Codex programs (gate, forgetting, certified return, signal cost)
Rule: two values, X(t+1,v) = X(t−1,v) xor f(sum of six neighbours), f = 1 for 2, 3, 4. Codex's results are credited as such; the programs here are my own and import nothing of theirs.
Tags [Lean] [proof] [finite] [numerical] [reading]. U universal, C construction, T typical under a named law, O open.
Not reviewed here: the gatecheck adapter and the Bell control.

## 1. Answer
1. **I found no error in the four arguments** and no circular test. Two printed margins in the tile text are off by one tick, without effect (section 3).
2. **New in them against our records:** a timed OR and NOR next to the AND at one contact; the sharp speed (q−1)/(q+1) of forgetting; a certified return from a plain empty box, without any order outside. The signal bound is the same kind of statement as ours.
3. **Question 1: yes, for a chain of two gates.** The timed output of the reader's contact drives a second gate in the same rod. That gate shows x AND y AND c in every round, and nothing is read out or timed from outside in between [finite, C]. It needs another input code than Codex's.
4. **Question 2: yes, for every q ≥ 2 and p ≥ 1, the limiting ray itself for p = 1, just inside it for p > 1** [Lean]. The bound itself can be made shorter, and I give what looks like the exact time.
5. **Question 3: only partly.** Unknown surroundings leave at most a small trace of the prefix [numerical upper limit]. In the contact history it is paid for by wrong readings [proof]. No local device that decodes was found.
6. **#2147 is not contradicted.** Three passages should be refined (section 5).

## 2. Table
| Claim (Codex) | Verdict | Evidence here | Our records | What changes |
|---|---|---|---|---|
| AND at tick 31+100j, OR at 29+100j, all rounds, Q = 96 | correct | tile proof read line by line; own reduced law, all words of 6 pairs [finite]; own raw 3-D runs, 10 to 20 random rounds [finite] | #2146 `and_all_words`, #2147 `and_in_any_world` already give AND for all words from spacing 4, other code, six marks | new: OR, NOR and both complements at one contact, with three marks. Q = 96 is far from least: 20 works, 18 fails (words of 6 pairs) |
| Bound B(R) on forgetting | correct | proof read; stronger bound in Lean | #2146 `fresh`, `amnesia`: 2E+3R−1, any two pasts with equal E | for q ≥ 3 and large R Codex's is better, for q = 2 ours. New bound beats both |
| Speed (q−1)/(q+1) sharp | correct | [Lean] `cone`, `sharp` | ours only gave 1/3 for every q | new statement; can be used as Lean now |
| State at 3 independent of b, certificate at 4 with chance 1/256, right for every outside | correct | [Lean] `lost_and_certified` for pairing and correctness; [finite] exact count 4 of 1024; 44,000 raw worlds | #2147 W6 R5 found the same mechanism with chance 3/16 from a prepared box | agrees. 1/256 is not the best: 3/256 with a shorter certificate |
| 1 − (255/256)^m for m copies in one box | correct for copies 12 apart | [proof] the certificates use disjoint fair cells | #2147: "right only if … independent" | the condition is met |
| D ≤ 2(N−1) | correct, and **attained** | own runs: diagonal rows to D = 40, winding rows to 28 [finite]; 4,000 random starts | #2148 `cost`: N ≥ ⌊D/2⌋+2 | both hold: different distance (section 6) |
| 8D+5 sites suffice, speed 1 | correct | proof read | D/2+2 for even D [Lean], speed 1/3 | ours is cheaper, theirs is faster |
| Sparse background bound | correct | every step checked | W2 of #2147: calm lasts exp(c/√ρ) | compatible; says something only below ρ ≈ 10⁻⁵ |

## 3. The gate
**Tiles.** Four gate tiles and sixteen side tiles cover space-time. I checked: the intervals are contiguous; the shifts of 49 per tile and of 2 and 4 per crossing match on both cells of each seam; the first gate tile starts at tick −22 with both start slices right; the blank slices allow any neighbour in time; the parity of the contact is right; determinism then gives the claim. The text says that an earlier free pulse is at local time ≤ −57 and the first current one at ≥ −23. With the outer ghost cells it is −56 and −24. The gap to the seam (−34 to −32) stays.
**Not circular:** the tiles test the recurrence, not the wanted answer. The one input that is not proved in the file, the reduction to one lane and one contact, is our Lean result (`run`, `eternal_reader`).
**Limits.** The answers sit in the *time* of a mark. The spoken "NOT x" only reads the slot for 0. The file says this itself.

**Question 1.** What leaves the contact, apart from the contact cell itself, leaves in the lane [Lean, the columns of `Eternal.M`]. So a second gate must sit on that lane.
- *Obstacle 1.* A second contact of the reader type on the same lane splits every passing pulse, so pulses run to and fro between the two [reading].
- *Obstacle 2.* In the lane below, the AND of Codex's code is the difference between slot 10 and slot 12. If a gate reads this directly with helper pulses, its echo delays later rounds. For a constant number of echoes it needs helpers two ticks apart. The set tried failed after one round.
- *Way out* [C, finite]. Code: x at 0 or 12; y as **two** pulses, at 4, 8 or at 20, 24. The second gate is the six-mark gate of #2146, 16 cells lower. Its second lane brings c from below: slots 2, 14, 18 for c = 1 and 6, 22 for c = 0. Then it fires exactly once per round, and in slot 14 exactly if x = y = c = 1. The delays are constant, and rounds of 64 ticks repeat.
- *Support:* all 4,096 words of 4 rounds at two sets of sizes; 64 random words of 40 rounds; raw 3-D rule for 8 worlds of 8 rounds. Taking away any one of the nine source marks spoils it.
- *What it is not.* The common start and the slots are prepared, so the clock is in the preparation. The last answer is again read at a known tick. Output code and input code differ. Endless words, longer chains and free wiring are O. With c = 1 always, the second gate only copies "x AND y".

## 4. Forgetting
E = p + qN + w is half the tick at which the next bit is read; m = ⌊R/(q−1)⌋; 2q = spacing.
- **`Speed.forget`** [Lean, U for this device]. Two pasts with the same E and the same continuation give the same window |z| ≤ R, all columns, from slice **2E + R + 2m + 1 − 2q** on. Codex's bound is 2q+4 slices later. For q = 2 the new one is 2 earlier than #2146.
- **`Speed.cone`** [Lean]. From slice 2E + (q+1)m − q − 1 on, everything at |z| < (q−1)(m+1) is forgotten, for each m ≥ 0.
- **`Speed.sharp`** [Lean]. The words 10111… and 01111… differ at slice 2p+(q+1)j−2, height −(q−1)j, for every j ≥ 2. So an observer whose reach grows with this speed always has the order in reach.
- *Exact time* [finite]. For R ≥ 1 the last slice with a difference was 2E + R + 2⌊(R−1)/(q−1)⌋ − 2q in all 40 cases tried (q = 2, 3, 4, 6; prefixes of 3 and 4 bits; three continuations each). So the Lean bound is at most two slices too late there. Not proved as a law.
**Question 2.** On the ray |z| = speed × slice, for p = 1, the difference stands exactly; for p > 1 it stands just inside. Below that speed all is lost except E. This is passive watching. With an *act*, one changed cell brings the past back (#2146 V3), and nothing here limits that.

**Question 3** (prefixes 10 and 01, same continuation, q = 2, unknown wrong cells of density ρ in the lane).
- *Trade* [proof, U]. Let the view be the contact at fixed ticks, and let "the device reads on correctly" mean that it equals the clean run. The clean run is the same for both prefixes. So best success − ½ ≤ half the distance of the two laws ≤ mean chance of a wrong reading. A contact that reads for sure tells nothing about the prefix. Other cells are not bound by this.
- *Numbers* [numerical, T], 262,144 worlds, 17 slices watched from tick 64 to 80, known continuation of ones. The limit is ½ + half the share of paired worlds that differ:

| ρ | success at most | found by a trained majority rule | contact still as in the clean run |
|---|---|---|---|
| 0.003 | 0.52 | 0.502 | 86 % |
| 0.01 | 0.56 | 0.506 | 63 % |
| 0.03 | 0.64 | 0.506 | 34 % |
| 0.1 | 0.78 | 0.502 | 23 % |
- Earlier (slices 24 to 40) the rule reached up to 0.533. With unknown fair continuations it never passed 0.509. It is trained on half of the worlds, tested on the other half, and may be poor for long histories. A better decoder up to the limit is not excluded. No physical decoder was built. This is another question than W3 of #2147, which asks for one *changed* bit and finds about half a bit.

## 5. Certified return
**Proof check** [Lean, own proof, core Lean]. For every outside: each start has a partner with the other bit; all of space is the same on slice 2, and the whole observer on slices 2 and 3. The partner of the partner is the start. So with fair cells outside the observer's state at 3 carries nothing about b. Where the certificate shows, slice 4 of the marked cell is 1−b. The counting measure is kept, since the partner map changes slice 0 by a function of slice 1 [proof].
**Better certificate, same preparation** [finite, exact count]. Of slice 3 only five cells are needed: the marked cell and its four neighbours on the face, with a 1 at one of them ((0,−1,0)) only. Then slice 4 decides, never wrong, with chance **3/256**. A device that also keeps slice 2 of four cells gets exactly 9/256 with these nine cells. W6 reaches 3/16 with a prepared pattern.
**Against #2147.** Agreement: W6 guessed that 1/256 is the price of "a fixed pattern of eight fair bits"; that is exactly right.
| Passage of #2147 | Refinement |
|---|---|
| "their files were not received, so they have not been tested" | now received and confirmed |
| "Hidden information can return with certainty, in a prepared device." | Keep. Add: *on recognised runs only the observer's own box must be known, zeros and one 1; nothing is needed outside. On every run the exact ring is needed* |
| "The formula 1 − (255/256)^m … is right only if the copies' certificates are independent" | they are, for copies 12 cells apart in one box with the same bit |
| W4, C2: "a fact on which two pasts leave the same state is never known with certainty" | already corrected in the README through its assumption. The Codex example refutes the *conclusion* for this rule as well |
"Masked, not erased" stays right: bit and mask lie on both sides of the face. "Nothing uses it" also stays: neither file has a cell that uses the answer.

## 6. Signal cost
- *Counting.* Both count sites occupied on at least one of two start slices, once each. Codex counts both runs together, #2148 the larger run. For a source of one site this is the same number.
- *Distance.* Codex: steps along the lattice, any direction. #2148: distance along one axis, sender of any size, laws that change with time. On an axis with even D ours is one better. Off the axis D = 2(N−1) is reached exactly, so **Codex's constant cannot be improved**. The planar row fails only at D = 4, where a winding row works.
- *Proof.* The same boxes as in `Row.lean`. Correct for any waiting time.
- *Sparse corollary.* Checked: the first merge above L has edge sum at most 2L; it holds at least ⌈L/2⌉ random sites besides the source; volume ≤ L³ (needs L ≥ 3); (2T+1)³ corners, (2L+1)³ shapes; the binomial estimate. With D, T ≥ 1000 the bound falls below 1 % only for ρ < 1.6·10⁻⁵. It concerns one source site, so it does not conflict with the fronts of #2147, which start from a large random block at ρ about 0.001.

## 7. Strongest objections to my own results
The two-gate chain is a prepared machine: exact rod, exact marks, exact words, common start. It shows that composition is possible under this rule. It shows no self-made logic, and it is not proved for endless words. The table for question 3 rests on the reduced lane law and a simple decoder.
**Bearing on the central question:** none of the four results contains nonclassical behaviour. They concern classical logic, memory and signals.

## 8. Next steps
1. Two-gate chain for endless words, by tiles or in Lean. 2. The exact forgetting time as a theorem. 3. Take `Speed.lean` and `Certified.lean` into the record.
Files: check.py, check.log (11 s); prefix.py, prefix.log (about 20 s); Speed.lean, Certified.lean, lean.sh, lean.log (standard axioms, no sorry). `Speed.lean` needs the record files of draft #2146 (folder `lasting-observer/record`).
