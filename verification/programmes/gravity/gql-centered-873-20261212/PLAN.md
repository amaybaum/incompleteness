# #873 | G-QL centered one-site cancellation, minimal Lean plan

**Planning only.** [Owner scope](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7644139786) · [Accepted #1903 paper, §§1–3](https://github.com/amaybaum/incompleteness/blob/da237a3f1b551343fa639ca46ef9b73c3137f8b9/verification/programmes/gravity/gql-873-20261212/RESULT.md#L1) · [Independent paper review](https://github.com/amaybaum/incompleteness/pull/1903#issuecomment-7643736478). Preserve #1903 independently of this proposal. No build, formalization or new scientific execution at planning.

**Question and smallest useful result.** Can the kernel certify the implication from cancellation of the uncentered density coefficients, one marked class at a time, to a pointwise zero response at the origin, including exceptional exteriors? This closes the local Fourier step that a variance statement cannot supply. A3-Q's derivation of cancellation from C-LIN class P conservation on an unbounded sequence of tori at unit coupling stays a paper input. No identification of energy, physical law, flux or coupling is sought.

## Intended theorem `centered_one_site_eq_zero`

Use $q\ge2$, $d\ge2$, $A=(\mathbb Z/q)^2$, $\Gamma=\mathbb Z^d$, $X=A^\Gamma$ with the product topology, $T_v x(i)=x(i+v)$, and $j(a)$ supported at zero with value $a$. Take real continuous cylinders $\rho_r$ on $W_r=\{0,\ldots,r\}^d$. Require $\sum_r |W_r|\|\rho_r\|_\infty<\infty$, a direct consequence of the paper weight $(2r+3)^d$. State locality by a finite table on $W_r$ or equality on agreement there. Finite windows may be parameters, instantiated as these cubes. Use the uniform product mean $\mu$ as an analytic device. The theorem may quantify over full-support Borel probability measures invariant under $T_v$ and $x\mapsto j(a)+x$. The uniform product example and its invariances can remain the paper instantiation. None of these measures represent a physical preparation law.

For every finite box of sites $B$ (allow any finite set), pull a finite additive character of $A^B$ back to $\chi$ on $X$. For $\chi$ nontrivial on $j(A)$ assume the following **uncentered** cancellation in marked coordinates, with a convergent series (`HasSum` to zero),

$$
 \sum_r\sum_{w\in W_r}\int_X \rho_r(u)\overline{\chi(T_w u)}\,d\mu(u)=0 .
$$

This is the input boundary. For the paper measure, $\chi(T_w u)$ shifts the marked coordinate from zero to $w$. A supported label outside $W_r$ contributes zero by uniform averaging there. All fitting representatives occur once because a finite nonempty support in $\mathbb Z^d$ has trivial translation stabilizer. The class regrouping, finite-pattern identification with the paper labels and the elementary weight comparison remain explicit paper bridges. Do **not** presume cancellation for any centered sum, joint absolute summability over classes, a Fourier uniqueness axiom, or an almost-everywhere conclusion.

Let $f_{r,w}(x)=\rho_r(T_{-w}x)$, $P_0 f(x)=|A|^{-1}\sum_a f(j(a)+x)$ and $B_r=\sum_{w\in W_r}(f_{r,w}-P_0f_{r,w})$. Prove summability in the sup norm and

$$
 G=\sum_r B_r=0\quad\text{in }C(X,\mathbb R).
$$

Evaluate this equality at arbitrary exteriors. If cheap, subtract two evaluations differing only at zero, canceling the averages. This is a direct corollary and does not gate the main theorem.

## Proof route and reuse

1. Use continuous maps on the compact product and $\|B_r\|\le2|W_r|\|\rho_r\|$ in the sup norm. Bound integration against a fixed cylinder test by its sup norm times the sup norm of the input. Pass one such bounded linear functional at a time through the convergent sum.
2. For characters trivial on $j(A)$ show the centered test integral vanishes termwise by origin-translation invariance. For every other character the projected term has zero integral against it, since $P_0 f$ is invariant under origin translations and some multiplier differs from one. Change variables $u=T_{-w}x$ in the other term and apply the **uncentered** cancellation. Include the constant character.
3. Use `AddChar.complexBasis` on each finite word group to span its tests, including composite $q$. Conjugation may instead be applied to the test function before expansion. Prove that every block $B_r$ is itself a finite cylinder (use the union of its translated windows). Thus $\int G B_r=0$ for every $r$. Pass through the sum once more to obtain $\int G^2=0$. Full support and continuity give pointwise equality, e.g. by `integral_pos_of_integrable_nonneg_nonzero`. This avoids building infinite-dimensional Fourier inversion or a new theory of cylinder measures.

Pinned base `7f32989b8d278cc620b15d3a06ad1d16936f12bb`, Lean 4.33.0, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. Reuse [the isolated setup](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L67), existing finite products, continuous maps, summability, Bochner integration and [finite character basis](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Mathlib/Analysis/Fourier/FiniteAbelian/PontryaginDuality.lean#L120-L136). The OIBridge quasilocal algebra characterization concerns operator systems. It supplies no ready repeated-cell patch estimate.

## Limits and decision

**Defer the complete periodic theorem.** It needs telescoping for arbitrary finite changes, an exterior average of a repeated patch with wrapped labels, a uniform normalized majorant, a vanishing boundary fraction at each fixed radius and exchange of the limit with the series. The reviewed proof handles $L=1$ and radii larger than $L$. No suitable ready-made combination was identified. Adding those steps would put a second substantial development into this module. Do not assume the patch estimate to claim certification of the full theorem.

Propose up to 120 minutes elapsed including resource preflight, one isolated module up to 900 lines, 12 GiB peak resident memory, at most 15 minutes cumulative local build and check time including cache preparation. Stop on unavailable pins or insufficient budget. Use no shared infrastructure changes, numerical trials, `sorry`, added axioms, unchecked native shortcuts or library upgrades. Check the exact source with the pinned kernel and preserve the toolchain, imports, command, output and `#print axioms` reports. Allow only standard foundations. Maintain the composite-modulus, trivial-character, sign and normalization checks within the proof and review.

**Success** requires the summability and pointwise theorem under the stated raw marked inputs. **Partial** means preserve the strongest checked lemmas with any missing bridges explicit. **Stop** on a gap requiring stronger assumptions or larger infrastructure. A budget or tooling stop has no effect on the accepted paper theorem. One independent non-author plan review, separate owner freeze and execution approval, then one independent result review if executed. No manuscript changes or new physical premises. Physical measurement sourcing remains NOT PASSED.
