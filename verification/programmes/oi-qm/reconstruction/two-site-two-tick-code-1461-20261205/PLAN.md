# Can two neighbouring sites carry a reusable bit across two native ticks?

The reviewed #1773 result excludes two scalar encodings at one site and one tick of the rounded rule. UNIV-1 also records period-four storage with small deviations from a uniform background. This plan asks whether a densely tiled, two-site memory can retain a valid bit while other blocks carry independently chosen inputs. Its second question is what logical operation, if any, the interaction implements. [One-site result review](https://github.com/amaybaum/incompleteness/pull/1773#issuecomment-7439515701) · [Follow-up proposal](https://github.com/amaybaum/incompleteness/issues/1461#issuecomment-7439824560)

## Fixed encoding and decision criterion

Use the published rounded update on the six nearest neighbours of $\mathbb Z^3$. Its alphabet is $\mathbb Z/65536\mathbb Z$, with representatives from 0 to 65535. Set $c=32768$. Each block $D_n$, indexed by $n=(i,j,k)\in\mathbb Z^3$, consists of the ordered sites $L_n=(2i,j,k)$ and $R_n=(2i+1,j,k)$. Choose one amplitude pair $(a,b)\in\{-1,0,1\}^2\setminus\{(0,0)\}$ for the whole lattice. Assign one sign $s_n\in\{-1,+1\}$ to each block. Its two ordered slices in $E_{a,b}(s)$ are

| Time | Left site | Right site |
| --- | --- | --- |
| $-1$ | $c+a s_n$ | $c-a s_n$ |
| $0$ | $c+b s_n$ | $c-b s_n$ |

The same sign encodes both input slices of a block. Across blocks the signs can be chosen arbitrarily. The tiling, background, amplitude pair and two-tick sampling period specify a designed encoding. Assigning inputs here assumes neither a probability law nor a physical loader. [Native update, SM §4.2](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/papers/SM.md#L294)

Write $\Phi(x_{t-1},x_t)=(x_t,x_{t+1})$, where

$$
x_{t+1}(p)=
\left\lfloor\frac{1+\sum_{r\sim p}\operatorname{rep}(x_t(r))}{3}\right\rfloor-x_{t-1}(p)
\pmod {65536}.
$$

Decide separately for each amplitude pair whether a single translation-equivariant local sign rule $G$ satisfies $\Phi^2 E_{a,b}(s)=E_{a,b}(G(s))$ for **every** input field. At tick one the two-slice state may leave the code. At tick two its previous and current slices are $x_1,x_2$. The four target-block deviations from $c$ must be exactly $(a t,-a t,b t,-b t)$ in their stated order for the *same* output sign $t$. A zero amplitude still imposes both corresponding background values.

## Paper test

1. Use UNIV-1's isolated ternary register, whose deviations evolve as $(p,r)\mapsto(r,-p)$ on a quiet exterior, to check slice order and the distinction between a two-tick sign change and a four-tick return. The tiled comparison uses the actual neighbouring blocks throughout. [UNIV-1 storage control](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L289)
2. At one target block, substitute the encoding into the two successive native updates. Use one sign per block intersecting the sites within two nearest-neighbour steps of the target. Keep a shared sign wherever the two backward cones meet the same block. Intermediate neighbour values come from the first native update. Use the stated representatives, or justify a window where centred integer arithmetic agrees with them.
3. Test the uniform sign field and a field differing at one neighbouring block. A local assignment giving an inadmissible four-tuple excludes that amplitude pair because the assignment extends to the full tiled lattice. To exclude the family, cover all eight pairs symbolically or identify a witness for each remaining case. Justify any sign or lattice symmetry used to transfer a witness. If the controls both pass, closure still requires a local identity for arbitrary signs across the cone. Such an identity defines a unique output sign since at least one amplitude is nonzero. Translating it to every block and iterating would establish closure at every even tick.
4. For each closed code, identify the rule's essential inputs. Distinguish storage or label reversal, transport of one input and genuine dependence on multiple inputs. For a Boolean description, distinguish an affine operation such as XOR from a nonlinear one. A nonzero mixed Boolean difference under two input flips in a fixed context witnesses nonlinearity. Agreement on the uniform field and a single flip cannot certify affinity or independence in every other context.

Stop with a closed code and its logical rule, a counterexample with its exact amplitude scope, or the remaining local compatibility condition. The comparison concerns this tiling, these preparation amplitudes and this sampling period. UNIV-1 Definition U requires a computable input encoding as finite changes to a periodic configuration and an undecidable halting predicate witnessed by one ordered pair of native scalars at a fixed site over unbounded time. A universality claim under #1461 must also supply the simulation and its correctness argument. Storage, interaction and a reversible native update alone do not supply that reduction. Physical writing, reading and resource costs remain with #866 and #1220. P1–P3, PLANAR-TURN, NU9-CHECK and PM-D5 retain their holds. The paper test requires separate execution approval after independent plan review. Physical measurement sourcing remains **NOT PASSED**. [Definition U](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L144) · [Physical computational protocol](https://github.com/amaybaum/incompleteness/pull/1668)
