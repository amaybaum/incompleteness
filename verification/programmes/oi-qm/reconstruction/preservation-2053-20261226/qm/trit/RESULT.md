# T9 • A single split record for every finite tree

26 December 2026. Author record for Option B, #2053. Lean sources frozen at 15:25:15 UTC. Independent scrutiny, clean compilation, axiom inventory and kernel replay are separately recorded by the coordinator.

## Decision

The missing arbitrary-width tree-to-matrix implication has a Lean proof. For each finite syntax tree the compiler gives a specific input order, two square arrays G,H over F₃, and one mark per output. It proves GHᵀ = I and HᵀG = I. At a terminal record, summing the fresh input product over the fibre of these marks gives the recursive scalar exactly. At an open tree, summing against **any** signed function of the retained pair gives the corresponding sum against the recursive table. Taking the nine indicators proves every retained cell.

The proof permits signed entries. In particular no positive prefix is required. The result applies to both the homogeneous trees and the ordered 3nm-to-one comparisons with a single fresh terminal probe. It connects the corresponding numerical inequalities to legal split records under the specified product rule. The result supplies no qutrit operator sufficiency theorem, no uniqueness or maximality result, and no physical source of any input or reading.

## Statement and assumptions

Use F₃ = Fin 3 for wire arithmetic. Let R carry the inherited Lean.Grind.Field structure. Each leaf occurrence has a table wᵣ on F₃² with values in R. The core proof works without order, Archimedean growth, positivity or unit mass. For the normalized case assume Σwᵣ=1 at every occurrence. T9Mask.Supply.total_one then proves that the unfiltered product has mass one. The ordered-field assumptions occur in the inheritance of Generated expansion and extraction and in the signed witness. The comparison between two inequalities only needs the order relation. Concrete controls use Rat.

The input positions are the leaves of a finite binary layout, listed left to right. Equal names are allowed at different leaves. For a list with d occurrences and full assignments x,y, set

    P(x,y) = ∏ᵣ wᵣ(xᵣ,yᵣ).

Every assignment is summed once in a nested finite sum over d independent pairs. This is the assumption of fresh products. A hidden variable shared across occurrences can change P and lies outside the statement. The proof also keeps the same order of input labels before and after compilation.

A mark on one output is skip, x at i, or y at j. Let B(U,V) mean that all its marks pass on the output vectors U,V. For each closed tree f the compiler returns G,H and B with H = G⁻ᵀ, and proves

    Σₓ,ᵧ 1[B(Gx,Hy)] P(x,y) = scalar(f).

For an open tree t, put its retained wire first on output. The other outputs have marks B. Let u be the recursive grid of t. For every k on F₃² with values in R the stronger assertion is

    Σₓ,ᵧ 1[B(tail(Gx),tail(Hy))] P(x,y) k((Gx)₁,(Hy)₁)
       = Σᵢ,ⱼ u(i,j) k(i,j).

In particular fixing the two retained coordinates is a mathematical marginal. They are never simultaneously read as an allowed output mark. T9Compile.Plan.global and T9Compile.Finish.global prove these claims. T9Mask.meets_iff and disjoint establish the per-output reading convention.

## Compiler and proof

The proof indexes each matrix by the leaf positions of the two layouts. T9.address_lt, address_inj and address_onto give a bijection of positions with the integers from 0 through width−1. T9Mask.Supply.label_at identifies each input position with its table in the flattened list. The input and output layouts can differ in grouping. Equal width is a field of every Split. T9Mask.Supply.total_sum turns the iterated weighted fold into the full sum of the input product times its integrand.

A Split carries the actions g,h and explicit two-sided inverses gi,hi, with dot(gx,hy) = dot(x,y). For output position i the rows of G,H are hi(eᵢ), gi(eᵢ) in input coordinates. Taking dot products with those rows recovers the coordinates of g,h. The two matrix products are checked with the actual coordinate arrays. T9.kron_self and kron_ne evaluate the identity entries. No unproved assumption of linearity is needed.

The local G,H rows below are specified by their actions on two or three inputs. The retained output of T moves from the last row of the archived presentation to the first row. This is a simultaneous output permutation of G and H.

| Node | Gx in output order | Hy in output order | Treatment |
|---|---|---|---|
| D | x₁−x₂, −x₁−x₂ | y₂−y₁, y₁+y₂ | Retain first, skip second |
| T | x₁−x₂, x₁+x₂+x₃, x₃ | y₂−y₁, −y₁−y₂, y₁+y₂+y₃ | Retain first, require second x and third y zero |
| X | x₁, x₂−x₁ | y₁+y₂, y₂ | Retain first, read second x at s |
| Y | x₁+x₂, x₂ | y₁, y₂−y₁ | Retain first, read second y at s |
| Comparison | xᵥ−xᵤ, xᵤ | yᵥ, yᵤ+yᵥ | Read first x at i and second y at j |

Each binary step takes the parallel split of its children. T9Node.extend acts only on their two retained positions and carries the two previous tails intact. The old marks follow those tails. The new second position receives exactly one mark. T9Circuit.run_merge and combine prove the continuation equation at this step for an arbitrary two-wire split, an arbitrary mark and an arbitrary retained integrand. This is the inductive step across unrestricted child lengths. T9Mixed.unused counts skipped positions in each open tree exactly by the number of D seeds.

For D use the second input (a,b) freely and fix the first as (a+i,b−j) for retained (i,j). For T the third is then (a−i,b+j) from the zero sums in F₃. For X the resulting cell is Σ_z u(i,z)v(i+s,j−z). The Y formula is the coordinate dual. For comparison against the last leaf the fixed probe coordinates are (i+x,j−y) given the retained (x,y). The unmeasured coordinates are summed. The proofs use finite distributivity, interchange, affine reindexing and one-variable selectors. No division by a record occurs.

## Correspondence to the inherited grammar

Plan and Finish are explicit syntax in Type. The theorem applies individually to trees with their own offsets and wiring, including trees that happen to have equal scalar weights. The inherited RawTree and Raw are propositions indexed by a grid or scalar and an occurrence list. T9Bridge.read_plan, read_finish, write_plan and write_finish prove the correspondence in each direction with family membership. T9Bridge.tree_global and raw_global give matrix witnesses for the inherited propositions. T9Bridge.compiled also accepts a Branches.Record through Records.compile. T9Bridge.expansion and extract transport the previous finite nonnegative expansion and negative-leaf extraction to actual global fibres. A formal sum of tests is used in the proof, without claiming a new preparation of any weighted combination.

The general syntax permits an arbitrary table per seed and an arbitrary terminal probe. Within each D or T seed the leaves all use its table. The stipulated homogeneous menu requires every occurrence to be w. The restricted mixed menu uses only the following explicit experiment. T9Mixed.branch starts from the zero-prefix triple of w. It takes n copies joined by zero X differences, then m resulting copies joined by zero Y differences. The terminal comparison appends v on the right. The agreement generator returns its argument unchanged at width one. Its unused zero argument also returns its argument, and all equivalences to the mixed protocol assume n,m>0. T9Mixed.global proves the exact list replicate(3nm,w) followed by v, the width 3nm+1, no skipped outputs and equality of this specific fibre to Reduced.probe. T9Mixed.raw also instantiates Records.mixed. T9Bridge.pure_iff and T9Mixed.cross_iff give the exact two archived tests in global fibre form, preserving ordered distinct members in the latter.

The reverse claim for arbitrary split records is too broad at the occurrence level. T9Reuse.one_wire supplies a legal singleton identity and x reading for every input. T9Bridge.no_unary and T9Reuse.strict exclude a Raw witness with that one-input list. This does not compare numerical identities between experiments with differing input counts.

## Attempts to break the construction

**Illegal reuse.** On a two-wire X contact, read x₂−x₁ at zero and then illegally use the dropped wire for y₂ at zero. T9Reuse.illegal rules out even an alternative split matrix and output mask that gives exactly this event on all two-input assignments. To see why, the origin must pass. Changing just x₂ to one must fail, so a measured x row has nonzero second coefficient. Changing y₁ alone to one must pass and changing y₂ alone to one must fail, so a measured y row has zero first coefficient and nonzero second coefficient. These two marks occupy distinct positions. Their rows have nonzero product, contradicting GHᵀ = I. The result concerns one split mask on these two inputs. It makes no assertion about other resources or equality after substituting a special distribution.

**Signs, order and vanishing prefix.** T9Controls.both_orders transfers the point and signed controls for all positive n,m and all offsets. For any r,s let P be the origin point, V the table with −2t at (r,s) and t elsewhere, with 6t=1 and t>0. Both have unit mass and are distinct. In the forward order the global fibre equals V(i,j). In reverse it is zero. T9Controls.prefix_zero checks all retained cells of the initial signed triple in the reverse direction. T9Controls.nested instantiates the two 13-input tests over Rat with i=r=2 and j=s=1, giving −1/3 and zero. No conclusion about arbitrary other prefix choices is needed.

**A non-point nest.** T9Stress.norm_source, norm_probe and nested check the archived normalized grid w=(5,1,0, 0,2,0, 0,0,1)/9 in row order, with V at (2,1), n=m=2 and offset (2,1). The global 13-input fibre equals −662681250/1694577218886. The triple has three nonzero cells. In units of 1/729 the entries at (0,0),(1,2),(2,1) are 135,30,30. After both agreements the entries there are 332150625,810000,810000 in units of 1/9¹². The sign depends on the offset.

The separate author arithmetic in nested.py first sums the 729 words on each triple and enumerates the direct agreement equations on four retained pairs and a probe. It is a check of the equations, with no exhaustive pass over all 9¹³ raw words. The nine comparison numerators in row order were 333770625, 333770625, 331340625, 331340625, 333770625, 333770625, 333770625, −662681250, 333770625 over 1694577218886. This check is distinct from the Lean proof and from the required non-author review.

## Verification and limits

The dependency order is Tree, Nodes, Folds, Local, Masks, Circuit, Compile, Bridge, Mixed, Reuse, Controls, Stress. The external Lean imports are the inherited Records and ProbeControl and their dependencies. The depth builds used the coordinator's verified objects under Lean 4.33.0. Final author builds emitted no warnings. No new axiom, admission or native decision was introduced. The algebraic core is finite. These proofs do not establish a physically available source of i.i.d. copies, joint access to hidden cells, the availability of any split contact, the physical interpretation of a signed input, operator covariance or quantum sufficiency. Distillation, bounds, classification assembly and publication are outside this work.

The meter retained every Lean launch with source and console. The 25 author launches through 15:25:15 consumed 40.021627 Lean CPU seconds including breadth. The 12 final launches accounted for 19.748567 s. Ten failures were preserved. The two breadth failures in Tree involved Vec reduction and a missing congruence lemma. Nodes had redundant tactic calls after simplification. Folds needed explicit higher-order instantiation for the affine permutation. Masks had constructor-name shadowing and a pattern parse error. Compile needed equality transitivity across definitionally equal layout indices. Mixed rewrote the inner induction index before the outer index and needed the latter explicitly. The two Reuse failures needed the matrix coordinate equality instantiated under a quantifier. Controls needed ordered ring arithmetic for rational division in place of direct reduction. The separate nested calculation is logged at 152443460393-trit. The early Fin-index alternative was not pursued once the address proofs passed.
