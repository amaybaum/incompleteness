# DA1: when must a silent link be usable by somebody?

**Superseded as a joined statement by [`../DA1c`](../DA1c/REPORT.md)** after the review [`../../review/OX`](../../review/OX/REPORT.md): the list of four exits isn't complete, and answer 3 is false as stated. The Lean parts stand.

**Fixed before computing.** *Proposition:* if every inhabited place can exchange cells, late pairs have S ≤ 2 or somebody signals. *Smallest example sought:* one rule for all cells with exchange of everything, tested on a six-cell laboratory. *Smallest counterexample sought:* the same rule with S = 4 and silence. **The counterexample was found; the proposition is false as it stands.** The corrected one is in section 3.

## 1. Answer
1. **What has to be hidden is one digit per use, not a kind of matter.** Call c the digit "would B's two possible answers differ?" After A's question everything else may be replaced and read. S − 2 is at most twice the change that A's question makes in the chance of c [Lean]. At 2.83 this chance must move by at least 0.414. Even a very bad reading of c, by anybody near B, is then a message.
2. **Exchange alone doesn't kill silent links.** World A has one rule for all cells, any content can be swapped with any other, and S = 4 at every delay tested, silently. B's question *destroys* the digit c. No unreachable matter is needed there.
3. **In a one-to-one law the digit can't be destroyed.** If devices with completely known contents exist and no difference between contents is "dead" (without effect on any experiment, ever), then S ≤ 2 for late pairs, or somebody signals [Lean for the parts, proof for the joining].
4. **Verdict.** "Nobody can use the link" can't be derived from "hidden means elsewhere". At least one of four premises must be there: **(a)** the law loses information; **(b)** some contents are dead for everybody; **(c)** no device's contents are ever completely known to anyone; **(d)** no team is large, quick or lasting enough. Each can be a property of the law, but none follows from determinism, finitely many values or silence.

## 2. The theorem for late pairs
A asks (setting x, answer a) at tick 0 and place 0. B asks at tick t > 0, at distance more than t, so no ordinary news arrives. At a tick s between the asks, let K be all contents B's answer can draw on. World versions: version 0 is untouched; version i + 1 has one more local act than version i.

**T1 `one_digit`, `late`** [Lean, U]. *Hypotheses:* (i) each of N separate acts changes each correlation of the records of a and b by at most η_i; (ii) after the last act B's answer to y is a function of K. *Nothing* is assumed about what the new contents are, who knows them, or how the law works. *Then*
S ≤ 2 + 4 Σ η_i + 2·[P(c = 1 | x = 1) − P(c = 1 | x = 0)].
A note that is 1 with chance u + κc moves by at least κ(S − 2 − 4 Σ η_i)/2 with A's setting.
**T2 `fresh`** [Lean, U]. K splits into M (left in place) and new contents. The new contents may depend on x and a only through M. They may be unknown, uneven, and linked to M or to each other. If M's law shows x by at most ε, then S ≤ 2 + 4 Σ η_i + ε. Reading M may destroy it: the reading is done in other runs.
**T3 `some_step`** [Lean, U]. *Protocol.* Agree on an order of the N places. In version i holders 1 to i replace their cells. If M shows nothing, some single holder i moves a correlation by at least (S − 2)/(4N). He sends 0 or 1 by replacing or not. About 860·N² runs give 1 % error at S = 2.83; a clean reading of c needs about 54 [proof, Hoeffding].
**T4 `notes`** [Lean, U]. *A gap in the older statement:* A's own notes of x and a can't be replaced, since the records are needed, and B's answer could draw on them. *Repair:* keep four note cells, one for each possible note r. In version j only cell j holds the true note, the others hold their fixed values. In runs with r = j all four cells hold their fixed values. So B's answer can't use the notes, at a price of 8η.
**T5 `known`** [Lean, U]. *Any timing, also the same tick.* If before both asks everything has been read or set to **known** contents, S − 2 is at most the sum of the four changes that holders of these notes see.

**How much survives when part of the contents is out of everybody's reach?** All of it. One such digit per use is enough for S = 4. Two different amounts are needed [proof; Fano's inequality]:

| S | change of c's chance | link of the hidden contents to x, per use | fresh even digits per use (from S5) |
|---|---|---|---|
| 2.1 | 0.05 | 0.002 bit | 0.05 bit |
| 2.83 | 0.414 | 0.128 bit | 0.414 bit |
| 4 | 1 | 1 bit | 1 bit |

Both bounds in the middle columns are reached. *Only B's half unreadable:* then every S up to 4 is possible, and A's question *must* change the hidden contents of B's half (or of the cells near the path to it). The half needs at least four live contents, one for each pair of possible answers [finite].
**Noise and part readings.** Several readings in separate runs count together. The theorem fails only if *all* of them leave c's chance undetermined. Noise costs only runs.
**A store spread over many cells** (S2's code). If it is linked to nothing left in place, a team that can swap half of its cells between two pairs in one tick is enough. One pair was asked x = 0, the other x = 1. The mixed contents look alike from both sides, so the law can't tell which half is true [proof]. Smaller teams can fail.

## 3. Geometry and time
**Round ordinary news, two or more dimensions** [proof; finite test]. Take the straight segment in space and time from A's ask to B's ask. A change at place X and tick s is noticed beyond its own reach exactly if it lies outside the past of this segment. *Reason:* otherwise s + |X − λb| ≤ λt for some λ, and then news of the change is never later than both records. Conversely, "s − u·X ≤ max(0, t − u·b) for all directions u" gives such a λ by exchanging minimum and maximum; two dimensions are needed to move u onto the sphere.
**So for every tick s with 0 < s < t each cell is of one kind or the other.** Outside this past: replace it, it is noticed. Inside: read it. There λ ≥ s/t, so all these notes can meet in one place beyond B before A's news. Just before B's ask this part is a small ball around B.
**One dimension:** the same, but the one cell that rides on A's first news stays undecided. **Diamond-shaped news on a square lattice:** one or two such cells stay undecided, and in 2 of 3 cases tested the notes can't all meet in one place. There the theorem has a gap [finite].
**What is late?** One full tick between the asks is enough. Links that match quantum theory at any delay fall under the theorem.
**Same tick.** Replacing by *unknown* fresh digits doesn't help: they are themselves a good shared secret, as in S2's dust. Replacing by *known* ones kills it (T5). In a closed region with a known start all later contents are known. So S2's law is silent only while no team sets or reads all of the cells that matter.

## 4. Where the known worlds escape

| World | Failing hypothesis |
|---|---|
| S1's M1 | B's half holds (m, x), and c = x. The questions show m or m + x, and either one destroys the rest. Loss (a) |
| S5's W6 | the half holds r and r + far setting; its contact list has none that shows both; used dust is marked for ever. Dead contents (b) |
| S2, same tick | not late, and the team is too small (d). For late asks its simple law signals already |
| S2's code | a team below the thresholds (d), and a written-in store |
| **Quantum theory** | everything but B's half can be replaced after A's answer; S stays 2.83 [numerical, exact state]. B's half has no measurement that shows c. The best joint note of both questions has quality 0.707 and gives S = 2 exactly. In a definite-state completion, A's question must move c's chance by 0.414, and nobody sees it. Unitary evolution is one-to-one, so the exits left are (b) or (c) [reading: "absolute uncertainty" is of kind (c)] |

## 5. The law side
**L1 `read_all`** [Lean, U]. *Hypotheses:* each contact with a known device is one-to-one from the content to (rest, note); any two contents are told apart by *some* chain of contacts. *Then one plan reads the content completely.* So complementary questions ("either, but never both") are impossible for known devices under such a law. 400 random tables agree. This is close to old results on automata (Moore 1956) [memory].
**L2 `stays_home`** [Lean, U]. The law is one-to-one, and all but B's half is set to known contents. If the far cells don't show that B has asked, what is left near B fixes the half's old contents. So the digit can't leave through a link unseen.
**L3 `no_late_link`** [Lean, U]. L1 with silent notes for every plan: S ≤ 2. *With T1 to T4* [proof]: **one-to-one law + known contents can be put everywhere outside the half + contacts as in L1 + inhabitants at all places ⇒ late S ≤ 2 or a message.** Protocol: replace step by step (T3); look at far known cells after B's question (L2); read the half by the plan of L1.
**L4 `additive`** [Lean, U]. In an additive law a content develops in the same way whatever stands around it. So no arrangement can exchange it at a chosen time. Exchange needs a non-additive law, and so do links that depend on the state.
**L5** [proof]. Merging dead differences turns a one-to-one law with dead contents into a law that loses information, with the same experiments. So (a) and (b) are one thing for inhabitants: *the question destroys c for everybody.* A dead kind of content is a hidden layer of the rule table.
**L6** [proof]. Suppose a relabelling of values keeps the rule and turns the hidden kind into an ordinary, readable one. Then relabelled inhabitants read the hidden kind. With such real equality of all kinds, "out of everybody's reach" is impossible for one kind alone.

**Smallest explicit worlds** (`check.py`)
- **World A** (survives). Blocks of three cells (u, v, w); the division moves on each tick. If u = S, v and w are swapped, whatever they are. If u is a question and v a half, the answer appears in u, the half is spent, and a fresh partner half receives the question. S = 4 for delays 0 to 3. Every history of a six-cell laboratory with known contents is silent: 1,210,104 cases, six ticks. More readers and crossed pairs: argument of S1's M1, not rerun. *Written in by me:* halves laid in pairs with equal digits, partner by label (so finitely many names), single use, no contact for c.
- **World B** (dies). As A, but the half keeps c when spent, and one contact shows it. Without this contact it is world A with a dead digit. Checked as a table of contacts, not as a cell rule; the same holds for world C.
- **World C** (one-to-one, nothing dead). The rest goes through the link and is added to a cell e near A. Fair and unknown e: silent on both sides, S = 4. If A puts a known digit there, she sees B's question with chance 1/2. So it lives only on (c).

**Can unreachability arise by motion?** *Running away:* no. The content passes through cells, and somebody can wait there, unless no contact acts on it, which is (b). *Endless supply from outside:* gives unknown digits, but the head's own device upstream catches them. *Spreading:* only against teams that are too small. *Locked by its own reaction:* yes, if the reaction loses information. A team of everybody doesn't restore it.

## 6. What this says about OI (research only)
The updates in Main 3.3 (ledger item (xiii)) and SM 3.1 are one-to-one: next = f(present) − before. Main 3.3 chooses long edges laid by the preparation, and leaves silence open (H-Bell). The idea "hidden from an observer means elsewhere, where someone else may live" doesn't give silence by itself. If those others can set the far sites to known contents and read the sites near B, late pairs have S ≤ 2 or a message exists. A digit that acts on a neighbour can be read there (S5, `end_is_read`), so exit (b) is hardly open for digits that matter. **Left for OI are (c) and (d):** no completely known patch lasts long enough, or no team can stand around the half and all other relevant sites in time. S5 found that known patches do die in SM 3.1's rule, but notes die with them there. Whether lasting notes can exist without completely known contents is the question to settle. This isn't a statement that H-Bell is false.

## 7. Strongest objections
- (d) is realistic. "Inhabitants at all places in one tick" is a demand of principle. With N places the message needs about N² times more runs.
- Device cells must themselves be known. A link that writes into a device cell changes a known content and is seen there, but only if somebody can read that device in other runs.
- L1 needs contacts with exactly known devices. With slightly uncertain ones the theorem has no bound yet.
- World A isn't quantum, needs endless fresh pairs (S5's budget), and its loss of c is a line in the table. I don't derive why nature should have it.
- T1 is close to known facts: two questions that can be noted together never exceed 2; far influence costs at least (S − 2)/2 on average [memory]. New here, as far as I know: replacement in many steps with unknown contents, the note trick, and L1 to L3 as a condition on the law.

## 8. Smallest missing assumption, and next step
**"Notes can be kept, but no device is ever completely known", or "a question destroys the unasked alternative for everybody".** The second says that c is lost, and it is all that silence needs.
*Proposition to prove or refute:* in a one-to-one law, notes that last are possible while each device keeps an unknown fair digit, and this property is kept by all contacts. World C with fair devices everywhere is the smallest case. *Stop* when a contact table closed under all combinations exists, or when lasting notes are shown to give a known device.

**Files.** `OneDigit.lean` (T1 to T5), `Law.lean` (L1 to L4): no gaps, standard axioms. `check.py` (3 s), `check.log`.
