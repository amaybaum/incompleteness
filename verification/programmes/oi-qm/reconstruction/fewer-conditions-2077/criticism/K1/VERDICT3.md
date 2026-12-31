# K1, verdict on sheet 3 (OWN3.md fixed before R4, L/REPORT2 and the Lean files were opened)

## 1.13: CONFIRMED WITH CHANGE (paper; rests on 1804.05736 Theorem 1, whose statement I checked, not its proof)
Their assumptions: gbits with d>=2 ball, all of SO(d) on each, no signalling, tomographic locality for n gbits, readings of products in [0,1], G closed and **connected**, no identity of the bits, no fixed state space. Proof there for d>=4 (section III.B) and separately d=2 (Appendix A). So d=2 and d=4 are covered.
R4 and my proof agree. The two delicate cases:
- d=2: weights {-1,0,1}^n, each once; an integer matrix keeping them keeps the cube => signed permutation.
- d=4: SO(4) isn't simple; it works because V_i is the only type moved by both su(2) of bit i and by nothing else.
Last step holds for all d>=2: a state with all cells pure is a product, products span.
**Changes:** "reversible" must mean that the inverse too gives readings in [0,1], in any sequence with gates and turns; "one-bit turns" are continuous; local tomography is for all n bits together, not only pairs. Exchanges and reflections aren't assumed to be available, they are only not excluded.
Closes the "discrete gates" loophole which 1804.05736 leaves open (Appendix B mentions dropping connectedness), for groups that still contain all one-bit turns. Finite groups remain untouched.

## 1.14: IN PART
"Locally quantum" in 1110.5482: each system has exactly the quantum states and measurements; all separable states and local measurements are allowed; joint local statistics fix the joint state; the group contains all local unitaries. "Interaction between any pair of systems": each pair of systems has some reversible non-local transformation. The authors state the conjecture right after naming **two** gaps: higher-dimensional systems and discrete transformations.
- **Settled (paper): systems that are qubits.** Pair gate g not local and not local x exchange => a non-local one-parameter group g(turns)g^-1, exact, also inside n qubits; then their Theorem 2.
 Theorem 2 needs identical qubits. If the qubits differ but every pair has a gate, its three-qubit argument excludes inconsistent orientations, so the result holds up to a relabelling of orientations.
- **Stronger than R4 (b), which leaves this open:** a single discrete gate on **three or more** identical qubits, not a permutation with local maps, also suffices. The normaliser argument of 1.13 works for d=3 too, so the connected group is non-local, and their Theorem 2 accepts any n>=2.
- **Not settled:** local systems of dimension three or more, or of unequal dimension; the closing "more general" question on all locally tomographic theories.
- As printed the wording must exclude the exchange: local unitaries plus SWAP allow non-quantum state spaces. For two qubits alone, global antiunitary maps survive; a third qubit removes them.
**Trivial?** Short, not empty: normaliser argument plus two published theorems. Not found in print by L (search only). Call it a corollary, and don't write "we prove the conjecture".
**Exact wording:** "For qubits, the conjecture at the end of arXiv 1110.5482 follows from that paper's Theorem 2 and a short argument: a discrete reversible gate that is not made of local maps and exchanges turns the continuous one-qubit rotations into a continuous interaction. Systems of higher dimension remain open."

## 1.15: Lean audit. All four recompiled by me; no `sorry`, no own axioms (only propext, Classical.choice, Quot.sound)
**E/E2.lean was being edited while I read it.** The first version I copied failed at two places (`only_turns` then rested on sorryAx); the next had `laws_turns` as `sorry`. The version checked and clean: sha256 98c02e2c5f5bd3a251667d858e35111b228c888fa78f81893d8089c913898a9c (E_E2_copy2.lean). Only this one counts.

| Theorem | Says | Doesn't say |
|---|---|---|
| C2 `pure_forces_product` | bilinear X, all readings at rational unit vectors >=0, first cell pure, second cell has a unit vector => X is the product. Any dimension. A genuine theorem | rational numbers only; no example of the structure built |
| C2 `gate_pure` | linear invertible map of the cell-vector pair keeping "both in the ball" both ways sends pure pairs to a pure FIRST cell | that a gate acts on the cell vectors alone, without the correlations: this is **built into** `Gate` and is exactly the normaliser step |
| C2 `gate_product` | combines the two; that the output's cell vectors are G1,G2 is a hypothesis | that the gate is a turn, reflection or exchange |
| C2 `reflection` | matrix facts: (XxJ)(1xJ)^T = Xx1, its effect on M and JxJ | that these laws lie in G |
| C2b `persistent` | if Phi^N(B) contains B shrunk by D, then 1 <= D rho^N | the inclusion itself (**hypothesis hN**, the physical content), reversibility, irrational rho |
| D2 `unnoticed`, `noticed` | an affine identity for r x c mixed with r' x (-c) | |
| D2 `cstar3` | "unnoticed changes of c into c' change nothing" => pair states equal on local readings are equal on all readings F | that turns satisfy it. The premise N is very near the conclusion, only the mixed state lies between: correct, easy, all physics in N |
| D2 `bessel`, `average`, `step1` | real content: q^2+t^2 <= 1 for one cell, any finite results and weights | existence of the conditional states |
| D2 `finish` | adds two inequalities; the Cauchy bounds are **hypotheses** | the bound S^2+S'^2 <= 8 as a closed theorem |
| E2 `only_turns` | index set with a fourth element: a set of generators of the given shape, closed under sums, scaling, half turns, removal of turns, with second-order readings >=0, contains only turns (and motions of further numbers among themselves). **Substantial: the d>=4 step of T18, further numbers included** | see below |
| E2 `laws_turns`, `fourth4`, `fourth_fails3` | premises can be met (by the turns); d=4 allowed, d=3 not | |

**Built into E2 `only_turns`:** (i) the shape of a generator after first order (turn/boost products; entries such as 1 x boost are missing from the type `Ent`), so the first-order step isn't proved; (ii) C*, through the sign rule `chi` (further numbers get no sign); (iii) the invariant inner product with scales kappa, through `act`; (iv) further numbers zero on the products; (v) rational coefficients. None contains the claim, but all five must be named.
Summary sentence allowed: "the second-order step excluding d>=4 is machine-checked, given the first-order form, C* and an invariant inner product". Not allowed: "T18 for d>=4 is in Lean".

## Most serious objection
1.13 and 1.14 are corollaries of published theorems that nobody here re-proved for general n. Everything still leans on continuous one-bit turns and local tomography for n bits.
Label: 1.13 necessity/no-go, conditional; 1.14 uniqueness, conditional.
