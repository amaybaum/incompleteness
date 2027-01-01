# How much preparation does a nondisturbing receiver spend?

[Setup and scoring](../PROTOCOL.md) · [standalone Lean](Capacity.lean) · [physical witnesses](WAVES.md)

## A count of distinctions that can leave the source

This test concerns **everything outside a source at one cut**, even the joint state of cooperating detectors, controllers, clocks, reference matter, discarded material and signals. It grants an arbitrarily good analyst of that state for an *upper* bound. It does not give inhabitants that analyst. Later tests must use the exported state and independent material alone. A newly returned source signal is a new access. Alternatively move the cut and test the enlarged apparatus and the source again there.

We work in the fixed undirected binary graph extension. The result also covers any affine binary map preserving the same alternating form on differences. On each group of sites put

$$
[(q,p),(r,s)] = q\cdot s + p\cdot r\pmod 2.
$$

Summing the forms on source and apparatus gives the whole form. The update $(q,p)\mapsto(Dq+p,q)$ preserves it for symmetric adjacency $D$. Indeed the two cross terms containing $D$ cancel by symmetry. This holds at each step, hence after any finite number of steps, including delays, recirculation and interference with every piece of equipment. Externally choosing a different graph on seeing the input is a different law. The proof needs no fixed upper bound on size. For finite experiments in a locally finite graph, take the full relevant finite domain including the source and every tested input and output, with enough buffer to agree through the cut. A claim about a complete infinite field or a nonproduct infinite prior requires a separate argument.

Use two independently supplied stocks. The allowed source states fill an affine space with difference space $S$, uniformly when scoring. The apparatus state is uniform on $a+V$ in a space of $2n$ bits. $V$ contains precisely the allowed variations. Put

$$
R=V\cap V^\perp,\qquad
2k=2n-\dim V-\dim R=\operatorname{rank}([\, ,\,]|_{V^\perp}).
$$

The last equality follows from nondegeneracy on the whole apparatus. The radical of $V^\perp$ is $R$. An alternating form has even rank by repeatedly splitting off any two vectors with pairing one. Orthogonality here is over binary numbers. There is no Hilbert space or quantum probability postulate. Each binary constraint row is identified with its pairing vector by interchanging the current and previous slots.

**Price of preparation.** $k$ counts independent paired constraints, separate from both site count and entropy deficit. Setting one slot at every site while leaving its partner independently fair costs $n$ independent checks but has $k=0$. Setting both slots at each of $m$ sites while leaving all others fair has $k=m$. Arbitrarily many twin pairs with unknown equal states have $k=0$. Ordinary spare wires need their own accounting. Even a clock can import clean pairs.

Require the **complete source state** at the cut to agree with the passive source evolution on every allowed joint start. The source may be visited and restored in between. Subtracting one reference run removes every offset. The map on input differences then has the form

$$
U(s,v)=(P s, M s+N v),\quad s\in S,\quad v\in V,
$$

where $P$ preserves the source pairing. This condition is a physically testable duty for a transparent device. It does not follow merely from the observer calling something a measurement. Idle fidelity without active fidelity does not suffice.

**Theorem.** The entire apparatus can distinguish exactly $2^r$ classes of source starts in distribution for $r=\dim((MS+NV)/NV)$. Necessarily

$$
2^{2r}|V|\,|R|\le 2^{2n},\qquad r\le k .
$$

*Proof.* $N$ is injective since $U$ preserves a nondegenerate form on the ambient field. Conditional on a start, the apparatus is uniform on a translate of $W=NV$. Two translates are equal or disjoint. The map to the labels is affine. Put $H=W+MS$. Pairing preservation on all input differences, with the passive source contribution subtracted, says

$$
[Ms+Nv,Ms'+Nv']=[v,v'].
$$

Thus $MS+NR$ lies in $H^\perp$. Choose one source representative per label. Varying $v$ over $V$ gives $2^r |V|$ distinct words. Varying it over $R$ gives $2^r |R|$ distinct words orthogonal to every word in the first set. Their sizes multiply to at most $2^{2n}$ since $\dim H+\dim H^\perp=2n$. This proves the bound without a choice of output ports or of decoding algorithm. In particular the *full* exterior, including the conjugate slots of every memory and correlations among arbitrary registers, is covered.

**Lean route.** The kernel proof uses an alternative count. Form the signs $(-1)^{[x,y]}$. For a right list of $b$ distinct columns sum each row over the columns, square that sum and sum over all rows. Diagonal terms contribute $2^{2n}b$. Distinct columns cancel in pairs by flipping one slot paired with a differing coordinate. All $a$ rows on the left have sum $b$, giving $ab^2\le 2^{2n}b$. The proof covers empty lists too. In `Capacity.lean`, `conserves` derives pairing preservation from the symmetric matrix and the tick. `installed` combines the induction, input and output pairing factorizations, sign-flip permutation, diagonal count, and the two lists to give the cardinal inequality. It works with a supplied enumeration. In this application enumerate all binary words beginning with the first set, use unit translations for the column permutations, and use injectivity and the coset choice above for distinctness. The enumeration instantiation, interpretation as linear labels, preparation rank and probability conclusions are paper proofs. No assertion of a complete physical Lean reconstruction.

### Consequences, including enlargements and imperfect operation

1. A fair independent linear source bit is either an affine function of these labels or remains fair for **every** label. In the second case translate by a vector in the kernel of the label map on which that bit is one. Translation pairs all compatible starts, including on any branch selected using the exported state. A guess from such a branch is at chance among valid replies and at most at chance on all trials. With $m$ independent fair linear coordinates on the uniform stock at most $k$ of them can be determined. Hence $\sum_i(2P_i-1)_+\le k$ for their individual retrieval success rates. The probability of recovering the entire vector is at most $2^{-\max(0,m-k)}$ by the same affine-fibre count. At $k=1$ *one bit remains fair*, even with arbitrary nonlinear use of all exported words. It can be a different bit for a different installation. A parity label alone gives neither bit. At $k=0$ no source distinction is exported. At $k=2$ [both can be exported](WAVES.md).
2. **Repeated use.** For a common cut with all independent sources restored and all records still available, count *every* source in $S$. The cost is at least one paired constraint per independent perfectly copied bit. With the same $k$, arbitrarily many team members or controlled trajectories governed by the same full map cannot help. The theorem allows arbitrarily long finite operation. It does not price a sequence that erases earlier records or receives new ready material for free. If instruments are selected by an independent seed, bound each installation conditional on that seed and count the conditional stock. A bound on the sum survives averaging. A common lost coordinate need not.
3. **Supply.** Closed affine pairing-preserving preparation carries $V^\perp$ isometrically to its image and preserves $k$. Discarding sites cannot increase it. The constraints of a marginal are just the old constraints supported on those sites. Restriction cannot increase rank. Independent stocks add their budgets. Thus interacting, waiting, putting aside waste or marginalizing independent uncalibrated material cannot by themselves pay for a transparent read. The benchmark ring constraints have $k=0$ as well. A promise of externally checked favourable starts may pay. If a preparation selects $h$ additional independent linear checks, its relative yield on a uniform stock is $2^{-h}$ and $k$ can increase by at most $h$ (adding one row and one column raises rank by at most two). A mathematical conditioning device is not an in-world checker. A classical result already sitting in an observer's memory must be counted in the *joint* stock, not silently supplied as side information.
4. **Failure rates.** With the exact uniform stock a nonzero affine source deviation occurs on at least half the trials. Thus less than half probability of any discrepancy from the passive *entire state on the same launch* implies exact transparency. Equal marginal distributions, a bound on one reading or an average per-site error do not imply this. If the joint preparation for each query is within total variation $\epsilon$ of the specified product stock with a transparent map, then any success event changes by at most $\epsilon$ by pulling the event back through the experiment. In particular a lost bit scores at most $\min(1,1/2+\epsilon)$, and at $k=1$ the sum is at most $\min(2,3/2+\epsilon)$. The binary bias control saturates the latter by keeping X clean and favouring zero error in Y. On a selected subevent of actual probability $p>0$ the lost-bit guessing advantage is at most $\epsilon/p$ by testing the signed difference between right and wrong on that event. Uniform protection of rare nonlinear selections does not follow for approximate stocks.
5. **Measured disturbance.** More generally write the source block as $P' s + H v$. Let $h$ be the rank of $H$ on $V$, and $2d$ the rank on $S$ of the difference of the initial pairing and the pairing induced by $P'$. Then $r\le k+h+d$. First restrict $V$ to the kernel of $H$, shrinking the noise and increasing the paired budget by at most $h$. There $N$ embeds the reduced variation space isometrically and $MS$ is orthogonal to its image $W'$. In $W'^\perp / (W'\cap W'^\perp)$, a nondegenerate space of dimension twice the reduced budget, the image of $MS$ has dimension at least $r$ and pairing rank $2d$. Split off its nondegenerate part of dimension $2d$. The remaining radical is isotropic inside the complementary space, of dimension at most the reduced budget minus $d$. This gives the claim. This refinement is analytical. It is an upper bound without a claim of sharpness for each disturbance. Swapping the entire source for an equally sized completely unknown apparatus is a simple abstract symplectic operation with $k=0$ and complete export. It fails transparency and is not claimed as a graph construction.
6. **Scope of operational equivalence.** Suppose two prehistories give the same distribution on the complete exterior at the cut jointly with every retained reference and apparatus setting, have the same continuations, and allow no other returning influence. Every next test has the same joint probability and the same posterior on the exterior variables on each positive branch. Apply the same kernel to the shared distribution and normalize the identical branch measures. This iterates to every finite adaptive stopping test. Coset coincidence is a sufficient concrete instance, with genuinely distinct source starts when $r<13$. It is necessary for equality of the full exterior laws. It need not be necessary for a smaller physical menu. Equal single-port marginals alone do not qualify. A reference correlated with the apparatus, a new source observation, or a different input stock requires doing the count again. Even when the exterior fields are informative, physical readers may fail to realize the needed functions.

The pairing argument in #2161 addressed particular compatible readings under mutually orthogonal initial constraints and allowed active disturbance. Here active *source restoration* buys a different and sometimes stronger conclusion for unrestricted exterior readings with any rank of initial constraints. Neither test replaces the other. No general physical principle limiting the available $k$ has been proved.
