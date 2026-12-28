# Dependency map: from OI to quantum bits

*OI* here means the core idea: a whole with a one-to-one law on its states, seen by an observer inside. The framework's full list of assumptions is longer (Main §4.5); part F says what it changes. Marks: **Lean**; **paper** (checked by a second author unless noted); **model** (holds in some worlds only); **extra** (needs a further premise); **open**.

The common frame (like cells, chances, parts, laws, limits, laws that fit together) is written out in `PROOF.md`. "Exact question for a state": a question that this state answers with certainty.

## A. Five roads to quantum bits

| | Road 1 (earlier theorem) | Road 2 (gradual records) | Road 3 (alike in company) |
|---|---|---|---|
| Common frame | yes | yes | yes |
| Exact question for every sharp state | yes | yes | yes |
| Record for every sharp question | can be undone | can be undone | can be undone (stated as: seen of a whole that reaches all its states) |
| Sharp cell linked to nothing | yes | yes | *follows* |
| One strong link | yes (experiment) | *follows* | *follows* |
| Three balanced questions | yes (experiment) | *follows* | *follows* |
| One record gradual, with a quiet start | – | yes | – |
| Two general rules on procedures | yes | yes | *follow* |
| Alike alone, alike in company | – | – | yes |
| Conclusion: n quantum bits | **Lean** `two_facts_rules` | **Lean** `bits_of_gradual` | **Lean** `bits_of_company` |
| Quantum bits satisfy the premises | **Lean** `links_hold` | **Lean** `gradual_holds` | **Lean** `Qu.company_holds` |

### Shorter roads found in this round

| | Road 4: one question, one gradual record | Road 5: one question, one decision |
|---|---|---|
| Common frame | yes | yes |
| Exact questions | **one**; the others *follow* | **one**; the others *follow* |
| Extreme states reached from one another by laws that can be undone | *follows* | yes |
| A cell carries one bit | contained in the next row | yes: the even mixture of the two answers stays as it is under these laws |
| Unlinked cells | every *boundary* state | *follows* (extreme states) |
| Records | one; can be undone, gradual, with a quiet start other than the two answers | one contact, and one decision about it that can be undone |
| Strong link, balanced questions | *follow* | *follow* |
| Single-cell readings find everything | *follows* | **assumed** |
| Two general rules | – | – |
| Conclusion: n quantum bits | **Lean** `n_bits_of_five` (at most three numbers); paper (2) for any number | paper (2) |
| Quantum bits satisfy the premises | **Lean** `five_holds` | paper |

**Road 4 is the shortest.** Its five conditions are listed in `RESULTS.md` 1.

## B. From OI to each premise

| Premise | From OI? | What is missing |
|---|---|---|
| Like cells, groups | extra | the law treats cells alike |
| Finitely many numbers per cell | model | finiteness. Persistent resolution doesn't give it |
| Mixtures, linear chances | yes, if chance is ignorance of the hidden state | – |
| After a result, an ordinary state | yes, with the same reading of chance | – |
| Nothing done at a distance changes the chances here | extra; holds for local laws | no usable influence between separated parts (H-Bell, clause ii) |
| Equal mixtures stay equal beside other cells | *follows* on road 4 | – |
| A cell in a boundary state is linked to nothing; or: *a fully known cell has no memory* | extra | why is a cell never half known, and why can't it show that it remembers? |
| Exact questions | extra | idealisation. With finitely many hidden states only approximate for infinitely many questions |
| Perfect record | model: a copy onto a ready recorder | ready recorders |
| Laws fit together in company | extra; holds for local laws | what a law does to its cells and their links mustn't depend on further cells |
| Undoing of the visible pair | extra. OI gives undoing of the whole | nothing leaks into the rest: a wear-free finite apparatus, or a rest that ends in one fixed state |
| Quiet start, gradual | extra | a recorder that can be set not to record; laws continuous in time. **Finite additive worlds have no gradual contacts** |
| Decision without a trace | extra | additive laws can't decide; a law on bits that decides doesn't protect against every later use |
| Balanced start | extra | a one-to-one law keeps balance but can't create it |
| Influence without a signal | extra | needed for all roads (result 3), not explained |

## C. What each finding rules out

| Statement | Consequence |
|---|---|
| Hidden local parts with free choices can't meet roads 1, 2 or 4 (**Lean**, with finitely many hidden states; road 4 for cells with at most three numbers) | a hidden whole must give up one of these: no influence at a distance (the manuscripts give this up, without usable signals); choices independent of the hidden state; counting every run; one answer in every run; the conditions holding exactly |
| Additive laws and a balanced start give Bell values ≤ 2 or ≥ 3 (**Lean**) | the XOR lattice with additive readings can't reach 2√2 |
| Decisions without a trace need infinitely many sharp states (paper; core **Lean**) | a finite world can satisfy this only approximately |
| Without undoing: cells with m ≥ 4 numbers survive (**Lean**) | undoing, or something close to it, can't be dropped |
| Resolution + unlimited range + finitely many numbers contradict each other (paper) | the earlier line on persistent resolution can't be joined to the reconstruction as it stands |

## D. The earlier separate line: persistent resolution

| Arrow | Status |
|---|---|
| OI ⇒ persistent resolution | extra: initial reach, fresh supplies, no early helper; holds in a model for a chosen target |
| Resolution ⇒ any premise of roads 1 to 3 | **false** (counterexamples on paper) |
| Resolution on *sharp* states ⇒ infinitely many sharp states | paper |
| Resolution, shifts, coarse visibility ⇒ one real inner product | paper there, for signals, not states of cells |

## E. In words

The chain from OI breaks at its first link: OI, with chance as ignorance, gives mixtures and ordinary states after a result, and nothing that singles out quantum bits. The premises that are missing form four groups:
1. **Complete means complete**: a cell with a certain answer has no further links, seen or hidden. (On road 4 this replaces "what looks alike alone is alike beside others".)
2. **No trace**: a contact can be undone, and a contact that didn't happen has left nothing behind.
3. **Ready and quiet apparatus**: exact questions, recorders that can be set to record or not, contacts that arise gradually.
4. **Influence without signals.**

Groups 2 and 3 are conditions on *apparatus*, close to what a lasting observer needs. Groups 1 and 4 are conditions on *what stays hidden*. No common origin of the four was found.

## F. What the framework's full list changes

The table in part B asks what follows from the core idea. The framework has thirteen listed assumptions (Main §4.5; the numbers below are those of that list). None of the five conditions is among them. Three changes were examined.

| Item of the list | What it supplies here | What it costs here |
|---|---|---|
| separate sites, bounded coupling, nearest neighbours (viii to x) | a finite speed (`FORMATION.md`). If the neighbourhoods are the same in every state, also the premises marked "holds for local laws", as long as the parts are out of each other's reach | together with the next row: Bell values of parts out of each other's reach stay at 2 or below, if the neighbourhoods are the same in every state, each setting acts only on its own part and every run gives an answer on both sides (Main §3.3). Then the five conditions can't all hold for such cells |
| choices independent of the hidden state (xiv) | for the settings of a Bell test, "choices tied to the past" is no way out (`FACTS.md`). The item says nothing about choices of preparation (`WHOLE.md`) | see above |
| second-order form of the law (xiii) | the one-to-one law itself, which the core idea takes for granted here | – |

So the full list doesn't close the gap to quantum bits. It sharpens it: the setting on one side would have to influence the answer on the distant side, without a usable signal. The manuscripts propose neighbourhoods that depend on how the cells were prepared; whether such a law meets the requirements is open (H-Bell). What the other items contribute wasn't examined.
