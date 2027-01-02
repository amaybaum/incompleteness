# LEAN: kernel proofs for the round
## Answers first
All 16 files compile (Lean 4.33.0 + Mathlib), no `sorry`, no `native_decide`. Every main theorem prints at most `propext, Classical.choice, Quot.sound`. 356 s of 500 used.
Rebuild one file: `../run.sh LEAN 60 lean X.lean` (each stands alone; hashes in FILES.sha).

**The centre of the round is LocalLaw.lean.** One explicit one-to-one law, the same at every place along the row, range 1, finitely many states per place: questions that arrive as messages after any delay are answered exactly, and answers can become later questions.
For every start, all that the memory (answers, modes, dials, letters, messages) ever held names at most d^n of the d^(nk) records. The SAME law with the gentle contact, or in standing wind, gives a whole record away from one and the same start. So here the limit does come from the exchange and the moving wind.
"Memory" excludes the record fields and the wind token now at the row. Matter in row 0 only and the menu of contacts are put in by hand.

**Corrections after the critic K2 (LEAN-CRITIC.md); quote the two older theorems only like this:**
- `one_law`: "For the wind world with matter in one row there is one one-to-one rule whose memory can hold any program of the class without gentle contact; for each delay T some program answers exactly, at time T+1, whatever question string stood unused in its memory, while for every program, start and time at most d^n of the d^(nk) records can be named
 from all that the memory ever held, and an independent, evenly drawn question string is answered beforehand with chance at most (1/k+(1-1/k)/d)^n. The rule acts on the whole row at once; it isn't local."
- `Protect.local_law`: "One explicit one-to-one rule, the same at every place of the row and of range 1 along it, reads at time T+1 exactly the digit named by a dial fixed at the start; since its dials never change, its memory never learns more than one digit per field." Its limit says nothing about protection; my first report was wrong to suggest it. LocalLaw.lean replaces it.
- `scarce` now asks for "one-to-one" and "record back" only for starts of positive chance (statement and proof by the critic).

**Findings about the reports**
- **O1/ONELAW limit needs a repair in its wording.** If the CARRIER is the fast one, it flies off bare, with one record digit as a plain fact, and never meets anybody (m=0); the other digit stays behind and can be read. A history N with ALL bare digits then has both digits, and H(U|N) >= n - E[m] fails (`control_carrier_flies`). Repair: leave out the inner digits of particles that have flown off. With that the counting limit is proved. O1's own machine has slow carriers and isn't touched.
- W1 B4 is true under what its proof uses silently: EVERY whole-number start is a legal state, and equal masses. A star of three bonds has special starts that swing for ever within -1, 0, 1 (`control_special_start`), so a rule that forbids the bad states escapes (rule R's closed loop of four does, says the critic; not checked by me). The values of G needn't be assumed: they are derived from the motion.
- S1's Theorem 4 (no ban on the gentle contact) is true as stated. Capture is true as stated, for the state of the WHOLE world. Otherwise no statement was wrong.
- 4a needs care: three contacts return only the helper's `z` to 0. Its unknown half changes by `-x*p_y` (`helper_kicked`). The carrier is untouched, as O1 says. "Returns the helper" would be too strong.
- O1 Theorem 2: "w nondegenerate on V" and "V = W + H" are not needed for `balance`.
- S2 Theorem 1a: "puts the state back" is needed only for the first m-1 asks; no independence and no one-to-one law needed.
- W1 theorem 5(c) "never loses a bond": proved is that the NUMBER of bonds never falls below the start, and that no bond goes unless another was made before. That a made bond is never swapped for an old one is not excluded by the energy argument. It also needs heat 0 (`control_heat`), as W1 says ("cold").
- Capture doesn't exclude lasting change when waste flies off without limit (`control_waste`): then the states are not finitely many up to shifts.

## Statements in words
**Balance.lean** (any field; dimensions, no information)
- `balance`: w alternating on finite-dimensional V; W pairs to 0 with H, w nondegenerate on W; K <= H pairs to 0 with itself; A pairs to 0 with B. Then dim R(A) + dim R(B) <= dim W. `copied_half`: N inside R(A) and R(B) has 2 dim N <= dim W. `balance_later`: the same after any list of linear steps that keep w.
- `example_reached`: hypotheses met, bound reached. `control_known_supply`: with K = all supply combinations (w not 0 on K) the sum is 2+2 > 2.

**FineCoarse.lean** (polynomials over Z_4 in finitely many variables; a run is any list of polynomial steps)
- `coarse_autonomous`: starts with equal coarse digits have equal coarse digits after every run. A non-polynomial control breaks this. `run_fine`, `runD_add`: end(c+2w) = end(c) + 2 D(w), with D additive in w and depending only on c and the law.
- `three_contacts` (any commutative ring, helper z=0): y gains x^2, p_x changes by -2 x p_y, p_z by -x p_y.
- `copy_one_digit` (Z_2): x copied, (x,p_x) unchanged. `copy_two_digits` (Z_4): only the coarse bit of x is written; p_x flips its fine bit exactly when x and p_y are both odd.

**Chain.lean** (cells (x,p) in Z_4^2; finitely many carriers kappa and other cells eta)
Law: any list of (i) write with kick, f any polynomial in the other cells' x; (ii) quarter turn of a cell; (iii) permutation of cells. O1's record, read and renew contacts have these forms (compared by hand with law.py).
Start: all coarse digits and the fine x bit of every non-carrier cell are fixed and known; the other fine bits are free. In the counts and bits below these starts are equally likely.
- `Step.act_injective`: every step is one-to-one on all states. `run_fine`: fine digits move by a linear map that keeps the pairing, for the real nonlinear contacts.
- `limit`: P, Q disjoint regions at the end, any run, any start: (carrier settings still possible given P) x (the same given Q) >= 4^kappa. `flat`: the settings left are equally likely. `limit_bits`: I(carriers; P) + I(carriers; Q) <= 2 kappa bits (Shannon information, uniform start). `copied_transcript_bits`: whatever can be read from P and also from Q has at most kappa bits of the 2 kappa. `copied_guess`: a guess of all carrier fine bits that P and Q both can make is right for at most a fraction 2^(-kappa) of the starts. `info_processing`: processing a reading doesn't raise information (general, finite uniform source).
- `copy_reached`, `other_bit`: one contact puts x_f in both regions; after a quarter turn the supply cell gets p_f instead. `control_known_supply`: if the supply's fine p is known too, {h} fixes one fine bit and {c} fixes both: 1+2 > 2.

**Asks.lean**
- `asks_in_a_row`: finite probability space, any joint law. If each of the first m-1 asks, made in the starting state, fails to put it back with chance <= d, then all m shown answers equal the answers each would give alone, except with chance <= (m-1)d. An example with d = 1/4, m = 2 reaches the bound. `every_question_served`: hence for payoffs in [0,1] every question loses at most (m-1)d. `returns`: a one-to-one map of a finite set has a positive power equal to the identity.
- `all_answers_and_back`: finite region (dial, rest) with one-to-one law; its display can be added to an outside notebook without touching the region; the dial can be turned without touching the rest. One fixed list of operations, the same for every unknown state, writes the answers to ALL questions and returns the region exactly. `act_injective`: the operations are one-to-one. Example: a contact that spoils the answer not asked for.

**Capture.lean** (any group of shifts, any set of states; f one-to-one and commuting with shifts)
- `captured_from_start`: if from time T on the state stays in C, and C is finite up to shifts, then a shifted copy of the start is in C. `captured_always`: also every earlier and later state. `travelling`: such a state is a shifted copy of itself after some n > 0 steps. `leaves_again`: if C is closed under shifts and the start is outside C, the state is outside C at arbitrarily late times. Example: one occupied place moving right. Controls: a law that is not one-to-one captures; `control_waste`.

**Matter.lean** (the move step M of W1's rule Q; any finite set of particles, any finite bond list, whole-number places and momenta, unit masses, heat >= 0)
- `M_bijective`: M is one-to-one and onto, with the inverse written out. `M_momentum`: total momentum is kept. `M_energy`: 2E = sum p^2 + sum over bonds (e e+ - w^2) + heat is kept exactly. These three need no limit on bonds per particle. `forever`: the last two after any number of moves.
- `inertia`: if no particle has more than two bonds, then in every state P^2 - N w^2 (number of bonds) <= 2E N. `inertia_reached`: equality for every unstretched, heatless body in uniform motion.
- `control_three_bonds`: with three bonds on every particle (two groups of three, all cross pairs bonded) there is a state with P = 0, w = 0, no heat and 2E = -3, so the limit of two can't be raised to three for all bond lists. `space`: all four statements in the plane or any number of directions, with e.e+ as inner product and P^2 summed over directions.

**Protect.lean** (S1's wind law, Theorem A)
State: memory (one answer digit per place, plus anything else `M`), a record field of k = q+1 digits per place, wind tokens of q digits at every (i,y), y any whole number. Matter only in row 0: this is built into the state space.
Step: contact (read, write or idle, chosen by the memory), ANY one-to-one memory rule, any exchange of fields chosen by the memory, wind up by one. Digits: any commutative group (finite in the counts, d digits).
- `step_bijective` (a): one-to-one and onto on all states, for every memory rule and wind speed.
- `one_digit_per_field` (b): for every law of the class, start and time T, each record U has a list of at most one digit per field, such that every record with the same values there gives the same memory at all times up to T (and the same list).
- `beforehand_all`: from everything the memory ever held, any guess rule names at most d^n of the d^(nk) records rightly. This holds for each fixed start, so it covers known wind, known other fields and helpful side information about them. `beforehand_late`: evenly drawn record and independent evenly drawn dial string: all n answers beforehand with chance at most (1/k + (1-1/k)/d)^n. `smallest_case`: 3/4 for n=1, k=2, d=2. `best_possible`: both bounds are reached.
- `machine_waits`, `machine_answers` (c): the waiting machine changes nothing but its clock; one step from ANY state with clock 0 gives every place exactly the digit its dial names; any one-to-one rule `e` acts on the fresh answers (they change the rest of the memory).
- `one_law`: a single fixed law with the program as memory content. Some start of program and clock answers every dial string exactly after T steps; for every start whatever, the two bounds hold. `local_law`, `tokenLaw_uniform`, `tokenLaw_local`: see the correction above.
- Controls (d), n=1, k=2, any d: `control_gentle` (added gentle contact: two steps give the whole record); `control_token_returns` (wind stands still: three steps do).

**Scarce.lean** (S2, Theorem S, guessing form)
- `scarce`: finite record and insider cells; one map, one-to-one and returning the record on all starts of positive chance; closed world; given the record, no insider state likelier than 1/M; no blind guess of the name better than p. Then every guess from the final insider state is right with chance at most |X| p / M. `one_clean_bit`: one clean bit plus any unknown cells, two-bit record: all assumptions hold, the bound is 1/2 and is reached. `two_clean_bits`: chance 1. `control_no_return`: if the record needn't come back, no clean cell is needed for chance 1.

**RuleQ.lean** (W1's whole rule; any number of directions, any finite list of possible bonds, any candidate condition, so Q and Q')
- `T_T`: the make/break step is its own inverse. `T_energy`, `T_momentum`. `Q_exact`: T then M is one-to-one and onto and keeps 2E and momentum. `Q_forever`.
- `inertia`: N 2E >= P^2 - N W (bonds) in every state.
- `weak_hit`: cold resting body, one particle hit by d, (N-1) d^2 < N W: at every later time at least as many bonds as at the start; while there are exactly that many, none is removed. `example_weak_hit`: a pair, d=4, W=9. `control_heat`: with heat 9 the same hit breaks it in the first step.

**LocalLaw.lean** (sections 1-4 = the class and its limit, copied from Protect)
Law: a place is off, waiting or done, with a dial and a letter of `A`. A fresh message s at a waiting place: digit s is read by exchange, `e` (any one-to-one map) acts on (answer, dial, letter), the old dial leaves as a spent message, the place is done. A spent message at a done place: it waits again and its dial leaves as a FRESH question. Messages move one place right per step.
- `local_uniform`: column i after a step = one fixed function of columns i-1 and i. `finite_place`. `answered`: from ANY state, a question that meets a waiting place is answered exactly.
- `late_answers`: n+1 records at any increasing places, n+1 questions in a train that starts T places away, any T: each record place is unchanged until its question comes, then holds `e(r + asked digit, question, letter)` for good. Any wind, any wind speed. No message is at the records before time T. `train_exists`: such starts exist for all data.
- `local_law`: one-to-one, local, late answers, and both bounds, in one statement. In the second bound the question string isn't in the start. `answer_steers`, `example_steers`: the answer at place 0 decides which digit of the next record place 1 reads.
- `controls`: one two-digit field, start `five`, 5 steps: gentle contact: whole record; standing wind: whole record; the law itself: at most d of d^2 records.

**NoGentleBan.lean** (S1/PRINCIPLE.md, Theorem 4, general form)
- `gentle_allowed`: finitely many states (system z, fact b, fact e); a set of one-to-one maps closed under "one after the other", with a contact that doesn't touch e and makes a clean b show f(z), and with "e += g(b), nothing else". Then the set has a map that leaves z and b alone in ALL states and does e += f(z) for clean b. `inverse_allowed`: closure under inverse is derived. `no_ban`: hence no property that passes from two contacts to their succession and holds for reading and copying forbids the gentle contact.
- Controls: without copying it fails (`control_no_copy`); with an endless counter (something leaves for good) it fails too (`control_endless`).

**OnlyChains.lean** (W1/THICK.md B)
- `periodic` (B1): whole-number square matrix, one-to-one on whole-number vectors, every start bounded: some power is the identity. `positive_energy`: then a positive energy is conserved. Controls: unbounded; not one-to-one.
- `no_thinning` (B2): cell energies >= 0, >= c at disturbed cells, total E at every time: at most E/c disturbed cells, also for non-linear laws. Control: no floor.
- B4, `Body`: u(t+1)+u(t-1) = G u(t), G whole-number and symmetric; row sums 2 in the own direction of displacement, 0 in others (equal masses, `momentum`); EVERY start keeps its stretches bounded; at least two particles per direction.
 `values`: all values of G except on shifts lie strictly in (-2,2). `only_chains`: every row has exactly two entries 1, both in its own direction, all else 0. `connected`; `no_alternation` (no even ring). Example: a pair. Controls: star of three excluded; ring of four has the right rows and grows.

**Losses.lean** (S1/REPAIR.md 2)
- `no_loss_for_ever` (L5): finite closed one-to-one world: one T > 0 such that whatever is readable at t is readable at t + nT. `no_permanent_loss`. Controls: endless row; a law that forgets.
- `joint_loss` (L4'): for each view of the insiders at most Q joint records are possible, Q = states of the outside. `losses_at_once`: if each of K records keeps G values even when the earlier ones are given back, G^K <= Q. Reached. `control_single_losses`: one hidden digit can hide any number of records one by one.

**OneLaw.lean** (O1/ONELAW.md)
- `contact_twice`: the five-row contact with R's all-or-nothing push is its own inverse on all states of two particles. `contact_keeps`: momentum, energy.
- `limit`: any mechanics whatever, n full carriers, known rest. ASSUMED: every fast partner of a slot exchange never meets anybody again (also in exchanges without carriers). Then all motion, all slot flags and the digits of all bare particles that haven't flown off name at most 2^n of 4^n records. `example_split`, `control_caught`, `control_carrier_flies`.
**Counter.lean** (O1/BOTH-YES.md, law RC; any digits D, any set of particles; counts mod T, T = 0 means whole numbers)
- Law: RC's contact table, contacts by ANY pairing read from the motion, then ANY one-to-one rule on everything visible (motion, flags, counts, all bare digits) that leaves flags and counts alone. `step_bijective`: one-to-one and onto.
- `limit`: n full carriers, any known rest. Over the d^(2n) contents at most d^n visible histories: for ever if T = 0, up to time T if T >= 1. No assumption about who meets whom, who is ahead or what returns. `one_digit`: one digit per carrier fixes the history.
- `late_question`: a bare particle met in one step decides which digit the next fresh token brings out, exactly, from any state. `control_finite_count`: for EVERY T >= 1 one start has both digits as facts at time T+1, so `limit` is sharp in time. `example_split`.

**Fermat.lean** (S2/BOTH-NO.md, Theorem N2)
- `word_facts` (any commutative ring): the word of 2n+3 writes and products adds b^(n+2) to c, returns every scratch x to 0, and kicks p_b by minus the derivative times p_c. `gentle_copy`: for every prime q, 2q-1 contacts give c += b with p_b, p_c and all other x unchanged, all p unknown. `contacts_return`: an undoing is the same contact q-1 times. `control_kicks`: exponent q+1 kicks. TRUE as stated.

## NOT proved
- LocalLaw: universal insiders (its places can only do what `e`, dials and messages do); writing and renewing records in it; answering from starts with other traffic on the row.
- OnlyChains: the last step in words "path or odd ring" as a listing (from two entries per row, connected, no alternation it is the usual graph argument, done by hand); B3; C1; the snake sheet; that rule R or Q is an instance.
- Losses: L4', R1, R2, R3 in bits. OneLaw: that rule R's bonds and moves fit `Mechanics`, that top speed gives "never meets again", the machine, part D. NoGentleBan: PRINCIPLE's Theorems 1-3.
- Counter: that RC's springs, bonds and speeds fit `Law` (compared by hand); the machine, renewal and joint questions in RC; for a late split only "up to time T from the start" is proved, not "T steps after the split"; bits. Fermat: N1, N2', N3, section 3.
- Protect: a local law that also computes universally (the bound covers it if its contacts are of the class). Bits (Shannon) for the wind law; S1's (d), (e), (f); the mixed law; JOINT's Theorem J, P1, P2 and free retries. A dial string in `one_law` stands in the memory unused until time T; `machine_answers` covers dials set at the last moment. Scarce: the form in bits; "renewing for ever".
- W1: theorems 1, 2, 3; consequences (a), (b), (d) of theorem 5; any actual breaking by a hit. M1's own rule (C, B, H) is not formalized. Theorem 6 is close to Capture.lean, but it also removes a common velocity, which Capture.lean does not treat; it was not derived for rule Q.
- O1: that the machine works (record, hold, decide, renew); equality in Theorem 2; Theorem 3 (price of d known bits); 4b; 4c; the infinite lattice as such (a finite run touches finitely many cells; that reduction is not formalized).
- S2: Theorem 1b (the bound with J), Lemma 2, Theorem 2, the error e between early and late answers; "alone" here means: in the untouched start, with the same batch. Only d = 1/4, m = 2 is shown to be reached. S1: Theorems C, D, E; no bound on the return time in Theorem B.
- Capture: nothing about a local region while waste leaves, and nothing about laws that are not exactly one-to-one.
- None of this says that nature has such a law, and nothing here concerns quantum theory.

## Put in by hand (assumptions inside the statements)
Z_4 cells and the three kinds of contact; the split into carriers and other cells; known fine x and unknown, uniform, independent fine p of the supplies; exact one-to-one laws; the insider's free copying and dial turning in `all_answers_and_back`. Unit springs, unit masses, whole-number places, exact momenta (Matter).
Protect: the menu of contacts, matter in one row, wind of speed 1 on an endless line, known positions of the fields; in `beforehand_late` even and independent record and question.
Sheets hashed before the programs they concern: SHEET-1.sha, SHEET-2.sha (Matter), SHEET-3.sha (Protect, RuleQ), SHEET-4.sha (Scarce), SHEET-5.sha (OnlyChains, Losses, OneLaw), SHEET-6.sha (LocalLaw), SHEET-7.sha (NoGentleBan), SHEET-8.sha (Counter), SHEET-9.sha (Fermat). Their expectations held; the remark in sheet 2 that a single particle with three bonds is only borderline was a hand calculation and is not formalized.
