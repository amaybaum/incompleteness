# Round 4: why should readings of single cells reveal everything?

**Plan for approval, 28 December 2026.** No research in it has been started. It builds on Round 3 (#2079, draft pull request #2080, commit `6769c7b0f`) and Round 2 (#2077, #2078).

## 1. The question

The three-condition theorem of Round 3 uses this assumption:

> **Single-cell readings are enough.** If two states of a group of cells differ, the difference shows when each cell is read separately and the answers are compared.

The blank recorder and the whole theorem depend on it. Is there a physical reason for it, or a weaker condition with a better reason?

**What a negative answer already covers.** Real quantum bits break this assumption, although their observers measure, remember, predict and undo records just as well. So being an observer inside can't be the reason by itself. This round doesn't ask that again. It asks **which additional physical fact is needed, and how plain it can be**.

## 2. What we already have

| Known | Source |
|---|---|
| The assumption can't be dropped: real quantum bits meet the other two conditions | Round 3 |
| World T (bits that carry a direction) breaks it too, in a different way | Round 3 |
| "Leave out what nobody inside can notice" doesn't give it. In real quantum theory one contact makes the missing difference visible | Round 3 |
| Earlier surveys in this project found only partial physical support for it in the literature | #914, #1217 |

**Three remarks that shape the plan.** They come from comparing existing results. Critics check them first.

1. **The two lists probably describe the same worlds.** The six principles of Round 2 give exactly the states of n quantum bits, and there single-cell readings are enough. So for groups made of cells, the assumption should follow from the six principles. If so, it isn't an extra price. It is another way to pay for the blank recorder and principles 4 and 6.
2. **The assumption has two other faces.** It should be equivalent to "every state of a group is a combination of separately prepared cells", and to "the numbers needed to describe a group multiply". A reason for one of these would do.
3. **Real quantum bits and world T fail for different reasons.** Real quantum bits describe a cell with an even count of numbers. World T breaks a rule from Round 3: *a law that leaves all separately prepared cells unchanged does nothing at all* ("nothing covert"). So two weaker facts might do together what the assumption does alone.

## 3. Four investigations

Nobody may assume quantum theory or complex numbers.

### A. Can two plainer facts replace the assumption? (main target)
- **Conjecture to prove or refute:** exact questions, principles 3 and 5, recording contacts that add no uncertainty, "nothing covert", and "a half turn is one step done twice" together make single-cell readings enough.
- If true, the theorem for quantum bits would need no assumption about readings of groups.
- **Watch for:** half turns were built from the blank recorder in Round 2. The proof mustn't assume the blank recorder without saying so.
- **Strongest expected counterexample:** a world that mixes features of world T and real quantum bits.

### B. Does it come from how the world is built?
- **Idea:** in a hidden world whose full configuration is a list of local parts, the whole is nothing more than its parts. Does this pass to what observers can see?
- **Target:** a theorem with exact conditions, or a hidden world with local parts whose visible cells break the assumption.
- **My expectation:** the simple version fails, because such a world can imitate real quantum bits if its parts may exchange signals or share memory. The useful result would be the exact condition that prevents it.

### C. Is there a reason in what observers can do?
- **Three candidates, one at a time:**
  - a group can only be reached through its cells, one contact at a time;
  - observers who are far apart and can only compare notes should lose nothing;
  - every state must be makeable from separate cells.
- **First test for each:** is it false in real quantum bits, and is it false in world T? A candidate that is true in both can't be the reason and is dropped at once.

### D. Counterexamples and facts of nature
- Attack every positive result from A, B and C.
- **Which observed facts exclude each rival world?** World T should be excluded by strong links (Bell experiments). Real quantum bits are disfavoured by network experiments, but only if the sources are independent. State these conditions precisely.
- This separates "explained" from "confirmed by experiment", in case no explanation is found.

## 4. When does something count as an explanation?

The five tests of Round 3 stay: plain statement, independent reason, not equivalent to what it explains, not circular, able to fail. One is added:

6. **It excludes both rivals.** It must be false in real quantum bits or in world T, and the proof must show where. If it excludes only one, it counts as half of an explanation.

Critics give the label, not the author: *physical derivation, weaker assumption, reformulation, counterexample* or *open*.

## 5. Method and cost

| Phase | Minutes | Work |
|---|---|---|
| Start | 0–5 | Tasks and expectations fixed by checksum; critics check the three remarks |
| Breadth | 5–20 | Four separate first attempts |
| **Checkpoint 1** | 20 | At most two questions go on |
| Depth | 20–40 | Proofs, counterexamples, criticism |
| **Checkpoint 2** | 40 | Only results that survived a critic go to Lean |
| Lean and labels | 40–50 | No new results after minute 50 |
| Report | 50–60 | Fresh final reader, corrections, publication on the draft pull request |

| Resource | Limit | Basis |
|---|---|---|
| Time | 60 minutes | Round 3 used about 40 of 90 |
| Processor time | 600 seconds, Lean included | Round 3 used 485 |
| Participants | 8, at most 5 at once | Coordinator, four investigators, two critics, one final reader. One fewer than in Round 3 |
| Lean | At most two results, 800 new lines together | Round 3 allowed "short" results and reached 2,082 lines, so this time there is a number |
| GitHub | One issue, one branch, one draft pull request, ordinary automatic checks | Same as Round 3 |

**Best candidates for Lean:** remark 1, because it would settle how the two lists are related, and the conjecture in A if it survives.

**Stop early** if remark 3 is wrong and no candidate in C passes its first test. You would then get a short report.

**Independence.** Nothing from #2061, #2064, #2067 or #2076, their findings or unpublished material is read or used. The evidence in #2078 and #2080 stays as it is.

**Literature.** The earlier surveys aren't repeated. Only new statements are searched, with general terms.

## 6. What the outcomes would mean

| Outcome | Meaning |
|---|---|
| The conjecture in A holds | Quantum bits follow without an assumption about groups. "Nothing covert" becomes the point to explain. A real step, not yet a derivation |
| It fails, with a world that shows it | We know which third feature must be excluded |
| A candidate from B or C passes all six tests | A physical reason. The least likely outcome |
| Nothing better is found | The assumption stays as a clear, testable statement about nature, with the experiments that support it. I would then suggest ending this line of rounds and writing up what is known |

**What I expect:** a partial result in A, a counterexample in B, and no candidate in C that excludes both rivals.

**Not part of this round:** merging, manuscript changes, adopting a premise, new infrastructure, or a claim that observational incompleteness implies quantum theory.
