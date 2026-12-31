# W4. Does survival itself restrict recovery and preparation?
Tags: [Lean] machine-checked, [proof] paper, [finite] exact run, [numerical], [reading]. U universal, T typical, C construction, O open.

## 1. Answer
1. **No law of permanent loss of single facts.** In a reversible world an observer with two bits of memory can take in new bits for ever and meet every past bit again without end. One receding mirror is enough.
2. **A real law of rates and delays.** New and old share one door. If all of the past is to come back, the gaps must grow in proportion to age. For any fixed waiting time the share that can be fetched goes to zero.
3. **Survival enters in two ways.** Only arrivals that the device tolerates count as door. And if the surroundings never exclude any arrival, a lasting function must hold under *every* arrival; a device cannot then be certain about a fact it has lost.
4. **Preparation:** in an ergodic reversible world, function for ever needs a preparation of probability zero, with infinite order. Whether the rounded rule is ergodic is open.
5. The link is therefore real but limited: it restricts rate, delay and certainty. It does not forbid any particular fact.

## 2. Results
| | Statement | Label, support | Weakest point |
|---|---|---|---|
| A1 | Mirror world: every past bit returns at about 2, 4, 8 … times its age, new bits never stop | C [proof, finite] | observer and mirror cannot be damaged in this world |
| A2 | Rounded rule, one unchanged device: it reads the message at every second place, and each old bit again without end | C [Lean `reads_past_for_ever`] | the copies are prepared in the surroundings; they are not returned waste |
| A3 | Rounded rule: one line passes the same window three times (delays 11 and 20 ticks), for an endless periodic message | C [finite] | special background; finite delay; found by a solver |
| B1 | Window law: old + new bits ≤ carried bits + tolerated arrivals | U [Lean `window`, `old_and_new`, `full_rate`] | counting |
| B2 | Revisit law: κ − 1 ≥ f·r/(w − r) | U [Lean `revisit`]; reached for f = 1, w = 2r, κ = 2 (B1 with equality) [Lean `soon`, finite] | error-free recovery; other κ not constructed |
| B3 | Fixed waiting time: recoverable share → 0. On demand: N bits need 2^N ≤ states of the part within reach | U [Lean `patience`, `on_demand`] | counting plus speed limit |
| B4 | More dates than states: some two dated facts are the same state | U [Lean `no_name`] | counting |
| C1 | If no arrival is ever excluded (chance ≥ δ), function that does not fade needs a reachable state that functions under every arrival. Otherwise the chance to last kL ticks is ≤ (1 − δ^L)^k | U under this assumption [Lean `dies`, `endless_needs_universal`] | that lattice surroundings satisfy the assumption is open |
| C2 | Same assumption: a fact on which two pasts leave the same state is never known with certainty. The two error chances add up to ≥ (\|I\|δ)^L after L ticks | U under this assumption [Lean `never_certain`, `same_state`] | tiny for large L |
| C3 | Whoever states something about a lost fact and is right under all arrivals states nothing | U [Lean `silent`] | short |
| C4 | Rounded rule: after two pasts with equally many ones, the reader is the same for ever, also when its own past now arrives | U for this device [Lean `cannot_tell`] | one device, clean surroundings |
| D1 | Ergodic world, finite total order outside: function at a fixed place ends with probability 1 | T [proof] | ergodicity of the rounded rule unknown |
| D2 | Wrong cells of density ρ in the start, no later randomness: an outgoing signal is still at its place after D ticks with chance about e^(−8ρD) | T [numerical] | factor 7 to 9 (once 10.7 at short range) for ρ from 0.0003 to 0.01 |

## 3. Statements and proofs
**Meaning.** O = states of the device, C = log2|O|. w = tolerated arrivals in bits per tick: the device works only if the arrivals of a window lie in a set Wk, and w = log2|Wk| per tick. w ≤ capacity of the border. r = rate of new bits. The outside may react in any way. B1 to B4 hold in reversible and irreversible worlds alike.

**A1, mirror world.** Cells x = 0, 1, 2, … Lanes N, D run to the observer, lanes A, B run away, one cell per tick. The observer holds the arrivals (n, d) for one tick, then sends them out in A, B. A mirror moves away at 1/3 of the signal speed. It exchanges the pair (A, B) with two neighbouring cells of D. Lane N passes.
*One-to-one:* each step is a shift or an exchange of cells. *Return:* pair s leaves at tick s, meets the mirror near x = s/2, and is back at ticks 2s and 2s+1 (up to a fixed shift). So d(2t+6) = n(t), d(2t+7) = d(t). A returned bit is sent out again, so it returns without end. ∎ One changed message bit was seen at ticks 41, 87, 180, 366, 738, 1482 and at no other tick up to 1899 [finite].
- All other cells may be fully random. The only preparation is one mirror. So **the price in prepared knowledge per recovered bit can fall to zero.** A general price of one bit per bit does not exist.
- The mirror must leave before the signals. What has left at full speed with nothing ahead cannot be fetched by a later act [Lean, LO/V3 `out_of_reach`]. Recovery has to be arranged *before* the loss.
- The observer meets the bit but does not know its date (B4). It knows only "this is the bit of half the age". A full date can be written outside. A Turing machine with a blank tape at rest does this and defeats every claim that a certain fact is lost for good [reading].

**A2.** Word w(2t) = a(t), w(2t+1) = w(t). Then bit a(i) stands at all places 2^k(2i+1) − 1. Every place carries exactly one bit. Put w into the theorem `read_all_words` of LO/U2.

**B1.** Old and new bits are a function of (state at the start of the window, arrivals in it). So 2^(N+n) ≤ |O|·|Wk|. *Full rate:* if the new bits use all tolerated arrivals, then N ≤ C. **An observer that uses its whole tolerated door for new things gets nothing back except what it carries.** This holds for each window, whatever the outside does.
**B2.** Let the share f of the history of length t come back before κt. Then f·r·t + r(κ−1)t ≤ C + w(κ−1)t for all t. Divide by t. ∎ So r < w, and the gap factor is at least 1 + f·r/(w−r). A1 has r = 1, w = 2, κ = 2.
**B3.** The question names a bit; the answer after τ ticks depends only on cells within distance τ. For the rounded rule N ≤ 2·(number of cells within distance τ + size of O). So τ grows at least like (f·r·t)^(1/3). An action with a deadline can use only a bounded part of the past, for ever.
**B1 with decay** [proof]. Suppose a stored bit is unreadable unless it has passed through the observer within the last T* ticks. Then old + new bits ≤ C + w·T*: a bounded amount. Without this assumption (an archive that repairs itself) the bound fails.

**C1.** If every reachable state has a breaking word, one length L serves for all, as there are finitely many. In each stretch of L ticks it occurs with chance ≥ δ^L, whatever the outside knows or does. ∎ *Assumptions:* finite O (needed: the bound L), fixed law of the device (a periodic one is covered by a clock in O), chance ≥ δ for each arrival given all earlier ones. The last cannot be dropped: a prepared friendly stream lets a fragile device last.
**C2.** After pasts h, h' the state is the same. Each later word u has chance ≥ δ^L after either past. The answer to u is wrong in one of the two cases. ∎ It is no limit for repeated returns over a long time: the error may become as small as one likes, never zero.
**C1 and C2 together.** Two kinds of lasting observer remain:
- *It relies on orderly surroundings.* Then w is small and B1, B2 limit what comes back. Unlimited arrivals end its function.
- *It functions under every arrival.* Then w is the whole door. But its own returning past is for it an arrival like any other, and only a guarantee about the outside can make it a record.

**D1** [proof]. Let the one-to-one world have the uniform measure μ (all cells independent and uniform). It is preserved. Let the start ν have finite total order, that is finite relative entropy to μ. This includes a perfectly known finite observer in unknown surroundings. Then ν is absolutely continuous to μ. Let G = "the device at its place functions", μ(G) < 1. If the world is ergodic, almost every start leaves G at some tick, also under ν. ∎ If it is mixing, all knowledge about any finite region also fades. So endless function needs ν singular to μ: probability zero under μ, infinite order. Stripes with density ρ of wrong cells have infinite order, so D1 does not exclude them. D1 does not cover observers that travel.
The mirror world is *not* ergodic: its devices cannot be damaged. There survival needs no order at all. So "endless reading needs order outside at some rate" is false as a general law. It holds for devices that must return to a known state [LO/U5].

## 4. Controls and negative results
- No mirror: nothing returns. Two extra wrong cells beside the line of A3 destroy the picture.
- All 16 machines with 2 states obey B1 with equality at best. For all 729 machines with 3 states, under the friendliest reacting law with δ = 1/4, lasting and "universal state reachable" agree (207 do).
- D2: with boxes of width 16 and 24 the result agrees. At ρ = 0.001 half of the signals are lost after about 85 ticks. The endless reader, unprotected, gives a first wrong reading after about 0.035/ρ to 0.06/ρ ticks (half of the worlds). So this device fails before its waste becomes unreadable.
- A single lane with signals 4 ticks apart, returned once along a clean path law e^(−8ρD), gives a usable history of the order 0.02/ρ bits [reading from D2 and B1; no such device was run].
- **Refuted on the way:** "recovery costs one bit of preparation per bit" (A1). "Endless function needs order outside" as a general law. "Survival forbids recovery" (A1, A2). "A finite memory gives a fixed floor for the error": false once the outside can supply time and repeated copies.
- Not found: a receding mirror, or any moving reflector slower than signals, in the rounded rule. I did not search for one.

## 5. Resource account
| | A1 | A2 | A3 |
|---|---|---|---|
| Preparation | one mirror, else random | stripes, three marks, message with its own copies in it | special background everywhere |
| Incoming | 1 new + 1 old bit per tick | 1 new, 1 old bit in turn, spacing ≥ 4 ticks | one bit per 4 ticks, each seen three times |
| Exported | everything read, readable | everything read, readable | everything |
| Errors in the apparatus | impossible by the law | none allowed | none allowed |
| Duration | endless | endless | endless in the periodic box |

## 6. Dynamics, preparation, assumption
- *Dynamics:* speed limit (B3), one-to-one law (A1, D1), ergodicity (D1; assumed). *Preparation:* mirror, copies, background, stripes. *Assumption:* finite O; no arrival excluded (C1, C2); unpredictable history (all of B).
- "Missing" has three meanings. (a) Missing now: all but C bits, always. (b) Missing within a given time: all but a bounded part, for ever. (c) Missing for good: a matter of preparation, never a consequence of B.
- Nothing here gives a quantum restriction or forbids a particular fact.

## 7. Next step
1. **Decisive:** does the rounded rule with wrong cells of density ρ satisfy the assumption of C1 at the border of a device? If yes, every device either functions under all arrivals or dies. The lane of the endless reader is such a case: its source survives any lane content [Lean, LO `source_untouched`]. Other columns kill it.
2. Is there a breaking pattern for *every* finite device in the rounded rule? 3. A moving reflector slower than signals. 4. Ergodicity of the rounded rule on uniform starts.

## Files
gen/Recover.lean (Mathlib; B, C), gen/lean.log. rr/Reread.lean (core; A2, C4), rr/lean.sh, rr/lean.log; the other files in rr are unchanged copies from the lasting-observer record (U2, U5, V3) and from self-supply. Standard axioms only. mirror.py (A1), nline.py + nline.npz (A3; needs CADICAL, wire/wire.py copied from record U1), free.cpp + free.log (D2), check.py + check.log (1 s). Second programs: A2 raw 3-D run in check.py beside Lean; A1 formula and followed bit; D2 free2.py (other form of the law, own random numbers, free2.log).
