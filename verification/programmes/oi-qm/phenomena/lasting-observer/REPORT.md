# A lasting observer with errors, and what it must export: assessment

31 December 2026. Research record. No premise, manuscript or status change. A1 stays retired.

Tags: [Lean] machine-checked, [proof] on paper, [finite] exact calculation, [numerical] simulation, [literature]. d = chance per cell and tick that a written value is replaced by a random one. n = number of cells of the observer. J0 = knowledge kept, in nats.

## 1. Answer

1. **Export of entropy: yes, if random errors strike the observer and it is to keep something.** The rate is at least d(2−d)·J0 per tick, for two values per cell [Lean]. The principle is known [literature]. Without random errors, in a closed reversible world, there is no steady rise [Lean].
2. **Export of information: only about what the observer no longer holds.** It need not reveal what the observer retains for very long times. Under errors the outside must hold information about damaged earlier states [Lean].
3. **Permanent loss: not as a general law.** A finite observer lacks part of a sufficiently unpredictable history. This is counting, and it holds in any world. For one exact device in clean surroundings we prove that it never regains what it has read, if it is left alone, except for one number [Lean].
4. **A lasting observer with errors has not been built.** One device passes the noise limit by up to 1.8 times [numerical]. It needs 94 % of its cells to be free of errors, and a bit written quickly into it does not last.
5. **Permanent incompleteness is therefore not derived as a foundation of OI.** What is derived is a limit of capacity, an account of export under errors, and one example.

## 2. The three propositions

| Proposition | With random errors on the observer, none outside | Closed reversible world without random errors |
|---|---|---|
| Entropy must leave | Yes, d(2−d)·J0 per tick, up to one amount n ln 2 [Lean `entropy_export_cells`] | No steady rise: at most ln(number of observer states), for ever [Lean `outside_total`]. If arrivals do harm, order must arrive instead [proof] |
| Information about the observer must leave | About damaged past states, at the same rate [Lean `past_states_outside_cells`]. About the retained message: not for a time that can grow exponentially with the number of copies [formula: proof; reached: finite] | What the observer lacks about any past fact is exactly what the complete outside adds [Lean `exact_share`] |
| Information is lost for good | Not implied. An unlimited archive without errors, open to the observer, is a counterexample | Not implied. A finite closed world returns [proof]. One wrong cell beside the exit sends signals back for ever [Lean `E_returns`] |

**Can exported disorder be independent of the retained information?** Yes. With copies and majority repair the outside can receive only the list of errors, which says nothing about the message [finite; Lean for the models in `record/U4`]. The hidden bit then fades with rate ω = 2 × the chance that most copies are flipped at once. At d = 1 % this gives about 6,700 ticks for 3 copies and 7·10¹⁰ for 11 copies [formula]. It never lasts for ever [Lean `Sharp.private_total`]. These models allow free logic. They are not devices of the rounded rule.

**What carries the loss.** Three facts of different weight must be kept apart:
- *Counting:* a finite observer cannot hold an endless history. This makes it incomplete, in reversible and irreversible worlds alike [Lean `counting`].
- *Reversibility* only says where the missing part is: in the complete surroundings. A smaller part of them may show nothing.
- *Preparation* decides whether it returns.

The observer may choose which summary it keeps [Lean `summary_kept`]. No particular past fact is forbidden to it.

## 3. The explicit device

The endless reader (three marks, #2145) reads an unknown endless message.

- **It works for every message and every even spacing from 4 ticks** [Lean `read_all_words`]. So does the repeated AND [Lean `and_all_words`].
- **It forgets.** Soon after reading, any window around it shows nothing about the bits read except E = p + qJ + (number of ones), with J the number of bits read, 2p the first arrival and 2q the spacing [Lean `amnesia`]. An own second program confirms this for all 64 messages of 6 bits: 7 different histories remain, one for each number of ones [finite].
- **Everything read moves away above it at full speed, still readable** [Lean `archive`].
- **Limits.** If the stream is dense, one cell changed later can bring a past bit back [finite, two programs]. If no ones follow, no action in the slab can [Lean `reader_out_of_reach`]. One wrong cell at a random place among 144 returns 0.10 bit on average if its place is known, 0.04 if not [finite]. With wrong cells scattered at random a trace nearly always returns in the end [numerical].
- The device has no errors in this theorem.

## 4. Knowledge is limited by the surface

Assumptions: the observer reads b outer neighbour cells. For given border values its law is reversible. Every value written in it is replaced with probability d, independently and unforeseen by the outside. Then the knowledge inside is at most

(1−d)^t · 2n ln 2 + κ/(1−κ) · 2b ln 2, with κ = (1−d)², t even, two values per cell,

whatever the outside is or does [Lean for a finite outside, proof for any]. The raw rounded rule is an instance [Lean `rounded_surface_two`].

- For general laws the constant cannot be improved [proof].
- It does not limit observers as such. Clean parts have no such limit.
- For small d such errors cannot come from ignorance of the outside alone. They are an added assumption.
- Whether the rounded rule comes near the limit is open. In simulations only thin layers lasted.

## 5. Memory and logic in the unchanged rounded rule

**Device.** Four adjacent signal lines of height H lead into eight isolated lanes. Quiet = 0, self-sustaining activity = 1. The quiet cells between the lines stay exact whatever the lines do [Lean `closed`], and the lanes return nothing [Lean `outflow`; that the device meets the conditions: finite].

| H | noisy cells | d | lifetime / noise limit |
|---|---|---|---|
| 128 | 568 | 1e-5 | 0.52 |
| 256 | 1,080 | 1e-5 | 1.03 |
| 384 | 1,592 | 3e-6 | 1.43 |
| 512 | 2,104 | 1e-6 | 1.83 (one run) |

[numerical, independent second program, about ±4 %]

What the opponent found (`record/V4`):
- 94 % of the device cells are assumed free of errors. At H = 256 their error rate must be about 30,000 times smaller than that of the live cells.
- The long life holds for a device filled at random. A bit written by a short train of signals is lost 25 to 150 times sooner than the noise limit allows. No signal was found that erases it.
- At fixed d the lifetime has a maximum. It does not grow with size for ever.
- The first report counted a 4×4×2 box in plain stripes as a second memory. That is withdrawn: the clean surroundings held the bit.

**Logic.** Reached without errors: repeated AND of any length, repeated NOT as an exchange of two lines, lines that bend and cross, a closed ring [finite except AND]. Not reached: repeated OR, repeated majority, a chain of gates. On stripes the majority vote spoils itself, because its outgoing signals form a new vote with the next helper [finite].

So logic without errors and memory with errors on a few cells exist separately. They have not been joined.

## 6. Resource account

| | Endless reader and AND | Memory device | Copies with repair (model) |
|---|---|---|---|
| Preparation | exact stripes, three marks (AND: six) | special exact background; random filling for 1 | equal copies, blank helpers |
| Incoming | the message; clean surroundings | eight clean lanes | fresh blanks for ever |
| Exported | every bit read, in readable form | 0: about two signals per error. 1: about two signals per tick. This reveals the bit | the list of errors, independent of the message |
| Errors in the apparatus | none allowed | only on the lines | all copies; the repair logic itself is exact |
| Duration | endless | finite at every d | finite, exponential in the number of copies |

## 7. Established, stronger, possibly original

Sources are in `LITERATURE.md`. The search does not prove novelty.

- **Established:** the noise limit of #2145 (Aharonov and others 1996, Pastawski and others 2009, Taati 2021), export of entropy as a principle, disorder without the message (error correction), capacity by counting.
- **Exact or formal versions that we did not find in this form:** the rate for one observer with any outside; information about damaged past states; the sharp fading rate of a private bit; the exact share between observer and outside. All are short consequences of known methods. The closed-world statements were not searched for separately.
- **Possibly original:** the surface limit with a clean, reacting outside; the forgetting theorem for the endless reader; the rounded-rule theorems. Before any claim of priority a specialist should check them.

## 8. What may not be said

- "Permanent incompleteness of observers is derived."
- "Observers must export entropy", without the error assumption.
- "The environment knows what the observer forgot." Only the complete surroundings fix it.
- "Reversibility makes the observer incomplete."
- "The observer keeps nothing", or "a certain fact can never be known".
- "A lasting observer with errors exists in the rounded rule."
- Any link to quantum restrictions. This round gives none.

## 9. Open points

1. **Where do errors come from?** All export bounds compare an observer with errors with an outside without errors. The rounded rule makes none. If errors strike everywhere under a reversible law, nothing lasts, inside or outside.
2. Logic, memory and repair in one device whose parts all may be disturbed.
3. Loss that no later action can undo, for an endless message.
4. Whether a bit returns with certainty when wrong cells are scattered at random.
5. No proof yet for the lifetime of the memory device in state 1.

`OI-repeated-AND.py` has not been received. The checker for it is `record/U2/gatecheck.py`.

## 10. Recommendation

One further round on open point 1, with point 3 as a small part. Use the exact rule without any added noise. Let the surroundings be unknown, with wrong cells scattered at a given density. Ask three things: which device survives, what it must lose, and whether an action can bring it back. This removes the weakest assumption of the present results. It also decides whether permanent loss is typical or needs special preparation.

If that round shows that loss needs special preparation, the route from sustained observation to a foundation of OI should be closed as "capacity only".
