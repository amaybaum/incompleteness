# Lane B: interaction without a reversible basic law
**Answer.** Dropping microscopic reversibility allows influence, but as long as each member has its own definite, qubit-legal state, never entanglement. Entanglement without a link starts exactly when a member may have definite states that are finer than anything one can prepare. A gate that is reversible in its readings forces pair facts that aren't mixtures of single facts.

Standing assumptions: readings affine in the hidden vector; joint readings factorise; **A3**: the law keeps multi-affine functions multi-affine (indistinguishable preparations stay so for joint readings). Not assumed: reversibility, microscopic linearity, finiteness.

| | Result | Label | Standing |
|---|---|---|---|
| T1 | Class (i). Every deterministic, not necessarily bijective, law on S²×S² with A3 consists of constants, local rotations/reflections and the exchange. In dimension d≥2 a dependence on both inputs exists only for d=2,4,8, as a one-output product (e.g. angles add), and never reversibly. | REPRESENTATION, complete list | Paper, using Hurwitz for general d. Core of the d=3 step in Lean |
| T2 | Class (ii). Kernels with A3 = exactly the linear maps sending products into the separable set. Influence yes (explicit read-and-flip kernel), entanglement never, for any number of steps or carriers. Any two-qubit gate mixed with 2/3 white noise is such a kernel; for CNOT weight 1/3 is the maximum. Bell-state overlap from the product input is ≤1/2, and attained. | REPRESENTATION; sharp exclusion | Paper; the mixture computed exactly |
| T3 | A kernel that another kernel can undo is local or the exchange (G3 without bijectivity or determinism; also in an approximate form). Corollary: influence + reversible **readings** ⇒ some pair data lie outside the separable set. | NECESSITY | Paper; corollary assumes local tomography |
| T4 | Class (iii). With factorised readings, entangled data require a member whose individual hidden states are not qubit states, hence not preparable one by one. One such member suffices: A reads with mean α·n, B reads sgn(β·m); a break-up law hands out (λ,−λ), λ uniform. Then E=−½ n·m: entangled (trace −3/2, floor −1), \|CHSH\|≤2, singles stay qubits for projective readings. If both use the same rule and one uniform direction, E is at most ⅓, the separable edge. | NECESSITY and SUFFICIENCY (for some entanglement); the break-up is ENFORCEMENT for this one state | Paper, integrals exact; floor and "not a mixture" in Lean |
| T5 | **UNEXPECTED.** Retained length x and transmitted length y obey x+y ≤ 2/√3, sharp at 1/√3 each, reached by a random vector on the cone cosθ=1/√3. Also y ≤ (1−x)+√((1−x)/2). Quantum cloning gives 2/3 each. Symmetric copying with fidelity above 0.7887 (quantum 0.8333) therefore excludes separate definite Bloch vectors without any Bell setting. | NECESSITY; sharp | Paper; key identity in Lean and by Groebner basis |
| T7 | **UNEXPECTED.** If B's hidden vector is finer than what can be prepared, a law acting on (a, B's hidden vector) realises a noisy CNOT of weight 17/50, for all inputs, reusable with the same roles. With separate definite vectors ⅓ is the ceiling for the same noise. | SUFFICIENCY for an entangling gate; no ENFORCEMENT | Paper; exact rational inequality; independent simulation of all 16 numbers |
| T6 | "Each member undisturbed for every partner state" excludes quantum gates too. The right requirement is: singles disturbed, pair reversible. | clarification | Paper |

Files: PROOFS.md, check.py, gate.py (all pass; outputs .out), gate_mc.py (simulation), Core.lean (no sorry; axioms propext, Classical.choice, Quot.sound).
Lean covers only: no antisymmetric orthogonal 3×3 matrix over a field; trace floor for finite rational mixtures and the impossibility of −3/2; the T5 polynomial identity. The kernels, integrals, averaging, compactness and classification are not in Lean.

## Attack on the results
- **A3 does the work** and is stronger than "each single is a qubit". Without it (a,b)→(a,a) is a deterministic influence with perfect single statistics; the joint reading E[xy]=a_z² then tells a ±z mixture from a ±x mixture. A3 has the physical form "what was indistinguishable stays indistinguishable, also jointly", but I have not derived it from a law.
- Ordinary classical precession of a about b fails for the same reason: with a=x and angle θ, a ±z mixture of b leaves cosθ, a ±x mixture leaves 1.
- T2's noisy CNOT and T7 copy the gate's Bloch table into the law, so the stop rule applies: they are representation, not explanation. The T1 products, read-and-flip, the cone copier and the break-up do not name quantum states. The break-up does depend on an unexplained difference: two unequal reading rules. The density for B's preparations is also put in by hand.
- T4 and T7 are irreversible and lossy (entanglement at weight 0.34 is barely above the edge); neither gives full quantum mechanics. In T7 B can't yet act as control.

## Failures
- First attempts at a gate above ⅓ in the T4 world gave exactly ⅓ (estimate b with length 2/3, then weight ½) or 0.3245 (belt with C=0). T7 needed a different treatment of hidden vectors near the x axis.
- Plain copying (a,λ)→(λ,−λ) of B's hidden vector fails: for b≠0 the joint readings are no longer affine.
- Determinism plus irreversibility (class i) is a dead end for d=3.

## Known? (from memory)
T2(a), T3: probably known (separability-preserving maps, automorphisms of the separable set). Noise ⅓, Werner/steering ½, Kochen–Specker model, cloning 2/3: known. T1's d=2,4,8 reading, T4's equal-rule bound, T7: don't know. T5's 1/√3: possibly known as entanglement-free cloning; don't know. Known and relevant: continuous reversible interaction of ball systems singles out d=3 and quantum theory (Masanes et al.). By contrast T1's deterministic coupling exists only for d=2,4,8 (and bits), never d=3.

## Most valuable next step
Find the largest gate weight in the T7 world (between 0.34 and ½), and whether a natural law, not a copied table, produces it. Above ½ both members need hidden states that aren't qubit states; CHSH>2 needs a state-dependent link (G2). So finer hidden states alone can't give the full gate. The missing ingredient is what enforces reversible readings (T3).
