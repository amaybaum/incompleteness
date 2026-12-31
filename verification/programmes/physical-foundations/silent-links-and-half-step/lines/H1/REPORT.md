# H1: physical origin of the half-step
*Research record by one AI participant. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] [finite] = complete check, [sample] = random programs with exact arithmetic, [memory]; U universal, C construction, O open.

**Fixed before computing.** *Proposition:* if the disturbance by a Y question is two equal ticks of one push that keeps Y, the half-way operation is the half-step or leaves the family; with product signs fixed by the tests, the quantum sign follows. *Smallest example sought:* one carrier, one push per tick. *Smallest counterexample sought:* a classical world with a natural half-step and no quantum sign. *Stop:* such a counterexample, or a proof from uniform motion alone. **Outcome:** both parts are proved, and the counterexample exists.

## 1. Answer
1. **The half-step has a simple classical origin.** A token sits on one of eight places, the corners of a small cube. A Y question pushes it around the Y axis, one place per tick. One tick is the half-step, two ticks are the full disturbance. The law is local with finitely many values, and the pusher's push digit and test never change.
2. **But the half-step alone does not give the quantum sign.** That world is ordinary. The sign of the product of joint tests is there a stored property of the carriers (their handedness), and the half-step turns it [Lean `token_world`].
3. **What gives the sign is a pair of demands.** (H) the half-step exists. (R) the sign of a product belongs to the *question*, never to the carrier or its past. H alone: ordinary (token world). R alone: ordinary (plain world, silent mirror). H and R together: no list of answers is possible, already for **two** carriers and **one** half-step [Lean `half_step_square`, `no_list`].
4. **The burden moves from the half-step to R.** #2149 listed R as supplied. Nothing found here derives R from motion.
5. **Half-way stops have a price.** The same freedom that stops a push half-way opens shorter questions. If their movers are used again unread, two excluded answers become certain (section 5).

## 2. The coordinator's statement, tested
*"If the disturbance is built up uniformly in time and keeps Y at every moment, stopping half-way gives an operation whose square is the full disturbance; it is a half-step and the quantum sign follows, or it creates new tests."*

**First half: true, and nearly trivial** [Lean `halfway`, U]. Let V be the change of the carrier's contents in half the time. Assume: the time is an even number of ticks; the pusher is in the same state at the start and half-way; Y is kept by V; V twice turns X. If "X after V" is one of ±X, ±Y, ±Z, then it is Z or −Z, and V sends Z to −X or X. Otherwise it is a new test. Nothing about the product rule is needed.

**Second half: false as it stands.** The quantum sign follows only with R. The token world is the counterexample. With R it follows for three carriers by #2149 X8 (`half_kick_pauli`: both senses of V turn exactly one of X, Z), and for two carriers in the form of the odd square.

**Each hypothesis is needed.**
| Drop | Then |
|---|---|
| even number of ticks | no half exists; a one-tick kick (or three ticks of the kick) has no forced half-step |
| the same pusher state half-way | *phase mirror* [Lean `mirror_push`]: tick 1 exchanges X and Z silently, tick 2 exchanges them with both turned. Two ticks are the kick, the phase is back, Y is kept at every tick, the whole system moves uniformly. Half-way stands the silent mirror. It runs on the ordinary plain carrier |
| Y kept at every moment | even the plain digit pair has a root of the kick [finite] |
| the family | ring of 4N places: one small step gives new tests "in which half is the token", 2N up to sign; N small steps are again an exact half-step [finite, proof] |
| R | token world |

**Does the assumption contain the quantum sign?** *H alone: no.* *H together with R: yes*, in the family of #2149 the two are then equivalent for three or more carriers (`half_kick_pauli`, `pauli_has_half_kick`). So "uniform push" is no disguise of the quantum sign, but "uniform push plus R" cannot be sold as a derivation while R has no origin of its own.

## 3. Where the missing digit sits
- **Memory for equal parts** [Lean `parts_need_memory_in_each_class`, U]. *If 2^k equal steps that keep y make a disturbance that moves every content and undoes itself, then for each value of y the number of contents is a multiple of 2^(k+1).* So one half-step needs 4 contents for each y, that is 8 in all, against 4 for a plain pair of digits. Dividing ever finer needs ever more contents.
- **The extra digit is the handedness** x+y+z: every half-step flips it, every kick keeps it [Lean `half_step_flips_hand`]. A carrier whose Y answer is x+z has no half-step [Lean].
- There are three places for this digit, and they are the three worlds:

| The digit is in | World | Sign of XX·ZZ·YY |
|---|---|---|
| the carrier | token world: ordinary | differs from pair to pair, turned by a half-step |
| the pusher | phase mirror: ordinary | fixed, "no sign"; no real half-step |
| the carrier, but reset by each joint question | token pair with repair; answer-sheet room | fixed, quantum |

## 4. The two explicit laws
**Token world (strongest natural candidate)** [Lean for two carriers; finite].
- *Carrier:* a block with one token at a corner (x,y,z) of a 2×2×2 cube. Test X asks in which half the token is. Each block has a fixed place and number.
- *Pusher:* a mover with a list of tests (one per block), a dial m and a push digit h, both 0..3.
- *Law per tick:* a mover within one site of a block that its list names: m → m + (asked answer); the token steps h places around the asked axis. Then the mover flies on.
- *Timing:* a mover of speed 1 touches the block for two ticks, a mover of speed 2 for one tick, from any starting place [finite]. No clock is involved. Speed 1, h = 1: kick, dial +2y. Speed 2, h = 1: half-step, dial +y.
- *Twice under the same conditions:* the same mover, or two alike movers, give X → ±Z → −X. h, test and speed are unchanged [finite]. The dial does change, so the *reader* part is not reset; the *pusher* part needs no reset.
- *Frame:* the axes and the sense of rotation come from the lattice block. Either sense works, but it must be the same both times.
- *Product rule, all compatible pairs:* 90 ordered pairs for two carriers (all contents), 1890 for three (24 contents each): a two-tick question keeps all compatible answers, and the sign is the sum of the handednesses of the carriers where the two tests differ [finite]. The lines XX,ZZ,YY and ZX,XZ,YY always have the *same* sign; quantum theory demands opposite signs.
- *Smallest experiment that sees it:* pairs opposite on all three axes, as in a quantum singlet. A half-step on one, then XX, ZZ, YY. Sum of the answers (mod 2) here 0 in every run, by the quantum rule 1 [finite].
- *One carrier alone* shows no difference: with fresh movers all records agree with quantum theory, half-steps included. This part is the known eight-state model of one quantum bit [memory: Wallman and Bartlett 2012].

**Token pair with repair (the smallest step from the token world to the quantum table; programmed).**
- Same two carriers, same six stored digits, same half-steps. Added: the list of the last set tests, and one repair. When a joint question sets a line of three joint tests with the wrong sign, the one stored digit of carrier 2 that only the third test sees is turned.
- Records are then exactly quantum for two carriers, with half-steps on either one: all 121 500 programs ask–step–ask–step–ask [finite], 4000 longer ones [sample], any length with fresh movers [proof, as below]. Without the repair it fails.
- The repair needs both carriers' digits and the sign table, entered by me. #2149 X8 has a similar law with the carriers in separate cells and no half-steps; I did not test half-steps there.
- It stops at three carriers: XXX, XYY, YXY, YYX are compatible, and sums of stored digits always give product sign 0, quantum theory 1 [proof]. Then answers cannot be sums of single digits, in one room or in several.

**Answer-sheet room (programmed, any number of carriers)** [proof all n; finite; sample].
- One cell holds n carriers: an answer for every joint test, and the list of tests that are set. A question p reads its answer; for each set q compatible with p the answer to p+q is overwritten by the product rule of R with the quantum sign; then every tick turns the sheet by a half-step about p, h times.
- Half-steps about every single and joint test keep the rule in all 675 cases (two carriers) and all 59 535 cases (three) [finite]. Twice is the kick, exactly, for every stored answer.
- Records equal quantum theory exactly: all 50 625 programs ask–step–ask–step–ask for two carriers [finite]; 3250 longer programs with one to three carriers and with one- or two-tick questions [sample]. *Proof for all n and lengths, one fresh mover per question:* given the records, the chances of the contents are unchanged by the kick of every certain test. An open test clashes with a certain one, so it is fair. The new mover's unknown push restores the property, and a half-step carries it along.
- With the rule "no sign" the same half-step makes the sign depend on the past [finite]. So R and H together admit only the quantum entry. The rule itself, and the joint memory in one cell, are written in. Limits as in #2149: one room, fresh movers; parted rooms fail by Bell. The digit count was not minimised.

## 5. What is in the pointer half-way, and re-use
- **A half-question already reads** [Lean `one_tick_reads`, U]. If two equal ticks write y into the pointer, one tick writes it too, from the ready pointer or from the half-way pointer.
- *Price.* If the push is only "none or one place" with even chance, a one-tick question tells y and spares a certain x with chance 3/4; quantum theory allows 1/2. With four equally likely push values it is 1/2 again [finite]. So **for equal parts the pointer needs a finer unknown push: k+1 bits instead of 1 are enough for 2^k parts** [proof for the ring; finite for two parts].
- *Re-use:* two-tick questions with any re-use and copies, also mixed with a known pusher that is used again: two excluded answers are named with mean chance at most 3/4 (limit 0.854) [sample].
- ***Attack that works*** [finite]. Two movers with unknown pushes, used again unread with different durations: X,Y two ticks, Z one tick with the first; Y three ticks, X two ticks with the second. Then two excluded answers are both certain. The smallest leak found is one mover asking X, Y, X for one tick each (5/8 instead of 1/2). So mixed durations break exclusiveness unless movers never return. On the straight line they don't; that is a property of the arrangement, not a protection.
- *Straight line, two carriers in the path:* no violation in 80 programs [sample].
- *Known push and known dial together* reveal the whole content [finite]. So a pusher with h known must have an unknown dial. That is supplied by the start.
- *Surroundings:* unknown pushes about Y keep y and lose x, z. An unknown odd number of ticks also turns the pair's sign at random in the token world; the rule of the room is never changed by noise.

## 6. Mechanisms tried
| Mechanism | Half-step? | Quantum sign? | Decided by |
|---|---|---|---|
| contact of two equal ticks, stopped | yes, if the pusher is stationary | only with R | `halfway`, token world |
| two elementary contacts in a row | yes, the elementary one is the half-step | only with R | speed 2 against speed 1 |
| pusher with an inner phase | no, silent mirror | no | `mirror_push` |
| free rotation of the carrier about Y | waiting one tick is a half-step; asking = delaying by two ticks | only with R | same map; needs a common clock |
| lattice quarter turns | 24 rotations; the silent mirror is not among them | only with R | finite |
| handedness set by surroundings | either sense works, if it stays the same | only with R | `halfway` gives both senses |
| a kept quantity y moves the dial and the dial's partner turns the carrier | the classical spin does this for every angle; the mirror reverses its bracket | only with R; infinitely many contents | [proof, standard mechanics] |
| many small steps | exact half-step after N of 4N | new tests; ordinary | ring |

*What separates it from the silent mirror?* A push along a ring is a rotation; the mirror is a reflection. Reflections done twice give nothing, so they are never half of a disturbance made of two *equal* parts. This is a geometric reason, and it is derived once the disturbance is a stationary push.

## 7. Programmed, available, required
- **Programmed:** yes (repaired pair, answer-sheet room; also the six gate patterns of #2149).
- **Available under the law:** yes in the token world, by the speed of a mover. Supplied by me: cube-shaped carriers, the contact "read an answer, push around the same axis", movers with a known push. In a world *with* R: only programmed.
- **Required:** no. Plain world, phase mirror and #2149's law without gates meet the other demands without an available half-step. It is required if the disturbance is an even number of equal pushes by a stationary pusher that can be stopped, and the family of tests stays closed.

## 8. Objection, missing piece, recommendation
**Strongest objection to my result.** H is cheap because I let the carrier be a small body in ordinary space; that a question turns this body by *half* a turn about its own axis is chosen to fit. And "H and R together exclude ordinary answers" is close to X8's theorem; new are the two-carrier form with one half-step, the memory bound, and the two worlds that separate H from R. A search of the literature was not made.

**Smallest missing assumption:** R. *After two compatible joint questions the third answer on their line follows by one sign that is the same for all pairs and all pasts.* In words: a pair of carriers has room for two answers and keeps no further mark. In the token world a pair keeps a third answer. For two carriers a joint question can erase this mark by turning one uncertain digit. For three, no sum of stored digits will do, and for parted carriers the known limits apply (GHZ, Bell). This is where B meets investigation A.

**Depth, if any.** *Proposition:* "there is a local law for two token carriers in which the repair is not a table but the effect of forgetting: whatever the pair's past, a joint contact lets the pair settle into one sign for each line, keeps the two certain answers, and half-steps stay exact." *Refutation looked for:* a proof that any such settling needs a rule that already distinguishes XX,ZZ,YY from ZX,XZ,YY by hand. *Stopping rule:* one such law, or that proof; no third carrier before that.

**Evidence.** `HalfWay.lean` (core Lean), `Root.lean` (Mathlib): no `sorry`, standard axioms. `check.py`: about 13 s, 33 checks, log in `check.log`.
