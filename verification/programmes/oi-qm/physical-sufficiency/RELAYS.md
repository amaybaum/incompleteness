# What the finite relay search actually certifies

**B · #2092 · #1973.** Independent reconstructions of [#1062](https://github.com/amaybaum/incompleteness/issues/1062#issuecomment-8149275234), [#2039](https://github.com/amaybaum/incompleteness/issues/2039#issuecomment-8149283888) and [#1794](https://github.com/amaybaum/incompleteness/issues/1794#issuecomment-8149292300). The original owner packages were unavailable. Matching a count cannot authenticate their definitions or files. The distinction that matters here is between a writable device, a recurring phase with a causal effect, and a working receiver of new input.

## Driven controls

In [material_check.py](material_check.py) fix one edge at an idle bit and let the other edge vary arbitrarily every tick. Two different fixed complete words must exist. A single finite command string on the controlled edge must exchange both words, with each step independent of the other edge on both paths. A two-command set test instead requires one common string taking both to the first word and another taking both to the second. Search the finite graph of ordered word pairs until saturation. Pool both orientations. With 1 through 6 sites the cumulative toggle counts are **4, 4, 10, 12, 14, 14**, with no set laws. The 14 are 28, 60, 70, 73, 102, 108, 109, 153, 156, 157, 195, 198, 199, 201.

This reconstruction was informed by the target count. Boundary details were unavailable. First trying a clamped opposite edge, one inverted pulse and relaxation to a fixed point already gives **94** laws with a one-site block. Setting and toggling also differ. No claim of uniqueness or autonomous command generation follows.

## Full-state relay convention

In a word of n sites writes are simultaneous. Site i is bit i, starting with zero on the left. With triple l,c,r, a first-order rule returns bit $4l+2c+r$ of f. A two-layer rule XORs this with the previous central bit multiplied by bit $2l+r$ of g, then records c as the new previous bit. Word encoding for the latter is $2^n p+x$ with previous p and current x. The partial graph contains an edge only if the successor is independent of **both** exterior inputs. This local property allows arbitrary changes on each tick.

Find every cycle of period greater than one. A protected entry from outside the cycle exists exactly when some vertex has at least two protected predecessors. Choose two phases of **one** cycle. In either direction split the word into nonempty contiguous source, reader of width w and effect. Use k for the source site next to the reader.

1. At zero require full agreement of reader and effect, with current disagreement at k.
2. Through ticks 1 to d require current agreement at k, a difference somewhere in the reader in **either** layer, and full agreement of the effect. At d+1 require an effect difference. No further condition at readout. Require $d\ge1$. A whole period suffices to decide.
3. Long means $d>w$. The earliest possible effect is tick $w+1$, so merely counting the readout tick would mistake travel for retention.
4. Strong requires a long witness on a cycle with entry, only the current bit at k differing at zero, and all differences confined to the reader from tick 2 through d. At tick 1 the old k bit necessarily remains in a lag register.

### Exhaustive counts under this definition

Each column counts laws admitting a witness at some allowed size. Each compound condition uses a common witness. Labels remain distinct under symmetry.

| Rule family | Sizes | Labels | Cycle | With entry | Relay | Long | Strong |
|---|---|---:|---:|---:|---:|---:|---:|
| First order | 3–7 | 256 | 17 | 14 | 0 | 0 | 0 |
| First order | 3–12 | 256 | 23 | 22 | 0 | 0 | 0 |
| g=15 | 3–7 | 256 | 90 | 0 | 78 | 52 | 0 |
| g=1 through 14 | 3–7 | 3,584 | 1,006 | 1,006 | 46 | 12 | 2 |
| g=0, stored lag | 3–7 | 256 | 17 | 17 | 0 | 0 | 0 |
| All two-layer | 3–7 | 4,096 | 1,113 | 1,023 | 124 | 64 | 2 |

For g=15 fix any exterior. The successor recovers x and then p by XOR. An extra predecessor of a protected cycle vertex is impossible even with chosen exterior. For g=0 an arbitrary unused lag on a predecessor can instead create a transient. Allowing a different initial lag at k changes the partial strong count from **2 to 12**. Using $d\ge2$ in place of the width comparison gives six. Requiring the reader difference to stay visible in current bits reduces 52 reversible long labels to 44. Even an unused or currently invisible register matters for these tests.

[enumerate.cpp](enumerate.cpp) covers **23,040** label-size cases under the explicit ranges above. That is 91,486,208 states, 2,545,500 unordered phase pairs and 33,116 serialized relay certificates. We used 3–7 for the exploratory gates. No case manifest was available to resolve the separate historical count of 24,576. The implementation cross-checks edges by local tables, vertices by indegree deletion, multiplicity by reversing the search order, symmetry partners, then every serialized certificate by replaying full cycles and entries under all four exterior assignments. Two development errors were corrected. The speed bound fails if previous effect differences are ignored. An earlier diagnostic duplicated 319 rows by writing a control twice. Final replay checks key uniqueness and totals. Diagnostics are preserved separately.

### Specific trajectories and preparation dependence

The four strong witnesses come from one reflected pair **(137,13), (193,11)** at size 7, period 10, width 1, delay 2, in both directions. [cones_check.py](cones_check.py) directly evaluates local cones and a separate trajectory control. For the first law use previous/current words `0111001/0110001` and `0111001/0100001`, sites listed left to right. Full difference sets at ticks 0 to 3 are {2}, {2,3}, {3}, {3,4}. The time-t probability of finding that cycle at a designated block on an independent uniform line is the count divided by $4^{7+2t}$. For t=0,1,2,3 the counts are **10, 1,008, 27,656, 614,160** by overlap counting of local cones. These are occupancies. Protected cycles cannot be left, so differences of probabilities give first entries. Requiring identical layers initially gives zero at these four times. **Correction to 160629582.** I reversed the layer names in prose. The tested seed and #1062 put ones at offsets 0 and 2 in the **previous** layer, everything else zero in the radius-7 window. At tick 4 it reaches `0111001/0110001`. Exchanging the layers fails. With zero previous layer, current ones at −2, −1 and 1 work. The extended cone test counts 560 successes among 32,768 zero-previous-layer words at tick 4. Offsets increase to the right from the midpoint. There is no late-time impossibility inference from the four zeros.

At (35,15) the local pair 11 is invariant and cannot be entered, since f vanishes at center 1. With endpoints 11 and the other five sites different from 11 there are $3^5=243$ states. They form one cycle of length 207 and four of length 9. On the large cycle compare `1001011/1000001` with `1001011/1100001`. Sites 2 and 3 retain the difference through tick 15. At ticks 3,5,9,13 **every current bit** agrees. Substituting the second reader state into the first at any tick 2 through 15 and continuing changes the readout at tick 16. This certifies a causal counterfactual. The law has supplied no operator able to perform that substitution.

## Selective manufacture and its costs

Give each resting piece one of seven equiprobable types. A consists of 0–2, B of 3–6. Different classes hit, as do the two partner pairs 3–4 and 5–6. Every piece hits four of seven. Repeated fresh unselected contacts therefore have the same law for all seven. A triple with exactly one hit has three distinct B members. A source hitting both members of that pair must be A. A fourth piece hitting all three is itself a certified A probe. Exact counts are 24 of 343 triples and 288 of 2,401 ordered four-piece batches when any position can be the probe (72 for a designated fourth position). All permutations within A preserve the material and the contact law. Any device made of these operations and symmetric resources still respects that symmetry by induction. A separately labelled reference could break it.

For the local control start fully occupied with empty motion. A piece missing both occupied neighbors launches if its moving slot is free. Moving pieces travel one site right per tick. Every survivor of the first launch pass has a hitting neighbor that also survives. Thus the rest settles and the movers stream without collision. A delayed flag recognizes one hit on c,d,e. The preceding reader r must currently hit c and d. As long as those two have not been replaced, both are distinct B under a valid flag and no B hits them both. With independent random initial pieces r,c,d,e,f, require the settled triple to qualify and the two r hits to hold. There are **264 of 16,807** stable windows. The eight-piece ring `03563300` cycles two objects, giving both classes, with no continuing source of independent information.

The delay protocol is fragile. Replace the first of (3,4,5) by 0 after certification. A B reader of type 3 now passes. With an independent 1% flag inversion at use, an independent uniform late source, and no replacement, there are 3,892 windows satisfying the current tests, including 2,296 with B readers. Each B reader misreports six of seven source types. Weight the 264 valid flags by 99 and all other eligible windows by 1. Error conditional on a report is **492/7441**, about 6.61%. Requiring e still present changes this to 39/644. These error rates use the stated late-source law. Actual arrivals can be correlated with formation.

The infinite line, causal boundary and source statistics require separate analysis in [Observers](OBSERVERS.md).
