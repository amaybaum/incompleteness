# AX: attack on line A (A2, then A1)

**Words** as in the protocol. *Excess* Δ: how far the chances of change break the triangle rule (0.2071 for 0°, 45°, 90°; ¼ for 0°, 60°, 120°). *Distance*: largest difference in the chance of any set of contents. *Keeper*: keeps every device and may reuse it. *Twins*: contents nobody tells apart. *V*: all numbers that admitted plans can show. *Ordinary fact*: can be known without spoiling any later count.

## Answer
1. **The core stands.** I rebuilt the key numbers with my own programs; all agree. No Lean file is wrong or empty in the finite case.
2. **One line of A2 is false, and it matters for line B:** "copies with one common source: no gain". Two bodies with the *same* hidden contents show everything that six arcs hide (½ against ¼).
3. **One conclusion of A1 is false:** that real quantum theory is excluded by "likeness is a congruence". It passes.
4. **The ½ of A1 is right only for devices that never err.** With errors of 1 in 100, kicks of 2 in 100 can protect a settled question [finite]. What survives errors is the price: an average kick of at least Δ − error.
5. **The keepers' theorem isn't independent of Moore's.** For sharp laws it follows from Theorem 8 of 1956 plus "one-to-one". A1's `one_plan` is the stronger form. New is only the case of answers by chance [Lean `keepers`].
6. **The four undo arguments are one**, with much weaker premises: one plan that gives both answers with their usual chances [Lean `both`]. All premises can be counted from inside.

## A2: must change
| Place | Reason | Replacement |
|---|---|---|
| A6, row "copies with one common source: no gain" | `common_source` compares with *every* function of the contents, so it bounds by the hidden **distance**, not by D. In six arcs D for one body is 0, but for two bodies with the same arc, one read along 60° and one along 120°, it is ¼, the whole hidden distance [finite] | "Copies that share one hidden content: never more than the hidden distance [Lean]. But they can show all of it: ¼ instead of 0 in six arcs. Whoever can make two bodies with equal hidden contents breaks the likeness." Also drop "a common source looks the same from inside": joint counts of the copies show it |
| `closed_triangle`, "contents may be endless" | Positivity is asked for averages of **all** functions. Then only finitely many single contents can have any weight [Lean `positive_on_all`]. Endless spreads aren't covered | Use `keepers` in my `Joint.lean`: positivity on V only |
| Answer 4 and "Only twins": "contents may be endless if the accessible numbers are finitely many" | By A2's own theorem, finitely many numbers then mean finitely many classes of twins. It is a finite automaton again. The premise isn't natural for continuous matter or an endless supply of devices | "… if they fall into finitely many classes of twins. That is what the premise amounts to" |
| "There is no genuine likeness; the state space is a simplex" | Protocol amendment: true only if every spread over the classes can be prepared (toy bit) | add "if every spread can be prepared" |
| "r doubles … the note's two values equally likely in balance" | Not enough. Even but linked to the body: 2 and 1.7071 instead of 3 and 2.8284 [finite; numerical]. Needed: in the balance the note is independent of each single answer | "… if in the balance the note is independent of the body's answers" |
| "The start may fill at most 1/√2 of the balance" | Only for a start that is even on its part. The six-arc spread (¼, ⅛, ⅛, ¼, ⅛, ⅛) has factor 3/2 and leaves no part empty | "some part of the start is at least √2 times as dense as the balance" |

## A2: should change
- **Three readings bound the distance better** [Lean `least_distance`, `start_distance`]: any kept balance is at distance at least **2Δ/3** from the whole start (not Δ/2), less a third of the three repeat errors. Six arcs reach it exactly: 1/6. This is an average and bounds the free energy needed, which the largest factor doesn't.
- **What the factor means.** Order must be *there*; nothing shows that it is *used up*. An ordinary bit with a repeatable answer and a yes/no note already needs 2. The quantum part is the further √2. Quantum theory with a half-and-half body and one blank spin as note needs a *visible* factor of only 2. So a hidden world whose balance looks like that one must hold extra order that doesn't show [proof]. **Pilot waves meet the bound:** the order sits in the wave. "Equilibrium" there means even *given the wave*; against a balance over waves and places the start is far off [proof].
- **Unnamed premise:** the act is chosen from outside. If the choice is part of the contents and linked to the rest in the balance, each choice has its own balance and `least_order` says nothing.
- **"No chance in the law" is too strong.** Answers may come by chance; only the *movement* must be definite [Lean `keepers`; 600 random worlds]. The die of A2's example moves the label; that is why it escapes.
- **`no_erasure` is one line of algebra:** a one-to-one linear map of a finite-dimensional space into itself is onto. It does say more than "the law is one-to-one": the inverse lies among the numbers inhabitants can show, without an undoing act. Say both.
- **"Quantum theory passes"** has no tag. True for finitely many levels with unitary acts on everything that remains, unread: 60 waves of two spins, 16 numbers, still 16 after the contact, 55 with products [finite]. Not shown for endless levels.
- **Attack point 2** ("pilot waves escape by endless numbers") isn't the reason: B2's finite pilot wave has 10,368 contents. It escapes because noting kicks.
- `trine` is the remark that 3 is odd. Tag the sentence [proof].
- "Five is open" is settled for answers that are read off: no set of four or five answer patterns works, exactly one of six [finite; B2 has it too]. For answers by chance it stays open.
- The fourth way out, an endless row, lacks the *undoing act*, not an exact law. Say so; it joins A2 to LIT, section 1.

## A2: confirmed
`one_body`, `one_body_kept`: the only hidden premise is the named one (contents complete, later devices fresh or counted in). `order_stays`, `least_order`: read as worded. `products`, `only_twins`, `copies`: as worded (finitely many kinds of answer per act). Six arcs, distances, same-matter world (576 ends; leftover ¼; reader 1 against ⅝), factors for 3, 4, 5 directions: rebuilt.

## A1: must change
| Place | Reason | Replacement |
|---|---|---|
| Section 2, row "complex rather than real: that likeness is a congruence. Real quantum theory fails it" | `congruence_iff` speaks of **own** contents, that is, of unlinked pairs. On every unlinked pair of real waves YY is 0: joint counts 9, separate answers 9 [finite]. Equal real density matrices stay alike beside every independent helper. The difference between real and complex shows only on linked contents, which the theorem leaves out | "Likeness as a congruence doesn't decide between real and complex. Local tomography for *linked* contents does" |
| Answer 4, "a congruence exactly if tables … tell everything" | True for helpers of **every content**, even those nobody can prepare. For helpers inhabitants can have, only one direction holds: reciprocal matter keeps likeness with 10 counts against 9 | add "beside helpers of every content, unlinked". It is local tomography restricted to unlinked pairs, so weaker than the usual axiom |
| Answer 1, "small hidden disturbances can't protect a question whose answer is settled" | Fails with the least error. World of four contents, errors at most 1/100, kicks at most 2/101: genuine likeness, question protected [finite]. The protection is then small too | add "if devices never err". For errors give the price: Δ ≤ average kick + error (B2 `price`, with the error added [proof]) |
| Answer 5, "bodies whose classes form a square …" | Needs **one content per class**. With two twins at each corner there are contacts that write the partner's corner into a twin. Nobody sees it, but it is a contact [finite, with A1's own count] | "… with one content for each corner, both bodies of one kind" |

## A1: should change
- **`erasure` proves more** [Lean `erasure_seen`]. It is enough that the kick is one-to-one *on V*. So a protected question must make a difference unseen that could be **seen** before. That can be tested inside. And the answer may err, as long as the error isn't tied to the kick. The dropped clause is therefore "error tied to the kick", not "settled answers".
- **Is ½ the best number?** For the square, yes. In square, six arcs and cube with errors up to e, contents can stay in at most ½ + e of the runs at the values tried [numerical]. For quantum chances more follows: if after a reading the counts depend on its answer alone, a content "yes along q, no along m" moves in at least cos²(θ/2) of its runs: ¾ for 60°, 0.854 for 45°, nearer to 1 for closer directions [proof]. The eight-content world has 15/16. Strengthen the headline with this.
- ½ speaks of "some content". Restrict the contents to those reachable from the fair body, or the one that moves may never occur.
- **`like_devices` with unknown equal contents:** the record is "a, coded by s". To read it one needs one more like device as key, and s must show in the pointer. Say so.
- The eight-content world was checked for one body without partner. "Survives every helper and composition" is shown for the square reader only.
- `no_contact` doesn't say that the two turns keep V. They do, in one line.
- Credit: `one_plan` is Moore's Theorem 8 in general form.

## A1: confirmed
`survives_iff`, `half`, `gentle_ordinary`, `first_test`, `undo`, `undo_no_merge`, `one_plan`, `pairs_suffice`, `no_contact` say what the text says, apart from the points above. Quantum theory passes `undo` (its record isn't ordinary while undoing is possible) and `erasure` (answers not settled by the waves). Eight contents: 5/16, ¼, ¼, ¾ rebuilt; any other table works as well, so the first test selects nothing.

## One joint statement for "note, undo, ask again"
| Version | Needs | Gives | Weak side |
|---|---|---|---|
| A2 `closed_triangle` | finite up to twins, movement definite and onto, passive notes, likeness in **all** plans | triangle rule; first device may be lost | no number in Lean; endless spreads missing |
| B1 `undo_kills` | finite body and device, *fresh* device each time, body home (also nearly), passive notes; not one-to-one | full likeness collapses to lumping | no linked devices |
| B2 `undo` | finite, one-to-one, clean copy, same pair meets again; device linked or not | one explicit plan, ½ against ¼ | answers must repeat exactly |
| A1 `undo` | contact **and its reverse** admitted, ordinary record; links, blurred devices, chance at the start | every fact so read is ordinary | says nothing about when the reverse exists |

They don't contradict each other. The apparent clash, "no chance" in A2 against chance allowed in A1 and B1, is A2's overstatement. Strongest in algebra: A1. Strongest as an experiment: B2. Each only supplies a way to the same thing:

> **Theorem** [Lean `both`, `both_price`]. Take runs that start with an unused answer to q, and runs that start with an unused answer to m. In both, carry out one and the same plan that gives two answers, m′ and k′. If the plan finds the two kinds of runs alike in how often m′ ≠ k′, up to η, then
> P(q ≠ k′) ≤ P(q ≠ m′) + P(m ≠ m′) + P(m ≠ k′) + η.
> So with quantum chances for all four, the plan tells the two kinds apart by at least Δ − ε, where ε is the repeat error of m. If it finds them alike, its four counts miss the usual chances by at least Δ − ε − η in total.

No premise on contents, size, law, devices or reversibility. *All six counts can be made inside.* When does such a plan exist? (a) The answer is noted and the body comes home: by return (A2, B2), by the reverse act (A1, B1), by like devices (A1). (b) Two bodies with equal hidden contents exist. (c) The kick is small (B2 `price`). Quantum theory obeys the theorem and nearly reaches the bound: the sharp middle reading misses by 0.25, the best weak one by 0.214, against 0.207 [numerical]. I know no weaker premises. The idea is close to Leggett and Garg's inequality of 1985 [memory]; I claim nothing new.

*Meaning for the round:* "alike for keepers with quantum chances" holds exactly as long as **no** plan gives both answers unspoilt. A law must forbid (a), (b) and (c) together. Clones of hidden contents are as dangerous as clean notes.

## The protocol's points, for the joint statement
*Outside:* the spreads after q and after m differ. *Inside:* six counts. *Step:* Lean. *Supplied:* the plan. *Better equipment:* only makes such a plan easier. *Origins:* in the law: unresolved; hidden from inhabitants: falls wherever (a), (b) or (c) is available; made by the contact: unresolved. *Kind of likeness:* consequence of the available acts.

## Against my first account; what to attack in mine
Held: only a few premises matter; the whole start is off balance; undoing is the point. Not foreseen: clones as an attack, and that errors break the ½ at once.
1. My four-content world supplies its second question. Is there one in which *all* kicks are small, errors are small, and the first test is passed? By the price the average kick is at least about ¼, so "small" can only mean between ¼ and ½. **Open.**
2. ½ + e is tested for three worlds and few values of e only.
3. cos²(θ/2) needs "later counts depend on the answer alone" for each single content.
4. The remark on extra hidden order assumes that the hidden balance looks like the evenly mixed quantum state.

*Files:* `own.py`, `second.py`, `Joint.lean`, `Distance.lean` (its first part is A2's, unchanged), `check.sh`, `check.log`. CPU 35 s of 400. Author and opponents are instances of one AI system.
