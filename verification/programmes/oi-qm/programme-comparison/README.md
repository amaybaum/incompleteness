# One law for reuse, repair, memory, renewal and limited knowledge?

Comparison of three research programmes, 29 December 2026. A research draft, not for merging. Written by an AI coordinator; no human specialist has reviewed it.

**The three programmes.** *Extraction round*: the record of #2105 (laws A, B, C). *Codex*: #2097 and #2101. *Receiver programme*: #2098 at `0d2aee46`, and a later reuse study that is known here only from its description. The extraction round was frozen, with checksums, before anything of #2098 was read. Everyone who worked on this comparison had seen the results, so it isn't independent support for any side.

*Lean*: checked by a proof program. *All cases*: every case of a stated finite range was computed. *Paper*: written proof by AI authors. *Reading*: interpretation.

# 1. The answer in brief

**No law in the three programmes does all five things: reusable communication, physical fault rejection, durable memory, autonomous renewal, and a limit on early extraction.** But the comparison brought three real advances.

1. **The joint test is partly passed.** The test asks for two decisions in a row by the undamaged side, against conflicting copies. Under the tetrahedral rule of #2098, with the same output cube but a changed start, a damaged arm cuts itself off and the healthy arm keeps deciding, for ever and against conflicting copies. This works for 12 of the 16 possible damage positions on each side (*all cases, two separate programs*). In the other four, **and also when nothing is damaged**, the output falls silent for good. So the damage acts as the switch. This isn't yet a receiver that tolerates faults.
2. **There is a sharp distance limit.** If the cut lies right beside the output, a source can steer it again and again across at most three slices. From four slices on that's impossible, and only finitely many late changes remain (*all cases, checked by the critic*).
3. **Repair and protection pull against each other.** A law that only adds can't repair damage at an unknown place (*Lean*). For paired digits, the extraction round showed that any contact that isn't of this adding kind opens the protected digits, under stated conditions. So in that class a law can't both repair and protect. This is the strongest remaining incompatibility.

**One way out remains, and it's the recommendation:** store the protected digit across five cells, so that repair reads only the *damage*, never the digit. The arithmetic works for every single fault. Whether a law can do it without opening a back door is the next question.

# 2. Verdict of the extraction round before the comparison, unchanged

- Observing and limiting early extraction are compatible. In every example the decisive rule is written in by hand.
- If facts can be copied without reaction and contacts can be undone, reading without any trace is possible too.
- Three laws join matter, records, decisions and a limit. None repairs damage. None forms its observers or its ordered supplies by itself.
- All these laws are local and stay within Bell's limit.

The comparison doesn't contradict any of these statements. It does add one refinement: its "one clean cell per record" applies to records that are *kept*. A recorder that forgets needs no clean supply. The reversible recorder of #2098 with a random start is an example.

# 3. What was checked in the receiver programme

| Claim | Result |
|---------------------------------------------|--------------------------------------------------------|
| Programs of #2098 at `0d2aee46`, all eight studies | **Reproduced**, output identical to the last character |
| Selector: a damaged check loses its vote, 132 cases per version | Reproduced with the programs of #2098 only |
| Obstruction: with the original start, silence never turns into firing again | **Confirmed with two further programs, and stronger:** true for *any* input on both sides from tick 1 on, 115,054 states. #2098: 53,226 states with a narrower input. If tick 0 is free as well, it's false |
| "A zero leaves a blank central slice" | True for its histories. In the wider model 29,856 silent states have a centre that isn't blank. They never fire again either |
| Reusable receiver, every five or four ticks | **Not checked.** The archive with the reuse study wasn't available |
| "Neither establishes a restriction on what earlier observers can learn" | Agreed. The messages lie open in the source slices |

**Main objection to the rule itself.** It isn't one-to-one: a lone occupied site and an empty world have the same successor. That is exactly why damage heals and the receiver returns to one state. OI's microscopic law is one-to-one. So the rule can describe a *visible part* at most, and what it forgets must go into the hidden part. There it could be found again (section 6).

# 4. The decisive joint test

The rule was fixed before the search: every one of the 16 damages must cut its own arm, and the other half must stay usable for ever. The limit was 300 processor seconds.

**Step 1: the obstruction lies in the start, not in the rule.** One healthy arm against a blank wall can steer the output again and again. With three slices between wall and source, exactly 174 states in five closed groups allow it (*all cases*).

**Step 2: distance limit** (*all cases*).

| Position of the blank wall | Steering again and again | No longer possible |
|---------------------------------|------------------------------|------------------------|
| right beside the output | 2 or 3 slices between wall and source | from 4 |
| one slice further out | 3 to 5 slices | from 6 |

A passive relay on each side, as in the reusable receiver, is therefore too long if the arm is cut right beside the output. It can only work if the cut lies further out. The limit holds for 4 × 4 slices and the central output cube; wider slices weren't tested.

**Step 3: the search.** Under the rule fixed beforehand the result is **not found**: no start handled all 16 damages. The best handle 12. After this result, one extension was allowed on the best starts. It brought nothing more.

**Step 4: what the best start achieves.**

| Test | Result |
|----------------------------------------------------------|-------------------------------------|
| Two cycles, independent and conflicting bits, 12 recognized positions per side | **384 of 384 right** |
| The other four positions per side | the output falls silent for good; 32 of 128 right by chance |
| All 512 damaged cases | 416 right |
| 40 cycles in a row with random bits | 24 of 24 runs right |
| Receiver at the start of each cycle | exactly one state for damage on the left, one for damage on the right. So it works for any number of cycles |
| No damage | **silent for good**; 9 of 16 against "both must say 1", 1 of 4 with equal copies |

The control programme is the same for every damage. The source doesn't know which side is damaged, or whether any is. But the start and the programme were found by a search for exactly this purpose. The four inner slices are never written from outside. The knowledge of the damage lies only in *which arm is cut*.

**What it costs.** Three slices of preparation on each side, a common clock, and a source that sets 16 sites on each side at every tick: 160 site values for each decision. A cycle takes five ticks. The reuse study's version with one packet every four ticks is far more economical, but it needs equal copies.

**What the critic found** (own programs, all numbers above confirmed):

- **Without damage both arms die together.** The other arm is saved only if the news of the damage reaches the centre in time. In the four failing positions it comes one tick too late. This explains the two best starts. It doesn't prove that no start can serve all 16.
- **The device isn't robust in use.** One further changed site at the start of a cycle: in 39 of 64 cases the next answer is right and the usual state returns. In 25 cases the channel is dead for good.
- **Only the start pattern is damaged.** After that, the damaged side's source works perfectly. A source that goes on failing isn't covered. One wrong site in the *healthy* side's starting drive stops the device in 58 of 144 cases.
- "Bit 0" and "device dead" look the same from outside.
- It found no hidden help: no knowledge of the damage, no writing into the receiver, no timing that depends on the message.

# 5. Repair against protection

**(a) A law that only adds can't repair.** Suppose the final answer is an additive function of the start. If it is to ignore an arbitrary change at any single unknown place, it ignores all changes, so it carries no message. *Lean, three lines; control: a majority of three does it, and isn't additive.* This includes additive waves.

**(b) For paired digits, anything else opens the protection.** The extraction round showed this for pairs of digits with a prime number of values, if every cell can be written and turned, supplies have a known digit, used cells return and contacts may be repeated without limit. (*Paper, checked by a critic, with cited theorems.*)

**Together:** within this class no law has both automatic repair at an unknown place and protected digits. This connects the two lines of work.

**Ways out.** Repair acts only on ordinary facts, outside the pairs. Or waste leaves. Or a counter blocks the way back, as in law C. In all three something must be exported.

**A known route through.** Five paired cells can jointly hold one protected pair. Four combined readings show which cell was damaged and how, but nothing about the pair itself. All 40 single faults were computed with three values per digit. All are told apart, and all 123,000 sampled repairs succeed. Any two cells together reveal nothing. This is known mathematics: [error correction in Spekkens' toy model](https://arxiv.org/pdf/1608.09012). What's new here is whether such combined readings fit into a *law* with a limit.

**Fresh supply can't be avoided.** One-to-one cell worlds with constant additive noise [forget their beginning exponentially fast](https://arxiv.org/pdf/2105.00725) (only the summary was read). So a durable observer must bring in order and export damage.

# 6. What each programme supplies and what it charges

| | Laws A, B, C, #2105 | Codex, #2097 and #2101 | Receiver, #2098 and reuse |
|-----------------------|------------------------------|------------------------------|------------------------------|
| Reusable communication | yes, with one carrier per question | yes, on a prepared start | yes; with conflicting copies only in the test above, and only after damage |
| Fault rejection | **no** | not tested for random faults | **yes**: selector, voting recorders, healing |
| Durable memory | yes, if waste leaves or a clean cell is used up | yes, the capture step can't be undone | yes, against single faults after settling |
| Renewal by itself | no, the ordered stream is supplied | partly, in contact with supplied material | **yes for the formation law**, which writes recorders into the rule |
| Limit on extraction | **yes**, each with a price | asks how large it must be; no law | **none** |
| One-to-one law | yes | not in the capture step | not the receiver or the formation law; yes for the transmission laws |
| Matter with inertia | short chains | no | no |
| Clock, preparation | supplied | supplied | supplied; the formation law needs only a random start |
| Reset | waste is carried off | irreversible capture | the rule forgets; no visible waste |
| Another reader could learn | A: everything, with a catcher ahead. B, C: at most half | any reachable copy, with clean blanks | every message, at the source slices |

**Compulsory:** a one-to-one law must carry off whatever a repair or reset forgets. In the joint test that is the damage position (12 possibilities, about 3.6 digits of two values) and the message of each cycle. **Emerging:** in the formation law the places and times of the recorders. **Supplied:** nearly everything else.

**Codex's information bounds** can't be applied to the receiver yet. They assume a stored record with a late question. In the receiver there's only a message on its way to an action.

# 7. The strongest remaining incompatibility

The receivers are reliable because the rule **forgets**. Laws A, B and C protect because the world **can't forget**, only carry off. If the rule is embedded in a one-to-one law, what it forgets becomes waste. In a finite world this waste can come back, and whoever collects it may read the messages. So the joint question is:

> Can a one-to-one law carry off damage without the waste telling anyone more than the limit allows?

# 8. Recommended next experiment: repairing a secret

**Question.** Can law C be extended so that a protected pair is spread over five cells, damage is read out as an ordinary fact, repaired and carried off, and the late question is still answered exactly, while nobody can extract more than the limit?

| Stage | Content | Stop |
|------------|---------------------------------------------------|---------------------------------------------|
| 1, 20 minutes | Two cells, three values: add a contact that reads a *combined* digit once, and a contact by which facts shift a pair. Compute every reachable combination of contacts | If both protected digits can be read: stop, prove the no-go, end |
| 2, 25 minutes | Five cells, one fault per cycle, many cycles. An opponent may prepare, collect waste and cooperate | If the limit falls, or the fifth cycle fails: stop, report the exact reason |
| 3, 15 minutes | Lean for the limit with repair; an independent critic; a reader | |

**Cost:** 60 minutes, at most 900 processor seconds, 6 participants (coordinator, builder, opponent, Lean, critic, reader). *Basis:* the frozen round took 62 minutes with 12 participants and 1,440 seconds; this addendum took about 30 minutes, two participants and 800 seconds. The owner approved this experiment on 29 December 2026.

**The smallest result that would change the recommendation:** in stage 1, one sequence of contacts that yields both digits of a protected pair. Then repair and protection would exclude each other in law C as well, and the next question would be a hidden supplier of unknown digits instead.

**Forecast:** stage 1 survives, 6 in 10. The whole device with a proof, 4 in 10. That such a law would also *explain* the limit: below 1 in 20, since the counter stays written in by hand.

**Alternative, second place:** complete the joint test, meaning correct behaviour without damage first, then the four missing positions, and one packet per cycle. About 30 minutes, 500 processor seconds, 3 participants. It would finish the engineering question, but not bring the five properties together.

# 9. Objections and what stays open

- **Against the recommendation:** it builds on law C, whose counter is made up. Success would show compatibility again, not origin.
- **Against the joint test:** a source that writes right beside the receiver at every tick does much of the work. With no damage the device is dead. It isn't a complete selector.
- **"Not found" isn't "impossible".** The search covered a limited family of starts, with the same check slice and a drive that is the same on both sides.
- **Missing material:** the archive of the reuse study. The selector was taken from #2098.
- #2098 has moved on since `0d2aee46`. Only that version was read.
- No outside specialist has checked anything here.

**Resources.** About 30 minutes, 800 processor seconds, a coordinator and one critic.

# Files

| Path in `record/` | Content |
|-------------------------|----------------------------------------------------------------------|
| `PRE.md` | state before the comparison, search rule, outcome, the one amendment |
| `own/device.py`, `steer.txt` | independent check of the complete device; the starts and control programmes |
| `own/obst.cpp`, `len2.cpp`, `rec3.cpp`, `scc3.cpp`, `back.cpp` | obstruction, distance limit, usable states |
| `own/ann.cpp`, `ext.cpp`, `steer.cpp` | searches |
| `own/NoLinearRepair.lean`, `five.py` | additive laws can't repair; the five-cell code |
| `crit/REPORT.md` | the critic's report, with its own programs |
| `rep/` | replays of the programs of #2098 |

Only starts 1 and 2 in `steer.txt` were confirmed by the critic. The Lean file needs Lean 4.33.0 and Mathlib v4.33.0. Continuous integration doesn't build it. In the programs, local paths were replaced by `$ROUND`.
