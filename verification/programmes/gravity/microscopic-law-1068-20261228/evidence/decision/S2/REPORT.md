# S2: other observers and collective quantities

**Answer.** Approach 2 fails for two bounded observers, however long they record. For any fixed number of bounded readings, only rare special moments remain linked. They don't form a lasting wave.

## Results

**1. Two observers who record for ever** *(proved on paper, every q >= 2, d >= 2; exact calculations agree)*
The complete records of two regions of width W, at least 6W apart, are exactly independent. The regions may have any shape. The same proof covers flat detectors: slabs of thickness W, infinitely wide, are independent once 6W ticks have passed. In the calculations (d=2) the last dependence of records is at offset 2W-2.

**2. Prediction from a record** *(proved, using the theorem in SM 4.1.2)*
What an observer has recorded up to now says nothing about any region of width W, near or far, from 14W ticks on.

**3. Three or more moments**
- *Proved, using the published theorem of Derksen and Masser.* For prime q, the offsets in every dependence between r boxes have one form: a fixed vector plus at most r-2 fixed vectors, each multiplied by a power of q. The vectors come from a finite list for given r and W. The relation used is irreducible, also for q=2, so the theorem applies.
- *Proved.* For composite q, a collection of boxes is independent exactly if it is so for each prime factor.
- *Proved.* Up to offset X there are at most about (log X)^(r-2) minimal exceptions. A lasting wave needs a fixed share of all times.
- *Proved.* The directions of far-away exceptions form a countable set. One speed in all directions would need uncountably many.
- *Proved.* A relation between single cells needs at least 2d+2 of them. The known one has exactly that many.
- *Calculated only.* Three 2x2 boxes with all separations at least 3 have no relation (offsets up to 6, q=2, d=2).

**4. Admissible quantities.** Fixed in advance: width, duration and number of readings don't depend on distance or wavelength. The same reading is used everywhere. Sums over all places with any weights are allowed. *Proved:* no such quantity shows a lasting wave.
*Why a limit is needed:* a quantity can compute the start from an ever larger region and then calculate the wave itself. It shows a perfect wave under any rule.

**5. Reading by a device of cells** *(proved)*
- Briefly possible: a prepared 3x3 device reads its neighbour after one tick.
- The device can't choose what it reads. In a linear rule its own state has no influence on that.
- The record doesn't last. In even surroundings, a device of width N and everything it recorded are gone after 1.5N ticks, for every preparation.

So an observer made of cells loses all memory about as fast as an influence crosses it.

## What exactly is excluded

Basic rule, even count, d >= 2: (a) two readings of width W, with unlimited recording; (b) any fixed number of readings of fixed width and duration. In (b), for composite q, I cover only collections in which no part is dependent by itself.

**Not excluded**
- Detectors that grow with the distance. For T ticks they must be thicker than about T/6 along *every* axis, so for criterion 3 they would grow like wavelength^3.5.
- Three or more observers that all record without limit.
- Other starts, other rules.

## Best attempt at a counterexample

2d+1 single cells: a centre and its neighbours at distance P = q^m. Their records are dependent at arbitrary distance. But the link exists only at special spacings and along the axes. The calculation finds it for P=2,4 (q=2) and P=3 (q=3), and at no other spacing tested.

## Criteria

| | |
|---|---|
| 1 no answer by hand | Met, but nothing is found |
| 2 one speed | **Failed** (proved) |
| 3 range | **Failed** (proved): a few detector widths |
| 4 energy | Not studied |
| 5 forms by itself | **Failed**: prepared islands dissolve |
| 6 observer inside | **Failed** (proved) |
| 7 interaction | Failed, linear rule |
| 8 robust | Not applicable |
| 9 close to OI | Full |
| 10 checkable | Good. Result 1 is elementary and suits Lean |

## Failures

- Outer fronts alone don't exclude a narrow strip along the exact diagonal. PROOFS, step 4 closes the gap.
- I expected the last dependent time of slabs near 2W. For W=3 it was 3.
- I couldn't prove that far-apart *boxes* need at least 2d+2 members.
- The direction statement doesn't cover chains that mix several prime factors of q.

## Strongest objection

Real detectors are huge compared with cells. The theorems speak only about times beyond a few W. My reply: then the detector sets the wave's range, and its own memory lasts no longer.

Second objection: the even count may be the wrong state for a world with observers. Result 5 supports this and points to approaches 1 and 3.

## Second round

Stop approach 2. Worth keeping: result 1 in Lean. One question is left, networks of three or more permanent observers. I expect no wave there, but have no proof.

*Computing time: 15 of 110 s. Sheets sealed before runs. Proofs unchecked by others.*
