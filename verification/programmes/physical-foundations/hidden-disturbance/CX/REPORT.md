# CX, first part: attack on C2 and on section 8 of the literature report

**Verdict.** C2's theorems stand; I rebuilt or re-proved the main ones. One Lean statement is narrower than its text (F4). The equilibrium exclusion is right, but its wording hides both its strength and its limit. Its strength: **one single body is enough, without comparisons, links or a third body** (F1). Its limit: it speaks of a spread over *everything in the bodies, waves included*. It doesn't touch the equilibrium that pilot-wave theories use (F2). My first account was wrong there: I expected that a spread kept only on average couldn't exclude anything.

Words as in C2. *Kept*: after a reading whose answer isn't used, each of the contents is as frequent as before.

## The equilibrium exclusion

**F1. Major; the theorem is stronger than stated.**
- *Kept + repeatable = read off* [Lean `read_off`]. If one contact keeps a spread and its answers repeat back to back, then no fresh digit influences its answer, for any contents that occur. So "made by the contact" is *excluded* for it, not "inapplicable" as in C2's table of origins.
- *Triangle rule* [Lean `triangle`]. If three readings q, m, k of **one body** keep one spread and repeat back to back, then P(q then k differ) ≤ P(q then m differ) + P(m then k differ). Quantum bodies, read at 0°, 45° and 90°, give 0.500 > 0.293.
- With free turning: if opposite directions always give opposite answers, readings an angle 180°/N apart must differ in at least 1/N of the runs [proof]. The chance curve then can't start flat, as the quantum one does.
- Three axes alone (X, Y, Z, all fair) pass. So does a kept circle with a linear curve [finite]. That is why reciprocal bits didn't show it.

*Use:* line B needn't wait for the three-body sign. This is a relative of the Leggett–Garg inequality [memory], with "kept and repeatable" in place of "undisturbed".

> **Proposed wording.** "A contact that keeps one spread of complete contents and whose answers repeat only reads off what was there. If all directions of a single body are read by such contacts, the quantum chances are already impossible. Comparisons add the odd sign, and near contacts S > 2, to the list of what is excluded."

**F2. Major; what "keep the spread" means.** From the Lean definition `Kept`:

| Question | Answer |
|---|---|
| spread over what? | complete contents of the *bodies*: everything on which later answers depend, waves and links included. Not the device |
| devices | fresh, independent of the bodies, never met again |
| averaged over the answer? | yes, over answers and digits. This is the *weaker* demand, so the theorem is stronger than one sorted by answers |
| which contacts? | *each* of the eight or nine, singly, and the *same* spread |

Four escapes:
1. **Kept relative to a wave (pilot wave).** Put the digits inside: contents = (x, endless fair bits), x one of the 24 contents of an odd world. A reading uses the first bit and shifts. The law is deterministic, answers repeat and the sign is odd. The bits stay fair *given x and given the answer*, for all nine contacts [finite, for the remaining bits]. Only x changes. Pilot waves are of this kind: readings change the wave of the body, and the positions keep their spread *given the wave*. So the premise "one spread of (wave, position)" fails, not the theorem.
2. **Steady only under all contacts together.** In the same world no single contact keeps the even spread (0 of 9), but "one of the nine, taken at random" keeps it exactly [finite]. So a steady state in a busy world isn't excluded. It doesn't explain why one reading is gentle.
3. **Blank devices.** For a one-to-one law the theorem gives more than C2's example. If body and device both start in their even spreads, the body's spread is kept automatically. So *no* such device can read repeatably with the odd sign [proof].
4. **Kept in counts only.** The quantum fair start is kept by all nine comparisons *as a table*. As a spread of waves it isn't.

> **Proposed wording for C2's answer 2.** "No spread of *complete* contents of the bodies, waves included, is kept by each of eight of the nine comparisons, if answers repeat and the sign is odd. Not excluded: a spread kept *given* a wave that the reading changes (pilot wave); a steady state kept only by all contacts together; blank devices; a start that is unchanged in all counts."

**F3. Minor; better numbers** [proof]. Take as list the answers recorded just before; given the contents they are independent of later answers. Each answer then costs ε once:
- odd sign: 18ε + 6ω ≥ 1 (C2: 24ε + 6ω); far link: S ≤ 2 + 8ε/p (C2: 16ε/p). C2's are valid but loose;
- new, for one body with all directions: repeats must fail in at least 1/N − sin²(90°/N) of the runs. The best case is N = 5: **10.4 %**.

"For all contents" can be weakened to "for contents that occur" [Lean for one body, proof for the rest]. Two questions that are lacking must fit with each other if they are the only two [proof]. Whether two is reached remains open.

**F4. Major as a mismatch, repaired.** `three_lack_two` demands that *all* contents of the world pass the four tests. After X₁ has been read this fails in quantum theory itself, so the quantum control doesn't satisfy the hypothesis. The text says "contents that pass". I proved that version, for one contents at a time [Lean `three_lack_two_local`]. C2 should adopt it.

**F5. Minor.** `kept_gives_rule` takes the product of the two single answers as a function of the contents, so as read off. That isn't needed: with fresh digits the result is the same [Lean `kept_gives_rule_digits`].

**F6. Medium.** "Counts can hide this *completely*" is shown only for plans made of the nine comparisons. World O has no single questions and no turns. Write: "within the nine comparisons, counts can hide this".

## The 41 % (F7, medium)
The bound (S − 2)/2 is correct and reached: mix settled lists with the fresh label contents [proof]. Three repairs:
- It is the known bound on the "local part" of a table, (4 − S)/2 = 59 % [memory: Elitzur, Popescu, Rohrlich]. Cite it.
- "Lacks a near question" doesn't mean "the answer isn't fixed".
- It is a lower bound. If the contents are the quantum wave of a fully linked pair, the share is 100 %.

> "At 2√2, in at least 41 % of the runs the contents can't be such as occur right after one of the two near readings."

## Sum rule

**F8. Medium; the equivalence holds, "no separate assumption" doesn't.** No hidden premise about *any* fitting readings: `SumRule.lean` needs only back-to-back repeats of the comparison. Exactly: (rule and repeats, all preparations) ⇔ (borne out and gentle towards the product, all preparations). But "borne out after this comparison" *is* the rule for the couple just compared [Lean step in `confirmed_of_rule`]. So it is the extended rule, on the first linked couples that exist.

*Testing only on fair unlinked bodies* is right, but useful only if (a) every linked preparation is sorted out of that start, and (b) *every* contact in use, turns included, leaves it unchanged in all counts. Then "borne out" is one certainty, testable in one place. That is the real gain.

> "The extended rule isn't removed. It splits into one certainty, testable on fair couples just compared, and one average, gentleness, which must be assumed for every preparation."

**F9. Medium; LIT's two conditions.** Both suffice; neither is a cause.
- *Sharpness:* the coarse version obeys the rule by definition. What the principle supplies is a repeatable, gentle reading *for every state, linked ones included*. In C2's words that is "borne out + gentle". What is missing is that *our* contact is this one. LIT says so; keep it.
- *Single answers fix the comparison:* given mixing and enough independent preparations it is **equivalent** to the extended rule, since the rule itself makes the comparison a function of the table. So it is the rule in other words. It also needs silence between the two bodies, otherwise independent tables don't span.

## Influence and the silent far law

**F10. Table C3: no error found.** "Influence in every run" needs all four tests right in every run and questions chosen freely of the contents; both are listed.

**F11. Medium; exposure by reading before and after is general, for one class.** Let both near contacts keep the spread and repeat back to back. A preparation that is a part p of it has strength S. Then a near observer who reads before and after sees the far act change the answer, on average over the four pairs of questions, in at least p(S − 2)/8 of the runs [proof]. C2's example: bound 1/16, actual 1/4. Without "kept by the near contacts" it is false: the label world and pilot waves in equilibrium stay silent.

> "A far law whose *near contacts keep* the spread is exposed by reading before and after, as soon as S > 2."

## Tables

**F12. Minor; closure** is right and is a plain induction. Its weight lies in "each act sees only tables", which no law supplies.

**F13. Minor; the instrument step is right**, with these premises written out: the act respects mixing and exchanges with acts on bystanders; there are as many bystanders as bodies acted on; the maximally linked state of both groups can be prepared; and *the preparation after the act again satisfies all premises, beside these bystanders*. The last one does the work. Mirroring one body (Y → −Y) sees only tables, mixes and exchanges, yet makes an even pair out of an odd one.

**F14. Medium; the world with S = 4.** Rebuilt: silent in all 3060 plans of up to four label contacts from nine starts [finite], and in general [proof: a fresh side is fair whatever the other did; a read side is fixed]. Turns, comparisons, swaps and any number of bodies are compatible, if each couple has its own label and partner. So it is consistent. But it is simply *quantum theory beside an independent box world*: the label never touches an answer about directions, and partners are supplied. It proves that tables don't limit further acts. It doesn't show a second way in which quantum bodies could be linked.

> "Quantum tables for directions don't exclude a further, independent property of couples with S = 4."

## What remains
- F1 should go to line B at once: any mechanism in which one equilibrium over complete contents survives every reading fails for one body.
- The open target is escape 1: a law in which something wave-like is changed by the reading, while the rest keeps its spread relative to it. Nobody in this round has given a reason for that which isn't the quantum wave.
- Attack me first on F2's reading of pilot waves [proof, from memory of the theory], and on F3's independence step.

Programs: `OneBody.lean`, `Local.lean` (C2's file plus two theorems), `own.py`.

# Second part: attack on C1

**Verdict.** The theorem is correct, complete and not empty. No rule hides the conclusion. Three statements *about* it need rewording (G1–G3). One number can be improved by more than half (G4).

**What holds.**
- *Rules against words:* they agree. The interface itself supplies one thing that isn't in the list of eight: full comparisons can be read in one run beside a question to the third body, for every preparation, turned ones included. Name it.
- *Not empty:* 16 preparations computed with my own 8×8 matrices obey all eight rules with odd signs. They agree with C1's table after all 256 strings of up to four acts [numerical, no difference seen].
- *"Gentle, overlapping" isn't the conclusion in disguise.* It speaks of Z only and is used once. The agreement of three bodies arises from "gentle, same pair" *beside the third answer* (X₁·XX₂₃).
- *The bound ≤ 3*, own derivation: beside X₁, pair 23 gives σ₂₃⟨X₁Y₂Y₃⟩ ≥ t + z₂₃ − 1; beside X₂, pair 13 gives σ₁₃⟨Y₁X₂Y₃⟩ ≥ t + z₁₃ − 1, with t = ⟨X₁X₂X₃⟩. Turn body 1. Then three ±1 quantities multiply to −1 in every run if the triangle is even, so their averages add up to at most 1. Hence 2t + z₁₂ + z₁₃ + z₂₃ ≤ 3. Three bodies sure in Z reach 3.
- *Fresh links for all turns and any number of bodies:* I couldn't break it. Arrows and pair links form a closed set. All draws D and links M are proper rotations, so 1 + tr(DᵀM) ≥ 0. Reading 23 with links 12 and 34 leaves the proper rotation M₁₂DM₃₄. Averages beside outer answers agree, since the draws average D_xx·D_yy to 0 [proof].
- *The eight counterworlds* are honest as logic: each breaks one rule of this interface. Two have a single preparation on which every act does nothing. They show independence of the rules, not rival physics.

**G1. Major; where fresh links fails.** C1 says that only "ZZ of the *overlapping* pair" is spoiled, and that "gentleness towards the pair kills the even sign" is false. But fresh links already fails for two unlinked bodies and one letter: if body 2 is sure in Z, reading ZZ of 23 takes ⟨Z₂⟩ from 1 to 0 [finite]. C1's 32 preparations contain no body sure in Z, so this didn't show. The world isn't gentle to its own pair.

C1's point can be *saved* by a better world. In **careful links**, arrows along Z stay. It has even signs and obeys the other seven rules from five starts. Reading ZZ leaves both single Z answers of the read pair, alone and together, unchanged. It fails only beside a third answer or a note [finite].

> "The step that excludes the even triangle is gentleness *beside others*: reading ZZ of 23 must leave Z₂ as it was *in its relation to body 1 and the notes*. Gentleness on the pair alone, single answers included, isn't enough (careful links). Each of the other rules is equally necessary."

So it is a condition beside others, near level G4. This is the demand line B has to meet.

**G2. Medium; silence.** It was missing from the assessment's row "Odd sign" and from `sign_bound`'s hypotheses in words. But it *was* in #2184: the joint report, section 2, assumption (5), "acts on one body change nothing for others". Write: "unnamed in the sign theorem and the assessment; named in the longer reconstruction". Neither "gentle" nor the sum rule contains it: the meddling world obeys both.

**G3. Medium; "less than we said".** #2184 already said "already one quarter turn is enough", and its theorem already used three separate signs. So "no free turning" and "no like bodies" aren't new for the product of signs. And "no sorting" is a change of words: a rule that holds beside every note, for products with n and m, says the same as the rule for runs sorted by n and m.

> "New: the construction is in Lean, silence is named, gentleness is split, one turned body suffices. Chance ¼ isn't used. Sorting is replaced by rules beside notes, which say the same."

**G4. Medium; the error numbers.**
- 2/41 follows from the Lean sum and is right.
- 2/13 is right only after a repair. The meddling world has signs (−,+,−), the others (+,+,+), and a mixture needs *one* set of signs. Renaming Y of body 2 cures this, and nothing else breaks [finite].
- 2/13 isn't near the border. Worlds that break the same rule at *different places* can be mixed. 22 even worlds (wrong product for one pair only; one letter of one pair reversed; X unsure for one body only; one of the two readings rude or worthless; and fresh links, no turn, meddling) give **1/15 ≈ 6.7 %** for every statement of every rule [finite].

> "An even triangle needs some rule off by at least 2/41 ≈ 4.9 %. One with all rules within 1/15 ≈ 6.7 % exists."

**Attack this first:** the mixture takes "one preparation" to be one preparation in each world, chosen by a hidden label; notes don't show the label.

Programs: `own2.py` (17 s). Log of both parts: `check.log`. CPU for both parts: 39 of 55 s.
