# CRIT, first return: what an opponent asks of a law with links
## Results first
1. **The contact rule leaves exactly one free choice: ordinary digits or quantum.** Take all combined questions on n two-valued cells and demand only that questions that can be asked together add up consistently, up to a reversal. Then for n = 3 and n = 4 there are, after relabelling results, exactly 2 sign laws: no reversal at all, or the quantum one (ALL CASES; n >= 5 GUESS). For n = 2 there are 32, and 2 remain if all cells and simple contacts are treated alike. **So neither consistency nor symmetry of the simple contacts can pick the quantum law: both laws have them.** A construction that "gets" the reversal took this one bit from somewhere. The first question to BUILD: where?
2. **Winning the nine-question game with links proves nothing by itself.** A link that only remembers "which question was asked first" wins it always, without signals. The same link with another table gives S = 4 (ALL CASES).
3. **Price of any such law (settings free, one definite result each):** influence faster than every fixed speed; entries at the far end change, or are read from afar; a start that isn't completely even; links that can't be deleted from one side without a trace (all PROVED). For full simple quantum contacts also: memory per cell grows with the number of cells (from a QUOTED bound).
4. **Bounded links per cell and all simple quantum contacts don't go together** in the class of that bound. With 6 links per cell plus 2 bits of its own it fails from 80 cells on. OI's text wants *bounded* degree for prepared links (Main, 392; SM, 108).
5. **A signal condition on the law alone exists and is exact** (section 3), provided the undetermined results come from even, fresh digits that nobody else can reach.

## 1. Where quantum mechanics can slip in
| Place | Hidden import | Test |
|---|---|---|
| T1 sign rule | "xx and pp both even, therefore yy odd" | set the sign additive, change nothing else. The game must fall to <= 8/9. If the sign comes from a table, from powers of i or from "p after x costs one": written in |
| T2 the question y | y = x+p has its own result, tied to others by the sign rule | list every place where y is defined. Can the law run without naming y? |
| T3 table f | the winning pattern | replace f by any other table. If the machine works as well, f was written in, not explained (result 2) |
| T4 asking | "undetermined -> fresh even digit; determined -> repeat" is the projection rule for simple quantum contacts | who decides that a result is undetermined? Search of a whole table = global. Count the cells read |
| T5 choice of entry | which link is rewritten by an asking | choose another allowed one: no chances may change. Renumber the cells: likewise |
| T6 what a link is | link = "agree in xx and pp" is already a quantum pair | start with single blank cells only; links must come from contacts |
| T7 local rewriting of links | rule for graph states = quantum arithmetic in another notation | same as T1. "Only links, no table" isn't enough |
| T8 decisions | a rule for "undetermined cell decides" | section 3; do the decision twice, the link must be back |
| T9 start | blank links, blank notes, even supply, supply unreadable | (a) links also even: game must drop to <= 8/9, else there is a hidden blank; (b) reveal supply: a signal must appear |
| T10 kind of cell | two-valued cells chosen | three-valued: the sign can be relabelled away, digits do everything (QUOTED Gross). The reversal hangs on the EVEN number of values. Say so |
| T11 clock | A always before B, or a scheduler | both orders and the same tick (section 2a) |
| T12 the score | rows made to have the right parity by the program | ask three separate notes one after the other, multiply afterwards |
| T13 all squares | one built for the purpose | quantum law: all 10 squares on two cells are reversed; other unsymmetrical laws 4 or 6; digits 0 (ALL CASES) |

## 2. What every such law pays
Common premises: P1 each result is a function of the complete hidden state and the settings; P2 every setting can be chosen in every hidden state, with the same chances of hidden states; P3 A is finished before B's setting is chosen.
**(a) Speed (PROVED).** If B's answer didn't depend on A's setting, both would have fixed answers and win at most 8 of 9. So the chances that A's act changes B's answer, added over the 9 setting pairs, are at least 9w - 8 (w = chance to win); for Bell's test, over 4 pairs, at least (S-2)/2. If asking takes at most t ticks at every distance D, the influence covers D in t: no fixed speed is enough. *Way out:* answers wait for a messenger. Then asking takes longer with distance, or early answers win <= 8/9: a visible difference.
- *Same tick:* if both results are fixed before a link can report the other setting, the win is <= 8/9 (PROVED; my link world: 5/9). So the law needs an order of events or a second tick, i.e. a hidden "first".
- *Moving:* if a link stores the partner's place, moving one cell must rewrite the other end at once. If the link is an extra adjacency, it must be carried along. Either has to be a rule of the law.
**(b) Far entries (PROVED).** Whenever A's act changes B's answer, then either an entry at B changed though no one touched B, or B's asking read an entry that A had touched. "Links instead of influence" isn't a third way: a link entry *is* a memory that both ends reach without delay.
**(c) Memory.** *Addresses (PROVED):* m groups at A paired with m at B in any order, every pairing wins always, and in each hidden state a group influences at most k partners. Every hidden state then belongs to at most k^m pairings, so at least log2(m!) - m log2 k bits: the need per group grows like log2 m. A fixed number of bits per cell isn't enough.
*Full simple contacts (QUOTED bound, my numbers):* 100 cells need 4,994 bits, 1,000 cells 499,917, about n/2 per cell. A memory of 3e122 bits would serve about 2.4e61 cells linked at will. With k addressed links and 2 own bits it is too small from n = 11, 22, 35, 80, 185 on for k = 1, 2, 3, 6, 12. A law with bounded links must fail somewhere: BUILD should show at which number of cells or steps. The bound's premises (disjoint supports) apply only if the law is meant to be exact.
**(d) Uneven start (PROVED; new for the game).** A's act (notes included) is one-to-one, all states equally likely. Let T(z) be the 3x3 table B would answer in state z; every column is odd, so at least one row is odd. A's act only shuffles the states, so A with row r meets every T equally often, and on an odd row can match at most 2 of 3. Win <= 1 - 1/9 = 8/9. Same for a start that is even on a set A's acts don't leave. Check: 20,000 random worlds, best exactly 8/9; CONTROL half of the states empty: above 8/9 in 1,718, up to 1 (CALCULATED). My link world: 1 with blank link, 11/18 with even link.
**(e) Where does a deleted link go? (PROVED).** Premises: acts are one-to-one; links are laid only when both ends meet. If A alone could turn "linked" into "unlinked" with nothing else changed, the reverse act would let A alone lay a link. So a one-sided end must leave a trace: usually the link moves on to the note. Counted: turning M link patterns into one needs log2 M bits elsewhere. Links vanish without trace only when the ends meet again and the contact is undone. In a long run links or used notes pile up; "links disappear" must say where the pattern went.
**Ways out of everything above:** results not definite, settings tied to hidden states, or delay.

## 3. Signals
**Condition (PROVED).** Let T be the link pattern (with all values), and let each contact change T with chances from fresh even digits. The law gives no signals from A to B in any plan, for any starting T, **exactly if** there is a list of numbers R(T), "what T means for B", such that
(i) every single contact of A leaves R unchanged on average over the fresh digits, for every T; (ii) after every single contact of B, for each visible result m, chance(m) times the new R is a fixed linear function of the old R; (iii) chance 1 itself is among the numbers.
*Enough:* go through the plan step by step; later steps may depend on B's notes, since (ii) holds for each result. *Needed:* take R = chances of all plans of B; (i) is then "no signals", (ii) is "one more step is again a plan". [] Asking notes is included if notes are B's cells and p of a note is among B's contacts. A cell held by a third party counts on A's side; run the test for every way of dividing the cells. It is a one-step test, finite for a given number of cells.
**Not in the law:** that supply digits are fresh, even and out of reach. In a reversible world they are cells too, so this is a premise about the start. For *every* start of ALL cells, no signals forces S <= 2 (last round).
**A linked cell decides (exact, all branches).** A and C linked; B holds C, D = 1, blank E; "E += x_C if D".
| rule for undetermined x_C | signal, one decision | decide, A acts, decide | link whole after deciding twice? |
|---|---|---|---|
| counts as "no" | **1/2** | 1/2 | yes |
| draw it now | 0 | 0 | **no** (quantum: yes) |
| use a hidden value, no kick | 0 | **1/2** | yes |
CONTROL D = 0: no signal in any row. So each simple rule either signals or isn't reversible. Quantum mechanics keeps a joint record of C and E; if D is undetermined too, it leaves the simple states and a table of links no longer suffices (from memory: known). An honest link world says: decisions only by cells with a determined value. But then deciding cells must be *known* to be determined: who checks that?

## 4. Comparison worlds
- **Additive sign:** links are then mere bookkeeping of equal digits. Pairs, agreement in xx and pp, asking that spoils, swapping of partners, no signals: all there, with 2 digits per cell and lattice speed. Game <= 8/9, S <= 2. Anything BUILD shows that also runs here is no evidence for links.
- **Stronger:** the "who was first" link with table r·c: S = 4, no signals in single askings; link not read: S = 2. It isn't among the two laws of result 1: there a combined answer must be the sum of separate ones, up to a reversal. So *exclusion* of stronger laws comes from that rule and *attainment* from the one free bit. They are different premises.
- With simple contacts alone S stays at 2 although the game is won; 2.83 needs more.

## 5. Checks, failures, limits
- Wrong or repaired: the first c4.py cut an already cut link again, giving a false signal 1/4 for "draw it now"; corrected, the first version is kept. The second version also adds up differences (1/2 instead of the largest single one, 1/4).
- Expected "even number of reversed squares": right (0, 4, 6, 10). n = 3 having only 2 classes *without* demanding symmetry wasn't expected. n = 4 was run afterwards, no forecast; it used a sample of the conditions, which can only leave too many classes, so 2 is exact.
- Result 1 assumes the pattern of which questions go together (even commutation rule) and that combined questions exist. That is already a good part of quantum mechanics and is written in.
- Section 3 covers division into two sides at a time; nothing is in Lean. No world in space was built here. No verdict on OI or quantum mechanics.
Files: SHEET.md (hashed before the runs), c1.py to c5.py, c4-first.py. 3.6 of 120 processor seconds.
