# C2: linked bodies, influence, silence, and what tables leave open
*Contains results of the opponent CX, marked [CX]; files `OneBody.lean`, `own.py` in the folder CX.*

**Words.** *Contents*: everything in the *bodies* on which later answers depend, waves and links included. Devices are fresh, independent, never met again; their digits are extra. *Spread*: how often each of the contents occurs. A contact *keeps* a spread if each of the contents is as frequent after a reading whose answer isn't used. *After-contents of q*: contents that can occur right after reading q; other contents *lack* q. *Product*: of two single answers read one after the other. *Rule*: a comparison has the chances of the product. *Borne out*: single answers read after a comparison have the product it showed, in every run.

## Answer
1. **A hidden equilibrium kept by every reading is excluded already for one body.** If a contact keeps one spread of complete contents and its answers repeat back to back, it only reads off what was there [Lean, CX]. Three directions of one body, 0°, 45° and 90°, read by such contacts can't have the quantum chances. Comparisons add the odd sign, and near contacts S > 2, to what is excluded [Lean].
2. **The sum rule for linked bodies splits in two:** a certainty (borne out), testable on fair couples just compared, and an average (gentle towards the product), needed for every preparation [Lean, both directions]. It isn't removed.
3. **Influence:** with definite contents, some body's answer depends on another body's question in every run. One arrow is enough. Distance and a readable message don't follow.
4. **Tables:** acts that see only tables are quantum, under premises listed below [proof]. Quantum tables don't exclude a further, independent property of couples with S = 4 [Lean for one label and rational chances; many couples, real chances: proof].

## A kept equilibrium
**One body** [Lean `read_off`, `triangle`, CX]. *Hypotheses:* finitely many contents; equally likely fresh digits; readings q, m, k *each* keep the *same* spread; for contents that occur, each answer repeats if the same question is asked again at once. No comparison, link, second body or gentleness.
*Results:* (a) no fresh digit influences an answer, so "made by the contact" is excluded. (b) Starting from the spread, P(q then k differ) ≤ P(q then m differ) + P(m then k differ). Quantum bodies: 0.500 against 0.293.
*Scope:* X, Y and Z alone pass; so does a circle whose chances change linearly with the angle [finite, CX]. **Known in substance** [source: LIT, section 9]: [Spekkens 2005](https://arxiv.org/abs/quant-ph/0406166), section VIII A, with the premise for the evenly mixed state that is stated here as "kept by each reading"; for a pilot-wave account see [Bacciagaluppi 2014](https://arxiv.org/abs/1409.4104). Only the wording and the short proof are ours.
*Errors* [proof; method CX]: take the answers recorded just before as the list; each answer then costs ε once. For 0°, 45°, 90° repeats must fail in at least 6.9 % of the runs. For five steps of 36°, with chances that depend on the angle only: 10.4 % if "opposite" is the same contact with its answer renamed [CX], 8.7 % if it's a contact of its own.

**Several bodies.** Here an answer must also come again after readings that *fit* with it. Beside far contacts this follows from silence. Key step: in after-contents of q the answer to q is settled, whatever fitting reading, near or far, comes between [Lean `settled`].
- *Odd sign:* if products are right from all contents and in every order, each of the contents lacks at least two of the nine comparisons of three bodies [Lean `odd_lacks_two`]. So no spread is kept even by eight of them [Lean `odd_no_equilibrium`]. With errors ε in repeats and ω in products instead: 18ε + 6ω ≥ 1 [proof, CX].
- *Four tests XXX, XYY, YXY, YYX:* any one content that passes them lacks at least two of the six single questions [Lean `three_lack_two`, this form CX]. Other contents needn't pass; after X₁ is read, quantum bodies don't.
- *Far link:* contents that lack neither near question have value ≤ 2, whatever the law does far away [Lean `settled_near`]. At 2√2, in at least 41 % of the runs the contents can't be such as occur right after one of the two near readings [Lean `share`]. (S − 2)/2 follows the known bound on the local part of a table [source: LIT, section 9; [Barrett, Kent, Pironio 2006](https://arxiv.org/abs/quant-ph/0605182)]. It is a least amount; longer chains of questions raise it.
- A spread kept by both near contacts gives S ≤ 2 for all that is sorted out of it [Lean `equilibrium_two`]. With errors, for a part p of the spread: S ≤ 2 + 8ε/p [proof, CX].

**Four escapes** [CX]
1. *Equilibrium relative to a wave that readings change.* Pilot waves [memory]: positions keep their spread *given the wave*, and the wave changes. No spread of (wave, position) is kept, so the premise fails. A finite odd model of this kind exists [finite].
2. *Steady only under all contacts together.* In world O below no single comparison keeps the even spread; one taken at random does [finite]. That doesn't explain why one reading is gentle.
3. *Blank devices.* Under a one-to-one law, a device in its own even spread keeps the body's even spread, so it can't read repeatably with the odd sign [proof]. A ready device can settle a body [finite].
4. *Kept in counts only.* The quantum fair start is unchanged as a table, not as a spread of waves.

**Outside and inside** [finite, `machine.py`]. World O (odd, 24 contents, written by hand): 0 of 9 comparisons keep the even spread. Reciprocal bits (even): 9 of 9. In neither does any later plan of the nine comparisons show that one was read. So *within these nine* counts hide the change. World O has no single questions or turns.

## C2. The sum rule
| Step | Follows? |
|---|---|
| independent → shared ordinary chance | yes [Lean `mixing`] |
| independent → beside far *single* answers of independently made links | yes, if runs sorted by them count as independent preparations [proof]; enough for 2√2 from two copies |
| → linked, or sorted by an earlier comparison | **no.** Labels: comparison "+" in ½ of all runs, and product "+" too only in ¼ [Lean `labels_…`] |
| couple alone → beside a third answer | no [Lean `third_body`]; yes if sorted runs are preparations and the order of separate acts doesn't show [Lean `beside`] |
| every preparation → helpers, sequences | yes [proof] |

**Exact content.** (Rule and repeats, all preparations) ⇔ (borne out and gentle towards the product, all preparations) [Lean `rule_of_confirmed`, `repeats_of_confirmed`; back: `confirmed_of_rule`, `gentle_of_rule`]. Only back-to-back repeats enter. "Borne out" *is* the rule for the couple just compared [CX].
*The gain:* a certainty true of a start holds for everything sorted out of it, if every contact in use, turns included, leaves this start unchanged in all counts [Lean `certainty_spreads`]. So "borne out" needs testing only on fair bodies, if all linked preparations come from them. Averages don't spread: repeats, both confirmations and a fair kept start don't give the rule [Lean `certain_but_wrong`].

| Principle | Enough? | Quantum content |
|---|---|---|
| silence; locality of the device | no (Labels) | none |
| borne out + gentle towards the product | equivalent | none alone (ordinary bits obey it); with quarter turn and constant product, the sign |
| comparisons see only what single answers fix | equivalent, given mixing, silence between the bodies and enough independent preparations [proof] | local tomography for one question: the rule in other words |
| spread kept by the contact, borne out | yes, in every run [Lean `kept_gives_rule`, with digits CX] | excludes the odd sign if all do it |

None is a physical cause that survives.

## C3. What follows about influence
Three bodies, two gentle comparisons, then the four tests.
| Conclusion | Needed | Not needed |
|---|---|---|
| comparisons disturb or depend on one another | definite contents, odd product, free choice, one result, all runs | sum rule, separation, independence |
| no settled list; wrong chances add up to ≥ 1 | answers depend on own question and shared contents only; free choice; one result; all runs; the table | independent preparation (used only to *get* the table) |
| an answer depends on another body's **question** | also: contents hold all digits | message, direction, speed |
| … on its question **or answer** | contents may leave chances open | – |
| at a distance | also: parting keeps the table | – |
| a readable message | *doesn't follow* | |

Each list errs in at least one test [Lean `every_list_errs`]: influence in every run, or with total error E in at least 1 − E of them.
*Ways out as small worlds* [Lean, `Influence`]. Question dependence: reading body 1 in Y turns body 3; 16 equal contents, all tests pass, every pair of answers is fair. Answer dependence: the table itself as a law of chances [proof]. Questions tied to contents: lists used in two tests differ in a third of the runs. Lost runs: one of six answers missing, half of the tests complete, all right. Near only: the arrow needs the bodies together [proof].

## C4. Hidden influence and silence
*Local contacts:* silent, S ≤ 2, for every start [proof, known]; equilibrium does no work.
*Far law, near contacts that keep the spread:* as soon as S > 2, reading before and after the far act exposes it, in at least p(S − 2)/8 of the runs on average over the four pairs of questions [proof, CX]. Example with S = 4 and a one-to-one far act: unseen in one reading, exposed with certainty for y = 1 [Lean `four`, `four_leaks`].
*Near contacts that don't keep it:* silence is possible. In label couples and world Z influence touches unread contents only and ends at the reading. Pilot waves in equilibrium are silent too [memory].

| Candidate | Silent? | S | Far resource (1 supplied, 2 in the rules, 5 unexplained) |
|---|---|---|---|
| shared constraint, correlated start | always | ≤ 2 | none |
| start that knows the questions | yes | any | 5 |
| cancelling far kicks, near contacts keep the spread | for one reading | up to 4 | 2 |
| the same, silent also for repeats | yes | ≤ 2 | 2, no visible effect |
| all near answers invariant under a symmetry, beside old records too | yes | ≤ 2 | none visible |
| acts on unread contents, ends at reading; label of the pair | yes | up to 4 | 1 or 2 |

None comes from independently motivated dynamics (4). Reach is unexplained.

| Three origins | In the law | Hidden | Made by the contact |
|---|---|---|---|
| kept equilibrium | quantum chances excluded [Lean] | supported for reciprocal bits | excluded [Lean, CX] |
| world O | supported: products in its rule | supported within nine comparisons, else unresolved | fresh digits supported |
| far arrow | supported, supplied | excluded against earlier records | excluded |
| label couples | supported, supplied | excluded if J is allowed | fair digit supported |

## C5. What the tables theorem fixes
- **Closed list.** If chances and after-tables of every act depend on tables only, one table gives one law for every plan [Lean `closure`, a plain induction]. No law supplies the premise.
- **Further acts** are quantum instruments [proof, Choi's condition] if: they see only tables; respect mixing; exchange with acts on bystanders; there are as many bystanders as bodies acted on; the maximally linked state of both groups can be prepared; and *the preparation afterwards, bystanders included, again obeys all premises*. The last does the work: mirroring one body (Y → −Y) meets the others and turns an odd pair into an even one [CX].
- **The only door** is an act that sees more than tables [Lean `door`]. Label couples: each couple has a label with a far partner, read by a joint contact J. All old plans keep their law [Lean `old_unchanged`], yet J gives S = 4 [Lean `four`], silent in every plan [proof; 3060 plans finite, CX]. Lean has one label with two sides and rational chances; quantum (real) chances, many couples and plans that mix both kinds of act: proof. So tables stay quantum for any number of bodies [proof]. This is quantum theory beside an independent box world: tables don't limit further acts. A second way of linking quantum bodies isn't shown.
- **Local tomography** is exactly "no admitted act sees more than the table". Here "a couple distinguishes at most four preparations" also excludes J (label and full comparison give eight) [proof]; whether it suffices in general is open.

**Questions.** 6: not as one spread of complete contents kept by each reading. 9: reduced, not derived. 12: yes, if near readings change the spread; no cause for such a law here. 13: none. 16: yes, acts that see more than single answers fix. 17: yes, label couples, by an added property. 21: yes for a closed list of acts; why it is closed is unexplained.

**Limits.** Chances in `SumRule.lean` and `Tables.lean` are rational numbers; for real ones the same proofs are on paper. Nothing shows that an inhabitant can build these contacts. No novelty is claimed. CPU 16.8 s.

## Attack first
1. Pilot waves as "kept relative to the wave" (from memory of the theory).
2. The error bounds: independence of recorded and later answers, given the contents.
3. The instrument step's last premise: how much of the result is already in it?
4. Does a natural rule about couples forbid J?
5. Is "lacks two" reached? World O lacks six.
