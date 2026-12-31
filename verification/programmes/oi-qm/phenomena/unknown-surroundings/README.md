# Unknown surroundings instead of added noise

**Status: work in progress.** Research record. No premise, manuscript or status change. A1 stays retired.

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
| `record/W5` | Counting law for endless words; retention joined with logic | finished; no separate opponent yet |
| `record/W6` | A forgotten bit that returns with certainty (question raised by a Codex finding) | finished; no separate opponent yet |
| W7 | Is there a finite shield against every outside? | running |
| `record/W8` | A channel that tolerates errors: is a life of about 1/ρ a limit? | finished; no separate opponent yet |

`record/OWN` holds separate programs for the main claims, written without use of the lines' programs. `record/from-2146` holds unchanged Lean files of #2146 that the new files import. `lean.sh` builds all Lean files.

## Results so far

ρ is the share of wrong cells in the two start slices. Labels: universal (U), typical under a named distribution (T), explicit construction (C), open (O).

- **Origin of errors.** Early arrivals copy the preparation (C, Lean `copied`). On the stripe background independent wrong cells look like independent hits at one place up to about 0.1/ρ ticks, never on a whole region (T). Later the rule multiplies and correlates the hits, and the background melts (T, numerical). Two calm backgrounds hold up to exp(c/√ρ) ticks (T, proof; containment in Lean).
- **Protection.** An endless exact ring of columns keeps out every surrounding (U for the ring, Lean `wall`, `armour`). The repeated AND is right for all endless words beside any outside, inside an endless exact rod (C, Lean `and_in_any_world`).
- **A device that takes in, keeps and uses, without end.** A moving marker counts arriving signals: its place is arrivals from above minus arrivals from below. The whole field has a closed formula for all finite and endless words whose signals are at least four cells apart (C, Lean `line_law`, `height`, `count_any_world`). With it a device shows, at fixed ticks and for every endless word, "new bit AND previous bit", in any world outside its rod of twelve columns (C, Lean `keep_and_any_world`). The price: the rod and the signals are exact, each bit is supplied twice (the second copy takes the old bit back out), and one wrong copy spoils all later answers.
- **Loss.** A reader exists whose used bits cannot be met again by any later action, if nothing above it was prepared (C, Lean `lost_for_good`). A difference returns only if something was prepared outside the cone (U, Lean `return_needs_preparation`; this is the speed limit).
- **Recovery while reading goes on.** A chosen bit is shown again 64 ticks after its reading, with a mirror and two helper signals that were prepared before (C, finite). The review reads this device as a switched delay line that was prepared ahead. It holds for all 256 words of eight bits; one mirror returned five early bits while 26 were read (C, finite, `record/X3`).
- **A forgotten bit that returns with certainty.** In a block of 58 cells the bit is absent from the block at ticks 2 and 3 and is back at tick 4, on every run and in any surroundings (C, Lean `forgotten_and_returned`). It is hidden by an unknown neighbour, not erased. The effect works only if the observer keeps no notes in between.
- **Messages through a region with errors.** A life or reach of about 1/ρ is not a limit of the rule. In calm zeros with random wrong cells everywhere, a finite random block sets off a front that travels at about 3 to 3.8·√ρ cells per tick and was read ten times 1/(8ρ) cells away (C/T, numerical). Without wrong cells it does not start (Lean `seed_never_grows`). Each place works once, and the calm region ignites by itself at about exp(0.36/√ρ) cells.
- **Survival against recovery.** No law of the form "survival restricts recovery" was found. What is general is counting: finite memory and finite intake.

## Four questions on active recovery

| Question | Present answer |
|---|---|
| Can a forgotten bit be recovered with certainty on a recognisable part of the cases? | Yes. A certificate inside the observer was built. Its measured share of cases is 3/16 in one block; the value 1/256 of the Codex construction was not reproduced, because that construction has not been received |
| Does the chance approach one with more resources? | The question is settled in the stronger form: it is already one in the block above |
| Can a fixed finite observer recover, with probability one, sooner or later? | Once, or a number of times chosen in advance: yes, by construction. Endlessly in unprepared surroundings: open. If the surroundings mix, the chance of an exact return falls to zero |
| Is recovery guaranteed for every admissible start while observation goes on? | Partly. A stream in which every new bit is forgotten and returned once exists (C, Lean `stream`, `lane`), with an exact prepared lane |

## Does sustained observation restrict which preparations are available?

Present state: no such restriction was found. Permanent loss needs prepared surroundings; under independent wrong cells of any positive share the exact prepared pattern has probability zero (`record/X3`). Endless exact operation needs a prepared pattern as well. So both sides of the comparison rest on preparation, and neither excludes the other. The route is not closed: a device that keeps itself in order in unprepared surroundings is not known, and it would decide the question.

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
