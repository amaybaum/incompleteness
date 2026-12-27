# Which four settings? Exact reconciliation

Here a quantum menu means a quantum realization of its whole **unconditioned** fair probability table. A separate implementation may be chosen for each menu unless a common extension is required. All results below concern direct use. They imply no closure of a larger experiment under wirings.

Let t be nonnegative. Flipping Bob handles the opposite ray. For binary observables the real parts of their state-vector inner products give unit vectors after dilation. Conversely, in any finite real dimension choose traceless anticommuting reflections Γᵢ, for example X on qubit i preceded by Z on the preceding positions. Use Γ(x) = ΣxᵢΓᵢ for a unit vector, and transpose the Bob observable on a maximally entangled pair. Anticommutation gives square I. The normalized trace of the product gives the dot product and the marginals vanish. This gives all four probabilities in each cell. A Gram argument alone would be insufficient for prescribed biased marginals.

## Challenges and results

| Alice × Bob | Local endpoint | Quantum endpoint | At one half |
|---|---:|---:|---|
| Same four labels | 1/2 | 1/2 | Local |
| Four on each side with three common | 3/7 | (3√6 − 2)/10 | Quantum, nonlocal |
| Any four against five | 3/7 | 1/2 | Quantum, nonlocal |
| One common five against five | 3/7 | 5/11 | Outside quantum |

**Attack on A.** Choose four orthonormal Alice vectors. For each of all five Bob choices use the four requested signs as coefficients divided by two. Each vector has norm one. This realizes the full four-against-five table at one half and hence every differing subtable. A's plus-mode estimate replaced √((1−t)(1+t)) by 1−t. That replacement fails for 0<t<1. In the minus mode the factor is indeed 1−t. A's conclusion fails for the same menu B studied, independently of any reinterpretation of accessibility.

**Attack on B.** A differing menu has three negative diagonal cells. The extra-extra entry is positive. Interchanging wings with simultaneous relabelling and permuting the three common labels preserve its entries. Average the Gram matrix over these transformations. Positivity is preserved and there are just two unspecified entries, the within-wing shared off-diagonal a and shared-to-extra g, equal on both wings. Conversely any positive semidefinite completion with diagonal one gives the required vectors by factoring the matrix. These are written correspondence steps.

Here is an independent elimination retaining both modes. In the party sum and difference coordinates, reverse the extra coordinate in the difference block. With X the sum of the first three coordinates x,y,z and u the fourth, each quadratic is

    b(x²+y²+z²) + cX² + 2eXu + fu²,

where the tuples (b,c,e,f) are (1−a−2t, a+t, g+t, 1+t) and (1−a+2t, a−t, t−g, 1−t). Each needs b≥0 and the two-variable form with matrix entries (b+3c, 3e, 3f) positive semidefinite. Multiply by three and separate b times the sum of squared coordinate differences to see sufficiency. Contrast directions and equal coordinates give necessity.

Put d=1+2a, z₊=3(g+t), z₋=3(t−g). Then t≤d≤3−4t, z₊+z₋=6t and

    z₊² ≤ 3(d+t)(1+t) ≤ 9(1−t²),
    z₋² ≤ 3(d−t)(1−t) ≤ 3(3−5t)(1−t).

Set P=10t²+4t−5. The squares of 2+t and 5t−2 respectively exceed the two final right sides by exactly P. If P>0 then t>2/5, so both candidate roots are positive. Both z values would be strictly below them, contradicting their sum. Conversely when P≤0 set a=1−2t and g=2(1−t)/3. The two z values are exactly 2+t and 5t−2. Both determinants are then nonnegative, 1±t are positive and both contrasts pass. This single completion works throughout the interval, including t below 2/5, where no sign assumption on z₋ is needed. The threshold exceeds one half. There is no incompatibility between the two determinant equalities there. B's conclusion survives.

**Formal scope.** Menu.full_threshold in lean/Menu.lean checks the full eight-coordinate quadratic optimization over an ordered field, with r≥0, r²=6. Menu.full_half verifies the rational witness. Reading this as the exact quantum threshold also needs the symmetrization, existence of Gram factors and binary quantum implementation above.

**Other bounds.** On matching sets (J−2I)/2 is orthogonal, so the normalized correlation score 8t is at most 4 by Cauchy. Give aligned constant signs weight 1/4 and uniformly balanced opposite lists weight 3/4. This reaches one half with fair marginals. The same upper bound applies to four against five. On differing sets the matrix with rows (−1,1,1,1), (0,−2,1,1), (0,0,−1,1), (1,1,1,1) scores 14t. The maximum over Bob for each fixed Alice sign vector is a sum of four absolute column sums. Checking all sixteen gives maximum six. Restriction of the full local construction attains 3/7. A differing subtable also limits four against five. Mixing with independent fair signs fills the allowed intervals.

## What can be extended?

At one half every four-against-five table even has the same fair overlaps, yet the full five-setting score forbids common quantum vectors. Matching overlap probabilities do not supply a common state, instruments, conditional probabilities given a record or even common within-wing moments. At the differing threshold itself no four-against-five extension on this ray is possible.

At 5/11 both four-setting types extend as bare probabilities. A matching menu admits a fully deterministic local refinement. Preserving that refinement in a conditional quantum extension would fix four Alice answers on every run and force locality, which fails. A differing menu cannot be fully predictable on every trial under conditional no-signalling. Even a parent measurement for any four Alice settings against all five Bob settings makes that restricted law local by taking the parent outcome as a list and conditioning Bob on it. For an isolated differing menu at one half a nonzero predictable fraction is possible with quantum conditioning by interpolating the local point and the higher differing endpoint and exposing the local lists. This is an existence statement, not a claim of the optimal fraction there.

The unequal-menu result and the five-setting obstruction coexist. Comparing probabilities for actual settings does not require simultaneous readings of unperformed measurements.

## Optional predictions under conditional NS

A's additional score for a differing menu survives independently of the failed Gram step. Weight the common diagonal by −8, its other cells by 3 and all cells touching an extra label by 6. The absolute total is 84, the local maximum 36. With a shared ternary threshold as in Predictions.md the cut minima are 0,20,36,48,48, hence at least 12 per nonzero. Thus for a uniform Alice setting in this menu the fraction with four certain Alice labels is at most min(1,7(1−t)/4), and optimum guessing is bounded by half of one plus this fraction bound. Restrict the full local/perfect-product mixture for sharpness. With matching labels the unit sign matrix has absolute total 16 and local maximum 8, with cut minima 0,4,8,10,8. Repeat with cost two per nonzero and the matching local endpoint to get min(1,2(1−t)) and the analogous guessing rate. The finite enumerations are in checks.py. At t=1/2 this separates full predictability from a quantum realization even on a four-by-four menu.
