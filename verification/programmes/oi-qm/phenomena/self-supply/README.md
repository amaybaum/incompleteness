# Can an observer supply, know and use its own resources?

**Status: work in progress.** Plan and first result. Research record only. No premise, manuscript or status change. A1 stays retired.

Goal link (§A.47): #1210 and #1973. This continues #2143 (fresh signals for repeated voting), #2144 (copying and its cost) and #2142 (detectors that renew themselves).

## Questions

1. Can an observer made of the same matter autonomously generate, maintain and renew the resources required for observation, copying and repair?
2. What limits its physical knowledge of individual cells, joint configurations and correlations?
3. Do those limits impose unavoidable restrictions on which operational states can be copied, while ordinary classical copying is preserved?

Side test: at many values per cell and with weak signals, does the restriction of COPY-1 return for averages?

Kept in the account: initial preparation, correlations, incoming resources, exported information, temporary storage, recycling, accumulated disturbances, finite and indefinite operation. Available information and the physical ability to use it are reported separately. Uncertainty about individual cells is not taken as a lack of usable resources.

## First result: copying without a single known cell

[`correlated/`](correlated/Corr.lean). Rounded rule, two values per cell. The counterexample was proposed by Alex Maybaum.

An apparatus copies the complete state of a cell although every one of its own cells is completely unknown. Its preparation is one of 16, each a known device flipped by one of the 16 symmetry patterns of the rule. The source state is chosen independently.

| Statement | Lean |
|---|---|
| For each of the 4 source states and each of the 16 preparations the original is kept and two exact clones exist at tick 4 | `copies` |
| The whole infinite world is back at tick 12 | `returns` |
| Over the 16 preparations each apparatus cell takes each of its four states equally often | `uniform` |
| The four class flips commute with the dynamics | `flip_run` |

The relations between the cells are the resource. So a proof that no single cell of an observer can be known would not give a limit on copying. This does not contradict the budget of #2144: the preparation has only four unknown bits in all.

`corr.py` is a separate program on the raw rule, with a control: if the slots of the two auxiliary cells are flipped independently of each other, copying fails in 39 of 64 cases.

## Lines of work and what decides them

| Line | Task | What decides it |
|---|---|---|
| S1 | Autonomous supply and renewal | Yes: an explicit finite change of a background, with an exact periodic law, that copies or uses arbitrarily many input bits without anything piling up near the device. No: a theorem for a stated class |
| S2 | Self-knowledge | A limit counts only if it holds for every device in a stated physical class and follows from the dynamics or from counting |
| S3 | Copying under sustained operation | Limit by kind: a theorem for every member of a class that is defined without mentioning the question. No limit: a member of the class that copies the complete state |
| S4 | Many values, weak signals (bounded side test) | Returns: the rounded rule obeys the linear trade-off in a stated regime, with a reason. Broken: an explicit apparatus that beats it |

Separate opponents review the results. Counterexamples and negative results are kept.
