# Line S: does silence need a ban on used digits?

*Tags:* [Lean] kernel-checked, standard axioms, no gaps; [finite] complete exact count; [sample]; [proof] on paper; [reading]; [memory]; [conjecture]. *S*: Bell value (ordinary at most 2, quantum at most 2.83). *Half*: one carrier of a linked pair. *Agreement y*: would the two answers a half can give to B's two questions be equal? *Critic*: the independent opponent of this line, whose files are in `SX`.

## 1. Answer
1. **S1: no.** With #2152's carriers and contacts no far link of any form gives S > 2 silently. One carrier's y is hidden, the comparison of two carriers isn't, and that is a message.
2. **S2: yes, if in every contact at most one bit of a carrier goes on, or both go on together to one carrier.** This *one-bit condition* makes a whole family silent for every finite plan, any reuse and any number of carriers. World Z (section 4) belongs to it: S = 4, lasting notes, no mark "used", nothing left to read. This is the main positive result.
3. **One-to-one laws with finite contents, whose results don't depend on the link, fail in every family we counted,** if all matter is in reach. The silent one-to-one laws we know have unbounded contents, or for each contact a cell that never again meets matter the inhabitants control.
4. **No quantum boundary.** S = 4 is as silent as 2.83. The one-bit condition isn't quantum theory's disturbance either: it is stronger. And it is a property of the contacts that we wrote, like the unknown digit in each pair and the unreadable state of links.

## 2. The agreement obstruction, step by step
| Step | In #2152's world with any link | In world Z | Evidence |
|---|---|---|---|
| 1 both would-be answers exist (outside view) | yes: q and p of the half | yes | definite contents |
| 2 their agreement is defined, and S ≤ 2 + 2\|p₀ − p₁\|, pₓ = chance of agreement at A's setting x | yes | yes, and sharp: 4 = 2 + 2 | [Lean `S_le_p`] |
| 3 a contact sequence shows agreement | **one half: no. Two halves compared: yes** | **no: the earliest step that fails** | [finite], [Lean] |
| 4 an inhabitant can do it with what he has | yes: C12, H1, C12 write q₁+p₁+q₂+p₂ into the mark of carrier 2 | – | [Lean `compare_writes`] |
| 5 it is a message | yes | – | [Lean `two_pairs`, `message_certain`] |

**Assumptions of step 2:** in each run A's answer and both would-be answers of the half exist after A's act; the hidden start doesn't depend on the settings; A acts first (else exchange the sides). No locality, no reversibility. This is mathematics. That anyone can *see* pₓ is a separate claim.
**Step 4.** A half holds (r, r+y) with r unknown. Both unknown r's cancel within their own half. Only the lasting copy needs a blank, with known mark; its hidden bit doesn't enter.
**Step 5.** Two independent, equally prepared pairs (the same law for both); A acts on both before the comparison. The setting on pair 1 is agreed beforehand; she chooses the one on pair 2. If B's single comparison shows no change for either agreed setting, S ≤ 2. The two changes of its mean add up to the square of the agreement difference [Lean `message_size`], so to at least (S − 2)² for S ≥ 2. At S = 4 B learns one certain bit per two pairs, before any news. At S = 3 he guesses right with at least 62.5 %, at 2.83 with at least 58.6 %.
*Scope:* B's contacts act on his carriers as H and C say, whatever A did. Each question is a fixed word that ends in one mark.
**Dependent pairs.** Two dependent pairs can have S = 3 each while their comparison shows nothing [finite]. For n pairs with *any* dependence, if no comparison of two halves depends on A's settings, the mean S is at most **2 + 2/√n** [Lean `many_pairs`, with step 2].
**The earlier critic's count** (720 linear gates, 684 mix the sides, 108 not seen in one direct reading) is right. But all 108 change a mark that B knew before, and the argument doesn't need the far act to be a gate. #2152's bound of 3/4 on the late test "q or p?" *is* S ≤ 2, since S = 4(2P − 1) [proof].
**World of S1.** Contents (q,p), q visible; q's supplied, p's fair and unknown. Any finite word of H and C on any carriers, used ones included; free routing; notes by C; fresh blanks and pairs without end. The link changes the far half in any way when A acts; its names and state are unreadable.

## 3. What general laws allow
**First family** (fixed in writing before the count): all 65,536 linear contacts of two two-bit carriers, with and without H. With H [finite, three carriers]:

| | one-to-one, makes notes | one-to-one, no notes | loses, makes notes | loses, no notes |
|---|---|---|---|---|
| y or both answers readable | 19,808 | 280 | 41,256 | 2,903 |
| only the comparison of halves readable | 64 (C is one) | 0 | 0 | 0 |
| **neither** | **0** | 8 (carriers only swap or turn) | **936** | 281 |

The last row is the same for unknown and known blanks. Loss alone isn't enough: 41,256 lossy laws with notes are open.

**Main theorem** [Lean, critic's `OneBit.lean`, generalising our `one_bit`; statement and proof are the critic's]. *One-bit condition:* in every contact, for every fixed content of the partner, the outcome depends on at most one of the bits q, p of a carrier; or both bits move on whole to **one** carrier (perhaps exchanged or turned over). *Then,* for every finite plan with decisions by all results, any reuse, any number of carriers and any set of such contacts, all results and all final marks together depend on at most one bit of any half.
**It is exact for the first family with H:** the 1,225 survivors in the last row are precisely the laws that obey it [finite, counted twice independently]. So all are silent for any number of carriers.
**Stronger than quantum disturbance.** For two bodies such a law may show q₁+q₂ or p₁+p₂, never both: the results would depend on both bits of one half [proof]. Quantum theory can show both together [memory]. So these worlds lack joint tests that quantum theory has.

**One-to-one contacts that copy, any hidden rule** [finite]: 1,327,104 laws that also add the mark to an occupied carrier, four one-carrier acts; and, by the critic, 23,224,320 laws that only have to copy onto blanks, with H (fair halves). None survives; three contacts suffice. *For any link* the first set is settled by proof (key step Lean `copying_shows_s`): the mark of carrier 1 after K and a turn depends on the hidden bits, so read with the other mark it shows y of a half, given a suitable partner (a half, or a blank of either mark). *Three bits per carrier:* all 5,160,960 linear copying contacts; no one-carrier act touches the third bit; none survives.
**Undoing** [Lean `both_answers`, `undo_bound`]. Any contents, results may depend on the link. If each question returns after finitely many repetitions (every one-to-one law on a finite set) and its mark can be copied plainly, B gets both answers and S ≤ 2.
**Consistent with #2150:** world P (S = 4) and the one-to-one form of L (S = 9/4) are silent with *unbounded* contents: P's link reads a whole region's past, L keeps endless digits. World Q (S = 4) uses one cell with an unknown digit that nobody may exchange: a *single use* out of reach.
**Twins** [Lean `twins`]. Two instruments with the same unknown content cancel an unknown kick. **Order.** If far acts may be exchanged and B's note lasts, the note doesn't depend on A's act [Lean `order_needed`]; so S > 2 needs a hidden order [proof].
**Open** [conjecture]. Finite contents, one-to-one, a copying contact, results independent of the link, all matter in reach: some comparison is always readable.

## 4. World Z
**Carrier:** (q,p). A linked half also has a partner, a twist, and a link that is alive or dead and remembers whether the half was turned an odd number of times. **H** exchanges q and p. **K(i,j):** both carriers end with (qᵢ, pⱼ); qⱼ and pᵢ are gone.
**Link:** a pair starts as (r,r),(r,r), r fair. In a linked carrier's first K one of its bits survives. If this is the original p, the far half's original p turns over in the same tick. Then the link is dead. Its state is unreadable.
**Bell run:** each side does H or not, then K with a blank. S = 4, every run counted, same frequencies in either order [finite]. The setting is a choice of acts from outside; Z's own contacts never combine two bits. Stage 2 adds a contact in which a mark chooses.
**Silence** [Lean `one_bit`, `silent`; 179,910 comparisons, finite]. *From one half to the whole world* [proof, critic]: put all sides but B's together as A. Take A's last contact. If it ends a live link to a half b of B's, b has met nobody, so its r is fair given all else and A's choice can't depend on it. B's further results depend on one bit of b, so turning one bit over doesn't change their law. Leave this contact out and repeat. If B comes first, the link is already dead. Carriers handed to B are ordinary messages and aren't covered.
**Where the used digit goes:** the answer given stays, repeats and can be copied. The other is destroyed: no equipment, joint or late reading recovers it. If K hands it to the other carrier or leaves it in place, the message is back [finite]. A look at q without contact, or C with a known blank, also gives a message.

**Law L\*** (results depend on the link): law L of #2150, but the deciding digit sits on a third, fresh carrier and the result is written over it. S = 9/4 (3 for the twin), silent [finite; L's theorem in Lean]. Overwriting replaces the ban on *reading* used digits. **The ban on *using them again* stays:** a spent carrier, or a copy of its value, may never decide. Without this mark up to 3/4 of a message appears [finite]. So the answer "without a ban on used digits" rests on Z and its family, not on L\*.

## 5. Verdicts
| | #2152 + any link | World Z | Law L\* |
|---|---|---|---|
| S > 2 | only with a message | 4; any value by mixing pairs | 9/4 or 3 |
| no message | fails | every finite plan | every finite plan |
| inside the quantum set | – | no at 4; suitable mixtures yes [memory], by hand | yes for the value chosen in L |
| stable under more operations | – | under all contacts with the one-bit condition; not under one that spares the other bit | not if spent carriers decide or links show |
| protection comes from | ignorance | the contact lets one bit through | overwriting, ignorance of fresh digits, mark "spent" |
| still imposed | – | the one-bit condition; unknown r; link with hidden memory; free settings; hidden order | the contact; the mark "spent"; fresh supply; unreadable links; hidden order |

**Does a limit on single contacts survive composition?** The one-bit condition, yes. Hiding y in one carrier, no (#2152). Mere loss, no.

## 6. Strongest objections
Z is the largest S box made into matter; it explains S > 2 as little as L does. Nothing derives the one-bit condition. Quantum theory escapes at step 1, since it has no joint would-be answers; so none of this says that quantum matter loses information [reading]. Z has contacts and words, no motion, clock or maker of pairs.

## 7. Next question
Is the one-bit condition, suitably put, also necessary for carriers with more contents? A law that allows q₁+q₂ and p₁+p₂ together exists, with S = 14/5 (`stage3/NOTE.md`), but its chances are written in. What weaker condition picks it out?

**Files.** `Silent.lean`, `World.lean` (core), `NPairs.lean` (Mathlib), `s1.py`, `fam.c`, `fam4.c`, `surv_*.txt`, `surv.py`, `nonlin.c`, `lin3.c`, `zworld.py`, `lstar.py`, `dep.py`, `check.py`, `check.log`; own check of the critic's points: `recheck.py`, `recheck.log`. Critic: `OneBit.lean`, `copyblank.c`, `lreuse.py`.
