# Joint accessibility under count-preserving bijections

**Goal (#914).** Determine exactly when a zero-ready binary register can jointly record two quantities if every total-count-preserving bijection is available. OI-ACCESS-2 proved T2 for cell permutations. Its broader finite check covered 232 pairs drawn from coordinate readings, total count, parity and a two-cell sum, on systems plus registers of at most five cells. The counting method for that check supplies the proof route here. The new target is a general theorem with the same resources and a fixed test outside the archived menu. [Predecessor result](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L58) · [Counting method](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/comp/oi_access2.py#L1319)

## Record model

Use $k$ register cells and $M$ system cells, both positive. Write a configuration as $(r,x)\in\{0,1\}^k\times\{0,1\}^M$, with $|x|$ the Hamming weight and analogously for $r$. The prepared set is every $(0^k,x)$. A read succeeds if one available bijection $W$ and one decoder of the full register word $d$ satisfy

$$
d\bigl(\pi_R W(0^k,x)\bigr)=(f(x),g(x))\qquad\text{for every }x.
$$

The two outputs come from one transformation and one read. The decoder sees only the register word, so a code word has the same meaning across all input weights. The output system is unrestricted subject to the conserved count and global bijectivity. The $k$ cells are the entire zero-ready resource. There is no conditioning on successful inputs. This is the predecessor's `JointAcc`, with T2's readiness $R_0$. The question concerns availability of a joint record, while #1210 addresses repeated measurements and their discrimination statistics. [Joint access definition](https://github.com/amaybaum/incompleteness/blob/f79a5d400ea795491b5aa9a6eafa350b7b0db0dc/verification/programmes/oi-qm/reconstruction/oi-access-914-20261207/lean/OIAccess.lean#L45)

## Proposed theorem

Let $H$ be the attained labels of $h=(f,g)$ and $D_{c,\ell}=\#\{x:|x|=c,\ h(x)=\ell\}$. For the family of every weight-preserving bijection, prove that joint access holds exactly when there are nonnegative integers $n_{a,\ell}$ for register weights $0\le a\le k$ and labels $\ell\in H$ satisfying

$$
\sum_{\ell\in H} n_{a,\ell}\le {k\choose a},\qquad
D_{c,\ell}\le \sum_{a=0}^k n_{a,\ell}{M\choose c-a}\quad(0\le c\le M,\ \ell\in H).
$$

An impossible rest weight contributes zero, including $c-a<0$. Use the weak first inequality so words unused by the record can be left unassigned when constructing a witness. The inequalities allocate register words to labels before taking individual input sectors. Allocating them afresh per $c$ would model extra information at the decoder.

Start in Lean with finite sets partitioned by the two weight maps. For necessity count the register words assigned to each label by the decoder, then count distinct available output pairs of weight $c$ for each label. For sufficiency prove that a feasible table gives disjoint register-word allocations and injective assignments from each prepared sector and label into its allowed output slots. Finish the bijection within each full weight sector by matching the remaining inputs and outputs. The binary specialization uses the cardinality of a weight slice. Reuse `A0_refines_of_access` and `A0_access_of_refines` where they shorten the record argument. Key proof check is completing the sectorwise injection to a permutation while preserving its action on the prepared set. [Predecessor kernel record](https://github.com/amaybaum/incompleteness/blob/f79a5d400ea795491b5aa9a6eafa350b7b0db0dc/verification/programmes/oi-qm/reconstruction/oi-access-914-20261207/lean/OIAccess.lean#L63)

## Test the operation boundary

Reuse `C_joint_iff` as the exact criterion for the cell-permutation subfamily. For a declared local family of count-preserving bijections, an infeasible allocation excludes access, while a feasible allocation leaves native availability contingent on a witness word in that family. The native check is whether the proposed local word satisfies the record equation on the entire prepared set, with the same ready cells and no extra inputs. General sector completion supplies an abstract bijection. The predecessor's ring and star edge-swap closures give only the cell-permutation family. [T2 and scope](https://github.com/amaybaum/incompleteness/blob/f2687011eb3130e921beb0dacad11f666a39a650/verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/RESULT.md#L58)

Use one fixed probe with $k=2$, $M=3$, $f(x)=x_0x_1$ and $g(x)=x_2$. Compare the allocation criterion with T2's support criterion. If the enlarged family can record the pair, test for a witness of the same record on a five-cell ring ordered $(r_0,x_0,x_1,r_1,x_2)$ using one controlled swap on the consecutive triple $(r_0,x_0,x_1)$ and one edge swap on $(r_1,x_2)$. The proposed triple gate exchanges the outer cells when the middle cell equals one. This is a declared mathematical comparator. An interpretation as native would require an independently supported admissible implementation of the triple gate and the read interface. Stop at that boundary if the implementation is missing. The probe tests a genuine two-quantity read outside the archived finite menu at fixed capacity.

## Decision and limits

- Report a theorem only if both directions are proved. Give the count table and resulting map or failed constraint for the fixed probe. An exact witness may resolve the probe even if the general proof remains open. If the kernel statement is incomplete, label any independently reviewed paper argument and state which direction remains open at which layer.
- Use two checks from the predecessor menu at $k=1$, $M=2$. One coordinate read twice as the pair must pass and the pair of both coordinates must fail. Reuse the archived finite check as evidence at its stated scope. A failed control stops the unit and leaves its verdict open.
- After separate execution approval, allow up to two hours of research and 15 minutes of local CPU for one theorem and one out-of-menu probe. Use exact arithmetic and existing proof infrastructure. Stop at the cap, recording the remaining proof obligation. Stop the native interpretation at the first unsupported operation. T2 exclusion and the earlier nonclassicality tests lie outside this unit.

Planning and one independent plan review are authorized. This plan seeks subsequent approval for the theorem, two minimal controls and single probe above. The OI-ACCESS and OI-ACCESS-2 source records retain their separate preservation decisions.
