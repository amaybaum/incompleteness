# Round 5: check the strongest result in Lean and write up Rounds 1 to 4

**Plan for approval, 28 December 2026.** Nothing in it has been started, and nothing has been posted on GitHub. It builds on Round 4 (#2081, draft pull request #2082, commit `b59043afd`).

This is a consolidation round. It doesn't look for new explanations.

## 1. What will be checked

**Result V of Round 4.** From the common ground, two facts that experiments can show and two general rules, it follows that n cells are n quantum bits.

| | Content |
|---|---|
| Common ground | Exact yes/no questions. A sharp (fully known) cell is linked to nothing. A contact acts on a linked pair as on a pair alone. Every sharp question has a contact that keeps its statistics, records it perfectly from at least one start and can be undone |
| Fact 1: strong links | One recording contact gives statistics that no mixture of separately prepared cells gives |
| Fact 2: three balanced questions | A certain answer to one leaves the other two at 50:50 |
| Rule 1: undoing | Everything is made of contacts and changes of single cells, and every contact can be undone |
| Rule 2: counting | States that no single-cell reading ever tells apart count as the same |

**How the work is divided** (paper proof, both critics):

| Step | Needs | Gives |
|---|---|---|
| 1 | common ground + fact 1 | a blank recorder for every question; a cell has two or three numbers |
| 2 | + fact 2 | exactly three numbers |
| 3 | + the two rules | single-cell readings are enough, for groups of every size |
| 4 | + a world made only of cells that can be regrouped | n quantum bits (existing Lean theorem) |

**Two details to keep in view**
- The blank recorder in step 1 may need a *helper cell* that comes back unchanged. The existing Lean definition of a record has no helper, so this link must be proved.
- "At least two numbers" and "at most three" both use fact 1 *and* the common ground. Fact 1 alone gives neither.

## 2. The Lean work

I compared the paper proof with the existing files (8,631 lines). Much can be reused: the ball, the half turns, principle 4, single-cell readings for groups of every size, and the final theorem.

| Package | Content | Main difficulty | New lines (my estimate) | Risk |
|---|---|---|---|---|
| **A** | Fact 1 gives a blank recorder for every question | words of five contacts on three cells; limits of repeated contacts; returning the helper | 1,100–1,600 | medium |
| **B** | Two or three numbers; with fact 2 exactly three; with **principle 4** all the way to n quantum bits | little, because most parts exist | 400–600 | low |
| **C** | The two rules in place of principle 4 | the paper proof uses the theory of continuous symmetry groups, and Mathlib lacks at least one theorem it uses | 700–1,300 | **high** |

**What A + B alone would give:** a complete Lean proof from the two facts to n quantum bits, but with principle 4 in place of the two rules. That is a variant critic K1 found in Round 4.

**What only C gives:** Result V exactly as stated. I can't promise it. If C fails, the report says "Lean with principle 4; the two rules on paper", and never "complete".

**Three ideas that should shorten the work** (not proved yet; each is tried first in its package)
1. **Turn the helper law into an ordinary contact.** Then the existing theorems apply unchanged.
2. **Avoid the general theory of limits.** Either a limit of repetitions already reverses some direction, or an odd number of repetitions brings everything back. This needs only facts about single angles.
3. **For C, use explicit turns.** The needed symmetries come from turns of single cells, which are known formulas. This may avoid the missing theorem.

**Definitions are fixed before any proof.** Fact 1, "available law", undoing and counting are written in Lean first. The critic compares each with the corrected paper wording. For each we also prove or state why quantum bits meet it, so that no hypothesis is empty. Changing a definition later needs the critic's agreement and an entry in the corrections.

## 3. The other work

### Rival worlds (your point 3)
One table: which hypothesis excludes which world, where the proof uses it, and how it was checked (Lean, exact computation or paper).
- Covered: real quantum bits, world T in its versions, world Y, classical bits, real three-state systems, and the smaller examples of Rounds 3 and 4.
- Every counterexample stays as published. No new search for worlds.
- The table also names hypotheses for which **no** excluding world is known. For those we don't know whether they are needed.

### Inventory of assumptions (your point 4)
Every hypothesis of the Lean theorem gets exactly one main label and a reason. My first sorting, to be tested by the critic:

| Assumption | First label |
|---|---|
| Fact 1, fact 2 | supported by experiment, up to errors and under stated conditions |
| Exact yes/no questions, one opposite state | idealisation; partly supported |
| Perfect records; undoing without any loss | idealisation; **needs a physical reason** |
| Undoing also for linked cells, and for every contact | **needs a physical reason** |
| A sharp cell is linked to nothing | **needs a physical reason** (a consequence if single-cell readings are enough) |
| A contact acts on a linked pair as on a pair alone | **needs a physical reason**; close to "no influence at a distance" |
| Counting rule | partly convention, partly physics: it excludes special joint readings |
| Mixtures, finite count of numbers, limits | mathematical convention or idealisation |
| Only cells, which can be regrouped | convention about what the theorem speaks of |

### Robustness (your point 5)
A paper study of 20 minutes, no Lean.
- What each hypothesis becomes with a small error: record, undoing, fact 1, fact 2. For fact 2 the exact limit is known: each value may be off by less than one quarter.
- Which steps survive small errors, and which break at once. Limits of very many repetitions are the likely weak point.
- **Result:** one recommended quantitative theorem with its exact statement, and a first bound only if it is short. My first candidate: *if records and undoing fail with chance at most ε, how large can the difference be that single-cell readings miss?*
- The study names the extension. It doesn't carry it out.

### Account for a specialist (your point 6)
One self-contained text, at most 3,500 words: question, definitions, theorem, idea of the proof, rival worlds, inventory, robustness, literature, open questions.
- **Comparison:** the reconstructions by Hardy; Dakic and Brukner; Masanes and Müller; Chiribella, D'Ariano and Perinotti; and work on worlds without single-cell readings that are enough. At most 15 searches, only with general terms, and only for what the Round 4 search didn't cover.
- **Novelty claims:** only "not found in our search", with the closest published work beside each claim.
- It is a research record on the draft pull request, not manuscript text, and it is sent to nobody.

### Next investigation (your point 7)
One recommendation with a reason, chosen by three questions: How much of the theorem rests on the assumption? Is there a definite statement that could be proved or refuted? What would a negative answer teach?

My first candidate is **undoing**. The proof relies on it most, and no experiment shows it exactly. Round 3 showed that being an observer inside isn't enough to give it. The open question would be which property of the hidden world carries over to what observers see.

## 4. Milestones

| Minute | Milestone | Decision |
|---|---|---|
| 0–10 | Lean definitions and the full list of statements; critic checks them | **Gate 1.** If a hypothesis is false for quantum bits or differs from the paper, repair it first. If that fails by minute 20, stop and report |
| 10–45 | A, B and C in parallel; robustness, inventory and literature beside them | |
| 45 | **Checkpoint 1**, published | If B is stuck, C's writer helps with A and B |
| 45–85 | A and B joined; C continues; first draft of the account | |
| 85 | **Checkpoint 2**, published | C goes on only if all its remaining gaps are written as exact statements with a proof idea |
| 100 | No new Lean statements | |
| 100–120 | Fresh final reader, corrections, publication, report | |

## 5. Limits

| Resource | Limit | Basis |
|---|---|---|
| Time | 120 minutes | Round 3 wrote 2,082 lines in about 40 minutes. This is up to 3,500 lines, and C is harder than anything there |
| Processor time | 1,500 seconds, Lean included | Rounds 3 and 4 used about 0.2 seconds for each finished line. 3,500 lines give about 750; doubled because of C |
| Participants | 8, at most 6 at once | Coordinator; three for Lean; one for robustness and inventory; one for literature and the account; one critic; one final reader |
| Lean | at most 3,500 new lines, 6 files | sum of the upper estimates in section 2 |
| Web | 15 searches, one participant | |
| GitHub | one issue, one branch, one draft pull request based on #2082 | ordinary automatic checks only |

At 80 % of the processor time all work on C stops, so that A, B and the report can be finished. Unused resources aren't used for other questions.

## 6. How it is verified
- **Lean:** no gaps (`sorry`), no new axioms, only the three standard ones. Every hypothesis stands in the theorem's statement. The full build runs in the automatic checks on GitHub.
- **Not empty:** a Lean proof that quantum bits meet all hypotheses of the final theorem. If that part isn't finished, the report says so in its first paragraph.
- **Critic:** compares definitions and theorem statements with the paper and gives the labels. The author of a result never labels it.
- **Paper parts** (robustness, inventory, table of worlds) are checked by the critic.
- **Final reader:** took no part, reads only the final texts and the evidence.
- Each statement carries one of four marks: Lean, exact computation, paper with critic, paper without critic.

## 7. When the round stops early
1. Gate 1 fails by minute 20.
2. Lean or the critic finds a real error in the paper proof of steps 1 to 3 that isn't repaired within 20 minutes. Then the error is the result. It is reported at once, and Round 4 gets a visible correction through the new record; its own files stay as they are.
3. A limit in section 5 is reached.

If only C fails, the round doesn't stop. It ends with A + B and the account.

## 8. What the outcomes mean

| Outcome | Meaning |
|---|---|
| A, B and C | Result V holds as stated, checked by computer. The remaining questions are only physical |
| A and B | Two observable facts and principle 4 give n quantum bits, checked by computer. The two rules stay on paper |
| Only B | The step from strong links to the blank recorder stays on paper. B is checked with a blank recorder assumed |

**What I expect:** A and B succeed; C is open, about even. None of these outcomes explains why the assumptions hold, and none is a derivation from being an observer inside.

## 9. Not part of this round
Merging, manuscript changes, adopting a premise, contact with outside persons, new infrastructure, new searches for explanations or worlds.

**Independence.** Nothing from #2061, #2064, #2067 or #2076, their findings or unpublished material is read or used. #2075, #2078, #2080 and #2082 stay as drafts and unchanged.
