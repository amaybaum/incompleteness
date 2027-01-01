# An answer can drive the next instrument

The distinction between a fixed output and an observer reading an arbitrary transcript is decisive. These are exact raw currents at specified places and times. First comes the law, then a particular supplied arrangement. An external party provides the launch, sites, fresh data and clocks. No later port in this experiment is set according to a reading of the field. No conversion of a current to a gate by the analyst occurs.

## Physical launch

Work on the cubic lattice. Set a,b,c to the negative x,y,z unit vectors. Use displacement d from 3, represented in −3,…,4. Let R(s)=floor((s+1)/3), N(d)=((d+3) mod 8)−3. Advance by N(R(sum of six neighbor displacements)−old displacement). This follows exactly since the background contributes 18. Both slices survive in the reversible step. Here and below "pilot" means the actual current two sites behind the output location. All ports add their indicated figures modulo eight.

| Tick | Supplied or generated in the first stage |
|---|---|
| −2 | +2 at 4c. All else flat. |
| −1 | Unknown h at c, −1 at both 2c±a, all else flat. Use h fair, independent of all data. |
| 0 | Generated h−1 at 2c and −2 at 4c. Now supply −X,−Y at 2a,2b. |
| 1 | Generated −h at c, +1 on the two original driver sites, −1 at 3c. |
| 2 | Generated records X,Y and pilot 1−h, at 2a,2b,2c. Now supply +1 at a+c for X or b+c for Y. |
| 3 | At a,b the displacements are X(1−j), Yj. At c the displacement is R(2−h)+h=1. |
| 4 | The raw origin digit is 3 plus the selected bit. All other values score failure. |

The exact seeds, symmetric use of known sites and quiescent field are paid resources. No clock or assembly is generated from unselected material. The old h also travels directly to the compensating gate. Calling the record the sole channel would be false. The input digits are new after the first reading. The direct h term and the write together correct this particular hardware uncertainty. In the first cut the full current above plane z=−1 at tick 1 is flat. At tick 2 the entire region z≥−1 is flat except for the two records. All assertions about the first response and relevant cut follow from [Front](../control/Front.lean), including measure, build, response and fromLaunch. The signed port values in the unperturbed protocol are already canonical on flat sites.

### What the comparison supports

* In the revised loading all 16 trials work. Holding the written cell at any fixed one of the eight possible values gives at most 12/16 hits. This clamp overwrites information, so it is a diagnostic. A feasible comparison moves one driver from 2c+a to 6b, holding its magnitude, supply count, timing and task fixed. It scores 6/8 on each command. This changes geometry as well as feedback. A's separate equal-amplitude control preserves the record distribution and decorrelates it from the defect. Its full comparison and attribution checks are in [A](../independent/A/REPORT.md).
* A functional build here requires correct answers for every possible fresh input. Both nominal h cases pass. In the relocation control h=0 leaves the written value at 0 and h=1 leaves it at 0, so the one active changed threshold is independent of h. See replay for the actual scores. There is no independent self-test of readiness. The functioning of another arrangement, or omitting a support that proves unnecessary, does not establish an optimal price.
* Among all 7 nonzero digit changes at each site of the radius-4 initial ball (−2) and radius-5 ball (−1), 543/903 and 1,168/1,617 settings work on every input including both h. Hits total 12,078/14,448 and 23,063/25,872 with 66 and 224 invalid respectively. This is a perturbation study with a uniform site and change on a specified slice. The balls follow from the old-value edge costing two ticks without displacement and every ordinary edge costing one. No conditioning on readable success. The radii contain 129 and 231 digits. Specifying the whole two-ball stock with just h free fair costs 1,079 bits of departure from uniform. This prices one particular sufficient family of size two on that cone.
* The earlier +2 data loading at tick 1 worked once, then failed direct composition. Preserve the early test separately. The revised −1 data at tick 0 change the preparation and deadline relative to data. Never pool the scores. The absence of the brake can still permit perfect selection. Calibration of this installation is a sufficient mechanism, without a proof it is the least expensive.

## Two modes under the same law

Repeat with the output center two sites higher (+z), two ticks later at each stage. The next data are supplied two planes ahead at the same tick as the present request. The symbols start negative and become two positive records by the time of their request. Let Sᵢ be the fresh selected bit and Bᵢ the literal answer displacement.

    B₁ = S₁
    Bᵢ = Sᵢ AND (Bᵢ₋₁ OR rᵢ)    for i > 1.

For rᵢ=0 the next apparatus uses the previous answer. A zero disables it until a restart. For rᵢ=1 give one extra +1 at (1,0,−1) relative to the new center on that request tick, independent of all bits. It ensures a fresh selection even after a zero. The whole pulse pattern can be fixed before the data. This is a change in supplied resources. For all restarts the per-request scores stay at one for every finite length in this moving protocol. Without restarts they are (1+2^{−(i−1)})/2 on trial i under independent fair data and requests, since the prior product is one with probability 2^{−(i−1)}. A zero is still a valid answer to the product task.

**Why there is no hidden wire.** At a stage start with the two records at z=0, all other sites z≥−1 flat on the current slice and z≥0 flat on the old slice. Only the old value k at c and the current p at 2c are needed from behind the front. The two data marks have no common horizontal neighbor. In the plane z=1 opposite signed data above and below sum to at most one in absolute value. At the next tick everything at z≥1 remains flat. On z=0 the only horizontal thresholds reached are the selected data gate, if active. The restart wire has no such data neighbor. At c the current is N(R(1+r+p)−k), with r=0 for the first stage. For all later stages k=0, p=Bᵢ₋₁. Thus the bias delivered is p or one. At the second tick z≥1 is flat except the next data at z=2, from subtracting their old values. The just-produced answer serves as p for the next stage. Arbitrary waste outside the cut cannot outrun it. The translation in the proof changes coordinates only. No global displacement or data inspection is executed.

[Restart.launch](../control/Restart.lean) checks this statement for every finite mixed programme from the two original slices. [checks/paths.py](../checks/paths.py) covers 4,096 three-stage launches. For any finite prefix, a finite installation can copy the two starting slices on the union of the relevant backward cones. An outer bound for n replies is two balls each of radius 4n+2 about the first origin, since the last reply is at time 2n+2 and distance 2n−2. The number of sites in a radius R ball is (4R³+6R²+8R+3)/3. A torus with side greater than twice this radius plus two suffices. Charge that stock, all pulse and read ports, timing and increasingly distant sites. A team reading every answer centrally must also provide a return path. This theorem gives no such path. It does not prove indefinite reuse of a single site or production of fresh material.

### Without timed inputs

The independently checked [closed pair](../depth/B/REPORT.md) puts both choices and both pairs in the starting slices. Full six-neighbor evolution produces the first selected bit and then the product with the second selected bit. The second stage has a two-slice terminal cone in which the sole varying contribution from stage one is the physical answer. It survives both forced-link tests. The input selection is preprogrammed. Even under an intervention holding the early reader flat, that separate installation can work, so it cannot stand in for the live calibration comparison.

### A precise change in predictive state

Fix the fresh input law or word, initial h and the moving command menu. Both h histories have identical answer lists for every finite word. This is [Front.same](../control/Port.lean) and extends to mixed programmes by Restart.launch. Use induction on the common answers for an adaptive policy using only these answers and coupled reference data. Equal joint laws of the retained data, future drive and passive reference give equal joint responses by push-forward. Coupling a reference only by its marginal would be insufficient.

Allow one more pulse, −1 at 2c with the first request. The bias becomes R(1−h)+h=h and the answer becomes h times the selected bit. For X=Y=1 the two replies are different for either question. This is Front.splitPort. Thus retaining h (also available as the written digit plus one) jointly with the input data and reference suffices in the enlarged menu, and that binary split is necessary on the 11 fiber for deterministic starts. For the fair h mixture the additional information on that fiber is one bit. Other fibers need not split. This is a reversible translation on the cut, with no proof that an inhabitant can build the extra port. For this channel the prediction can be falsified by a single verified wrong digit on an exact launch. This is a model test, with no claim that these ports describe a material in nature.
