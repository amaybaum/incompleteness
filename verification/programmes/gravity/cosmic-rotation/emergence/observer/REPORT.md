# A1 – one device that times, compares, stores, uses, resets and repeats

Rule: the target rounded rule, `X' = floor((sum of six + 1)/3) - X_old mod 8`, background 3. No other rule is used.

## 1. Answer

1. **Yes, on one signal line.** Four resting oscillators compare two pulses of a signal, store "same/different", let a later pulse react to the stored answer, and return exactly to rest. It works for **every launch time** without a clock signal. One complete round is kernel-checked on all of Z³.
2. It repeats: any messages, any launch phases, any gaps ≥ 1260 ticks, if the sender sits at layer −100. No balancing train is needed. The signal's own echo does the reset.
3. The code is a **timing code** (gap 360 or 366 between two equal pulses). An opposite-*sign* code fails with this device. All pulses come back intact in number, shape and sign, but as echoes with new spacings.
4. The line is infinite in one direction. Finite in all three directions only for a preset number of rounds.
5. New: a pulse confined to **one column of cells** by two finite guide columns, finite in all directions (kernel-checked), and a compact non-destructive *read* gate. **Missing piece: a compact *write* gate.**

## 2. Results

| # | Result | Status |
|---|---|---|
| 1 | One round, any launch time T ∈ Z, both messages: answer cell, exact exits, exact reset, full rule on Z³ | [Lean] `Obs.observer` |
| 2 | Later query pulse leaves 20 or 24 ticks earlier, and before instead of after the data pulse, iff the answer is "different" | [Lean] (exit lags in 1), [finite] |
| 3 | Arbitrary sequences, sender at −100, gaps ≥ 1260 | [proof] from 1 and free motion; [finite] random tests |
| 4 | Everything prepared on two initial slices, period 908: all words up to 6 rounds, all phases | [finite]; infinite train not proved |
| 5 | Global sign flip = launch two ticks later. The comparison ignores both | [proof] |
| 6 | Resting clusters up to length 7: one pulse in, one out; the cluster never changes shape, only moves by 0 or −4; exactly one phase class is always reflected | [finite], 816 cases |
| 7 | Head-on pulses: +26/+26, −4/0 or 0/−4 by lag difference mod 6 | [finite], exact with unbounded free motion |
| 8 | One-column pulse in a finite three-column wire, any length, all other cells at rest | [Lean] `Wire.wire`, `Wire.delivery` |
| 9 | No resting screen can guide both signs, or both directions, in one causal sector | [proof], for this type of screen |
| 10 | One resting cell beside the wire delays the pulse by 8 ticks and is unchanged | [finite] |
| 11 | No compact write gate found | [finite] search only, no theorem |

## 3. Statements and proofs

**Notation.** `r(n) = 1,0,−1,0` for n = 0,1,2,3 mod 4. `f = (1,0,−2,0,2,0,−1)` on 0..6. Pulse of lag c: `P_c(w,t) = −(−1)^t f(3w−t+c−2)`. It moves right at speed 1/3. `P_c(−w,t)` moves left. A line is the set x+y=0 with displacement `(−1)^y d(w)`. Each cell beside the line sees two opposite values, so transverse sums vanish and
`d'(w) = R(d(w−1)+d(w+1)) − d_old(w)`. The line needs no neighbours: one line suffices, not a periodic plane. It is "dark": resting cells outside never feel it.

### 3.1 The device
Oscillators `s·r(t−w)` and `s·r(t−w−1)` (both causal sectors) at
`w = 0 (s=+, the record)`, and `30 (+), 31 (−), 35 (+)` (the composite mirror).
That is all. It has period 4 in time.

**Signal.** One fixed field S(w,t), launched as S(w,t−T): pulses of lag 0 (reference), G (data), 500 (query). G = 360 means "same", G = 366 means "different".

**Phase class.** Relative to the device a pulse has class + or − (lag mod 4). A launch two ticks later flips the class of all pulses. Hence no device can read a single pulse for all T. It can only compare. G mod 4 says whether the two classes agree.

**Theorem 1 [Lean].** Let T be any integer. Let the two slices at ticks 4⌊T/4⌋−41 and −40 be device + S. Under the full raw rule on Z³:
- 781 updates later the two slices are device + three left-moving pulses, of lags

| T mod 4 | same | different |
|---|---|---|
| 0, 1 | −12, 348, 488 | −12, 590, **468** |
| 2, 3 | 280, 374, 518 | 280, 620, **494** |

 (order: reference, data, query; relative to T);
- cell (0,0,−4) leaves the value 3 during ticks T+430, T+431 iff the message is "different".

*Method.* A row is packed into one natural number, 16 bits per layer. Lean proves that the packed step equals the row step, that the row step with resting ends equals the rule on all integers, and that a line obeys the raw six-neighbour rule. The kernel then evaluates 8 cases × 781 updates. Launch times beyond 0..3 follow from the period 4. Runs in 26 s.

**How it works.**
1. *Reference +*: passes the record (moves it to −4), is returned by the composite mirror with lag +228, passes the record again and moves it back to 0. *Reference −*: reflected at the record at once, lag −8.
2. These two echoes differ by 236 ≡ 2 mod 6. The gap G ≡ 0 mod 6 is chosen so that the echo of a + reference meets the data pulse at lag difference 0 mod 6. Both are then delayed by 26 ≡ 2 mod 4: **the data class is flipped**. The echo of a − reference meets it at difference 2 mod 6, which keeps the class.
3. So the data pulse arrives with class "+ iff different", whatever T is. This is the comparison.
4. "Different": it passes, and the record rests at −4 (from T+401 to T+590 in both phases). "Same": it is reflected and the record stays at 0.
5. The query arrives with class − in all cases. It is reflected at the record and shows its position through its exit time. It does not disturb the record. The dwell lasts beyond the query.
6. The data pulse comes back from the mirror and resets the record.

**Storage time.** It is the round trip to the mirror, 6D+60 for mirror position D. Tested for D = 20, 30, 60 (D even) with gaps 6D+90 … 6D+150 in steps of 6: "same" iff G ≡ 0 mod 12 [finite]. Longer storage costs a longer gap in the signal.

### 3.2 Repetition
**Theorem 2 [proof].** A sender adds each pulse at layer about −100 when due (300 ticks before its nominal lag). If successive launch times differ by at least 1260, every round reads its message correctly.
*Proof.* Free pulses satisfy the recurrence, and each pulse is added at an empty place, before anything has met it: at that moment the nearest echo of the same round is still more than 25 layers to the right. So the fields agree with those of Theorem 1 from then on. By Theorem 1 the region near the device is exactly at rest from T+741. The last exit lag is at most 620, so its pulse is at layer ≤ −110 by T+950. The next pulse is added at or after T+960. Echoes left of the sender keep moving left at the same speed and never return. The resting device has period 4, so any next launch residue is covered. Induct on rounds. ∎ (Replay: 3 × 5 random rounds in `check.py`.)

**Prepared trains.** If all inputs start on the two initial slices, inputs must cross old echoes. Period ≡ 0 mod 6 fails. Period 908 works for all words of 4, 5, 6 rounds and all four phases (exact replay), and for all 8-round words and random words up to 300 rounds in lag arithmetic (rules 7). An infinite proof needs a closed table of crossings plus spacing control. It is not done.

### 3.3 Finite size
**Bounded time [proof].** Influence moves at most one cell per tick. Cut the line to |y| ≤ J. A centre cell is at distance ≥ 2J+1 from the nearest removed cell. With J ≥ 392 the centre columns of Theorem 1 are unchanged through 782 updates. For K updates take J > K/2. So a box finite in all three directions performs any preset number of rounds. It does not run for ever: the ends decay.
A 4×4×N torus is a closed version; its four lines run four independent messages at once (checked with the raw rule).

### 3.4 A truly compact signal
**Theorem 3 [Lean].** Put the pulse P on the single column (0,0). Put oscillators r(t−w) on the columns (1,−1) and (−1,1), layers lo..hi. While 3lo ≤ t+2 and t+4 ≤ 3hi this is an exact solution on Z³. All other cells rest at 3. The guides are not changed.
*Reason.* Each of the four cells beside the pulse sees pulse + one guide cell. When the pulse is ±2 the guide is ∓1. The sum is within ±1 and rounds to zero. Guide cells see sums 0 or ±1, so guide ends need no closure.

**Lemma [proof].** A resting screen S (S(t+2) = −S(t)) must satisfy |pulse+S| ≤ 1. For pulses of both signs this needs S ≤ −1 and S ≥ 1 at the same tick. For a right- and a left-mover in the same sector the ticks of value ±2 differ by 6w + const, so they shift by 2 mod 4 from one layer to the next. Hence at every second layer S would need both signs. ∎ So this wire is one-way and phase-locked.

**Consequence.** Among the signals found here there is a trade-off. An infinite line carries any launch time and both directions. A finite wire carries one phase class (two launch residues out of four) in one direction. In the finite case the guide *is* a clock supplied in advance.

**Read gate [finite].** Add one oscillator with phase t−w−2 at (1,1,w₀). The pulse leaves 8 ticks later (lag 2 → 10). All cells return exactly. Two such cells give 16. So a compact stored bit controls a later compact action and survives.

## 4. Controls and negative results
- G = 362, 368 (2 mod 6): the "answer" depends on the launch phase. An ordinary mirror instead of the composite one: the same failure. The conditional flip is what gives the independence of T.
- No record oscillator: no dwell. Opposite signs inside one signal: the line fills with debris.
- One wrong level in one cell (repeated on the 4×4 torus) destroys the reset. The device has **no error tolerance**.
- One wrong level beside the finite wire destroys the pulse.
- Resting *static* profiles do not help on a line: 2d = R(d_left+d_right) has no bounded nonzero solution. The device is instead a period-4 object that works for all four phases. Planar terraces and body-diagonal planes were not explored.
- Resting clusters never toggle in one collision (result 6). Memory is position only. The comparison comes from pulse–pulse collisions.
- Compact write search (`searches/`): about 2 × 10⁵ static random surroundings of the wire, plus symmetric placements of up to 3 orbits (about 9 × 10⁴ static, with and without an oscillator on the wire axis). Every clean transmission left all cells unchanged. Changes always came with growing debris. Two apparent absorptions were artefacts of the small box and failed in a larger one.
- Two wires sharing a guide: no interaction for lag difference ≥ 8; avalanche for 0 or 4. About 6 × 10⁵ random static additions (with repeats) gave no clean gate.

## 5. Resources that remain
- **Sender**: the reference pulse, the data pulse, the query with a fixed offset 500. The query is part of the signal. A query at an unrelated time has a random class; half of those would pass the record instead of being reflected.
- **Device**: 8 oscillator columns' worth of data per line (4 positions, 2 sectors), exact registration, exact background. Prepared, not self-assembled.
- **Line**: infinite in the direction (1,−1,0), or periodic, or finite for bounded time.
- **Spacing**: sender distance ≥ 100 with gaps ≥ 1260, or a prepared period 908.
- **Reading the exit** still means recognising a time order: the query leaves before or after the data pulse. A person with a clock is not needed, but the final record is in the outgoing stream.
- **Dwell time**: the record cell is also at −4 for about 240 ticks early on when the reference is +. The answer window is defined relative to the signal, not by the cell alone.
- **Service**: the three pulses survive in shape, sign and number, and launch class and message can be recovered from the exit gaps. They are reflected, not transmitted, and their spacing is changed. A second original-type receiver placed behind the device gets nothing.

## 6. What this means
- **For the clock question.** The earlier 75 % limit was for a single unmarked block. A reference pulse inside the signal removes it natively. The cost is one pulse and a longer signal, not an external clock.
- **For the reset question.** No balancing train is needed. The echo of the written pulse is the reset. The record is erased only because the pulse that carries the information returns and leaves. This agrees with reversibility: the old answer sits in the echo.
- **For OI.** A local observer in the sense "compare, store, act, clear, repeat" exists inside this rule. It is a classical, fragile, tuned machine. It gives no quantum rule, no polarisation and no reason why such observers should be typical.

## 7. Best next step
Find a compact write gate, or prove there is none. Concretely: a finite set of cells next to a guided wire whose resting state after the passage differs from before. The clean-passage data suggest a conserved quantity of the guided channel. Proving "a cleanly transmitted pulse never changes resting cells" would show that compact records need pulse absorption or pulse–pulse collisions. After that: a turn-around that passes a pulse from a right-going wire to a left-going one, which would make the device of 3.1 finite for ever.

## Files
`check.py` (all computational claims except the searches and the 5–300 round trains, about 5 s), `observer.py`, `clusters.py`, `gate.py`, `g3.py`, `lag.py`, `base.py`; `Observer.lean`, `Wire.lean` (Lean 4.37.1 core; axioms propext, Classical.choice, Quot.sound); `searches/` (exploration: `o4.py` 5–6 round trains, run from the parent folder, `coup.cpp`, `enum3.cpp`, `search3.cpp` with logs).
