# Unknown surroundings instead of added noise

**Status: finished, for the owner's assessment.** Research record. No premise, manuscript or status change. A1 stays retired.

Goal link (§A.47): #1973 and #1210. This continues #2146, whose open point is where the errors of an observer come from. The record of #2146 is used as it stands and is not changed.

The rule is the unchanged rounded rule. No random errors are added. The only unknown is the state of the surroundings at the start.

## Questions

1. **Physical origin of errors.** Do unknown initial surroundings produce effective noise through the rule itself? Independent, correlated, structured and sparse imperfections are compared. Which statistical properties follow from the dynamics, and which enter through preparation?
2. **Sustainable observation.** Can a device acquire, retain and use new information under those conditions? The account includes preparation, protection of auxiliary cells, repair, renewal of resources and lifetime at a fixed density of imperfections.
3. **Active recovery and permanent incompleteness.** Can an observer recover its missing history while it goes on observing? Three things are kept apart: a returning disturbance, statistically recoverable information, and information that a physical device can decode.

If permanent loss requires preparation, the route is not closed for that reason. First it is asked whether sustained observation itself restricts which preparations are physically available.

## State of the lines

| Line | Task | State |
|---|---|---|
| `record/W1` | Origin of errors | finished; reviewed in `record/X12` |
| `record/W2` | Sustainable observation | finished; reviewed in `record/X12` |
| `record/W3` | Escape and active recovery | finished; reviewed in `record/X3` |
| `record/W4` | Survival against recovery | finished; reviewed in `record/X4` |
| `record/W5` | Counting law for endless words; retention joined with logic | finished; reviewed in `record/X568` |
| `record/W6` | A masked bit that returns with certainty (question raised by a Codex finding) | finished; reviewed in `record/X568` |
| `record/W7` | Is there a finite shield against every outside? | not decided; Lean and programs rerun, no separate opponent |
| `record/W8` | A channel that tolerates errors: is a reach of about 1/ρ a limit? | finished; reviewed in `record/X568` |

`record/OWN` holds separate programs for the main claims, written without use of the lines' programs. `record/from-2146` holds unchanged Lean files of #2146 that the new files import. `lean.sh` builds all Lean files.

**Results, answers and open questions: see `REPORT.md`.**

## Corrections to the records

The records stay as they were returned. These statements in them are not to be used:

| Record | Statement | Correction |
|---|---|---|
| W1 | the rule "only transports and mixes" | it also multiplies and correlates the hits (X12) |
| W1 | a reversible world "never cleans itself" | true for independent marks, averaged over the whole world and two slices. One place can become cleaner, and a melted history read backwards cleans itself (X12) |
| W2 | AND gate, only the device clean, lives like ρ^(−1/2) | about 0.035/ρ (X12) |
| W2 | counter in a clean ring with dirty inside lives 85/ρ | the number came from the tracker. The source lives far longer, but the count is then often wrong (X12) |
| W2 | safety and news exclude each other | only observed for the tested constructions |
| W4 | every arrival has a chance ≥ δ after every past | false in the rounded rule (X4, Lean `excluded`), so C1 and C2 do not apply to it as they stand |
| W4 | "orderly surroundings or function under every arrival" | not exhaustive: a danger can fade (X4, Lean `lasts`) |
| W4 | gaps grow in proportion to age | only for a constant rate of new facts (X4) |
| W3 | R9: wrong cells with a clean half-space below always send something downwards | false as written: a lone climbing signal sends nothing down. Either all wrong cells climb at full speed for ever, or something runs down for ever (X3) |
| W3 | R8: recovery and survival exclude each other almost always | seen for one device, not a law: in 50 of 206 cases with a returned past the reading goes on. The apparent rule was partly a selection effect (X3) |
| W3 | R7: the limit near one half | true for the case shown, not in general (X3) |
| W3 | permanent loss | what is proved is the speed limit, and it holds without any device (X3, Lean `lane_lost`) |
| W2, X12 | the 1/ρ life of a channel | belongs to news carried by single marks, not to the rule (W8) |
| W5 | "without outside help" | the forgetting is done by a second copy supplied from outside, and the same function follows without a counter (X568) |
| W6 | "forgotten"; recovery for every start while observing | the bit is masked by a neighbour; the stream is a delay line (X568, Lean `inert`) |
| W8 | life of a channel; law exp(0.36/√ρ) | reach of one bit; the law rests on three points and is a guess (X568) |
