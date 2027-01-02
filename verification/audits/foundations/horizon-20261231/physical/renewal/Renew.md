# C. Two measurements and a complete autonomous return

Goal link to #2141 and #1973 M1–M4. Can the binary rounded dynamics put a detector back into working order after an actual use? **Yes for repeated access to two retained input bits.** Four consecutive sites suffice, with no intervention or disposal during the run. The apparatus, measured source and target all return. No new supply of information is generated.

## Search and physical criterion

Use the six-neighbour update with q=2. A site toggles the bit in its older slot when its current neighbour count is 2, 3 or 4. Search finite lines on an otherwise zero background. Require a sample site with independent binary values on the two initial slices, a distinct pointer initially zero on both slices, and a distinct adjacent target. Vary all remaining equipment bits on both slices, holding them fixed across the four inputs. Ask that the pointer write the two inputs at ticks 1 and 2, the target take their complements at ticks 2 and 3, and an isolated pointer flip change the corresponding action. Require exact two-slice return at tick 6.

[renew.py](renew.py) evolves sparse sets on the full lattice. Of 16 assignments on a line of three sites none pass. Of 192 on four sites only the following design and its reflection pass. These are finite controls for this criterion. Other timings, shapes or coding conventions are outside that search.

## Construction

Take consecutive sites 0 through 3 on the first coordinate axis. Call them sample S, pointer P, action target A and enable E. Prepare both slices with P=0, A=1, E=1, and S equal to y at tick −1 and x at tick 0. The two sample bits may be chosen independently. All other sites are zero. No external clock, reset command or special update is applied after loading.

Every exterior site has at most one neighbour on the line and therefore stays clear by induction. On the line the two endpoints copy their older values. The sample alternates x and y, and the enable is always one. Each interior site toggles its older value just when its two neighbours are active. Equivalently,

    P(t+1) = P(t−1) XOR (S(t) AND A(t))
    A(t+1) = A(t−1) XOR P(t)

The rule itself now schedules both measurements and the reset.

| Tick | S | P | A |
|---|---|---|---|
| −1 | y | 0 | 1 |
| 0 | x | 0 | 1 |
| 1 | y | x | 1 |
| 2 | x | y | 1−x |
| 3 | y | x | 1−y |
| 4 | x | y | 1 |
| 5 | y | 0 | 1 |
| 6 | x | 0 | 1 |

At each of ticks 2 and 3 the target has toggled its older slot if the corresponding sample was one. Both results are in A's two slots at tick 3. Flipping P immediately before either action reverses that target value for every input. This causal diagnostic is separate from the uninterrupted run. Both slices at ticks 5 and 6 match those at −1 and 0 over the entire lattice. Determinism gives the same experiment at every multiple of six. With both sample slots zero, the ready apparatus stays stationary.

## What renewal costs

At most four spatial sites, eight binary coordinates across the two slices and six ticks per pair are needed in the specified vacuum. No growing counter is needed for the action. The law keeps the inputs available during reset. A passive observer cannot infer a cycle count from the final state. The whole process carries at most four distinguishable input cases, even over arbitrarily many cycles. There is no permanent log, second consumer, independently changing input stream or demonstrated in-model loader here. Physical energy, the availability of the initial vacuum and maintaining external timing for any downstream use are separate questions.

To isolate the role of the source, grant an ideal drive of S, one value per tick, with E still fixed and no other changes to the interior update. Write the six supplied bits as x,y,u,v,w,z. Returning **both** interior sites on **both** slices at tick 6 holds exactly when

    u ≤ x, v ≤ y, w = x, z = y.

Indeed P at ticks 3 and 4 equals x OR u and y OR v. The required A at ticks 5 and 6, together with P at tick 5 equal to zero, implies A is one at ticks 4 and 5. This forces u ≤ x and v ≤ y. Clearing P at ticks 5 and 6 then requires w=x and z=y. Substitution proves sufficiency. Exactly nine of 64 drives pass. For x=y=1 the first four pointer writes are one under every drive, ruling out a two-slice reset through tick 5. Six ticks is therefore optimal for a common reset deadline with this initial equipment, fixed enable and update, even granting arbitrary sample driving. This condition on the drive is specific to the six-tick protocol. The autonomous alternating endpoint already supplies the required replay.

## Disturbance control

The same line works indefinitely with arbitrary initial binary data at first coordinates ≥6, keeping the stated vacuum elsewhere off the line. The two complete planes at first coordinates 4 and 5 are initially zero on both slices. Each cell there has at most one neighbour outside the two planes. They remain clear and separate the two systems forever. With only the plane at 4 empty, putting one additional excitation at (5,0,0) on both slices for x=y=1 gives A=1 at tick 3 instead of zero. The program checks this failure and the corresponding two-plane control. In particular any finite bank of perturbations on the far side of the two-plane gap in the vacuum background is harmless.

The separating planes are **infinite** and their initial vacancy is an assumption. This does not give a finite shell against arbitrary surroundings. A finite piece has edges and corners, where more than one outside neighbour can enter. For a finite horizon of T ticks, initial vacuum agreement in a T-neighbourhood of the line on both slices suffices by locality. That preparation cost grows with T. No generic noise correction or finite-duration-independent enclosure follows.

## Evidence

[Renew.lean](Renew.lean) proves the three-dimensional embedding and confinement, exact renewal and the acted readings in every cycle, both pointer interventions, the driven update and exact replay condition, the five-tick obstruction and the permanent one-sided isolation. The bounded design search and explicit failure with one vacant plane are computational. The information and resource interpretations are arguments here. Run Lean 4.37.1 with warnings as errors and use `python3 -I -B renew.py` for the search and controls.
