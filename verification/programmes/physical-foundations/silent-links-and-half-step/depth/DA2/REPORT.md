# DA2: one kind of carrier, one kind of contact

*Research record by one AI participant; reviewed in [`review/OL`](../../review/OL/REPORT.md), whose corrections are entered in the text by the coordinating session. Nothing adopted.* Tags as in the common brief.

**Fixed before computing.** *P:* there is one kind of carrier and one contact such that, for every pattern of contacts chosen by records, the fine digits stay even given everything outside, two pairs have S > 2, and nothing signals. *Opposite Q:* some pattern of carriers known to somebody signals. *Smallest example:* two carriers on each side, one contact on each side. *Counterexample sought:* a carrier whose next digit its holder knows (used again, blanked, undone). *Stop:* P for all patterns, or one signal.

## 1. Answer
1. **The special supply can go.** Law L (section 2) has one kind of carrier and one deterministic contact. The same carriers are device, tested half, source and supply. Two independent pairs both have S = 9/4, with every run counted, and no pattern of contacts carries a message [Lean for the whole law with its fine digits and for every finite plan of the whole world, `review/OL/Bridge.lean`: carriers that change sides, third parties and decisions by all kinds of records included].
2. **"Nobody has met this digit" is a consequence there, not a clause.** All carriers, those of the readers included, start in the even law of their fine digits. The contact keeps this law. So whatever has been noted, all unused digits of all carriers are still even. No recipe for preparing a known unused digit exists, because every recipe is a pattern of this contact.
   *This secrecy isn't what makes L silent.* The same is true of laws that signal (`exact` in `review/OL`). The silence comes from the chosen law of chances, whose far contacts exchange, together with contacts that show only the result and decisions that read only records.
3. **The start law is an assumption.** It is one law for all matter, not a rule for investigators. It can be weakened to any start with a density; the signal then dies out with use.
4. **The compartment stays, and it is written in.** Each carrier has three layers: link, record, fine digits. The one contact shows only its result. If a law also lets used digits be read, used again, laid back or undone, 3/4 of the runs betray the far act (section 4). The dynamics protects the digits; nothing here explains why the dynamics should have this form.
5. **Known devices don't signal by themselves.** In L every link and record may be known, blanks included. The weakest dangerous premise is exact: *the holder can bring two carriers together whose deciding digit isn't even, given his notes.* The signal then equals the distance from even.
6. **Finite contents don't suffice** for a closed stock of carriers that is used again and again. Depth without end, or fresh carriers without end, is needed.
7. **The quantum value is still written in**, as one whole number x. With x = 3, L is a piece of quantum theory; with x = 4 the same law has S = 3 and is just as silent.

## 2. Law L
**Carrier:** a link (name of the partner and a relation g, one of the 12 symmetries of a regular hexagon); the last record (0 to 3); an endless string of digits 0 to 3. Every carrier is always linked with exactly one other. There is nothing else.
**The contact,** i on the left, j on the right. D = sum of the two upper digits (mod 4). Both strings move up by one.
- *Not linked with each other:* the result is v = D.
- *Linked with each other by g:* v is read from a table by g and D. The chance of v is q(h_v⁻¹g). A turn by 0, 60, 120, 180, 240, 300 degrees has q = (4, x, 4−x, 0, 4−x, x)/4, a flip has q = 0. The relations h_v are 60°, 240° and two flips.
- Then both records are v, i and j are linked by h_v, and **their old partners are linked with each other by the composed relation, in the same tick, at any distance.**

**Who meets next** may depend in any way on the records of the side concerned. This covers decisions, cooperation, old notes and used equipment.
**A Bell run** needs no device. A holds a₁, a₂ and B holds b₁, b₂; a₁–b₁ are linked by 60°, a₂–b₂ by 0°. Each side lets its two carriers meet. *The setting is which of the two stands on the left.* Each half tests the other.
**Start law:** all digits of all carriers even and independent; links and records arbitrary and possibly known.

## 3. Theorems
1. **`even_given_all`, `strings_even`** [Lean, U over plans]. If one contact carries the law μ of all fine contents to (even digit) × μ, then after *every* plan with decisions, given all notes, the fine contents have the law μ. L has this property, *even if all used digits are counted as notes*. This is the finite-digit counterpart of absolute uncertainty (Dürr, Goldstein, Zanghì) [reading].
2. **`put_comm`, `ch_comm`** [Lean, U]. For any group of relations and any q with q(g⁻¹) = q(g) and q(ab) = q(ba), two contacts without a common carrier may be exchanged: same final links, same joint chances. So simultaneous contacts need no order for chances and links. For given digits the *results* can differ between the two orders (12 of 16 digit pairs), so a deterministic law needs a hidden order.
3. **`no_message`, `world_silent`** [Lean, U]. If also Σ_v q(h_v⁻¹g) = 1 and the unlinked results are even: for two sets of carriers without a common member, the chances of B's notes don't depend on A's plan, in any order, from any start links. A third reader belongs to either set. The step from S4 (`silent`) is reused. *Link between 1 and 3* [proof; finite: 240 runs of random plans, all starts counted]: even D gives exactly the chances q (`tab_right`).
4. **`S_quantum` = 9/4, `S_twin` = 3** [Lean]. For two pairs in the same run, whatever is asked of the other pair [finite; also from 3]. Crossed partners: 9/4 for half of the middle results, 2 for the others, so 17/8 with every run counted [finite].
5. **`known_digit_signals`** [Lean, C for L's contact; signal formula: proof, finite 30 laws]. Let B's two carriers have links with relation 0 to A's two, and let π be the law of D given B's notes. If A does nothing, B's result has the law π. If A lets hers meet, it is even. *So the signal is exactly the distance between π and the even law, if A's own deciding digit is even for B and the needed relation can be made.* Without these premises an uneven D needn't signal: with x = 3, all digits 0 and known, and odd turns as links, every result is 0 for ever (S = 2 there; `review/OL`). One fresh partner is enough to make D even; both must be known for a signal.
6. **`blank_is_known`** [Lean, U]. If a one-to-one local act brings two different records to the same blank value, its hidden parts afterwards never agree. Whoever kept a note knows something about them. So in a one-to-one law every blanking stores a known secret in matter; silence requires that it never comes up again. L overwrites records and so loses information. **A one-to-one version** lays the old record, link and used digit on a "past" part of the string, which no contact brings back [finite, 2,000 cases]. It is as silent as L. This refutes "one-to-one + blanking + S > 2 signals".
7. **Finite contents.** *What is shown is this:* finite contents can't keep both S > 2 after every history and silence for more than log₂(number of starts) runs [Lean `budget`, `lines/S5`]. The stronger form below assumes that the holder can make the needed relation, which can fail (`review/OL`). [proof under that premise; counting step in S4 `fresh_needs_starts`; compare S5 `budget`]. Change L only so that the fine part has finitely many contents, with any deterministic use. Take N carriers with C contents each. n contacts with even results need Cᴺ ≥ 4ⁿ. So after at most N·log₄C contacts, some next result isn't even given the notes. The holder then links these two carriers to A by contacts of *other* carriers, repeated until the relation fits, and theorem 5 gives the signal. (More notes only sharpen what he knows.) He needs full notes, the known law, and outside carriers for routing.

## 4. Mechanisms
| Contact rule for the digits | Silent for every pattern? | Who breaks it, and how he gets the preparation | Verdict |
|---|---|---|---|
| both strings move up (L) | yes | nobody within the law | **stands** |
| only the right string moves up | yes from the even start | see section 5 for other starts | stands, fragile |
| digits stay (finite content) | no | B: b₁ meets b₂, note; b₂ meets x, x meets y; now b₁, b₂ hang on A and their sum is noted | signal 3/4 [finite] |
| blanking lays the old record on the string | no | the same steps; both next digits are old records | signal 3/4 [finite] |
| past part, one-to-one | yes | nobody | stands |
| past part and the reverse contact offered | no | meet, note, undo, meet again | about 3/4 [sampled]; exact by theorem 5 |
| used digit D readable beside the result | no | result = D for certain without A, in 1/4 of the runs with A | 3/4 [finite] |
| a reader sees with whom a carrier is linked | no | after A's act b₁ and b₂ are linked with each other | certain [proof] |
| fresh supply only in unused carriers, which are then spent (S1's M1) | yes | nobody | silent, but needs endless new carriers |

*Compare:* S5's six written-in features shrink. No marks for spent matter, no dust that must not be shielded, no single use. What remains: endless depth, one-way use, a result that shows no more than v, names of partners.

## 5. Start off the even law
- **Density on the whole world between 1−ε and 1+ε** ([Lean `near_even`] for the upper factor; rest proof). Every chance stays within these factors for ever, for every plan. The signal never exceeds ε. It can't grow.
- **Any start with a density f** [proof]. When every carrier in play has used n digits, all later signals are at most ‖f − E(f | used digits)‖₁, which tends to 0. For a smooth density each use divides a single carrier's bias by about 4, the signal by about 16: 2.0e-2, 1.2e-3, 7.6e-5, 4.8e-6 [numerical]. *So the law brings such a world to the even law by itself.*
- **Every digit biased by 0.1, for ever** (such a start has no density). In L the signal stays at 0.013. If only the right string moves up, it *grows*: 0.013, 0.21, 0.59, 0.75 after 0, 20, 100, 400 noted contacts per carrier [numerical]. The holder learns the digit that is kept. So the question whether a start off equilibrium decays (Valentini) [memory] has no general answer; it depends on whether a contact uses up both digits.
- **Known strings:** a signal in general, not always (theorem 5). Computable ones can be learnt. This agrees with Bendersky and others.

## 6. Derived or imposed?
| Item | Status |
|---|---|
| Unused digits even for every reader, whatever he builds | **derived** from contact + start law; it doesn't by itself give silence |
| Preparing a carrier with a known unused digit | **impossible within the law**, derived |
| Start with a density | assumption about the world, not about readers. Much weaker than the exact even law, but it takes the even measure as the measure of size, and that is a choice |
| Contact carries the even law to itself; results even | chosen. By theorem 5 evenness of D is also necessary for silence |
| Decisions depend on records only; nothing reads links, used digits or depth | **chosen property of the law**. Any exception signals |
| Endless string, one-way use | chosen; an endless supply is forced by theorem 7 |
| Hexagon relations, class function q | chosen. x = 3: chance = cos² of half the angle, **quantum theory in disguise** |
| Partner's name in the link, composition along a chain in one tick | taken over from S4; costs named there and in S5 |

**x = 3** [numerical, 300 random histories of 5 contacts on 6 carriers, error 1e-15]: links are fully linked pairs of two-level systems, turned by g, and the contact is the test for four such states. In general this is the usual exchange of links [proof]. x = 4 can't be quantum, since 3 > 2.83. x ≤ 2 gives S ≤ 2 in this run for x = 2 [Lean `S_two`] and for 0, 1 [finite]. So x = 3 is the only quantum one of the two values with S > 2, but nothing in silence, evenness or one-kindness selects it.

## 7. Strongest objection to my own result
The hidden column hasn't vanished. It now sits inside every carrier. That devices, supply and halves are alike makes the secrecy a theorem about *all* devices, but only because the single contact was chosen to show v and nothing more. A sceptic will say: a law with one door has no second door. I agree. Second, L is contacts between named carriers, not a lattice rule with motion; how "who meets whom" follows from records isn't coded. Third, notes are single records that the next contact overwrites; the theorems allow perfect memory, but I built no reader. Fourth, S = 9/4 is far below 2.83.

## 8. Smallest missing property
*Every act by which matter shows anything uses up the digits that decided it, for good, and shows nothing else about them.* L obeys this. A reason why a law should obey it is missing. Theorem 5 gives only: otherwise far influence would be visible.

## 9. Recommendation for depth
**Proposition to decide:** *Take the class of L with any rule for the digits (any deterministic step on two strings), and add one more contact that copies a record to a blank carrier. Is silence for all patterns equivalent to "the even law is carried to itself, given all records"?* Smallest case: strings of depth two that are refilled from one side. **Stop** at a silent rule that violates it, or at a proof. Second: find a condition that separates x = 3 from x = 4. Candidate to test: a carrier may be exchanged for a composite of three.

**Files.** `Depth.lean` (5 s), `Links.lean` (about 80 s): Mathlib, no `sorry`, standard axioms. `law.py`, `micro.py` (the law, all starts counted exactly), `check.py` (about 5 s, "all as expected").
