# BUILD, stage 2
**1. World with a noisy region: confirmed, rebuilt from the text** (`reb.py`; my commands arrive as travelling plane patches, not as solved patterns)
- 64 of 64 runs (e = 0.99 and 0.9, all four settings): A's answer = region digit *W*(8), A + B = *a·b*. So *S* = 4 at tick 9. Run back exactly: yes. Distances 54, 54, 32, all above 24.
- Start digits in *W* at ticks 2 to 16: 7, 13, 43, 49, 55, 85, **259**, 265, **127**, 133, 307, 337, 343, 517, 1555. The count 259 at *T* = 8 is right, but **the number doesn't grow steadily**: at *T* = 10 it is 127. Quote it per tick.
- B sees *W* + *a·b*, so A's choice shifts B's chances by exactly e^N (proof: means of independent digits multiply): 0.074 at e = 0.99, 1.4·10^-12 at 0.9. Reading *W* at several ticks doesn't help quickly: over ticks 8 to 16 every sum of *W* digits still holds at least 127 start digits (all 511 sums).
- **Is the evenness derived? Partly.** Exact evenness of one digit is replaced by: about N digits, each a little uncertain, **independent, and known to nobody**. That is weaker and sturdier: whoever knows m of the N digits gains only e^(N-m). But independence and "never handled" do the work and remain premises about the start.
- What the law must also refuse: **a second output cell of B that reads the same *W***. With settings 0 and 1 the two cells differ by exactly *a*: certain signal with one pair (one line). The law has only one such link because links sit at chosen sites. A law alike at every site would have to offer it.
- (I) isn't met: A's note *W* and own *a* name both of B's answers. Asking later reads another *W*, so an answer can't be asked again at the link.

**2. Feeding my world from such regions: works** for the supply; also for note partners and the fresh digits of decisions, one region each (paper).
- Exact with uneven hidden digits, all plans up to 1 and 3 acts: supply uneven by 0.1 gives signal 0.1; note partners 0.1 gives 0.1; all 0.1 gives 0.1; all 0.01 gives 0.01. So the signal is e^N in those plans, in general at most the sum of the unevennesses (paper).
| My assumption | After feeding |
|---|---|
| 1 even, unknown digits | replaced by: independent, slightly uncertain regions, not handled |
| 2 link acts once, between unmarked cells, mark never returns | **remains.** For supply handled in part it is no longer needed. Marks can't guard a region: they'd have to spread with the influence and would soon cover everything |
| 3 deciding costs a fresh digit | **remains**; its digit can come from a region |
| 4 no joint question for two pairs | **remains, untouched** |

**3. Two pairs**
- In OBST's world and the coordinator's, *y1*+*y2* can't be asked: B gets one answer per link digit. **They don't need two pairs to fall.** A second cell reading the same link digit is enough: in OBST's table the blank cell beside it, here the second output cell.
- **The statement isn't new in substance.** #2118 (section 2, table row "exactly like ordinary digits": 2) says that for equal, independent pairs above 2 the two parity questions can't be the same. New: only the size of the signal. Equal, independent pairs and "y = x+p can be asked jointly" stay premises. Lean: `Two.lean`, no gaps.
- *Proof* (steps 3, 4, 6, 7 in Lean). (1) A asks *s*, gets *a*. B's half then holds definite *x*, *p*; put *X* = *x*+*a*, *P* = *p*+*a*, with signs ±1. (2) *E_s0*, *E_s1* are the means of *X*, *P*; *e_s* is the mean of *XP* = sign of *y*, since *a* cancels. (3) For signs, *X*+*P* ≤ 1+*XP* and *X*-*P* ≤ 1-*XP*. (4) So *S* ≤ 2 + *e_0* - *e_1*. (5) Two equal, independent pairs: the joint answer has mean *e_s·e_t*. (6) No signal: *e_0*² = *e_0e_1* = *e_1*², so *e_0* = *e_1* and *S* ≤ 2. (7) Otherwise the two differences add to (*e_0*-*e_1*)² ≥ (*S*-2)², so one is at least half of it: in chances (*S*-2)²/4. ∎

**4. OBST T3 and T4: both right**
- T3: a reversible law keeps the total lack of evenness. A record of one pair (*a, b, A, B*) is equivalent to (*a, b, A*, "won or not"), so it has at most 3 + *h*(*w*) digits of entropy, *w* = (4+*S*)/8. The lacks add over pairs, and *h* is concave. Hence *N*(1-*h*): 0.189, 0.399, 1. Needs two-valued cells and one cell per entry.
- T4: additive in all 6 counts, rounded in counts 1 and 4; 16/32, 16/32 and 25/32, 25/32 confirmed. **Stronger for the rounded law:** its function is unchanged if all six neighbours flip (*n* to 6-*n*). So if all others in that sector are even and unknown, the new digits of any number of cells say nothing about the digit after one tick, not only those of one cell (old digits of its fellow neighbours not looked at).
