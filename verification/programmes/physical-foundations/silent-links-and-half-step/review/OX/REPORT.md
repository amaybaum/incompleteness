# Opponent OX: the negative results on silent links (DA1, S3, S1, S5, S2 late pairs)

*One AI participant; wrote none of the work reviewed. Research only, nothing adopted.*

**Sought before computing.** *Proposition under attack:* a silent world with S > 2 for late asks needs loss of information (a), dead contents (b), no completely known device (c) or teams that are too small (d). *Smallest counterexample sought:* a one-to-one law, ordinary readable cells, known devices, readers everywhere, S = 4, no message. *Found:* world P below.

## 1. Answer
1. **DA1's list of four exits isn't complete.** World P uses none of them. Its link answers to the past, which a one-to-one law keeps in the state of the whole region. No act of any reader can replace the past.
2. **The Lean parts of DA1 are correct. The joining of them is not proved.** Replacing contents and a one-to-one law don't go together: what is replaced lives on somewhere, and the link may follow it.
3. **A repair exists:** each answer may read at most k cells, however far away. Then notes can lie where the link doesn't look, and the four exits are complete under stated standing conditions (section 3) [Lean for the key step; rest proof sketch].
4. **S3's veil theorem is true and not circular, but light.** It carries a one-step balance to all times. It gives no reason why the balance is there.
5. **S1 and S5 stand,** with small limits on wording.

## 2. Counterexamples
**World P, a link to the past** [finite: 12,167 plans of A's side, 61,854 of B's; Lean `past_stays`, `link_one_to_one`; silence for all groups: proof].
- *Cells:* ordinary two-valued digits. *Contacts:* not, controlled not, exchange, all allowed on all cells. Nothing is hidden except the shared even digit m of the pair, and everyone may read that too.
- *A asks:* a := m. *B asks with y, later, before ordinary news arrives:* the link undoes the present state of A's region down to her ask and finds x. It also checks in the same way that nobody met either half, or a copy of m, before its ask. If so, it adds x·y to B's half. Then B reads his half as usual.
- *Result:* a + b = x·y always, so S = 4, every run counted. It is one-to-one; every difference between contents can be read; known devices are everywhere; teams of any size may act at any place.
- *Why silent:* before the ask nobody holds m outside A's news. B holds an even digit before and after. A's side isn't touched. Whoever reads m early finds S = 2 there. "Read, copy, undo" restores the half but not the past, so sealing it again doesn't help.
- *Which step of DA1 fails:* T1 is right: the digit c is x, and its chance moves by 1. But c isn't near B, and no act of replacement moves a correlation. "B's answer is a function of what was left and of the new contents" is false.
- *Written in by me:* the link, the even fresh digits (S5's budget holds here too), and a reach that grows with the age of the pair. It isn't quantum. The plans of the readers count as part of the state.
- *My first version was wrong:* it wrote the answer but left m in the half. A later look was a message. The control is kept in `check.py`.

**World R, rewritten records** [Lean `rewrite_silent`; finite, 144 plans]. b = m. At B's ask the link replaces the state of A's whole region by the one that would have followed from the answer m + x·y. All copies of a change together. The start is even, so all chances of what A's side sees are the same, and S = 4 when the notes meet. *Unstated hypothesis in T1 to T4:* records of a that exist at the tick between the asks stay as they are. Models without single definite records before the notes meet escape in the same way [memory: Deutsch and Hayden; Brassard and Raymond-Robichaud].

**One space dimension.** DA1 says that one cell, on A's first news, "stays undecided". It is a real escape: a change there is noticed nowhere beyond its own news [finite; proof]. So a link that reads x in this cell keeps S = 4 if asking spends the half for good. A one-to-one contact with one reused device could undo the spending, so this world is weaker than P. Lattice news in two dimensions stays open.

## 3. The form that stands
**Two facts about one-to-one laws.**
- `reset_tells` [Lean, U]. If all but the half ends at one fixed content whatever x was, the half alone shows x. So "one-to-one + known contents everywhere outside the half" already gives the message; S plays no part. For a silent world this premise of DA1 can't be met literally.
- *T4's note trick* [proof]. In version j the notes hold fixed values, but the plan "version j" stands somewhere. In those runs j is the note. `notes` assumes silently that B's answer doesn't depend on j. World P violates exactly this.

**Repair** [Lean `bounded_reading`]. If an answer reads at most k cells and the half has |H| contents, then with a known pattern on at most |H|·k cells per question the answer depends on the half only, wherever notes and plans stand.
**Proposed statement** [proof sketch from T1, T3, L1, L2 and this]. *Let the law be one-to-one, with at most k cells read per answer. Let round ordinary news and two or more dimensions be given, and pairs far and late enough for the exchanges. If any content can be exchanged with a known one, contacts with known devices are as in L1, and readers can stand at all places that matter, then late pairs have S ≤ 2 or some group gets a message.*
**Standing conditions that must be listed:** (i) every run has definite answers, and old records stay; (ii) settings, and the choice between replacing, reading and asking, don't depend on hidden contents; (iii) all runs are counted; (iv) silence for *all* groups, including those who hold both records. Silence of each single answer isn't enough; (v) steady chances over the runs compared; (vi) finitely many places N for the N² estimate. With infinitely many places some holder still sees a change, but no size is given.
A world that depends on the history escapes, if the look-back has no bound (P). One that depends on the run number doesn't escape by that alone; steady chances can be had by comparing versions run by run.

## 4. DA1 in detail
- **L1 `read_all`** stands. It excludes law-given complementarity for finitely many contents, *exactly* known devices and unlimited time. It says nothing about a digit that isn't in the half.
- **(a) = (b)** is too strong. Merging dead differences can give a law that is still one-to-one (an inert dead digit). Correct: "if S > 2 survives, the merged law loses information or leaves the theorem by another exit". Conversely, a law with loss becomes one-to-one with dead waste only if blank cells are supplied for ever.
- **Numbers.** 0.414, 54 and 860·N² runs are right. 0.128 bit holds for even settings only; with settings 9 to 1 it is 0.046 bit.
- **Geometry** in two and three dimensions with round news: proof correct; the margin is (s/t)(|b| − t) > 0.
- **Quantum case: the conclusion is wrong.** "Unitary evolution is one-to-one, so the exits left are (b) or (c)" mixes two laws. The state evolves one-to-one; the completing hidden law needn't. S4's world loses information, since a question writes over the old direction, exit (a). It also has unread digits, (b). Bohm's theory fits (c). Exits (e) and (f) of section 6 are open too.

## 5. S3
- *Is the veil theorem circular?* The hypothesis is about one step from each visible state, the conclusion about all histories. That is an induction, not an identity. If c holds the full history, some table u always exists and the statement is empty. All content then sits in `Alike`, the silence of one step. A veil doesn't mean ignorance: complete knowledge is a veil as well.
- *Unstated:* visible acts may not change u (`control` needs u(G c) = u(c)); and what counts as visible is chosen by us.
- *Added over known work:* Valentini 2002 has silence in balance, "if and only if" up to special cases, for one run per member. Dürr, Goldstein and Zanghì 1992 have the lasting part: records elsewhere never say more than |ψ|². New here are the finite form for any map, groups with decisions, equipment and logs, the budget of supply, and Lean. The idea isn't new.
- *Finite one-to-one world: no chance events.* Correct for one table u, valid from *every* visible state at *all* times. A table that changes with a visible clock is covered. **"Worlds whose readers lose records *and* whose table changes" must read "*or*".** Example [finite]: a ring of 7 digits seen through a window of 3. Its start is even, its table never changes, and the next digit is a fair chance event for ever. *Strength:* it forbids only "for ever". N hidden digits allow N chance events, so long returns are no obstacle in practice.

## 6. Table
| Claim | Verdict | Wording |
|---|---|---|
| DA1 T1, T2, T5, L1, L2, L4 | stand | add conditions (i) to (iii) |
| DA1 T3 | stands | "for finitely many places, if after the last act the answer draws only on M and new contents" |
| DA1 T4 | narrowed | add "and B's answer doesn't depend on which version is played" |
| DA1 answer 1, "anybody near B" | narrowed | "anybody who holds the contents that fix c; these needn't be near B" |
| DA1 answer 3 | **false** (P) | the statement in section 3, with bounded reading |
| DA1 answer 4, four exits | **false as a complete list** | add "(e) the answer draws on a number of cells without bound, such as the whole past; (f) old records aren't lasting or definite". In one dimension add "(g) x rides on A's first news" |
| DA1 section 5, final theorem | true but empty | its premise already makes the half show x |
| DA1 L5, (a) = (b) | narrowed | section 4 |
| DA1 0.128 bit | narrowed | "for even settings" |
| DA1 quantum row | conclusion **false** | "quantum theory's B half shows no c; which exit a completion uses is open: (a), (b), (c) and others occur" |
| S2 `late_pairs` | stands | in a one-to-one law W can't be reset to one fixed content; use bounded reading |
| S3 span, bound, reached, even blocks | stand | 2, 4, 10/3, 4, 18/5 recounted by my own method |
| S3 veil theorem | stands, credit needed | "a one-step balance lasts and holds under records; form known since 1992 and 2002" |
| S3 price | stands, narrowed | "one table for every visible state at all times; readers who forget, or a changing table, aren't covered" |
| S1 T1 to T5 | stand | the exact line held in 80 random cases [numerical]. Always write "with comparisons right for each question and answer of A, and independent pairs" beside min(S₁,S₂) ≤ 2 |
| S5 budget, majority method | stand | sharp for one digit. "Silence fails" may mean a change in rare histories only |
| S5 cut and partner | narrowed | theorems 8 to 10 stand; "the partner is written in cells, and touching one is a message" fails if the past fixes the partner (P). Say "if one act can change who is linked" |

**Lean replay:** OneDigit, Law, Span, Info, Late, Exclude, Budget, Recipes: no errors, standard axioms. Veil and World: read, not replayed (compiled by the coordinator). All four `check.py` end as expected. No statement is wrong; the errors are in the prose that joins them.

## 7. What is truly established about "why observers can't prepare what would expose the influence"
No reason has been derived. What is established is a list of prices. If inhabitants could know the few contents that decide an answer, S > 2 would give them a message. So a silent world must fail this somewhere: by loss, dead contents, no exactly known devices, small teams, links that read without bound, or records that aren't lasting. It also needs an uninformed, balanced supply of digits, spent at 0.414 bit per run at 2.83. Given such a law and such a start, no plan of the readers, however clever, reaches the exposing preparation. That part is derived. But law and start were chosen by the authors in every example. Determinism, finitely many values, one-to-one laws and silence don't force any one of these ways, and none singles out the quantum value. World P adds that the obstacle needn't be a forbidden contact or an unreadable cell: it can be that nobody can change the past.

## 8. Strongest objection to this review
P's link must work out a whole region's past in one tick. Anyone who demands a bounded number of cells per answer removes it, and then DA1's list is probably complete; my proof of that is a sketch, and it needs time and room for the exchanges. World P was tested as contacts plus a link rule, not coded as one cell law.

**Files.** `Exits.lean` (5 statements), `check.py` (2 s), `check.log`, `lean.log`, `py.log`.
