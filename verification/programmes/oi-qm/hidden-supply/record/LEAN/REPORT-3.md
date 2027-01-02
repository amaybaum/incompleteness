# LEAN, card 3
Order.lean and Frame.lean: rc=0, no `sorry`, no `native_decide`, only standard axioms. I also read BUILD's and CRIT's reports (CRIT's in part), as the card says.
## Correction to the card
"Back in its start state after every sequence of K damages" isn't enough if it means only at the END. `control_late`: one clean bit, two cycles, 4 damage sequences, block back at the end every time, because damages can cancel while one waits. The block must be back after EVERY cycle.
## Checked by the kernel (LEAN)
**Order.lean** (block B, rest M in one known state, any one-to-one step per cycle on both together, not told the damage; D damages that differ on the block's start state)
- `repairs_run_out`: block back after each of K cycles, for every damage sequence: D^K ≤ |M|.
- `store_does_not_help`: the same with a hidden store of any size that takes part, if repair works for every content: still D^K ≤ |M|, M WITHOUT the store. Unknown digits can't replace clean ones.
- `nothing_forgotten`: the final state tells every damage and the start. `reached`: D=2, K=2, |M|=4.
- `disorder_stays`, `no_record`: if all states of the closed world are equally likely, they stay so. Any part chosen as memory is independent of the rest at every time.
**Frame.lean** (store = window + rest, uniform; each tick: stirring, then the plan's step on window and outside)
- `frame`: with d-good stirrings in ticks 1 to T the real outside differs from the ideal one by at most T·d (differences added up). `events`: hence each event is at most T·d likelier. `limit_passes`: a guess right with chance at most e in the ideal world is right with at most e + T·d.
- `control_unstirred`: without stirring the difference is 1. `example_two_bits`: 0-good for two ticks, not at the third.
## Not in Lean
- That good stirrings EXIST (Hoeffding, counting plans, choice of x) stays on paper. BUILD's halved error is not used: my bound is T·d, twice the needed one.
- That KICK's contacts keep the limit in the ideal world is the premise `limit`, not proved in Frame. For contacts that may copy p it is false (CRIT, point 1). Join proves it for fresh tokens of KICK; the link from Join to `ideal` is by hand.
- "Good" is asked for the plan at hand and for every start. The stirrings may differ from tick to tick; one unchanging stirring isn't excluded, but nothing says that a good one exists.
- Order: damages are certain to come, equally many each time, and repair never fails. Rare damages or small failure rates aren't covered.
- To Drain and Diary (CRIT, E): they count with ALL answers kept. They say nothing on observers who forget, and don't contradict Theorem A.
