# Independent check of #868 and #2045

26 December 2026. I reconstructed the argument from the scope, the N1 rule and the proposed claims and pattern supplied by the coordinator. I wrote and ran the exact check before reading the authors' physical report or Lean sources. This is an independent check of the specified pattern, not independent discovery. I observed the blinding rule. I did no device search, simulation, external lookup or Lean execution.

**Verdict.** The two information claims pass with the scope below. No discrepancy blocks them. The first claim rules out one class of preparations. The enclosing example supplies no physical procedure to group cases. Neither the distributed comparison nor its cost is established.

## One side

Take independent fair starts on the full lattice at −1 and 0. Let A and B be O[2] and O[3]. Allow a measurable acceptance event E and parity guess g determined by the x > 0 trace on ticks −1, 0, 1. Then

    7 P(E) ≤ 32 P(E and g ≠ A XOR B) ≤ 25 P(E).

For a positive E this excludes a perfect parity label, hence both advertised exact supports for a fixed label. It says nothing about which error rates are attainable by a physically implemented guess.

Hold fixed every start coordinate except q[−1] for q = −I, J, −J, K, −K. Each left-out bit affects only its own centre on slice 1. None can reach the early trace. In B's recursion the tick-1 sites are O and sites reached from O by two unit steps. None is q. Thus B, O[0], I[1], E and g are fixed. On these five sites the tick-1 map is addition modulo two of a fixed five-bit vector. All 32 outputs have the same conditional mass. The gate is high at sums 2, 3, 4, yielding 25 ones for either I[1]. The O[0] and B terms can swap the counts. Each accepted group therefore incurs exactly 7 or 25 errors. For the finite box sum over distinct remaining inputs in the union of the finite pasts. For the full half-space integrate the 32-term average over the product law on the remaining coordinates. No positive mass is assigned to an individual infinite exterior.

The same reasoning permits extra information constant on those 32 alternatives, for example B's entire colour. A later success condition, a different target or an arbitrarily extended prehistory needs separate justification. The visible event I[1] = 1 differs from its effective subset, which also tests the omitted neighbours' sum. The latter has a separate check. At the independent cut 0,1, sums 1 and 4 account for 10 of 32 words. The low, effective high and ineffective high groups weigh 1/2, 5/32 and 11/32. In each group O[0] still masks A and the other colour supplies a fair B. Divide each weight by four to obtain each target word's unconditional contribution.

## Enclosing control

All specified sites fit the enclosing region without O. Given slice 0, each required slice-1 bit fixes exactly one previous bit, independently. Equivalently slices 0 and 1 are independent fair fields. There are 11 specified sites at 0 and 21 at 1. At I, the constraint I[1] = 0 makes I[−1] = b equivalent to O[0] = b, since the six inputs sum to 1 + O[0]. This adds exactly one independent constraint on the new cut.

All O neighbours at 1 vanish, so A = b. Write v = O[1]. At tick 2 each negative neighbour has gate sum 2 + v + its own free negative axial distance-two bit. Its previous centre is one and its output vanishes for all four possibilities. The positive outputs are (a XOR v, 1, 0). Hence B = a. The replay obtains the four free tick-1 inputs directly by taking the union of the six neighbourhoods and removing fixed sites. It exhausts all 16 completions for each of four labels. The event weight per label is 16 × 2⁻³⁷ = 2⁻³³. The four events are disjoint. External grouping gives 2⁻³² for each parity class, with 1 − 2⁻³¹ of all attempts left over.

This defeats a geometry-wide claim of insufficient information. In every case I[1] is low. It supplies neither a high-trigger preparation nor a native common label, and gives no reason to reuse the unfiltered channel law after selection.

## Paths and cost

The colour recursion applies at every site and tick. With the same remaining inputs on cut 2,3, varying A changes only its colour and the entire pattern of those changes is identical for both values of B. The converse also holds. Full support here means each required finite assignment occurs with positive probability. A response defined on both transcripts can still separate the two groups. For example the two parallel identity outputs yield equality indicators 1,0,0,1 on 00,01,10,11. Using the inherited unfiltered disagreement c = 33011/65536, the external equality gap is (2c − 1)² = 59049/1073741824. I used the inherited channel as an input and did not rederive it.

At R[8] and R[9] the previous entries are respectively R[6] and R[7]. Either toggles the output for every fixed tuple of six immediate neighbours. The replay checks all 64 tuples. For either previous value, 50 give its complement. The unconditional rate 25/32 follows because consecutive slices remain independent and fair before filtering. Varying a previous bit at these local cuts need not preserve the earlier prepared population or the bypass routes. Multiplying this rate into a target-to-receiver rate would require more evidence.

The later updates at R and I at tick 10 use disjoint colours, including the arguments controlling route sensitivity. A change in the relation between distributed effects may be an analyst's observation. No path-removal control identifies a subsequent operation exploiting that relation. The argument excludes cross-colour dependence within a local update. A general operational classification of distributed records remains open. For C one needs two calibrated baselines at a matched deadline, a successful comparison and action, and a common population after each allowed recovery from which either reading could be chosen. Passive overwriting and the absence of those branches do not establish necessary loss.

## Formal scope and replay

* In formal/N1.lean, history_splice is a full history identity. responses_splice takes two sector functions with fixed mode arguments. It does not assert that a physical mode exists. no_exact_support needs closure under splicing. The positivity version additionally needs FullSupport and finite witnesses. A nonseparable union may fail closure.
* In bounds/Mask.lean, isFree, unseen, first and late match the five-bit reduction. Visible uses slots 0 through 2 and x > 0. fibre gives 0 selected or 32 selected with the two possible error counts. one_sided sums over a finite list. The iid measure argument and the extension to extra information above are separate from this signature.
* In bounds/Enclosing.lean, footprint, cut_iff, nonvacuous and control cover the fixed sites, the change of constraints, existence and implication. The footprint uses a subset of the enclosing region. The weight calculation uses the fair product law separately. I checked the statements and hypotheses as a reader. Kernel replay is separate.

Run from this directory with

    python3 -B reproduce.py

The original output is in replay.log. The shared meter recorded 0.0535 child CPU seconds, exit 0.
