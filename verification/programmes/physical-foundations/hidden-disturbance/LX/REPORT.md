# LX: Lean audit, parts 1 and 2

**Verdict.** All 23 Lean files of A1, A2, AX, B1, B2, C1, C2, CX and JT compile. 139 axiom reports: only `propext`, `Classical.choice`, `Quot.sound`, or fewer. No `sorry`, no `native_decide`, no extra axiom. `decide +kernel` in C1 and C2 is checked by the kernel itself. **No theorem is false or empty, and no main conclusion falls.** There are eighteen findings on words that say more than the statement, or less than its hypotheses. The most serious is a [Lean] tag on a sentence that Lean doesn't contain (finding 1).

*Checked texts:* the reports as they stood at the end of this audit, A1 after its revision, and CX's `ESCAPES.md`. JT was added afterwards (`OneList.lean` and the sentences that cite Lean). SX wasn't in the task. I wrote none of the audited files. My own probes are `ProbeCore.lean`, `ProbeM.lean` and `ProbeJoin.lean`; they need a second reader. I am an instance of the same AI system.

| File | Theorems quoted | Matches the words? |
|---|---|---|
| A1/Round | `chain_opposite`, `chain_equal`, `halves_constant`, `settled`, `settled_opposite`, `same_ratio`, `control_parity` | yes, but see 2 and 15 |
| A1/Stage2 | `like_weights`, `half_is_enough`, `must_change` | old text no, new text yes (3); `must_change` lacks a word (9) |
| A1/Joint | `lost_shares`, `no_joint` | yes, algebra only, for whole-number ratios (15) |
| A2/Knots | `halfway`, `half_kick`, `even_reversals` | `half_kick`: hypothesis missing (5) |
| A2/Measure | `carried_chance`, `partners_chance`, `like_half`, `odd_partners`, `own_opposite`, `common`, `part_kick`, `half_kick_chance` | partners and common core: yes. Others: 5, 6 |
| A2/Joint | `partners`, `three_bodies` | yes |
| AX/Gradual | `gradual` | statement right; two hypotheses missing (4); A1 and AX quote it too strongly (1) |
| B1/Hidden | `covered_or_seen`, `no_compensation`, `own_kind`, `change_needs_ignorance`, `no_record_foretells` | yes, for finitely many contents (7); `own_kind` for two values only (8) |
| B2/Levels | both halves of "twins", `anywhere`, `closed_…`, `touch_hidden` | yes (14) |
| B2/Change | `one_run`, `unavoidable`, `six_runs`, `reach`, `alike_half`, `balance`, `certain`, `any_contents`, `like_bodies` | yes, except `like_bodies` (10) |
| B2/Size | `unavoidable_size` | yes, in the general form (14) |
| C1/Three | `triangle_odd`, `like_bodies_odd`, `errors_reach_two`, `even_bound` | yes; each rule agrees with its sentence. See 11, 16 |
| C1/ModelsHead, Models, Careful | 10 worlds `…_ok` (one quantum, nine even), 9 `…_fails`, `careful_alone`, `careful_sharp` | yes; one small gap (16) |
| C2/Squeeze | `settled`, `odd_lacks_two`, `odd_no_equilibrium`, `three_lack_two`, `settled_near`, `share`, `equilibrium_two`, `kept_gives_rule` | yes; one premise to name (12) |
| C2/SumRule | both directions of the equivalence, `mixing`, `beside`, `certainty_spreads`, `labels_…`, `third_body`, `certain_but_wrong` | yes, for rational chances (13) |
| C2/Tables | `closure`, `door`, `old_unchanged`, `four` | narrower than the words (13) |
| C2/Influence | `every_list_errs`, `one_arrow_…`, `tied`, `lost`, `four`, `four_leaks` | yes |
| CX/OneBody, Local | `read_off`, `triangle`, local forms | yes, all hypotheses stated |
| JT/OneList | `far_pairs`, `whole_run` | yes, each with a step on paper (18) |
| CX/Escapes | `dice`, `dice_records`, `converse`, `needs_answer`, `own_set`, `busy` | yes; `own_set` and `busy` are one-line facts |

**Empty hypotheses?** None found. Lean itself contains an instance for `triangle_odd` (the 16-preparation table). Ordinary bits, settled lists or fair devices satisfy the hypotheses of the A2, B1, B2 theorems and of `read_off` [proof, easy]. For `odd_lacks_two` the only instance is world O, by program [finite].

## The coordinator's two questions
- **`like_weights`** says: w ≠ 0 and w·k + w·k′ = 0 give k′ = −k, in whole numbers. It cancels a common factor. It contains no sign, no pole, no number of bodies. The old sentence "hence odd for any number of bodies" was **not** Lean. A1's new text separates this correctly.
- **`half_is_enough`** says: two remainders of at most Q, *one* share l/n ≥ ½ for both, then (1 − l/n)·|d₁ + d₂| ≤ Q. It contains neither the count nor the answers. In A1's own joint law the two shares differ (½ with two partners goes with ⅓ for one), and then it doesn't apply. The needed form is proved here [Lean `two_lost_shares`]: if the two lost shares add up to at most 1, the miss is at most a quarter turn. `half_not_enough` shows the ½–⅓ case failing.

## Findings
**1. High. A1 §3.4 (and AX finding 17): "… or is gentle only for contents lined up exactly [Lean `gradual`]".** `gradual` says: gentle for *all* contents at *all* strengths ⇒ no single answer changes. Its reverse gives: if one changes, the contact is not gentle for *some* contents. It doesn't say which.
> "If a contact leaves the comparison alone for all contents and at every strength, it leaves the single answers alone [Lean `gradual`, AX]. If it changes one, it can keep the comparison of a given pair at every strength only when both answers flip at the same strength [proof, one line]."

**2. Medium. A1 §3.3, `chain_opposite`, `chain_equal`.** The hypothesis "yes or no" is never needed. Real-number answers fail in the same way if comparisons multiply, and only the answer 0 is left if they add [Lean `chain_any_number`, `chain_sum`]. So this theorem doesn't show that *rounding* is the cause. Add:
> "The theorem uses only that comparisons multiply answers and that two quarter turns reverse X. Real-number answers fail as well [Lean, LX]. So it isn't evidence that two-valuedness is the cause."

**3. Medium. A1 §4, "[Lean `lost_shares`, `half_is_enough` for equal shares; rest proof]".** Right, but the step from shares to the miss can now be cited.
> "[Lean: `lost_shares` for the value of x, LX `two_lost_shares` for the miss of at most a quarter turn; that the miss decides the answers, and necessity: proof]"

**4. Medium. A2 §1, `gradual`.** (a) The maps need a continuous inverse; "continuous one-to-one" isn't enough in general. (b) Gentle for *all* contents must be said. (c) The Lean form asks for all real strengths, also negative. "From zero up" follows [Lean `gradual_from_zero`, LX].
> "…by continuous one-to-one maps T(P) *with continuous inverse* … *If* the comparison is left alone *for all contents* and at every strength from zero to some maximum …, unless the contents *of either body* lie exactly on a border."

**5. Medium. A2 §1, variants without continuity.** `half_kick` needs each body's kick to depend on its *own* contents only. Without this it is false [Lean `own_contents_needed`]. `half_kick_chance` also needs contents with a certain answer on each side. "n answers" must be `part_kick_finite`, for answers added in a group in which n times anything is 0.
> "if *each body's kick depends on its own contents only* and is harmless for all pairs …; likewise for made answers with independent chances, *if each body has some contents with a certain answer*; …"

**6. Low. A2 §2.** `carried_chance`: add "both runs start from the same spread, whichever run is chosen". `even_reversals`: add "for a body whose three carried answers have a constant product".

**7. Medium. B1 §2.** All five theorems are for *finitely many* contents, and `own_kind` for body and meter prepared independently.
> After "Consider what is accessible": "(finitely many contents)". The unbounded case stays [proof].

**8. Low to medium. B1 §2, "p known (no kick) or p even".** True for two values only. With p in {0, 1, 2, 3}, even over {0, 2}, such a reading doesn't show either [Lean `third_case`].
> "For two-valued p: … With more values: even over a set of steps that closes on itself."

**9. Low to medium. A1 §5, `must_change`.** The reading of XZ must be *right*; with a wrong XZ nothing has to change [Lean `right_reading_needed`].
> "A contact that reads XZ *rightly* and gives XZ·YY·ZX = +1 changes …"

**10. Medium. B2 §2, table, "(n − 2)/(2(n − 1)) [Lean `like_bodies`]".** That theorem is an inequality between numbers. The link to changes and wrong products was only in a comment. It is now proved [Lean `like_bodies_joined`, LX].
> "[Lean `like_bodies` for the sum, LX `like_bodies_joined` for worlds; all pairs started from the same contents]"

**11. Medium. C1 answer 6, "off by at least 2/41 ≈ 4.9 %".** The errors are losses in *averages* on the scale −1 to +1. For a sure statement the chance of a wrong answer is half of that, 2.4 %. The same holds for 1/15.
> "… is off by at least 2/41 ≈ 0.049 in an average (for a sure statement: wrong in at least 2.4 % of the runs). … within 1/15 ≈ 0.067 …"

**12. Medium. C2, "Odd sign: each of the contents lacks at least two …".** Lean assumes right products for *all* contents of the world and in *all six orders* of each run, without error.
> "*If products are right from all contents and in every order*, each of the contents lacks …"

**13. Medium. C2 answer 4 and C5.** (a) Chances in `Tables.lean` and `SumRule.lean` are *rational* numbers, so a theory with quantum chances isn't literally an instance. Nothing in the proofs uses this, but it must be said. (b) The model has *one* label with two sides. "Each couple has a label", "any number of bodies" and mixed plans are paper.
> "[Lean for one label and rational chances; many couples, real chances: proof]"

**14. Low. B2.** Name both halves of "G6a ⟺ twins": `hidden_gives_twins`, `twins_give_hidden`. The size bound "≥ 1" for the six runs is `unavoidable_size` with b = 1; that b = 1 holds is proved inside `six_runs`. Write "[Lean in two files]". The contact in `touch_hidden` reads nothing; say "a contact, not a reading".

**15. Low. A1.** `same_ratio`, `no_joint` and `half_is_enough` are for whole numbers, so for rational ratios. Add "the same algebra holds for real numbers".

**16. Low. C1.** (a) `noProduct_fails` excludes the constant product only for signs (+,+,+). Other signs fail because preparation 0 shows +,+,+ for every pair [proof, from the table]. (b) "The weakest extra condition of this form": only *enough* is proved. Write "a weaker condition that is enough".

**17. Medium to high. JT §3, joint statement.** *Does `odd_no_equilibrium` permit "spread" = what somebody knows?* **Yes, for complete contents.** The weight w is any function with whole-number values; nothing in the theorem says that it is an actual frequency. So it may be somebody's knowledge, for each fixed value of his record. Conditions of this reading:
- the same space of *complete* contents of the bodies before and after; finitely many that occur; rational chances;
- digits equally likely, and unknown to and independent of the holder of the record;
- answers repeat through fitting readings, and products are right, from *all* contents and in every order, without error.

Real chances and unequal digits change nothing, since only "can occur" is used [proof, one line]. Continuous spreads, where no single content has a chance above zero, aren't covered. **What isn't permitted** is the step to B1's *accessible* law: if the accessible part is coarser than the contents, the theorem says nothing about it. JT says so only in its last section, but the sentence after the box ("never all first readings") needs it.
> Add to the box: "*complete* contents of the bodies, finitely many; products right from all of them and in every order; digits unknown to whoever holds the knowledge". After it: "So *if all contents are accessible*, B1's kind of hiding can cover repeats, never all first readings. If the accessible part is coarser, nothing follows."

**18. Medium. JT §3, other citations.**
- *Condition 7, "If carried answers are left alone at every strength, no single answer changes [Lean `gradual`]"* repeats itself. Write: "If a contact leaves the *comparison* alone, for all contents and at every strength, no carried single answer changes."
- *`far_pairs`* says only that no list fits the four runs. "S ≤ 2" follows with A2's `common` and S = 4 − 2·(sum of the four failures). Write "[Lean `far_pairs`, A2 `common`; the sum: proof]".
- *`whole_run`:* add "if all products are right".

## What remains on paper or numerical
1. **A1:** everything physical: the ideal map, ½, 2(1+x), the sign of world J, the helper (numerical), repetition.
2. **A2, AX:** world "arrows with one coin" and all counterworlds (finite, program). "B2 as a case of the common core".
3. **B1:** the protection theorem for any number of bodies (finite for three); conserved size and clash; the library; unbounded p.
4. **B2:** quantum tables need G4; losses below ⅓; ½ − 2^(−n/2); Σκ ≥ (χ − 4)/2; infinitely many contents for random laws; that 1 is reached.
5. **C1:** that the table is quantum (two programs); fresh links for all turns and many bodies; 1/15; two bodies never suffice; that an inhabitant can do the acts.
6. **C2, CX:** all bounds with errors (18ε + 6ω, 8ε/p, 10.4 %); p(S − 2)/8; the instrument step; silence of label couples in every plan; pilot waves (from memory); Sperner's step; JT's joint statement for continuous spreads and for a coarser accessible part; the forced difference in `ESCAPES.md` (f), which uses `triangle` but isn't itself in Lean.

*Files:* `part1.log`, `part2.log`, `probes.log`, hashes of the audited files in `part1.sha256`, `part2.sha256`; `check.sh` lists all commands but wasn't run as a whole, to save time. CPU 81.1 of 90 s.
