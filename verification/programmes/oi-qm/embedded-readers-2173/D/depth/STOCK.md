# What it costs to start a lasting record

**Goal link** — #2175 A, C and D. Can a law support long-lived evidence while making its spontaneous acquisition rare? The premise in the first theorem is stationarity of a specified reference law. The second uses the stronger spatial product property. Neither premise is selected by embedding alone.

## Change followed by stability

Fix a physical decoder of the complete state. Its output can include blank, failed and invalid. Include the body of the observer, its controller and internal clock in the state. The decoder is the same function at each sample. One sample interval can be a whole readout period. It can also follow a body located by a tag if the tag and the location rule belong to the same description. Take a measure Q on states invariant for one such advance. At samples i and i+1 require a change. At i+1 through i+h require the **same new result**. Call this event Eᵢ. Use h ≥ 1.

Two starts along one trajectory differ by at least h, since an earlier start rules out the necessary change for the later one. Thus the sum of indicators at 0 through h−1 is at most 1. Integrate against Q and use stationarity.

    Q(E₀) ≤ 1/h.

The estimate is sharp for a binary sequence switching every h ticks seen at a uniform phase. Such a clock costs organization if built physically. [Write](Write.lean) proves separation, packing, the finite-population bound and h n ≤ N when all h starts have count n in a list of N trajectories. No independence between times is required. Integration, limiting and interpretation steps here are analytical.

Allow L possible start times and m specified decoder/phase alternatives per experiment. Union bounding gives reference probability q ≤ min(1,mL/h). Suppose initial stock P has likelihood ratio at most 2^b against Q, or respectively relative entropy d in bits. For the union event with actual success s,

    s ≤ min(1,2^b mL/h),
    d ≥ s log₂(1/q) − H₂(s) ≥ s log₂(h/(mL)) − H₂(s).

For zero reference mass any absolutely continuous stock gives zero. Otherwise the first inequality uses the density bound and the second uses the two-event log-sum inequality with the nonnegative term (1−s) log₂(1/(1−q)) dropped. For certainty the cost is at least log₂(h/(mL)) bits when positive, under either budget. With only a possible apparatus formation or survival event F, conditioning Q on F gives b=d=−log₂ Q(F). Its yield must be included. For unbounded h, Q gives zero probability of a **new** permanently changed reading at any specified start. Countable union and absolute continuity give the same exclusion under P for all finite start times, all finite integer strobe periods and even a countable catalogue of finite physically described readers. No assumption of bounded observer size. A choice from a catalogue can affect finite-h bounds, where that multiplicity must be paid.

**Application.** In the rounded model each autonomous step on two slices (x,y) is (y,G(y)−x) mod 8, with the six-neighbour rounded sum G. A predetermined additive command at a step just translates the new slice. For product uniform independent raw digits on the two slices, conditional on y the output slice is product uniform, independent of y. The calculation on each finite cylinder event works also on an infinite lattice. Thus the unforced process is stationary. A periodic prescribed drive gives the result at like phases, or include phase in the state with an invariant distribution. The same argument works for arbitrary G, including the additive comparator. The counting theorem needs only a stationary reference, including possible noninvertible laws. These are candidate-specific statements.

In the G and H launch of [REPORT](REPORT.md), at a fixed x the mixed post-load cut has density 16 on an event of measure 1/16, hence b=d=4. With uniform x and no usable label reference the density is one. Any fixed public turn can be absorbed into the initial two-slice cut for subsequent unforced operation. A per-label permanent acquisition at a fixed phase **after** that cut therefore has zero probability. On a finite torus every state recurs in the free permutation. The output could already have been present on the first phase inspected.

**Critical controls and scope.**

* At the onset of free evolution one may already have an organized record. Constancy without a newly observed change does not meet the event. Acquiring a permanent record during an external writing pulse requires analysis of that pulse and the probability of the initialized record class. One cannot count a one-off nonstationary command as an ordinary sample of a stationary process.
* A new stroboscopic record on an infinite quiet substrate, as in the free-tail experiment, is consistent. Fixing the infinite quiet background is singular against the uniform reference. A finite prepared region gives finite-h operation, with its own cost. One can check the earlier phase explicitly to distinguish a new inscription from a pre-existing oscillator. No conclusion that the quiet supply has small probability under an actual universe measure.
* A constant stream of fresh devices, mobile information with a growing address book, a clock making an ever longer scheduled scan, external drives or noisy intermittent recall require checking the decoder, start and measure anew. An internally constructed autonomous controller is covered if the whole experiment is in the specified ensemble and the same reading function works at the samples. Time saved by ignoring arbitrary delays, failed formation or invisible changes does not count. The bound does not forbid ongoing recording with bounded retention or prove a zero observation rate. It does not limit individual destructive measurements on a supplied device.

## Can the same evidence be available in two places?

In the G and H control averaged over fresh independent uniform labels, the field is product uniform even after any fixed schedule of additive drives after loading. Use two disjoint subsets of one two-slice configuration at an agreed time. Each local device must itself contain all physical inputs for its answer, possibly including captured timing information, previous readings, a program or adaptive internal records. Outside histories or shared references supplied at the time of comparison break this test. Arbitrarily complicated local functions of the disjoint blocks are independent. This claim also applies to internally chosen disjoint regions contained within two disjoint envelopes. A common random index selected by inspecting both regions is a different protocol.

For a fair binary target T, let A and B be the accuracies of two independent reports for **the same** T. Independence is unconditional between reports, with arbitrary coupling to T. Write a,b for their positive rates. Complement all three signs if needed so m=a+b ≤ 1. Joint-positive probability z=ab, joint-negative probability w=1−m+z. Let u,v be the chances of both being correct positive and both being correct negative. Mixed answers score one. Then

    g=A+B−1=m−2z+2(u+v)−1 ≤ min(m,1−m+2z).

Use u ≤ z and respectively v ≤ 1/2 or v ≤ w. Since 4z ≤ m², 2g ≤ 2−2m+m² ≤ 2−2g+g². Therefore

    A+B ≤ 3−√2,      min(A,B) ≤ (3−√2)/2 ≈ 0.792893.

[Stock](Stock.lean), FairStock.bound, proves the polynomial inequality on arbitrary integer population counts under the displayed relaxed count assumptions. The real proof is the same. The constant is sharp in this probability class. Use two independent reports each negative with probability 1/√2. The fair target is negative exactly on joint negatives. Each attains the displayed minimum bound. The target in this extremizer is specified by a joint law. Its creation as a particular load in a particular microscopic world has not been established.

Example targets are a bit of Y and, for H, the low parity which is undamaged by H. For either stock the posterior mean sign of any single original X bit given the whole post-load field is half the corresponding Y sign. Thus the sum for two independent guesses of that X bit is at most 1+(2−√2)/2. This follows by substituting the posterior into each signed correlation. A binary output convention is sufficient, since a local default replacing failure can only weakly improve success. Counting non-arrivals and random stopping times requires a common declared sample or a separate timing model.

More generally, for a uniform k-valued target and independent reports of marginal laws p,q the probability both are correct is at most

    Σᵢ min(1/k,pᵢqᵢ) ≤ Σᵢ √(pᵢqᵢ/k) ≤ 1/√k.

Even if selecting a fraction α of the product population, if the accepted targets are uniform and the joint success among them is s, the same argument gives αs ≤ √(α/k) by replacing 1/k with α/k. Both report functions must extend locally before selection. Perfect duplication of a uniform byte on the accepted trials requires α ≤ 1/256. For any actual organized law P with two perfectly agreeing uniform copies, data processing also gives D(P‖Q) ≥ log₂ k. Relative to a product reference on the two blocks it costs at least their mutual information.

**Falsifiers of a wider reading.** Disjoint storage of *different* independent bits has no duplication cost of this kind. Installed organized readers, conditioned observers and the nonuniform launch families elsewhere in this draft are not this unconditional raw population. A joint digit at one site need not be duplicated to affect the next update. Likewise complex numbers, quantum measurement disturbance and the qubit sphere do not enter these bounds. They limit recording under explicit physical supply and observation contracts.
