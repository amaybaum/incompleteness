# U3. What a lasting observer must export: three separate propositions

## 1. Answer
- **B1, entropy: yes**, given independent unbiased errors, reversible steps and a finite observer. For n two-valued cells the outside gains at least d(2−d)·J0 per tick, up to one single amount n ln 2.
- **B2, information: yes about the error history, no about the message (for very long times).** The entropy produced *is* the information the world still holds about the errors. The outside must hold it at the same rate as in B1. It need not hold anything about the message M for a time exponential in n. For ever it must: with errors on every cell no finite observer keeps a message for ever that the outside lacks.
- **B3, permanent inaccessibility: not from lasting observation alone.** An unbounded clean archive that can be read back is a counterexample. It follows once everything that can still act on the observer has bounded capacity.
- All of it rests on the error model. The rounded rule itself makes no errors.

## 2. Model and results
World = outside E × observer O. One tick: errors on all n cells of O (each value replaced by a random one with probability d, independent of everything), then any bijection of E×O, possibly another at each tick. It may contain any repair or voting. All apparatus exposed to errors counts as part of O. J(X) = ln(number of states) − entropy = knowledge. History F^T = the shifts O' − O at the T ticks.

| | Statement | Support | Weakest point |
|---|---|---|---|
| R1 | Outside entropy rises by ≥ T·d(2−d)·J0 − n ln 2 if J(O) ≥ J0 at every tick | [Lean] `entropy_export_cells`, `balance` | errors independent, unbiased |
| R2 | Same for a message: averaged over K messages that O alone shows exactly at every tick, entropy given the message rises by ≥ T(1−κ) ln K − ln\|O\| | [Lean] `message_export` | exact showing needs help from outside |
| R3 | Entropy produced = information of the world about F^T, exactly. Outside alone: ≥ T·d·J0 − n ln q | [Lean] `produced_is_history`, `outside_tells`, `history_export_cells` | outside itself free of errors |
| R4 | Exact restoration: (message, outside) determine all errors and the first outside; the outside alone fits at most \|M\| histories | [Lean] `outside_and_message_know`, `few_histories` | exact restoration |
| R5 | Restoration can be reversible with export equal to the error word, the same for every message | [Lean] `exported_without_message` | needs correctable errors and a blank per round |
| R6 | Σ_t I(M; O_t \| E_t) ≤ I_start / dⁿ. If I(M;E_t) ≤ a always, then I(M;O_t) ≤ a + (1−dⁿ)^t (I_start − a) | [Lean] `private_is_summable`, `private_cells` | dⁿ is tiny: the bound bites only after an enormous time |
| R7 | O knows at most ln\|O\| of F^T; a reachable set of R states keeps all histories readable only if \|Err\|^T ≤ R | [Lean] `observer_tells`, `reachable_must_grow` | counts capacity only |
| R8 | B1 for every second-order rule with a **reacting** outside, and for the rounded rule: ≥ d·J0 per **two** ticks (d(2−d) with the sharp factor) | [Lean] `second_order_export`, `rounded_export` | finite region, taken larger than signals can cross |
| R9 | Sharp cell bound, optimal rates, growth of archives (section 3) | [proof], [finite] | R9a uses a known lemma from memory |

## 3. Statements and proofs
**B1.** Errors on O at fixed outside e shrink J(O|e) to at most κ·J(O|e), κ = (1−d)² for two values (1−d for q values). So the joint entropy rises by ≥ (1−κ)·Σ_e J(O|e) ≥ (1−κ)·J(O). A bijection changes nothing. Sum over T. The observer can hold at most ln|O| of this.
- *What if the outside ends correlated with O?* That raises the export: H(E_T) − H(E_0) = produced − ΔH(O) + I(O_T;E_T) − I(O_0;E_0). Correlation at the start can save at most ln|O|, once.
- Read as supply, the outside must *deliver* the same amount of knowledge. An outside of m two-valued cells sustains J0 for at most T = (m+n) ln 2 / (d(2−d) J0) ticks.

**Tightness (R9).** p = d/2, h = binary entropy in bits, a⋆p = a(1−p)+(1−a)p.
- (a) Per tick at least n[h(a⋆p) − h(a)] with h(a) = 1 − J/n (Mrs Gerber's lemma; at least d(2−d)J by R1). Equality for independent cells of bias a, exchanged for fresh ones. For a → 1/2 it reaches d(2−d) per bit, so R1 is tight.
- (b) Exact restoration of n independent cells costs exactly n·h(d/2) per tick.
- (c) *Message of k bits that only O holds.* After the errors J' ≥ k is needed, and J ≥ J'/(1−d)². The cost is therefore ≥ k·((1−d)^−2 − 1). Long random codes on nearly random cells approach it (coding theorem, with error-free repair, not for ever). At d = 1 %: 0.0203 bits per tick and bit, against 0.136 for three copies restored exactly.

**B2(i), error history.** World and history together are a relabelling of (first world) × (errors): J is conserved [Lean]. So I(F^T; world) = entropy produced. Dropping O costs at most ln|O|. Hence exported disorder can never be independent of the observer's error history. The rest, at most ln|O| in total, can be hidden with the message as key: one unbiased error can be exported as e⊕m [Lean `padded`]. The key works once.

**B2(ii), microscopic past.** Under exact restoration the cells just after the errors are "message shifted by error", so (M, outside) determine every past state of this kind. The outside alone tells about their sequence at least T·H(error) − H(M) [proof].

**B2(iii), message.** I(outside; M) = 0 at all times:
- with at most r errors per tick and a code correcting r: possible for ever, with **all** the error history exported [Lean for the step; proof by repeating it].
- with independent errors on all cells: possible for a time growing exponentially with n (n copies, vote, clean blanks; in rare failures the message flips and the exported word is the complement of the true one) [proof]. Exact for 3 and 5 copies over 3 and 2 ticks: I(out;M) = 0 [finite].
- for ever: impossible (R6). With probability dⁿ all cells are random at once; then only the outside can still know M.
So what an observer keeps for ever is, in the end, entirely readable outside. This part does not need reversibility.

**B3.** Let R be everything that can still influence O (O and the usable archive), W the rest.
- *Bounded R.* All that O will ever show is a function of R and later errors. So O can ever know at most ln|R| of F^T, while W holds ≥ T·d·J0 − ln|R| about it (R3, R7 with R in the place of O). The readable share goes to 0. For O alone, one slice, restored exactly: below 1/(T·h(d/2)), about 22/T at d = 1 %.
- *Unbounded clean archive.* Every past error can be fetched later, one at a time. B3 is then false. Speed limits do not help: a store at rest stays reachable.
- *Archive with errors.* The errors in the archive are history too. To keep all errors of all reachable two-valued cells (two slices), N_T ≥ (h(d/2)/2)·Σ_{s<T} N_s is needed, that is geometric growth. A speed limit allows only about t³. So part of the history of the *whole reachable region* is lost for good, and its readable share goes to 0 [proof]. The history of the first n cells alone may still be kept in a growing repaired archive.
- *Weakest condition found:* the capacity still able to act on O grows more slowly than the history. Signals that leave at top speed into a region with nothing ahead are one way to get it.

**Rounded rule.** Automatic: reversibility, speed limit, tick structure (R8), capacity 2n ln 2. Not automatic: errors, clean supply, final escape.
- On clean stripes a mark leaves as two signals at one cell per tick and nothing comes back (30 ticks) [finite].
- **Escape is not guaranteed.** One wrong cell prepared ahead, in the neighbouring lane, sends a trace of the outgoing signal back through the start region [finite, two programs]. In a random sample 297 of 526 single marks and 402 of 476 triples near the lane do so [numerical]. Escape is a statement about what lies ahead, hence about preparation.

## 4. Which assumption does what; counterexamples
| Dropped | Effect |
|---|---|
| reversible step | B1, B2(i) fail: overwriting by majority keeps the record with an idle outside [finite] |
| unbiased errors | fail: errors that reset to 0 keep 000 known for ever, no export [finite] |
| errors independent of the outside | fail: if the outside has the list of coming errors, exact repair leaves it unchanged [finite]. In a closed deterministic world entropy flows through O and need not rise |
| finite O | the one-off term n ln q becomes infinite; the observer may bury its disorder inside |
| errors on every cell | R6 fails if one cell is free of errors (δ = 0) |
| outside free of errors | R1 stays (more errors only add entropy) [proof]; R3 then speaks of all errors together, and the trace of O's own ones may fade |
| J0 > 0 | nothing to pay |

Reversibility gives conservation. The errors give production. The finite observer turns production into export. R6 needs only errors and finiteness. R7 needs only finiteness.
**Choice of the error source.** If "replaced by a random value" is made by *swapping* cells with a bath, the bath receives the old contents, message included. If it is made by flips, it does not. The statements about M concern the outside without the bath.
Negative: the lower bound for the lifetime of a private message and the bound 1/dⁿ are both exponential in n, but with different exponents. I did not close the gap. A first version of R6 with factor (1−d)² instead of 1−dⁿ would have been false; that factor holds for J, not for I(M;O).

## 5. Resource account
| | Finding |
|---|---|
| Preparation | O known to J0; saves at most n ln 2 once |
| Incoming | knowledge ≥ d(2−d)J0 per tick (blank or nearly blank cells) |
| Exported | the same amount of entropy, all of it information on past errors; message not needed |
| Finite / indefinite | finite outside: T ≤ (m+n) ln 2/(d(2−d)J0). Endless: endless supply, and the message must finally be outside |
| Repair apparatus | included: its cells belong to O, its errors count in n and in F. The upper constructions here assume error-free repair within a tick |

## 6. Dynamics, preparation or assumption
Dynamics: reversibility, speed limit. Preparation: clean supply, nothing ahead of the waste. Assumption: independent unbiased errors, finite O. The bounds limit amounts, not kinds of question; they say nothing about quantum behaviour.

## 7. Next step
1. Show in the rounded rule that waste from a region of radius r on clean stripes, with a prescribed supply stream, never returns; this would give B3 there from preparation alone.
2. Match an explicit memory (U1, U2) with R8: exported entropy per tick against d·J0/2.
3. Literature check. The parts resemble known results (Landauer and Bennett, strong data processing, Mrs Gerber's lemma, noisy reversible computation). I expect R1, R4 and R7 to be known in substance. From memory, not searched.

## Files
`Export.lean` (R1, R2), `History.lean` (R3, R7), `Private.lean` (R6), `Rule.lean` (R8), `Exact.lean` (R4, R5, R7); `Forget.lean` is an unchanged copy of record Y1 (self-supply), needed for import. `all_lean.sh` compiles all, `lean.log`. `check.py` (1 s), `check.log`. `mirror.py` and `sparse.py`: two programs for the raw rule; `mirror.log`. Standard axioms only.
