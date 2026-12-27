# VERDICT8, critic K1 (K1.44 to K1.49; folders B5, D5)
OWN8.md was fixed before either folder was opened. Checks: chk8.py, chk8b.py. B5/Core.lean recompiled: no sorry, no added axioms; it covers the deterministic-given-noise cone lemma and one addition lemma. D5 has no Lean. Everything else is paper.

| | Verdict | Reason / corrected wording | Known? (memory) |
|---|---|---|---|
| K1.44 | CONFIRMED | Two derivations (mine by Minkowski, B5's by concavity). Name three premises: the RETURNED A given k lies in the ball; k and the final A have joint statistics, reading k leaves A alone; "copies independent **given Z**". B5's error version rechecked: correct | V^2+D^2<=1: duality (Jaeger-Shimony-Vaidman, Englert); sum sqrt(PQ): fidelity bound in quantum theory. From a ball alone: don't know |
| K1.45 | CONFIRMED | The copy at T/2 can't be reached from inside before T, so spoiling it later changes nothing inside. "Inside" = at the place of return; "copy leaves at time 0". Private noise is essential | light-cone argument known |
| K1.46 | CONFIRMED | Same ellipse argument, found independently. Equality for all D recomputed with three qubits. Add: B and E can be read **jointly**, and A given BOTH results lies in the ball | quantum case follows from Toner-Verstraete; this version: don't know |
| K1.47 | CONFIRMED | One-time pad. K1.44 is an upper bound without converse | yes |
| K1.48 | CONFIRMED | Add "**the block evolves deterministically and contains everything the contact touches**, device included" | yes (permutation order) |
| K1.49 | CONFIRMED | Same proof. Add "**0<=e<1; time-independent law; K contains the fixed point**" (the last is automatic for closed bounded K). Complex eigenvalues are assumed here, not derived | spiral argument: probably in spirit |

## New: the ball does NOT give full monogamy (REFUTES a hoped-for extension)
B5 lists S_AB^2+S_AE^2<=8 as "not proved". It is false from the ball premise. World (exact): l^2=2-sqrt2; B's records have A-vectors l x, l z; E's records l(x+z)/sqrt2, l(x-z)/sqrt2; P(a,b,h)=[1+bh r + a u.(b c+h d)]/8 with r=±(sqrt2-1). All probabilities are nonnegative for every direction u of A, no influence between the three parties, A given (b,h) stays in the unit disc. Then
   **S_AB = S_AE = 2 sqrt(4-2 sqrt2) = 2.165, S_AB^2+S_AE^2 = 16(2-sqrt2) = 9.37 > 8.**
Both partners violate Bell at the same time (with different settings of A in the two tests; for equal settings no-signalling already forbids it). Quantum theory excludes this. So a round carrier plus no influence reproduces 2sqrt2 and S^2+4D^2<=8, but not quantum monogamy: more is needed about pairs or triples. A numerical search under these constraints found no larger value (evidence only).

## Overstatement in B5, Corollary 3
"2sqrt(1+V^2) <= S_max <= 2sqrt(2-D^2), coinciding when V^2+D^2=1": the lower half is C4's and holds for a DISC. For a ball (which B5 allows) C4's construction guarantees only 2sqrt(1+V^2/4) (VERDICT5). The upper half and V<=sqrt(1-D^2) hold in every dimension. D5's certification list inherits the same restriction to discs.

## Judge
K1.46 without quantum premises: I know of no source; related are Toner-Verstraete, correlation complementarity and steering-ellipsoid monogamy, all quantum. Say "we don't know of a prior statement in this form", not "new". K1.44's inequality is well known; only its derivation from the ball may be of interest.

## Exact wording for a summary
"Let A's accessible states form a unit ball, also conditional on the joint result of any readings on two other systems B and E, with no influence among the three. If some record of E has correlation D with some sharp reading of A, every CHSH value of A with B satisfies S^2+4D^2<=8, and this is attained in quantum theory for every D."
"If in addition preparations of A with the same average can't be told apart by joint readings, and some process returns a1,a2 exactly and x± with mean length V, then V<=sum sqrt(P_kQ_k) for every reading k elsewhere that neither influences A nor is influenced by its return; hence V^2+D^2<=1."

## Most serious objection
The ball given remote readings is the quantum click rule for A; all bounds here are consequences of it. They say what undoing costs, not why nature allows it. K1.47 shows that absence of outside knowledge doesn't supply it; K1.48 shows that a sealed finite one-to-one block does, but sealing and one-to-one are put in.

## Labels
K1.44, 1.45, 1.46: necessity (bounds). K1.47: counterexample. K1.48: sufficiency. K1.49: sufficiency, robust form of the cell theorem.
