# A3. Report
All statements are about ACCESSIBLE states. "Reversible" is used only for named laws on accessible states; microscopic linearity, reversibility and finiteness are not assumed.

## Main result
**V1, UNEXPECTED (UNIQUENESS; proved on paper; linear step exact by computer; bracket signs and closure in Lean).** Suppose
 1. each cell has two alternative readings x,p that can be turned continuously and reversibly into each other, every intermediate reading is sharp for some state, and cells can be prepared and read jointly;
 2. a pair state is fixed by the joint local statistics plus exactly ONE more number Y;
 3. at least one reversible pair law exists that is not local, an exchange or a mere sign change of Y (one single law is enough, continuity not needed); laws can be composed and followed by readings.
Then the pair is exactly the pair of real qubits, all states and all effects used, with Y=sigma_y⊗sigma_y up to scale and sign.
Nothing about Y being an "agreement of hidden relations" is needed. It follows: Y is invariant under local rotations, vanishes on products and (if flips exist) changes sign under one flip.

**V2 (NECESSITY; proved; probably known).** With zero extra numbers (local tomography) disc cells admit no reversible interaction. So for disc cells interaction requires holism, and the smallest amount gives real quantum theory and nothing else.

**V3 (CHSH; proved).** For disc cells |CHSH|<=2 sqrt2 for every pair state, without any law. Under V1's hypotheses 2 sqrt2 is reached. So Bell violation is forced by continuous rotation + one extra number + one non-local reversible law, not put in.

**V4 (third system; REPRESENTATION, essentially known).** Real theory becomes complex theory if the hidden relation of every cell can be compared with ONE common reference R that no law or reading used disturbs. Relative to R each cell gains the third reading and pairs become locally determined. Real theory allows this but does not enforce it. The alternative statement is local tomography itself, or independence of sources (which excludes a shared R).

## Answers to the five questions
1. Weakest version: "one further number beyond joint local statistics".
2. Yes, real quantum theory is forced under 1-3. Other solutions once a hypothesis is dropped:
 - no continuous rotation: the classical toy of A/A2 (Bell-local, same 10 coordinates);
 - no non-local reversible law: mixtures of products, CHSH<=2;
 - more than one extra number: complex pair with sigma_y readable only jointly (7 extra numbers).
3. Forced >2, bounded by 2 sqrt2 (V3).
4. See V4.
5. Below.

## Why the classical toy fails exactly here
Hidden values y=xp change sign under a quarter turn; continuous rotation forces Y=y1y2 to be invariant under it. Continuous alternative readings, not the hiding of y, exclude the classical state points. The toy's 'hidden relation' alone never could.

## Attack
- The strongest input is hypothesis 1: a disc of sharp readings with continuous reversible rotation. OI has not derived it. It already carries the bound 2 sqrt2.
- "Exactly one extra number" is a counting assumption. It is a natural minimum (V2), but no physical reason forces the minimum.
- "Laws can be composed" and "reversible" for accessible states: a law must be undoable for insiders, not only in the full world.
- Only pairs are treated. Uniqueness for three and more cells isn't proved. In real theory Y12 Y23=Y13 holds, as required for agreements.
- V1 fixes accessible states and laws; it says nothing about the full world behind them. Such a world must violate Bell locality; independent settings and local influence cannot both hold there.
- Lean covers only: brackets for right/wrong sign, closure, J⊗J growth. The 16-dimensional solution space is an exact computer result; steps with weights and inequalities are paper proofs. No second person has checked them.
- Literature (memory): V2 and the method are close to Masanes-Mueller and co-workers on Bloch balls (local tomography assumed). Real theory as minimally holistic: Hardy-Wootters. V4: Stueckelberg; Aleksandrova-Borish-Wootters. V1 with "one extra number": don't know; perhaps contained in work on Jordan-algebra composites under stronger axioms.

## Failures
- I expected to need flips, exchange and consistency of Y12,Y23,Y13. None is used in the proof.
- J⊗J passes the first-order test and is excluded only by boundedness.

## Next step
Derive hypothesis 1: which physical condition on inside observers makes two alternative readings part of a continuous reversible family? With it, V1-V3 give Bell violation at the quantum value from one interaction. Second: remove "exactly one" by classifying disc cells with k extra numbers.

Files: BFS.md, PROOFS.md, a3.py, A3.lean.
