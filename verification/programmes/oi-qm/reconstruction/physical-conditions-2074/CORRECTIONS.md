# Corrections to the fixed reports
The reports stay unchanged. Where they differ from this list, this list counts.

| Where | Correction | Found by |
|---|---|---|
| C, result 3 (entropy limit) | Signals and Bell values must be computed given all earlier outcomes **and settings**. Given the outcomes alone it's false: a start with a single state can use old settings as its hidden bit. If settings come from outside a finite world, they refill the hidden supply for ever. Empty for continuous starts. | K2; the coordinator's own hand check had missed it |
| C, waiting law | Exact silence needs a density constant on **dyadic** cells. The bound V 2^-n is right. | K2 |
| C, smallest maximum 2 sqrt2 | Holds among centrally symmetric bodies with all affine readings allowed. The ball isn't the only body with that value. | K2 |
| H, "no Hilbert space was put in" | Additive fields with a lossless total already are a generalised parallelogram law. The inner product is equivalent to the premise, not explained by it. | K2 |
| H, perfect record | The conditional weights must be nonnegative on the whole span of the fields. | K2 |
| A, allowed laws | Affine isn't enough: the law must also preserve q of differences (1152 of 322560 affine bijections on two cells). The report states q; short summaries must too. | K1 |
| A, biased device cells | The bias must be one of x+p, with known sign, independent from cell to cell. Exposure then has probability tending to 1. | K1 |
| D result on damping, D2 result 4 | Only for laws that don't depend on time. A two-state world with rates changed from outside follows an undamped cosine. The clock must be counted among the n states. | K1 |
| D, no interaction of divided carriers | Add: finite-dimensional accessible spaces; reversible means that a full-dimensional compact convex set is mapped **onto** itself. | K1 |
| D, imitation world | 17 readers per side, so 16 spare carriers besides the original. | K1 |
| D2, undoable records | Stronger and simpler: every extreme third state c in the mixture gives a non-divided pair state, and only a1, a2 and that c need restoring. The remark that the first hypothesis fails exactly for classical alternatives isn't proved and is withdrawn. | K1 |
| B, random kernels | "Kernels never produce entanglement" follows from the definition of a kernel and isn't a separate result. | K1 |
| H, C, D (Lean) | The Lean pair rule was for whole-number responses. `replay/Gen.lean` proves it for any commutative ring. | K2, coordinator |
| C2, entropy price 1.6009 bits | Needs "given earlier outcomes **and settings**" and "each round silent **and quantum**". Without the quantum condition only (S-2)/2 = 0.414 bits per round is proved; a silent mixture reaches 2 sqrt2 with 1.393 bits. | K2 |
| C2, integer fields 10/3 | Holds for the three listed readings, but Alice's setting shows as soon as Bob may block one beam. The figure that survives blocking is 34/11 (exact example). The claimed supremum 3.093 wasn't checked by a critic. | K2 |
| C2, two successive records | True for a particular first junction, with a third outcome "no result" if the first reading isn't sharp. | K2 |
| C2, classical waves | The signalling square is that of the setting between the two used. | K2 |
| H2, highest order is even | Needs unlimited copies of each source. With one copy each it's false. | K2 |
| B sheet for the critic (coordinator's wording) | The bound 2/sqrt3 needs joint second moments to be affine as well. The report states this; the coordinator's sheet had dropped it. | K1 |
| A2, where hiding comes from | The no-go is a corollary of the bound a+b <= 1+c. "Absent" must mean: absent from one fixed classical variable that decides all records. It fails if the reachable part depends on the choice (A and B in two regions, only one can be visited: a=b=1), and if it only means that averaged states look alike (qubit code: a+b=sqrt2). So "only disturbance can hide C" is too strong. | K1 |
| A2, hidden relation without a reversible law | The agreement of two relations must be readable and preparable **jointly with readings on other cells**; the allowed laws also preserve q. | K1 |
| A2, continuous cells | State openly that all admissible states with finitely many points, also correlated with untouched partners, must be preparable. In the proof use far points R e_i with -R e_j only for different i, j. | K1 |
| C2 (chain) and H3 (seven premises) | **A premise is missing.** Add: given the arriving beam, Bob's click is statistically independent of Alice's setting **and outcome**. Without it a world with shared detector noise meets every listed premise and reaches S=4. The authors, the critic's own first round and the coordinator had all missed it. It's a completeness assumption, and it's exactly what a hidden-variable world gives up. | K2 |
| H3 (seven premises) | In the field form premise 2 allows only sharp readings with two outcomes. The product reading T must be the click statistics of a further junction, as one run gives one click. | K2 |
| H3, integer fields | 1/N^2 holds for each of the two fields at most N, normalised to one click for the strongest beam, no dark clicks. | K2 |
| B2, triangle | The in-between reading must satisfy g_z + t g_w > 1. "Better than a coin" is enough only for t=1. | K2 |
| B2, repetition undoes the record | The contact must be one-to-one on the hidden states. | K2 |
| A3, uniqueness | Exclude every reflection Y -> const - Y, not only Y -> -Y. Say that preparing products respects mixtures and gives one state per pair. | K1 |
| A3, common reference | All laws and readings used must commute with the reference's hidden reading. At least three cells. | K1 |
| R1 (coordinator), link to A3 | **Refuted as stated.** Reading two cells at different times doesn't turn one member of an already correlated pair. Counterexample: real pure states with weight at most 1/2 on the singlet. Repair: one cell of a pair can go on waiting while the other is held. | K1 |
| R1 (coordinator), clock-hand example | Wrong: it breaks T4. Replacement: a hand with reading (cos u + cos(3u)/4)/(5/4); four numbers, sharp for ever, no disc. The test "damping" in `check.py` tests nothing. | K1 |
| R1 (coordinator), "reversibility not assumed" | Formally true, but lasting sharpness already forbids all damping and comes close to saying the same. | K1 |
| C3 (one principle) | Overstated. Silence plus three-member remote choices gives affine records, but 2 sqrt2 needs the independence premise as well, or its weaker form: every variable that links Bob's click with Alice's outcome beyond the arriving vector can be recorded jointly with the click and is silent. Under the weaker form no recordable variable can fix an informative click. A link variable that no insider can ever record still allows S=4. | K2 |
| C3, erasure before the record | The noise in Bob's click must be independent of Alice's setting and of what survives. | K2 |
| C3, keeping a record | "Undisturbed" must hold given Alice's setting and outcome. | K2 |
| C3, three orthogonal directions | This is Gleason's theorem for real three-dimensional space; for bounded records it holds everywhere. Known mathematics. | K2 |
| D3, exchange visibility | Premise: sources at m and n, **equal or different**, give clicks only there. Conserved is the total weight, not a probability per delivered pair. | K1 |
| D3, waves and grains | Add: two or more carriers from a weak source only at second order. Given the other premises, "counters see only the total field" is equivalent to v=+1, so don't write that the boson rule is derived. Labelled carriers already fail the adding of fields. The content is: each half is compatible with locality, both together aren't. | K1 |
| D3, no interaction from junctions | Stronger: for every v a pair with one carrier in each lab for certain is a product, not linked at all. | K1 |
| C4 (record theorem), wording of the premises | Write out: a new carrier, independent of everything before, can stand beside the used device in every state that arises given a result at A; undoing then acts on each of these states separately, leaves the first carrier alone and depends only on local pair statistics; mixtures are respected for conditional states; the device can be read while A waits. "Nothing is assumed about the device" is right for its shape, size and readings, not for the processes acting on it. | K1, K2 |
| C4, "or ball section" | For a carrier with **three** numbers, such as an ordinary quantum bit, the construction guarantees only 2 sqrt(1+V^2/4), which is sqrt5 at V=1. "Exactly 2 sqrt2" holds for carriers with two numbers. | K1 |
| C4, reach of the premises | Two numbers per carrier plus "local statistics fix the pair" don't describe a full pair of real or complex quantum bits. The premises hold for the maps used, not as a complete theory. | K1, K2 |
| C4, dropping premises | The premise on waiting contains two: in-between readings, and two numbers fix everything also given records made elsewhere. | K2 |
