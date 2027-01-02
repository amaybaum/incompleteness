# V2. Opponent of the export results (U3, U4)

n = cells of the observer O, E = outside, d = probability per cell and tick of replacement by a random value, J0 = knowledge about O (ln states − entropy). All files of U3 and U4 were compiled again and both check.py run: they pass, no sorry.

## 1. Answer
1. No false theorem found. Several sentences say more than the Lean files. U3 and U4 do not contradict each other: U3 states the case under assumptions, U4 what fails without them.
2. **B2 has a better answer than "record of the errors"** [Lean, new]: the outside must hold information about past microscopic states of the observer, which the observer itself no longer has, at a rate of at least d(2−d)·J0 per tick. This covers the *damaged* states just after the errors. For the repaired states it is false [finite].
3. **Private message: the time is now sharp** [Lean + finite]: 1/ω with ω = 2·P(majority of the cells flipped), not 1/dⁿ. Copies with majority reach it exactly.
4. **B3 with bounded capacity is counting.** Errors add only that new history is forced. Reversibility adds only that the lost part is somewhere. The observer may choose what it keeps.
5. **Largest weakness of the whole round:** the outside is free of errors. The theorems compare a noisy observer with a perfect world.

## 2. Lean statements against wording
| Statement | Verdict |
|---|---|
| U3 R1 `balance`, `entropy_export_cells` | Correct, not empty. Outside = any **finite** set, **free of errors**, may react, may be correlated with O. J0 is knowledge about O alone before the errors, at every tick. "Entropy" = entropy of the outside's law, not heat. An observer filled by a fully random message has J0 = 0, so R1 gives nothing; R2 or U4 3.1 is then needed |
| U3 R2 `message_export` | Correct, but **misses the interesting case**. If errors can turn every state into every other, the hypothesis "O alone always shows m exactly" already forces the outside to hold m [Lean] `showing_needs_copy`. For a private message it applies only to errors limited per tick. U4 3.1 [proof] (rate d·I(a;M), no exact showing) is the better statement and should lead |
| U3 R3 `produced_is_history`, `outside_tells` | Correct for any law of shifts. An identity (see 3). `history_export_cells` gives rate d, not d(2−d); "at the same rate as in B1" is true for two values but is not the Lean corollary |
| U3 R6 `private_is_summable` | Correct for every finite E, bound independent of E. But a **finite** clean outside cannot support an observer for ever (R1), so "for ever" means: for every T some outside of sufficient size. Up to the time 1/ω more than about d(2−d)/ω clean cells are used up |
| U3 R8 `second_order_export`, `rounded_export` | Correct. Outside = finite list of cells, both slices, **reacting**; beyond it values prescribed in advance. J0 counts both slices, needed at even ticks only. `rounded_export` has rate d per two ticks |
| U4 `disorder_is_record` | Correct, not empty, elementary: given the faults, the outside is a function of the start. Compares with the disorder of the **whole** start, not of the outside |
| U4 `private_total` | Correct, more general than R6 (any step, outside may have errors too). δ = dⁿ is not sharp (see 4) |
| U4 `kept`, `same_signals` | Hypotheses satisfiable. `same_signals` compares two cells and holds for any pattern of wrong cells that does not depend on s; the content is `law`. **Every outside cell that carries no signal shows s.** So 3.4 is no example of a bit missing outside. Strike it as a witness for "B1 without B2 bit"; M3 remains |
| U4 `tape_keeps`, `fetch`, `due_often` | Correct. `fetch` says that an item stands at a known place of the list. **No reading step is modelled**, and `due_often` is a timetable not linked to the device. "Shown to the observer again and again [Lean]" should read [proof]. It also needs an error-free archive that grows for ever |
| U4 1.5, 3.7 | "Can never hold all of it at once" is false at early times. Correct: not once the record exceeds n ln q |

## 3. Is "a record of the error history" a definition in disguise?
**Bookkeeping:** the errors are the only new randomness, so new disorder can only be about them. R3 is this sentence with equality. It is true for any machine with random input, also with no observer in it.
**Content:** (a) errors on an ordered observer *do* produce disorder, at a rate fixed by its order; (b) at most n ln q of it can stay inside. Both are B1. So R3 adds no second fact to B1.
R3 speaks of the numbers drawn, not of the observer's states.

**Theorem A** [Lean] `Past.past_states_outside`, `_cells`. Let x_t be the state of O just after the errors of tick t. Any error law with contraction κ, any reversible steps, any finite outside, any correlation at the start. If J(O) ≥ J0 before each of the first T ticks (T ≥ 1), then
I(E_T ; x_0 … x_{T−1} | O_T) ≥ T(1−κ)J0 − ln|O|. For n two-valued cells: T·d(2−d)·J0 − n ln 2.
*Proof.* The outside is affected by O only through x_t. So E_T, O_T are functions of E_0 and the x_t. Hence H(E_T, x, O_T) ≤ H(E_0) + H(x), and the left side is at least H(E_T, O_T) − H(E_0) − ln|O|. The balance of R1 finishes it. ∎
Without O_T: I(E_T; x) ≥ H(E_T) − H(E_0) (`outside_is_register`), for **any** error law.
*Attack on this result.* It is B1 plus "the outside is a deterministic register of what it receives". It needs an outside without errors. It gives an amount, not a decoding: with a clean tape the outside knows each damaged state only up to the kept message, which it lacks. It may know no single past state for certain.

**Counterexample** [finite; follows from `tape_keeps`]. Take the states before the errors, that is after repair. In the clean-tape device they are constant and the outside tells 0 about them.
**Logical history.** An observer that *keeps* exports none of it. One that *replaces* its contents exports all but n ln q (U4 `wiped_leaves`, elementary, needs no errors).
**Surface version** [proof]. If the outside sees only b cells of O per tick, it gains at most b ln 2 per tick, all about these b cells. With R1: J0 ≤ (b + n/T) ln 2 /(d(2−d)). This confirms the surface limit of MAIN/Area.lean (up to constants) by another way.

## 4. Private message
**Theorem B** [Lean] `Sharp.private_total`, `private_fades`. Let ω be the least overlap Σ_y min(K(x,y), K(x',y)) of the error laws of two observer states. Then for any steps, reversible or not, the summed gain in the chance to name a bit from E and O instead of E alone is at most 1/(2ω). If the outside shows nothing, the difference of the two laws shrinks by at least 1−ω per tick.
For n cells the least overlap belongs to opposite words: ω = Σ_k C(n,k)·min(pᵏ(1−p)ⁿ⁻ᵏ, pⁿ⁻ᵏ(1−p)ᵏ), p = d/2; for odd n this is 2·P(more than half flipped) [proof: dropping equal cells changes nothing, dropping a cell cannot lower the overlap; finite n ≤ 6 in fractions].
**Reached:** n odd copies, majority, blank cells: factor exactly 1−ω, outside shows 0 [finite n = 1, 3, 5; proof by symmetry]. This closes the gap that U3 left open, for one bit. At d = 1 %: 3 copies 6,700 ticks (old bound 10⁶), 11 copies 7·10¹⁰ (10²²), 101 copies 7·10⁸⁷ (10²⁰²). The method (Dobrushin's coefficient) is standard as far as I recall.

**Is "for ever the outside must be able to read it" fair?** As mathematics yes. The reason is only that all of O can be damaged at once. It says nothing within any realistic time. It is not a law about observation.

**With contact only through the surface** [proof; finite]. One tick: errors on all cells, a step of E with the b surface cells, a step inside O. Suppose all b surface cells are struck in D successive ticks (probability d^(bD)). Then the inside is cut off and forgets: E and O together know at most what E knew before plus ε = (1−d)^(2D)·n ln 2 about M. Hence
Σ over windows of (private information − ε) ≤ (start information)/d^(bD).
With D ≈ ln(n/ε)/(2d) the lifetime is at most exponential in *surface × ln n/d*, not in the volume. This is shorter than Theorem B only for thick observers (a ball of radius above about 10⁴ cells at d = 1 %). For small ones 1/ω stays the best bound here.

**Noisy repair.** The upper bounds include it: repair errors only shorten the life. The *possibility* of exponential life (U3, U4 and the copies above) is shown only for error-free repair of the whole observer within one tick, with fresh blanks for every cell. For local, noisy, reversible repair fed through a surface nothing in N34/U3, U4 or here shows a long private memory.

## 5. B3
The bounded version is: finite memory, growing list. It holds for every finite recorder, also without errors, if it receives unlimited input.
- **Errors add:** the list grows at a positive rate even if the observer does nothing and looks at nothing. A finite closed reversible system without errors has no such loss: its past follows from its present.
- **Reversibility adds:** what the observer lacks is not destroyed. It stands outside (with overwriting it can be gone for the whole world, M1). This makes the loss *less* final, not more.
- **Neither adds permanence.** That is a condition on what comes back (U3 and U4 agree).
- **Freedom of choice** [Lean] `summary_kept`, `step_one_to_one`: any summary with finitely many values, brought up to date error by error, can be kept for ever with reversible steps and clean cells (kept part error-free here). With hits on the kept part too: parity of all past hits in six cells, all 7⁴ fault lists [finite]. So no particular past event is unknowable. At any one time O knows more than ε about at most ln|O|/ε of its independent past errors [proof].

## 6. Corrected wording
- **B1.** "If independent, unbiased errors strike the cells of a finite observer, the law is reversible and the outside is free of errors, then keeping knowledge J0 about the observer raises the entropy of the outside by at least d(2−d)J0 per tick, apart from one amount n ln 2."
- **B2.** "Under the same assumptions the outside then holds information, at this rate, about the damaged states through which the observer has passed and which it no longer has. It need not hold anything about the repaired states or about the message during times up to order 1/ω."
- **B2, for ever.** "No bounded observer with independent unbiased errors on all cells can keep a bit without limit unless the outside also determines it. The time is at most of order 1/ω, and copies reach it if repair is perfect."
- **B3.** "A finite observer cannot hold its whole growing error history at once. Which part it keeps is its choice. Whether the rest returns is decided by the surroundings, not by the law of observation."

## 7. Overclaims to avoid
1. "Observers must export entropy" without naming the error model. **The rounded rule makes no errors.** In a closed deterministic world errors come from outside and their record is there already (M4).
2. "Errors are a law of nature here." If they strike the outside too, under a reversible rule, all knowledge fades within about ln(size)/d ticks (`Forget`, known work): no lasting observer, no lasting record outside. The round describes a noisy observer in a noise-free world. Where that difference comes from is unexplained.
3. "Permanent incompleteness is derived." Derived is a capacity limit. Permanence is an extra condition.
4. "The environment knows the observer's past." It holds an amount of information. Who could read it is not addressed.
5. "The exported disorder is independent of the retained message" as a general law: it is possible, not necessary (`copies_betray`).
6. Any link to quantum theory, no-cloning or limits on kinds of question. Everything here is ordinary probability.
7. Novelty: R3, R7, `disorder_is_record`, Theorem B's method are elementary or standard. Theorem A in this form I do not know from elsewhere; not searched.

## 8. Controls and next step
check.py (1 s): 16 random worlds for Theorem A (bound positive in 2 only; the tape gives 1.718 bits against 0.140), repaired states give 0, fractions for ω, 40 random worlds for the surface window with a control that fails in 16 of 40, selection test. Not tested: Theorem A in the raw rounded rule (its Lean model takes errors on all of O and any bijection; the second-order form is as in R8 and not written out).
Next: a condition, stated within the rounded rule, that makes the observer noisy and the outside clean, or proof that none exists. Without it question B stays conditional on an outside assumption.

Files: Past.lean (Theorem A), Sharp.lean (Theorem B), Small.lean (core Lean), Forget.lean and Export.lean (unchanged copies of U3), lean.sh, lean.log, check.py, check.log. First `lean.sh -o Forget.olean Forget.lean`, then the same for Export.
