# U4. Necessary export: counterexamples and what survives

q = 2 unless stated. n = cells of the observer M, O = everything outside, a = kept bit, E = list of all errors, d = probability per cell and tick that a value is replaced by a fair random one. I = information, H = entropy (nats). δ = probability per tick that errors strike all of M at once (d^n for independent cells). [Lean] files: Models, Phase (core), Shannon, Private (Mathlib).

## 1. Answer
1. **As plain statements B1, B2 and B3 are all false.** Each has an exact counterexample that keeps a bit for ever. In them the errors are limited per round, or biased, or related.
2. **B1 survives with four assumptions**: reversible rule, errors unbiased, errors fresh (independent of outside and past), observer bounded. Then disorder leaves at a rate of at least d·I(a;M) per tick [proof].
3. **B2 splits.** Under these assumptions the exported disorder *is* a record of the error history [Lean]. It need not contain anything about the kept bit [Lean].
   **But not without end:** if errors can strike the whole observer at once, a bit that is kept much longer than 1/δ ticks must also stand outside [Lean].
4. **B3 does not follow from B1 or B2.** The record can be shown to the observer again and again [Lean]. What survives: the observer can never hold all of it at once.
5. **What decides:** a bit that is *kept* need not leave (for times well below 1/δ). A bit that is *wiped or replaced* must leave. An error whose visible effect depends on the bit betrays it.

## 2. Counterexamples
"Strict" = fails in the model as it stands. "By boundary" = fails only because of what is counted as outside.

| Model; [Lean] ones keep the bit for ever, errors limited per round | Dropped assumption | B1 | B2 bit | B2 history | B3 | Tag, kind |
|---|---|---|---|---|---|---|
| M1 three cells, majority, one free flip per round | reversible | fails | fails | fails | history is gone, but nowhere outside | [Lean] `vote_keeps`; strict. If the rule is embedded in a reversible one, the export returns |
| M2 three cells + two helpers, reversible repair, errors reset the helpers | unbiased | fails | fails | fails | history is gone | [Lean] `cool_keeps`; by boundary: the source of the errors takes the disorder |
| M2' 6,007 cells, *every* cell pushed to 0 with 1 % per tick, no outside | unbiased | fails | fails | – | – | [numerical] 96 % right after 60,000 ticks. Same device, fair errors: 50 % |
| M4 one bare cell, error list also stored outside | fresh | fails | fails | fails | fails, whole world returns | [Lean] `ring_keeps`; strict. Includes every deterministic error |
| M5 bit = relation of two cells that are always hit together | cells hit independently | fails | fails | fails | history is gone | [Lean] `pair_keeps`, `pair_forgets`; strict |
| M5' the same in the rounded rule: whole parity classes flipped at every tick | same | fails | fails | fails | same | [Lean] `class_noise`, `relation_kept`, any solution |
| M3 code + clean tape | none for B1 | holds | **fails** | holds | **fails** | [Lean] `tape_keeps`, `fetch`, `due_often`; strict |
| Finite number k of errors: 2k+1 copies | errors go on | fails | fails | fails | fails | [Lean] in #2143 K3; strict |
| Finite time T: about e^{dT}/10 copies | endless time | fails | fails | fails | fails | known, Y1 |
| M3 with the tape counted as part of the observer | bounded | fails | fails | fails | fails | by boundary: it takes in clean cells at a constant rate |

**No memory does not help against B1.** The rate in 3.1 depends on the *order* of the observer, not on a record. A device that keeps nothing but must be ready in a known state exports at the full rate. One without any order given the outside need not export, and has nothing to act with [reading].

**Implications**

| | Verdict | Witness |
|---|---|---|
| B1 ⇒ B2 history | **holds** if errors are independent of the start | 3.2 [Lean]; no reversibility needed |
| B1 ⇒ B2 bit | fails | M3, and 3.4 in the rounded rule |
| B1 ⇒ B3, B2 ⇒ B3 | fail | M3 with timetable; mirror in 3.5 |
| B2 ⇒ B1 | fails | M6: exchange one's bit with a random cell. Content leaves, disorder outside stays the same [Lean, trivial] |
| B3 ⇒ B1, B3 ⇒ B2 | fail | M1, M5: history lost to the whole world, nothing exported |

## 3. Statements and proofs
**3.1 B1, corrected** [proof]. Each tick: every cell of M is replaced with probability d by a fair value, independently of a, O and the past. Then any one-to-one map of M and O together. I_t = I(a;M_t), M_t taken just before the errors. Then

H(O_T | a) ≥ H(M_0 O_0 | a) + d·Σ_{t<T} I_t − n ln q.

Proof. The one-to-one map keeps H(MO|a). By Shearer's inequality the errors turn h = H(M|O,a) into at least d·n ln q + (1−d)h. So H(MO|a) grows by at least d(n ln q − h) ≥ d(n ln q − H(M|a)) ≥ d(H(M) − H(M|a)) = d·I_t. Finally H(M_T|a) ≤ n ln q. ∎
A fair bit, always readable with error at most ε: rate ≥ d(ln 2 − h(ε)). For an observer whose state is known given O and a, the first step gives d·n ln q.

**3.2 B2, corrected** [Lean] `Shannon.disorder_is_record`. If E is independent of the start and everything else is fixed by start and E, then
I(E; O_T) ≥ H(O_T) − H(M_0 O_0).
Proof: given E, O_T is a function of the start, so H(O_T|E) ≤ H(M_0 O_0). ∎ The proof also works for fixed a. With 3.1: I(E;O_T|a) ≥ d·ΣI_t − n ln q. No encryption hides it from the *complete* outside. Single parts of the outside may show nothing.

**3.3 Forgotten content** [Lean] `wiped_leaves`. If two starts end with M in the same state under a one-to-one map, O differs. So an observer that replaces its contents for ever sends them out, except for at most n ln q (paper, without errors: H(contents | O) ≤ n ln q). A bit that came from outside and goes back there is no net gain of the outside.

**3.4 Rounded rule, signals independent of the bit** [Lean] `Phase.lean`. Stripes (⌊t/2⌋+x+y+s) mod 2. s is the kept bit. Endless list of faults: each flips one arbitrary cell with |z| ≤ R, any column, at least 2R+5 ticks after the one before. Raw rule at all cells and ticks (`law`), both s:
- every fault becomes two signals along z that leave the window and never come back (`on_record`, `window_clean`);
- every comparison of two cells, at any places and ticks, is the same for s = 0 and s = 1 (`same_signals`);
- three cells of the plane z = 0 give s by majority at *every* tick (`kept`).
The faults do strike cells that carry the bit. Also exact in a 5×5 rod in empty space for faults in its inner nine columns [finite, 4 runs]. There s shows against the surroundings. Faults on the faces of the rod do not simply leave.

*Weakest points.* s is written along the whole stripes from the start, so it is renewed from outside. With stripes only in |z| ≤ H it is lost at tick H+2, even without faults [finite, H = 10, 20, 30]. The bit is the phase relative to a clock or a second body. Rare faults are assumed: one per tick spoils it. So this does **not** break the noise bound for a bit held by the n cells alone. That stays open.

**3.5 Rounded rule, signals that must contain the bit.** S1 reader [Lean `one_use`, `source_untouched`]: a used bit is wiped from the contact cell, and both copies run out in the lane. Raw rule: afterwards the surroundings of the device are equal for bit 0 and 1, the lane outside is not. By 3.3 no change of design avoids this while the device returns to one state.
*The same device is a mirror* [finite]. Placed 20 cells up beside a column, it sends back a copy of an error signal: fault at tick 6, back at its birthplace at tick 48. A fault at tick 7 (other half of the lattice) is not returned. The original signal still leaves. So "gone for ever" depends on what stands outside.

**3.6 What decides, small case** [Lean]. Errors that only push 1 to 0. Three equal cells: the syndrome shows an error only if a = 1, so the export betrays the bit (`copies_betray`). Three pairs (a, not a): the syndrome has the same law for both a (`pairs_silent`), and the bit stays readable after one hit (`pairs_readable`). Sufficient condition: some exchange of the two code words leaves the errors and the exported signals unchanged. Whether something like it is necessary is open.

**3.7 B3, corrected** [proof]. At any tick M holds at most n ln q about E. Let K be the total still on record. With signals of at most one cell per tick, the cells within r of a one-cell observer hold at most 2(2r+1)³ ln q. So the whole record cannot be brought together in fewer than about ½(K/(2 ln q))^{1/3} ticks. This grows without limit with 3.1. Single items need not become slow or lost. *Permanent* loss needs one more assumption about the outside: nothing comes back. In 3.4 this is a theorem, because nothing else stands there.

**3.8 Private knowledge is short-lived** [Lean] `Private.private_total`. In each tick, with probability δ all of M is overwritten by values independent of a and O. Otherwise any other errors act. Then any step of M and O together, reversible or not. Then, for two equally likely values of a,
Σ_t (chance to name a from M and O − chance from O alone) ≤ 1/(2δ).
Proof: let D be the difference of the two laws, |D| its sum of absolute values. A step never increases |D|. The errors give |D'| ≤ (1−δ)|D| + δ|D restricted to O|. Add up over t. ∎ In information terms Σ_t I(a;M_t|O_t) ≤ H(a)/δ [proof, same steps].
So a bounded observer keeps a bit beyond that time only if the outside shows it too. The bit may have been there from the start or may have been sent out. Biased errors are included, so M2' ends as well, after at most about p^{−n} ticks. One bare cell reaches the bound. For an observer growing faster than about ln t / ln(1/d) the bound says nothing. M1 to M5 escape because their errors never overwrite everything with fresh values. `certain`: if errors can produce every state of M and a is still always readable, then O alone determines a.
*Weak point:* for large n the time 1/d^n is astronomically long. For shorter times export of the bit is not forced.

## 4. Controls and negative results
- With perfect steps, unbiased independent errors and a bounded observer no code keeps a private bit for ever (3.8). "For ever" in section 2 always means errors limited per round.
- `hot_loses` [Lean]: M2 without cooled helpers can lose its bit within three rounds.
- Small exact law (three data cells, two helpers, d = 2 %, 20 %): the step inequality of 3.1 holds. The outside has the same law for both bits up to rounding, while the observer still knows the bit in part (0.66 and 0.11 nat after 6 rounds). Unbiased independent errors stay possible here, so the bit itself slowly fades.
- M2' uses perfect steps, errors between steps, and a prescribed timetable. That such devices last exponentially long is known for quantum circuits as far as I recall [reading, not looked up].
- 6 lists per value: spacing 2R+2 to 2R+5 worked, 2R+1 failed once (R = 3). The Lean bound is not sharp.
- Not found, only lightly tried: a bit kept *inside* a finite region of the rounded rule, unknown to its surroundings, under endless errors. No proof that it is impossible.

## 5. Resource account
| | Prepared | In | Out | Lasts | Errors of the repair apparatus |
|---|---|---|---|---|---|
| M1 | 3 cells | – | – | for ever | vote assumed perfect |
| M2 | 5 cells | – | disorder into the error source | for ever | data cells: yes, helpers: only cooling |
| M2' | 6,007 cells | clock | the same | > 60,000 ticks | all cells yes, steps perfect |
| M3 | 3 cells | 2 clean cells per round | error list | as long as clean cells come | step perfect, tape not hit |
| M4 | 1 cell | error list | nothing | for ever | none |
| 3.4 | stripes on two slices, all z | stripe order, which carries s | 2 signals per fault | for ever; finite stripes ≈ H ticks | any cell in the window, rare |
| 3.5 | rod, three cells | unknown bits | all used bits | for ever | not covered |

## 6. Assumptions
**Essential** (a model without it breaks the claim): for B1 reversible, unbiased, fresh, independent across cells or at least not confined to a symmetry of the code, bounded observer, endless time. For B2 history: independence of errors and start. For B3: nothing returns.
**Not essential:** the rounded rule, locality, linearity, a fixed law, finiteness of the world, clean outside, a kept record. Dynamics: signals that leave, class symmetry, mirror. Preparation: stripes, clean cells, positions. Assumption: all error laws.
For 3.8: errors that can strike everything at once and are independent of a, bounded observer.

**Wording that survives.** "A bounded observer with a reversible law and fresh unbiased independent errors that keeps information must hand disorder to its surroundings, at a rate of at least d times what it keeps. This disorder is a record of what happened to the observer, not necessarily of what it knows. What only the observer knows is lost in the end, if errors can strike all of it at once. The observer can never have all of that record at once. Whether it is lost for ever is decided outside."

## 7. Still to be proved, next step
1. 3.1 in Lean. A sharper time in 3.8 than 1/d^n. 2. 3.1 for errors with some bias or correlation: replace d by the disorder that the errors still add given O. 3. A necessary condition for 3.6. 4. In the rounded rule: a bit that only the observer has, under endless errors, or a proof that none exists. This decides whether 3.4 is more than prepared copies. 5. A natural condition on the surroundings that forbids return, e.g. no mirror on any outgoing path.

Files: Models.lean, Phase.lean (core: `l.sh FILE`), Shannon.lean, Private.lean (Mathlib: `OB/B325/lean.sh`), lean.log, check.py + check.log (3 s), raw3d.py, rod.py, cool.py + cool.log.
