# Line S: does silence need a ban on used digits?

*Tags:* [Lean] kernel-checked, standard axioms, no gaps; [finite] complete exact count; [proof] on paper; [reading]; [memory]; [conjecture]. *S*: Bell value (ordinary at most 2, quantum at most 2.83). *Half*: one carrier of a linked pair. *Agreement y*: would the two answers a half can give to B's two questions be equal? *Twist, silent, one-to-one* as in the common brief or explained below.

## 1. Answer
1. **S1: no.** With #2152's carriers and contacts no far link of any form gives S > 2 silently. Its protection hides one carrier's y but not the comparison of two carriers. That comparison is a message.
2. **S2: yes, without a ban on used digits, if contacts destroy them.** World Z (section 4) has one kind of carrier with two bits, one contact, S = 4, lasting notes, and silence for every finite plan. In the contact that copies one bit, the other is overwritten. Nothing is left to read.
3. **One-to-one laws fail in every case we could decide.** All one-to-one contacts that copy a mark let B compare agreements, whatever they do with the hidden bits (two-bit carriers: any rule; three-bit carriers: every linear rule). So the loss isn't decoration in these families.
4. **No quantum boundary.** S = 4 is as silent as 2.83. And the ban has not vanished without trace: it has become "no contact shows the one bit and spares the other", "nobody knows an unused pair's digit" and "nobody sees whether a link is still alive". These are properties of law, supply and linkage that we wrote.

## 2. The agreement obstruction, step by step
| Step | In #2152's world with any link | In world Z | Evidence |
|---|---|---|---|
| 1 both would-be answers exist (outside view) | yes: q and p of the half | yes | definite contents |
| 2 their agreement is defined, and S ≤ 2 + 2(p₀ − p₁), p_x = chance of agreement when A used setting x | yes | yes, and sharp: 4 = 2 + 2 | [Lean `S_le_p`] |
| 3 a contact sequence shows agreement | **one half: no. Two halves compared: yes** | **no: the earliest step that fails** | [finite], [Lean] |
| 4 an inhabitant can do it with what he has | yes: C12, H1, C12 write q₁+p₁+q₂+p₂ into the mark of carrier 2 | – | [Lean `compare_writes`] |
| 5 it is a message | yes | – | [Lean `two_pairs`, `message_certain`] |

**Assumptions of step 2** (and nothing else): in each run A's answer and both would-be answers of the half exist after A's act, and the chances of the hidden start don't depend on the settings. A acts first. No locality, no reversibility. This is mathematics. That anyone can *see* p_x is a separate claim.
**Step 4.** The word works for all contents. A half holds (r, r+y) with r unknown. Both unknown r's cancel within their own half, so independent unknowns don't blur the comparison. No blank is needed for the mark itself. One blank with known mark and *unknown* hidden bit takes the lasting copy; that hidden bit doesn't enter.
**Step 5.** Two independent pairs. They have agreed that A uses a fixed setting on pair 1. She chooses the setting on pair 2. B makes one comparison. If its law doesn't change for either reference setting, S ≤ 2. The two changes of its mean together are at least (S − 2)² [Lean `message_size`]. At S = 4 B knows A's choice for certain: one bit per two pairs, before any news. At S = 3 he guesses right with at least 62.5 %, at 2.83 with at least 58.6 %, with the better reference setting.
*Scope:* B's contacts act on his carriers as H and C say, whatever A did. Each question is a fixed word that ends in one mark. If the two marks could be read together, y is readable at once; if not, they can play the part of q and p [proof]. Questions with decisions inside aren't covered.

**Dependent pairs.** Independence is really used. Two dependent pairs can have S = 3 each while their comparison shows nothing (`dep.py`) [finite]. But this can't be kept up. For n pairs with *any* dependence, if no comparison of two halves depends on A's settings, the mean of the S values is at most **2 + 2/√n** [Lean `many_pairs` for the sum of agreement differences; with step 2].

**The critic's count** (720 linear gates that keep #2152's pairing, 684 mix the sides, 108 aren't seen in one direct reading) is right; counted again with other code. It doesn't show what was hoped: all 108 change a mark that B knew before, compared with no act. And it treats the far act as a gate on two carriers. The argument above doesn't.
**Second reading:** #2152's bound of 3/4 on the late test "q or p?" *is* S ≤ 2, since S = 4(2P − 1) [proof; also in the coordinator's first account].

**Precise world of S1.** Contents (q,p), q visible. Start: q's supplied, p's fair and unknown. Local: H, C, any finite word, any carriers, used ones included. Routing free. Notes: copies of q by C. Fresh blanks and pairs without end. Settings independent of contents. Link: changes the contents of the far half in any way when A acts; names and state of links unreadable.

## 3. What general laws allow
**First family** (fixed in writing before the count, `FAMILY.md`): all 65,536 linear contacts K on two two-bit carriers, with and without H, blanks with unknown or known hidden bit. With H [finite, three carriers; the last row checked again with four]:

| | one-to-one, makes notes | one-to-one, no notes | loses, makes notes | loses, no notes |
|---|---|---|---|---|
| y or both answers readable | 19,808 | 280 | 41,256 | 2,903 |
| only the comparison of halves readable | 64 (C is one) | 0 | 0 | 0 |
| **neither** | **0** | 8 (carriers only swap or turn) | **936** | 281 |

The last row is the same with known blanks. So these worlds don't live on anyone's ignorance about instruments. 144 of the 936 lose only one bit of four per contact. Without H: also no one-to-one survivor with notes.
**Second family,** any hidden rule: every one-to-one contact with q₁' = q₁, q₂' = q₁+q₂ and arbitrary changes of the hidden bits, with each of four one-carrier acts: 1,327,104 laws, none survives, two or three contacts suffice [finite].
*Proof for any link* [proof; key step Lean `copying_shows_s`]. Let f be the mark of carrier 1 after K and the act J that shows p. K is one-to-one, so f depends on the hidden bits even when both marks are fixed. Write f and f·(−1)^(q₁+q₂) as sums of sign products. One of them contains (q₁+p₁) or (q₂+p₂) times something of the other carrier. Choose for the other carrier a half, or a blank with known q or known p. Then the law of two marks read together depends on y. *Needs:* independent pairs, blanks of either mark.
**Third family,** one hidden bit more per carrier: all 5,160,960 linear one-to-one copying contacts, J exchanging q and p: none survives, at most eight contacts [finite].
**Undoing** [Lean `both_answers`, `undo_bound`]. Any contents, any link, results may depend on the link. If each question is a process that returns after finitely many repetitions (true for every one-to-one law on a finite set) and its mark can be copied plainly to a note, B gets both answers and S ≤ 2. *So a silent world with S > 2 must lose information, or let copying kick the source, or have endless contents.*
**Twins** [Lean `twins`]. Any contents. A kick by an unknown digit doesn't protect if B has two instruments with the same unknown content: on two halves the unknown drops out as a square.
**Order** [Lean `order_needed`]. Lasting notes and S > 2 exclude that far acts may be exchanged in order at the level of contents. The hidden order is unavoidable; frequencies don't show it. [memory: known in similar form.]
**Open.** One-to-one contacts of carriers with more contents, non-linear. [conjecture] Finite contents, one-to-one, a copying contact and results that don't depend on the link always make a comparison readable. I have no proof.

## 4. World Z
**Carrier** (q,p). **H:** exchanges q and p of one carrier. **K(i,j):** both carriers end with (qᵢ, pⱼ). This is #2152's C with "add" replaced by "set". qⱼ and pᵢ are gone.
**Link:** a pair starts as (r,r),(r,r), r fair. When a linked carrier takes part in its first K, one of its bits survives. If this is the original p, the far half's original p turns over in the same tick. Then the link is dead. Whether a link is alive, and turned, is unreadable.
**Bell run:** each side does H or not, then K with a blank. S = 4, every run counted, same frequencies in either order; the note and the half agree and can be read again [finite]. Halves, blanks, notes and instruments are one kind.
**Silence** [Lean `one_bit`, `silent`]: for every finite plan with decisions by all earlier results and any reuse, B's complete list of results depends on at most one of the two bits of a half. r is fair, so A's setting leaves the law of the list as it is. From there to many pairs, messengers and A's act in the middle: one pair at a time [proof]. Independent check: 179,910 comparisons of B's complete results, no difference (all words up to four contacts on two halves and a blank, five plans of A, every time) [finite].
**Where the used digit goes:** the answer given stays, is repeatable and can be copied without end. The other answer is destroyed, not hidden: no equipment, joint or late reading recovers it. Repeating the question works; changing the question gives the blank's old bit. If K instead hands the overwritten bit to the other carrier, or leaves it in place, both answers live on apart in 4,218 of 14,845 lab states, and the message is back.
**Attacks that succeed if allowed:** a look at q without contact; #2152's C with a known blank. Each gives a certain message [finite].

**Law L\*** (results depend on the link). Law L of #2150 with one change: the deciding digit sits on a third, fresh carrier, and *the result is written over it*. The spent carrier is then an ordinary note: free to read and copy; it decides nothing again. S = 9/4 (or 3 for the twin), finite contents per carrier, no endless string [finite]. Silent: results have exactly L's chances, and L's silence theorem is in Lean; 1,212 comparisons (all plans of one contact, samples of two and four), all used values open to B, no difference. So *also where results depend on the link, used digits must not stand beside the result, but overwriting does what L's ban did.* Price: fresh carriers without end, and no contact shows a fresh digit without using it up.

## 5. Verdicts
| | #2152 + any link | World Z | Law L\* |
|---|---|---|---|
| S > 2 | only with a message | 4; any value by mixing pairs | 9/4 or 3 |
| no message | fails | every finite plan | every finite plan |
| inside the quantum set | – | no at 4; yes for suitable mixtures [memory for the set], put in by hand | yes for the value chosen in L |
| stable under more operations | – | all of its own, any composition; **not** under one more contact that spares p | same, for a contact that shows fresh digits or links |
| protection comes from | ignorance; falls with two halves | destruction in the contact itself | overwriting, and ignorance of fresh digits |
| still imposed | – | the form of K; unknown r in the supply; link state unreadable; free settings; hidden order | the form of the contact; fresh supply; links unreadable; hidden order |

**Does one contact's limit survive composition?** For ignorance, no: hidden in one carrier, open in two (#2152). For destruction, yes, for all finite compositions (`one_bit`).

## 6. Strongest objections to my result
Z is the largest possible S box made into matter; it explains S > 2 as little as L does. Its destruction is our choice of K. The theorem shows that in the decided families *some* loss is needed, not that nature loses. Quantum theory itself escapes at step 1: it has no joint would-be answers, so none of this says that quantum matter loses information [reading]. Z has contacts and words, no space or motion. Motion, a clock and a maker of pairs are missing.

## 7. Next question
Prove or refute the conjecture of section 3 for carriers with any finite contents. A counterexample would be a world that loses nothing, makes notes and is silent with S > 2.

**Files.** `Silent.lean`, `World.lean` (core Lean), `NPairs.lean` (Mathlib), `s1.py`, `fam.c`, `fam4.c`, `surv_*.txt`, `surv.py`, `nonlin.c`, `lin3.c`, `zworld.py`, `lstar.py`, `dep.py`, `check.py`, `check.log`. The second and third families and L\* were added during work; the first was fixed beforehand.
