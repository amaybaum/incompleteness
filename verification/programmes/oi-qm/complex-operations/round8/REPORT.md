# Can reciprocal physical readings genuinely exclude each other?

## Decision

**Reciprocity works. Genuine incompatibility remains unestablished.** The selected binary cubic rule and the rounded binary cubic rule both admit a physical contact that transmits one reading forward and the other backward, with calibrated labels. In both examples a single run suffices to recover both readings. The rounded apparatus can give the appearance of exclusion even when the relevant information is already at its ports.

The most restrictive conclusion applies to any such exact contact. If the observer can prepare a partner with both readings known and read opposite questions on the two outputs together, that contact itself gives a joint measurement of the input. This obstruction does not depend on the size of the apparatus or linearity. A quantitative test below also covers partners with uncertain readings.

This is exploratory research for #2116, #1973 M2 and #914. One Codex investigator, independent of the concurrent Claude investigation. The question was motivated by the owner's discussion of reciprocity. The calculations here use the released laws and our own examples. No comparison with ongoing work, priority claim, Lean check or independent review. No change to OI or its manuscripts.

## What counts

A measurement is a physical procedure with a classical outcome. Two measurements X and P are compatible if some allowed single procedure on **one** specimen gives two outputs whose respective distributions agree with X and P on **every** allowed preparation. No constraint is placed on what survives. Randomization, history and decoding are allowed. Showing that a particular sequence disturbs its input gives no exclusion. Nor does merely assigning simultaneous microscopic values prove a joint physical procedure exists.

We distinguish three claims.

- **Fixed interface.** No joint procedure within stated access, timing and preparation limits.
- **Physical incompatibility.** No joint procedure among all operations justified as available in the given physical model. The observer restrictions must themselves be justified.
- **Selection by OI.** The required preparations, interactions and restrictions follow from the framework. Neither example reaches this level.

The devices below implement an input-output test, not a reusable closed gate. Write the two input pairs as (x,p) and (u,v). The target contact in bits, with ⊕ denoting XOR, is

    (x,p | u,v) → (x, p ⊕ v | u ⊕ x, v).

The two directions have to operate in the same run, with independent inputs. For statistical readings use signs +1 and −1 for bits 0 and 1. The corresponding condition on independent inputs is multiplication of the two X means at the right X output, and multiplication of the two P means at the left P output. Both output tests must be possible together with those marginals. This last requirement has physical content. We do not assume the action extends to arbitrary correlated environments.

## Why a known partner settles the input question

Read left P and right X together. With known (u,v), XOR v into the former and u into the latter. This gives p and x. The same proof for distributions uses the fact that multiplying a binary outcome by a known sign corrects its mean and hence its entire marginal. There is no need to assume a joint input distribution or restore either system.

Thus in a deterministic finite realization with independently preparable individual starts, deterministic readings on those starts, repeatable calibration and the specified parallel output access, a single known partner suffices. Having a deterministic underlying law alone does **not** give the observer the ability to prepare or calibrate such a partner. If sharp partners can only be approached, this argument gives approximate joint measurements. Exact compatibility then needs an attainable limit or a closed measurement class.

### A quantitative test without known partners

Pick two independent fair labels a,b in {−1,+1} for a preparation. Define α = E[aX] and β = E[bP] in separate experiments. Let δ be an upper bound on the total variation distance between the outcome distributions for the two equally mixed parity classes ab = +1 and ab = −1, for every admissible procedure. Include any ancillary systems, their labels and subsequent records accessible to the observer. Parity hiding is an additional test, not an OI axiom.

For any simultaneous guesses G,H in {−1,+1},

    aG + bH ≤ 1 + abGH.

The four possibilities for aG and bH prove it pointwise. The expectation of abGH is bounded by δ, since GH is a sign trying to guess the parity. Thus one joint measurement of the original readings implies α + β ≤ 1 + δ, with output signs chosen for positive scores. For equally reliable readings and perfect parity hiding, a joint reader succeeds on a uniformly requested bit with probability at most 3/4.

Now take an independent second preparation with known labels c,d and scores γ,η. Measure right X and left P together after contact, then multiply their signs by c and d respectively. These are joint guesses for a,b. The product conditions above and independence give

    αγ + βη ≤ 1 + δ.

In particular two independent uses of the same preparation scheme give **α² + β² ≤ 1 + δ**. The partner need only be independent of the first preparation, with its labels available. For a fixed known partner the two scores can both be set to one by sign correction. If the implemented marginal laws differ from the product predictions by mean total variation errors εX and εP averaged over the labels, add 2(εX + εP) to the right hand side. This follows by bounding each change in sign expectation by twice the error.

A violation of the linear bound for the original readings witnesses incompatibility only if the parity bound covers **the same** full observer class. In our rounded example, give the input bits themselves as labels. One selected reading alone conceals parity, but a known partner and opposite output questions recover it exactly. Then δ = 1. Calibrating δ solely against the two separate questions would give a false positive.

### Check against a qubit

Let X be the diagonal matrix with entries 1, −1 and P the matrix exchanging the two basis vectors. Prepare (I + (aX + bP)/√2)/2. These are density matrices since X and P square to I and anticommute. Either parity mixture is I/2, so all quantum measurements have δ = 0. The two scores are each 1/√2, violating the joint bound and saturating the two-preparation bound. The permutation |i,j⟩ → |i,i ⊕ j⟩ leaves left X and right P fixed and sends right X to the X product and left P to the P product by conjugation. The two output questions are on separate factors. This control passes reciprocity and genuine incompatibility. No qubit has both readings sharp. The inequality alone does not identify a qubit.

## Tests on the released laws

Use the two updates in SM §§4.1–4.2, with their roles distinguished there. On the cubic lattice, the next bit equals the old bit (one tick back) XOR a function of the six current neighbours. For the selected binary law use parity. For the rounded binary alternative use one for counts 2, 3, 4 and zero otherwise. This is the binary specialization of rounding the sum divided by three. No energy theorem for larger alphabets is invoked. Both slices are initially zero outside the stated finite sets. All later ticks use the unmodified rule everywhere.

### Selected law

At adjacent sites A and B put (p,u) at tick −1 and (x,v) at tick 0. Their tick 1 values are (p ⊕ v, u ⊕ x). Keeping the tick 0 entries in the two-slice state gives the target after reordering the two time slots on each side. This is a staggered encoding. At the two sites just beyond A and B on the same line the tick 1 readings are (x,v), and the tick 2 readings are (p ⊕ v, u ⊕ x). The latter follow since the other neighbours of each outer site at tick 1 are zero. All four inputs can be recovered outside the original pair.

**A general obstruction for a fixed visible region.** For the selected additive law at any modulus, suppose all controls amount to known additive changes, including known differences of starting apparatus, on a common unknown input. Suppose one run can record the same complete visible region through a common finite horizon and arbitrary decoding is allowed. Record it without interventions. By superposition, the transcript for any other setting is the recorded one plus the visible evolution of the known changes. For feedback, reconstruct the first choice from the simulated past, add its known response, and continue by induction. Independent random choices can be sampled during decoding. Thus both procedures can be simulated from the same run, even if their interventions would disturb each other. This proof needs adequate memory and access to that transcript. It does not authorize combining disjoint, mutually exclusive windows or changing the interaction graph.

### Rounded law and a real restriction at one tick

Take data x,p at (−2,0,0) and (2,0,0). The ports are one step inward at (±1,0,0). Put one fixed one at (−1,1,0). Protect the data, every neighbour of either data site except the ports, and every neighbour of either port except the origin. All protected bits other than the stated ones are zero on both slices. Allow arbitrary exterior initial settings, including both ports and the origin, and observe the **entire exterior** through tick 1. Only the two ports outside the protected set have a data neighbour.

After removing the known old port bits the counts are x+1+s and p+s, where s is the current origin bit. For s = 0 the replies are (x,0). For s = 1 they are (1,p). Each question is available, but even the complete exterior transcript omits one independent fair bit. A randomized setting independent of the data cannot improve the optimal probability 1/2 for recovering the pair. Both ideal marginals on every definite input would require unit probability. This is genuine exclusion **within the specified one-tick experiment**. The prepared boundary and deadline are essential to this proof. This isolated geometry is a control, separate from the contact below.

### Rounded law with a reciprocal contact and two physical selectors

The following lists and the two switch bits specify the whole start. The first coordinate separates the X and P sites. A occupies the line (i,0,0) and B the line (i,1,1). Use the entries in the order shown.

    tick 0 data (x,p,u,v)    (-2,0,0) (2,0,0) (-2,1,1) (2,1,1)
    tick 0 fixed ones       (-2,2,0) (2,-1,1)
    tick -1 contact ones    (-2,2,1) (-2,-1,0) (-2,0,-1)
                            (2,-1,0) (2,2,1) (2,1,2)
    tick -1 detector ones   (0,1,0) (-1,2,2) (-1,-1,-1) (-1,-1,1)
                            (-1,2,0) (-1,0,2) (1,-2,0) (1,-1,1)
                            (1,0,2) (1,1,-1)
    tick -1 switches (a,b)  (0,-1,0) (0,1,2)
    ports in order          (-1,0,0) (1,0,0) (-1,1,1) (1,1,1)

At each first coordinate ±2 the two data sites share two neighbours. At tick 1 one of them computes OR with a fixed bias and one computes AND. Their ordinary sum is the sum of the two data bits. Call the sending bit h and the receiving bit k, respectively x,u for X and v,p for P. The other four neighbours contribute two at the sender and 1−k at the receiver. Hence the tick 2 counts are 2+h+k and 1+h. The sender is always complemented and the receiver toggles exactly for h = 1. The physical data at tick 2 are

    (1−x, p ⊕ v, u ⊕ x, 1−v).

Complementing the fixed sender labels gives the target. No bit is edited during the run. The ports are zero at ticks 1 and 2. At tick 2 the two central sites (0,0,0) and (0,1,1) carry a and b. At each X port the four transverse neighbours contribute four, and at each P port three. Thus at tick 3 a switch set to zero gives (one minus physical X, 1), and a switch set to one gives (0, one minus physical P). These neighbour counts and all responses are checked for every start. The switch choices are independent initial conditions, not delayed choices.

**Three ways the apparent exclusion fails**

1. For input A with B known, choose (a,b) = (1,0). The two middle port bits are 1−(p ⊕ v) and 1−(u ⊕ x). Both unknown A bits are recovered at tick 3. Interchanging which input is known works too.
2. With both inputs unknown, keep the same four ports and wait. The number of distinct complete histories over 16 inputs is shown below. Sixteen means an exact finite lookup decoder exists. No extra sensor or interaction is required.
3. Even at tick 3 and with both inputs unknown, choose (1,0) and add just two ones at tick −1, at (−1,−2,0) and (1,2,0). All four port bits are then the complements of the four physical data values at tick 2. The contact is unchanged on the data sites for every input. The two extra cells belong to the prepared detector, so access to them is a resource.

| Switches | Through tick 3 | Through tick 5 | Through tick 7 |
|---|---:|---:|---:|
| 00 | 4 | 4 | 7 |
| 01 | 4 | 12 | 16 |
| 10 | 4 | 12 | 16 |
| 11 | 4 | 8 | 12 |

For the original four settings each fixed tick 3 transcript gives just one question per output pair. Since the contact is bijective on the four labels, the omitted questions may vary freely. For the two-cell modification there is also a small minimality result. A single toggle on the old slice can influence a tick 3 port only at distance zero or two from it, by the two-slice recurrence. The union has 46 sites. Of 184 setting and toggle combinations, 104 preserve the four physical data values at tick 2 on every input. None of these give 16 distinct port histories by tick 3. A toggle outside the union cannot improve the histories. The minimum concerns all four bits, those ports, that deadline, one starting slice and this contact calibration only.

## Evidence and next test

Run `python3 -I -B replay.py` here. Compare the single JSON line with `expected.json`. A zero exit requires the assertions, including all 16 selected starts, 32 exterior cases after removing irrelevant sites, 64 rounded contact and selector starts, 16 modified starts, and the single-toggle scan. For the 80 rounded starts the program reverses the evolution and recalculates site values from their past cones using integer division instead of the sparse threshold update. These are two calculations by the same investigator. Early exploratory layouts failed, including a bias placement that corrupted the control when both bits were one. The checks cover the displayed layouts. They do not certify the paper arguments.

The resource assumptions are material. Finite preparations and blank surroundings are supplied. Ports are readable as classical samples. The history decoder has no demonstrated autonomous implementation here. There is no proof of isolation under reuse, robustness, spontaneous formation or absence of other incompatible observables.

**Next discriminating test.** Find a family of preparations generated by the dynamics for which no accessible reference makes both readings predictable. Bound parity distinguishability against all reachable joint procedures, including known partners, altered detector preparations, histories and displaced records. Only then compare separate reading scores with 1 + δ and test whether the same family supports reciprocal contact. A deadline or a list of permitted settings chosen by hand would leave the central physical question open.
