# G-QL | Centered one-site cancellation in Lean

**Result.** Under the marked, uncentered coefficient hypothesis below, the series of centered blocks converges in the sup norm and its sum is identically zero. This holds at every configuration, even if the configuration itself has probability zero. Changing only the symbol at the origin gives a convergent series of actual local-density differences with sum zero.

[#873 freeze and §A.47 goal](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7645074079) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/250ca7bda67e57f0108d607645a650c5a2a954f4) · [Accepted paper](https://github.com/amaybaum/incompleteness/blob/da237a3f1b551343fa639ca46ef9b73c3137f8b9/verification/programmes/gravity/gql-873-20261212/RESULT.md#L1) · [Source](GQLCentered.lean) · [Reproduction](BUILD.md) · [Axioms](LEAN-CHECK.txt)

## Exactly what is checked

Let $X=A^\Gamma$ with $\Gamma$ an additive abelian group of sites and $A$ a finite discrete abelian group. Use real continuous functions $f_r$ determined by finite sets $W_r$ and satisfying $\sum_r |W_r|\|f_r\|_\infty<\infty$. Let $T_v x(i)=x(i+v)$ and let $j(a)$ place $a$ at zero and zero elsewhere. The Borel probability $\mu$ has full support and is invariant under shifts and additions of $j(a)$. All these conditions are explicit. The measure serves as an analytic device.

For any finite $B$ and any additive character $\psi$ of $A^B$, write $\chi(x)=\overline{\psi(x|_B)}$. For each such test nontrivial on $j(A)$, `MarkedCancellation` assumes

$$
 \sum_r\sum_{w\in W_r}\int_X f_r(u)\chi(T_w u)\,d\mu(u)=0
$$

as a `HasSum` statement. It uses the original functions, before centering. No global absolute Fourier series is assumed.

Let $P$ average the origin over all its symbols while retaining the exterior, and put
$B_r=\sum_{w\in W_r}(I-P)(f_r\circ T_{-w})$. In [the module](GQLCentered.lean) all names below are in `GQLCentered`.

| Declaration | Checked conclusion |
|---|---|
| `summable_blocks` | The block series converges as continuous maps, from the termwise estimate $2|W_r|\|f_r\|_\infty$. |
| `character_zero` | Each finite-word character annihilates the sum $G$. Triviality at the marked site makes each centered term integrate to zero. Otherwise origin invariance removes the projected part and the positive dual shift gives the raw marked sum. |
| `orthogonal_local` | Against a fixed $G$, zero tests on every character of a finite word imply a zero integral against any local table on that word. The proof uses Mathlib's finite character basis. |
| `centered_one_site_eq_zero` | Each $B_r$ depends only on the finite union of translated windows. Orthogonality to these blocks gives $\int G^2\,d\mu=0$ by continuous linear testing. Full support and continuity yield $G=0$ as a continuous function. |
| `one_site_change` | For $x,y$ identical off zero, the series over $r$ of $\sum_{w\in W_r}(f_r(T_{-w}x)-f_r(T_{-w}y))$ has sum zero. The projected parts cancel because one configuration is an origin translation of the other. |
| `lattice_centered` | On $\Gamma=\mathbb Z^d$, $A=(\mathbb Z/q)^2$, $q\ne0$, with $W_r=\{0,\ldots,r\}^d$, the paper weight $(2r+3)^d$ implies the required norm bound and both summability and pointwise cancellation follow. No primality hypothesis. |

The lattice specialization includes the elementary cube cardinality and weight comparison in the same module. The paper applies at $d,q\ge2$. Averaging uses the full alphabet cardinality. The constant character is covered by the trivial case. The argument checks the opposite signs on the translated density and dual test.

## Proof boundary

* The [#1903](https://github.com/amaybaum/incompleteness/pull/1903) proof supplies the connection from exact C-LIN class P conservation on an unbounded sequence of tori at unit coupling to A3-Q cancellation. Identifying the finite labels, reindexing each class by the marked site and instantiating the uniform product measure with its invariances remain paper steps. The kernel takes the marked identity as an input.
* The finite-change telescoping, exterior average, repeated patch, boundary estimate, limit and exact periodic formula $Q_L=L^d c$ remain independently reviewed paper mathematics, including period one and wrapping. This module certifies the centered step only and its stated consequences.
* The result selects no physical probability law, energy source, flux, or gravitational coupling. No extension to other rule or summability classes follows. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.

Preserve #1903 before or with any dependent integration of this module. The paper's integration is independent of this formalization.
