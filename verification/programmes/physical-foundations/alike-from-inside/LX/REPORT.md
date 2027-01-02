# Audit of the Lean files (LX)

**Answer.**
1. *The proofs are sound.* All 38 files of the other participants compile unchanged. Every theorem in them, also those whose author prints no axioms, rests only on `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, no `native_decide`, no new axiom, no option that hides an error [Lean, `check.log`].
2. *Most sentences in the reports agree with their theorem.* **Four must change**: a missing premise three times (C1, B1, B2), and one definition that promises more than it contains (A1, "ordinary").
3. *No theorem has premises that can't hold together, as far as I checked.* Four contain their conclusion almost openly (named below the table); that is said in the reports.
4. *Mutation:* of twelve changes, six break the theorem (counterexamples in Lean) and six don't (new proofs in Lean).

I wrote none of the files. I read the statements before the comments. "Agrees" means: the sentence says what Lean proves, with its premises. It doesn't mean that the premises are physical. Audited versions: hashes in `check.log`, copies in `snap2/`. *Spread*, *alike*, *plan*, *contents* as in the protocol.

## 1. What Lean proves, and what the reports say

| File | Theorem | In plain words | Verdict |
|---|---|---|---|
| SW `Switch3` | `one_must_go` | A list of possible six-fold answers (X, Z of three bodies). If Z₁ decides the contact of 2 and 3, X₁ shows "both Z minus", Z₁ = Z₂ = − can occur, and no record on two others fixes Z and X of body 1 or 2, then no set of settled lists gives all tables. No chances. | agrees |
| | `forced_case` | The same without own contents, but with "answers don't depend on the question to 1 or 3": (+,−,−) must occur | agrees |
| | `with_errors` | For any list of runs: wrong namings ≤ failures of the three rules. Counting only | agrees |
| | dropped premises | four models, one for each of four premises | says more: see S1 |
| SX | `core`, `exposed_any` | Settled answers and three one-way certainties exclude (+,−,−). Any number of bodies, any two-valued f of the Z's with an odd third difference in i, j, k (so i switches the contact of j and k): in some run X of i, X of k and the other Z's make both Z and X of j sure | agrees |
| | `sw_undoes`, `undoable_protected` | a one-to-one switch, own inverse, with all three bodies protected *in one use* | agrees |
| | `not_even`, `odd` | after a plain contact XX = − and ZZ = − never together; with a constant product it is −1 | agrees |
| A1 `Alike` | `survives_iff` | finite linear algebra: unseen differences stay unseen ⇔ later counts, read back, were admitted | agrees; say "finite" |
| | `congruence_iff` | the same for a pair, when helpers of *every* content are admitted | agrees |
| | `pairs_suffice` | *one* contact of two bodies, beside any bystanders | says slightly more: S2 |
| | `erasure`, `first_test`, `gentle_ordinary` | V has finite dimension (or is closed, with the kick nearer than 1 to "nothing"). If the kick loses nothing on V, then f·V ⊆ V | agrees; the *word* "ordinary" does not: **M4** |
| A1 `Devices` | `like_devices` | finite, one-to-one, own contents, contact copies a and spares a: m + p devices of the *same* content s leave the body as it was and p pointers a, legible *relative to s* | agrees |
| | `undo` | finite joint contents; contact and its reverse keep what is admitted; record ordinary ⇒ the fact was ordinary | agrees |
| A1 `Contacts` | `no_contact` | finite, one content per class, premises on lines and fours: the contact is a pair of turns, perhaps with exchange | agrees |
| A1 `Merge` | `one_plan`, `undo_no_merge` | law without chance, finite list of contents | agrees |
| A2 `Triangle` | `one_body`, `least_order`, `order_stays` | any measurable contents, real chances; one kept spread for all three readings | agree |
| AX `Distance` | `least_distance` | one common bound δ for three distances: δ ≥ 2·excess/3 | says more, but true: S3 |
| A2 `Closed`, AX `Joint` | `no_erasure_general`, `only_twins`, `closed_triangle`, `keepers` | finitely many independent counts, acts onto, passive notes | agree |
| | `both` | any law: one plan with both usual answers tells the two kinds of runs apart | agrees |
| A2 `Copies` | `common_source` | n copies show at most the distance of the *contents*. One-line proof | agrees now |
| B1 | `undo_kills`, `short_touch_kills`, `rich_control_sees_all`, `price` | finite contents; fresh devices; full group of acts chosen from outside | agree |
| | `only_opposites` | needs besides: *the look turns over for opposites* | **M2** |
| B2 `First` | `undo` | finite, one-to-one, memory outside | says more: **M3** |
| | `price`, `stock`, `forced`, `wipe_turn` | real weights; body *or later device* changed; equally likely contents; three linear equations | agree |
| B3 | `no_switch_without_loss` | any number of two-valued bodies: one-to-one + "half-known stays closed under sums" ⇒ no switch | agrees |
| BX | `no_rational_45`, `mean_square`, `unordered_control_sees_all`, `own_real` | as their names say | agree |
| | `untouched`, `shorter` | a fixed plan; contacts on separate balls commute; the law reads keys as described. That the lock law does so is on paper | agree, both reports say so |
| C1 `Alike` | `odd_from_alike` | needs thinning, mixing, start, and all rules for unlinked bodies | agrees |
| C1 `Product` | `constant`, `constant_of_four`, `odd_of_zero_pair` | *each two comparisons show all four combinations* is a premise of all three | **M1** |
| C1 `Chain`, CX `Weak` | `bench_odd` | contact laws in every preparation, constant product for all pairs and preparations ⇒ signs multiply to −1. Any ordered field | agree |
| C2 | `counts_are_T`, `complete`, `no_selection` | T acts on its own states as contents. The proof is "take T's own step" | agree, said openly |
| | `kept_beside` | the premise is the conclusion for single states | agrees, said openly |
| | `share`, `departure`, `robust`, `Closed` | finite lists, equal weights, one CHSH form; closure by induction over plans | agree |
| | `from_records`, `slanted`, `no_even_triangle` | nearly the premise; linear inequalities, written with rational averages, equally true for real ones [proof] | agree |
| NR `Own` | `own_contents` | real weights, finite lists: ≤ 2 | agrees |
| NR `Age`, SX `AgeAll` | `alike`, `meet_bijective`, `never_back` | any number of balls, free looks. *One* ball has an unknown mark, all else is fixed. SX: ages below 0 are allowed too | agree; scope: S4 |
| KR `Parts`, `Cut`, AX `Exchange` | `exchange_of_parts` + `exchange_full` + `parts` | four finite protected bodies; contact keeps all joint counts both ways ⇒ exchange of parts. The three steps aren't joined in one Lean statement | agrees ("in three steps") |
| | `linking`, `kernel_kept`, `note_learns_nothing` | short algebra | agree |
| JT `Mirror` | `mirror`, `no_first_test` | finite; reversed acts are acts; starts can be checked and looks supplied ⇒ alike preparable spreads are equal, whether one-to-one or not | agree |
| JT `Loss` | `L4_…`, `M6_…` | two lossy laws: after one contact every product of two single answers is ± such a product before. "Any number of bodies" follows by repetition [proof] | agree |

*Trivial or nearly:* `no_selection`, `kept_beside`, `from_records`, `common_source`. They are fit as remarks, not as results.
*Rational numbers:* harmless where used. The values √2/4 and √2 are treated with real weights in B2, BX, A2.
*Finite contents* carry weight in: A1 (all but `gentle_ordinary`), B1, `undo`, `stock`, KR. They don't in A2 `Triangle`, AX `both`, SW, SX, B3, C2, NR `Age`. *Microscopic linearity* is used in B3 only as "closed under sums" of what is known.

## 2. Must change
**M1. C1, answer 4, and the two table rows "at most four kinds".** The bound alone isn't enough. Two kinds, +++ and −−−, are two, obey the likeness of pairs, and have different products [Lean `free_needed`]. *Replace by:* "It does follow from P3, or from 'a pair has at most four kinds', **if each two of the three comparisons show all four combinations** [Lean `constant`, `constant_of_four`]."
**M2. B1, table row 2 and section 3, "only what opposites share is hidden".** True only for a look that turns over under "opposite". Four places on a ring, opposite = two steps on, all exchanges that respect opposites, look = "even place": then the hidden thing is exactly how a weight is divided *between* opposites [Lean `look_must_turn_over`]. *Replace by:* "With one kept relation, 'opposite', **and a look whose answer turns over for opposites**, only what opposites share is hidden. With a look that is the same for opposites it is the other way round."
**M3. B2, hypotheses of `undo`.** Add: "**the answer along 60° repeats exactly (60→60: 0)**". The "exactly ¼" rests on it; if repetition fails in a share ε, read "¼ up to ε" [proof, one line]. The "at least ½" doesn't need it.
**M4. A1, "ordinary fact: one can know it and then ask anything else as if nothing had happened".** V is the *span* of plan chances, so f·V ⊆ V says less. It doesn't provide a plan. *Replace by:* "*Ordinary fact:* the joint count 'f, and then the undisturbed plan' is a weighted sum of counts that plans do give. Alike spreads therefore agree in it. **That some plan learns f without a trace isn't claimed.**" Likewise in `erasure`'s comment "each answer can be known without spoiling anything" (AX `Joint`). The uses in `first_test` and `keepers` need only the sum, so they stand.

## 3. Should change
- **S1. SW, "Each premise is needed [Lean]".** The table leaves out *Fires*. Write: "*Fires* is no real premise: with own contents it follows from the others as soon as anything at all can occur and body 2 can be asked either question [Lean `one_must_go'`]. Half of the recoil rule is enough (both Z minus ⇒ X₁ minus) [`one_way`], and protection of the decider alone, if Fires is kept [`one_body_enough`, `lone_ok`]."
- **S2. A1, `pairs_suffice`:** "… settles one contact beside any bystanders [Lean], hence all networks by repetition [proof]".
- **S3. A2, answer 3, "average distance ≥ 2Δ/3 [Lean `least_distance`]".** Lean bounds the largest of the three distances. The average holds too, with the same proof [Lean `least_distance_average`, `MutD.lean`]. Cite that.
- **S4. NR, `AGE.md`:** the device that *made* the mixture isn't covered, since its pointer is linked with the mark. Add: "the first answer is left aside; whoever holds it has sorted the runs".
- **S5. A2, `common_source`:** keep the corrected sentence. How much it matters: no plan on one body tells {00, 11} from {01, 10}, but two bodies with the same contents do so with certainty [Lean `common_source_amplifies`].

## 4. Premises dropped or weakened
| Theorem | Change | Result [Lean] |
|---|---|---|
| SW `one_must_go` | Fires → "anything occurs"; recoil halved; protection of one body | three times still true |
| A1 `erasure` | kick may lose something | false: reading one of two bits renews the other (`wiping_protects`) |
| A1 `no_contact` | contact not one-to-one | false: copy and clear (`copying_allowed`) |
| A1 `first_test` | with `half` in one statement | true: every kick below ½ ⇒ triangle rule (`first_test_half`) |
| A2 `closed_triangle` | positive only on what can be shown | true (`closed_triangle'`): endless contents covered |
| A2 `common_source` | "best test of contents" → "best plan" | false (S5) |
| AX `least_distance` | one distance for each reading | true (S3) |
| B1 `only_opposites` | look doesn't turn over | false (M2) |
| B3 `no_switch_without_loss` | not one-to-one | false: one visible bit q_c·q_a (`loss_lets_switch`) |
| C1 `constant`, `constant_of_four` | combinations not free | false (M1) |

*Premises met together:* KR's conditions on a body hold for the square [Lean `square_is_a_body`]; `no_contact`'s for the square [Lean, A1]; SW's, each three of four, in Lean; `bench_odd`'s by CX's exact count; `odd_from_alike`'s by quantum theory on paper only.

## 5. Fit for quotation
1. (SW, SX) "If one body decides whether two others meet, if its own X then shows whether both their Z were minus, and if no record on others ever makes its Z and X both sure, then the bodies don't carry settled answers to X and Z."
2. (A1) "Take finitely many contents, settled and repeating answers, and readings that leave every content alone in more than half of the runs. If unused readings are never seen, the changes of answer obey the triangle rule, against ¼ + ¼ < ¾."
3. (A2) "If one spread is kept by all three readings, some part of the start is at least 1 + 2Δ times as dense as it; Δ is the excess over the triangle rule."
4. (AX) "Whatever the law: a plan that gives both later answers with their usual chances tells the unused readings apart, by at least the excess less the repeat error."
5. (B2) "In a finite one-to-one world with a memory that never acts back, reading, noting and repeating the contact until it returns tells the even mixtures along 0° and 60° apart: at least ½ against ¼, if 60° repeats."
6. (B3) "In two-valued matter of any number of bodies, an act that loses nothing and keeps knowledge in the form of sums is no switch."
7. (KR, AX) "Finite bodies with own contents and no ordinary part, in one-to-one contacts that keep exactly the joint counts of separate looks, only exchange parts."
8. (C1, CX) "Order-free separate acts, three contact laws, a quarter turn, X sure and a constant product for every pair and preparation give the signs the product −1."
9. (C2) "That likeness is kept selects no theory: every theory of chances is the visible side of a law on its own states."
10. (NR, BX) "Own contents of body and device allow at most 2 where quantum theory gives 17/8."
11. (NR) "There is a one-to-one law with own contents and endless ages in which two spreads of one unlinked ball with equal single chances stay alike for every plan with free looks."

## 6. What an opponent should attack first
1. "Agrees" is my reading. I compared every theorem that a report cites as a result, not every helper theorem.
2. I read the later files (KR, NR, AX, JT, CX `Weak`, SX `AgeAll`) once, without mutations except S3 and the square. FH's file was begun when I closed; it isn't covered.
3. M4 is about words. If a law admits every mixture of plans and negative weights by calculation, the difference is harmless in practice.
4. Reports were still moving. A sentence changed after my copy isn't covered.

*Files:* `Mut.lean` (core), `MutM.lean`, `MutD.lean`, `MutK.lean` (Mathlib), `axioms.lean` (lists axioms of every theorem of a module), `check.sh`, `check.log` (four runs: first all files, then later ones and one repair). CPU 323 of 500 s. One AI participant.
