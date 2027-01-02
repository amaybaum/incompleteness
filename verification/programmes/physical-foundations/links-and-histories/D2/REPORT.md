# Where S > 2 comes from, what bounds it, what keeps it silent (D2)

**Answer.**
1. **Joint contents aren't enough; something must happen after parting.** However much body and device share, S − 2 is at most the sum of the changes that an act on one makes in the other's average answers afterwards. For 17/8 this sum is at least 1/8; with definite answers the shares of runs in which the far act alters the answer, summed over the four pairs of settings, are at least 1/16; that is at least 1/64 of the runs with fair settings [Lean `budget`, `uncopied`; last step proof, attained: DX]. So reach is neither only carried nor only sent: the contact leaves a mark of *who belongs together*, and the later act must work on the other partner.
2. **Exclusion: a link needs an address.** Let n couples part, ask all bodies, then one device. *If the law treats devices alike that had equal contents when they parted, no matter where they are, who met whom or what trail was left,* and there are m such contents, then the average S is at most **2 + 2√(m/n)** [Lean `crowd`]. 17/8 for every couple then needs m ≥ n/256 [Lean `address`]. With a name for each device S = 4 is possible [Lean `names`]. Lossy or not, speed, reach and silence don't matter. So laws **blind to place, trail and partner** are excluded. Few-valued bodies as such are not: n bodies always have n places.
3. **Barandes' condition and 2√2.** The marginal condition on configurations allows S = 4 (LIT's example, confirmed [Lean]). With ONE complex representation for all starts, silence for **separately prepared** pairs already gives S ≤ 2√2 for every pair, linked ones included, without assuming a product form [Lean `ceiling`]. 16 such preparations suffice for two-valued parts. **But directions in one plane don't suffice:** LIT's example stays silent for all of them and has S = 4 [Lean `plane_silent_R`, `_Q`].
4. **Why ordinary worlds with S = 4 survive:** not because the demand is empty. Without dice, silence from every complete configuration gives S ≤ 2 [Lean `silent_no_dice`, by LX, `../LX/LinkD2.lean`]. With dice it doesn't [`dice_four`, same file]. They survive because *inhabitants can't make* the starts that would show the influence. Such worlds exist: law L of #2150, and with a narrower list world Z of #2180 (section 3).
5. **No physical origin of 17/8 or of 2√2 was found.** In every world here with S > 2 the table is supplied.

*Words as in the protocol. Call: an influence that an act sends out. Name: contents that mark a couple. Separately prepared: two bodies that never met. Representation: matrices U_xy and waves Ψ from which the chances are computed.*

## 1. Budget: carried or sent?
*Hypotheses (all):* finitely many contents j of the couple, of any kind, nowhere split into two parts; choices independent of j; one answer per run, all runs counted; one partner is asked first, by a law with or without dice, which leaves the couple in new contents; then the other answers, with a chance fixed by the contents. [Lean, levels 1 and 2: `loud` meets them with S = 4 and is silent, `loud_silent`. If no act changes the other's chances, S ≤ 2.]
- This is Bell's theorem read as a bill; the mathematics is known. j must fix the chances of both answers. If j is a wave, the act changes j. It says what "holistic" or "merged" must mean: **two bodies that fuse into one object and only change places still give S ≤ 2, unless an act at one end changes the object for the other end.** Whether one writes this as "an influence on the partner's contents" or "a change of the couple's contents" makes no difference to any count: a copy of the joint contents can be put into each partner by definition.
- The quantum wave pays far more than it must: 15/8 in the uncopied test, against a minimum of 1/8 [numerical]. Averaged over the answers the change is zero. That is its silence.
- *Sent alone fails too.* If a stranger served as well as the partner, two listeners together would notice the far choice: S(partner) + S(stranger) ≤ 4 [Lean `two_listeners`; known, Toner 2009, memory]. So the contact must carry something that sets partner and stranger apart; at 17/8 their S values differ by at least 1/4.

## 2. Exclusion: the crowd test
*Experiment:* n couples; all n bodies are asked, each by a fair independent choice; then one device, picked at random, is asked. Quantum theory gives 17/8 for each couple, whatever n is.
*Hypotheses:* (a) choices fair and independent of the contents; (b) two devices with equal contents **at parting** have equal chances, given everything that is commonly known, which may include all choices and all other contents; (c) m possible contents at parting. Contents taken later won't do: a device that has received its partner's choice as one digit gives S = 4 with m = 2. *Not assumed:* locality, a speed limit, silence, reversibility, absence of dice (each device its own dice, or the same for all). [Lean, levels 1 and 2; level 3 only for the made-up world below.]
*Why:* devices with equal contents give the same answer, and one answer can't fit many independent choices.
- Exact best values for q devices of equal contents: 4, 3, 3, 11/4, 11/4, 21/8 … for q = 1 to 6. **Four** equal devices already fall below 2√2, 164 below 17/8 [finite].
- *Places* help only a law that can tell who went where. For **one fixed law and state** with any individual answers, the average over all n·k pairs (body, device) is at most 2 + 2/√n [Lean `shuffled`]. This is no statement about different pairings if the state holds the pairing. **Every one-to-one world holds it:** two pasts with different partners can't end in the same state.
- *Places can be enough:* couples part in mirror image from one centre, an act at place p reaches place −p. Two-valued contents, one-to-one, S = 4 for all n [proof, DX].
- *Why quantum theory evades it:* (b) fails. Devices alike by themselves, even identical particles (m = 1), have different chances once the bodies have been asked. The partner is found by **place together with the joint state**, which records who met whom.
- *Dropping a hypothesis:* names (m = n) give S = 4 [Lean]. If each couple is asked before the next, "the latest call counts" gives S = 4 without any name; one stranger's call in between ruins it [finite: 4 → 0]. So the test needs the crowd.
- *Ways out:* names or other contents that grow with n; places or routes that the law can read; a trail or wire; a joint state. Elementary averaging; its relatives are known (finite shareability of links; one answer for many independent choices) [memory; not searched].

## 3. Deterministic worlds: which stay silent?
**Names and calls: silent only for a short list.** One kind of body; contents: name, hidden digits r and h, state. Two bodies that meet take the same new name and digits. Asking a body shows r + a·h and sends (name, a) to all others at once; a body of the same name takes the setting over, every other open body is stirred. S = 4 in all 360 orders among three couples. Silent for **one contact per body and one question each** (8,064 comparisons, no difference) [finite]. *Supplied:* table, names, even start.
It is heard in every run, although no pair meets twice [finite, `calls.py` 5; Lean in DX]: (a) *kept answers:* ask 0 and 2 of the couples 0–1 and 2–3, then let 1 and 3 meet; (b) *a closed loop of five first meetings,* nothing asked: 0–1, 2–3, 0–2, 1–3, 0–3. A pair that meets twice shows it too. Strangers' calls make the message shrink (1, ½, ½, ¼, ¼ …), but only for those who don't keep the other answers.

**Is there a deterministic world with S > 2 that stays silent with kept answers, loops and repeated meetings? Yes, one is known: law L (#2150).** Nothing was rerun here; I read its reports and statements.
- *Law L:* each carrier has a partner's name with a relation, a record, and an endless string of digits; each contact uses up one digit of both, shows only their sum, and links the old partners anew. Inhabitants make the links themselves. S = 9/4; its twin, equally silent, has S = 3.
- *Shown:* for every finite plan, from every list of start links, known ones included, B's notes don't depend on what A does [Lean `no_message_exact`, `silent_exact`]. Plans decide by all kept records and may use carriers again, repeat meetings and close loops. It escapes the loop because every contact uses a **fresh** digit.
- *Not covered:* an act that copies a record, or that shows or reuses a used digit (the second gives a message); moves that depend on anything but records; three at once. *Supplied:* even endless strings, the table, the single contact, who meets whom, a hidden order for far contacts at the same moment. In this sense the silence is a property of a law written by hand.
- *World Z (#2180):* S = 4, two bits per carrier, lossy. Shown: with decisions by all results and any reuse, everything depends on at most one bit of any half [Lean `one_bit`]; silent for one pair [Lean], for many pairs [proof]. But its contacts never **make** a live link. The pairs are supplied with a digit nobody knows, so a loop of link-making meetings can't be set up, and whoever made the pairs isn't in the world. One added contact that spares the other bit ends the silence.
- *None known:* such a world with finitely many contents per body for ever, or one whose contact list has a physical reason. A closed stock can't have S > 2 after every history and endless silence [Lean `budget` of #2150].

## 4. Search for origins
Bell's assumptions: F factorization, I independent choices, P no dependence on the far setting, O no dependence on the far answer, U one answer, R all runs counted. "Given up" refers to complete contents.

| Source of the joint structure | S | Given up | After parting | Who can send messages | Supplied |
|---|---|---|---|---|---|
| merged or shared contents, read off | ≤ 2 | nothing | carried | nobody | – |
| answers made by the near context, own dice | ≤ 2 | nothing | carried | nobody | dice |
| merged object, one end acts on it, definite | to 4 | F, P | acts on | whoever knows the contents | table, even start |
| the same with the couple's own dice | to 4 | F, O | acts on | nobody, also with known contents | table, dice |
| quantum wave (17/8; 2√2) | ≤ 2√2 | F, O | acts on | nobody | wave; it *is* the quantum structure |
| pilot wave | ≤ 2√2 | F, P | acts on | whoever knows the place better | wave, balance |
| names and calls | to 4 | F, P | carried name + call | **whoever keeps records**, or closes a loop of meetings | table, names |
| law L (#2150) | 9/4; twin 3 | F, P | name + act on the far partner | nobody, within its one contact | table, endless even strings |
| calls with few-valued keys | → 2 in a crowd | F, P | carried + call | – | excluded by section 2 |
| field or trail with a speed limit | ≤ 2 if asked late | F, P before the limit | sent | ordinary messages | – |
| link that fades with time or distance | 2 + what is left | F, P | sent | as its strength | not quantum: S would fall with distance |
| preparations that differ with the later choice | to 4 | I | nothing sent | nobody | a common cause of choice and contents |
| constraint on whole histories | to 4 | I or F | not a process | open | the constraint |
| lost runs | to 4 | R | – | – | invalid by the protocol |

*Contents shared, one answer, all runs:* kept in every row but the last; many answers per run weren't examined. *Extra degrees of freedom* made by the contact fall into one of these rows, according to whether a parted act changes them. None yields the numbers unless they are put in. *Three origins* of silence: in the law for couple's dice; hidden for definite contents; made by the contact in world Z, which destroys the other bit.

**The four obligations.** *Above 2:* an act that works on the partner, and an address. *At most 2√2:* no row explains it; see section 5. *Silent:* dice of the couple, or an even start that nobody can undo. *Exactly quantum:* open.

## 5. Barandes' causal locality
Exact statements: `../LIT/BARANDES.md`. **(30), U_xy = A_x ⊗ B_y, isn't derived from the displayed marginal conditions; it is stated as what causal locality requires.** What would derive it:
- **All readings:** if one unitary family serves all starts and *no* reading of one part, from any start, shows the far setting, then U_xy = f(x,y)·(A_x ⊗ B_y)·U₀, with one common first step U₀ that can be counted to the preparation [Lean `family_factors`; converse `product_silent` on one side]. Near a published theorem (Beckman and others 2001), here for families with settings.
- **Only the two readings used, only separate starts:** the product form needn't follow, 2√2 does [Lean `ceiling`]. *Given, not derived:* finite complex matrices, a split into two parts, the same U_xy for every start, readings with values ±1. This is level III, and the weight lies there: box worlds with S = 4 are also silent on all separate starts [published, memory], but have no such representation.

**Which preparations are enough?** For two-valued parts: each in one of Z+, Z−, X+, Y+, all 16 combinations [proof: these are the starts used in Lean `zero_of_sep`]. *Not enough:* all directions in one plane. The far setting of LIT's example shows only in the product YY, which is zero for all separate starts in the plane. *Enough with real matrices:* the plane **and one linked pair** with YY ≠ 0 [proof]. In the example the pair that the step itself produces is such a pair: **use the step a second time on it**, and with y = 1 the reading shows x in every run [Lean `linked_shows`]. For the control of the owner's section 8, a sure start and one extra turn do it [Lean `Control.exposed`]; a turn on the linked body alone shows nothing (`hidden_beside_V`). All its claims 1 to 4 hold as far as tested; from every start each side has ½ [Lean].

**The ladder.** 1 silent final answers · 2 silent complete local records · 3 marginal condition at the configuration · 4 interventions stay local · 5 common representation with A_x ⊗ B_y · 6 Bell's factorization.

| Step | | Witness |
|---|---|---|
| 6 ⇒ 5 (for the tables) | yes | [proof] shared contents as a diagonal state |
| 5 ⇒ 6 | no | uncopied test, 17/8 |
| 5 ⇒ 4 ⇒ 2 ⇒ 1 | yes | `product_silent`; the rest is special choice |
| 4 ⇒ 5 | **only inside one representation** | yes: `family_factors`; otherwise no: couple's dice with S = 4 |
| 3 ⇒ 4, 3 ⇒ 5 | **no** | LIT's example, second use [Lean] |
| 3 ⇒ 1 | yes, for mixtures of configurations | average |
| 2 ⇒ 3 | no, at complete configurations | law L: silent in all plans, S = 9/4, no dice; so 3 must fail there by `silent_no_dice`. Smallest case, one act on each side: `loud` [Lean] |
| 1 ⇒ 2 | no | the #1060 law: whoever keeps the herald's value reads the setting |
| 3 at complete configurations, no dice ⇒ S ≤ 2 | yes | `silent_no_dice` (LX). With dice no: `dice_four` |

| World | First condition that fails |
|---|---|
| ordinary, own contents | none |
| quantum theory | 6 |
| LIT's example; control of section 8 | 4 |
| S = 4 by the couple's dice | 5 |
| #1060 law | 2, with the herald kept; 3 at the complete state |
| world Z (#2180) | 1, 2 and 4 hold for its listed contacts; 3 should hold without the hidden bit (from its silence, not rerun) and fails with it; then 5 |
| law L | 1, 2 and 4 hold for all plans with its one contact; 3 at the complete state |
| names and calls | 2, for whoever keeps answers or closes a loop |

**So a deterministic law can obey an operational locality condition and break Bell's factorization:** law L does, for all plans with its one contact. For the stochastic condition the smallest example is one couple with one act on each side: with everything but r as configuration no chance depends on the far setting, with r it does [Lean `loud_silent`; finite, `calls.py` 4]. The needed dependence: an act changes the partner's response to some question. Inhabitants can't use it while the deciding digit is unknown to them, and only a law that uses each digit once keeps it so.

**Three ceilings, one demand.** Silence asked from (i) every complete content, without dice: 2. (ii) Every separately prepared wave of one representation: 2√2. (iii) Only the starts inhabitants can make: 9/4 and 3 in law L, 4 in world Z with supplied pairs. The coordinator's suggestion ("no further preparations, so the demand is empty") is right for laws with couple's dice. For deterministic laws the demand isn't empty, it fails on starts that can't be made. *Open:* a physical reason why what inhabitants can prepare should fill such a representation, including the third direction.

## 6. Five answers
| | Outside | Inside | Connection | Operations | Better equipment |
|---|---|---|---|---|---|
| Budget | parted acts change the partner's answer: shares ≥ 1/16 summed over four pairs of settings, ≥ 1/64 of fair runs | S by counting | shown, given I, U, R | – | not needed |
| Crowd | the law reads a name, place, trail or joint state | mean S with many couples | shown, given (a) to (c) | asking all before answering must be possible | not needed |
| Names and calls | every influence | fair digits at first, then the message | finite, Lean (DX) | possible: keep answers, close a loop | exposes it |
| Law L | every influence | S = 9/4, no message | Lean (#2150); rests on the even start | impossible: to know an unused digit | a contact that shows a used digit exposes it |
| Ceiling | one representation | separate starts in three directions, counts | the representation is assumed | possible: every separate start | not needed |

## 7. An opponent should attack first
1. Law L: is "each digit once, and nothing else is ever shown" more than a ban written by hand?
2. Is `ceiling` more than Tsirelson with the quantum structure put in as "one complex representation"? I say: no more than that; new is which starts are needed.
3. Is there a natural reading of hypothesis (b) for real matter, which does have places?
4. Laws L and Z are taken from their records; nothing was rechecked here.
5. The table of section 4 rests on general arguments, not on a run of each law; U and H weren't built from contacts in names and calls, which was tested with two abstract questions.
6. The published version of the CHSH paper wasn't readable.

*First account:* held for the budget, two listeners and no origin of 2√2. It fell in two points. I took names and calls for silent as long as no pair meets twice. And I expected "a call heard by all, with a key" to survive and thought that a limit on the number of changed bodies was needed. Neither is true in the crowd test.
*Reproduce:* `check.sh` → `check.log`.

## 8. Changes after criticism
*Opponent DX, Lean audit LX. No Lean statement of mine changed; the words around them did.*
- Names and calls signals with kept answers or a closed loop of first meetings. I rebuilt both attacks. Ladder, both tables and section 6 corrected; it is no longer a witness for silence in all plans. Law L takes that place.
- Crowd theorem: contents *at parting*; it excludes laws blind to place, trail and partner, not few-valued bodies. Added: one-to-one worlds hold the pairing; why quantum theory evades it; prior relatives.
- Budget: 1/16 is the sum over four pairs of settings, 1/64 of fair runs.
- "Silence from every complete configuration" is `silent_no_dice` (LX), not `carried_only`, which assumes that no act changes the partner's average at all.
- World Z: what is shown and what is supplied is now said.
