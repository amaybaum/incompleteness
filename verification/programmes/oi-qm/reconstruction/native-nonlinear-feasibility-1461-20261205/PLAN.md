# Can one site of the published rounded lattice carry a composable bit?

Paper feasibility plan for [#1461](https://github.com/amaybaum/incompleteness/issues/1461). A bit carried directly by a site would let one native tick perform the same logical operation wherever the bit is used. Does the rounded rule admit that interpretation for arbitrary logical inputs on both time slices? This tests a route to native computation that uses neither a junction nor a new update rule.

## Fixed model and prior evidence

Use the six nearest neighbours on $\mathbb Z^3$ and the reference alphabet $A=\mathbb Z/2^{16}\mathbb Z$. For the previous value $b$ at the updated site and the six current neighbour values $a_1,\ldots,a_6$, write

$$
T(b;a_1,\ldots,a_6)=
\left\lfloor\frac{\sum_{j=1}^{6}\operatorname{rep}(a_j)+1}{3}\right\rfloor-b
\pmod {2^{16}}.
$$

The representatives range from 0 to 65535. The two-slice step keeps the current slice as the next previous slice, so the subtracted value can be recovered from the new slice and the retained slice. The alphabet is the published working example. A1 and A5 have been retired from the ledger. The reference update, its lattice and its finite site alphabet are model inputs. [SM §4.2](https://github.com/amaybaum/incompleteness/blob/228630f0ad6e19e8ee90829c3facae6b62e543ff/papers/SM.md#L294) · [Main posit ledger](https://github.com/amaybaum/incompleteness/blob/228630f0ad6e19e8ee90829c3facae6b62e543ff/papers/Main.md#L740) · [working-rule decision, item 3](https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7064226074)

UNIV-1's Theorem L settles the specified modular-linear prime-power members under its Definition U. Their fixed-site halting predicates are decidable. The rounded rule has transport, separated crossing and storage. UNIV-2's restoration failures concern its tested junctions. MEAS-Q's confinement theorem requires the prescribed boundary layer to stay in range. The later NU9 work gives contact conditions for particular breather and wire geometries, conditional on its stated orbit. The proposed NU8 simulation uses a different update and alphabet and a prepared clock. POSIT-MIN distinguishes interacting signals from universal computation. None of these results classifies a binary site code of the rounded rule. [UNIV-1](https://github.com/amaybaum/incompleteness/pull/1432) · [UNIV-2](https://github.com/amaybaum/incompleteness/pull/1444) · [MEAS-Q](https://github.com/amaybaum/incompleteness/pull/1455) · [POSIT-MIN](https://github.com/amaybaum/incompleteness/pull/1451) · [NU8 review](https://github.com/amaybaum/incompleteness/pull/1499#issuecomment-7066624926) · [round 7 review](https://github.com/amaybaum/incompleteness/issues/1461#issuecomment-7079419424)

## Two ways a site could carry a bit

1. **Read a bit from every physical value.** Seek any surjection $h:A\to\{0,1\}$ and a single Boolean rule $g$ for which
   $h(T(b;a_1,\ldots,a_6))=g(h(b);h(a_1),\ldots,h(a_6))$ for every local input. Apply the established equal-projection/equal-successor criterion to this site map. Fix the six neighbours and examine the maps $b\mapsto k-b$ for the kicks $k$ the rounded sum can actually attain. Test which partitions their compositions permit, then check each surviving form against changes of one neighbour inside a fibre. A collision of projected inputs with different output bits excludes that partition. An exclusion of every surjection requires an exhaustive symbolic argument about partitions. [Autonomous projection result](https://github.com/amaybaum/incompleteness/pull/1744#issuecomment-7370339409)
2. **Prepare two exact physical values.** Allow instead a common two-value set $S=\{u,v\}\subset A$, with arbitrary assignments in $S$ at every site of each initial slice. Ask whether every successor is again in $S$. Here both choices of $b$ must close for each count from zero to six of neighbours equal to $v$. Use those multiplicities and the actual integer representatives to treat the general pair analytically. A witness for one pair settles only that pair. This test remains meaningful even if an unrestricted read map fails.

The extra restrictions are a uniform code, one scalar per site per slice, one tick per logical step and exact agreement. They define the simplest independently writable logical registers. Arbitrary assignment specifies a mathematical input domain and supplies no preparation mechanism or probability distribution. If either test succeeds, exhibit the induced logical rule, check whether it couples distinct inputs nonlinearly, and use closure to justify iteration for every logical configuration. As controls, a constant read and an identity read illustrate the excluded degenerate cases. For the exact modular-linear comparison rule, reduction modulo two supplies a binary read, and the two values 0 and 32768 form a closed set. These controls give composable bits in a model whose fixed-site halting predicate is decidable.

## Decision and stopping point

Return a proof for the stated code class, an explicit working code, or the precise unresolved compatibility condition for each test. Use local algebra on paper. The existing holds cover P1–P3 runs, PLANAR-TURN, NU9-CHECK and PM-D5. Prepared spatial blocks, glider codes, a joint read of a site's two values and longer logical clock periods are outside the comparison.

Native universality would require a computable encoding of inputs as periodic configurations with finite changes, a simulation and a correctness argument connecting an undecidable halting set to the appearance of one fixed native symbol at one fixed site, as in UNIV-1 Definition U. The infinite lattice provides room for arbitrarily large inputs. Evolution on one fixed finite torus supplies only finite state space. A factor with a Boolean read can correspond to several native symbols. Even a successful digital interface leaves that halting reduction and unbounded composition of computational gates to establish. A scoped exclusion leaves other encodings open. Physical formation, preparation, reading and re-arming of an observer belong to #866. The separate #1220 protocol asks whether an embedded apparatus supplies operations, adaptivity, records, error bounds and a resource ledger for a computation. This local algebraic test assumes neither operational access to the symbols nor efficient classical simulation of quantum computations. [Physical computational protocol](https://github.com/amaybaum/incompleteness/pull/1668)

Independent plan acceptance precedes the owner's paper-execution decision.
