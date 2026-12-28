# The final theorem survives small errors
Strand E, 28 December 2026. Paper proof by compactness, no critic yet. It follows B/PROOF.md with **step 5 replaced**. No explicit numbers.

## Statement
A *procedure of N steps* has N laws, added separate groups or readings. *Shown by at most t*: no procedure of up to 1/ε steps changes a chance by more than t. Distances of cell states are measured in chances. Frame exact: mixtures, products, no signals, like cells; cell readings fix cell states.

**ε-world**, for a fixed function δ with δ(t)→0 as t→0, and an angle θ>0:
1. If a cell's part of any state, linked or not, is within t of a boundary state b, exchanging the cell for a fresh one in b is shown by at most δ(t)+ε.
2. e(a) ≥ 1−ε, e(a′) ≤ ε, for boundary states a, a′.
3. The contact keeps e up to ε and records it up to ε from a boundary start. Some law undoes it on either side, shown by at most ε. All this also beside linked cells.
4. A chain of undoable contacts that keep e (both up to ε) leads from "nothing" to it. On fresh pairs neighbours differ by at most ε. Any length.
5. From a boundary start w, at least θ from a and a′, the recorder ends the same for a and a′ up to ε.

Quantum bits qualify with δ(t)=2√t+t.

> **Theorem.** *For all n, M, δ, θ and η>0 there is ε>0 such that in every ε-world with at most M numbers per cell the tables of n cells are within η of those of n quantum bits: readings have operators 0≤E≤1; every state has a density matrix, and every density matrix a state, with the same joint chances up to η.*

## Proof
Suppose worlds W_i with ε_i→0 all fail.

**Limit world.** States are sequences of states of the W_i; laws are sequences of laws; chances are limits along an ultrafilter. Sequences that no procedure of fixed length tells apart count as one state. So **nothing hidden must converge**; hidden numbers may be infinitely many. For fixed length errors vanish, so 1–3 and 5 hold exactly, beside linked cells too.

**Limits of laws are laws** here, without a premise: from laws C⁽ʲ⁾ take C⁽ʲ⁽ⁱ⁾⁾ in W_i, with j(i) growing slowly.

**Flat cells need no ban.** If the cells flattened, some inner point of the limit cell would be a limit of boundary states. By 1 such limits are extreme (step 1): contradiction.

**The chain.** Its relative turns become a connected set containing 1 and V.

**Steps 1–4, 6–8** use compactness only for turns of one cell, which has at most M numbers. **Steps 9–11** are algebra. Step 9 shows that no hidden numbers remain. Only step 5 used a compact group of *pair* laws.

*New step 5 (H lies in G₀).* The relative turns X_C form a closed group. Take a torus in its connected part containing V; it fixes w and w′. For X in it and any C with X_C=X: C(x⊗w)=Bx⊗w, C(x⊗w′)=B′x⊗w′. Put H_C=B⁻¹B′.
- If C₁ has the same X, then C=C₁K with K(x⊗s)=B₀x⊗s, one B₀ for all sharp s (step 3's linearity). So H_C=B₀⁻¹H_{C₁}B₀.
- So the class of H_C in the finite group G/G₀, up to conjugation, depends on X only. As limits of laws are laws, it is locally constant. At X=1 it is trivial. So it is trivial at V. ∎

So the limit world shows exactly n quantum bits. Choosing the worst state, reading or density matrix in each W_i gives errors tending to 0: contradiction. ∎

## What stays open
- **Size of ε** and its dependence on n, M, δ, θ, η.
- **M:** the proof needs it; I have no counterexample without it.
- **A common δ** is a real assumption. Without it, 1 may be lost in the limit.
- **θ:** with w→a the limit misses 5.
- Devices not built from procedures aren't covered.

*Strongest objection:* without a size for ε, no laboratory can use this.

## Finite worlds
For each S (and δ, θ) some ε>0 excludes **all worlds whose cells have at most S corners**: M=S−1 suffices, and the limit cell would have at most S corners, so wouldn't be a ball. The theorem doesn't exclude finite worlds as such: ε may shrink as S grows. If 1 holds exactly, no finite S≥3 is possible, because flat faces break step 1. K2/REPORT2.md isn't contradicted. It gives explicit errors no such cell can beat, 3/4·16^(−S) in general and 1/(12S) for three numbers. They are tiny because many corners imitate a ball well. My ε has no size, but covers all five conditions and n cells.
