# Executed write, hold and readback after the 24-tick return

**Goal link.** Establish whether one existing microscopic update supplies a separate, held bit record that an operation can actually read. This tests basic observer realizability at a stated delay and accuracy. [#914](https://github.com/amaybaum/incompleteness/issues/914) · [Owner authorization for independent plan review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7383778847)

## Starting evidence

Reuse the transversely uniform binary sector of the Main section 3.2 update on the periodic 24 x 4 x 4 box. For both source bits b, use the reviewed initial pair u[-1] = 0 and u[0](j) = b at plane 0, with zero background elsewhere. Plane 1 acquires b at tick 1 and carries it again at tick 25. The source and the rest of the field participate in the same recurrence. The sourcing audit left the executing read and observer-record adequacy open. [Reviewed sourcing result](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/programmes/oi-qm/reconstruction/sourcing-criteria-audit-914-20261203/RESULT.md#L99) · [Book section 1.11](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/book/ch01-observation.md#L265)

## One native comparison

Keep the update, box, time origin, two preparations and returned carrier fixed. Inspect the next neighboring plane 2, in its native two-slice state, as the one candidate register. Its pre-write ready condition must be the same for b = 0 and b = 1 at the tick-25 cut. The candidate write is the native plane-1-to-plane-2 step at tick 26. Require a physical encoding held in plane 2 through tick 27. Test the fixed downstream plane 3 as the separate read destination by tick 29. The tick-26 write to tick-29 read delay is three ticks. A successful read must deliver the exact bit for both matched preparations through the native operations in that window.

Track the write, intervening hold and final execute/read separately using the local support of the unchanged update. Count the two slices, the background, contact paths, any clock or selector actually used, and the state of the proposed read destination. Use explicit source paths to check that the held register supplies the record at read, including possible redundant routes from the circulating field. If the physical support admits a matched control varying the held encoding at read with the other read inputs fixed, use it within the same comparison. An algebraic variation can identify a dependency, and a physically admitted preparation or intervention is needed to count it as executed readback. An external inspection of a lattice cell can diagnose a state only.

## Verdict and stopping point

At each stage record b, the initial and actual readiness, the proposed contact, the held encoding and the final output or failure. Include absent native operations, failed writes, indistinguishable or erased held states, and unreadable or incorrect final records. A positive scoped result requires the executed acquisition, write, hold and read on this matched pair. If a step fails or a condition cannot be sourced, identify the first unsupported link and its timing, resource or architecture dependence. This comparison uses the declared preparation as a conditional input and claims neither preparation formation nor quantum selection.

## Review and authorization

Check the exact draft against the published 24-tick evidence and the original held-record gap. The two b arms, one register, one downstream destination and one read window define the paper scope. Return for a separate execution decision after independent plan acceptance. Existing holds on #1735 and #1736 and the formal sourcing gates apply throughout.
