# S3. Which preparations can observers reach, and what keeps the balance?

Research only. No premise, manuscript or status change. Files: `Span.lean`, `Veil.lean`, `World.lean` (imports `Veil`), `Info.lean` (Mathlib, no gaps, standard axioms; `lean.log`), `check.py` (7 s, all as expected).

**Fixed before computing.** Split the world into *c* (all that the readers could hold: notes, settings, equipment, old records) and *h* (the rest). A **veil** is a table u(h|c), which one step of the law carries into itself. Proposition: then no record ever says more about *h* than u. Example looked for: one sealed digit shared by two halves, *S* = 4, silent for ever. Counterexample looked for: a one-to-one contact that brings the sealed state back after it was read.

## 1. Answer
1. **A finite theorem of the Valentini / Dürr-Goldstein-Zanghì type holds, for any deterministic law and links of any range** [Lean, U]. If the law keeps the veil and the start has it, no record inside the world ever says more than the veil.
2. **One explicit world uses it** [Lean, finite; C]. Two pairs, one law, *S* = 4 in both, every run counted, and no station can send anything to all others together. With a second digit per pair *S* = 11/4 in both, and all separate tests have a quantum description. The law was written by us.
3. **The veil has two halves of different standing.** *That it stays* follows from the law. *That it is there at the start* doesn't. It is typical if all sealed contents are counted alike. No law can drive every start to it.
4. **It has a price** [Lean, U]. In a finite one-to-one world a veil of this kind allows no chance events at all. So lasting silent *S* > 2 of this kind needs an endless supply of sealed digits, hence infinitely many places; finitely many values per place are enough. A large finite supply gives a finite life. Worlds whose readers lose records and whose table u changes aren't covered.
5. **Smallest missing assumption:** *at the start no visible thing carries any information about the sealed digits, and these are even.* One condition on the start, none later. Beside it, the law must treat sealed and known matter differently. That is a property of the law, not derived from anything deeper.

## 2. Which directions stay invisible?
V = span of the attainable preparations, D = change of an answer by the far setting (0, 1, −1).
- **Full span: D = 0, *S* ≤ 2** [Lean `full_span`]. More exactly, D is 0 on each hidden content that lies in V *as a pure state*, even if it only arises as a difference of preparations [Lean `visible_is_zero`].
- **Bound** [Lean `bound`, U; influence in both directions allowed]: *S* ≤ 2 + 2·chance(contents whose pure state is not in V).
- **Reached** [Lean `reached`]: each invisible vector with entries 0, ±1 gives silent answers with *S* = 2 + 2·chance(it isn't 0). **One missing direction with full support is enough for *S* = 4.** So "nearly everything can be prepared" protects nothing against large *S*.
- **Exact value for even blocks** [proof; finite for n ≤ 5]. If the readers can fix the block, but inside it n contents stay even, the largest silent *S* is 2 + 4⌊n/2⌋/n: 2, 4, 10/3, 4, 18/5. For uneven blocks the two bounds above can differ (O).
- **Even odds** [Lean `even_odds`]: whatever the readers know, a content that answers to a far setting is never known with more than chance 1/2. So known matter must never have the contents of sealed matter. The law sees contents, not knowledge; therefore the difference must be written in the contents.

## 3. What is stable?
- **All plans** [Lean `all_plans`]: silence for every sequence of acts and results is the same as D ⟂ the span of all beliefs reachable from the start. This is the smallest stable structure. Sorting by records multiplies beliefs by functions of the record, so D must average to 0 *in every record class*.
- **The veil makes this one step long** [Lean, U]:
  - `no_record_says_more`: any steps, any start c, the whole visible history given: h is spread as u(·|c now).
  - `silent`: if in one step two far acts look alike for a group of readers, then their complete joint history has the same chances for ever, whatever the far side does.
  - Closed under: sequence (`comp`), visible control and decisions (`control`, `alike_ctrl`), known equipment, copies and logs (`equipment`), two independent pairs (`prod`, `alike_side`).
- **The veil must be drawn anew for each group of readers** [Lean `not_alike`]. Far *outcomes* must count as hidden. My first version counted them as visible. Then the one-step condition is false in our world. It is too strong for pairs opened one after the other.
- **Joint contacts are not covered for free.** Products of invisible directions stay invisible under separate acts [Lean `two_pairs`]. True comparisons of two halves show the sum of two far settings with certainty [finite; known, #2125]. Each new joint contact needs its own veil check.

## 4. The world of sealed halves
A half holds a seal, two digits (u, v), a tag and the partner's address. At the start all four digits of a pair are the same fair digit s, independent of everything else.
- *Local rule:* opening with setting q shows u (q = 0) or v (q = 1), breaks the seal and sets both digits to 0.
- *Link, any distance, no delay:* opening with q = 1 turns v of the partner, if that is still sealed. The seal decides whether the link acts. If both open together, the tag says who is second.

Results: a + b = q·q′ in every order, so *S* = 4 [Lean `together`, `first_one`, `first_two`]. **`no_station_can_send`** [Lean]: one station against all others, who hold the other half, the whole second pair and any finite visible machine, and decide by all they hold. Groups of two against two, with decisions: 9,604 pairs of plans, no signal [finite]; for any number of ticks [proof: opening pairs and deciding by results keeps silence]. If b carries a further sealed digit that is 1 with chance 5/32, *S* = 11/4 in both pairs [finite]. Each table is that of a quantum pair of which a share 0.972 is perfectly linked, and separate tests of separate pairs fit it in every order [proof].
*Written in by us:* seal, link, tag, one partner per half, the share 5/32, no contact that peeks, seals or compares. Settings are visible digits. The machinery that sets them, moves halves and makes pairs isn't built. **The same rule allows 4, so nothing here selects the quantum value.**

## 5. Drop one condition: who breaks it?
| Dropped | Who gets the preparation, and how | Signal | Verdict |
|---|---|---|---|
| seal broken by reading | reads u, leaves the half linked | 1 | reading must spend the link |
| no old record | holds a third copy of s from before | 1 | start condition needed |
| one partner per half | two halves linked to one | 1 | law must forbid it |
| no true joint comparison | compares two halves twice | 1 | law must lack it |
| even start | s = 1 with chance ½ + e | 2e | grows with the error only |
| seal lost for good | one-to-one contact: open, note s, repeat until the seal is back | 1 | needs lost marks or waste that can't be brought back |
| endless supply | waits | – | *S* > 2 ends when the supply does |

**How special is such a law?** Fix the digits, the link and what questions show. Of 390,625 rules for what a question leaves behind, 16 are silent. In all 16 a question on a fresh half breaks the seal. So exclusive questions are *forced* by silence here [finite]. Of 200,000 random laws with four contents and no seal, 26 % exceed 2, 2.7 % are silent, none does both [numerical].

## 6. Where could the balance come from?
1. **Counting all states alike under a one-to-one law.** It stays for ever, and given what is visible now, the rest is spread evenly over what fits [Lean `present_records`]. **But then readers are blind** [Lean `blind`]: a note says nothing, because nobody knows that the paper was blank. So the start must be *uneven* for records and *even* for sealed digits. The full counting measure explains too much.
2. **Even sealed digits, ordered visible matter.** This works. It is typical: for a plan fixed beforehand and N pairs, the share of starts with frequencies off by ε is at most 2·exp(−2Nε²) [proof]. For each start some lucky plan would signal; nobody can know which.
3. **Attractor of an irreversible law.** Impossible for *every* start: a definite start stays definite, so silence for all starts gives D = 0 [Lean, by `full_span`]. A law only passes on unevenness that is already spread in the start.
4. **Mixing.** Adding many slightly uncertain digits makes one nearly even digit. Digits read elsewhere or later break it (#2125). The veil needs independence *given all records*, which mixing doesn't provide.
5. **Digits that are only hard to predict,** made by a rule: not examined (O). It would need less than an even start, but the limit would be computing power.

**Leaving the balance.** Sorting rare runs and long memory change nothing under an exact veil. If the start misses it by δ in total, no joint frequency ever moves by more than δ [Lean `drift`]; sorting to a share r of the runs gives at most δ/r [proof]. **Signal bounded by knowledge** [Lean `signal_le_knowledge`, U]: let K be what the cooperating readers know beyond the veil, in natural units. The mean signal over all their records is at most √(2K). For one digit it is reached up to 0.4 % at e = 0.1 [numerical].

## 7. The price of a veil
- **Chance uses up supply** [Lean `chance_costs`, `recurrent_is_certain`; irreversible laws included]. If two visible continuations are possible, their numbers of hidden contents add up to at most the old number. So a visible state that can come back has only one continuation.
- **Finite and one-to-one: no chance at all** [Lean `finite_one_to_one_is_certain`]. With silence this gives *S* ≤ 2 [proof].
- Per pair at least (*S* − 2)/2 fresh hidden bits are spent if all records are kept [#2120, Lean].
- **Five things kept apart.** This needs a finite set of world states and a table u that is the same at all times. Finitely many values per place don't imply that, nor does a finite speed.

## 8. Derived, typical or fine-tuned?
| Part | Status |
|---|---|
| the veil lasts, also under memory, sorting, equipment, separate pairs | derived from the law |
| no known matter in sealed contents; reading breaks the seal | derived in our world, because we wrote that law; forced by silence |
| sealed digits even and unrelated to all visible things at the start | **assumed**; typical for the counting measure on sealed contents; not derivable from any law alone |
| value between 2 and 4 | free choice |

**Not fine-tuned in one sense:** errors of the start don't grow. **Fine-tuned in another:** a small change of the law (peeking, a second link) signals.

**Strongest objection to our own result.** If c includes the full history, *some* veil always exists. The content is the silence of one step, and we wrote a law that has it. The theorem moves the question from "why can't they know?" to "why does the law have seals, and why was the start uninformed?". Also, W has no joint tests; quantum theory has them, and true ones break W.

**Relation to known work** [memory, to be looked up]: Valentini; Dürr, Goldstein, Zanghì 1992; Markov functions (Rogers, Pitman 1981) for the one-step condition; no signals from connected no-signal boxes; Pinsker's inequality. The theorem's form is probably not new.

## 9. Recommendation for depth
**Proposition to prove or refute:** *there is a law with a veil in which one joint contact of two sealed halves gives a repeatable note that isn't fixed by separate openings, while both pairs keep S > 2 and stay silent for all groups.* Test: D ⟂ the reachable span, including the new contact; then the quantum check. Smallest try: two pairs, at most 2 further sealed bits per half.
**Stop** if exhaustion or a proof excludes all contacts of that size, or at the first example, whose joint table then goes to the quantum check. Second choice: a law whose seal arises from ordinary cells, for instance as a conserved quantity.
