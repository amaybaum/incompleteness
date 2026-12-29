# BUILD: a self-running world with links

**Result.** The world exists. It is exactly one-to-one, nobody schedules contacts, every cell shows a digit at all times. It wins the nine-question game 9 of 9 with pairs it made itself. It is **not** an explanation: the rules for changing links were read off the quantum formula. The price is instant hidden influence along links over any distance, and fresh helper cells for every turn.

## The law
- **Places.** Ring; every cell moves +1 or -1 per step. After moving, cells at the same place touch. Kinds, fixed at the start, decide what the touch does. Kinds: halves (two), turners, notes, phase cells, kicking notes, carriers.
- **Storage.** Per two-valued cell: shown digit x, mark *free* or *tied*, phase 0..3 (tied: 0 or 1). Per pair of cells: one link digit. Per turner: coin, memory, arm.
- **Meaning.** Tied cell: x = own constant + sum of x over linked free cells.
- **Pairing contact.** x_R += x_S; links and phases rewritten accordingly.
- **Turn of a.** (1) Tied: becomes free, links kept, x := coin. (2) Free, no tied partner, even phase: becomes tied, links kept, x := constant + sum over linked cells, old x goes to the turner's memory. (3) Odd phase: x stays, links among all neighbours toggle. (4) Free with a tied partner: the two first exchange marks, then (1).
- **Sign term.** When a rewritten link meets itself, x*x = x adds phase 2. This one term makes the reversal.
- **What a step reads.** The touching cells and cells up to two links away, *wherever they are in space*.

## Results
| Test | Result | Label |
|---|---|---|
| Links = simple quantum states | 6, 60, 1080, 36720 pictures for 1-4 cells; every contact right for 1-3 cells | ALL CASES |
| One-to-one, each contact | all digits, allowed or not, 1-3 cells | PROVED; ALL CASES |
| One-to-one, whole world step | 829,440 states in 12 arrangements of places, no collision | ALL CASES per arrangement |
| Nine-question game in the world | 9/9; each side blind to the other's question; later or earlier asking the same | ALL CASES |
| same, sign term removed | 8/9 (always loses one question) | ALL CASES |
| same, links between the sides removed after parting | 6/9 | ALL CASES |
| S with x and p, one prepared pair | 2, not more | ALL CASES |
| Three-cell paradox | reversal comes out exactly | ALL CASES |
| Joining pairs, parting and recombining | right; pair returns to blank unless a note was taken | ALL CASES |
| Random plans, 3-5 cells (250) and 8 cells (30) | no difference from quantum chances | CALCULATED |
| Decisions by earlier results | right if the deciding cell isn't turned or changed later (150 plans); one such plan also run inside the world | CALCULATED |

**Why the chances agree (PROVED, paper).** Start: all cells blank, coins even and independent. Then x is evenly spread over the allowed patterns, and each contact carries this spread to the next one. Turns need a fresh coin and blank memory. No signals follow from agreement with quantum chances; they aren't a separate achievement.

## Where signals appear
- **A decision that is taken back.** If the deciding cell is turned afterwards, the far side sees it: 16 of 1,555 plans of up to 4 acts (9,330 cases). Cure: the decision first copies its digit onto a cell that is never touched again. Then 0 of 4,662 cases show it, and 150 of 150 plans agree with quantum chances. So decisions must leave a permanent trace.
- **A used turner.** Its coin is spent after one use; a second use only undoes the first. From the third use signals appear (26 of 1,089 cases). My first version of the game let one turner serve two halves: it still won 9/9, but with signals.
- **On a small closed ring** used helpers return (one example repeats after 216 steps). The right chances therefore hold only while fresh helpers last.

## Cost
- **Digits:** at most n(n-1)/2 for links plus 4n in cells. The leading term equals the known lower bound (1802.07744), so for two-valued cells this can't be much cheaper.
- **Growth in time:** each turn spends one turner (coin, memory). Each permanent note is one more cell that can carry links.
- **Links per cell aren't bounded.** After long random contacts nearly half of all pairs are linked: 236 of 496 for 32 cells, up to 25 at one cell (CALCULATED).
- **Links also appear between cells that never touched** (joining pairs, turns with odd phase). They come from a chain of contacts, not from a contact of the two.
- **Reach:** in 60,000 random contacts on 12 cells all changed links lay within two links of a touched cell (CALCULATED).

## Delay
- If both sides are asked before news travels along the links, each answer depends only on common and own digits. Then at most 8/9 is possible (PROVED, known argument). This world falls to 6/9 (ALL CASES).
- **A preferred order.** Two far turns in either order give the same links and chances, but other shown digits for 4 of 8 coin values. The law must fix an order of far contacts (here: by place).

## Grade
- **Dynamics: middle.** Self-running, reversible, storage fully attached to cells and links. Not strongest: news along links is instant, and the standard form of links uses a numbering of the cells.
- **Origin of the reversal: weakest.** The sign alone is one choice between two one-to-one laws (with and without the term). But the remaining link rules were also taken from the quantum formula.
- **Ceiling, attainment, exclusion:** nothing new. S stays at 2; nothing here excludes stronger links.

## Written in by hand
Link rules and sign term; numbering of cells; order of far contacts; blank start, even independent coins; fresh turners; table of kinds; starting places (they are the experiment's plan, questions included); decisions leave a permanent trace; notes can't be turned.

## Smallest thing left to explain
Why a link that meets itself counts 2 in the phase and not 0. Next: why a turn may use the digits of linked cells far away without delay, while no visible message can.

## Not done
No proof that link changes always stay within two links. No signal test over all arrangements of the moving world; plans were tested contact by contact. No lattice in more dimensions. Phases finer than quarter turns (needed for S above 2) don't fit this storage.

*Forecasts (hashed before calculating):* right, except links removed (6/9 instead of about 1/2) and quick asking, which fell below its limit. The signal from the shared turner in my own first version was a surprise.
