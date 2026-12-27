# D2. Where could a pair's own properties come from?
## Answer
**Record-making alone doesn't supply them; record-making that can be undone does.** A second source is simpler: if places count as systems, one carrier interfering between two places already is a pair fact.

## Results
1. **Must record-making supply (9)? No.** *Refuted by an explicit world.* Two irreducible divided carriers can make a perfect, repeatable two-copy record by read-and-copy, with (1)-(8) all holding.
2. **Undoable records force pair facts.** *NECESSITY; proved on paper, key step in Lean.* Hypotheses: (H1) the even mixture of two alternatives can also be prepared from another pure state; (H2) one ready state, faithful record leaving the alternatives intact; (H3) some process afterwards restores the system for all those inputs; processes respect mixtures. Then some state after recording is not a mixture of products. Not needed: continuity, finite dimension, local tomography, reversible basic law, irreducible apparatus. Weaker than candidate (a), and it covers (c) for recording influences.
3. **UNEXPECTED: ordinary interference is a pair fact of two places.** *NECESSITY; proved.* If "here" and "empty" each have only one accessible local state, two states with the same counts but different fringes can't both be mixtures of (here, empty) and (empty, here). A continuous reversible junction is then a pair motion, so (9) holds for places. So one condition (conserved clicks at a mixing junction with independently variable fields, places counted as systems) gives both H's square rule and a pair property.
4. **One experiment, two bounds.** *NECESSITY; proved, not sharp.* Record error at most eps per copy, k record-and-undo cycles, restored coherence V:
   - divided ball world: **V <= 7.66 sqrt(eps) + 8 eps** (one cycle);
   - any time-continuous world with n hidden states, damped cosine signal: **V <= exp(-2 pi k tan(pi/n))**.
   V=0.99 rules out division if eps<0.0133, and needs n>=1965 for k=1 or 19641 for k=10. Quantum theory allows eps=0, V=1.
5. **Real or complex.** *CONDITIONAL UNIQUENESS; proved from H's theorem.* A continuous knob in one arm that shifts fringes without changing counts excludes one-component real fields. If a pair's field is of the same kind as a single's, and the product rule holds in every grouping of three, only complex fields remain. The "same kind" premise is essential: real theory with one extra internal attribute passes otherwise.

## The four candidates
| Candidate | Verdict |
|---|---|
| (a) record as accessible reversible process | sufficient; far less suffices: one ready state and one undoing process |
| (b) junction on joint alternatives | gives non-product fields, but one variable field per joint alternative is already the pair fact: circular. Applied to PLACES it isn't circular in that way (result 3) |
| (c) reversible influence | sufficient (B); result 2 needs reversal only on the recorded inputs |
| (d) hidden relation surviving interaction | A's cells satisfy result 2: accessible non-product state, exact check. Yet hidden states are divided and the world is Bell-local |

## What a single condition gives
Square rule: yes. Pair property: yes, for places. Local tomography: **no**. With counting as the only local reading, the fringe phase is invisible to all local readings and their correlations. Imposing it on places demands a local reading that senses the phase between "empty" and "occupied". The ball: two paths with real or complex fields give the 2- or 3-dimensional ball (argued only).

## Attack
- **Accessible, not hidden.** Results 2 and 3 say the pair's ACCESSIBLE state isn't a mixture of accessible local states. Local hidden facts can still underlie it: A's cells for result 2, and "empty places secretly carry a phase" for result 3. Neither result gives Bell violation or full quantum theory.
- **H3 is not derived.** Being inside does not enforce undoability, and an observer can't confirm it on its own records. Result 2 moves the question from "why pair facts?" to "why can records be undone?".
- **Places as systems is a choice.** It delivers (9) for places, not an interaction between two carriers. P1 excludes hidden attributes of empty places by hand.
- The finite-world bound assumes a pure damped cosine; transients aren't covered. Result 4's divided bound assumes affine readings, local tomography and processes that respect mixtures.
- Spare carriers (first return) turn weak readings into small eps, provided they carry quantum-type motions; this isn't combined into one proved inequality.
- Known, from memory: result 2 close to "entanglement is necessary for emergent classicality" (Richens, Selby, Al-Sabban), this undo version: don't know. Result 3: single-particle entanglement and its local toy models known. Rate bound known. Divided bound: don't know. Result 5: ingredients known.
- Lean covers only: certain agreement in a finite mixture of factorised records makes every member definite. The rest is paper. check.py: exact tests A-C; test D (pointwise step of result 4) is floating-point evidence.

## Failures
Deriving undoability from record-making: refuted. Local tomography from junctions: fails. A sharp constant in result 4: not found.

## Most valuable next step
Combine results 3 and 2: let two carriers meet at one junction where a click doesn't say WHICH carrier arrived. Joint alternatives then merge without being postulated. Ask whether conserved clicks for one and for two such carriers force the pair rule and a true two-carrier interaction, or only the exchange-type part.
