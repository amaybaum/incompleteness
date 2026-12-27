# Independent result review of the composite normalization test

**Verdict — ACCEPT.** This is an exact paper counterexample to the inheritance of the one-axis weight by the prescribed spatial traceless two-insertion response. The result keeps the normalized free determinant, the three spatial sources, and both declared side-four inverse operators. [Reviewed result](SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md) · [Accepted plan](SM-COMPOSITE-NORMALIZATION-NEXT-PLAN.md) · [Independent plan review](SM-COMPOSITE-NORMALIZATION-NEXT-PLAN-REVIEW.md)

| Checked record | SHA-256 |
| --- | --- |
| Result | `a320861ae128e1b75438759cc86db1783c03cda199ed13dd60fe1c5765c3a688` |
| Plan | `709db9472e4364efb1b1cd3f82535c2a8d2f5a4617839f3bbef351551c6e76c9` |
| Plan review | `bb02ec66223124bf46729945928ca68a8ec80cd07ba205afdd3d74f98c946270` |

On the even torus, a hop along axis $j$ changes the sign of a later axis's staggered phase and preserves that of an earlier axis. Distinct centered staggered hops therefore anticommute. Each squares to the negative Fourier multiplier $u_j=\sin^2q_j$. This gives the asserted squared operator with each sourced weight $(1+s_a)^2$ and the temporal weight fixed at one when present. Site parity makes the skew-adjoint kinetic spectrum symmetric, so the positive-mass determinant has a real logarithm. The six identical components cancel the factor of six in the trace normalization, and the inactive modes contribute a source-independent term. Differentiating the half-log of the squared operator gives the diagonal term $\delta_{ab}\langle u_a/(m^2+S)\rangle_n$ and the mixed term $-2\langle u_au_b/(m^2+S)^2\rangle_n$. [Signed Hessian](SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md#signed-hessian)

The projected deficit comes entirely from occupations with $a$ present and $b$ absent. For every such occupation the remaining $n-2$ axes can be chosen freely. With $t=m^2$ the resulting deficit is

$$
\frac{2}{2^n-1}\sum_{j=0}^{n-2}\binom{n-2}{j}(t+1+j)^{-2}.
$$

It is strictly positive at all allowed regulator masses and in the fixed active-set limit. To check the unprojected entries independently, the sum with both $a$ and $b$ occupied at $t=0$ is $1/4+1/9$ for $n=3$ and $1/4+2/9+1/16$ for $n=4$, divided respectively by $7$ and $15$. The resulting entries and projected values agree with the result.

| Directions in the inverse operator | Reference weight at $0^+$ | Diagonal Hessian | Mixed Hessian | Traceless coefficient |
| --- | ---: | ---: | ---: | ---: |
| Three spatial | $1/3$ | $-8/63$ | $-13/126$ | $-1/42$ |
| Three spatial and one temporal | $1/4$ | $-13/360$ | $-77/1080$ | $19/540$ |

The temporal-only occupation enters the active count and contributes zero to both insertions. The common rescaling check in three dimensions differentiates the single factor $t+(1+s)^2S$ and tends to $-1$ for the second directional derivative. The check from the Hessian is $3(-8/63)+6(-13/126)=-1$. Axis permutations preserve the occupation measure and the traceless projection. A sitewise unitary gauge change conjugates every sourced operator and preserves its determinant and active eigenspace dimension. The existing corner-degeneracy control concerns the single-quark propagator. The new negative result concerns the differently defined determinant Hessian, including its mixed terms. [Occupancy sums](SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md#occupancy-sums) · [Controls](SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md#controls-and-scope)

The inference ends at the specified free finite channel. The physical stationary law, measure and observable identification, and spectral matching remain open. The comparison uses the preassigned hopping source scale and geometric normalization without fitting measured masses or angles. The paper check used the existing sources and hand algebra. **Physical measurement sourcing remains NOT PASSED.** [Native measure and spectrum scope](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L326-L363)
