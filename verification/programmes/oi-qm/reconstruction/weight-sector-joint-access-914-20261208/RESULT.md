# Joint accessibility under count-preserving bijections

**Result.** The weight-sector inequalities are necessary and sufficient for a joint record in the family of all weight-preserving bijections. The fixed two-register probe separates this family from the cell-permutation family. The proposed controlled swap and edge swap realize the same record as an abstract reversible gate sequence. The first missing native link is an admissible implementation of the controlled swap on this ring with the specified resources. [Execution approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7514336547) · [Accepted plan and review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7513974400)

The theorem below is a paper proof in both directions. The existing workspace lacked a usable Lean toolchain, so the new proof is pending kernel formalization. The fixed calculation is exact, and its cell-permutation exclusion uses OI-ACCESS-2's existing kernel theorem `C_joint_iff`. The accepted `PLAN.md` has SHA-256 `bcc6a7d2e13784e1b53067ce672820e6cb8c7a3145eb7206b033577091c2d51f`. [T2 kernel statement and prior finite scope](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/lean/OIAccess2.lean#L478)

## The exact feasibility theorem

Write $R=\{0,1\}^k$ for the register, $X=\{0,1\}^M$ for the system, and $h(x)=(f(x),g(x))$. Take $k,M\ge1$ and let $H=h(X)$ be the finite label set. The prepared states are precisely $(0^k,x)$ with $x\in X$. A joint record consists of a single total-weight-preserving bijection $W$ of $R\times X$ and a decoder $d$ of the register word satisfying $d(\pi_R W(0^k,x))=h(x)$ on every prepared state. Put $D_{c,\ell}=\#\{x\in X:|x|=c,\ h(x)=\ell\}$. Then a joint record exists if and only if some nonnegative integers $n_{a,\ell}$, $0\le a\le k$, $\ell\in H$, obey

$$
\sum_{\ell\in H} n_{a,\ell}\le \binom{k}{a},\qquad
D_{c,\ell}\le \sum_{a=0}^{k}n_{a,\ell}\binom{M}{c-a}\quad (0\le c\le M,\ \ell\in H).
$$

A binomial coefficient for an impossible weight is zero. The same allocation $n$ is used in every input sector. This is the finite counting argument behind the predecessor's scope check, applied here to every positive $k,M$ and every pair of quantities on the full binary product. [Prior counting method](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/comp/oi_access2.py#L1319)

**Necessity.** Given $W,d$, let $n_{a,\ell}$ count register words of weight $a$ which $d$ maps to $\ell$. At each $a$, the decoder assigns at most one label from $H$ to each word. The sets counted for different labels are disjoint, so their total is at most $\binom{k}{a}$. A prepared input of weight $c$ and label $\ell$ must go to an output $(r,y)$ with $d(r)=\ell$ and $|r|+|y|=c$. For a weight-$a$ word $r$ assigned to $\ell$, exactly $\binom{M}{c-a}$ words $y$ can pair with it. All $D_{c,\ell}$ prepared inputs require distinct outputs because $W$ is injective. Summing over $a$ gives the second inequality.

**Sufficiency.** For each $a$, choose disjoint sets $R_{a,\ell}$ of weight-$a$ register words of size $n_{a,\ell}$. These choices exist by the first inequality. Define $d(r)=\ell$ on $R_{a,\ell}$, and set all remaining decoder values to the attained label $h(0^M)$. Write $S_c=\{(r,y):|r|+|y|=c\}$ for a full sector. Inside it, let $A_{c,\ell}$ be the prepared inputs of label $\ell$, and let $B_{c,\ell}$ be the outputs whose $r$ lies in one of the allocated sets $R_{a,\ell}$. The product count gives $|B_{c,\ell}|=\sum_a n_{a,\ell}\binom{M}{c-a}$, so there is an injection $A_{c,\ell}\to B_{c,\ell}$. For a fixed $c$, these injections combine without collisions because the allocated register sets for different labels are disjoint. The union is an injection of the prepared part of $S_c$ into $S_c$.

The complement of that prepared domain and the complement of its image in $S_c$ have the same size: the injection maps the prepared domain bijectively to its image, and both complements sit in the same finite sector. Pick any bijection between the complements and join it to the prepared injection. This completes a permutation of $S_c$ which keeps the prescribed output on each prepared state. On a sector with no prepared inputs, take the identity. Combining these permutations for distinct $c$ gives a global weight-preserving bijection. Each prepared output is in the allocated set for its own label, so the one decoder $d$ works for every sector. This establishes the reverse direction with the original readiness and without access to the sector label at readback.

## Controls and fixed probe

Both registered controls at $k=1,M=2$ give the expected outcomes. For $h=(x_0,x_0)$ use code $0$ for $00$ and code $1$ for $11$. At weights $0,1,2$, the demand pairs are $(1,0),(1,1),(0,1)$ and the capacities are $(1,0),(2,1),(1,2)$ in label order $(00,11)$. This agrees with the ordinary swap of $x_0$ into the register. For $h=(x_0,x_1)$ four labels must be decoded from two register words. This is impossible with one common decoder. It also fails the inequalities: each of the four labels has positive demand in some sector and would require at least one allocated word. These two checks reuse quantities included in the predecessor's finite scope. [Predecessor check](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L68)

For the fixed probe let $k=2,M=3$ and $h(x)=(x_0x_1,x_2)$. Its support is all three system cells. The first quantity depends on both $x_0$ and $x_1$ when the other equals one, and the second depends on $x_2$. Therefore T2 excludes a joint record by cell permutations, including the family generated by the ring's edge swaps. The AND quantity is outside the predecessor's menu of 232 tested pairs.

In the larger family, allocate the two-bit word $\ell$ to label $\ell$. The allocations fill register weight classes in counts $(1,2,1)$. Each entry below gives demand / capacity for the identity decoder on the two register bits.

| Input weight | $00$ | $01$ | $10$ | $11$ |
| --- | ---: | ---: | ---: | ---: |
| 0 | 1 / 1 | 0 / 0 | 0 / 0 | 0 / 0 |
| 1 | 2 / 3 | 1 / 1 | 0 / 1 | 0 / 0 |
| 2 | 0 / 3 | 2 / 3 | 1 / 3 | 0 / 1 |
| 3 | 0 / 1 | 0 / 3 | 0 / 3 | 1 / 3 |

The inequalities hold across all sectors of the prepared set. The declared local gates also give an explicit witness. In ring order $(r_0,x_0,x_1,r_1,x_2)$, use $x_0$ to control the exchange of $r_0$ and $x_1$, and then exchange $r_1$ and $x_2$. The control bit is unchanged. Each gate is a weight-preserving involution on the full product, with the first acting as either the identity or an exchange on the outer pair. The triple and the pair are disjoint, so the gates commute and their composition is an involution. On prepared inputs it acts as

$$
(0,x_0,x_1,0,x_2)\longmapsto
\bigl(x_0x_1,\ x_0,\ (1-x_0)x_1,\ x_2,\ 0\bigr).
$$

The two register slots are the joint record, and the three system slots retain the remaining information. A small exact cross-check of the table and map agreed on all 8 prepared inputs and checked weight preservation, injectivity and the inverse equation on all 32 five-cell inputs. The arithmetic used 0.056 seconds of local CPU. The displayed formula and the two involutions certify the result independently of enumeration.

## Scope at the native boundary

The abstract weight-sector theorem gives a necessary capacity test for any available family contained in the weight-preserving bijections. Its positive cases give available operations in the full abstract family. For the fixed ring, the cited lattice result supplies edge swaps and their cell-permutation closure. An implementation of the conditional triple exchange with the same two ready cells is absent from that supplied family, which already fails on the probe. A native realization using further interactions requires a supported implementation of the controlled swap. This experiment stops there. The result concerns access to a single joint record. Necessary exclusion of a quantity from the remaining system and discrimination across repeated reads are separate questions. [Cell-permutation and access scope](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L58)
