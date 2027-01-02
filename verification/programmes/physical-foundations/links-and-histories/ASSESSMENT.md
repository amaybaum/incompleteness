# Links and histories: where do Bell violations and Feynman's sum over histories come from, and do they have one source?

*Consolidated assessment of round #2189, 2 January 2027. Three lines worked in parallel: D (body, device and Bell violations), E (Feynman histories), F (both together). Your amendment on Jacob Barandes' stochastic formulation was worked into all three. Every main result except the last additions was attacked by someone who hadn't made it. The last additions are named in section D. All participants, the opponents included, are instances of one AI system. No human specialist has checked this. Nothing here changes a manuscript, a premise or a scientific status.*

**Words**
- *Body*: a small thing that can be asked yes-or-no questions along a direction. *Device*: a body that serves to read another one. *Pointer*: the answer a device shows. *Blank*: a device set to its start. *Contents*: everything real on which later answers depend. *Own contents*: the contents of two bodies are simply a pair, one for each.
- *Contact*: the meeting of a body and a device; "no" turns the device over, "yes" leaves it. *Uncopied*: nobody else holds the device's answer. *Return*: the contact is made a second time, backwards, and the body is asked its old question.
- *Inhabitant*: an observer made of the world's own matter. *Outside*: what is true of the complete world. *Inside*: what inhabitants can count. *Plan*: a series of acts, readings and decisions.
- *Table*: all counts of separate answers, one question per body. *Link*: two bodies belong together more closely than any own contents allow. *S*: strength of a link; own contents reach 2, quantum theory 2√2 ≈ 2.83, arithmetic 4.
- *Uncopied test*: body yes along 0°, contact along 60°, nobody copies; then the body is asked along 0° or 120°, and the device is looked at or examined with a fresh helper. Quantum theory gives S = 17/8, own contents at most 2.
- *Way*: one of several alternatives that lead to the same place. *Amount*: what a way contributes, with a sign. *History*: one complete course of events.
- *Joint number D*: one table that gives a number to every pair of histories. *Weight of an event*: the sum of these numbers over all pairs inside it. *Strongly positive*: no combination of histories, with any factors, has a negative weight. *Dark pair*: two ways that each give counts alone and none together.
- *Silent*: a choice here can't be noticed there. *Record*: a note that lasts. *Crosswise*: asking a device at right angles to its pointer. *Unseen note*: something a contact leaves that shows only when the same two meet again.
- *Coherence v*: how much of the quantum interference between the two alternatives is left; 1 is all of it, 0 none.
- *The quantum rule*: chances are squares of sums over histories.
- *Gentle comparison*: asking two bodies whether their answers agree, without changing any average that was already settled. *Sharp question*: one whose answer repeats.
- *Almost quantum tables*: a slightly larger family than the quantum ones, known from the literature. *Representation*: matrices and waves from which the chances are computed.
- *In the plane*: two averages say everything one body shows. *Three counts*: three are needed, as for a real spin.

Tags: [Lean] checked by machine; [proof] on paper; [finite] all cases of a small world counted; [sample], [numerical] computed; [memory] not looked up; [published]; [source] read in an earlier record.

- *Helper*: a further fresh body used to question a device. *Couple*: a body and its device, or any two bodies that may be linked.

## A. What we know now

**Verdict: no common physical source of Bell violations and of the sum over histories was found. Both can be given one *description*. We now know much more exactly what a source would have to explain.**

1. **The double fit.** After an uncopied contact the device fits the body in two ways at once. Looked at directly, its answer sorts the bodies into groups that behave like freshly prepared ones. Asked crosswise, its answer names another direction in which the body is sure. Hidden contents that belong to each body alone can give either fit, but not both, if choices are free and nothing done to one reaches the other.
2. **Strangers again.** Body and device stay linked until one of them has become sure of an answer. From then on nothing, at any later meeting, may show that they ever met.

Take for granted the quantum chances of a *single* body in the plane, and one contact that hands over the body's answer along one axis. Then these two demands, with rules about counts and composition (listed in section D), leave one theory for every series of contacts, turns, looks and decisions: quantum theory with real numbers [with 17/8 in place of the double fit: Lean `bridge`, any number of bodies, a few steps on paper; from the double fit to 17/8: proof]. Why a single body has these chances is a third open question. Next we propose to ask what a deterministic world must carry to meet both demands (section H).

We know no law that gives the double fit, or both demands together, without the quantum rule put in. In a world in which nothing is ever lost the second demand is especially hard, because such a world forgets nothing.

### Established
1. **The uncopied test is confirmed and generalised.** If a share v of the quantum coherence is left, S = 1 + 9v/8 [Lean, from the contact to the limit]. Own contents are excluded above v = 8/9 with these questions. With better directions, *every* remaining coherence gives S > 2 [Lean]. So 8/9 belongs to the apparatus, not to nature.
2. **In the plane, 17/8 is the most that any theory obeying the rules of section D can show,** quantum or not [Lean `Full.bound`, with the form of the table in `bridge`]. Reason: a stronger link would make some chance after the contact negative.
3. **Exactly 17/8 *and* "strangers again" fix everything,** for any number of bodies and any plan of contacts and turns: each chance is the square of the quantum sum over histories with real amounts, up to mirroring all bodies at once [Lean `bridge`]. So what is derived is how bodies *combine*; the quantum rule for one body is put in. "Strangers again" doesn't already contain the result: a contact that merely reads meets it and all other rules, and isn't quantum [Lean `lossy`]. On paper remain: that the list of acts reaches all directions, that "turn, then ask" equals "ask along the turned direction", and that readings in mid-plan can be replaced by contacts with fresh bodies. For one body the rule (1 + cos)/2 is a premise; for linked bodies the square comes out. *Without* "strangers again" this is false (point 10). The value must be exact: a measured value just below 17/8 doesn't fix long plans, because small losses add up with every contact.
4. **The third body can decide.** For bodies with three counts, nothing beyond the table and a contact that runs back, 17/8 leaves two worlds: quantum theory, and one in which every device is mirrored. We found no contradiction in the mirrored one for two bodies. When three bodies meet in a loop, it gives the chance −3√3/32 ≈ −0.162 [loop: Lean; that only these two worlds are left: proof, signs numerical].
5. **Gentle comparisons give quantum tables for any number of bodies** [Lean `quantum`, `largest`]. If comparing two bodies leaves settled averages alone, and averages multiply as the rules say, every table is the table of a quantum state. The quantum multiplication table stands in the rules. So this is a reconstruction, not a cause. It closes the largest gap on paper from #2184.
6. **The square, and "only pairs interfere", follow from adding with signs.** If ways carry amounts with signs, a place counts only what arrives in sum, and an even recombination gives sum and difference without losing a run, then the count is a square and no three ways interfere beyond their pairs [Lean]. *Elastic balls* do this for one body because momentum and energy are conserved [Lean `collision`; the counters' clicks are written by hand]. So interference of one body needs no quantum wave. The signs are put in.
7. **The limit 2√2 follows from such amounts for *pairs*, if neither side's own counts show the other side's choice,** for every amount of the pair [Lean `silent_seen`]. Inhabitants needn't be able to prepare everything: silence on what they can make from one simple start is enough [Lean `made_seen`; at most four acts are needed: proof]. Two acts can't be left out of our list: the contact, and bringing the used device's own alternatives together again.
8. **The same limit follows from histories with surprisingly little.** One joint number that covers all four questions of the test, two copies of the couple, one dark pair of any other body, and no negative weight for two named events give S ≤ 2√2 exactly [Lean `quantum_limit`, `limit_any`]. *But* these events join answers to questions that can't be asked together, so nobody can count them in ordinary runs. As long as only countable events matter and each couple is used once, even S = 4 is consistent [proof].
9. **A link isn't only carried along, and isn't only sent.** S − 2 can't exceed the changes that an act on one partner makes in the other's average answers after parting [Lean `budget`]. And the influence must find the right partner: a law that treats devices with equal contents alike, blind to place, trail and partner, gives on average at most 2 + 2√(m/n) for n couples and m possible contents: close to 2 in a large crowd [Lean `crowd`]. Quantum theory finds the partner by place and joint state together.
10. **With a lasting memory of the last partner, quantum theory is no longer the only possibility.** World "last partner": quantum contacts, but each body remembers whom it met last. It gives exactly 17/8. If the same two meet twice in a row, a body prepared at right angles to the contact never comes back, and the body of our test in only ¼ of the runs; in quantum theory both always do [Lean `again`; finite]. The trick can be postponed to the thousandth meeting. So no finite list of experiments replaces the second demand by itself. A finite list is enough only if a limit on the memory of the bodies is known [proof, standard argument].
11. **One reader who goes from place to place can never exclude own contents, if memory is unlimited.** A world in which every body only carries a log of its acts gives a single reader all quantum counts [Lean `one_observer`]. Two readers are needed, who don't meet before both answers are settled and whose choices have separate sources. With these two readers the same world fails. Distance itself isn't needed.
12. **Interference and links are two different things in general.** All four combinations exist: return with or without a link, and a link with or without return [finite].
13. **A complete return isn't a link, even without any trace.** In the *coin world* each device carries a hidden fair coin. The body always comes back, also after the device was asked crosswise; no names, calls or notes are needed. Yet all contents belong to one body each, and S stays at 13/8 [Lean `Coin`]. What fails there is the direct look: the pointer doesn't sort the bodies like prepared ones. Somebody who sees the coin can even keep a record *and* have the full return. The world is made by hand, and it already differs from quantum theory when one body is read twice with notes.

### Falsified or withdrawn in this round
- *"One demand explains interference and the limit"* (told to you early in this round): withdrawn. Signs, and sum *and* difference, are needed, and the limit holds as well for two questions in time.
- *"17/8 determines almost everything"*: only with "strangers again".
- *"S = 3p − 7/8 explains why return gives a link"* (p: share of old answers after return): the rule behind it says, for these numbers, exactly the same as the equation [Lean]. It is the quantum product form, assumed.
- *"The world of names and calls with S = 4 is silent as long as no pair meets twice"*: no. Whoever keeps earlier answers can read a distant choice in every run [Lean].
- *"A full return without an unseen note gives a link"* (joint tests): refuted by the coin world.
- *"Nothing less than two copies and a dark pair gives 2√2"*: true only if all questions are fixed in advance.
- *From last round:* "conservation is the best lead for linear chances". A stock that stays bounded in *every* run excludes answers that are independent from run to run [Lean `no_long_row`]. The lead falls in that form.
- *From last round:* the instruction for the uncopied test must say that **no reader goes from one partner to the other before both answers are settled, and that the choices have separate sources**. The theorem itself stands.
- *For the eraser:* "V² + D² ≤ 1" holds as stated only if the old question is at right angles to the way. At 60° our argument gives ¾V² + D² ≤ 1.

### What stays open
- Any physical law that gives both demands without having the quantum rule written into it.
- Bodies with three counts *and* joint properties beyond the table; bodies with four or more counts.
- Why amounts should belong to *pairs* of bodies, and where their signs come from.
- Why one joint number should exist for questions that exclude one another.
- The exact quantum set of tables. The limit 2√2 is one number of it.

### What this means for OI
Your hypothesis was: physically indistinguishable histories, seen by an observer inside the world, yield both quantum interference and Bell violations. Three parts can be answered separately.
- **Interference: possible, but not by indistinguishability alone.** Ordinary bits have indistinguishable histories and no interference. What is needed in addition is an act that brings the alternatives together *with signs*.
- **Bell violations: not from hidden information alone.** However much is hidden in each body, or shared between them, S stays at or below 2. An act on one partner must change what the other will answer, and must find the right partner. Whether one calls this an influence or a change of something that belongs to the couple makes no difference to any count. (This assumes free choices, one settled answer per run and all runs counted.)
- **Restrictions on inhabitants do real work, but only as silence.** They turn a law that could give 4 into one that stays at or below 2√2, *if* pairs already have signed amounts.

## The Barandes question
*Your amendment reached the lines after their sealed first accounts (15:28–15:31 UTC); all of them worked it in before their main reports. The opponents, the joint tests, the audit and the critic had it from the start. Details: `LIT/BARANDES.md`; `E2`, `E1` (processes), `F1`, `F2`, `D2` (locality), `D1` (common representation). Six levels are kept apart: I stochastic process; II quantum representation of it; III one representation for all acts and compositions; IV a law that enforces this; V inhabitants can realise the acts; VI the conditions select quantum theory.*

**In short.** Barandes' correspondence gives every table of chances a quantum-looking representation. That is a *translation* and holds for S = 4 as well. The weight lies in one further clause, and it is this clause that OI would have to explain: **one and the same representation serves every act, every preparation and every composition.**

1. **Can deterministic OI dynamics produce stochastic indivisibility for inhabitants?** Yes, easily. A two-bit world with a one-to-one law does it: the middle can't be inserted without changing the end [Lean `counts`, `indivisible`]. *Cause:* inhabitants start half-informed and can't look without disturbing. *Level* I, V. *Close to:* Barandes' own remark that memory is allowed. *Gap:* this is no mark of quantum theory.
2. **Which forms can ordinary systems show?** Hidden memory; lumping several states into one; readings that disturb. All three are ordinary. For a single reader with unlimited memory *every* form is [Lean `one_observer`].
3. **What distinguishes quantum indivisibility from hidden memory?** Nothing that a single reader counts, if memory is unlimited. Two things do: a limit on memory, since K equal steps of a phase need at least K contents [proof]; and two readers who don't meet, with S > 2. We have no sharp criterion for one body alone.
4. **Can record formation explain division events?** Largely. A full copy that never acts back makes an exact division; handed back, the division is undone [Lean `copy_divides`, `undone`]. A partial record never makes one that holds for all later acts. After an uncopied contact, a division with a silent choice on the other side forces S ≤ 2 [proof; Fine's argument]. *But* a random kick divides without any record. And whether something is a division depends on which later acts are allowed.
5. **Does causal locality imply the factorisation used for his Bell derivation?** **Not from the displayed conditions alone.** The paper's step (29)→(30) says that causal locality *requires* U_xy = A_x ⊗ B_y; it isn't calculated there. Read as "from each starting configuration, neither side's chances depend on the other's setting", the condition allows S = 4 (explicit 16×16 example, confirmed by three participants; your and Codex's control behaves alike [Lean]). *Read strongly*, the bound holds: if one family of matrices serves **all** preparations, superposed ones included, and neither side notices the other for any of them, then S ≤ 2√2, without the product form [Lean `ceiling`]. Sixteen separately prepared starts suffice. So the published conclusion can be defended, with two clauses that its postulates don't state. We read only the preprint; the journal version wasn't accessible.
6. **Can these assumptions be derived from OI?** Not yet. Silence for starts that inhabitants can make fits OI well. One common representation doesn't follow from anything in OI that we know. Common is trivial for a world's complete contents (one rearrangement for everything), and then it excludes nothing, S = 4 included [Lean `All`].
7. **Existence of Bell violations as well as the limit?** The limit, conditionally (5). Existence no: the framework permits S between 2 and 2√2 and doesn't say why contact makes a link.
8. **Interference and composition?** It describes them. Different phases give the same chances for one step; they become fixed only if one representation must serve all recombinations [Lean `same_counts`]. Which phases a law produces isn't explained.
9. **The joint histories structure?** Partly. If pairs have signed amounts, the two sides' acts can be exchanged, and each question is one act used alike in every context, then one strongly positive joint number with the right weights exists [Lean `one_functional`]. That is the same clause again.
10. **One mechanism for interference in time, links in space and lasting records?** Found only with the quantum rule put in. The smallest joint demand we know is the pair in the verdict of section A. It is stated for the plane.
11. **Which alternatives survive?** Without "strangers again": quantum theory with notes. Under silence for what can be made, with a deterministic law: law L of #2150 (each body carries an endless string of hidden digits, each contact uses one; S = 9/4, silent for all finite plans with its one contact [Lean, earlier round]), which has no turns and no return; its equally silent twin reaches S = 3, more than quantum theory. If only countable events must not be negative: everything up to S = 4. Almost quantum tables pass a joint number for the four questions alone [published].
12. **Weakest unexplained assumption?** One account of a couple *in which amounts add* serves every later act, and neither side's choice shows at the other for sixteen separately prepared starts. This gives the limit 2√2. Why such an account exists is the weakest gap we know; why there are links at all is a second one.
13. **Lean, paper, hypothesis?** Lean: the limit from one representation or from silent amounts; no common meaning in "one permutation"; division by copies; phases. Paper: sixteen starts suffice; steps need contents. Hypotheses: that nature or OI supplies level III.
14. **Does this route improve the prospects?** Moderately. It gives a better language and a sharper target, not a derivation. It shows that indivisibility isn't what must be explained; common representation is.

| Conclusion | Assumptions | Status | Physical meaning | Closest literature | Gap |
|---|---|---|---|---|---|
| Indivisibility occurs in ordinary worlds and is no mark of quantum theory (1–3) | half-known starts, readings that disturb; or memory | Lean for a two-bit world and for one reader | not knowing the middle is enough | Barandes' stochastic–quantum papers; "Indivisibility Is Not Enough" (2026, abstract) | a sharp criterion for one body |
| Lasting full copies divide a process (4) | the copy never acts back | Lean | a record ends the dependence on the past | Barandes 2023, section 3.7; Fine | partial records; why copies kick |
| The limit 2√2 needs one representation for all preparations, not only causal locality for configurations (5–7) | complex amounts; silence for sixteen separate starts | Lean; sixteen starts: proof | no choice shows at the other side for anything one can prepare | Barandes, CHSH preprint; Beckman and others 2001; Tsirelson | origin of the representation; existence of links |
| Phases and the joint number become definite if one representation serves all recombinations (8, 9) | signed amounts, one act per question | Lean | phases are what later recombinations have in common | Doukas 2026; Craig and others 2007 | which phases a law gives |
| Without further demands nothing singles out quantum theory (11, 12) | – | examples: Lean, finite | "representable" isn't "derived" | Navascués and others 2015; Dowker and others 2014 | the double fit and "strangers again" |

*Your comparison with OI's finite-horizon theorem.* It is right that OI already has such a correspondence (Main, section 3.4): every finite family of observer counts arises from a deterministic world and has a quantum representation. This is levels I and II, and it holds for every finite table in which no answer depends on later actions, S = 4 included. **The theorem you propose, read literally, is therefore true of everything:** a single fixed rearrangement of a few coins serves all acts and gives S = 4 [Lean `All.four`, `All.silent`]. It becomes a real claim if the representation must be *split*: each act appears in it only on the bodies that take part, for every start that can be made. This may be asked only of the description of what inhabitants count. Asked of the complete deterministic contents, it forces S ≤ 2. So a deterministic world with S > 2 must contain hidden influences that the description doesn't show. Section H has that form.

## B. What depends on what
"Weakest" means the weakest set *we have established*. Only rows marked *exact* are necessary and sufficient.

| Result | Weakest established conditions | Evidence | Unexplained part |
|---|---|---|---|
| **Joint structure of body and device** | S > 2 in the uncopied test ⇒ no own contents, if settings are independent, all runs are counted and nothing done to one partner reaches the other | [Lean, #2188] | what the joint thing is |
| … its form, in the plane | two counts per body, linear mixing, no negative chance, one law for both roles ⇒ S ≤ 17/8; with exactly 17/8 and "strangers again" ⇒ real quantum theory | [Lean `bridge`; some steps proof] | the chances of one body, the double fit (17/8), strangers again, two counts |
| **Measurement probabilities** | *square:* signed amounts, a counter that notices only the sum of what arrives, sum and difference, nothing lost. *(1 + cos)/2:* two counts, three turns of 60° reverse a body, start and question may be exchanged | [Lean; proof] | signs; two counts |
| **Measurement disturbance** | a copied way ends the return: 5/8 instead of 1. What comes back must differ by at least 3/8 | [Lean; proof] | why copies kick |
| **Reversible measurement** | in the plane: exactly 17/8 and "strangers again" ⇒ a second contact undoes the first | [Lean `bridge`; some steps proof] | both |
| **Retention of records** | a copy that isn't handed back; with returns, records in both directions are limited (¾V² + D² ≤ 1 at 60°) | [Lean, one-body limit assumed] | the one-body limit |
| **Relative phase** | fixed up to what no count shows, if one representation serves all recombinations | [Lean `same_counts`] | which phases occur |
| **History composition** | *adding:* a counter that notices only the sum, with signs. *Multiplying* for independent bodies: independent counts, and nothing beyond counted events | [Lean; proof] | signs; uncountable part |
| **Strong positivity** | all weights of combinations are counts (then *exact*); or: unlimited composition, no negative event, one case of destructive interference | [Lean `strong`, both; the second known: Dowker, Wilkes 2022] | why uncountable events may not be negative |
| **Bell violations** | an act on one partner changes the other's answers, and finds the right partner; sum of changes ≥ S − 2 | [Lean `budget`, `crowd`] | both |
| **Ceiling 2√2** | four routes: (a) signed amounts for pairs, nothing lost, silence; (b) one representation, silence for separate starts; (c) one joint number, two copies, a dark pair, two events not negative; (d) fitting comparisons (earlier) | [Lean, each] | in (a), (b), (d) the quantum form is in the amounts or rules; in (c) uncountable events |
| **Silence** | follows from own contents, from one joint number, or from acts that touch only their own factor; for definite contents with S > 2 only on starts that don't show the deciding digit | [Lean] | why such starts are all there are |
| **Membership in the quantum set** | gentle comparisons with the quantum rules for averages, any number of bodies; or one joint number for all series of sharp questions, strongly positive | [Lean `quantum`; Lean `commute` and proof] | the rules themselves |
| **Complete reconstruction** | in the plane: the list H1–H6 in section H. Three counts: open | [Lean core, proof] | as above |

**Are the demands found by the different routes one demand?** Two participants reached "nothing beyond what can be seen apart" from different sides, and the coordinator conjectured that five such demands are one. They aren't [Lean and proof, `UN/REPORT.md`]. *"Alike apart stays alike"* only **carries** rules from unlinked couples to linked ones; ordinary bits obey it. The second kind is *the double fit*; it is what makes the link in our test. Neither implies the other.

## C. The candidates compared
*Twenty candidates with all parts in `JT/REPORT.md`, corrected where the opponents found errors. R: return. U: uncopied test. "n": not defined there.*

| Candidate | The law in words | R | U | Silent | First failure |
|---|---|---|---|---|---|
| Quantum theory | yardstick, rules supplied | 1 | 17/8 | yes | – |
| Logs, one reader | each body keeps a list of all acts it heard of; dice follow the quantum rule | 1 | 17/8 | yes | none for one reader |
| Logs, two readers | the same | 1 | ≤ 2 | yes | U |
| Hand world | each body has an unknown hand that turns with contacts | 1 | ≤ 2 | yes | U |
| Elastic balls | momentum and energy | 1 | 1 | yes | U |
| Locks | keys run the latest contact back | 1 | 1 | yes | U; unseen note |
| Ages | used bodies never return | ⅝ | 1 | yes | R |
| Lossy marks | the old mark is wiped out | 1 from yes, 0 from no | 1 | yes | R |
| Reciprocal matter | reading one bit kicks the other | 1 (½ when copied) | ≤ 2 | yes | quantum numbers of one body |
| Ordinary waves | intensities, no single runs | 1 | ≤ 2 | yes | single runs |
| Last partner; turned device; third meeting | quantum contacts with a note about the partner | ¼; 1; 1 | 17/8 | yes | return; device turned between two contacts; third or fourth contact in a row |
| Mirrored devices, three counts | quantum theory with one handedness reversed | 1 | 17/8 | yes | three bodies in a loop |
| Coin world | the device's hidden coin decides whether the contact mirrors the body's mark | 1 | 13/8 | yes | second noted reading of one body; record together with return; U |
| Sealed partners | made by hand: link without return | ⅝ | 17/8 | yes | R |
| The S = 4 control; the 16×16 example | the setting acts on both bits at once | n | 4, own questions | **no**, if the act is used twice | silence |
| Names and calls | every act is called out to all; the namesake listens | n | 4, own questions | **no**, if answers are kept | silence |
| Law L (#2150) | each body carries an endless string of hidden digits; each contact uses one digit and shows only a sum | n | 9/4, own questions | yes, all finite plans | has no turns and no return |
| World Z (#2180) | two bits, lossy; pairs supplied | n | 4, own questions | yes for its contacts | links can't be made inside |
| Pairs W_t (#2183) | list of sources with quantum couples | n | quantum couples | yes | negative chance after two contacts |

**Outside, inside and what connects them**

| Candidate | Outside (complete world) | Inside (what inhabitants count) | Connection | Supplied, essential |
|---|---|---|---|---|
| Logs | complete lists, own dice | all quantum counts for one reader | Lean | quantum rule in the dice, endless memory, clock |
| Hand world, balls | hands or velocities are definite | fringes, full return | proof; Lean for the collision | spread of hands; clicks and store |
| Locks, ages, lossy | the old mark exists, or is wiped | either note or old answer | Lean, finite (#2188) | stock, names, wiping |
| Coin world | mark and hidden coin are definite | full return, S = 13/8 | Lean | marks, coin, copier's kick |
| Last partner | partners' names | quantum until they meet again | Lean | quantum contacts, the note |
| Names and calls, control | every act reaches the partner | fair answers, until a used digit shows | Lean, finite | table of answers, even start |
| Law L | every act reaches the partner | S = 9/4, no message | Lean (#2150) | even endless strings, contact that uses each digit once, who meets whom |
| Quantum theory | disputed | all counts | – | everything |

**Three origins of "a copy and a full return exclude each other"** (+ supported, − excluded, ? unresolved)

| Candidate | In the law | Hidden and protected | Made by the contact |
|---|---|---|---|
| Logs, hand world, balls, locks | + | + | + |
| Coin world | − | + (only while the coin is unseen) | + |
| Ages | + | + | − |
| Lossy marks | + | − | + |
| Reciprocal matter | − | + | + |
| Control, W_t, sealed partners | *doesn't apply: made by hand or without this contact* | | |
| Quantum theory | ? | ? | + |

*Both halves of your hypothesis about operations.* Impossible: keep an exact copy and have the full return. That holds in the locks as well. Still possible: full return, *and* what will return can already be seen while the two are apart. On our list only quantum theory (also with labels) has both. The coin world has the second half but not the first: whoever sees the hidden coin keeps a record and has the full return.

**Joint tests**

| Question | Outcome |
|---|---|
| Does return force a link? | No. The locks have full return and the right direct look, the coin world has full return and the right crosswise look; neither has a link. Both looks right in the same couple force one (free choices, two separate readers) |
| Does a record end both? | It ends interference (a fact about the contact) and it ends the link (this follows from silence: a partner can't be linked equally strongly with two holders) |
| Can U show something stronger than quantum theory? | No. With its settings, silence, and a pointer that sorts the bodies like prepared ones (¾ and ¼ of the runs), give at most 5/2 for *any* second device question [Lean `silent_ceiling`]. To look for more, ask the body along 30° and 90° |
| Does the third body decide? | For worlds with notes no; for the mirrored world and W_t yes |
| What is enough on our list? | Return, U above 2 and the same law for a third body leave quantum theory and worlds with notes that show later |
| One law for everything? | Only with the quantum rule supplied |

## D. Lean register
Independent audit by LX, who wrote none of it: more than thirty files recompiled from clean copies, standard axioms only, no gaps. Four sentences in reports said more than their theorem; all are corrected. *Exceptions:* `Silent`, `Made`, `disc` and the added examples are LX's own work, and `Coin` came after the audit. Another participant (EX) recompiled and attacked them: the theorems are right; three sentences about the coin world were changed. `D1/Bridge`, `BridgeNote` and `Loop` came last of all; LX audited them separately: right, and no quantum conclusion about linked bodies is hidden in a premise; but the one-body rule is put in whole, and one premise wasn't needed. Levels: 1 assumptions give the result; 2 a stated model meets the assumptions; 3 the model contains the physical acts; 4 counts of inhabitants show it. Files in the folder of the named participant.

| Statement | Name, place | Level | Applies to | Gap |
|---|---|---|---|---|
| S(v) = 1 + 9v/8; above 2 exactly for v > 8/9; no own contents | `S_v`, `above_iff`, `chain`: F1/Bridge, Chain | 1, 2 | quantum couple with lost coherence | many helpers by recursion |
| With other directions every v > 0 gives S > 2 | `no_threshold`: F1 | 1, 2 | the same | – |
| Table after one contact: S ≤ 17/8, with equality the quantum table | `bound`, `full`: D1/Full | 1, 2 | bodies in the plane | – |
| **Quantum chances of one body + composition rules on counts + 17/8 + "strangers again" ⇒ every plan, any number of bodies, is real quantum theory, up to mirroring all bodies** | `bridge`, `met`: D1/Bridge; the world "last partner" keeps all other rules: `note_all_but_P5`: D1/BridgeNote; a contact that merely reads keeps all rules but 17/8: `lossy`: LX | 1, 2 | the same | all directions; "turn, then ask"; readings, notes and decisions in mid-plan; several turn angles |
| Its second half: what sure starts do at a contact fixes all plans; only one theory | `all_plans`, `only_one`: D1/Rigid | 1, 2 | the same | – |
| Mirrored devices: chance −3√3/32 at a loop of three | D1/Loop | 2 | three counts | that no third world exists: proof |
| 17/8 without "strangers again" isn't enough | `all_but_cross`, `again`, `not_world`: DX/Note | 2 | world "last partner" | – |
| Rules with gentle comparison ⇒ quantum tables, any number of bodies, and conversely | `quantum`, `largest`, `of_state`, `sign`: LF | 1, 2 | all three counts | linear averages and the quantum product stand in the definitions; result is a state times the share of runs |
| Square, pairs only, strong positivity from signed amounts | `strong`, `converse`, `three_ways`: E1 | 1, 2 | balls for one body | whole-number combinations; the rest proof |
| S ≤ 2√2 from silence as seen in the joint run | `silent_seen`, `made_seen`: LX/Silent, Made | 1, 2 | pairs with signed amounts | amounts for pairs supplied |
| Two copies and a dark pair ⇒ S ≤ 2√2; even p² + p′² ≤ 4 for its two halves | `quantum_limit`: F2; `limit_any`: FX; `disc`, example `meets_all`: LX | 1, 2 | one joint number | events can't be counted |
| Closure with destructive interference ⇒ strongly positive; closed class with a joint number ⇒ S ≤ 2√2 | `strong`: FX/ClosureFull; `no_partner`: FX/General; example `no_partner_met`: LX | 1, 2 | unlimited composition; no event negative, also those nobody can count | known theorem, elementary proof |
| One joint number for series of sharp questions ⇒ commuting questions | `commute`: F2/Words | 1 | sharp questions | acts not covered |
| One representation, silence for separate starts ⇒ S ≤ 2√2; same for all readings ⇒ product form up to a common first step | `ceiling`; `family_factors`: D2; example `product_acts`: LX | 1, 2 | level III | representation assumed |
| S − 2 ≤ changes after parting; link needs an address | `budget`; `crowd`, `address`: D2 | 1, 2 | any contents | sentence on shares of runs: proof |
| Silent from every complete start, no dice ⇒ S ≤ 2; false with dice | `silent_no_dice`, `dice_four`: LX | 1, 2 | laws whose first act has no dice | free choices, each side asked once |
| One reader can't exclude own contents | `one_observer`: E2/Log; `observer'`: EX | 1–4 | world of logs | endless memory |
| A copy divides until handed back | `copy_divides`, `undone`: E2 | 2, 3 | the same | – |
| S ≤ 5/2 for the uncopied questions | `silent_ceiling`: JT | 1, 2 | all silent theories | groups ¾, ¼ assumed |
| S = 3p′ − 7/8 from the crosswise look | `tie_looked`: UN/Look | 1, 2 | couples sorted by the device's answer | groups count as unlinked couples; pointer averages ½ |
| Full return, also after the crosswise look, with own contents and S = 13/8 | `Coin`: IC | 2 | coin world | two kinds of matter; looks and copier by hand |
| One rearrangement for everything, S = 4 | `one_to_one`, `four`, `silent`: UN/All | 2 | your proposed theorem, literal form | – |
| Audit of last round | `no_long_row`, `no_quarter`, `starts_weighted`: LF | 1 | FH/First, CX/Starts | the reading of `fair` falls |

**Premises of `bridge` in words.** No chance is negative. Before any contact each body counts for itself, with (1 + cos)/2. Starts, and questions after one contact, enter only through two averages. The chance is a polynomial in the final questions. A turned fresh body is a fresh body. Bodies that don't take part are independent. One law holds for all pairs. Asking along the contact's axis before or after is the same. A body sure along this axis keeps its answer and hands it to the pointer. (That a reading wipes the average at right angles follows [Lean `wipe_free`, LX].) If touching a fresh device with a fresh helper counts like a weighted sum of direct questions, it does so for a used device too. "Strangers again". Exactly 17/8. All rules are asked for all directions.

**Only on paper:** for the plane, that the list of acts reaches all directions, and that readings in mid-plan can be postponed; the classification for three counts except the loop; the steps from the crosswise return to 17/8 and from H2 to the one-body rule; K steps need K contents; sixteen starts suffice; the exact limits for one copy; the meaning "countable events exclude no silent table". **None** of these theorems derives its main quantum premise from a law.

## E. Strongest attacks

| Target | Strongest attack | Outcome |
|---|---|---|
| D1: 17/8 fixes every plan | a world with a memory of the last partner | fell; second demand added. A second such world defeats the weaker demand "contact twice returns every start" |
| D1: `bridge`, last addition | is the result hidden in a premise, above all in "strangers again" or the one-body rule? | stands for what it says: composition is derived, the single body isn't; one premise fewer |
| D1: three counts | mirrored devices | survives two bodies, falls at a loop of three |
| D2: names and calls are silent | keep earlier answers; close a loop of first meetings | fell |
| D2: crowd theorem | let devices know their place | wording narrowed; theorem stands |
| E1: one demand for the square | counts that are squares without signs | fell; signs added. Exchange turned out unnecessary for the limit |
| E2: logs and a common clock | a clock that counts far acts leaks | repaired |
| E2: one reader | S = 4 works the same way | so the theorem selects nothing; said openly |
| F2: nothing less is enough | plans that choose by an answer | narrowed; two results became stronger |
| F1: tie between return and S | a pointer that is turned by chance | reading withdrawn |
| LF: is the quantum rule hidden in the definitions? | read every definition | yes, openly; "reconstruction" |
| UN: are five demands one? | – | no |
| Joint conclusions, first part (critic IC) | a world with own contents, full return and no note; notes that pass return, 17/8 and the crosswise look | two conclusions replaced (double fit; what the crosswise count can do); target theorem survives with a sharper H4 |
| Draft of this text (critic IC) | the locks and a single reader against the verdict and the first step | 18 changes, among them demand 2, the proposed first step and four answers; verdict and target theorem stand |
| This text (final reader FR) | the evidence named for the main theorem, one false sentence (5/2), and what would count as a clear negative | ten changes; verdict stands |

*Attacks that failed:* no error in any Lean theorem; no number of the 17/8 calculation changed, apart from one label; no negative chance was found in the class of point 3; no hidden imaginary part rescues S > 2√2 against two copies.

**The coordinator's sealed expectations** (SHA-256 `f202ca2d5b7dda6fadeef0b12aec4547ba78df3ba604cf71b15cc7b01ee661c4`, text in `coordinator/ACCOUNT0.md`). *Held:* S(v), the best S for every v, 8/9 not universal, time and space independent in general, no law without the quantum rule, no derivation of the histories rule. *Better than expected:* a complete classification of the plane class (given a 25 % chance). *Fell during the round:* the single demand, the five demands as one, 17/8 alone, return as the source of the link.

## F. Literature
*Searches by one participant; "not found" is weak evidence. Sources and links: `LIT/LITERATURE.md`, `LIT/HISTORIES.md`, `LIT/BARANDES.md`.*

| | |
|---|---|
| **Known before** | the square from parallelograms (Jordan, von Neumann 1935 [memory]); only pairs interfere (Sorkin 1994); amplitude rules from two numbers per history (Goyal, Knuth, Skilling 2010), where a second body needs an extra postulate; 2√2 from one strongly positive joint number (Craig and others 2007), and that such tables, if plans that choose the next question by an answer count too, are the almost quantum ones (Dowker, Henson, Wallden 2014); strong positivity from composition (Boës, Navascués 2017; Dowker, Wilkes 2022); from two copies S ≤ 2.883 (Henson 2015); records and division of two readers (Fine); local theories with complete lists (Raymond-Robichaud 2017 [memory]); quantum theory from single-body tables, qubits and one *continuous* contact (de la Torre and others 2012); sorting one partner by different questions to the other |
| **Measured** | the nearest relative of the uncopied test, one chip, no runs left out, the second reading adjusted to the first answer: S = 2.30 ± 0.04 (Vlastakis and others 2015). Our exact settings weren't found. Terms from three paths at once: none seen to better than one part in 10,000 of the pair term (Kauten 2017) |
| **Barandes** | no published criticism of the step (29)→(30) found. Nearest to level III: Doukas (December 2026) *assumes* one compatible representation and gives an example where none exists. A note of 28 December 2026 says that indivisibility isn't enough (only the abstract was readable) |
| **Almost quantum** | violates information causality (October 2026). That principle doesn't single out quantum theory either |
| **Close, different** | droplets in a simulation, S ≈ 3.15, and up to 2.85 after the coupling is cut (August 2026): the settings are already present during the coupling, so choices aren't independent |
| **Possibly new, modest** | the limit from two copies and three weights; 17/8 as the largest value for bodies in the plane, and uniqueness with a contact in whole steps; the crowd theorem in this form; silence on a few makeable amounts; S − 2 as the least change an act must make at the partner; worlds with a postponed note. We searched little for the first three |
| **Not found** | a published common origin of interference in time and links in space; a discrete counterpart of the theorem for continuous contacts; a reason for strong positivity of the kind "otherwise an inhabitant could …" |

## G. R1 to R6
Nothing is promoted, and none of the six is removed.

| | This round |
|---|---|
| R1 exact questions | related: in the plane a question with one sure answer is reached exactly after one contact; no derivation |
| R2 sharp cells | untouched |
| R3 reversible records | **split in two**: an uncopied contact can be undone completely, and nothing is remembered once the link has ended. Both can be tested by counting, the second completely only if a limit on memory is known |
| R4 strong links | **reformulated**: in the plane it is the double fit, a count at one couple (17/8). Given the other rules, the crosswise return p′ = 1 says the same. Not explained |
| R5 three balanced questions | related: with a contact that runs back and nothing beyond tables, two counts per body are impossible [Lean `room`]. At least three, or a joint property |
| R6 no undetected differences | **better understood**: as "alike apart stays alike" it carries rules to linked couples but creates none; it is false in quantum theory with real numbers and true with complex ones |

## H. What to do next

**The earliest remaining obstruction** is *the double fit*: one uncopied contact after which the device's direct answer and its crosswise answer both fit the same body, in a world that also keeps records. The link, its limit from makeable pairs and the test of uncountable events all need the crosswise question, that is, bringing the alternatives of a used device together again. Interference of one body needs less. Right behind stands "strangers again".

**The sharpest target theorem we can support** (your proposal, made non-trivial):
> A deterministic world gives its inhabitants blank bodies, a turn by 60°, one contact, looks, records, and decisions by records. In counts:
> **H1** starts are independent, and an act shows in no count of bodies that don't take part. **H2** two averages fix everything one body shows; three turns reverse its answer; start and question may be exchanged. **H3** the contact leaves the body's answer along its axis alone and hands it to the pointer; every look is such a contact. **H4** (a) every group sorted by an answer, the uncopied pointer included, counts like a prepared one; (b) two bodies, one of which never gives one answer to a question that can be built, behave in every later plan as if they had never met. **H5** the same for all bodies, used ones included. **H6** if the device, asked crosswise by a helper, says "no", the body comes back in every run after meeting the device again.
> *Then one quantum representation with real numbers serves every plan, in time and between bodies, and in it each act touches only those who take part.*

Status: in Lean, apart from a few steps on paper (section D), if 17/8 stands in place of H6 and the one-body rule (1 + cos)/2 in place of H2. From H6 to 17/8, and from H2 to the one-body rule: proof. H4(a) excludes the coin world, H4(b) the worlds with notes. H6 alone replaces the number 17/8 only beside them. H4(b) can't be tested completely unless a limit on memory is known. Missing: a law that gives H4 and H6 without containing the quantum rule, and the version for three counts. The word "deterministic" does no work in this proof; it states OI's aim, and it matters for the bound below.

| Rank | Question | Importance | Can it be settled? | What it would explain |
|---|---|---|---|---|
| 1 | **Double fit and strangers again.** Can a deterministic law give both, for its inhabitants? *First the lower bound:* couples need something that tells who met whom; strangers again demands that it never shows once the link has ended. What must a deterministic world carry to do both? *Then the search,* from the two nearest worlds: the coin world (full return, no note, wrong direct look; two kinds of matter, made by hand) and law L (S > 2, proven silence, no return) | highest: the one point where all routes meet, and where OI's "hidden but not lost" could do real work | fair: small laws can be counted; lower bounds on what must be carried look provable (first ones exist: an address growing with the crowd, as many contents as phase steps) | origin of links and of undisturbed return together, or a clear exclusion for a large class |
| 2 | **Three counts with joint properties.** Finish the classification for bodies like a real spin | high | good: same methods, Lean | whether complex quantum theory is singled out in the same way |
| 3 | **Why should a used device be examined like a body?** Chance of "evenly spread over these histories" proportional to the double sum | high for histories | uncertain | strong positivity, hence 2√2 |
| 4 | Signs: what, besides momentum, makes contributions cancel? | high | uncertain | interference of one body |
| 5 | The reading of the theorems by a human specialist | high for trust | needs your decision | – |

**Recommendation: rank 1 with rank 2 in parallel.** Rank 1 is the physical question, rank 2 a solid mathematical one that doesn't depend on its outcome.
- *First of all, on paper:* an earlier theorem already bounds what must be carried. Suppose a deterministic world, into which nothing unknown flows, gives S > 2 in every run whatever happened before. Choices are free, and nobody who keeps all settings and answers sees the other side's choice in his own counts. Then n runs need at least 2ⁿ possible hidden starts [Lean `budget`, #2150]. In such a world H1 to H6 give these runs. So **a closed stock whose whole contents, helpers and blanks included, can start in M ways passes the test at most log₂ M times** [application: proof, attacked by FR, wording narrowed]. A closed finite deterministic world therefore can't meet H1 to H6 for all plans. It isn't excluded if only a limited number of runs is ever made: the bound leaves room for one run per hidden two-valued digit, but doesn't show that such a world exists. Open is what must be carried beyond this number: what finds the partner, and why it never shows.
- *First step for the search, cheap:* in one law, count (0) one body read twice with notes; (1) the uncopied test with two readers who don't meet, both direct averages and both with the helper; (2) contact twice; (3) the crosswise return; (4) contact, turned device, contact. Only (1) excludes own contents; (2) to (4) look for notes. Notes can hide longer than any such list.
- *What would count as success:* a law stated without amplitudes or a table of quantum chances, that gives the return and 17/8, and for which "strangers again" is *proved* for all plans. A world that looks up the quantum rule in a log doesn't count.
- *What would count as a negative:* clear, if whatever is carried must already fix the quantum chances of all later plans, as a log does. Only partial, if contents must grow without limit: law L has such contents already. For closed deterministic worlds and endless runs the first point already shows this.
- *Prospects, as guesses:* a law of this kind: unlikely, perhaps one in twenty. A clear theorem on what it would have to carry: better than even. Rank 2: about even.

**Asked of you:** (a) whether rank 1 and rank 2 may be started; (b) whether this round is accepted as complete; (c) as before, whether a human specialist may be asked to read the theorems. Nothing of the next step has been started.

## The thirty-three questions
1. **Which joint body–device behaviours survive the first classification?** In the plane S can lie between −1/8 and 17/8 if losses are allowed; only values above 2 are links. With a contact that runs back and one joint property: 8 of 512 patterns, with S = 17/8, 1 or −1/8, all parts of quantum theory [Lean for the list; the reduction to it proof].
2. **Which survive a third body?** With 17/8 and "strangers again": only real quantum theory. With three counts, nothing beyond tables, 17/8 and a contact that runs back: quantum theory; the mirrored world falls.
3. **Does quantum theory emerge uniquely in an independently motivated class?** Uniquely yes in the plane, given exactly 17/8 and "strangers again". *Independently motivated* only in part: "two counts", the double fit and "strangers again" are strong and unexplained.
4. **Which assumptions contain quantum structure?** Two counts with (1 + cos)/2; the exact 17/8; signed amounts for pairs; one joint number for excluded questions; gentle comparisons with the quantum rule for averages.
5. **Does a genuine rival survive?** None that passes return, 17/8 and repeated meetings. Quantum theory with notes survives every *finite* list of tests. For three counts with joint properties we don't know.
6. **Is the coherence-dependent 17/8 calculation confirmed?** Yes, independently, twice, with one correction to a side result (v > 7/9 belongs to 60° and 120°).
7. **Can its derivation be verified in Lean?** Yes, done, from the contact to the exclusion of own contents.
8. **What mechanism makes the joint relation?** Not found. It must produce the double fit, and it must act on the partner and find it.
9. **Can it arise from a classical law?** The double fit: not obtained from any classical law. S > 2 by itself: yes, by an influence that finds the partner (law L, table supplied).
10. **What determines the loss of coherence?** How well the two alternatives can be told apart by what was copied; exactly the overlap of the two marker states, for a marker that reads only the pointer and starts in one definite state [Lean]. This uses the quantum rule.
11. **Can a measurement be reversed while usable information is kept?** A full copy and a full return: no in quantum theory; among our worlds yes only for ordinary bits and, for somebody who sees the hidden coin, in the coin world. Partly: yes, within a limit. Asking the copy crosswise and *using* the answer brings the old answer back in every run; the copy then no longer tells the way.
12. **Which restrictions are essential?** That a copied way ends the return. What must stay possible: the full return, a direct look that sorts like prepared bodies, *and* a crosswise look that names a direction in which the body is sure. The bans alone are shared by ordinary worlds. Switching (one body decides whether two others meet) wasn't part of the classification; its role is unresolved.
13. **Composition of histories without quantum amplitudes?** Partly. The square and pairs-only follow from signed amounts; elastic balls give them for one body. Multiplying for independent bodies is ordinary independence, for what can be counted. Amounts for linked pairs are supplied.
14. **What generates relative phase?** Not explained. In balls a velocity plays the part. In general phases are fixed by counts once one representation serves all recombinations.
15. **Do indistinguishable histories explain interference without a quantum assumption?** Not alone. A recombination with signs must be added.
16. **One joint number across alternative contexts?** Yes, if pairs have signed amounts, the sides' acts can be exchanged, and each question is one act used alike in every context [Lean]. As a demand on separate tables it isn't derived.
17. **Can composition be justified physically?** For counted events of independent bodies yes. For events that can't be counted no.
18. **Does destructive interference with composition enforce strong positivity?** Yes, if composition is unlimited and no event, countable or not, has negative weight [Lean]. With countable events only: no.
19. **One mechanism for interference and Bell violations?** Not found. Interference of one body is possible without links; links need the recombination of a used device as well.
20. **What explains S > 2?** Necessary: an act on one partner that changes the other's answers, and an address. Sufficient physical cause: not found.
21. **What explains the quantum ceiling?** Conditionally, silence together with signed amounts for pairs, or with one representation. Neither half is enough.
22. **What prevents messages?** In quantum theory, acts that touch only their own part. In deterministic worlds, starts that inhabitants can't sharpen; law L shows that this can last for all finite plans with its one contact.
23. **What gives a link its reach?** Contents that were joined at contact and an act that works on the other partner; neither alone. No speed or distance enters our theorems.
24. **What excludes almost-quantum and stronger alternatives?** Gentle comparisons, or the plane list. A joint number for the four questions alone doesn't exclude almost quantum tables, however many copies are added [published]. One for all series of repeated sharp questions does [Lean in part, proof], with the quantum way of repeating put in.
25. **Does likeness survive every admissible composition?** Not automatically. Worlds with notes look alike until the same two meet again. In complex quantum theory yes, in real quantum theory not in the strict form [finite].
26. **One law for records, protected matter and inhabitants?** Logs do it for one reader with the quantum rule supplied. No independent law. And no observer was built, only a list of what he has seen.
27. **Richer outside, quantum inside?** Consistently possible; always was. With S > 2 an act on one partner must change the other's later answers. Necessarily quantum: no. Law L shows its inhabitants 9/4 without any message, and we know no law that forces quantum counts on them without the quantum rule put in.
28. **What survives without reversibility, finiteness, linearity?** The budget, crowd and silence theorems, for finitely many contents *per couple*; the exclusion of own contents; the limit from amounts. None assumes a finite *total* world. The main theorem `bridge` needs neither a finite world nor a contact that runs back; the rule (1 + cos)/2 for one body is its premise. Not: the count "two averages per body need a joint property", and the 512 patterns; both need a contact that runs back. Linearity of *mixtures* is used throughout.
29. **What is fully in Lean?** See D. On paper still: a few steps of the plane theorem, and two more in the form H1–H6; most of the theorem for three counts, contents per phase step.
30. **R1–R6 reduced or justified?** Not reduced. R3 is split into two testable demands, R4 is traced to one count in the plane.
31. **Progress for OI?** OI's hiding of information can explain silence. It can't by itself explain links: that is a theorem (Bell's, in our setting). For signs and for the missing memory between partners we only found no way; that is no theorem.
32. **Earliest remaining obstacle?** The double fit of body and device after one uncopied contact; directly after it, "strangers again".
33. **Most promising next investigation?** Rank 1 of section H, with rank 2 in parallel.

## Resources and limits
- *Computing:* 1,912 of 2,400 seconds, by participant in `cpu-summary.txt`. *Automatic checks:* 3 of 4 starts. *Participants:* never more than nine at a time.
- *Administration:* the acceptance of #2187 and #2188 is recorded there. The project board couldn't be reached. Still to be set by hand: #2189 and #2190 *waiting for owner*; #2183 to #2188 *accepted*.
- *Not done:* the table with four settings in which an unquantum candidate could exceed 2.598 was only proposed; world L wasn't rerun; three counts with joint properties weren't classified; eleven small Lean files were read but not recompiled by the auditor (others recompiled most of them).
- *Scope:* every negative statement refers to the class named with it. "No law found" isn't "no law exists".
