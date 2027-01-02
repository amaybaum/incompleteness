# B · Two retained records can drive a later physical decision

**#2177 · #1973 M1, M3–M5.** Two initially independent bits enter separate [nine-site recorders](../../successors/III/REPORT.md). The pointer copies appear at tick 12. At 24 **both recorders have returned exactly**, yet a record of each answer exists twelve lattice steps beyond its square. At 27 a third subsystem computes their AND or OR. Its program is a single initially prepared trit. No external timing pulses, selection of successful runs or control inputs occur after preparation.

These are moving records. The square returns without restoring its surroundings. The demonstration establishes finite retention and physical use. It has a definite service failure, even in perfect surroundings. The first departure from the intended square trajectory on an active blank-input arm occurs at tick 43.

## Exact preparation

Use the rounded cubic update in SM §4.2 at 46d6c5d3ff651a854656e11e2c66137551ff8cca, with q = 3 and both slices of background b = 1. A tick sends the pair of older and current fields (U,V) to (V,W). On the integer representatives

$$
W(v)=\left(\left\lfloor(1+\sum_{u\sim v}V(u))/3\right\rfloor-U(v)\right)\bmod q .
$$

Use a rectangle in the z = 0 plane. Below, each row is a triple of **displacements** at x = 0,1,2. Add to the older slice if x+y is even and the current slice if odd. Leave the other slice at b. Let a,c be source bits, t,u initial target bits, and p the program. For a source a with target t, put s = 2t−1.

| Row y | Displacement triple |
|---|---|
| 0 | (s,s,−1) |
| 1 | (−a,1−2a,−a) |
| 2 | (−1,−s,−s) |
| 3–12 | (0,0,0), (0,−1,0), (1,1,1), (−1,0,0), (0,−1,0), (1,−1,1), (0,0,1), (−1,1,0), (−1,0,−1), (0,0,0) |
| 13–16 | (0,1,0), (−1,1,−1), (−1,0,−1), (0,0,0) |
| 17 | (0,1,p) |
| 18–34 | Reflect rows 0–16 by y ↦ 34−y with c,u in place of a,t |

The program changes only (2,17,0) on the newer slice. The left and right precharges have no source dependence. With blank targets t=u=0, use V at x=1, z=0 to read the following integer values. The indicated powers of time refer to the field after that many updates.

| Tick | Left row and value | Right row and value | Physical consequence |
|---|---|---|---|
| 12 | 2 gives 2−2a | 32 gives 2−2c | Complementary pointer ports in the squares. The original direct pointer ports at rows 0 and 34 give 2a and 2c. |
| 13 | 3 gives 1−a | 31 gives 1−c | First exterior responses. |
| 24 | 14 gives 2−a | 20 gives 2−c | Both squares are back at their initial two slices. |
| 26 | 16 gives 1−a | 18 gives 1−c | Two arrivals next to the receiver. |
| 27 | Row 17 gives 2−AND(a,c) for p=0 | The same site gives 2−OR(a,c) for p=1 | A microscopic operation consumes the two earlier records. |
| 36 | 2 gives 2−2a | 32 gives 2−2c | Correct second recording of the **same** inputs. |

For blank targets, every square site on both slices agrees with its uncoupled trajectory through tick 42. If the bit is one, the square departs at 43 and misses its second restoration at 48. This statement follows by exact finite calculation on the specified preparation. It is stronger than checking just the two decoded answers.

## Why the answer survives

An exterior site has at most one neighbor in a rectangular slab. At q=3 all displacements lie between −1 and 1, so the exterior stays flat. The two spatial parity classes alternate, leaving one active slice value per site. This isolation is specific to the prepared background.

With a=c=t=u=0 the initial row pattern oscillates with period four. Indeed the sum of the neighboring displacements of every site inside has absolute value at most one, checked directly on the rows including the join. Every updated active displacement therefore reverses sign. At time h the active current sites have sign factor +1,−1,−1,+1 for h mod 4 = 0,1,2,3 respectively. Both program settings work.

For a=1,t=0 the isolated left pointer displacement at row 2, x=1 at times 0,2,…,12 is +1,−1,+1,−1,+1,0,−1. Its neighbor two steps down the strip has the opposite sign to the zero-input pointer. The border is insensitive until tick 12. Then the sum of displacements at the row-3 update changes from 0 to −2, producing −1 instead of 0. The wings of row 3 do not get this signal at that step. The right arm is the reflected instance. Through tick 12 the entire exterior of the squares is identical across the four source choices for fixed p.

At each subsequent destination row y = 4,…,16, the incoming time is h = y+9. At this time the reference total of six neighbors at x=1 is 6b−1. This follows by multiplying the initial displacement sum by the sign factor above. The next reference center displacement is 0 or 1. The only earlier affected neighbor can be the immediately preceding center. Lowering that one value by one lowers the total to 6b−2, which lowers the rounded answer by one without wrap. Everything strictly ahead stays unchanged until the leading difference arrives. This proves a speed of one site per tick, even if the region behind the signal later changes arbitrarily. The old slice at the new site and the other neighbors are still identical. For the finite two-arm device the argument is applied inside each incoming cone up to their meeting. It may equivalently be applied with the opposite arm held at the zero-input preparation, since the opposite signal cannot arrive earlier.

At tick 26 the two incoming trits contribute displacements −a,−c. The program contributes −p. The remaining three neighbors contribute zero, and the old receiver displacement is −1. The updated displacement is 1−[a+c+p ≥ 2]. Thus both distinguishable alternatives are used in a subsequent physical interaction. The signal is independent of later access to the original square. In particular, the tick-27 receiver's entire three-tick backward cone starts within rows 14–20 at tick 24. Replacing the two incoming values there while keeping the rest of that cone fixed changes the result exactly as predicted. [The replay](replay.py) tests this intervention on all 32 combinations of actual run and substituted pair. A second control substitutes only the two complementary pointers at tick 12 in each blank run. In all 32 cases the receivers at 24 and the gate at 27 follow the substituted bits. Both substitutions are causal checks only. The autonomous runs need no intervention.

**Delay.** Repeat the four rows 13–16 a total of k+1 times on each arm, with k ≥ 0. Reflect about j = 17+4k and move the comparator there. The same neighboring sums and sign factors repeat. The unchanged interior of each backward cone therefore gives an exact result at tick j+10 = 27+4k for any chosen finite k. A signal can remain usable long after its original recorder has failed. For k=6 the gate fires at tick 51. The angular orientation, phase and onward precharge are physical resources. This proof does not give a stationary memory of arbitrary duration or an unlimited train of independently writable bits.

## What happens without blanks

In the 35-row device, varying t,u as well as a,c,p gives 32 initial conditions. Exact evolution in **all 32** preserves each square trajectory through 24 and restores both two-slice codes then. At tick 15 the receiver already computes the same programmed gate on the initial t,u. At tick 24 three disjoint sites on the left have the following content, in actual representatives.

| Site, slice | Result |
|---|---|
| (1,8,0), current | a XOR t, the tick-12 pointer bit |
| (0,7,0), current | 1+a |
| (0,14,0), older | Nonzero exactly when t=1 |

The right arm has the reflected results. This is a finite microscopic encoding of all three answers. Only the stated receiver uses have been implemented. In particular the controller does **not** give the requested gate on the tick-12 pointers with arbitrary targets. The numerical receiver code agrees in 13 of 32 cases, including all eight blank cases. On a local pair (1,1) the first square disturbance occurs at tick 31. An early test expecting every nonblank target to cause a disturbance by 24 failed. Exhaustive evaluation exposed the retained information above. A larger alphabet can also break the return. For q=8,b=3,a=1,c=t=u=p=0 the left square first differs at 22 and fails restoration at 24, even though the outgoing signal reaches row 14. The first failed search diagnostic is recorded in [BFS](BFS.md). During design, a short truncation also gave an incorrect signal in a trial strip. The construction here terminates in a matched receiver, and the row proof explicitly includes the join.

## Limits and resource account

- **Organization.** The pair occupies 105+24k sites with two slices each. Its checkerboard design prepares one trit per site on a fixed phase and fixes the other to background. Both targets are known blanks for the comparison service. The preparation includes the correlated clock pattern, the reference corners, p, the isolation and all initial statuses. For H ticks it suffices to prepare the two slices on a box of at most (3+2H)(35+8k+2H)(1+2H) sites. Outside that box has no causal influence on the rectangle in time. No infinite energy or entropy inference follows. A uniform independent reference preparation on that box would assign each fixed assignment probability 3 raised to minus twice its site count. That is an optional information cost relative to the reference, with no conversion to energy or assertion of entropy production.
- **New inputs and renewal.** The two loaded inputs can vary independently. Correlating them or passively labelling them does not alter any pointwise relation. The switching and timing of the gate use the prepared pattern alone. Neither extracting a later fresh specimen from ordinary surroundings nor replacing the old one has been built. A separate prepared copy of the entire paired arrangement supplies another trial at linear site cost. Disjoint rectangles at lattice distance at least three have no site receiving two active neighbors from different rectangles, so that separation works for arbitrary joint laws on prepared codes. They need fresh material. Repair and manufacture of that organization remain open.
- **Recurrence.** For q=3 with a flat exterior this particular finite rectangle is invariant. Its two-slice rule is one-to-one since the older slice is recovered by subtraction. At even times the inactive checkerboard remains fixed. The two-tick map is thus a permutation of at most 3 raised to the site count N active words. At a common recurrence of all these orbits any initial exterior memory independent of the source is the same again. No such memory can distinguish both inputs forever in this closed fixture. At one common readout time, retaining m arbitrary binary results in r active trits with a fixed decoder requires 2^m ≤ 3^r. A separate clock, waste or external archive counts if it contributes to the read. This uses finite alphabet, isolation and the particular evolution, with no assumption of a finite universe, universal reversibility or unavoidable heat cost.
- **R3 and excess ability.** The square retains its control on all supplied pair inputs at contact. The extension preserves correlations with isolated spectators by pointwise dynamics. The square's return leaves records outside. This open subsystem does not implement a universal reversible measurement across an entire state space or for nearby arbitrary matter. A parity experiment can benefit from a physical way of comparing two answers, but this q=3 apparatus does not connect by itself to the q=2 preparation code in the accepted imitation. A second operation after a prepared measurement is physically possible here. The restriction to one particular original readout therefore needs justification.

## Verification boundary

Use Python 3.11 or later and Lean 4.33.0 from this directory.

```sh
python3 -IB replay.py
lean -j1 Endpoints.lean
```

The [Lean proof](Endpoints.lean) uses full infinite fields. MovingAnswer.step and tail prove the propagating decrement given the reference totals and no wrap. MovingAnswer.receiver proves the gate for any permitted q and b given the incoming local configuration. The periodic reference, meeting of the two fronts, width extension, resource bounds and physical interpretation use the analytical arguments above. Numerical replay checks both slices against both bare devices in all eight blank cases at each of three lengths and all 32 initial choices on the standard apparatus. It evolves the potentially nonconstant sites and all possible newly affected sites of the three-dimensional rule without a prescribed wall. Neither full numerical trajectory nor the 42-tick service claim is asserted as a Lean theorem.
