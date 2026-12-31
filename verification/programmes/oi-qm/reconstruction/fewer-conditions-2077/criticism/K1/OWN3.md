# K1 OWN3 (written before R4, L/REPORT2, C, D, E files; the two arXiv texts named in the sheet were consulted for their statements)
**1.13 TRUE given KM Theorem 1.** Let G = closure of the group from gates, their inverses, and K=SO(d)^n. Product readings of products in [0,1] and products span => entries bounded => G compact.
G0 is closed, connected, contains K, same positivity => KM (d!=3): G0=K. Every gate g normalises K, so permutes the K-types.
d>=3 (d=4 too; use K-types, not simple factors): V_S (product of V_i, i in S) irreducible, all different, dimension d^|S| => g permutes the V_i.
d=2: weights are {-1,0,1}^n, once each; g acts by an integer matrix keeping this set, hence the cube, hence a signed permutation => again permutes the V_i.
On V_i: scale times orthogonal; Bloch vectors stay in the ball for g and g^-1 => scale 1. Undo permutation and O(d)'s: g keeps all marginals.
Lemma: f(v1,..,vn)>=0 with pure marginal u1: f(-u1,.)=0 is a minimum, tangential gradient 0 => f=(1+v1.u1)/2 f(u1,..). Induct: product. So g fixes all products, which span => g=1. QED
Needs: inverses are gates (or G compact group), all turns, local tomography for n, identical d. An exchange is allowed, so "every" includes permutations.
**1.14 IN PART.** Qubits: yes. A discrete pair gate g (not local, not exchange) gives, by 1.1, a non-local connected group g K g^-1, also inside n qubits (gate x identity). Then 1110.5482 Theorems 1/2 finish it.
"Locally quantum" there = each system has quantum states and measurements, all separable states and local measurements, all local unitaries, joint state fixed by local statistics (local tomography).
"Interaction between any pair" : each pair has some gate; must exclude SWAP and local/antiunitary products of it, otherwise the conjecture is false (local unitaries + SWAP on a larger non-quantum state space, e.g. n=2 with all entanglement witnesses... as states).
Not identical systems: orientations of pairs must match; H12,H13 give G23, so mixed triangles are excluded or a relabelling.
NOT covered: systems of dimension D>=3 (their Theorem 2 is for qubits only; the normaliser step does extend, the continuous theorem doesn't), different dimensions; nor the more general question about all locally tomographic theories.
n=2 alone: global antiunitaries survive; a third qubit removes them.
Trivial? The new step is five lines once seen (normaliser of the local group = local + exchange); the authors said Lie algebras don't generalise to discrete gates, so it isn't recorded there. A corollary, not a deep result.
