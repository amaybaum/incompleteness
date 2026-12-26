# The isolated-reference control under N1

This control tests how the disjoint-patch obstruction in [REPORT.md](REPORT.md) can fail when both wings have access to a common datum. The same 3D rounded update runs everywhere, q=2 or 3. No later writing, coupling switch or change of law occurs. All conditioning below is by an analyst.

## Explicit finite initial event G

Write e=(1,0,0), j=(0,1,0), k=(0,0,1). Write p and c for the initial slices −1 and 0. Let Z,B,C,m independently range over the **set** {0,1} when listing possible words. Their probabilities will be specified by the starts, not selected as a prior. Let

    A = (1,8,0)            U = A+e
    b = A+j               c' = A+k
    M = A+2e              M' = A+4e
    V = A+e−j.

Take the union of the exact dependency patches of the following observations, plus (M',0). Expand a site at tick t>0 to its six neighbours at t−1 and itself at t−2, stopping at 0 or −1. In the table ± means that both sites are included.

| Site | Ticks |
|---|---|
| Origin | 1, 3, 5 |
| ±e | 2, 4 |
| ±2e | 3 |
| ±3e | 4 |
| A | 2 |

There are 248 entries on slice 0 and 141 on slice −1, all in one colour. Only these 389 entries are specified. Every other symbol, including the entire other colour, is left alone. The indicated modular subtractions use the representatives in 0 through q−1.

1. First put c=q−1 at ±3e and ±5e, zero at the other prescribed current positions. On the indicated previous positions put p=f(sum of these c neighbours)−w, where w is Z at the origin, 1 at ±2e and 0 elsewhere. Here f(S)=floor((S+1)/3). In particular p at the origin is −Z. For evaluating this fixed pattern only, take the four displayed nonzero c seeds and zero elsewhere. At any tick-1 site used in the computation its necessary current neighbours are in the stated patch.
2. Put p_b=−B, p_c'=−C. Change the supplementary region of c to c_M=m, c_M'=1−m and c_V=1. All other prescribed entries retain the values from step 1.

This is a specification of simultaneous initial values. It uses no actual backwards operation. The 16 resulting assignments are distinct. [assay.py](assay.py) reads only this union at the two initial slices.

## What the law does

At tick 1 the centre equals Z and ±2e equal 1. At tick 2 the sums at ±e are 1+Z with previous entry zero. Both acquire Z. The sites ±3e and ±5e equal 1 at tick 2 wherever used. The centre's next active value at tick 3 is f(2Z)−Z=0. The following values provide later uses of the two records.

| Position and tick | Result in both wings |
|---|---|
| ±e, 2 | Z |
| ±2e, 3 | Z−1 modulo q |
| ±3e, 4 | −Z modulo q |
| ±e, 4 | Z for q=2, 1+Z for q=3 |
| Origin, 5 | Z for q=2, 1 for q=3 |

For example, the record at ±2e is made with sum 1+Z and previous 1. It enters the next sum at ±3e along with the value 1 at ±4e. Holding that latter value fixed, the changed record gives the two distinct outputs in the table. The source's initial position has by then returned to zero in the active colour. The original symbol on slice −1 has already left the pair of current state entries. This does not assert destruction of the initial information. At each hop the symbol is present also as a previous entry for one further tick. The steps are an acquisition, a brief retention and a later conditional effect on the displayed starts. There is no independently protected memory. The ternary centre at tick 5 shows why prolonging the binary calibration would be unjustified.

Meanwhile U at tick 1 equals f(1+m)=m, and b,c' equal B,C. The other three neighbours of A vanish on this event. At tick 2 the value there is f(B+C+m), the conjunction of B,C for m=0 and their disjunction for m=1. Thus the left collection contains the same calibrated Z alongside either of two physically different supplementary values. No coupling from the supplementary region to either copy of Z is used. The right procedure is fixed. There is no device here that jointly reads or registers all these symbols, let alone a full contextuality square.

## Causality, settings and contact

The common source datum is on slice −1. The setting symbol at M on 0 acts before the answer at A on 2. The supplementary arm is distant. For either wing take the observations at ±e on 2, ±2e on 3 and ±3e on 4. The deciding patches on the initial pair intersect in exactly the origin on −1 and its six neighbours on 0. These seven entries belong to the common source region in this comparison. On the pair of slices 0 and 1 the intersection is solely the origin on 1. It could be used as a shared input there. It is therefore wrong to apply a disjoint-patch theorem just because one wing's private setting cannot affect the other answer.

With that partition the private remainder of each patch has no directed path into the indicated opposite outward records by the displayed times. This includes relays. Initial values at ±e on 0 are included in the **common** region. If they are instead counted as arbitrary local apparatus inputs, their influence through the centre at 1 precludes that isolation argument. The later inward records and centre are deliberately in contact. A comparison with both inward inputs at tick 3 already occurs at the origin by the sum 2Z. As a negative control, changing one p at ±2e by +1 modulo q leaves the other reading on 2 equal to Z, changes the affected reading to 0 and gives −Z at the centre on 3. The centre responds to the joint input, with its own previous value contributing. It is not an equality detector on arbitrary inputs.

The two settings have equal weights conditional on G, even given H,Z,B,C. Exchanging m exchanges the two current entries at M,M', with no other initial change. The two words have the same probability under each specified product law conditional on H. Thus both settings occur with the same common ensemble on G. The marker M' belongs to the private generator, not to a chosen hidden source independent of it. There is no claimed independence from the **entire** microscopic state. Without the externally checked mode balance the shared H can bias both settings and sources. The classifier G includes conditions on the setting slice itself. It is not a physically produced pre-choice herald. No retained label or later note of trial eligibility has been supplied to the observer. This is a direct local deterministic response on the chosen starts, not evidence that context-independent assignments are impossible.

## Occurrence, failures and effort

For a specified letter law p, the exact probability g of G is the sum of products over the 16 distinct assignments. The word with Z=B=C=m=0 has counts (379,10) for q=2 or (363,22,4) for q=3. Each of Z,B,C changes one 0 into q−1. The mode only swaps entries. Equivalently, writing n_i for those base counts,

    g(p)=2 (product over i of p_i^n_i) (1+p_(q−1)/p_0)^3.

For a common H take the mean of the two g values. Conditional on H and G, Z,B,C are independent with probability p_(q−1)/(p_0+p_(q−1)) of 1. The mode is a separate fair bit. In the shared case weight H by the likelihood g(p_H) before averaging. These are selected probabilities. They differ substantially from assuming a typical freely prepared signal.

| q | Uniform g | Favoured 0 g | Shared H g |
|---|---:|---:|---:|
| 2 | 16/2^389 ≈ 1.27 × 10^−116 | 2.09 × 10^−71 | 1.04 × 10^−71 |
| 3 | 16/3^389 ≈ 4.02 × 10^−185 | 2.75 × 10^−84 | 1.37 × 10^−84 |

An analyst retaining only G sees perfect matching conditional on G and spends one attempted comparison on every other word too. The accepted correct fraction per attempted draw is g, with failure fraction 1−g. A fair guess on each failure gives (1+g)/2 correct for the binary label [p_origin=q−1], but presupposes access to the external flag. Under independent new patches with the same fixed law the expected attempts to one G are 1/g. With a single H held across attempts in a world the expected attempts are the average of 1/g(p_H), not generally 1/mean(g). Repeated observation of the same patch does not give such a retry. Conditional positive probability at disjoint spatial translates suffices for spontaneous occurrence somewhere almost surely on the infinite lattice. It gives no autonomous search or reset.

Unfiltered agreement is actually false. In just the 43 entries needed for the two tick-2 readings, set both the previous origin and the previous +2e to q−1, all other needed entries to zero. Then the +e reading is 1 and the −e reading is 0. Reflect for a second disjoint event. Thus the unconditional mismatch probability is at least 2 p_(q−1)^2 p_0^41, averaged over H when present. For uniform starts the exact mismatch is 1−1/q because these two sites on the common later slice are independent uniform. There is neither a claim of high success without a flag nor a derivation of an error-tolerant contextuality test.

`assay.log` retains each trace, the exact rational weights and the chronological cuts. All 32 listed words and both mirrored mismatch tests pass. This positive finite witness does not imply a selectable source, maintenance at larger times, or guaranteed isolation of any later comparison.
