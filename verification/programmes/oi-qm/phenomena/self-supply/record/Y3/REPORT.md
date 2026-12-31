# Y3. Opponent of S1: can an observer keep itself supplied?
Read N33/COMMON.md and N33/S1/REPORT.md first. Rounded rule, q = 2, unchanged. Mark = cell that differs from the stripes (⌊t/2⌋+x+y) mod 2.
Tags: [Lean], [proof] on paper, [finite], [numerical], [reading].

## 1. Answer
S1's eternal reader stands. I confirmed it with my own program on the raw rule.
**S1's main negative result falls.** A source of six wrong cells takes in two unknown streams and forms their AND again and again, without end. No timed helper is prepared.
With two copies of a message and a two-slot code this gives lasting *detection* of an error. It never reports a wrong bit after one damaged signal.
**Repair is still open.** I found no repeated majority vote, and no source that heals itself. Rod, background and endless streams are prepared, not produced.

## 2. Table: S1's claims
| S1 | Verdict | Corrected wording |
|---|---|---|
| 1–3 reader, exact for all ticks and every lane content | **confirmed** ([Lean] read; own raw 3-D program, 3 random lanes, 84 reads) | – |
| 4 one use | confirmed as a Lean statement | – |
| 5 endless messages | the order argument holds; I give it more fully in 3.3 | the input slows down: bit n comes 2 ticks late for every earlier 1. The outgoing copies run through the supply lane |
| 6 rod of 5×5 columns | confirmed: statement read, Lean compiled again | – |
| 7 several rods | read, no gap found; not tested | – |
| 8 one majority vote | not re-run; single votes are common in my search too | – |
| 9 repeated AND: at most three uses | **refuted** | repeated AND runs for ever [Lean with 3.3] |
| "no source accepts two lanes" (about 9,000 sources) | true only for *arbitrary* lane contents | with spaced signals 527 different starts work (10 random word pairs each; starts not reduced by symmetry) [finite] |
| reason: echoes spoil the timing | **wrong for opposite lanes** | both lanes get the same echoes, so both are late by the same amount and stay in step |
| "no timed supply line" | justified | helpers are not prepared. The two input streams must still arrive in step with each other |
| "autonomous" | justified for the helpers only | set by hand: stripes in an endless rod, the wrong cells, the lanes, the spacing and the common arrival time |

## 3. The repeated AND gate
**3.1 Start.** Slice 0: (0,1,0), (1,1,−1), (1,1,1). Slice 1: (1,0,−1), (1,1,0), (2,1,1). Period 6 from the start. Exact form at slice n:
- (0,1): height 0 at every even n, **nothing else ever**. This is the held cell away from all outgoing signals.
- (1,1): |z| ≥ 2 with |z| ≤ n−3 and n−|z| ≡ 3 mod 6; |z| = 1 at even n; z = 0 at n ≡ 1 mod 6.
- (1,0): z ≤ −2 with n+z ≥ 0 and n+z ≡ 0 mod 6; z = −1 at odd n; z = 0 at n ≡ 4 mod 6. (2,1): its mirror image in z.
- Lane a = (−2,1), signals going up. Lane b = (−1,2), signals going down. Contact cell (−1,1,0).

An empty cell changes only if three side neighbours are wrong. At the contact cell these are the held cell, a and b.

**3.2 [Lean], Gate.lean, core Lean, standard axioms.**
- `and_for_ever`: for all contents of both lanes in which every double arrival is isolated (`Isolated`: nothing else within 6 cells), the field solves the raw rule at all cells and ticks. At every odd slice a blank contact cell takes the value a(0) AND b(0) of the slice before. Two ticks later it is blank again.
- `source_untouched`: outside lanes and contact cell nothing depends on the messages. `start`: exactly the six cells.
- `one_use`: for all four input pairs. Both inputs go on. If both were 1, each lane also gets one echo running back.

**3.3 Every spaced message is isolated** [proof; Q even, Q ≥ 20 ticks between bits].
Let N(j) = number of earlier uses with answer 1. Claim: use j takes place at its nominal tick + 2N(j), in both lanes.
1. Signal and echo that cross lose 2 ticks each (S1, [Lean] `crossing`). Nothing else in a lane costs time.
2. Signal j must cross exactly the echoes of earlier double arrivals. They are the same in both lanes. So both signals of bit j are late by 2N(j).
3. The signal ahead has crossed at least as many echoes as the one behind it. The gap is Q·k − 2·(echoes between them). The same holds for echoes with the roles exchanged. At most two objects of the other kind lie between two neighbours, so gaps stay ≥ 16.
4. So every crossing is isolated, and it takes place at least 7 cells from the contact cell. The held cell is there at every even slice, so a delay by 2 does no harm. Induction over j. ∎
This induction is **not** in Lean; there `Isolated` is a hypothesis.

**3.4 [finite].** All 65,536 pairs of 8-bit words at Q = 20 are right. All pairs of 6-bit words are right at Q = 12, 16, 20, 24, and of 5-bit words at Q = 10. At Q = 8 it fails for 205 of 1,024. The first program uses the two lanes alone (exact by `law`). A second one uses the raw rule in 3-D (check.py: 8 word pairs, whole source compared with 3.1).
**3.5 Rod** [Lean] `rod_gate` (GateRod.lean, adapted from S1). Stripes are needed only in −3 ≤ x ≤ 3, −1 ≤ y ≤ 3, with zeros outside. One 6-bit word pair also checked on the raw rule. The rod must be endless along z.

## 4. Errors
- **Two copies, two slots.** Bit 1 = signal in slot 1, bit 0 = signal in slot 0, the same in both lanes. Exactly one slot fires per bit.
  One added signal in one lane is ignored. One removed signal leaves both slots silent: the bit is reported missing. It is never read wrongly, and later bits stay right [Lean for one use; finite: 16 single changes of a 4-bit word].
  Every bit then costs exactly 2 ticks of delay. The timing no longer depends on the data.
- This is detection. The missing bit is not restored.
- **One extra wrong cell** near the running gate (8×6 columns, 11 heights, 6 ticks, 1,584 flips): 1,215 without effect, 3 only shift, 30 cost one use, **336 (21 %) spoil later uses** [finite]. With the two-slot code 474 (30 %) of a longer run. The source does not heal itself.
- The code does not protect the source. For that several rods are needed, as in S1 (7).

## 5. Waste
Near the device nothing piles up. The source sends out 2 signals upwards and 2 downwards every 6 ticks. Each answer 1 adds 2 echoes. The echoes run back **through the incoming lanes**. They cost the later input 2 ticks each, and nothing else.

## 6. Majority and repair: negative results
- **Single majority votes** with a held cell exist in great number (1,178 placements on 516 sources).
- **Repeated:** none of them gave repeated votes with one bad lane. Tested with plain words at spacing 24, and with the two-slot code timed so that each bit meets the same phase. A further run on up to 1,500 larger sources (7 marks) was cut off by the time limit; no success until then.
- Likely reason [reading]: of three lanes two run in the same direction. When these two meet at the held cell, the contact column usually sends out signals of its own. Later inputs run into them. All 5,577 placements of a *parallel* AND also fail when repeated.
- That parallel AND is useful once: the answer leaves as a fresh signal in a column of its own [finite].

## 7. Resource account
| | AND for ever | two-slot detector |
|---|---|---|
| Wrong cells prepared | 6 | 6 |
| Timed helpers | 0 | 0 |
| Background | stripes in an endless rod of 35 columns | same |
| Correlations used | positions of the six cells; the two inputs arrive together | also: the two lanes are copies |
| Signals in | the two unknown streams | 2 per bit |
| Signals out | both inputs, 2 echoes per answer 1, source trains | inputs, 2 echoes per bit |
| Ticks per use | 10 or more (proof: 20) | two slots |
| Store | contact cell, blank after 2 ticks | same |
| Kept inside | nothing; the record is the echo | same |
| One error | one signal too many or too few in a lane changes at most that one answer | detected or ignored |

Finite operation needs a rod about as long as the working time. Indefinite operation needs an endless rod and endless input. What grows is the exported record.

## 8. From the dynamics, from preparation
Dynamics: clock, held cell, reset, AND, echo, equal delay in both lanes. Preparation: rod, six cells, lanes, spacing, arrival in step.
For question 3: neither copying one stream nor AND of two streams shows a restriction by kind here.

## 9. Next step
1. Repeated OR or NOT next to this AND. With the two-slot code NOT is an exchange of slots; I built no device for it. AND with NOT would give majority by a chain of gates, without three lanes at one cell.
2. The echo is the answer as a signal. Can a second gate use it? That is the first link of such a chain.
3. Induction 3.3 in Lean.

Files: Gate.lean, GateRod.lean, Copies.lean (from S1), lean.sh, lean.log; check.py, check.log (3 s); words2.cpp (3.4), flips.cpp (4), eng.h with t0.cpp (engine against raw rule), held.cpp (sources), gate.cpp (repeated AND), types.cpp, rep.cpp, maj.cpp (votes), ca.py; runs/ (lists and logs). Compile with g++ -O3 -march=native.
