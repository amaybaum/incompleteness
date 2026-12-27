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
