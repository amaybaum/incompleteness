# Two exact one-site bit encodings for the rounded OI rule

Both encodings in the accepted plan fail. Reading a bit from every scalar value forces the readout to be parity, but two even neighbour values can produce opposite output parities. Restricting each scalar to two prepared values forces those values to differ by 32768, but a single neighbour at the upper value drives the output strictly between them. These are exact one-tick obstructions for the specified nonlinear rule. [Accepted plan and independent plan review](https://github.com/amaybaum/incompleteness/pull/1773#issuecomment-7439366702) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7439481434)

## Fixed dynamics

Let $q=65536$ and $A=\mathbb Z/q\mathbb Z$. At a site of the cubic lattice, let $b$ be the previous scalar and $a_1,\ldots,a_6$ the current scalars of its six nearest neighbours. Using representatives from 0 to 65535, set

$$
k(a)=\left\lfloor\frac{\sum_{j=1}^6\operatorname{rep}(a_j)+1}{3}\right\rfloor,
\qquad T(b;a)=k(a)-b\pmod q.
$$

The native step retains the current slice and appends the new slice, so subtracting the new value from the same kick recovers $b$. Each tuple used below extends to a configuration on the two input slices. The tests require a uniform scalar encoding, exact agreement at one native tick, and arbitrary site assignments in their respective input domains. These are restrictions on the proposed encoding. [SM §4.2](https://github.com/amaybaum/incompleteness/blob/228630f0ad6e19e8ee90829c3facae6b62e543ff/papers/SM.md#L294)

## 1. Reading one bit from every scalar

Suppose a surjection $h:A\to\{0,1\}$ and a Boolean rule $g$ satisfy

$$
h(T(b;a))=g(h(b);h(a_1),\ldots,h(a_6))
$$

for all inputs. Hold the neighbours fixed. The reflection $r_k(b)=k-b\pmod q$ must then induce a function on the two labels. Because $r_k$ is a bijection and $h$ is onto, that function is a permutation. All-zero neighbours realize $k=0$. Changing a single neighbour from 0 to 2 realizes $k=1$. Their composition $r_1(r_0(b))=b+1\pmod q$ therefore induces one fixed permutation of the labels.

If that permutation fixes both labels, $h(b+1)=h(b)$ around the entire cyclic alphabet, contrary to surjectivity. The only remaining permutation exchanges the labels. Hence $h$ alternates around the cycle and equals parity up to interchanging the labels. Now take $b=0$ and the same two neighbour tuples as above. Their logical inputs agree because $h(0)=h(2)$. Their physical outputs are 0 and 1, with different labels. This contradicts the existence of $g$ and exhausts every surjection. The argument applies the equal-projection/equal-successor criterion locally. [Autonomous projected dynamics](https://github.com/amaybaum/incompleteness/pull/1744#issuecomment-7370339409)

## 2. Preparing two exact scalar values

Let $S=\{u,v\}$ with representatives $0\le u<v<q$. Closure demands $T(b;a)\in S$ for both choices of $b$ and any number of neighbours at $v$. When all six neighbours equal $u$, the kick is $2u$. The reflection $b\mapsto 2u-b$ fixes $u$. It is injective, so closure on the pair forces it to fix $v$ as well. Thus $2(v-u)=0\pmod q$. The only possible positive difference below $q$ is $v-u=32768$.

Give exactly one neighbour value $v$ and the other five value $u$. With $b=u$ the successor in representatives is

$$
\left\lfloor\frac{6u+32768+1}{3}\right\rfloor-u
=u+10923.
$$

This integer lies strictly between $u$ and $v$, so reduction modulo $q$ leaves it there. The two required neighbour multiplicities already contradict closure for every pair.

## Controls and scope

For the modular-linear control $T_L(b;a)=\sum_j a_j-b\pmod q$, reading parity gives the XOR of the seven input bits. Separately, encode a bit $t$ as $32768t$. The same update yields 32768 times that XOR modulo 65536. Both controls iterate because the local identity holds at every site for every allowed pair of input slices. They are distinct encodings. Parity reads both members of the prepared pair as even. On the rounded rule, a constant read trivially composes with a constant output and the identity read retains the full native update. Neither meets the requirement of a surjective binary compression.

These controls coexist with UNIV-1 Theorem L's decidable fixed-site halting predicate for the modular-linear rule. For the rounded rule, the feasibility of universal computation remains open. Definition U asks for a computable encoding on a periodic background with finite changes and tests whether **one specified ordered pair of successive scalars** ever appears at a fixed site. It allows spatial and temporal encodings beyond these two scalar tests. Wires, stored patterns and geometry-dependent contacts can use such resources. Their composability, a simulation and its correctness require separate arguments. Physical writing, retrieval and formation of an embedded observer are separate questions under #866 and #1220. [UNIV-1 Definition U and Theorem L](https://github.com/amaybaum/incompleteness/blob/228630f0ad6e19e8ee90829c3facae6b62e543ff/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L148) · [Physical computational protocol](https://github.com/amaybaum/incompleteness/pull/1668)

Both verdicts follow from the displayed paper arguments. They require neither a preparation measure nor a change to the native dynamics. The prescribed stopping point is reached. Physical measurement sourcing remains **NOT PASSED**.
