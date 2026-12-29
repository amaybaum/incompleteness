# CRIT, N12 tasks 3 and 4: growth and budget
## Results first
1. **Memory and travel are cheap; only TIME could be large, and for time nothing is proved.**
2. **Memory (PROVED):** an experiment with n quantum bits and g contacts, deciding ones and noted results included, needs no more memory than its own history plus about n + g digits. So no exponential lower bound on memory can exist for experiments with few steps.
3. **Travel (PROVED upper bound):** never more than the description of the questions on one side, about g(3 log2 n + 4) digits. The lower bound of order 2^n uses questions that are themselves 2^n digits long. For exact statistics travel lies between c*g and about g log n, as long as g <= 2^n.
4. **OI's budget:** about 3*10^122 binary digits at the horizon. A million contacts on 1,000 quantum bits need about 3*10^7. The capacity is never the problem.
5. **No prediction follows (stop rule).** A general proof that the needed time grows faster than every power would also prove P different from PSPACE, an open problem. OI makes no statement about how much its hidden part can calculate.
6. **Supply:** one run of a pair with S = 2.83 uses up at least 1.60 unknown digits (PROVED, reached). Even generous counts stay about 10^10 below the capacity. It doesn't matter for the budget.

## 1. Travel
**Upper bound (PROVED).** Let A's circuit be described in D_A digits (contacts and decision rules). Shared unknown digits r are given. A's result alone has chances that don't depend on B, so a = a(circuit A, r). Send circuit A to B's side: with r it fixes a as well, and b is drawn with the right chances given a. So D_A digits one way suffice. If choices are made step by step, each new choice is sent when it is made: still at most D_A + D_B, about 3 log2 n + 4 digits per contact.
**The lower bound of order 2^n** (Brassard, Cleve, Tapp; list in COMMON). Its questions: "multiply each of the 2^n joint states by a freely chosen sign", then a fixed joint question.
- Description of one such question: 2^n digits.
- Carrying it out: there are at most (c n^3)^g circuits with g contacts, so almost every sign pattern needs at least about 2^n/(3 log2 n) contacts (PROVED, counting). For n=100 that is longer than any experiment.
- **Does the bound ever exceed the description? No, it can't**, by the upper bound above.
- *For g contacts:* use the same questions on m = log2 g pairs only; they cost order g contacts. So exact statistics need at least c*g digits (from the quoted bound; c small).
- With a small allowed error: a power of 2^n is still needed for suitable questions, again with descriptions of length 2^n or more (QUOTED from memory: Regev and Klartag 2011, by way of teleportation).
**Rate.** Travel per unit of time is at most the number of contacts per unit of time times their description. A link that carries one digit per step has room to spare. What is needed is a link at all, not a wide one.

## 2. Memory
**Upper bound (PROVED).** Contacts from a fixed finite list (H, Toffoli and so on; other angles cost about log(g/error) digits more per contact).
1. The chance of the next result, given the history, is a quotient of two sums over paths. A path is fixed by one digit per H. To add up all paths one needs a counter (one digit per H, twice), the present string (n digits) and the running sum (about g digits): order n + g.
2. Compare with k supply digits per result: total error at most K * 2^-k for K results. Write down the result. Undo the auxiliary calculation: possible reversibly (Bennett). Decisions are just entries in the history.
3. Total: history + order(n + g) + supply. Price: up to about 4^(number of H) steps per result.
Check (path.py, 25 circuits, 4 bits): chances equal the state vector's exactly, ALL outcomes; control with one gate more differs in 25 of 25.
**OI's own construction** (Main 554) writes d^2 numbers per step, d = 2^n. That is an upper bound for ONE construction, not a need. It would pass the capacity near n = 200, a stored state vector near n = 400. The construction above avoids both, with far more steps.
**Lower bounds (QUOTED from memory, not checked):**
| case | memory at least |
|---|---|
| pairing contacts only, n bits | order n^2 (list in COMMON) |
| one preparation described by N <= 2^n digits, then one joint question ("hidden matching", Bar-Yossef, Jayram, Kerenidis) | order sqrt(N), if the description is no longer readable |
| arbitrary states, one two-valued question, fixed error | order 2^(n/2), nearly reached (Gosset, Smolin) |
| input of exponential length read once | exponential in n (Le Gall; Gavinsky and others) |
| continuous, short-memory models of all states | exponential in n (Montina) |
**All exponential ones need exponentially long preparations or inputs.** With few steps they give at most a root of the history's length. This isn't a gap in knowledge: by the upper bound it can't be otherwise. Only the claim "the state has to be stored" is false.
**OI's condition C3 asks for much less.** It needs log2(states) >= information about the past in the future (Main 78, 482-492). For n quantum bits that is at most n digits (Holevo, QUOTED). So meeting C3 doesn't show that the memory is large enough: pairing contacts alone already need order n^2.

## 3. Time
| | proved | believed |
|---|---|---|
| upper | 2^n * g steps with 2^n memory; about 4^g with memory n + g; in between, about (2 x depth)^n with little memory (Aaronson, Chen, from memory) | - |
| only pairing contacts | polynomial | - |
| t further contacts (T) | exponential only in t, about 2^(0.4 t) (from memory) | exponential in t is necessary |
| lower, general | **no bound that grows faster than a power** | exponential, e.g. for random circuits |
**Why there is no proof.** Quantum calculations fit into polynomial memory (section 2). Were P = PSPACE, polynomial time would be enough. So "more than polynomial time is needed" implies P different from PSPACE (PROVED implication). For fixed sizes too: for explicit functions, only a few times n contacts are proved necessary (from memory).
Bounds with a black box (Simon and others) are proved, but a black box inside the world has a description, and the hidden part could read it.
A proof for ONE given hidden law would be easier, and this obstacle doesn't exclude it. OI has no fixed law that yields the quantum statistics, so there is nothing yet to prove it for.

## 4. Budget
| quantity | value | source |
|---|---|---|
| hidden modes at the horizon | about 2*10^122 = 2^406, one nat each | Main 78; GR section 5, line 316; sigma = 1 is an assumption (GR 28) |
| cells in the bulk | about 3*10^182 | my count, one per eps^3; GR 434: "No entropy occupies the bulk" |
| steps per second, c/eps | 9*10^42 | **my assumption**: one link per step, link = eps, speed c (Main 394 only equates the speeds) |
| cell-steps per second | horizon 2^549; within one light second 2^573; bulk 2^749 | product |
- *Links:* if a prepared pair may join distant places, influence isn't bound by distance. The number of cells still bounds the work per step: links don't raise the table's last row beyond "all cells". A pointer to any place costs about 610 digits.
- *Comparison:* a 2,048-digit number is factored by the best known ordinary method in about 2^117 steps. That is far inside the budget. That method reaches 2^550 only at about 90,000 digits. General circuits with 2^n work pass it at n = 550, error-free and deep enough.
**What follows, and under which assumptions:**
"If (1) some feasible quantum calculation really needs 2^n steps, (2) the hidden part consists of finitely many cells with bounded coupling and no more than the above steps, and (3) the statistics are to be exactly quantum, then the world must deviate from quantum mechanics for some computer of about 550 to 750 good quantum bits or more."
| assumption | does OI make it? |
|---|---|
| finite number of states | yes, as a posit (Main 62) |
| capacity of about 10^122 | yes, with sigma = 1 |
| bounded coupling, cone of influence | yes for the lattice law; softened by option (a) with links |
| fixed number of steps per second | not found as a statement |
| 2^n steps are necessary | no; open mathematics |
| quantum statistics for ALL circuits | no. Main 554-576 fix size, steps and error first, and count states, not steps. There a step may be ANY rearrangement, however hard to calculate |
**Therefore: no prediction.** Permissible sentence: "A finite world with bounded steps and full quantum statistics is in tension with widespread, unproved assumptions about calculation." The idea is old ('t Hooft, from memory), not OI's own.

## 5. Supply of unknown digits
**PROVED:** with fixed settings the results are a function of the supply, so its entropy is at least that of the results: 1 + h(sin^2(pi/8)) = 1.601 digits. Reached by a = r, b = r + xy + e with one travelling digit: S = 2.828; without travel at most 2 (control, all 16 strategies).
- The supply can't be made anew: independent results in a finite reversible world with fixed settings number at most log2(states)/1.601, here about 2*10^122 runs.
- A laboratory with 10^12 results per second over 10 years: 3*10^20. All 10^80 particles, 10^15 results per second each, over the age of the world: 4*10^112. **Doesn't matter for capacity.**
- It does matter that the supply stays evenly spread and unknown to observers; otherwise there are signals (Valentini, COMMON).

## 6. Limits
Counting only: I give no local law that carries out the path sums, least of all OI's linear wave law. Quotations marked "from memory" need checking before use. The numbers assume H0 = 2.2*10^-18 per second. Programs: path.py, budget.py; 0.5 of 130 s; all three expectations met.
