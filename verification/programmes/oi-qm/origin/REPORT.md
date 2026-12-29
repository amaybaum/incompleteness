# A limit inside OI's own lattice law, and what it costs

*Report on the origin round, 29 December 2026. Research draft, no change to manuscripts or premises*

## In brief

**The question:** does OI supply the premises that the last round put in by hand, or does it contradict them?

**Answer: OI supplies none of them completely, and its assumption of a linear law contradicts the hidden store of the last round.** The next digit of a linear store can be foretold if law and inputs are known. OI's idea of connections that depend on the state escapes this, but its worked example loses the kick-back that the limit needs. By the stop rule of the plan, this conflict is the main result. No new work was opened on that store.

**The linear law offers something else, at a price.** It contains a limit on facts without any store, for observers made of the same matter, if no cell outside the records is known in both digits at the start. That last condition is a premise; OI doesn't state it. The price: such a world allows no decisions. On OI's lattice we also proved that the limit's mechanism can't be kept by a slightly non-linear law between nearest neighbours.

| Question | Answer | How sure |
|---|---|---|
| Do OI's assumptions supply the thirteen premises? | None completely; about half follow in part | two auditors, separately; then each checked the other |
| Does anything clash? | Yes. With OI's assumption of a linear law; with its reading of the cosmic horizon as a slow reservoir; and with its finite world, wherever "for ever" was asked | same; no clash with OI's two basic axioms |
| Is a store that follows OI's linear law any use? | No, if law and inputs are known. One running digit and a clock foretell its next digit | the forecast is proved in Lean; carrying the attack over to a piece of the lattice is by hand, with tests |
| Does a linear law with kicks back limit its own observers? | Yes. Of records that nobody knew at the start, at most half of the digits can be facts, at any time | proved in Lean, under the premises in section 2; the main idea is already published |
| Can such observers decide anything? | No. A linear world can't even form "if both digits are 1" | proved in Lean |
| Can a non-linear law between nearest neighbours keep the kick-back? | On a cubic lattice: no. If *j* acts on *i* as strongly as *i* on *j*, the law must be linear | proved in Lean for a prime number of values |
| Do decisions always cost the limit? | Probably, not proved. One explicit attack and small cases | conjecture |
| Where does the contact law come from? | It is forced if a limit is **demanded**, some contact exists and all local changes of a cell are allowed | proved on paper for linear laws and for cells with four states; small cases counted completely |
| Limit and repair in one world, with a faulty clock and key | One conditional statement with named gaps. Clean digits run out first | on paper |
| Must the store hold as much as observers can? | Yes. Both sides of the border are now in one Lean file | proved in Lean, re-run by the coordinator |

*Words used here.* A **record** is a pair of digits. A **fact** is a digit that can be found in two different cells, so that anybody can copy it. **The limit** says: of the two digits of a record, at most one can become a fact. A **contact** is a meeting of two cells that changes both. The **pairing** is the bookkeeping rule behind the kick-back: an influence of one cell on another always comes with an influence in return. **Mutual** means that *j* acts on *i* as strongly as *i* acts on *j*. **Linear** means: the new value is a sum of multiples of old values. A **store** is a hidden part that observers can touch only at one place, its **window**. A **key** is the part of the store that nothing changes. **Clean** digits have values fixed beforehand. A **plan** is everything observers do. The **lattice** is OI's grid of sites; each site acts on its nearest neighbours.

## 1. OI against the premises put in by hand

Two auditors compared the last round's thirteen premises with the papers, without seeing each other's work. Then each criticized the other.

| Premise of the last round | What OI says | Verdict |
|---|---|---|
| Matter is made of digit pairs with kicks back | the wave law pairs "value now" with "value before" | **follows** for the linear law; that only one digit becomes a fact needs the start premise of section 2 |
| Observers reach the store only at a window | observers meet the hidden part only at their boundary | half: the boundary follows, "facts arise only there" doesn't |
| The store is stirred between contacts | the horizon is a slow reservoir, practically frozen | **clash** with that reading; fast hidden motion is allowed elsewhere |
| The key is uniform and unknown | uniform counting is OI's default | follows as a default |
| The clock is out of reach | the law is fixed; a clock would be part of the state | extra |
| The store is closed | the wave law lets signals through both ways | **clash** with the linear law; one-way influence is allowed by OI's first condition |
| Protection for ever | the world is finite, everything returns | **clash**; a stated time is possible |
| The law acts without error | exact law | follows; noise needs a story of its own |
| Enough is hidden | OI counts boundary units and positions | **the auditors disagree** on what counts as outside, and whether anything large lies *behind* the horizon |
| A stock of clean digits | uniform counting of everything leaves none | extra |
| Kind of noise | not stated | extra |
| Three dimensions: common tick, right start, endless clean cells, way out | common tick yes; the world is finite | common tick follows, right start extra, the rest **clashes** |
| Observers can decide and copy facts | a linear law allows no decisions | **clash** with the linear law |

**A tension with OI's history condition.** The same digits can't both be protected and show a clear memory of the past to observers with little memory (proved). OI's condition as worded doesn't demand that; the way it is used for observed memory does. There is no contradiction if the hidden part has two sections, one that returns and one that protects.

**A repair that fails.** One auditor proposed a deep part behind the horizon that renews the boundary digits between contacts. It would have supplied several premises at once. The other showed that it breaks the argument in the GR paper that the action constant ħ depends on the boundary alone. That argument needs the deep part to stand practically still.

**The conflict with the linear law.** Let the store follow a known linear law, with inputs fixed beforehand. Then its next digit is a fixed combination of earlier ones, and an observer needs one running digit and a clock (Lean). If the inputs depend on what was read, more memory may be needed. In a three-dimensional example with 2,000 hidden digits, 18 readings were enough. If others feed in unknown digits, the attack gets weaker. On a ring of 16 sites it was right in 93 % of cases at one foreign digit per 10 steps, and no better than chance at one per step.

## 2. A limit without a store

Take a world with these properties:

1. every step is linear and keeps the pairing;
2. at the start, of no cell outside the records are both digits known.

**Result (Lean).** At any later time, however long and complicated the history, the facts about the records make up **at most half** of their digits. Here the world is divided once and for all into cells, and a fact is a digit fixed by one cell and also by a second one. Nothing is assumed about what observers can read in a cell. The same bound holds for all notes that use one digit per cell.

OI's wave law has property 1 whenever influences between sites are mutual (Lean). The two proofs are joined by hand, for a prime number of values.

**What this doesn't say.**

- *Property 2 is a premise about the start.* OI doesn't state it. One helper known in both digits is enough to break the limit.
- *It is an upper bound.* Nobody has shown that OI's fixed lattice law makes even one fact that lasts. Our simulations added copying contacts of their own.
- *It doesn't cover several cells taken together with both their digits.* Those can fix more than half.
- *It isn't quantum mechanics.* There is no interference and no violation of Bell's inequalities.

**The main idea isn't new.** Fankhauser, Gonda and De les Coves (2024, arXiv 2406.17581) showed for the same kind of law that observers who are part of the world can learn only quantities that don't disturb each other. Their paper derives the limit from the law, just as here. What we add: OI's lattice law belongs to this family; the form with facts in two cells; and the Lean proof.

**Two corrections we made on the way.** *First*, the coordinator's note allowed every fact to choose its own two places. A checker showed that this is false: with four cells in a square, one digit of a record can be spread along the rows and the other along the columns, and then both count as facts. The statement above was then proved. *Second*, one auditor found that anybody who looks at a site at two successive moments sees both digits. The arithmetic is right, but it describes an observer who writes notes *outside* the law. An observer made of the same matter needs a cell for each note, and each copy kicks back into the site. In a simulated diary such an observer learned one digit per seen site; the outside observer learned more than half of all digits. OI's own definition of an observer is the inside one.

## 3. The price: no decisions

**In a linear world nothing can react to a fact as a decision does.** The simplest decision, "do this only if both digits are 1", isn't a sum of multiples of digits (Lean). A digit can shift another one, but it can't choose between two contacts. So there is no choice, and no repair that acts only where there is damage.

**Can the law be made slightly non-linear?** Not between nearest neighbours.

**Theorem (Lean).** Take a law in which each site's next value is some function of its nearest neighbours, minus its value before. Let the digits have a prime number of values, let the couplings be fixed, and let no two neighbours share a neighbour, as on the cubic lattice. If all influences are mutual, every one of these functions is linear (a constant may be added).

*The reason in one sentence:* how strongly *j* acts on *i* can depend only on neighbours of *i*; if influences are mutual, it can also depend only on neighbours of *j*; they have none in common, so it is constant.

This cuts both ways:

- **For OI's assumptions.** The papers list linearity as an assumption of its own. On this lattice it follows from mutual influence, together with two things the papers already use: no site acts on itself, and only nearest neighbours act. So one assumption is exchanged for another. Whether the new one is better founded is open.
- **Against a simple way out.** With a longer range non-linear mutual laws exist. The auditor found one. If observers can use its contact freely on records, it opens a record completely, both digits every time. Whether a lattice with that law lets them do so wasn't shown. OI's own example of state-dependent connections isn't mutual, so our argument gives no limit there.

**So a dilemma is likely, not proved.** On this lattice a mutual law must be linear, and a linear law allows no decisions: both proved. That *every* law with decisions loses the limit is a conjecture. For it speak the attack just named and small cases: adding one non-linear contact to the pairing contacts gave every even rearrangement of the states in the cases tested, and with that both digits.

**What would be needed.** A coupling may depend only on digits that are already facts, or that no record can touch. OI doesn't contain that sentence. In our earlier models it was written in by hand.

**Quantum mechanics has both**, a limit and contacts that allow decisions. Which of its properties makes this possible, and whether OI can have it, is a question for the next round.

## 4. Where the contact law comes from

One investigator asked which contact laws are possible at all. Demands: observers can read, some contact exists, and *there is a limit*.

- **Linear laws, all local changes of a cell that keep its pairing allowed.** There are only three kinds: no contact; pairing; or one-way copying, which destroys the limit. For two values all cases were counted twice, with independent programs: 6 groups of laws, and only the pairing group has both contact and a limit.
- **Cells with four states, linearity not assumed, all rearrangements of a cell allowed.** Again only the pairing remains. This uses a published classification, quoted from memory; a second investigator filled in one missing step.
- **Other sizes, all rearrangements allowed.** Two or three states are too few. With five or more, any contact destroys the limit (with quoted theorems).
- **Fewer local changes.** What seems to matter is that observers can ask two different questions of a cell. This was shown only in small cases. If only one digit can ever be asked for, it can be copied freely, and the other stays idle.

**Plainly: if a limit and all these local changes are demanded, the pairing is forced. The limit itself is put in here.** So are reversible laws, an unknown start, and helpers of which only one digit is known. For OI this route isn't needed, since its wave law supplies the pairing directly.

## 5. Limit and repair in one world

The builder joined the explicit store of the last round with repair, and let the clock and the key fail at times. *Under the stop rule this is recorded as a result about a possible world, not about OI's.*

- **Price of a fault:** each digit that comes out wrongly, twice, or not at all costs the limit at most one digit. The critic found the first proof wrong and gave another one for the same result. It holds if the places of the faults don't depend on the key.
- **The clock is the weak spot.** A single flipped high digit can throw it back by thousands of steps. It must be repaired.
- **The hidden key can be repaired** by comparing copies. The differences show only the noise. But a failed comparison writes a raw key digit into the waste, so this waste must stay inside the store.
- **Joint statement.** The *limit* is proved up to a time proportional to the stock of clean digits, for two-valued digits and under the named premises. That the *record* stays readable is assumed, not proved.
- **Example with assumed constants:** 236 digits outside, a million steps, about 14,000 hidden digits, and about 240 billion clean ones. **Cleanliness is the scarce thing, not secrecy.**
- **Heaviest premise:** only contacts fail, so clean digits don't spoil while they wait. If they do, the long life is lost.
- **Other gaps:** bringing fresh digits from one window to all places of a record; error-free inner work, which is quoted from the theory of coded calculation; and for more than two values, a contact that happens twice.

## 6. The border in Lean

One file now proves both sides for the same world and the same observers:

- some stores with slightly more hidden bits than observers hold protect a record against **every** plan;
- **no** store with slightly fewer protects, whatever its law. A suitable plan opens the record almost surely.

*Example:* observers and everything else outside hold 1,029 bits, for a million steps. Some store of 1,120 bits limits every plan to a chance of 1/2 + 1/128. Against every store of 1,022 bits some plan succeeds with a chance of 0.998.

*By hand:* the hidden start is uniform; observers know the law, have the window to themselves and can compute without limit. Between the two sides a gap of roughly 100 bits remains open. The example is about one chosen record at one chosen time.

## 7. Checks

- The two auditors worked separately and then criticized each other. Each found points to correct in the other's first report.
- The contact-law result was checked by the builder, who recounted the six groups with an independent program. The joined store was checked by the critic, and the coordinator's proofs by the Lean investigator, who read them and their stored outputs without re-running them.
- The coordinator re-ran the border file and wrote the others: `Border.lean`, `Linear.lean`, `InWorld.lean`, `Dilemma.lean`. All pass without gaps, on Lean's three standard axioms.
- Not checked by a second person: the corrected statement about facts (it is checked by Lean), the critic's new proof for the price of a fault, and the filled-in step for four-state cells.
- Classification theorems and results on coded calculation are quoted from memory.

## 8. Forecasts and outcome

The coordinator's forecasts were sealed before the first returns.

| Forecast | Outcome |
|---|---|
| A linear store protects nothing | right, if law and inputs are known; the forecast of its digits is proved in Lean |
| OI's second-order law supplies the pairing, and with it a limit without a store; price: no decisions | right, with one more premise about the start |
| History condition against the store: extra structure, no contradiction (7 in 10) | right |
| Window compatible, but not derived (7 in 10) | right |
| Contact law forced under strong demands (7 in 10) | right, with strong demands; the limit is one of them |
| Joint statement with faulty clock and key (4 in 10) | conditional statement with gaps |
| Attack at ratio 1 in full in Lean (7 in 10) | right |

**Not foreseen:** that mutual influence forces linearity on the lattice, and that a proposed repair clashes with the derivation of ħ.

## 9. What went wrong

- The first pull request (#2110) was opened by mistake from an older branch of the same name that belongs to another session. That branch wasn't changed; the draft was closed and replaced by #2111.
- Four statements were wrong at first and were corrected in cross-checking: one auditor's repair at the horizon, the same auditor's reading of observed sites, the coordinator's wording about facts, and the builder's proof of the price of a fault.
- An earlier draft of this report called the dilemma of section 3 proved. The final reader corrected this and thirteen other points.
- Several small programs had faults on the first run (wrong sign, a failed control, one run out of time). Those runs don't count as evidence.

## 10. Recommendation

**Close the line "hidden store under OI's lattice law".** It clashes with that law. The store remains a proved model of a possible world.

**Continue with one law for everything.** It is simpler and closer to OI. Its open problems are lasting facts, decisions, repair, and the premise about the start.

**Proposed next round: can one law for all cells give lasting facts and decisions, and still keep the limit?**

1. **Lasting facts.** Can OI's fixed lattice law make even one fact that lasts, starting from half-known cells?
2. **Decisions, for.** A contact that works only if several copies of a digit agree, so that only facts can steer it. An adversary tries to fake the copies. *Small cases already speak against this, if observers can use the contact freely on all cells.*
3. **Decisions, against.** Prove that decisions and limit exclude each other, for a class of laws named beforehand, or find an exception. Lean for the smallest case.
4. **Compare with quantum mechanics.** Say which property lets quantum contacts have both, and whether OI's visible part can have it. This joins priorities 1 and 4 of the overall status.

**Cost:** at most 60 minutes, 900 processor seconds, six participants, in its own guiding draft, without manuscript changes. This round used about 20 minutes and 235 processor seconds, with six participants.

**Stop rule.** The line ends if, in the class named beforehand, either a proof shows that decisions and limit exclude each other, or every constructed contact is opened by an attack whose cost doesn't grow with the number of copies. If task 1 fails, tasks 2 and 3 are only recorded. No result either way is reported as open.

**What a "no" would mean:** within the class examined, a world of definite digits with one law can't have both deciding observers and a limit that comes from the law alone. OI would then need a further principle at this point, and we could say which.

**For the manuscripts (nothing changed now).** The exchange of linearity for mutual influence could later go into the Substratum paper. I suggest waiting for the next round and an outside check.
