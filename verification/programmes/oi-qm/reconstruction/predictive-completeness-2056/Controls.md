# Supplementary tests after disclosure

Use Predictions.md throughout, including conditional NS and the common choice-independent trial population. All restrictions below are separate unless explicitly intersected. The supplement was disclosed after the three freezes. These are targeted checks and deductions.

## How large is the whole advance record?

For a fully predicting atom r with fixed list a, choose a column j where aᵢsᵢⱼ has both signs. Otherwise every column of s would be ±a, impossible since two columns differ at two positions. For each Bob sign b pick a row i giving aᵢsᵢⱼ=−b. Then

    P(r) P(b|j,r) ≤ P(aᵢ,b|i,j) = (1−t)/4.

The Bob distribution is the same for the two rows. Summing gives atom mass ≤(1−t)/2. For t>3/7 the full law is nonlocal, so a finite record must have a nonpredicting value. Hence maxima for one, two, three values respectively are 0,(1−t)/2,1−t. Use one fixed Alice list with Bob fair and independent, and for three values also its negative with the same mass. In each cell at most one of these two branches contributes to any given outcome pair and its contribution is (1−t)/4. Put all remaining probability into one residual label. Nonnegativity, normalization and linear NS identities survive subtraction. The residual cannot be fully predicting by nonlocality. At t=1 simply omit zero masses. Thus the proposed numbers at 5/11 are 0,3/11,6/11.

The quantum p bound 13−28t exceeds the binary NS bound strictly between the local and quantum endpoints, meeting it only at 5/11 in this nonlocal quantum interval. Even at that point, imposing **both** conditions gives p≤3/22. At most one of two labels can predict all, and a fully predicting quantum label must give the same fixed sign on both sides. Its mass cannot exceed the diagonal probability of that signed pair, 3/22. Reveal just whether the aligned positive branch occurred in the quantum extremizer. The coarsened remainder stays quantum and does not predict all, attaining equality. Three labels suffice for the full quantum optimum by distinguishing both aligned signs and the rest. Equality of two separate maxima therefore does not identify the constraints.

## How strong are tests on two choices?

On every fully predicting branch, 5o−2d≤3 gives 3o−d≤2−(2/5)(1−D). For all other branches require only the average 3o−d≤2. It follows, for example, by averaging the CHSH orientations −Cᵢᵢ+Cᵢₖ+Cⱼᵢ+Cⱼₖ over ordered distinct triples i,j,k. Consequently

    4t ≤ 2−(2/5)(p−D),      p ≤ min(1,(11−21t)/2).

For t≤3/7 local lists suffice. From 3/7 to 1/2 interpolate the fully revealed local endpoint and the following experiment at 1/2. Use aligned recorded signs with weight 1/4 and the fair residual (d,o)=(−1,1/3) otherwise. Its two-against-two tests have at most two diagonal entries. With two, their signs in the raw product matrix are both negative. The largest CHSH value is then two (the off-diagonal terms cancel when the diagonal terms reinforce). With one it is 1+3/3, with none it is 2/3. This proves sharpness even for **every** ordinary conditional CHSH inequality. Above 1/2 the unsorted law already fails. There is no adaptive closure claim.

Explicit mixtures at 5/11 are given below. The list branch is the opposed sum-±1 list of Predictions.md. Reveal signs and lists on their branches, and just the residual label otherwise. Each row gives the required fair table and p equals the first two weights combined.

| Aligned | List | Fair residual | Residual d,o | p | Largest absolute residual CHSH |
|---:|---:|---:|---|---:|---:|
| 3/11 | 5/11 | 3/11 | −1,1/3 | 8/11 | 2 |
| 2/11 | 5/11 | 4/11 | −1/2,1/2 | 7/11 | 2 |
| 3/11 | 15/22 | 1/22 | −1,1 | 21/22 | 4 |

The second is a countercontrol to quantum inference from all the ordinary CHSH tests, without the perfect diagonal anticorrelation of the first residual. The third checks why dropping the two-choice condition changes the answer. Additional conditional quantum realizability and CHSH≤2 together may exclude some quantum witnesses. Do not read these rows as nested physical theories.

## How much control is required?

S−2D=(2/5)L−1. For fully predicting branches S≤23+2D. Let F be the indicator of those branches, available to both reporters before the choices, leaving the trials, choices, state and raw responses unchanged. Replace both reports by + on F and retain every other response. Writing D_F for agreement mass on flagged trials under uniformly matched choices,

    S_modified ≥ S + 2(p−D_F) ≥ S + 2(p−D).

A ceiling 25 after this control implies p≤3/11 on the target, sharply by the quantum witness. In fact at this target, under conditional NS, passing this particular modified ceiling is equivalent to every fully predictable branch being an aligned constant branch almost surely. Each gain is nonnegative, so no flagged branch can lose anything in the original score. Equality forces D=1 within it, making Bob's list identical by NS. With that list the score is 2(Σaᵢ)²−25, equal to 25 only for constant signs. Conversely these branches are unchanged in score. This is stronger than bounding their total mass. For instance the two-value witness above has p=3/11 and S=0 on the fixed-list branch with Bob fair, so the modified score increases strictly. An upper bound alone does not give the control premise.

The bit F may be derived from a large record. Constraining its bandwidth does not constrain that record's number of values. Sending it can require identifying a certainty class, distributing the decision, preserving the conditional response and meeting a real time deadline. The ideal unsorted comparison uses no conditional sorting or rejection. Its ceiling is an extra physical requirement. No numerical ignorance postulate or new OI premise is used.

For forecast errors, history dependence and actual reports see Access.md. Its coefficient 64 is sharp in its unrestricted score form. Independently the finite-count formalization bounds f≤8/11+12e at the target under the unflagged CHSH checks, for total flag mass f and unconditional flagged error e. Indeed, on flagged trials L≤60+160 times the conditional error probability, and 3o−d=(3/100)L+d/5. Average this with the unflagged controls. No optimal noise frontier is asserted.
