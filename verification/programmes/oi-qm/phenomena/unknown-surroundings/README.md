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
| `record/W3` | Escape and active recovery | finished; review running |
| `record/W4` | Survival against recovery | finished; reviewed in `record/X4` |
| W5 | Counting law for endless words; retention joined with logic | running |
| W6 | A forgotten bit that returns with certainty (question raised by a Codex finding) | running |
| W7 | Is there a finite shield against every outside? | running |
| W8 | A channel that tolerates errors: is a life of about 1/ρ a limit? | running |

`record/OWN` holds separate programs for the main claims, written without use of the lines' programs. `record/from-2146` holds unchanged Lean files of #2146 that the new files import. `lean.sh` builds all Lean files.

## Results so far

ρ is the share of wrong cells in the two start slices. Labels: universal (U), typical under a named distribution (T), explicit construction (C), open (O).

- **Origin of errors.** Early arrivals copy the preparation (C, Lean `copied`). On the stripe background independent wrong cells look like independent hits at one place up to about 0.1/ρ ticks, never on a whole region (T). Later the rule multiplies and correlates the hits, and the background melts (T, numerical). Two calm backgrounds hold up to exp(c/√ρ) ticks (T, proof; containment in Lean).
- **Protection.** An endless exact ring of columns keeps out every surrounding (U for the ring, Lean `wall`, `armour`). The repeated AND is right for all endless words beside any outside, inside an endless exact rod (C, Lean `and_in_any_world`).
- **A device that takes in, keeps and uses.** A moving marker counts arriving signals: its place is the difference, and its outgoing train shows the count mod 3 (C, finite).
- **Loss.** A reader exists whose used bits cannot be met again by any later action, if nothing above it was prepared (C, Lean `lost_for_good`). A difference returns only if something was prepared outside the cone (U, Lean `return_needs_preparation`; this is the speed limit).
- **Recovery while reading goes on.** A chosen bit is shown again 64 ticks after its reading, with a mirror and two helper signals that were prepared before (C, finite).
- **Survival against recovery.** No law of the form "survival restricts recovery" was found. What is general is counting: finite memory and finite intake.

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
