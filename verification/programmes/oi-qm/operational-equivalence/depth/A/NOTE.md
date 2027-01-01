# Native activation without a saved answer

A · post-comparison AI check · preliminary. I verified the four first returns and depth input manifests before using COMPARISON, B's model, the writer's boundary analysis and my sealed A results. The law and time indices are unchanged. Only the passive tick is installed. Timed readings, interventions and changed stocks below are separate tests.

**A real toggle occurs.** Write V for the 16,384 uniform starts at 0 with p11 and q2 through q10 zero. Set X=q0, Y=p0 and w=q1. Direct stock is V conditioned on w=0. For a site j the net input z_j(t) is the sum of the two neighbouring currents. Define the launch parities

    U = p1+p3+p5+p7+p9
    H = p3+p5+p7+p9
    B = q11+Y+p4+p6+p8+p10.

The actual step on the local pair at 6 is (Q,P) → (P+z,Q). Binary propagation gives

| Site | Old p at 6 | z at 6 | New q at 7 |
|---|---|---|---|
| 5 | X+U | X | U |
| 7 | X+H | X | H |
| 8 | w+B | w | B |

Each old pair and each new pair separately is uniform even conditioned on its indicated bit. At fixed old pair the bit determines which transition occurs. For example toggling q1,q11,p0,p2,p10 at launch changes w, leaves the pair at 8 at 6 unchanged and changes its next current. Flipping only w instead changes both the old p and z, cancelling at the output. The corresponding fixed-pair changes at 5 and 7 are X with p1 and X with p3 respectively.

**Weights and access.** For each possible old pair, the following weights are fractions of all attempts in that preparation. The entries are the weights of a swap and a swap with the new current flipped.

| Input | Site 8 | Site 5 or 7 separately |
|---|---|---|
| Direct | 1/4, 0 | 1/8, 1/8 |
| V success, w=0 | 1/8, 0 | 1/16, 1/16 |
| V failure, w=1 | 0, 1/8 | 1/16, 1/16 |

V success has mass 1/2. Its normalized trajectory law agrees with direct stock for equal subsequent settings. An exposed preparation or flag label remains in B's joint description, so different such labels cannot be matched. If absent, a clocked record of the old p and next q at 8 distinguishes the two conditional V laws perfectly. The new local pair alone gives chance on the fair mixture. In fact q8(5)+q8(7)=w. At tick 7 the previous slot contains Q. On unfiltered V the old P cannot be read from that pair. One retained P bit suffices given timing and a comparison, and zero fails. This transition enacts a controlled inversion. It supplies no extra z register, no retained branch label and no loading procedure. Choosing between an independent old datum and an independent fresh one requires a changing data coefficient. With independent raw selector and data bits the best single affine output succeeds on 6/8. No such fresh feed is installed.

**Change the source after committing the exterior at 2.** Add offsets a,b to its current and previous slots once, then let the ring evolve. The three old p entries are unchanged. The net inputs become X+a, X+a, w+b. The sites 5–7 at 6 still carry both original differences X,Y+w. If source rewriting continues, replace b in the third net input by the total change to q0 at 3 relative to free motion. Later source changes cannot reach these transitions.

For a common absolute replacement (h,k) at 2 only, a=X+p1+h and b=w+q11+Y+k. The net inputs are now p1+h, p1+h, q11+Y+k. For every fixed replacement each net input matches its intended bit on 1/2 of V and 1/2 of direct stock. A constant zero guess for the direct flag alone would always succeed. The five-slot flip above arrives solely in p0 at 2. Clamping that slot annihilates the difference completely, so no later observation of the clamped ring can recover w on V without other records. This conclusion excludes access to the displaced source and overwrite equipment. It does not hold for known additive offsets.

**Waiting.** The full update repeats after 12 ticks. Across a passive period the only exterior single-site pairs determining X are at 11, through q11(1)=p11(2)=X. On V only q1(0)=p1(1)=w exposes the flag, recurring at 12 and 13. Y never appears this way. Under one common clamp the extra q1(11)=p1(12)=X+h appears instead. Clocked full exterior single-site traces recover X except at 6, w on V except at 6 and 7, and Y nowhere. With a single local pair sampled at a uniform unknown phase, optimal exterior guessing on the passive ring is 13/24 for X or w and 1/2 for Y. Worst-phase optimal success is 1/2, since at 3 each pair is independent of each label and a constant guess attains chance. A mark at a known phase does not supply a timing signal.

**Repairs and bypass.** No exterior slot at 2 through 10 vanishes identically on direct stock, as a literal failure flag must. At 11 only q11(11)=p11(0) does. Tying p11=w instead of p11=0 preserves all successes and moves the first post-cut literal flag to 11, changing D6(6) to X+w on that new family.

For an unmasked X in block 8–10 at both 3 and 6, try supplying p7=p9 and p1=p5 on direct stock. Now q9(3)=X, z9(4)=z9(6)=0, and site 9 keeps X in alternating slots through 8. D7(6)=Y still holds. Two extra independent auxiliary equations are minimal for fixed literal slots at both deadlines, with X independent of the auxiliaries. The candidate masks on X at 3 are p7+p9 and p9, at 6 they are U and p1+p5+p7+p9. Every cross-time pair is independent. The two equations jointly hold on 1/4 of direct stock. They violate pairing compatibility with the fixed q slots. The apparent hold is vulnerable to a source change.

A one-slot edit to q9(3) flips p9(6). But changing X alone at launch changes the entire first block at 3 by exactly q9 and p10. That block contribution propagates to q6 and p7 alone, inside the Y port. All sensitivity to X at 6 outside sites 6,7 therefore comes through the rest of the state when auxiliaries are held fixed. Moreover a common absolute source clamp at 2 leaves only p5 and p7 sensitive to X at 6. Even the apparent hold at 9 fails that test. These are linear path decompositions and fault controls. They authorize no swapping operation.

**Receipt.** Run `python3 -B activation.py` and compare with activation.json. The script propagates every input direction, counts all 16,384 V starts under free motion and all four clamps, and checks complete passive periods. An initial trial encoder omitted the final zero p11 and stopped on an index error. The corrected 24-slot run and byte comparison passed. The scope is the stated finite ring and output convention.
