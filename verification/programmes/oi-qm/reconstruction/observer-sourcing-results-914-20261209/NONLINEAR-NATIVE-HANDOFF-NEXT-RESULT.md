# Collision-mediated reporting and later routing

In the four arranged starts, the origin collision creates a direction-coded occupation at cut two. One report track reaches a second collision at cut four in the contact arm for $R=1$. The opposite track retains the earlier report distinction through cut six. The fixed receiver has mixed difference $1$. The source check stops at matched native preparation and physical arm selection. Readable retention and receiver readiness remain open. **Physical measurement sourcing remains NOT PASSED.**

This paper result uses the owner-approved plan at SHA-256 `cb9d82dc2b65f193008e044721bb0366f303c233f41bd1735e45d43e6db4b83c`, within its sixty-minute cap. All trajectories below use the one published collide-then-stream map on its graph sector. [Accepted plan](NONLINEAR-NATIVE-HANDOFF-NEXT-PLAN.md) · [Independent plan review](NONLINEAR-NATIVE-HANDOFF-NEXT-PLAN-REVIEW.md)

## Complete occupation histories

Write $x[i]$ for one occupation at site $x$ in channel $i$. Lists below give the entire support. Use $c_0=(1,0)$, $c_1=(0,1)$, $c_2=(-1,1)$ and $c_{i+3}=-c_i$. Put $D=3c_1$, $a=(1-b)c_0$ and $j=k+1$. The map fixes empty sites and singleton channel sets before streaming. At a head-on site it sends $\{0,3\}$ to $\{1,4\}$, $\{1,4\}$ to $\{2,5\}$ and $\{2,5\}$ to $\{0,3\}$. [Directions](https://github.com/amaybaum/incompleteness/blob/9012a57b97c2b6dfcd997590dcea04bbc165234a/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L122) · [Fixed collisions](https://github.com/amaybaum/incompleteness/blob/9012a57b97c2b6dfcd997590dcea04bbc165234a/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L155)

Initially the pair is separated by $2c_k$ and the selector is at $7c_1+a$. Inverse streaming puts the occupations at $-2c_k,2c_k,8c_1+a$ respectively. These sites are distinct, so inverse collision fixes each after this backward move. The resulting cut minus one is the graph-sector companion. The common support formulas for all four cases are

| Cut | Full support |
| --- | --- |
| $-1$ | $(-2c_k)[k],\ (2c_k)[k+3],\ (8c_1+a)[4]$ |
| $0$ | $(-c_k)[k],\ c_k[k+3],\ (7c_1+a)[4]$ |
| $1$ | $0[k],\ 0[k+3],\ (6c_1+a)[4]$ |
| $2$ | $c_j[j],\ (-c_j)[j+3],\ (5c_1+a)[4]$ |
| $3$ | $(2c_j)[j],\ (-2c_j)[j+3],\ (4c_1+a)[4]$ |
| $4$ | $(3c_j)[j],\ (-3c_j)[j+3],\ (3c_1+a)[4]$ |

The selector has no overlap with the preparing pair at cuts zero and one. At cut two its vertical coordinate is $5$, while the outgoing tracks have coordinates $1,-1$. At cut three these are $4$ versus $2,-2$. At cut four, the negative track is still separated. The positive track is at $(0,3)$ for $k=0$ and $(-3,3)$ for $k=1$. The selector is at $(0,3)$ in the contact arm and $(1,3)$ in the bypass. Hence only $(k,b)=(0,1)$ has a second overlap, with channels $1,4$ at $D$. It emits channels $2,5$ before streaming. [Streaming and sector convention](https://github.com/amaybaum/incompleteness/blob/9012a57b97c2b6dfcd997590dcea04bbc165234a/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L240)

| $(k,b)$ | Full cut-five support | Full cut-six support |
| --- | --- | --- |
| $(0,0)$ | $(0,4)[1],\ (0,-4)[4],\ (1,2)[4]$ | $(0,5)[1],\ (0,-5)[4],\ (1,1)[4]$ |
| $(0,1)$ | $(-1,4)[2],\ (0,-4)[4],\ (1,2)[5]$ | $(-2,5)[2],\ (0,-5)[4],\ (2,1)[5]$ |
| $(1,0)$ | $(-4,4)[2],\ (4,-4)[5],\ (1,2)[4]$ | $(-5,5)[2],\ (5,-5)[5],\ (1,1)[4]$ |
| $(1,1)$ | $(-4,4)[2],\ (4,-4)[5],\ (0,2)[4]$ | $(-5,5)[2],\ (5,-5)[5],\ (0,1)[4]$ |

The cut-five sites are pairwise distinct in every row, so streaming alone gives cut six. All coordinates lie in a range of width less than $32$ along both axes across the displayed cuts. The same overlap audit therefore holds on the periodic lattice. There are three occupations at each cut. Their net channel momentum is $c_4$ in every case, including after the second head-on collision.

## Report, control and survival

The first collision occupies the nominated channel-$1$ port for $k=0$ and the nominated channel-$2$ port for $k=1$. These exclusive port occupations carry $R=1$ and $R=0$ in both selector arms, respectively. The positive report track enters the later contact only in the $R=1$ contact case. There both the report and the arriving selector participate. Channel $2$ at $D+c_2$ at cut five is then occupied. In the $R=1$ bypass, the report continues in channel $1$. In the $R=0$ contact case, the channel-$2$ report travels along a different line, and the selector passes $D$ as a singleton. Thus $g_{01}=1$ and $g_{00}=g_{10}=g_{11}=0$, so

$$
(g_{01}-g_{00})-(g_{11}-g_{10})=1.
$$

At cuts zero and minus one the input pair depends only on $k$ and the selector field only on $b$, with disjoint support. The mixed difference of the initial occupation fields vanishes there. The later nonzero mixed difference is sourced by the native overlap of the collision-generated report field with the selector. All four histories still supply $k$ and the route through their arranged inputs. The actual later collision therefore establishes a causal interaction in the prepared geometry, with preparation and route selection still to be sourced.

The positive track changes at the live contact. The negative track stays at $-(t-1)c_j$ in channel $j+3$ through cut six. At cuts five and six its location and channel retain the value of $R$ in both arms. This is a second report-bearing field, with a resource cost and a different location for each value. The output in channel $5$ at the live collision also carries information about that contact. Access to any of these fields, the packet sources, the previous slice or the selector route would have to be counted when testing a binary-report budget.

## Physical source stop

The first unsourced link is a common native preparation of the input pair and its sector companion with an independently available selector route. The positions at cut zero fix the relative timing and assure the scheduled overlaps. With those starts granted, the origin collision physically creates the raw report fields and the later collision consumes one of them. An observer still needs a sourced way to acquire the report, keep the companion accessible after the write, and receive both raw values at a ready physical receiver. At cut five the three zero rows are empty at the nominated port. A complete observer record would need to distinguish a delivered zero from missed read, unreadiness, failed preparation, wrong delivery and stop. The four raw histories leave their physical delivery masses unspecified.

The same-attempt calibration test stops at this source requirement. It requires a retained pair of actually readable signs, an isolated spectator, and an independently selectable calibrated contrast on that same preparation with its branch delivery weights. The established hidden-memory and return results can be applied when analogous visible laws and the required later read are sourced. The qubit recovery ceilings remain the downstream benchmark for the fair report and channel hypotheses. [Same-attempt criterion](COMPOSITE-JOINT-RECORD-NEXT-RESULT.md#the-branch-event-on-all-attempts) · [Readback and return](https://github.com/amaybaum/incompleteness/blob/9012a57b97c2b6dfcd997590dcea04bbc165234a/papers/Main.md#23-p-indivisibility) · [Lean recovery scope](recovery-lean-formalization-execution/RESULT.md#exact-mathematical-scope)
