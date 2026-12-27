# D. Which conditions are needed, and what are they independent of?
All hidden laws may be random and irreversible. Assumed throughout: finite-dimensional accessible state space. Proofs: PROOFS.md.

## Main results
1. **The eight conditions together are NOT sufficient.** Carriers with a hidden unit vector in d dimensions, joint states only mixtures of products, all mathematically allowed readings: this satisfies (1)-(8), for every d>=2 and any number of carriers, even with continuous motions linking all pure states. It never violates Bell. *Counterexample to SUFFICIENCY; proved on paper.* Missing is **(9): a continuous reversible motion of each pair that isn't a product of local motions.**
2. **Divided carriers do not interact.** If the pair's hidden state is a pair of hidden states, local readings factorise, all products are preparable, and neither side has classical sectors, then any continuous law that is reversible on even one small full-dimensional set of preparations is a product of local motions. If one side has classical sectors, controlled interaction does exist. The same exclusion holds if ALL non-signalling joint states are allowed. *NECESSITY: (9) needs some, but not all, non-product states. Proved on paper; Lean covers only the algebraic core for the square; symmetry counts exact.* Closes G3's gap (irreversible, random) for continuous motions, for all state spaces.
3. **Finite hidden space contradicts (3).** With n hidden states and any stochastic law, the exactly reversible accessible controls form a finite group with orders dividing lcm(1..n). A Hadamard plus pi/4 step can't both be exactly reversible in any finite hidden world. In continuous time every accessible oscillation decays: **gamma >= omega tan(pi/n)**, attained by a one-way ring. *NECESSITY of an infinite hidden space for exact (3); proved on paper; path core in Lean, Hadamard angle and ring exact.*
4. **Half of (3) has a physical source.** For one autonomous law, what survives forever moves reversibly, as a rotation with finitely many frequencies, even if the hidden law is irreversible. *PHYSICAL ENFORCEMENT of reversibility only, given (2) and finite accessible dimension; proved.* Not enforced: that anything survives, nor a rich set of controls.
5. **UNEXPECTED: a pair alone can fake quantum interaction; laboratories with spare carriers can't.** Bell-local world: each carrier has its own vector, plus one unseen label; at each contact the vectors are erased and redrawn at random. Observers see the exact full two-qubit motion, CNOT included, with each local reading weakened to 1/3. So for one pair (2) on preparable states,(3),(4),(5),(7),(9) hold without genuine quantum behaviour. The quantum motion is put into the label by hand: *REPRESENTATION, not enforcement; proved, moments exact.* But if every region also has spare carriers and quantum-type motions on them, copying plus majority vote makes any weak reading as sharp as wanted: at sharpness 1/3, 17 carriers per side already give CHSH 2.039>2. The fake then can't be extended to separated regions under G2's hypotheses. Side result: *approximate (6) FOLLOWS from quantum-type interaction + spare carriers + any reading of non-zero sharpness (SUFFICIENCY; proved, 17 exact).*

## Table
| Condition | Status | World showing it |
|---|---|---|
| 1 alternatives not jointly holdable | extra to OI; follows from nontrivial (3)+(8) (uses the known theorem: all readings compatible only for a simplex, whose symmetries are finite) | two hidden bits, only the first readable: OI holds, (1) fails |
| 2 congruence | free if "equal" means "equal under all later contacts"; extra if it means "equal now" | law 0->0, 1->0, 2->2, reading "is it 0?": 1 and 2 equal now, not later |
| 3 continuous reversible control | extra; contradicts finite hidden space; reversibility of one surviving motion is free | square (boxworld): 8 symmetries, fails 3, has 1,2,4,5,6,7,8 |
| 4 local tomography | extra | real quantum theory: pair needs 10 numbers, local readings give 9; the others hold |
| 5 no signalling | follows from (7) if A's record counts as the same record whatever is on offer at B; otherwise from separated regions as in G2 | a law letting B's setting move A's cell fails it |
| 6 repeatability | extra in general; approximately free given quantum-type interaction and spare carriers (result 5) | bit replaced by a fair coin after each reading |
| 7 menu independence | free if readings are identified by their probabilities on all states; extra if identified by apparatus | reading "a" shows the bit when offered with b, always yes when offered with c |
| 8 all readings buildable | extra | toy bit: (1+x+y+z)/2 is allowed on its octahedron, not available; it also fails 3 |
| 9 pair interaction | independent of 1-8 | result 1 |
Classical finite systems fail 1 and 3. A single ball satisfies the one-system conditions in every d.

## Weakest sufficient set found
Local Bloch balls with sharp readings + (4) + (3) + (9) for every pair. That d=3 and the two-qubit quantum state space then follow is a **literature result recalled from memory, not re-proved** (Masanes, Mueller, Perez-Garcia, Augusiak). (1),(8) then come along; (2),(5),(7) are framework conditions. I didn't show minimality. Without assuming balls, whether (1)-(9) suffice is **open here**. (9) must hold for every pair, or a mixture of qubits with divided d=5 carriers passes.

## Attack on my own results
- Result 2 rests on "all hidden local statistics are preparable"; result 5 shows this isn't decorative. Discrete one-step interactions aren't covered in general; square x square and octahedron x square have only local/swap symmetries (128 and 384, exact).
- Result 3 excludes exact reversibility, not good approximation; n~pi omega/gamma is exponential in few bits, so observed coherence doesn't refute a finite world.
- Known: 0 (separable-state theory) probably known as an example; 3's rate bound known (Dmitriev-Dynkin/Karpelevich); finite-control use related to Hardy's excess baggage, wording probably new; 4 known (compact semigroups); 2 known for quantum separable states and boxworld, general sector version: don't know; 5's ingredients known (Husimi, separable noise, repetition), use here: don't know.
- Lean: `square_indecomposable`, `bit_decomposable`, `finite_period` compile. They cover those algebraic cores, not the full theorems.

## Failures
Trying to get (9) from (1)-(8): refuted by 1. Trying to get interaction by restricting to noisy preparations with only the vectors (a,b) hidden: blocked by the volume argument. Getting controllability from dissipation: no; single motions only.

## Most valuable next step
Ask whether RECORD-MAKING supplies (9): in result 2 a classical pointer can control a quantum-like system, but two irreducible systems can't interact. If an inside observer's apparatus must itself be an irreducible system whose record formation is accessible and reversible, sharp and continuous, then the carrier can't be divided. Prove or refute that "must".
