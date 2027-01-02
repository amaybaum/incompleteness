# Report KA: check of A
**A's vector law and most verdicts hold. Two headlines are too strong: "Matrices fail" and "No (3,2,1)". Several FAILS aren't losses for SM.**

| Claim of A | Verdict |
|---|---|
| Vector law: one-to-one, exact energy and charges | CORRECT (V1, fixed links) |
| Matrices fail except SU(2) | CORRECT AFTER A CHANGE |
| (5,1), never (3,2,1) | CORRECT for one copy; WRONG in general |
| Seven components needed | Only for one copy in a calm state |
| Dirac waves, two speeds | CORRECT, but no loss for SM |
| Native memory | CORRECT; hardly a gain |
| Main, GR survive in V2, V3 | CORRECT AFTER A CHANGE |

## New
1. **A matrix law exists for every U(N)** *(proved; tested for U(3), U(6))*: one-to-one, exact energy, all charges of *one* side. Only both sides together are impossible, from N = 3 on. U(2) can keep both SU(2) charges, losing only the phase charge. I closed a gap in A's SU(N) proof.
2. **(3,2,1) can live in a calm state** *(proved, simulated)*. Take one unit vector made of six copies of the six-link carrier, a 6×6 matrix. If the cube turns both indices, every cube-symmetric calm state has these blocks, generally with three different values. No component is lost, and SM's hop-matrix hypotheses hold. This derives nothing: the values are free, equal ones are just as calm, and SM assumes a single copy. Separate vectors per block work only with extra components, by hand.
3. **The two chequerboard worlds may order differently.** One copy then generally gives (4,1,1). A assumed equal order.

## Verdict words to change
- **(3,2,1):** WAS ALREADY OPEN. SM 4.4 says so, and under equal counting SM's own rule gives six equal values.
- **SM 4.1 lemma, Substratum 3 stage 2(b):** they assume linearity (A5). They stay true but no longer *apply*.
- **SM 4.1.2, no return:** other updates "are not covered". Not refuted.
- **Rescaling; links depending on matter:** only "proposed" (SM 2.7) and an assumption (SM 6.1).
- **SM Prop. 4b:** its conclusion holds with six components in the uniform state.
- **GR 2–5:** untouched, not confirmed. V2 has no known exact energy for GR's energy shell. Entropy per boundary mode is free, so large cells don't contradict GR. GR 3.1's count, one component per crossing link, doesn't fit seven components.
- **Main 2.3:** holds with uniform counting. In a calm Gibbs state the hidden part isn't independent, so the theorem doesn't apply as stated.

No surviving row I checked secretly needs linearity.

## Memory
My program: 0.0045(3) in d = 2, 0.0029(4) in d = 3, control zero. But it is tiny and needs the uniform state, which lacks good waves. SM already has linear readers with memory.

## My failures
I predicted that no one-sided matrix law exists: wrong. Two (3,2,1) simulations failed (drifting order); the third worked.

**Second round:** not worthwhile; every repair is by hand.
